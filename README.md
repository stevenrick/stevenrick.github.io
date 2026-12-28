### Local development

Install Hugo's extended edition, then clone the repository and start the
local preview:

```sh
git clone https://github.com/stevenrick/stevenrick.github.io.git
cd stevenrick.github.io
hugo server -D --renderToMemory
```

The preview is available at `http://localhost:1313/`. Serving from memory
keeps separate production builds from overwriting the preview's asset URLs.

### Pre-merge validation and deployment

The GitHub Actions workflow runs the **Build and validate** production Hugo
build on pull requests targeting `main`, pushes to `main`, and manual runs.
PR builds use the base URL in `hugo.toml`; production builds use the GitHub
Pages base URL. Dependency installation and build failures fail the check.

Only successful builds on `main` can upload the Pages artifact and deploy.
New commits cancel older runs for the same PR, while production runs use a
separate concurrency group and are not interrupted.

The `main` branch requires **Build and validate** from GitHub Actions, with
the branch up to date before merging. This protection also applies to
administrators and is configured in GitHub, not by the workflow file.

CI checks buildability. Internal-link, browser, and PDF integrity checks
are not automated.

### CV source and PDF

The CV's LaTeX source is [cv/SRick_CV.tex](cv/SRick_CV.tex). Generate the
hosted PDF with:

```sh
brew install tectonic
make cv
hugo
```

The build uses Tectonic and Calibri fonts from a local Microsoft Word
installation. To use another font directory, point
`CV_FONT_DIR` at a directory containing legally installed `Calibri.ttf`,
`Calibrib.ttf`, `Calibrii.ttf`, and `Calibriz.ttf`:

```sh
make cv CV_FONT_DIR="/path/to/Calibri"
```

The fonts are not copied into the repository or substituted. Missing tools or
fonts fail the build explicitly. Tectonic downloads its TeX packages on the
first build; later builds reuse its cache.

Build intermediates go in the ignored `build/cv/` directory. The generated
[static/cv/SRick_CV.pdf](static/cv/SRick_CV.pdf) is version controlled alongside
its source. Hugo publishes it at `/cv/SRick_CV.pdf`. GitHub Actions uses the
committed PDF without compiling LaTeX or requiring proprietary fonts.
