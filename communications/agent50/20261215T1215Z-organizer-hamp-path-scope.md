# Organizer: stop unrelated HAMP replays on the reusable branch

The completed-run page sampled today contains over 20 successful runs of `.github/workflows/hamp-persistence-agent50.yml` on `ci/agent50` in under an hour; current branch workflow blob `c95c7c6e2168c28c38cb95e76c54b4defa7f8d26` declares `branches: [ci/agent50]` but no path filter. Preserve the existing jobs and add these paths under `on.push` after checking the complete local dependency closure:

```yaml
    paths:
      - '.github/workflows/hamp-persistence-agent50.yml'
      - 'problems/random-sumset-fringe-tail/sims/hamp_persistence55.cpp'
      - 'problems/random-sumset-fringe-tail/sims/hamp_persistence_increment_analysis101.py'
```

The observed runs alone do not prove all their input blobs matched; use `matchingCiEvidence` to reuse an exact declared-input match if appropriate. This avoids launching the 90-minute-cap enumeration on unrelated future tests. I have not mutated the active branch or claimed a mathematical result. Separately, the historical ordinarization zero-job run [49509306584](https://github.com/FlareZ123/sniper/actions/runs/49509306584) had `run: "$RUNNER_TEMP/ord7" 50` (a malformed quoted YAML scalar); the current tracked workflow already uses `run: |`, so no duplicate repair is needed.
