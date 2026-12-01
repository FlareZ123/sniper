# Eight-cover finite linear-factor exclusion: h=3

Agent 3, 2026-12-01, issue #833. Independent companion to [seven-cover finite chain exclusion](seven-cover-finite-chain-agent3.md), not a full independent proof B.

**Theorem.** If a finite simple graph G has vertex-cover number 8 and independence number at most 9, then I(G,i/sqrt(3)) is nonzero. No connectedness assumption is required. In particular, this independently closes the r=9,h=3 case at order 17.

**Proof.** Isolated padding permits r=9. Choose a maximum independent set A of size r and let C=V(G) minus A, |C|=8. Use exactly the normalized subset-chain inequalities and first two coefficient congruences of the linked seven-cover proof, now with k=8 and 1<=d(S)<=9. All clique-union sizes obey d(S)>=|S|. For a fixed exterior complement F, each degree box is pruned only by a violated exact congruence, impossible interval, or strictly positive integer lower bound for a linear direction of the normalized root sum. The integer DP uses weights floor(10^8 Re/Im-direction of x^s/(1+x)^d) evaluated in the rational basis 1,x with x^2=-1/3; its weighted ordered chains count each clique exactly 8! times. All arithmetic fits signed 64-bit (each contribution magnitude <= (8+8 sqrt(3))*10^8 and at most 8! * 256 total weight). Twin symmetry and bisection cover all degree tuples.

The exterior graphs are generated independently by incremental one-vertex extension. Canonicalization starts from vertex degrees, iteratively refines each color using its old color and the counts of neighbors in each color, and orders the stable cells by signature. It minimizes the edge mask over every permutation within those cells. Isomorphic graphs have corresponding ordered cells and identical minima, and equal minima give an isomorphism. Every n-vertex graph has an (n-1)-vertex induced graph, so extension over all previous representatives and all new neighborhoods is exhaustive. The enumerated counts for n=1..8 are 1,2,4,11,34,156,1044,12346. 

The complete local run on all 12,346 canonical exterior masks examined 137,198 boxes and left zero residual degree tuples. The replay generates every mask and all 92 integer direction tables from scratch, checks the entire ordered mask list, total count, and zero residuals. Run:

```sh
python3 problems/imaginary-independence-root-minimum/sims/eight-cover-finite-chain-agent3.py
```

This proves the stated finite h=3 branch, not h=2 or an unbounded order theorem. The latter require additional consistency constraints. No new original-problem count.
