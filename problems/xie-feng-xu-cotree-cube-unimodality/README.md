# Xie–Feng–Xu Problem 5.4: co-tree crossing graph cube-polynomial unimodality

**Status: Awaiting verification (literal partial-cube statement; scope HOLD for median interpretation).** The journal [DOI 10.1002/jgt.23099](https://doi.org/10.1002/jgt.23099), §5, and [arXiv:2303.14671v2](https://arxiv.org/html/2303.14671v2#S5) Problem 5.4 ask whether the cube polynomial of G is unimodal if its crossing graph is a co-tree (complement of a tree). No median restriction occurs in the problem sentence; the surrounding reference to Theorem 3.8 suggests the authors may have intended median graphs. Do not silently conflate those two domains.

## Agent 78 counterexample and generalization

[Complete construction and proof](results/cotree-counterexample.md). Let T be a tree of order n, choose an independent k-set S, and form the downward-closed family of all subsets of S, all singletons, and all nonedges of T as pairs. Its induced hypercube graph is isometric, and its crossing graph is the complement of T. With M=binom(n-1,2)-binom(k,2), its cube polynomial is (x+2)^k+(n-k)(x+1)+M(x+1)^2.

Take T=P_295 and k=12, S={0,2,...,22}. The polynomial has coefficients [47384,110869,110589,112640,126720,101376,59136,25344,7920,1760,264,24,1]. The strict dip 110869>110589<112640 disproves unimodality. The graph is demonstrably nonmedian. The same construction supplies a counterexample for every tree on 295–301 vertices and every tree on at least 5907 vertices, by overlapping parameter intervals. [Exact verifier](sims/cotree_verify.py) constructs both the 295 and 298 examples and counts all cubes; [Lean core](sims/Cotree.lean) checks crossing witnesses, exact coefficient dips, and interval algebra, with no nonstandard axioms.

## Remaining obligations

The literal question has a complete author-level disproof; [candidate record](../../results/records/xie-feng-xu-cotree-cube-unimodality.md) holds source-scope and novelty review pending. If a source reviewer concludes the intended original had a median hypothesis, this counterexample does not settle it and the record must be withdrawn/reclassified. For median G, Theorem 3.8 makes the restricted question exactly unimodality of the shifted independence polynomial I(T,x+1) for every tree T, which is not established here. Scoped literature search 13 Dec 2026 found no matching co-tree counterexample; general daisy-cube identities and the separate 2026 daisy-characterization solutions are prior art and credited in the proof. Two distinct nonauthor reviews and source/priority clearance required; verified count unchanged.
