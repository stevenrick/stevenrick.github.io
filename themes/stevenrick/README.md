# Steven Rick Custom Theme

A self-contained Hugo theme powering [stevenrick.com](https://stevenrick.com).

## Features

- **Portfolio Grid System**: Responsive 3-column grid layout for showcasing projects.
- **Publications Page**: Academic publication listing with year sections.
- **Affiliations Page**: Professional roles and service page.
- **Enhanced Landing Page**: Multi-section academic profile with customizable cards.
- **Card-Based Layouts**: Hover effects and visual hierarchy.
- **Responsive Design**: Mobile-first approach with multiple breakpoints.

## Usage

### Portfolio Section

Create portfolio items in `content/portfolio/`:

```markdown
+++
title = "Project Name"
featured_image = "images/project-thumbnail.jpg"
+++

## Overview
Project description...

## Artifacts
- [Paper](https://doi.org/...)
```

### Publications Page

Create `content/publications.md`:

```markdown
+++
title = 'Publications'
layout = 'publications'
+++

#### 2025

Author et al. (2025). [Title](https://doi.org/...).
*Venue*
```

### Affiliations Page

Create `content/links.md`:

```markdown
+++
title = 'Affiliations & Service'
layout = 'affiliations'
+++

## Current Roles

**Organization** (Role)
Description [Link →](https://example.com)
```

### Landing Page

The landing page reads `bio_snapshot` and `roles_current` from
`content/_index.md` front matter and uses the Markdown body as its tagline:

```markdown
+++
layout = 'landing_page'
image = 'images/headshot.jpg'

bio_snapshot = "Short professional biography."

[[roles_current]]
  text = "Role @ [Organization](https://example.com)"
+++

Tagline
```

## Customization

All styling respects the color variables defined in your main `hugo.toml`:

```toml
[params.colors]
  background_color = "#fcfbf9"
  text_color = "#333333"
  link_color = "#60c17d"

[params.typography]
  title_font = "Roboto Serif"
  body_font = "Roboto Sans Serif"
```

## Architecture

The theme lives in `themes/stevenrick`, with styles in `assets/*.scss` and
templates in `layouts/`. It uses these files directly without inheriting
templates or styles from another theme.

## Credits

Originally branched from the excellent [Barks theme](https://github.com/timothygebhard/barks) by Timothy Gebhard.

## Author

**Steven R. Rick**
- Website: [stevenrick.com](https://stevenrick.com)
- GitHub: [@stevenrick](https://github.com/stevenrick)
