# Validate blue-build recipes with the blue-build CLI (schema + module checks)
[group("build")]
@validate:
    for f in recipes/recipe-*.yml; do \
        podman run --rm --entrypoint bluebuild -v {{ justfile_directory() }}:/repo:Z -w /repo \
            ghcr.io/blue-build/cli:latest validate --all-errors "$f" || exit 1; \
    done

# Fast local image build (~8 min vs ~25 in CI). Uses the bluebuild CLI binary
# extracted from ghcr.io/blue-build/cli (~/bin/bluebuild) with host buildah.
[group("build")]
@build RECIPE="recipes/recipe-bazzite-tower-hyprland.yml":
    ~/bin/bluebuild build --build-driver buildah --run-driver podman {{ RECIPE }}
