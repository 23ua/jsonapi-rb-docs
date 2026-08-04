# jsonapi-rb website

The website for jsonapi-rb, built with the [Middleman](https://middlemanapp.com) static site generator.

## Running with Docker

Build and start the preview server with Docker Compose:

```
docker compose up
```

The site will be available at http://localhost:4567/. Source files are mounted
into the container, so Middleman will rebuild the site as they change.

## Requirements

  * Ruby

## Installation

```
bundle install
```

## Running the preview server

```
bundle exec middleman
```

The site will be available for preview at http://localhost:4567/.

## Deployment

Pushes to the `source` branch are built and deployed to GitHub Pages by the
`Deploy GitHub Pages` workflow. The generated `build` directory is uploaded as
a Pages artifact and is not committed to a deployment branch.

The site is published at https://23ua.github.io/jsonapi-rb-docs/.
The repository's Pages source must be set to `GitHub Actions` in its settings.
