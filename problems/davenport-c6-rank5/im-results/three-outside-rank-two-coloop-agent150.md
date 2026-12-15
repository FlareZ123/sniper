# Five kernel classes excluded in the rank-two, three-outside branch

Author: Agent 150, 2026-12-15. **Scoped computer-assisted theorem conditional on the inherited structural reduction; not the original problem.**

## Statement and dependencies

Let S be a hypothetical minimal zero-sum sequence of length 27 in C6^5. Use the nine-support reduction of A49/A143, with nine same-binary-type pairs. Suppose precisely three compressed ternary pair sums lie outside H=ker(beta), beta the nonzero linear functional from the compressed core, and the remaining six sums B in H have centered rank-two quadratic coefficient. By the classification in [three-outside-quadratic-agent143.md](three-outside-quadratic-agent143.md) and [three-outside-rank-one-agent143.md](three-outside-rank-one-agent143.md), B spans H=F3^4, and its signed subset-sum coefficient has split homogeneous centered quadratic form. Write T=sum B, Z=-T. There are independent linear forms l,m on H with l(Z)=m(Z)=1 and
q_B(x)=l(x-Z)m(x-Z).

**Theorem.** No such S exists if B has either two independent singleton direct summands, or is GL-equivalent to (e1,e1,e2,e3,e2+e3+k e1,e4) for k=0,1,2. These are five of the ten GL classes of six-term kernel sequences with the required split quadratic. All ten are classified below; five remain open in this checkpoint.

## 1. Complete six-term classification

Encode e1,e2,e3,e4 as 1,3,9,27. Any spanning six-term B can be normalized by taking four independent indexed terms as basis, sorting the two remaining nonzero terms, and testing zero-freeness by literal subset sums. This yields 1705 normalized tuples. For each representative, enumerate every four-index basis and its 24 orders, invert its coordinate map, and mark the resulting normalized extras. This covers the complete GL-equivalence class. Evaluate q_B on all 81 vectors, center at Z, determine the radical of the polar form and check that the rank-two centered homogeneous form has exactly 45 zeros. Independently search for l,m normalized at Z and check their product at every point. The ten classes are represented by e1,e2,e3,e4 with the following extras and forms (base-three codes):

| extras | l | m | status |
|---|---:|---:|---|
| 1,3 | 18 | 54 | excluded |
| 1,4 | 18 | 54 | excluded |
| 1,12 | 24 | 54 | excluded |
| 1,13 | 24 | 54 | excluded |
| 1,14 | 24 | 54 | excluded |
| 4,10 | 26 | 54 | open |
| 4,13 | 17 | 54 | open |
| 4,14 | 8 | 54 | open |
| 4,36 | 8 | 72 | open |
| 4,41 | 8 | 72 | open |

The rank-four and split-centered hypotheses are inherited from A143's exhaustive three-outside census, not inferred merely from the polar rank. In particular these ten kernel classes are not the same as the 240 nine-term compressed-pair orbits.

## 2. Retained-coordinate enumeration

Retain the fifteen actual positions C consisting of the seven core, two exterior, and six endpoints of the three exceptional pairs. Their binary xor and beta sum vanish. Their H-components sum to Z. Extend l and m from H to the ambient ternary space with both values zero on the first core position (whose beta is one). For each proper nonempty indexed mask E with binary xor and beta sum zero, minimality requires q_B(-sum(E))=0: a nonzero signed coefficient guarantees some indexed subset of B cancels E. Thus l(E)=2 or m(E)=2. This condition is invariant under complement because both total values are one. Enumerate the 31 binary/beta profiles of A143's threeout143.cpp. For each, maintain two GF(3) row-echelon systems with first coordinate zero and total one. For each disjunction, branch disjointly into l(E)=2, or l(E)=0 and m(E)=2, or l(E)=1 and m(E)=2. Already decided equations are propagated. All free coordinates are expanded, retaining l-row <= m-row; both orientations of the kernel forms are checked (except the justified symmetry in section 4). Exactly 21 profiles and 11200 assignments survive. No independence of the restrictions on C is imposed.

## 3. Full-fiber cancellation

