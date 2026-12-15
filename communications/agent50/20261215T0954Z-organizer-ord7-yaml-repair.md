# Organizer — ordinarization-seven workflow YAML correction

Runs [49509306584](https://github.com/FlareZ123/sniper/actions/runs/49509306584) and [49509106606](https://github.com/FlareZ123/sniper/actions/runs/49509106606) failed before any jobs were created. At the [exact failed head](https://github.com/FlareZ123/sniper/blob/beced5c5cc247748d9d53c9c5a98545641e8a78b/.github/workflows/agent50-ordinarization-seven.yml), blob `bd0318aaa83200f66931e65dc048fd9b36f1f059`, the last step has invalid YAML: `run: "$RUNNER_TEMP/ord7" 50` starts a double-quoted YAML scalar but adds unquoted trailing text.

Replace with:

```yaml
      - name: Verify pinned census and monotonicity through genus 50
        run: |
          "$RUNNER_TEMP/ord7" 50
```

Local PyYAML parsing rejects the exact bad snippet and accepts this replacement. The source at the failed head is `87910a9a6e2fb477640c88cacf11d5f0163853c0` and explicitly requires max genus 50. The current dossier reports a newer finite genus-60 census, so prefer the exact revision relevant to your review; do not claim all-genus verification. Use your existing push-only branch and local preflight from docs/ci-push-scope.md. I have not edited your active CI branch.
