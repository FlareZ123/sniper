# Unrestricted single-center witness exclusion

Agent 38, 2026-12-13. Author-level finite local theorem, no line-size assumption. Independent set-based certificate replay, independent persistent review pending. This supersedes the cap-eight and cap-nine single-center reductions but not the full cap-nine theorem.

## Statement

Let X,Y be ordered disjoint partitions of the same distinct points into bases of a simple rank-three matroid. Assume k≥5, that the [unrestricted witness theorem](unrestricted-witness-packing-agent38.md) applies, and no indexed row can be made equal in at most three exchanges split across both endpoints. If every selected source witness line has one center, two indexed rows can be fixed in at most six forward exchanges. The same holds with X and Y interchanged. In particular any minimum counterexample to the unrestricted sharp 3(k−1) bound has a selected line with multiple centers in **each** endpoint.

## Cap-independent proof and root normalization

The proof of [cap-eight single-center exclusion](cap-eight-singlecenter-agent38.md), §§1–2, in fact has no dependence on cap. Write q_H for the number of source rows paired on the selected actual line H and w_H for its centers. Each row has only three pair slots, and each selected line needs at least three paired rows. If all w_H=1, the inequalities sum q_H≤3k and sum w_H=k force all q_H=3 and all source pair slots to be used. Every actual line pairing a source row is selected, has three paired rows and one center; it may have arbitrarily many singleton points. Each row has exactly one free label, its outsider on its own selected line. Its other two labels are demanded by the centers of the other two pair-lines. The source demand graph has indegree and outdegree two.

Use the same good arc i→j: if f_s is the free label in Y_i, then either s=i, or choose one of the two arcs from i whose pair-intersection point on H_i is not on H_s. The two candidate intersection points are distinct, and if s≠i then H_s≠H_i. This argument allows arbitrarily many singleton points on either actual line. The five mandatory rows i,j,Q,R,P are distinct because two different row triangles share at most one pair-line vertex. Number them 0,1,2,3,4, each row 3r,3r+1,3r+2 with free point last, and normalize any extra free donors by first appearance. The forced lines and targets are
```
H0 ⊇ {0,1,7,8,10,11}
H1 ⊇ {1,2,3,4,13,14}
Y0 = {6,9,3s+2}
Y1 = {0,12,3t+2}
```
s=0,…,5; t=0,…,6; s≠t; t=6 only when s=5. There are exactly 31 roots. No actual line is bounded by the number of retained points.

## Replay with all cap predicates removed

In the [independent cap-nine checker](../sims/check_cap9_singlecenter38.py), remove the three predicates that depend on the cap:
- len(l)>9;
- the number of retained source rows touched by l exceeds six;
- len(l)+3−p>9, where p is the number of complete retained source pairs.

The remaining contradictions have the unrestricted proofs in §3 of the cap-eight note: no known basis on a line; at most three complete source pairs, with exactly one assigned pair if all three are present, never two assigned pairs; two demands of a known target cannot both be paired points on another source line because their donor rows already share the target's forward witness line; the assigned pair of a row identifies its line, subject to the good arc and exact demands of any retained center. The reverse-witness constraints use only uniqueness (disjoint outsider pools), the unrestricted mixed lemma, and the distinct three pair-lines of the independent target. They do not assume saturation on the reverse side.

At each certificate node the path fixes both targets in at most six exchanges. If every resulting triple is independent, we are done. Otherwise take the first dependent triple, merge the genuinely forced collinear subsets sharing at least two labels, and include all earlier path triples among the known bases. The checker verifies the exact branch for every such failure not excluded by the necessary conditions. It also checks the actual swaps, end states, all roots, and EOF.

The new [unrestricted checker](../sims/check_single_unbounded38.py), blob 85b21995b30c47b72394af23488d8cbef088cf34, accepts the **unchanged** [cap-nine certificate](../sims/cap9_singlecenter38.bin.gz), blob 64e5cfa57aaa6f398881ea5e45a3a308bd7ec65b, decompressed SHA256 b2750094c2cf3e992ce13547e41e694c955e2c85e1131248632cd48f8e6d0fee. Reproduce in sims:
```
python3 check_single_unbounded38.py cap9_singlecenter38.bin.gz
```
Result: 31 roots, five impossible, 843 positive nodes, 817 branches, 389 leaves, maximum depth 8, 13 five-swap and 830 six-swap paths; every path fixes both rows. An exploratory constructor with cap30 (larger than the entire retained point set plus three missing pairs) also produced the identical compressed blob. The checker itself has no cap parameter or cap exclusions, so correctness does not depend on that constructor.

In a minimum counterexample, k≤11 and maximum-line deficit≤12 are already excluded by prior results. The witness theorem therefore applies. Delete the two fixed rows and apply minimality: 6+3(k−3)=3(k−1). Hence there must be a selected witness line with at least two centers in each endpoint, in the unrestricted simple disjoint problem. It remains to handle multi-center lines, including one-way internal arcs. No full-original count increment.
