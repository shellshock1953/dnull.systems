pandoc := "docker run --rm -u $(id -u):$(id -g) -v $PWD:/data pandoc/core:3.7.0.2"

# Build notes/*.md into notes/dist (commit the result: ArgoCD serves it as is)
build: check-leaks
    #!/usr/bin/env bash
    set -euo pipefail
    rm -rf notes/dist && mkdir notes/dist
    for f in notes/*.md; do
      name=$(basename "$f" .md); lang=${name##*.}; slug=${name%.*}
      [ -f "notes/$slug.uk.md" ] && [ -f "notes/$slug.en.md" ] || { echo "$slug needs both .uk.md and .en.md" >&2; exit 1; }
      [ "$slug" = index ] && slug=
      {{pandoc}} "$f" --template notes/template.html --toc --toc-depth 2 --no-highlight \
        -V lang="$lang" -V "$lang"=1 -V slug="$slug" -o "notes/dist/$lang.${name%.*}.html"
      grep -q "^      - notes/dist/$lang.${name%.*}.html$" kustomization.yaml || { echo "add notes/dist/$lang.${name%.*}.html to kustomization.yaml" >&2; exit 1; }
    done
    ./scripts/check-leaks.sh

# Fail if a note contains private data (internal hosts, IPs, tokens, emails)
check-leaks:
    ./scripts/check-leaks.sh

# Serve the site on http://localhost:8080 with the production nginx config
preview: build
    docker run --rm -p 8080:8080 -v $PWD/index.html:/usr/share/nginx/html/index.html:ro -v $PWD/404.html:/usr/share/nginx/html/404.html:ro -v $PWD/notes/dist:/usr/share/nginx/notes:ro -v $PWD/deploy/default.conf:/etc/nginx/conf.d/default.conf:ro nginxinc/nginx-unprivileged:1.27-alpine
