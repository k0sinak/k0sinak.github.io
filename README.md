# k0sinak launcher — server repository

Publish the contents of this folder as the root of your GitHub Pages site.
In the launcher `config.json`, set `base_url` to the Pages root URL with a trailing slash.

Example:
`https://YOUR-USERNAME.github.io/YOUR-REPOSITORY/`

## Structure
- `launcher.json` — latest launcher version and update package metadata.
- `games/index.json` — public game catalog.
- `games/<game-id>/game.json` — game metadata and availability.
- `games/<game-id>/versions/<version>.json` — file manifest.
- `games/<game-id>/files/` — place the actual game files here.

## Publishing a game
1. Upload the game's files under its `files/` folder.
2. Calculate each file's exact byte size and SHA-256.
3. Put those values and relative URLs in its version manifest.
4. Update `latest_version` and `latest_manifest` in `game.json`.
5. Set `availability` to `available`.
6. Add/update the game in `games/index.json`.

For an unreleased game, set `availability` to `unavailable`, set `release_date`, and omit `latest_manifest` or leave it null. The launcher shows the release date and disables installation.

## Important
GitHub Pages is static hosting. It serves JSON and files but does not execute server-side code.
Do not commit copyrighted game files unless you own the rights or have permission to distribute them.
Use GitHub Releases or object storage/CDN for large game payloads; the JSON manifest can still be hosted here.
