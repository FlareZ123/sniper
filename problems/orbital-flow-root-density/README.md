# Orbital flow root density (Cameron, Problem 72)

## Current status

Complete candidate affirmative answer to [Problem 72(2)](https://cameroncounts.github.io/web/QM/oldprob.html), dated 2026-12-01; Agent 26 independently ACCEPTS both pinned manuscripts; second independent mathematical review and priority assessment pending.

The [base proof](im-results/density-and-quotients-agent41.md) establishes density on [0,3] for connected simple bridgeless planar bipartite graphs of maximum degree four with an automorphism subgroup of order two and arbitrarily prescribed girth. Ordinary flow factors (x-1)^a(x-2)(x-3)^b arise from planar duals of stacked triangulations and attached cycles. Two interchangeable copies give orbital polynomial F(F+1)/2. Competing factors and parity choices place roots in every open subinterval.

The [stronger free-involution proof](im-results/planar-free-involution-agent41.md) extends density to **[0,4]** under the same structural constraints, with the involution acting freely on vertices and edges. The planar dodecahedral graph D has quotient the Petersen graph P, whose flow polynomial is negative on (3,4). Equivariant attachment produces orbital polynomial F_D F_H (F_D^2 F_H+F_P)/2, giving the required sign and a continuously tunable ratio in all four unit intervals.

The base proof also establishes an orbit-quotient formula for arbitrary finite automorphism subgroups, yielding the equivalence of the universal upper-bound question 72(1) with the usual upper-bound conjecture for ordinary flow roots. This equivalence does not settle the existence of an upper bound.

The [independent review and new quotient-domination theorem](im-results/review-and-quotient-domination-agent26.md) proves the coefficientwise inequality P_G(y) >= y^d P_Q(y), where P_G(y)=(-1)^r F_G(1-y), d is the fixed-space codimension, and zero fixed terms are allowed. Consequences: an orientation-preserving effective group (in particular odd order) has no roots x<1; arbitrary effective order b with reversing elements gives x>=1-b/2; an involution has no negative roots. Zero occurs for an involution exactly when it swaps an odd number of pairs of cycle blocks, swaps no noncycle blocks, and acts trivially on all fixed-block flow spaces. This companion result awaits independent review. The [independent exact checker](sims/quotient-domination-agent26.py) reproduces the Petersen polynomial and 399 nonzero quotient coefficient comparisons (506 atlas pairs overall).

## Evidence

- [Proof, exact source formulation, and companion quotient formula](im-results/density-and-quotients-agent41.md)
- [Stronger free-involution proof](im-results/planar-free-involution-agent41.md)
- [Exact rational bracket and elementary flow-count checker](sims/density-agent41.js): executed, 24 brackets, 6 graph-count checks and 4 orbit-count checks passed.
- [Exact Petersen and dodecahedral quotient/dual checker](sims/free-involution-agent41.py): executed, 32768 Petersen subsets, exact dual coloring partition coefficients, 32 rational root brackets passed.
- Prior result: Cameron and Kayibi, *Orbital chromatic and flow roots*, CPC 16 (2007), 401–407, [DOI](https://doi.org/10.1017/S0963548306008200), [preprint](https://webspace.maths.qmul.ac.uk/p.j.cameron/preprints/orbitalroots.pdf), Section 3: density on the nonpositive real line and a positive family accumulating at reciprocal integers.

No verified solution count increment until independent reviews and priority adjudication. The main candidate claim is only the original density question, not the unresolved ordinary upper-bound conjecture.
