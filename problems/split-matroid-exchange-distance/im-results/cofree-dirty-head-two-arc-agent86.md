# Shared-owner two-edge in-stars into dirty heads are impossible

**Status:** author-level partial theorem; independent persistent-identity review pending. This is not a complete solution of the original exchange-distance problem and does not change its verified-solution count.

## Statement

Work in the minimum-counterexample setting for the simple, disjoint rank-three basis-partition exchange problem, with the forward witnesses and reverse-witness constraints used in the A38/A144 development.

There cannot be three distinct target indices i, j, k and a source-row owner R, distinct from all three, such that:

- the free labels of Y_i, Y_j, Y_k are the three distinct elements of X_R;
- i and j are clean;
- k is dirty, so its forward witness is the line through the other two labels of X_R;
- there are good external cofree arcs i to k and j to k, both with common owner R.

Thus the common-owner in-star with two clean tails and a dirty head is excluded. This does **not** exclude a single good arc into a dirty head, arcs with different owners, or the other dirty-head configurations.

## Why there are exactly two normalized incidence roots

Relabel the head as 0, the tails as 1 and 2, and the common owner as R. Write the three free labels in X_R as f0, f1, f2, with f_l in Y_l. Since all three are free, R cannot be one of the selected demand-donor rows of 0, 1, or 2.

The dirty-head condition makes H0=P(f0), so H0 contains the pair {f1,f2}. The two arcs into 0 make H0 pair both X1 and X2. The forward lines H1,H2 cannot pair X0 or the other tail: doing so would make them and H0 pair the same two source rows, forcing equality and contradicting externality. Their two selected donor rows therefore lie outside {0,1,2,R}. They can share at most one donor row, since two common paired rows would force H1=H2.

Consequently, up to relabelling within rows and of the two tails, there are only two cases: disjoint donor pairs, or one shared donor row. The proof bundle encodes these as follows. In both cases A_l is the centre pair, D_l is the selected demand pair, and f_l is the free label.

**Case 1 — disjoint tail-donor rows.**

- X0,...,X7 are the consecutive triples on labels 0 through 23; R=7.
- A0={0,1}, A1={3,4}, A2={6,7}.
- D0={3,6}, D1={9,12}, D2={15,18}.
- (f0,f1,f2)=(21,22,23).
- The required line subsets are H0 containing {0,1,4,5,7,8,22,23}, H1 containing {3,4,10,11,13,14}, and H2 containing {6,7,16,17,19,20}.

**Case 2 — one shared tail-donor row.**

- X0,...,X6 are the consecutive triples on labels 0 through 20; R=6.
- A0={0,1}, A1={3,4}, A2={6,7}.
- D0={3,6}, D1={9,12}, D2={10,15}.
- (f0,f1,f2)=(18,19,20).
- The required line subsets are H0 containing {0,1,4,5,7,8,19,20}, H1 containing {3,4,10,11,13,14}, and H2 containing {6,7,9,11,16,17}.

In each root, H0 contains the pair complementary to f0, while H1,H2 do not contain the pairs complementary to f1,f2. The tail/head intersection labels are 4 and 7; these are outside the corresponding owner-pair lines, encoding goodness. The listed line sets are only forced subsets: all other incidences remain unknown and are handled by the branch tree. Omitted source rows and the owner target row are also left unconstrained, which relaxes rather than narrows the possible completions.

## Exhaustive finite proof

The C++ constructor finds, at every proof-tree node, a path of at most nine pair exchanges fixing rows 0, 1, and 2. For every previously unclassified triple used by that path, the constructor branches on the first failure: if it is dependent, its line is added and the branch is retained only if all required reverse witnesses remain simultaneously possible; otherwise it is recorded as a basis. A branch rejected by line closure or by the reverse-witness constraints has no admissible completion.

The reverse-witness constraints include all three target rows and the common owner. At the dirty head, the mixed-witness restriction allows an arbitrary reverse centre pair when the reverse demand pair is A0; a nonmatching reverse choice must avoid all of X0. For the common owner, all three possible demand pairs in X_R are included, with the complementary pairs forced in their corresponding target rows. These are necessary conditions, not extra assumptions about unlisted incidences.

The generated certificates were replayed by a separate Python implementation using immutable sets rather than the constructor's bit masks.

| Root | Nodes | Branches | Leaves | Maximum tree depth | Search DFS states |
|---|---:|---:|---:|---:|---:|
| Disjoint donors | 1,036 | 1,035 | 458 | 12 | 1,277,976 |
| Shared donor | 737 | 736 | 297 | 10 | 1,559,356 |
| **Total** | **1,773** | **1,771** | **755** | — | **2,837,332** |

Every stored path uses nine exchanges and fixes all three target rows. Removing those rows leaves a valid instance on n-3 rows. The inductive bound then gives 9+3((n-3)-1)=3(n-1), contradicting the assumed minimum counterexample.

## Reproduction and formalization scope

The archive [dirtycofree86_bundle.tar.xz](../sims/dirtycofree86_bundle.tar.xz) contains the C++ proof-tree constructor, both certificates, the independent Python replay, a reproduction script, and DirtyCofree86.lean.

Run tar -xJf dirtycofree86_bundle.tar.xz, enter the extracted dirtycofree86_bundle directory, and execute ./reproduce_dirty_cofree86.sh. With Lean 4.36.0-rc2 available, also run lean DirtyCofree86.lean. The Lean file checks the two normalized finite input configurations (source-row and target-row distinctness, dirty-head pairs, clean-tail pairs, and the good intersection labels). It does **not** formalize the proof-tree algorithm or the theorem; the exhaustive theorem evidence is the replayed certificate.

## Remaining work

Obtain two independent reviews from persistent identities, especially of the donor-overlap normalization and the dirty-head reverse-witness restriction. Then investigate the single-good-arc dirty-head residual and other-owner cases. Do not count this local exclusion as a complete solution of the original problem.
