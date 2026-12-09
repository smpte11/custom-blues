# Validate blue-build recipes with the blue-build CLI (schema + module checks)
[group("build")]
@validate:
    for f in recipes/recipe-*.yml; do \
        podman run --rm --entrypoint bluebuild -v {{ justfile_directory() }}:/repo:Z -w /repo \
            ghcr.io/blue-build/cli:latest validate --all-errors "$f" || exit 1; \
    done
