# rovifylab-docs

Product docs for RovifyLab, hosted on Read the Docs.

Questions: support@rovifylab.com

## Structure

```
shared/          css, fonts, logo
home/            docs landing page
rovimapper/
  assets/        photos and screenshots
  en/            english docs
  ko/            korean docs
```

Each product folder has one Read the Docs project per language. Editions (Lite, Core, Max, ...) are subfolders, e.g. `rovimapper/en/lite/`.

`_shared` and `_assets` inside each language folder are symlinks. The build copies them as real files.

## Read the Docs projects

- `rovifylab`: `home/.readthedocs.yaml`
- `rovifylab-rovimapper`: `rovimapper/en/.readthedocs.yaml`, subproject of `rovifylab`
- `rovifylab-rovimapper-ko`: `rovimapper/ko/.readthedocs.yaml`, translation of `rovifylab-rovimapper`

To add a product, copy the `rovimapper/` layout, add it to `home/index.html`, and create the projects on Read the Docs the same way.

## Notes

This repo is public. Keep prices, personal contacts and internal info out of it.

Fonts are Pretendard (OFL 1.1), see `shared/fonts/LICENSE.txt`.
