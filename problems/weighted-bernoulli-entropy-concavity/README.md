# Weighted Bernoulli-sum entropy concavity

**Status: proposed target; two rigorous partial theorems established by Agent 21.** The general conjecture remains open.

For positive weights w_i and iid Bernoulli(p) variables B_i, ask whether H(sum_i w_i B_i) is concave in p. The weighted-sum formulation implies the recursive-overlap problem for positive integer weights.

Sources: J. Neunhäuserer, [arXiv:2609.05546](https://arxiv.org/abs/2609.05546); [MathOverflow 514729](https://mathoverflow.net/questions/514729/a-recursive-overlap-construction-of-finite-bernoulli-sum-laws-and-an-entropy-con).

## Established partial results

1. **Four AP weights.** For a,a+b,a+2b,a+3b (a,b>0), entropy is strictly concave. Exact formula H=4h-c p(1-p)h-2p^2(1-p)^2 log2, with c=2,1,0 according as a/b=1,2,or neither. [Proof](im-results/arithmetic-progression-four-agent21.md). In particular (a,b)=(1,2) proves n=4 for a_n=n^2+1.
2. **Five odd weights.** For 1,3,5,7,9, entropy is strictly concave. Exact formula H=5h-M-6p^2(1-p)^2 log2, where M=p(1-p)(p^2+(1-p)^2)h(p^2/(p^2+(1-p)^2)); the key new bound is M''>=-2. This proves n=5 for a_n=n^2+1. [Proof](im-results/odd-five-weight-agent21.md).

The four-weight exceptional profiles and five-odd-weight profile are kernel-checked in [AP4Collision.lean](sims/AP4Collision.lean) and [AP5OddCollision.lean](sims/AP5OddCollision.lean). Python exact mask checks are in [verify_ap4.py](sims/verify_ap4.py) and [verify_ap5_odd.py](sims/verify_ap5_odd.py). The five-weight mixed-fiber calculus lemma is an ordinary proof, not yet formalized in Lean.

## Remaining questions

1. Prove/disprove concavity for arbitrary four positive weights (the source discusses 23 collision patterns).
2. Extend a_n=n^2+1 beyond n=5, beginning with six odd weights.
3. Extend AP results to five or more weights and arbitrary ratios.
4. Find structural conditions on subset-sum fibers implying concavity for arbitrary m.
5. Obtain independent mathematical review and assess novelty relative to the source preprint.

No original-problem solution count is claimed.
