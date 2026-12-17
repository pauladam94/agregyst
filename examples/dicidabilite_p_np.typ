#import "../lib.typ": dev, item, recap, tableau

#set document(title: [De la décidabilité aux classes P et NP])
#show: tableau.with(
  jury: [David PICARDIE],
  nom: [Timothée MENEUX et Édouard AUBERT],
  concours: true
)

// CODLY
#import "@preview/codly:1.3.0": *
#import "@preview/codly-languages:0.1.1": *
#show: codly-init.with()

#codly(languages: codly-languages)
#codly(number-format: none)


#set text(lang: "fr")


#title()

= Problème de décision @CAR

#item("Définition")[
  Un *problème de décision* est un problème $P$ dont chaque instance $x in I(P)$ a une réponse binaire (oui/non), codée par un mot $chevron(x)$ sur un alphabet fini. On note $I_+(P)$ l’ensemble des instances positives.
]

#item("Exemple", summary: "entier naturel")[
  Un entier naturel $n$ peut être codé en unaire par $1^n$, ou en binaire par son écriture en base 2.
]

#item("Définition")[
  Le *langage associé* à un problème de décision $P$ est $L_P = {chevron(x) in Sigma^* | x in I_+(P)}$. Décider $P$ revient donc à décider l’appartenance d’un mot à $L_P$.
]

#item("Définition")[
  Un programme $cal(P)$ *décide* un langage $L subset.eq Sigma^*$ si, pour toute entrée $w in Sigma^*$ :
  - $cal(P)$ s’arrête sur l’entrée $w$ ;
  - $cal(P)$ termine dans une situation d’acceptation si et seulement si $w in L$
]

= Décidabilité et indécidabilité
== Langage décidable @CAR

#item("Définition")[
  Un langage est *décidable* s’il existe un programme qui le décide.
]

#item("Proposition", summary: "classe des langages décidables")[
  La classe des langages décidables est close par union, intersection et complémentaire.
]

#item("Définition")[
  Le *langage de l’appartenance* pour les programmes est $A_cal(P) = {chevron cal(P), w chevron.r | cal(P) "accepte" w}$.
]

#item("Théorème")[
  Le langage $A_cal(P)$ est indécidable.
]

#item("Définition")[
  Un problème de décision $P$ est *décidable* lorsque son langage $L_P$ est décidable. Il est *indécidable* lorsqu’aucun programme ne décide $L_P$.
]

#item("Méthode")[
  Pour montrer qu’un problème $P$ est décidable, on peut *exhiber un programme* qui décide le langage $L_P$.
]

#item("Exemple")[
  Le langage $L= {a^n b^n c^n | n in NN}$ est décidable par un programme qui marque successivement un $a$, un $b$ et un $c$, puis recommence jusqu’à épuisement des lettres et vérifie qu’il n’en reste aucune non marquée.
]

#item("Méthode")[
  Pour montrer qu’un problème est indécidable, une première méthode consiste à utiliser un *argument diagonal* : on suppose l’existence d’un décideur et on construit un programme dont le comportement appliqué à son propre codage conduit à une contradiction.
]

#item("Définition")[
  Le *problème de l'arrêt* est indécidable :
  $
    H A L T = {chevron cal(P), w chevron.r | cal(P) "s'arrête sur" w}
  $
  Il demande, étant donnés un programme $cal(P)$ et un mot $w$, si le calcul de $cal(P)$ sur $w$ termine.
]

#item("Théorème")[
  Le problème de l’arrêt $H A L T$ est indécidable.
]

== Réduction @CAR
#item("Définition")[
  Une fonction $f : Sigma^* → Gamma^*$ est calculable s’il existe un programme $cal(P)$ qui, sur toute entrée $w$, termine et renvoie $f(w)$.
]

#item("Définition")[
  Soient $A subset.eq Sigma^*$ et $B subset.eq Gamma^*$. On sit que $A$ se *réduit* à $B$, et on note $A scripts(<=)_m B$, s'il existe une fonction calculable telle que :
  $
    w in A <==> f(w) in B
  $
]

#item("Théorème")[
  Si $A scripts(<=)_m B$ et $B$ est décidable, alors $A$ est décidable. Si $A$ est indécidable et $A scripts(<=)_m B$, alors $B$ est indécidable
]

#item("Méthode")[
  Pour montrer que $B$ est *indécidable par réduction*, il suffit de choisir un problème $A$ indécidable et de construire une fonctions calculable $f$ telle que :
  $
    chevron(x) in A <==> f(chevron(x)) in B
  $
  Ainsi, $A scripts(<=)_m B$ et l'indécidabilité de $A$ entraîne celle de $B$
]

#item("Exemple")[
  Pour montrer $A_cal(P) scripts(<=)_m H A L T$, on transforme $chevron cal(P), w chevron.r$ en $chevron cal(P'), w chevron.r$ où $cal(P')$ simule $cal(P)$ sur $w$ : si $cal(P)$ rejette, $cal(P')$ boucle à l'infini.\
  Ainsi, $cal(P)$ accepte $w <==> cal(P')$ s'arrête sur $w$.
]

#dev[
  #item("Théorème")[
    *Théorème de Rice* : Toute propriété non triviale (i.e. tel qu'il existe au moins un programme dont le langage vérifie la propriété et au moins un ne la vérifiant pas) du langage reconu par un programme est indécidable
  ]
]

