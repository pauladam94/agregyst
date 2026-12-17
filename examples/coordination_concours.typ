#import "../lib.typ": dev, item, recap, tableau

#set document(title: [Management and Coordination of Multiple Execution Threads @MOS])
#show: tableau.with(
  nom: "Timothée Meneux",
  jury: "Paul Adam",
  sujet: [Management and Coordination of Multiple Execution Threads],
  concours: true
)

// CODLY
#import "@preview/codly:1.3.0": *
#import "@preview/codly-languages:0.1.1": *
#show: codly-init.with()

#codly(languages: codly-languages)
#codly(number-format: none)


#set text(lang: "en")


#title()
= Processes and threads
== Process @MOS[2.1.1]
#item("Definition")[
  A *process* is an instance of an executing program, including the current values of the program counter, registers, and variables. It also has an address space an thread of execution associated to it.
]

#item("Definition")[
  The *memory of a process* is divided into:
  - the *data* segment that stores global variable
  - the *text* segment for the code of the program
  - the *stack* which is used for static allocation
  - the *heap* where dynamic allocated memory lives.
]

#item("Definition")[
  *Multiprogramming* is when multiple processes are present on an operating system, the OS can switch back and forth from one to an other for execution.
]

#item("Example")[
  // Multiprogramming four programs.
  Conceptual model of _four independent processes_.
  Only one program is active at once.
  #align(center, image("multiprogramming_interleaving.png", width: 330pt))
]



// #item("Definition")[
//   A _daemon_ is a process that works continuously in the background. Email, Web pages, printing are examples of daemons. It is not directly used by the user.
// ]

#item("Remark")[
  The *Process Table* is where the OS keeps track of important information about the processes states (User ID, registers, pointer to the data segment, etc.) It is divided in process, memory and file management. //Those contains information .
]

#item("Remark")[
  To manage different processes the OS has to operate *context switches* to execute one process at a time. //(on a given cpu core). This is costly and should be done on moment where a process is waiting for IO or a web request for example.
]

#item("Property")[
  *IPC.* Processes can communicate with each other using the pipe operator, direct memory mapping, signals.
]

== Thread @MOS[2.2.2]
#item("Definition")[
  A *thread* (also called _lightweight process_) is a way to parallelized execution while keeping the same context and so the same address space.
]

#let three_thread_ex = item("Example")[
  *A word processor with three thread.*
  #align(center, image("word_processor_thread.png", width: 200pt))
]

#let thread_stack = item("Remark")[
  *Thread stack* is not shared and so is allocated separately for each new thread created by a process.
]

#grid(
  columns: (35%, 1fr),
  column-gutter: 1em,
  thread_stack, three_thread_ex,
)

#item("Implementation")[
  The *POSIX API* is a set of function that aims to make more portable software. It defines some function for thread management that are supported by most UNIX system.
  #align(center, image("posix_thread_api.png", width: 80%))
]

#let kernel_space_thread = item("Implementation")[
  Threads can be implemented at the kernel level (_kernel space thread_) where they can achieve real parallelization. It is the OS that manages the scheduling.
]


#let user_kernel_image = align(center, image("user_kernel_thread.png", width: 110%))

#grid(
  columns: (50%, 1fr),
  column-gutter: 1em,
  stack(dir: ttb, spacing: 1em, kernel_space_thread),
  stack(dir: ttb, spacing: 0.5em, user_kernel_image),
)

#item("Implementation")[
  _User space thread_ only do _interleaving_ but can be much lighter and adaptable. Only one thread at a time can actually execute.
]

#dev[
  #item("Thread")[
    @COR3[27.3] *Multithreaded Merge Sort.* Divide and conquer algorithm are typically algorithm that can be multithreaded. Each recursive call can be a new thread but this is a pretty naïve approach.
  ]
]

= Synchronization @MOS[2.4]
== Initial problem

#item("Problem")[
  When asking for the same resource all of the means for communicating between threads and processes can produce a *race conditions*.
]

#item("Remark")[
  Multithreaded code execution is non deterministic and depends on the OS scheduling.
  // So race condition error are complicated to debug because they do not appear in every run of the program.
]

#item("Example")[
  *Counter example.* This example never crash but does not always output the same result. The expected behavior is for the program to return `20 000`.
  #set text(14pt)
  ```C
  int cpt = 0;
  void* incr(void*) {
    for (int i = 0; i < 10 000; i++) cpt ++;
  }
  int main() { pthread_t thread0, thread1;
    pthread_create(&thread0, NULL, incr, NULL);
    pthread_create(&thread1, NULL, incr, NULL);
    pthread_join(thread0, NULL); pthread_join(thread1, NULL);
    return cpt;
  }
  ```
]

#item("Definition")[
  A *critical section* is where threads interacts with shared memory.
]

#item("Definition")[
  *Mutual exclusion* is when two threads are not in a critical section together.
]

