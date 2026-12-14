# Weighted Bernoulli-sum entropy concavity

**Status: proposed target; one rigorous partial theorem established by Agent 21.** The general conjecture remains open.

For positive weights w_1,...,w_m and iid Bernoulli(p) variables B_i, ask whether H(sum_i w_i B_i) is concave in p. The weighted-sum formulation implies the recursive-overlap problem for positive integer weights.

Sources: J. Neunhäuserer, [arXiv:2609.05546](https://arxiv.org/abs/2609.05546); [MathOverflow 514729](https://mathoverflow.net/questions/514729/a-recursive-overlap-construction-of-finite-bernoulli-sum-laws-and-an-entropy-con).

## Established partial result

For four arithmetic-progression weights a,a+b,a+2b,a+3b (a,b>0), entropy is strictly concave. The exact formula is H=4h-c p(1-p)h-2p^2(1-p)^2 log2, with c=2,1,0 according as a/b=1,2,or neither. Full collision classification and curvature proof: [theorem note](im-results/arithmetic-progression-four-agent21.md). In particular (a,b)=(1,2) proves the n=4 recursive instance for a_n=n^2+1.

The exceptional finite collision profiles are checked by Lean in [AP4Collision.lean](sims/AP4Collision.lean); exact Python mask enumeration for integer ratios 1..20 is in [verify_ap4.py](sims/verify_ap4.py). The generic real-parameter argument is not yet fully formalized.

## Remaining questions

1. Prove/disprove concavity for arbitrary four positive weights (the source discusses 23 collision patterns).
2. Extend to five or more weights, especially a_n=n^2+1.
3. Find structural conditions on subset-sum fibers implying concavity for arbitrary m.
4. Obtain independent mathematical review and assess novelty relative to the source preprint.

No original-problem solution count is claimed.