#item("Remarque")[
  Le théorème de Rice porte sur les propriétés sémantiques des programmes, c'est-à-dire les propriétés qui ne dépendent que du langage reconnu et non de la syntaxe.
]

#item("Théorème")[
  L'*arithmétique de Presburger* est décidable : il existe un algorithme qui décide si une formule close de cette théorie est vraie ou fausse.
]

= Classe de complexité P et NP @TOR

#item("Définition")[
  La *complexité temporelle* d'un algorithme est le nombre d'opérations élémentaires qu'il effectue en fonction de la taille de son entrée. On s'intéresse généralement à son ordre de grandeur assymptotique dans le pire cas.
]

#item("Définition")[
  Une *classe de complexité* est un ensemble de problème de décision pouvant être résolu avec une quantité de ressources (temps ou espace mémoire) bornée par une certaines fonction de la taille de l'entrée.
]

#item("Remarque")[
  La *taille d'une instance* varie selon le codage choisi. Par exemple, pour un entier naturel $n$ codé en unaire, sa taille est $n$. Alors que codé en binaire, sa taille est $floor(log_2(n)) + 1$.
]

== La classe P

#item("Définition")[
  Un algorithme est dit *déterministe* si à chaque étape l'action suivante est unique et univoque. Pour une même entrée, la séquence des calculs est toujours identique.
]

#item("Définition")[
  La *classe P* est l'ensemble des problèmes de décision décidables par un algorithme déterministe en temps polynomial, c'est-à-dire dont la complexité temporelle $T(n)$ vérifie :
  $
    T(n) = cal(O)(n^k)
  $
  pour une certaine constante $k in NN$, où $n$ est la taille du codage de l'entrée.
]

#item("Exemple")[
  Déterminier s'il existe un chemin entre deux sommets d'un graphe est un problème dans P.
]

#item("Proprosition")[
  La classe P est stable par union, intersection et complémentaire.
]

#item("Définition")[
  Une fonction $g : Sigma^* → Gamma^*$ est *calculable en temps polynomial* s’il existe un programme déterministe qui, pour tout $x$, calcule $g(x)$ en un nombre d’étapes majoré par un polynôme en $|x|$.
]

#item("Définition")[
  Un problème de décision $P_1$ se *réduit polynomialement* à un problème de décision $P_2$ s’il existe une fonction $g$, calculable en temps polynomial, telle que :
  $
    forall x in I(P_1), chevron(x) in L_(P_1) <==> g(chevron(x)) in L_(P_2)
  $
]

#item("Théorème")[
  Si $P_1$ se réduit polynomialement à $P_2$ et si $P_2 in P$, alors $P_1 in P$.
]

#dev[
  #item("Exemple")[
    Le problème *2-SAT* appartient à P. On peut montrer ce résultat en construisant un graphe d’implications en temps polynomial et vérifier que aucune variable $x$ n’est dans la même composante fortement connexe que sa négation $not x$.
  ]
]

== Classe NP

#item("Définition")[
  La *classe NP* est l’ensemble des problèmes de décision $P$ pour lesquels il existe un programme déterministe s’exécutant en temps polynomial $V$ (appelé vérificateur) et un polynôme $p$ tels que : 
  $
   chevron(x) in L_P <==> exists x in Sigma^*, |c| <= p(|chevron(x)|) "et" V(chevron(x), c) = 1
  $
  Le mot $c$ est appelé *certificat*.
]

#item("Exemple")[
  Le problème *SAT* appartient à NP. Un certificat est une valuation des variables propositionnelles. Il suﬃt de vérifier en temps polynomial que cette valuation rend vraie la formule.
]

#item("Exemple")[
  Le problème du *Sudoku* généralisé appartient à NP. Un certificat est une grille complétée, dont on peut vérifier la validité en temps polynomial.
]

#item("Proposition")[
  P $subset.eq$ NP.
]

#item("Remarque")[
  On ne sait pas si P = NP. Autrement dit, on ne sait pas si tout problème dont une solution peut être vérifiée en temps polynomial peut également être résolu en temps polynomial.
]

== NP-complétude

#item("Définition")[
  Un problème est *NP-diﬃcile* si tout problème de la classe NP peut s’y réduire polynomialement.
]

#item("Définition")[
  Un problème est *NP-complet* s’il appartient à NP et s’il est NP-diﬃcile.
]

#item("Méthode")[
  Pour montrer qu’un problème $Q$ est NP-complet, on montre :
  - $Q in$ NP
  - $Q$ est NP-diﬃcile : On choisit un problème $Q'$ qui est NP-complet tel que $Q'$ se réduit polynomialement à $Q$
]

#item("Exemple")[
  On peut montrer que le problème de *3-coloration* dans un graphe est NP-complet en montrant qu’il est dans NP et qu’il est NP-diﬃcile par réduction depuis le problème 3-SAT.
]



#recap()

#bibliography(read("bib.yaml", encoding: none))