== Algorithmic Solution

#item("Algorithm")[
  _Peterson's algorithm_ for mutual exclusion.
  #set text(14pt)
  ```C
  int turn, interested[2];
  void enter_region(int process) {
    int other;           // number other process
    other = 1 - process; // show that you are interested
    turn = process;      // set flag
    while (turn == process && interested[other] == true)
      processing(); // critical section
    interested[process] = false;
  }

  ```
]

#item("Property")[
  This algorithm does work and prevent 2 threads from race condition. //However it uses busy waiting which uses CPU time continuously.
]

// #item("Remark", summary: [in practice])[
//   In practice this approach does not work. With modern hardware reordering of instruction made by the compiler and CPU can break this algorithm. Fences is the way to prevent but are much more complicated to use and hardware dependent.
// ]

== Hardware Solution @MOS[2.4.4]

#item("Definition")[
  An *atomic operation* is any program code that indivisible in the sense that the CPU *must* execute it all in one go.
]


#item("Definition")[
  *Test and Set lock* is a hardware primitive. There are hardware instruction that execute in an atomic way.
]

#item("Synchronization")[
  *Semaphores* are a concept introduce by Dijstra in 1965.// Two operations are available $P$ and $V$ on a
  For a semaphore $m$ initialized to $0$:
  - $V(m)$ increases the value of $m$ by $1$.
  - $P(m)$ blocks if $m = 0$ and decreases $m$ otherwise.
]

#item("Example")[
  For mutual exclusion we usually initialize semaphores to 0:
  ```C s0, s1 = sema(0), sema(0)```
]

#item("Remark")[
  $P$ can block the current thread. However this lock is _passive_, so the OS can schedule an other thread during that wait: no CPU is wasted.
]

// #item("Application")[
//   Semaphore function can be created using `test and lock` primitive an simple integer.
// ]

#item("Definition")[
  A *mutex* is a special type of binary semaphore. They can only be locked or unlocked.
]

#dev[
  #item("Definition")[
    A *thread safe structure* is a structure where any function of the structure is using mutual exclusion. It is achieved using mutex, which is not always enough.
  ]
]

== DeadLocks

#item("Problem")[
  If two threads are locking the same mutexes in different order, they could be waiting forever in some cases. It is named a *deadlock*.
]


#item("Example")[
  *Example of a deadlock.*
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    ```C
    P(s0)
    P(s1) // possibly blocked
    ...   // critical section
    ```,
    ```C
    P(s1)
    P(s0) // possibly blocked
    ...  // critical section
    ```,
  )
]

#item("Theorem")[
  If all threads lock always in the same order the semaphores then deadlocks are impossible.
]

== Synchronization pattern

#dev[
  #item("Example")[
    @SEMA *Philosophers diner.* Some philosophers are around a table. They wish to eat together. However the cutlery is shared between them. The left knife of a philosophers with the right one of his neighbour. How can they manage to all eat as fast as possible with so few knives ?
  ]
]

#item("Definition")[
  @SEMA *Meeting between Threads.*
  We want two threads to pass some code's point together:
  #grid(
    columns: (1fr, 1fr),
    ```C
    V(s0)
    P(s1) // has to wait V(s1)
    ```,
    ```C
    V(s1)
    P(s0) // has to wait V(s0)
    ```,
  )
]

#item("Remark")[
  Using mutex with the POSIX API, we can wait for a thread to finish by using the `pthread_join` function. Usually one thread is in charged of terminating all of the threads, it is the one doing the `pthread_join` call.
]

#item("Definition")[
  @SEMA *Producer-consumer.*
  We suppose that all semaphores are initialized to 0.
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    [
      #align(center)[Producer]
      ```C
      event = waitForEvent()
      P(mutex)
        buffer.add(event)
      V(items) // nb elements
      V(mutex)
      ```
    ],
    [
      #align(center)[Consumer]
      ```C
      P(items)
      P(mutex)
        event = buffer.get()
      V(mutex)
      event.process()
      ```
    ],
  )
]

#item("Remark")[
  *Equality and Fairness.* Here we only try to avoid deadlock however other criteria can be interesting. Even if no thread ever deadlock, does every thread has it's equal time of CPU to do what is has to do ?
]


#recap()

==== Au programme

- Prepa :
  - Notions de processus
  - Notions de fils d'exécution
  - Les concepts sont illustrés sur des schémas de synchronisation classiques : rendez-vous, producteur-consommateur. Les étudiants sont également sensibilisés au non-déterminisme et aux problèmes d’interblocage et d’équité d’accès, illustrables sur le problème classique du dîner des philosophes.
- Complémentaire : Concurrence : modèles de cohérence (forte, faible, PRAM et au relâchement) et d’équité. Construction des mutex et sémaphores à partir des instructions atomiques test and set. Schéma lecteurs rédacteurs.

#bibliography(read("bib.yaml", encoding: none))
