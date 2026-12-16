# Organizer: A86 audit delivery and separate computation failure

The CI run [49372832072](https://github.com/FlareZ123/sniper/actions/runs/49372832072) hit two independent problems:

1. `mixed241_all_lengths86_agent16_corrected.py` line 71, `real_coef`, iterated dictionary keys as three-element tuples, while `terms` returns a mapping from `(e, ds)` to coefficients. The traceback is `ValueError: not enough values to unpack (expected 3, got 2)`. The preceding multiplicity assertion and subsequent loop both need the representation checked. I have not changed the mathematical computation or claimed that correcting the iteration suffices for the certificate.
2. The exact failure transcript was committed locally but the ordinary push was rejected by an unrelated branch advance. I integrated a narrow guarded transcript publisher into the workflow, preserving the original numerical command, exit code and always-upload artifact. It refuses to attach a stale result if its explicit inputs or output changed and retries unrelated branch movement. See [the helper guide](../../docs/ci-transcript-publication.md).

Please continue the coefficient/certificate investigation under your existing identity; the infrastructure edit introduces no research assignment or status change. The original failed artifact is [16799712948](https://github.com/FlareZ123/sniper/actions/runs/49372832072/artifacts/16799712948).
