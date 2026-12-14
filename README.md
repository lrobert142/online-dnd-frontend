# Online D&D Frontend

Written entirely in [Jekyll](https://jekyllrb.com/)

## Quickstart

1. [Install Jekyll](https://jekyllrb.com/docs/installation/macos/)
2. [Install ImageMagick](https://imagemagick.org/download/)
3. Regenerate images via `./regenerate-images.sh`
    1. You can skip this if you have not changed any images since the last time they were regenerated
4. Install deps via `bundle install`
5. Build and run locally via `bundle exec jekyll serve --livereload`
6. Open [http://127.0.0.1:4000](http://127.0.0.1:4000) with your browser to see the result.

## GitHub Workflows

Building and deploying the website files is handled via [GitHub Actions](https://github.com/features/actions) with the workflows visible at `.github/workflows/jekyll.yml`. Once data is pushed to `main` (or merged via a PR to `main`) it will automatically compile everything, including images. This is why images are gitignored.

### Act

If you make a change to a workflow, please run `act push` to test your changes locally and see if they will work, rather than waiting for a failing deployment notification. This is particularly required when using third-party actions as sometimes upstream actions/libraries may break (https://github.com/mfinelli/setup-imagemagick/issues/574, for example).
- See [act's docs](https://nektosact.com/introduction.html) for more information, including installation instructions.

If you see an error like "❌  Failure - Main Upload artifact", you can ignore it. This is just because it has nowhere 'real' to upload it. If we get to this point, things should be smooth sailing.
