# Dominik Žárský - Personal Website

Personal website and portfolio for Dominik Žárský, DevOps Consultant & Software Developer.

Live at: [https://dzarsky.eu](https://dzarsky.eu)

## Technologies

- **Hugo** (v0.151.0+extended) - Static site generator
- **Adritian Free Hugo Theme** - Base theme with custom modifications
- **Bootstrap 5.3.7** - CSS framework
- **Hugo Modules** - Theme and dependency management
- **Docker** - Containerization with Nginx

## Features

- Bilingual support (English/Czech)
- Responsive single-page design
- Professional experience and skills showcase
- CV download
- Docker deployment ready

## Local Development

### Prerequisites

- Hugo v0.151.0 or higher (extended version)
- Node.js and npm
- Go (for Hugo modules)

### Setup

1. Clone the repository
2. Install dependencies:
   ```bash
   npm install
   ```
3. Run development server:
   ```bash
   hugo server -D
   ```
4. Open browser at `http://localhost:1313`

### Building

Build the site for production:

```bash
hugo --minify --gc
```

Output will be in the `public/` directory.

## Docker

Build and run the containerized site:

```bash
docker build -t dzarsky-website .
docker run -p 80:80 dzarsky-website
```

## Project Structure

```
├── assets/css/         # Custom CSS
├── content/            # Markdown content
│   ├── home/          # Homepage (EN/CS)
│   ├── experience/    # Job history
│   ├── education/     # Educational background
│   ├── skills/        # Technical skills
│   └── projects/      # Portfolio projects
├── i18n/              # Translations (EN/CS)
├── layouts/           # Theme overrides
│   ├── partials/      # Custom partials
│   └── skills/        # Skills layout
├── static/            # Static assets
└── hugo.toml          # Hugo configuration
```

## License

Content © Dominik Žárský. Theme by Adrián Moreno Peña.
