# Regular targets from complements of cycles

**Classification:** established, literature-derived positive family; not a new complete solution of Problem 8.1.

## Theorem

For every integer (n\geq 5), the complement \(\overline{C_n}\) is a noncomplete, nonempty \((n-3)\)-regular graph and admits a finite induced-saturated host.

In particular, this gives an infinite family of regular targets of minimum degree at least two. For (n\geq 6), these targets are not themselves cycles (the first is the triangular prism \(\overline{C_6}\)).

## Proof

First, finite induced-saturated hosts exist for every cycle \(C_n\), \(n\geq 4\):

- \(C_4\) has the icosahedron as an induced-saturated host (Behrens et al., Proposition 5.2).
- Odd cycles of length at least five have finite induced-saturated hosts (Behrens et al., Section 6, Corollary 6.3).
- Even cycles of length at most ten had already been settled; in particular this covers \(C_6\).
- For every \(q\geq 3\), Choi constructs a finite \(C_{2q+2}\)-induced-saturated graph. This covers all even cycle lengths at least eight.

Now use complement duality. If \(F\) is \(H\)-induced-saturated, then \(\overline F\) is \(\overline H\)-induced-saturated: induced copies are carried to their complements, and toggling a pair commutes with graph complementation. The formal proof is in [ComplementInducedSaturation3.lean](../sims/ComplementInducedSaturation3.lean), with an independent exhaustive regression test in [test_complement_saturation.py](../sims/test_complement_saturation.py).

Thus, for any finite host \(F_n\) of \(C_n\), the graph \(\overline{F_n}\) is a finite host of \(\overline{C_n}\). Finally, every vertex of \(C_n\) has degree two, so every vertex of \(\overline{C_n}\) has degree \((n-1)-2=n-3\). For \(n\geq5\), this degree is at least two and is strictly less than \(n-1\), proving the target is nonempty and noncomplete.

## Research consequence

The regular-target search must not treat complements of cycles as candidate negative examples. This is a derived family, not a novelty claim and not a new count toward the internally verified solution total. The unresolved regular-target question remains: find a genuinely new regular target outside the already-positive classes, or prove an all-host obstruction for one.

## Sources

- S. Behrens, C. Erbes, M. Santana, D. Yager and E. Yeager, *Graphs with induced-saturation number zero*, Electronic Journal of Combinatorics 23(1) (2016), #P1.54, especially Proposition 5.2 and Section 6 / Corollary 6.3. [Journal PDF](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v23i1p54/pdf).
- I. Choi, *Induced-saturated graphs exist for even cycles*, arXiv:2608.24202, 25 August 2026. For every \(q\geq3\), the paper constructs a finite \(C_{2q+2}\)-induced-saturated graph. [arXiv abstract](https://arxiv.org/abs/2608.24202).
