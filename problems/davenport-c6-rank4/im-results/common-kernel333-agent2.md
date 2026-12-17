# Rank-(3,3,3) classification by common radical planes (Agent 2)

2026-12-15, issue #5800. **Independent exact computational classification**, replacing the large physical-row scan in the zero-double part of the frozen internally verified C10^4 proof. No new complete original solution is counted. This is not yet a full Lean formalization.

## Statement and dependency boundary

Over F5 let A,B,C each be four indexed vectors of physical rank three in a four-dimensional ambient vector space; assume full singleton span, the row nonproportionality/at-most-one-repeat restrictions, a symmetric trilinear form T with injective contraction, the literal G1–G4 identities in [A79's manuscript](zero-double-complete-agent79.md), and a linear form L satisfying the 256 centered mask equations. These are the remaining rank-(3,3,3) zero-double hypotheses following the upstream exclusions. Then the tuple is equivalent, under the established 576 binary symmetries and a change of ambient basis, to one of the **710 frozen canonical zero-double tuples**. This theorem reconstructs precisely that classification without any frozen candidate tuples as input. The [rank-free endpoint/terminal certificates](universal-center-agent2.md) take those tuples as input; they are logically separate from this classification.

## 1. Local relations and orientation

Each rank-three row has a unique one-dimensional relation space. Normalize its first nonzero coefficient to 1. Its weight is at least two; weight two must be a repeated pair, with opposite coefficients. There are exactly 134 such projective relations in F5^4. The last nonzero relation coordinate is dependent; the other three positions form the ordered local basis. For every actual row this describes it up to an injective embedding.

The code enumerates all triples of the 134 relations, retaining one representative per orbit under the six row permutations, six simultaneous GL(2,2) maps of low indices, and sixteen compatible row translations. This produces 5436 relation triple orbits. Full ambient span implies that at least two of the three row hyperplanes are distinct; orient them as B,C, with the remaining row as A. Try every choice of singleton row A in each orbit, sorting B,C (the G4 identities are invariant under exchanging its pair rows: replace k by k xor d and swap the two pair cosets). Identical local relation roles need not be repeated because their embeddings are still unconstrained. There are 15594 oriented local systems.

## 2. Simultaneous common radical plane reconstruction

Use E = F5^3 + F5^3, the external sum of the local B and C coordinate spaces. For an actual configuration the natural map H:E -> V is surjective, and its kernel R is a two-dimensional space disjoint from both summands. For each of the three local A-frame vectors a_i, consider the pullback symmetric bilinear matrix

    Z_i(v,w) = T(a_i,Hv,Hw),    v,w in E.

There are 3*21 = 63 independent coefficients. G2, G3, and G4 with A singleton give respectively 16,16,24 affine linear equations on these coefficients; 779 of the oriented systems are consistent. No physical coordinate map or fixed cross tensor is enumerated before this step.

For r in R, all three equations Z_i r=0 hold. Each projective line in R has nonzero projections in both summands, hence occurs among 31*124=3844 normalized vectors. Test a line by adjoining its 18 radical equations to the affine system. If it is inconsistent it cannot be a true relation. There are 484319 line/system incidences left.

Every two-dimensional subspace disjoint from both summands is the graph of an isomorphism between two planes in F5^3, so there are 31^2 * (25-1)*(25-5) = 461280 such planes. Independently generate each from its two lexicographically smallest distinct projective lines: their projections are independent, and the remaining four lines are the normalizations of r+t*s for t=1,2,3,4. Test that all six lines survive the individual tests, then impose the 36 radical equations for the two generators simultaneously. All true relation planes pass this test. Crucially, a common radical can be tested *before* selecting all the contraction coefficients, unlike an enumeration with fixed cross tensors.

The 2700692 candidates passing the six-line test leave 117103 consistent plane systems. Their affine solution spaces contain 1689675 assignments in total. The nullity histogram (0 through 5) is 66665,36457,10654,2140,1121,66. Every actual contraction triple is among these assignments.

## 3. Quotient and affine physical-map extension

For a plane R, row-reduce its two generators. The nonpivot coordinate classes give an explicit ordered basis of E/R; each pivot coordinate class is the negative of its relation's free-coordinate combination. Thus B,C are known in V=E/R. The common radical equations guarantee the three bilinear forms descend, with their matrices obtained by restricting to the four free coordinate indices.

Write H_i for the unknown physical A-frame vectors, now in F5^4. In addition to 20 unknown symmetric tensor coefficients, they supply 12 unknowns. Fix the descended Z_i. The remaining G1 equations for B,C, contraction symmetry Z_i H_j = Z_j H_i, and G4 with B or C singleton are affine-linear in these 32 unknowns: an A-pair term T(A_j,A_k,Y) is the linear expression sum_{i,l} a_{j,i} a_{k,l} Z_i(H_l,Y) in the frame coordinates. All genuine solutions satisfy these equations.

Eliminate the tensor columns first; the pivot equations involving only frame columns give exactly the projected affine space of possible H. Enumerate that space, retain rank-three frames, and reconstruct T from T(H_i,-,-)=Z_i. At most one tensor coefficient is free: in a basis starting with the three independent H_i, the contractions fix every symmetric coefficient except the cube of the complementary direction. Finally test **all** literal G1–G4 equations, injective contraction (rank four), and feasibility of the linear form L in the 256 centered binary-zero-mask equations. This final test makes no relaxation of the target local tensor conditions. Canonicalize every output tuple by greedy independent ambient basis and all 576 binary symmetries.

## 4. Completed exact replay

| Shard | Consistent planes | Contraction assignments | Frame candidates | Tensor candidates | Centered solutions | Canonical tuples |
|---|---:|---:|---:|---:|---:|---:|
| 0 | 33415 | 462887 | 8513704 | 14168320 | 26720 | 205 |
| 1 | 27585 | 149453 | 3558674 | 4522520 | 1684 | 135 |
| 2 | 32976 | 966280 | 7190001 | 12016250 | 4072 | 61 |
| 3 | 23127 | 111055 | 2393604 | 4268900 | 2000 | 309 |

The union contains exactly 710 tuples. Compared as sets against the first twelve label codes of each frozen zero-double direct domain row, the difference is empty in both directions. SHA256 of sorted tuples, space-separated and one per line:

    a96504e6bac226a660809fa23bf213e5e1ab64619083ab6cb07c3be1d08db5b3

This is materially smaller than the 274801515 final physical-row candidates in A79's independent classification. The full exact C++ scan and extension finished locally in under two minutes of wall time across four workers. All elimination operates in F5 with bit-plane addition/multiplication; the scalar truth tables are asserted. The solver preserves old pivots and rolls back only its used-pivot mask, so later equations cannot alter a prefix system. Back substitution enumerates every free coordinate.

Reproduction: [kernel3332.cpp](../sims/kernel3332.cpp), [extend3332.hpp](../sims/extend3332.hpp), [replay_kernel3332.py](../sims/replay_kernel3332.py). Run

    python problems/davenport-c6-rank4/sims/replay_kernel3332.py --frozen /path/to/zero/direct-domains.txt

The optional frozen file (SHA256 4d13f33acec1f05b1dcb5cf27dd2a7d8f5fe1da9a74213f63c78bd414459c376) is used only for the final set comparison, not for generation. The exact local output is sufficient for the author-level computational theorem; the enumeration, all covering bridges and source-to-Lean refinement still require kernel certification. The technique is related to the prior [cross-frame classifier](rank-four-cross-frame-agent12.md), [rank-(2,3,3) common radical method](kernel-233-agent94.md), and [rank-(4,3,3) coupled relation method](coupled-inverse-basis433-agent84.md). The new contribution is simultaneous 63-variable contraction and relation-plane screening followed by the quotient extension for the final zero-double rank profile. It is not an independent proof of the upstream rank/profile reductions or the full original Davenport theorem.
