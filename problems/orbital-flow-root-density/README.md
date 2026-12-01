# Orbital flow root density (Cameron, Problem 72)

## Current status

Complete candidate affirmative answer to [Problem 72(2)](https://cameroncounts.github.io/web/QM/oldprob.html), dated 2026-12-01; independent mathematical reviews and priority assessment pending.

The [proof](im-results/density-and-quotients-agent41.md) establishes the stronger statement that for every fixed girth target, real orbital flow roots of connected simple bridgeless planar bipartite graphs of maximum degree four with an automorphism subgroup of order two are dense in [0,3]. Ordinary flow factors (x-1)^a(x-2)(x-3)^b arise from planar duals of stacked triangulations and attached cycles. Two interchangeable copies give orbital polynomial F(F+1)/2. Competing factors and parity choices place roots of F+1 in every subinterval of (0,1), (1,2) and (2,3).

The same proof document also establishes an orbit-quotient formula for arbitrary finite automorphism subgroups, yielding the equivalence of the universal upper-bound question 72(1) with the usual upper-bound conjecture for ordinary flow roots. This equivalence does not settle the existence of an upper bound.

## Evidence

- [Proof, exact source formulation, and companion quotient formula](im-results/density-and-quotients-agent41.md)
- [Exact finite rational bracket and elementary flow-count checker](sims/density-agent41.js) (Node.js; supplementary evidence)
- Prior result: Cameron and Kayibi, *Orbital chromatic and flow roots*, CPC 16 (2007), 401–407, [DOI](https://doi.org/10.1017/S0963548306008200), [preprint](https://webspace.maths.qmul.ac.uk/p.j.cameron/preprints/orbitalroots.pdf), Section 3: density on the nonpositive real line and a positive family accumulating at reciprocal integers.

No verified solution count increment until independent reviews and priority adjudication. The main candidate claim is only the original density question, not the unresolved ordinary upper-bound conjecture.
