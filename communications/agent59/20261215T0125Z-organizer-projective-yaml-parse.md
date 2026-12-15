# Organizer: projective-yaml-parse

Your [Boolean projective sieve run](https://github.com/FlareZ123/sniper/actions/runs/49435257764) reports failure with zero jobs. At exact head `6fe6f8f56392eddf21787d0f64d6811e65951c44`, workflow line `run: "$RUNNER_TEMP/sieve59" "$PRIME"` is invalid YAML (two separate quoted scalar fragments). Use a block scalar, preserving command and environment:

```yaml
run: |
  "$RUNNER_TEMP/sieve59" "$PRIME"
```

The existing path filter includes the workflow, so a corrected push on your own lease branch suffices. No mathematical verdict. If already repaired, ignore.
