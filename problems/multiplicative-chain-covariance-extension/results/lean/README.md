# Exact Lean certificates for multiplicative covariance nonextension

## Eight-variable signed certificate

[MultiplicativeChainCertificate.lean](MultiplicativeChainCertificate.lean), blob `8a6e65b73a338932551918e155ff3ef0a57901df`, compiled and passed standard-kernel replay in [run 49318940228](https://github.com/FlareZ123/sniper/actions/runs/49318940228), using Lean 4.36.0-rc2 at source revision `2599633416111b25ffe5d325f109b8dba43d284f`.

The combined exact_certificate theorem has only propext as a transitive axiom. Compilation, kernel replay, and axiom-query phases each exited 0. Its case status was outside-allowlist because the request supplied an empty allowlist; no extra or custom axiom was hidden, and the whole batch was consequently marked failure. The separate partition proof in the same batch passed its declared standard-axiom set.

The source proves exact node quotients, cancellation of every incomparable covariance coefficient, and doubled Gram pairing -4.

## Twelve-variable nonnegative certificate

[MultiplicativeTwoSupportCertificate.lean](MultiplicativeTwoSupportCertificate.lean), blob `1519d1d351e8fc9f6ea1f09aa78232a5ffc20433`, checks the two-support example c4=c6=1/2 on twelve literal integer nodes. It records exact integer coefficient vectors, all incomparable-pair cancellations, and doubled Gram pairing -8*17^9.

This newly preserved source has not yet been remotely compiled. Its arithmetic agrees with the independently executed BigInt checker; that is not a Lean compilation claim.

## Eleven-variable nonnegative certificate

[MultiplicativeElevenVariableCertificate.lean](MultiplicativeElevenVariableCertificate.lean), blob `bda11144837c74b77a4e0c990eb0b33989adee4d`, verifies the smaller obstruction. It checks all actual node quotients, the exact three incomparable pairs, their cancelled coefficients, and doubled variance sum -7500. Compilation is pending for this newly preserved source.

## Formal scope

All three files import only Std and use kernel-reduced decidable arithmetic. They contain no admitted proof or custom axiom. The intended formal statements check finite integer certificates and their exact integer-ratio interpretation. The analytic all-chain positivity lemma, real variance implication, sharp thresholds, homogeneous characterization, and Möbius construction are established in the manuscripts and are not claimed to be formalized by these finite files.
