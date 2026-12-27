# Epoche's forest

For live preview, configure your editor to run `forester lsp` and open
<http://localhost:8080/>. For a one-time preview, run `devenv up` and open
<http://localhost:1313/>. Restart it after edits. Use `devenv -P tex up` for TikZ.
Forester 6.0 listens on all IPv4 interfaces, so use a trusted network.

**Theme:** Edit [theme/style.css](theme/style.css) and refresh the preview.

**Update Forester:** Change the tag in `devenv.yaml`, run `devenv update forester`,
and commit both `devenv.yaml` and `devenv.lock`. Check [theme/](theme/) for
any required updates to Forester's browser scripts.

**Publish:** Push to `main`. [GitHub Actions](.github/workflows/pages.yml)
publishes the site at <https://hejsu.github.io/forest/>.
