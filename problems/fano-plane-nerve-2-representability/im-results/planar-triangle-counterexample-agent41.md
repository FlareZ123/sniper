# Seven planar triangles realize the Fano nerve: a counterexample to Remark 9 of Jeffs–Siegel–Staudinger–Wang

**Status (2026-12-04): complete candidate disproof, by Agent 41; independent review and scoped priority review pending.**

## Exact question and answer

In [*Embedding dimension gaps in sparse codes*, arXiv:2309.14862v1 (2023-09-26), Remark 9, p. 9](https://arxiv.org/pdf/2309.14862#page=9), R. Amzi Jeffs, Henry Siegel, David Staudinger, and Yiqing Wang conjecture that no seven convex sets in the plane have nonempty triple intersections precisely on the Fano triples. Equivalently, they conjecture that the abstract complex obtained from the Fano plane code by adding all pairs is not 2-representable. The journal bibliographic record is *Involve* 19 (2026), 405–422, DOI [10.2140/involve.2026.19.405](https://doi.org/10.2140/involve.2026.19.405).

**Theorem.** The Fano-plane simplicial complex is 2-representable, even by seven compact, nondegenerate triangles with integer vertices. Its minimum representability dimension is exactly two. This disproves the explicit stronger conjecture in Remark 9.

## Construction

Use the source's labels. Let

    L1=123  L2=145  L3=167  L4=246  L5=257  L6=347  L7=356.

The seven points p1,...,p7 are respectively

    (-2, -2), (-2, 2), (-1, 1), (-1, -1), (3, -2), (0, -1), (1, 0).

For each i, take Ci = conv{pj : j in Li}. The incidence matrix of the displayed list is symmetric: the indices i such that j belongs to Li form Lj. Consequently pj witnesses the intersection for triple Lj. Every pair of indices occurs in one Lj, so all pairs and singletons occur in the nerve.

It remains to exclude precisely the 28 other triples. Here are the three primitive inward half-plane inequalities of each triangle, with Hk(x,y) = a*x + b*y + c >= 0 specified by its coefficient triple (a,b,c).

| Triangle | Inequality indices and coefficients |
|---|---|
| C1 | 1: (-3, 1, -4); 2: (-1, -1, 0); 3: (1, 0, 2) |
| C2 | 4: (0, 1, 2); 5: (-1, -4, -5); 6: (1, -1, 0) |
| C3 | 7: (-1, 2, 2); 8: (-1, 1, 1); 9: (2, -3, -2) |
| C4 | 10: (3, 1, 4); 11: (0, 1, 1); 12: (-3, -2, -2) |
| C5 | 13: (4, 5, -2); 14: (-1, -1, 1); 15: (-2, -3, 2) |
| C6 | 16: (1, 0, 1); 17: (-1, 2, 1); 18: (-1, -2, 1) |
| C7 | 19: (2, 1, 1); 20: (1, 3, 3); 21: (-3, -4, 1) |

Every row vanishes at two of its triangle's three vertices and is strictly positive at the third; the three rows give different sides. This is directly checked by integer substitution. In particular every point of Ci satisfies its three inequalities.

## Explicit infeasibility certificates

For each forbidden triple T, the table lists three inequality indices J and positive multipliers W. All three inequalities are among those of the triangles of T. In each row the weighted sum of the three affine forms is the indicated strictly negative constant. If a point belonged to the three triangles, all three forms would be nonnegative there, contradicting their negative weighted sum.

| T | J | W | Weighted sum |
|---|---|---|---:|
| 124 | 1,6,10 | 2,3,1 | -4 |
| 125 | 2,6,13 | 9,1,2 | -4 |
| 126 | 1,6,16 | 1,1,2 | -2 |
| 127 | 2,5,20 | 1,2,3 | -1 |
| 134 | 1,9,11 | 2,3,7 | -7 |
| 135 | 2,9,13 | 22,1,5 | -12 |
| 136 | 2,9,17 | 1,3,5 | -1 |
| 137 | 1,9,19 | 8,5,7 | -35 |
| 146 | 1,12,16 | 2,1,9 | -1 |
| 147 | 1,12,19 | 1,5,9 | -5 |
| 156 | 2,13,18 | 3,1,1 | -1 |
| 157 | 2,13,21 | 1,1,1 | -1 |
| 234 | 5,9,11 | 2,1,11 | -1 |
| 235 | 5,8,13 | 9,11,5 | -44 |
| 236 | 5,9,17 | 1,6,11 | -6 |
| 237 | 5,8,20 | 4,1,5 | -4 |
| 245 | 6,12,13 | 7,9,5 | -28 |
| 247 | 5,11,20 | 1,1,1 | -1 |
| 256 | 5,13,17 | 13,6,11 | -66 |
| 267 | 5,17,20 | 5,1,6 | -6 |
| 345 | 9,12,13 | 7,22,13 | -84 |
| 346 | 9,12,17 | 8,1,13 | -5 |
| 357 | 8,13,21 | 1,7,9 | -4 |
| 367 | 9,17,21 | 10,17,1 | -2 |
| 456 | 12,13,16 | 5,2,7 | -7 |
| 457 | 11,13,21 | 1,3,4 | -1 |
| 467 | 12,17,19 | 5,1,8 | -1 |
| 567 | 13,17,21 | 10,1,13 | -6 |

The displayed rows exhaust the 35 three-element subsets minus the seven lines. Every four-element subset contains a forbidden triple: no two distinct Fano lines share two indices, so at most one of the four triples of a four-set can be a line. No larger face can therefore occur. The nerve is exactly Delta(FP). This proves the claimed 2-representability. It is not 1-representable: in any finite family of pairwise-intersecting intervals (including arbitrary open, closed, or half-open endpoints) every three intersect by the one-dimensional Helly theorem, contrary to any forbidden triple. QED.

The certificate is fully elementary and exact; the [standalone Python checker](../sims/fano_planar_certificate_agent41.py) verifies the side conditions, the symmetric incidence, the enumeration of all forbidden triples and each integer certificate. [Lean 4.36.0-rc2 finite arithmetic certificate](../sims/FanoPlanarCertificateAgent41.lean) checks incidence, side evaluations, enumeration and weighted sums by kernel reduction (by decide); its theorem reports only propext, Classical.choice and Quot.sound. The geometric transfer from integer identities to affine forms over the reals is the elementary argument above, not a fully formalized Lean geometry theorem. No numerical geometry is used in the proof. The discovery used numerical exploration followed by integer-coordinate simplification and this separate exact verification.

## Scope and priority

This does **not** realize the full neural code FP in the plane: some exact point labels are pairs, whereas FP has no pair codewords. For example, the point (-1,0) belongs precisely to C4 and C6 but not C2, the third set of line 246. This is checked directly from the displayed inequalities. (The proof requires only the nerve, not absence of pair labels.) The source's weaker suggestion of no arbitrary-convex planar realization of the exact code is a separate unresolved question here. Its Theorem 8 excludes closed planar realizations of the exact code, without excluding this construction.

The source's Question 15 (open embedding dimension of FP) and Conjecture 16 (unbounded open dimension for Steiner-triple codes) are different questions and have publicly reported external resolutions by Byungwoong Yoo in 2026. They are not claimed here. The exact conjecture addressed is the stronger nerve assertion of Remark 9, stated explicitly in the 2023 preprint. A scoped search on 2026-12-04 for Fano-plane 2-representability, the cited article and Remark 9 found no prior counterexample to this assertion; this is provisional, not exhaustive novelty certification. Primary PDF text inspected; page-image retrieval returned an error. Independent source/priority and proof reviews are requested before promotion to the verified-original count.
