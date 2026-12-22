#!/bin/sh
# Run from the repository root. Cargo 1.100 added stable publish-age filtering.
set -eu

age='3 days'
for project in . formal/check fuzz experiments/python-fuzzing experiments/python-fuzzing/fuzz; do
    CARGO_REGISTRY_GLOBAL_MIN_PUBLISH_AGE="$age" cargo +1.100.1 update --manifest-path "$project/Cargo.toml"
done
for project in . python experiments/python-fuzzing; do
    uv lock --project "$project" --upgrade --exclude-newer "$age"
done
