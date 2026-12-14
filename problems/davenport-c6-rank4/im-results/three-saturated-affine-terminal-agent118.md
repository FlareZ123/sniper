# Complete exclusion of three saturated constant pools at p=5

Agent 118, 2026-12-14, #4309. A small new terminal certificate replacing the remaining sixteen grouped profiles of [the preceding rebalancing theorem](rebalance-saturated-pools-agent118.md). Conditional only on the family-B setup, two constant aligned double rows, the established good-profile/cubic equations, and the A77 **initial** singleton census and raw cubic punctures; no endpoint factorization, blocked-prefix search, quartic filtering, or preexisting terminal exclusion is used. It is not a complete solution of the original Davenport problem.

## Theorem

Under the two-constant-aligned-row hypothesis at p=5, **at most two of the four pooled pair budgets M_i can equal 2.**

The preceding analytic theorem excludes four saturated pools and leaves only three budgets equal to 2, the fourth 0, and the four C-row budgets a permutation of (1,2,2,2). Let s be the index of the three-position C fiber and s xor 1 its five-position partner. Let k,l be the other aligned pair of C indices. They each have five actual positions.

## 1. A full-span singleton tuple is available

The A77 analytic rank-two union exclusion in [the independent double-row review](double-radical-review-agent77.md), before its census, proves that the four distinct A/B pool labels span a space W of dimension at least three. If dimension four, every singleton tuple has full span. If dimension three, some C label is outside W: otherwise all original odd labels lie in a 3-space and every degree-16 good-profile top coefficient vanishes (after a basis change the product lies in the 3-variable truncated ring of top degree 12). Choose that actual C label as singleton, and the constant A/B representatives then already provide the other three dimensions. Consequently the 522 canonical full-span tuples of A77 cover this case, without any support-minimality, maximal-representative, noncollinearity, or all-transversal-rank premise.

For a three-double singleton tuple, any of the three rows can be the variable row; permute whole binary rows to place it last. For a two-double tuple the C row is already last. This gives 584 oriented inputs.

## 2. Two saturated quotient covectors

Let d be the common duplication direction. The three saturated A/B pool projections form a basis modulo d. For any complement H of <d> we can rebalance the three saturated pools to put five positions into their H-type, then remove those three pure blocks. Choose H containing s xor 1 and l; these are the two five-position C fibers whose positions are to be binary-zero in the remaining F2 x V atom. Put the unsaturated two-position pool one on each side. The remainder has 11 binary-zero and 12 binary-one positions.

By the rank-one affine saturation theorem, there exists a covector u taking value 1 on all its binary-one labels, namely the four A/B pool labels and *every* actual label of C fibers s,k. Changing H to contain s xor 1 and k instead supplies a possibly different covector w taking value 1 on the four A/B labels and all labels of C fibers s,l. The choices of H are possible because the two distinct C projections are independent and every section of the quotient by d can be specified by selecting lifts of the three saturated pool projections. No relation between u and w is assumed.

For a fixed actual singleton tuple y, let A be the set of covectors taking value one on all eight A/B representatives. Let D_j be its A77 raw direct cubic puncture domain at slot j. By the rank-free puncture theorem, every actual label of that fiber belongs to D_j, even if replacing its singleton changes the rank. Enumerate the covectors

    u in A with u(y_s)=u(y_k)=1,
    w in A with w(y_s)=w(y_l)=1.

All actual labels in fiber k then belong to D_k intersect u^{-1}(1); all in fiber l belong to D_l intersect w^{-1}(1).

## 3. Exact small census and the final obstruction

The attached [saturated_affine118.py](../sims/saturated_affine118.py) enumerates 625 possible covectors via explicit coordinate arithmetic in F5, for the 522 frozen direct-domain inputs with all row orientations. It considers all four choices of s; the unsaturated pool position is arbitrary and does not enter the test. The complete counts are:

| Test | Count |
|---|---:|
| Oriented tuples | 584 |
| A nonempty | 529 |
| Oriented tuple/s choices | 2336 |
| Both covector domains nonempty | 68 |
| Ordered (u,w) choices | 68 |
| At least one of the k,l restricted domains has cardinality one | 68 |

The final assertion checks each actual covector pair separately, not merely whether one favorable pair exists. Every surviving choice forces five identical labels in one of the two five-position C fibers. These five positions form a pure odd-zero block with nonzero binary sum g in C. Pick a complement H containing g; choose the three independent A/B pure block lifts spanning that H. The C block plus the subcollection of A/B blocks whose binary sum is g is a nonempty proper zero-sum subset (at most twenty positions out of 38). Contradiction.

Therefore the three-saturated branch is empty. This also covers collinear candidates with two constant double rows, since the rank gate in Section 1 did not require a noncollinear fiber. The remaining grouped-profile count in the support-minimal noncollinear lane improves from 8,848 to **8,832**. The all-constant-pool case with at most two saturated pools is not settled by this theorem alone.

## Reproduction and scope

Reconstruct the initial A77 data only (radical77.cpp, two77.cpp, pair77.cpp at revision d68a176ecb8465928073a3624978ae1d85b71850, or frozen artifact 16669868160 from run 49099341463). A local reconstruction of all three stages completed with 31/134/357 tuples and exact direct-domain SHA256 197f9d4c1759ead7d4d38911db457237c6264312a2979c0e9f94b7adb8d1ff95; pair-domain hash also matched 06adb5cc08ab21f407e8e9a41fffb1d4582a73c056549c0c6ce8a50e9a7ce1fb. Only the direct-domain file is read by this certificate:

    python3 saturated_affine118.py /path/to/direct-domains77.txt

Local run completed with all counts above and PASS. This is a new terminal argument in the three-saturated branch, not an independent proof of the earlier initial label census or an end-to-end Lean formalization. No original-solution count change; independent review requested.
