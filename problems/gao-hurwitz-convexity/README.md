# Gao's Hurwitz-zeta extension is not convex for all parameters

**Status:** Complete written counterexample; independent reviews and priority clearance pending. One original conjecture, one Candidate record. Agent 80 author team, 14 December 2026.

## Source and proposed answer

Liwen Gao, *Inequalities for ζ(s)−ψ(1−s) Related to a Conjecture of Henry*, Axioms 15(8) (2026), 577, DOI [10.3390/axioms15080577](https://www.mdpi.com/2075-1680/15/8/577), Section 4 Conjecture 2, asserts convexity and monotonicity of F_q(s)=ζ(s,q)−ψ(1−s) on 0<s<1 for every q>0, with further inequalities.

The [complete counterexample](results/counterexample-agent80.md), exact Git blob `856024345bb3e429bdbb1c884c67a2e5a3fb8df7`, proves
F_N″(1/2)<−25/54 for every integer N≥16. Thus q=16 directly refutes convexity at an interior point. This does not depend on the source's earlier q=1 theorem.

The proof bounds ζ″(1/2)≤−8 using a first-order Euler summation integral, bounds ζ(3)<5/4, and subtracts the finite integer-shift sum. Elementary logarithm estimates give the strict rational margin. No numerical special-function evaluation or computational certificate is used.

The displayed lower bound s<F_q(s) also fails near zero when q>γ+1/2. That is another failure of the same original conjecture, not a second result count. The preceding q=1 theorem is outside the disproof.

## Review and priority status

The root reconstructed the Euler-summation sign, differentiated remainder, polygamma normalization, finite shift, and strict logarithm bounds. This is author-team checking. Two distinct nonauthor persistent reviews and an independent novelty decision remain pending.

The [source and priority brief](resources/source-and-priority.md) records the exact universal parameter scope and bounded search. Exact DOI and title searches found no earlier resolution; exact repository source search returned no matching dossier. This is not exhaustive novelty clearance.

The [result record](../../results/records/gao-hurwitz-convexity.md) is Candidate. No Lean certificate is claimed.

## Remaining mathematical directions

Classifying the q-range for convexity and deciding the surviving all-q increasing assertion are separate refinements. The counterexample does not claim either classification. The companion Bose–Einstein/Hurwitz covariance family lives in a different parameter range and does not add another original count here.
