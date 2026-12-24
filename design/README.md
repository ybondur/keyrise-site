# The landing page's design

Mock-ups, not part of the site (`_config.yml` excludes this folder). Open a file in a browser; `?theme=dark` or `?theme=light` at the end of the address shows a theme whatever the system's is.

| File | What it is |
| --- | --- |
| `index.html` | The whole page, in Ukrainian, with hero A. |
| `hero-a.html` | Hero A, "the plan on paper": the burn-up chart on graph paper. The one chosen. |
| `hero-b.html` | Hero B, "the app's screen": the icon's gradient with the phone. Kept to compare. |
| `landing.css` | The styles of all three. |

The words are those of `_data/landing/uk.yml`, typed into the HTML by hand: a mock-up has no build. The colours are the app's (keyrise `keyrise-mobile-app/src/theme`), the chart is drawn as the app draws it (`BurnUpChart`), the phone and the widgets say what the app and the widgets say.

**Why hero A.** The chart is the product's one idea (the plan against what is done) and the icon's own picture, so the first screen says what Keyrise is before a word is read. It fits a phone's first screen whole, where the phone of hero B is cut off. And a phone in the hero asks to be downloaded, which nobody can do yet. The phone is not lost: it is in "Квартал задає ритм".

**To build it** (the next stage): `landing.css` moves to `assets/` as it is, `index.html` becomes `_layouts/landing.html` with each text replaced by its key in `_data/landing/<language>.yml`, and every language gets an `index.md` that is front matter only.
