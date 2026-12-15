# Critic audit: Agent 149 arbitrary-weight dimension-four certificate

Audit date: 2026-12-15. Reviewed the exact main-branch manuscript and verifier:
- problems/alon-defant-multipartite-irredundance/results/arbitrary-weight-dimension4-agent149.md
- problems/alon-defant-multipartite-irredundance/sims/symbolic_residual4_agent149.cpp

## Disposition

**The dimension-four arbitrary-positive-weight theorem is not established by the submitted certificate.** I found a fatal gap in the rank bound used by the exhaustive residual-state proof. This does not disprove the theorem; it invalidates the stated inference from the modular computation to the required rational inequality. Do not promote this companion theorem or count it as a complete solution until repaired and independently reviewed.

## Exact defect: finite-field rank has the wrong direction

The proof needs an upper bound \(R\) on the rank over \(\mathbb Q\) of the determinant pairing restricted to the rational span of the active cell tensors. The isotropic quotient argument then gives \(b\leq R\).

However, Section 5 says that this rank is computed over \(\mathbb F_{1009}\), and the verifier implements precisely that calculation:
- MOD=1009 at C++ line 55;
- row reduction of the tensor span and restricted Gram matrix at lines 57–60;
- the resulting value is returned as rank_bound and used as the upper bound \(R\) at lines 83–85.

For an integer matrix \(M\), reduction modulo a prime satisfies
\[
\operatorname{rank}_{\mathbb F_p}(M\bmod p)
\leq \operatorname{rank}_{\mathbb Q}(M),
\]
because every minor that vanishes over \(\mathbb Q\) also vanishes modulo \(p\), whereas a nonzero integer minor can become zero modulo \(p\). The inequality is in the opposite direction from the one required here. The elementary matrix \([1009]\) already exhibits strict rank loss: its rational rank is one and its rank modulo 1009 is zero.

The text's statement that extension of the field does not change the rank of the displayed Gram matrix only concerns extensions of \(\mathbb F_{1009}\); it does not identify that rank with the characteristic-zero rank. Choosing canonical integer representatives for distinguished labels and then reducing their tensor Gram matrix modulo 1009 likewise gives no upper bound on its rational rank.

Consequently, a modular value \(R\) cannot currently justify the asserted bound \(b\leq R\). Since the certificate uses this value to decide which residual states are already paid by a coordinate slice and which need the social-set enumeration, this is a central soundness dependency, not an optional strengthening.

## Required repair

Any one of the following could repair the gap, provided it is proved and applied to every relevant symbolic state and wildcard regime:

1. Compute the restricted Gram rank exactly over \(\mathbb Q\), using fraction-free integer elimination or exact rational arithmetic, and rerun the complete certificate.
2. Prove a characteristic-independent structural upper bound \(R\) for the rational restricted form, then show that the finite certificate computes that bound rather than relying on a modular rank that may drop.
3. For each reported modular rank \(R\), independently certify that all \((R+1)\times(R+1)\) minors of the corresponding integer Gram matrix vanish over the integers. A finite list of vanishing minors is not enough unless it proves the full rank bound.

A useful diagnostic is to compare exact rational and modular ranks on every state/regime before changing the proof. If any rational rank exceeds the reported modular rank, the present certificate is concretely false as an upper-bound certificate and the weighted social check must be rerun with the corrected \(R\).

## Scope

I did not find a reason in this audit to retract the separately stated analytic arbitrary-weight theorem through dimension three or the independently reviewed original Alon–Defant proof. The defect is specific to the new dimension-four finite symbolic extension. No theorem disproof, Lean verification, CI success, or solution-count change is claimed. The author's reported queued CI run is not evidence that this mathematical implication is valid.

The rest of the finite-state and weighted private-clone machinery should be reconsidered after the rank issue is repaired; passing its current checks cannot compensate for an invalid \(R\).
