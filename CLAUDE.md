# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is a Hugo-based personal website for Dominik Žárský, built using the Adritian theme. The site is bilingual (English, Czech) and features a single-page application design with sections for showcase, about, education, experience, skills, and portfolio.

## Technology Stack

- **Hugo**: Static site generator (v0.151.0+extended)
- **Theme**: Adritian Free Hugo Theme (v1.7.32) from github.com/zetxek/adritian-free-hugo-theme
- **CSS Framework**: Bootstrap 5.3.7 (loaded via npm)
- **Build Tools**: PostCSS with Autoprefixer for CSS processing
- **Module System**: Hugo Modules (go.mod based)

## Common Commands

### Development
```bash
hugo server -D           # Run development server with drafts
hugo server              # Run development server (production-like)
```

### Building
```bash
hugo                     # Build site to public/ directory
hugo --minify           # Build with minification (recommended for production)
```

### Dependencies
```bash
npm install              # Install Bootstrap and build dependencies
hugo mod get -u          # Update Hugo theme module
hugo mod tidy            # Clean up go.mod/go.sum
```

### Docker
```bash
docker build -t dzarsky-website .    # Build Docker image
docker run -p 80:80 dzarsky-website  # Run containerized site
```

## Architecture

### Content Structure

Content is organized in language-specific markdown files with frontmatter:

- `content/home/` - Main homepage sections using shortcodes (home.md, home.cs.md)
- `content/experience/` - Job entries (job-1.md, job-2.md, etc.) with Czech variants
- `content/education/` - Educational background
- `content/projects/` - Portfolio projects
- `content/skills/` - Skills showcase with proficiency levels
- `content/client-work/` - Client project showcases
- `content/footer/` - Footer/contact content

### Hugo Configuration

The site uses `hugo.toml` for configuration with these key features:

- **Module mounts**: Bootstrap assets are mounted from node_modules into Hugo's asset pipeline
- **Multi-language**: Two languages configured (en, cs) with separate menus and i18n files
- **Build stats**: Enabled for SCSS processing (writeStats = true)
- **Minification**: Configured for CSS, HTML, JS, JSON, SVG, XML
- **Base URL**: https://dzarsky.eu/

### Theme Integration

The theme is loaded as a Hugo module (not via git submodules). Theme customization is done through:

- Local overrides in `layouts/`:
  - `layouts/partials/about.html` - Removed target="_blank" from CV download button
  - `layouts/partials/experience-description.html` - Removed target="_blank" from experience buttons
  - `layouts/skills/list.html` - Removed percentage bars, added proficiency levels
- Custom CSS in `assets/css/custom.css` - Icon sizing for social media links
- Module mounts for Bootstrap integration
- Configuration in hugo.toml params sections

### Shortcodes

The theme provides extensive shortcodes used throughout content/home/home.md:

- `showcase-section` - Hero section with image and social links
- `platform-links` with nested `link` - Social media icons (GitHub, LinkedIn)
- `about-section` - About section with profile image and CV download
- `education-list`, `experience-list` - Dynamic content from respective folders
- `experience-section` - Job experience showcase
- `client-and-work-section` - Portfolio display

### Asset Pipeline

Bootstrap SCSS is compiled through Hugo's asset pipeline:

1. Bootstrap source loaded from node_modules via module mounts
2. Theme's SCSS imports Bootstrap and customizes it
3. PostCSS applies autoprefixer for browser compatibility
4. Hugo minifies output when building

## Development Notes

- Custom layouts override theme defaults in `layouts/` directory
- Content is the primary development surface using markdown + shortcodes
- Language variants use .cs.md suffix for Czech translations
- Menu configuration is per-language in hugo.toml [languages.XX.menus]
- i18n translations in `i18n/en.yaml` and `i18n/cs.yaml`
- Images stored in `static/images/` and referenced in content
- Custom CSS in `assets/css/custom.css` is processed through Hugo pipeline
- Skills section uses proficiency levels: Proficient, Advanced, Basic (Profesionální, Pokročilý, Základní in Czech)
- Links open in same tab (target="_blank" removed from internal navigation)
- Docker support with multi-stage build (Hugo builder + Nginx)
