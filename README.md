# Agregyst

Write lessons for the "concours de l'agrégation" in the usual two-column format.

## Basic usage

Start a new project with this template in the web app or locally to get a usage example.

```typ
#import "@preview/agregyst" : tableau, dev, recap, item
#show: tableau.with(
    nom: "Name",
    sujet: "Subject",
    jury: "Jury et al.",
    concours: true,
    text_size: 15pt,
)
...
```

This template has two modes "default" and "concours" (which looks like the exam's sheet). In "concours" mode, you can set:
- `nom`: the name of person assessing the exam, `none` by default,
- `jury`: the name(s) of the jury evaluating the exam, `none` by default,
- `sujet`: the title, which is by default the same as the title of the lesson.
- `text_size`: the size of the font. By default, it is set to `14pt` in "default" mode and in `15pt` in "concours" mode (closer to handwriting size).

## Example result

### In "default" mode

![First page: Compact text in two-column format on a horizontal page, including headings, definitions, examples and other items.](examples/coordination-1.png)
![Second page.](examples/coordination-2.png)
![Third page.](examples/coordination-3.png)
![Fourth page: The left column contains a summary of the lesson. The right column contains additional information and a bibliography.](examples/coordination-4.png)

### In "concours" mode (with less informations)

![First page: Compact text in two-column format on a horizontal page, including headings, definitions, examples and other items.](examples/coordination_concours-1.png)
![Second page.](examples/coordination_concours-2.png)
![Third page.](examples/coordination_concours-3.png)
![Fourth page: The left column contains a summary of the lesson. The right column contains additional information and a bibliography.](examples/coordination_concours-4.png)

## Limitations

- Bibliography must use the [Hayagriva YAML format](https://github.com/typst/hayagriva/blob/main/docs/file-format.md). BibTeX files are not supported.
- The `recap` function doesn't work with more than three pages.
