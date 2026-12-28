### Setup Local Dev


git clone [repo]

git submodule update --init

hugo server -D

### CV source and PDF

Edit [cv/SRick_CV.tex](cv/SRick_CV.tex), then rebuild the hosted PDF:

```sh
brew install tectonic
make cv
hugo
```

The build uses Tectonic (verified with 0.17.0) and the original Calibri fonts
from a local Microsoft Word installation. On another machine, point
`CV_FONT_DIR` at a directory containing legally installed `Calibri.ttf`,
`Calibrib.ttf`, `Calibrii.ttf`, and `Calibriz.ttf`:

```sh
make cv CV_FONT_DIR="/path/to/Calibri"
```

The fonts are not copied into the repository or substituted. Missing tools or
fonts fail the build explicitly. Tectonic downloads its TeX packages on the
first build; later builds reuse its cache.

Build intermediates go in the ignored `build/cv/` directory. Keep the generated
[static/cv/SRick_CV.pdf](static/cv/SRick_CV.pdf) version controlled alongside its
source so the existing Hugo deployment can publish it at `/cv/SRick_CV.pdf` without
requiring proprietary fonts on GitHub Actions. Run `make cv` before starting
Hugo to preview the PDF locally. Review and commit both source and PDF after
each CV change.

The website's Full CV link points to the repository-hosted PDF rather than
Google Drive. This migration preserves the DOCX's existing content, including
outdated dates and publication statuses; content updates are a separate step.
