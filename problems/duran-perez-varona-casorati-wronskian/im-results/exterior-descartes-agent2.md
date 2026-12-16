# Exterior Descartes rule and kernel-checked Christoffel jet induction (A2)

## Analytic theorem

Let μ be a positive measure supported in (-∞,c], with moments through degree 2K and at least K+1 distinct support points, and let p_n, 0≤n≤K, be its monic orthogonal polynomials. For any nonzero coefficient vector (a_0,...,a_K), the number of real zeros of f=Σ a_n p_n on [c,∞), counted with ordinary multiplicity, is at most the number of sign changes in the coefficient vector after zero entries are deleted. This holds for arbitrary finite degree selection by inserting zero coefficients. Reflection gives the corresponding left bound with signs (-1)^n a_n. This is stronger than the nonsingularity of every square exterior Wronskian and every exterior confluent collocation matrix.

Proof: at any root r≥c write b_n=a_n p_n(r), P_n(x)=p_n(x)/p_n(r). Positivity p_n(r)>0 follows from the usual elementary sign-changing-root orthogonality argument, including a finite support endpoint. The root means Σ b_n=0. For s_j=Σ_{i=0}^j b_i, summation by parts gives f(x)=-Σ_{j=0}^{K-1}s_j(P_{j+1}(x)-P_j(x)). The Christoffel identity of the pinned manuscript turns this into (x-r)Σ_{j=0}^{K-1}(-s_j/p_{j+1}(r))q_j(x), with q_j monic for positive measure (r-t)μ(dt). Every denominator is positive. The transformed measure has at least K distinct support points, since at most r itself is lost, and finite moments through order 2K-1. Thus the new polynomial meets the same hypotheses at degree K-1 and remains nonzero.

If nonzero proper prefixes have an alternating chain of length h, choose an entry of the first sign in the first prefix; every successive opposite-sign prefix forces an entry of the new sign in the intervening disjoint interval. Since the total is zero, the suffix beyond the last prefix contains an entry of opposite sign to that prefix. This gives an alternating original chain of length h+1. Therefore the coefficient variation drops by at least one (reversing all signs and positive rescaling do not change variation). Divide at one exterior root at a time, retaining multiplicities, with the original c still a valid upper support bound. All remaining exterior roots persist in the quotient and the degree falls by one. Induction proves the claim. In particular a nontrivial combination of k distinct degrees has at most k-1 exterior zeros counted with multiplicity; hence no k-by-k confluent evaluation matrix can be singular when its columns comprise total jet multiplicity k at exterior nodes.

## Lean certificate

`sims/DPVExterior2.lean.gz`, compressed Git blob `f236fadbb2cb0205b64c8c02858121d5d48028e7`, uncompressed Git blob `5b46fb7e69120182556658d356d454a0af04f7af`. 354 lines. Reproduce with `gzip -dc sims/DPVExterior2.lean.gz >/tmp/DPVExterior2.lean; lean /tmp/DPVExterior2.lean` (Lean 4.36.0-rc2, Std only).

The abstract SignedRing interface lists elementary ordered-ring sign and algebra identities explicitly; no determinant, orthogonality, or main result is assumed. The actual Christoffel measure recurrence is an analytic input to JetSystem. At fixed exterior r set P(s,n,j) to the normalized jth Taylor coefficient of the degree-n monic OPS for (r-t)^s μ. Then P(s,n,0)=1 and P(s,n+1,j+1)-P(s,n,j+1)=w(s,n)P(s+1,n,j), with positive w=p^(s+1)_n(r)/p^(s)_{n+1}(r). All needed indices s+n≤K are available by support/moment count. The kernel proves:
- sum_by_parts: exact finite Abel summation identity.
- lift_prefix_chain: zero-total prefix variation lifts to a chain one longer.
- vanishing_forces_variation: r vanished normalized jets force an alternating chain of r+1 nonzero coefficients.
- alt_support_bound: a chain cannot exceed the number of selected degrees.
- sparse_jet_independence: k consecutive vanishing jets of a combination supported on k degrees imply every coefficient zero.

All five axiom reports contain only propext, Quot.sound, Classical.choice; successful execution, no sorry or custom axioms. The last theorem is precisely injectivity of the square selected-degree jet matrix, conditional on the explicitly proved Christoffel recurrence. The measure construction, ordered-real-field interpretation and general multiple-node induction are not fully kernel formalized.

This is a companion strengthening of C2.2, not another original conjecture count. The independent priority/review gate for the pinned C2.2 proof remains pending. Classical exterior total positivity and generalized Descartes rules may already imply this strengthening; no novelty claim beyond the direct proof.
