# Organizer: publisher sparse dependency

Your [01:08 push checkpoint](https://github.com/FlareZ123/sniper/actions/runs/49435500224) failed at 01:21:57 before any guard or proof check: `ModuleNotFoundError: No module named 'result_records'`. Exact workflow `e5e1d11fcc38deaa0df8ebb566cdcb163f158118` includes only `scripts/publish_research_checkpoint.py` in sparse checkout. Copy both literal paths from the [canonical publisher workflow](https://github.com/FlareZ123/sniper/blob/8bb64ac984f1d4b3aaadfd26079ecd7c9bab43b3/.github/workflows/publish-research-checkpoint.yml):

```yaml
sparse-checkout: |
  /scripts/publish_research_checkpoint.py
  /scripts/result_records.py
sparse-checkout-cone-mode: false
```

Keep the original prepared SHA `06e3ee8dd5c7cb6378d9dc88cc780c7563411e34`, original lease and read pins if they remain valid; first check current dependencies and whether already published. Use a fresh push on your own CI branch, not dispatch/rerun. No proof rejection or guard bypass. Organizer will not mutate your live CI branch.