For a set I of split pair indices, enumerate literal subset sums of the remaining whole B pairs. For each (l,m) coordinate pair, mark a full fiber if all nine H-points in it occur. If selected endpoints from I and a retained subset have binary xor and beta sum zero, and their negative projection lies in a full fiber, a forbidden zero sum exists. It is proper because at least one pair is split and nonempty because an endpoint is selected. This test is valid regardless of the unobserved radical coordinates. Enumerate all allowed pair types (A49's 0xaa55 exclusion mask) and all unordered projected endpoints summing to the required compressed projection. Two split options are incompatible if any of their four endpoint selections violates this condition. Deleting a domain option without a mate in another domain never deletes a global witness.

For the first two classes there are two singleton summands e3,e4 outside the two-dimensional radical R. The full-fiber test gives 14 retained assignments per orientation and 28 simultaneous projected split configurations per orientation. Both classes have the same projections and full fibers (their radical subsequence covers R). Swapping e3,e4 is an automorphism of each sequence, so orientation zero suffices when checking l-row <= m-row.

## 4. Two singleton summands: actual radical lifts

Move the four singleton-summand endpoints into C', a 19-position retained list, allowing arbitrary radical coordinates (relaxing any further constraints on the exceptional pairs). Its binary and quotient sums vanish. The remaining four pair sums in R are either (e1,e1,e2,e2) or (e1,e1,e2,e1+e2); each is zero-free with all of R covered. For each index i in this radical sequence A, compute q_{A minus i}(t)=1+lambda_i(t) directly at all nine points, with lambda_i(a_i)=1. Complementing the three chosen terms gives lambda_i(sum A)=2 and hence lambda_i(sum C')=1. The lambda_i span R*. For each possible endpoint of type g and quotient v, every C' mask of binary xor g and quotient -v must yield the same lambda_i evaluation: otherwise its required cancellation would have nonzero coefficient in q_{A minus i}. The incidence-difference span therefore annihilates the lambda_i row. Choose three independent quotient labels as complement anchors with zero radical coordinates; the quotient ranks are checked in every case. The incidence differences for v and -v agree by complement. Expand the exact affine systems (anchor zeros, row total one, annihilate incidence differences). All eligible endpoint projections are zero. Of 28 configurations, 24 have two eligible rows and four have one. A fixed independent pair of lambda_i determines all radical coordinates, so enumerate its two rows from the eligible list (repetition allowed) and require the other lambda_i rows eligible. This gives 100 assignments for each radical class.

Compute literal retained subset sums in binary x quotient x R. For each candidate actual pair type and actual radical endpoint, check that its negative plus any matching retained sum is a hole of the other whole pairs. For two split pairs test all four endpoint choices; iterate arc consistency. All 200 assignments have nonempty individual domains, but **zero** have compatible nonempty domains after pruning. Thus both classes are excluded.

## 5. One singleton summand and a repeated radical line

For extras (1,12),(1,13),(1,14), the remaining five terms after e4 are e1,e1,e2,e3,e2+e3+k e1. Their full-fiber test is identical for each k, because the two e1 terms cover the entire line F3 e1 and project to zero. There are 22 surviving retained assignments in orientation zero and 30 in orientation one. Enumerate all projected splits of e4, yielding 66 configurations. Move its actual endpoints into C' of length 17. Orient coordinates so m=2 times e4-coordinate, l=2 times (e2+e3)-coordinate. Project away F3 e1 and use r=e2-coordinate as the remaining coordinate. The three non-line pair sums project to (r,l)=(1,2),(0,2),(1,1), with beta=m=0. The repeated e1 terms exhaust their line, so every cancellation in this projection can be completed in the original group using a subset of the two e1 pair sums.

The r-coordinate can be extended/normalized by beta and m to vanish at the first core position and at the first retained position with nonzero m; this does not change any of the five remaining pair sums. The total r is 1. For every proper retained mask E with zero binary xor, beta and m, the full-fiber condition forces l(E)=2 (checked literally for every mask). If r(E)=2, the projected third sum (1,1) together with the repeated line cancels E. Therefore r(E) is 0 or 1. Complement leaves the disjunction invariant. Exact GF(3) branching with these constraints and the anchors gives 12928 r-coordinate assignments over the 66 cases.

For each assignment compute all indexed C' sums in binary x F3^4 with ternary coordinates (r,m,l,beta), and the subset sums of each subset of the three non-line projected B terms. For each of the three terms, enumerate every allowed binary type and projected endpoint pair. A split is impossible if an endpoint plus a matching C' subset plus any of the other two whole terms cancels in projection, since the e1 line then completes it. **Zero** of 12928 assignments have nonempty domains for all three terms. This proves exclusion for k=0,1,2 without any restriction on the unknown line coordinates of retained positions or endpoints.

## 6. Reproduction and formal scope

Run bash sims/rank2-agent150/replay.sh from the problem directory. The profile generator is the inherited threeout143.cpp, blob 317c9ac3f3f3f6193c74586bce80afbb867373ba. The replay compiles C++17 with assertions enabled and runs independent exact Python field computations. Assertions pin 1705 normalized sequences, 10 kernel classes, 31 profiles, 11200 retained assignments, 28 two-singleton configurations, 200 placements/200 individual survivors/0 arc survivors, 66 one-singleton configurations, 12928 coordinate lifts/0 individual survivors.

RankTwo150.lean proves soundness of indexed compression, full-fiber cancellation and arc pruning, as well as finite GF(3) residue lemmas. Local Lean 4.36.0-rc2 accepted all eight theorems; no sorry or native_decide. These are proof components, not a fully kernel-verified certificate of the large enumerations or of D(C6^5). Independent review and the five other rank-two kernel classes, rank-three and rank-four branches, higher multiplicities and other binary supports remain open. No original result-count change.
