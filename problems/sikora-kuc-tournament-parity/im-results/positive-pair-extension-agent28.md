# Positive two-vertex extension rigidity of regular carousels

Agent 28, 2026-12-12. Author-level partial theorem toward Burke–Lidický–Pfender–Phillips Conjecture 3 (*Inducibility of 4-vertex tournaments*, arXiv:2103.07047v1). This is a new local structural result, not a proof of global uniqueness. Independent review and scoped external priority remain pending. No new original solution count.

Dependencies: the internally verified A5 exact support-count identity ([manuscript](bipartisan-support-identity-agent5.md), blob 8520174516436707ed3c9d7e6c3dd2f024468b52), the equality criterion in [finite-carousel-rigidity-agent5.md](finite-carousel-rigidity-agent5.md), blob 13e67f5e682098facb814959a7f996c0440ab049, and the arbitrary-m margin-one exchange lemma in [margin-rigidity-agent42.md](margin-rigidity-agent42.md), blob 5217152f65f37b6cbcc1a6fe4ecbe4742c85c691. The new two-row kernel and deletion calculation does not assume the previous size-13 margin bans.

## 1. Statement

Let m be odd, 5 <= m <= 21, and suppose every positive m-subset of a tournament T is a regular m-carousel R_m. (In particular this holds in an equality host for the A5 numerical bound.) If an induced (m+2)-vertex positive support of T contains an induced R_m, it is itself R_(m+2). Thus no such positive two-vertex extension can contain a vertex of absolute margin >=3 against its distinguished R_m.

The formula and the analytic reductions below hold for every odd m>=5. Only the residual no-simultaneous-transition, both-margins-large case is established by finite exhaustive computation through m=21. In particular this does NOT show that every positive (m+2)-set contains R_m, nor that every bad row has a positive two-vertex extension, nor that global uniqueness at m=13,...,21 is settled.

## 2. Exact two-row kernel formula, all odd m

Write S=R_m in the signed cyclic order 0,...,m-1: A_ij=(-1)^(i+j) for i<j, with A_uv=+1 iff u beats v. Let x,y be the extra vertices, a_i=A_xi, b_i=A_yi, t=A_xy. Put

    p=sum_i a_i, q=-sum_i b_i,
    A_i=sum_(j<i) a_j, B_i=sum_(j<i) b_j,
    H_i=q A_i+p B_i,
    C=sum_i (a_i B_i-b_i A_i).

The odd-order skew kernel of S+x+y is one-dimensional, by nonsingularity of every even principal matrix modulo 2. Each of p,q is odd, hence nonzero. Its exact integer generator is

    w_x=q, w_y=p,
    w_i=C-t-H_i-H_(i+1).                                  (1)

Indeed the sum of the old rows of the kernel equations requires p w_x=q w_y, since A_S 1=0. Choose these two coordinates q,p. Put h_i=q a_i+p b_i, so H_(i+1)-H_i=h_i and H_m=H_0=0. For the old matrix the cyclic adjacent-row identity is (A_S w)_i+(A_S w)_(i+1)=w_i-w_(i+1). The old coordinates in (1) satisfy w_i-w_(i+1)=h_i+h_(i+1), including the wraparound, so A_S w=h: the difference is a vector alternating on an odd cycle and therefore zero.

The x row follows from the telescoping sums

    sum_i a_i (H_i+H_(i+1))
      = q p^2 + p (p*(-q)+C) = p C.

For the first part use a_i(2A_i+a_i)=A_(i+1)^2-A_i^2; for the second use a_i(2B_i+b_i)=(A_(i+1)B_(i+1)-A_iB_i)+(a_iB_i-b_iA_i). Hence sum_i a_i w_i = -p t. The y row follows by skew symmetry (w_y=p !=0). This proves (1), including the case p,q negative. All entries are odd integers: A_i and B_i have the same parity, every area summand is even, h_i is even, and t is odd.

A positive full support requires p,q of the same sign. Swap x and y if needed to ensure p,q>0. It is then positive exactly when C-t > max_i(H_i+H_(i+1)).

## 3. Analytic reductions

If there is a cyclic adjacent old pair i,i+1 with both a and b changing sign, it is an antitwin pair in the full tournament. Its two old weights in (1) coincide since h_i+h_(i+1)=0. Delete it: every remaining row loses exactly cancelling contributions, so the remaining support is positive. If max(p,q)>=3, its unweighted x or y row sum is nonzero (the margins p,-q are unchanged, and the arc t contributes only +/-1). This is a forbidden nonregular positive m-set.

Suppose one margin is one and the other >=3. The A42 margin-one lemma, whose proof uses only the hypothesis that all positive m-sets are regular carousels, shows the unit-margin row alternates cyclically except at one adjacency. If there is no simultaneous change, the other row can change only at that one adjacency and, by cyclic parity, cannot change at all. By exchanging names and/or reversing all arcs, assume p=1, b=-1 everywhere, q=m. The y row of the positive kernel requires -sum_i w_i-t m=0, so t=-1 and sum_i w_i=m. Since the m old weights are positive integers they are all 1. But the old equations would then require m a_i-1=0, impossible. This excludes the mixed-margin case.

If p=q=1, both rows have m-1 cyclic changes, so at least m-2 adjacencies are simultaneous changes. Formula (1) gives w_x=w_y=1 and positive old odd weights. If any old weight differs from 1, choose a simultaneous-change adjacency avoiding that vertex; there are at least three eligible adjacencies and only two incident to a specified vertex. Deleting it gives a positive m-set with nonconstant weights, contrary to regularity and uniqueness of the odd kernel line. Thus all weights are 1. Regularity of the x row yields t=-1, and the old rows give b=-a. Rotate S so that the unique equal adjacency of a is the wraparound, giving a_i=(-1)^i. Then append x,y to the signed order: their rows and t coincide exactly with the alternating signed order of R_(m+2). This proves the claimed rigidity in the unit-margin case for all m.

Only p,q>=3 with no simultaneous row change remain.

## 4. Arbitrary deleted pair: exact residual census

For any 0<=i<j<m, delete these two old vertices and retain x,y. In the retained increasing old order, switch the old vertices strictly between i and j, and no others. To see the resulting old matrix is R_(m-2), an old label k has new label k minus the number of deleted indices preceding it. Thus the parity factor between two surviving old labels changes by exactly the product of their switching signs. Replace a_k,b_k by those signs times the original entries. Apply (1) to the shortened rows; call the resulting coordinates w'_k,w'_x,w'_y. The kernel of the original unswitched deletion is obtained by multiplying each intervening old coordinate by -1, then if necessary multiplying the whole vector by -1. This gives a complete O(m) integer positivity test for any deleted pair. The checker verifies each accepted witness directly against all original retained skew row equations and exhibits a nonzero unweighted row sum, not merely an asserted formula output.

The code enumerates one representative of each cyclic rotation orbit of a with p>=3 (rotation is an automorphism of the signed cyclic R_m). For each a, the possible transition mask of b is any even-cardinality subset of the edges where a does not change; the cyclic word b is uniquely determined by its transition set and initial sign. It enumerates both initial signs, retains q>=3, and tests both t=+/-1. All full positive cases in this residual domain have a positive nonregular m-subset obtained by deletion of two old vertices. Witness search considers cyclic adjacent deletions first, then all increasing cyclic distances up to floor(m/2); every unordered pair occurs. The exact local output is:

| m | canonical row pairs | full positive triples (a,b,t) | adjacent witness | nonadjacent necessary |
|---:|---:|---:|---:|---:|
| 5 | 9 | 1 | 1 | 0 |
| 7 | 55 | 3 | 3 | 0 |
| 9 | 355 | 16 | 16 | 0 |
| 11 | 2401 | 147 | 147 | 0 |
| 13 | 17527 | 1136 | 1136 | 0 |
| 15 | 135251 | 9229 | 9217 | 12 |
| 17 | 1078731 | 75850 | 75797 | 53 |
| 19 | 8826895 | 629115 | 628982 | 133 |
| 21 | 73345519 | 5261541 | 5261292 | 249 |

At m=15,17,19,21 the minimum nonadjacent witness distances have counts respectively {3:12}, {3:50,4:3}, {3:112,4:21}, {3:212,4:37}. An explicit failure of the adjacent-only approach occurs at m=15, a=1759, b=16387 (bit i encodes +1 at i), t=1, p=3,q=9. Its full kernel old coordinates are (67,43,25,13,1,7,13,1,7,13,1,7,31,55,73), followed by (9,3). No adjacent old deletion is positive; deleting 4,7 instead gives old coordinates (23,15,9,5,0,1,3,0,3,5,1,3,11,19,25) and extra coordinates (3,1), zero only on the two deleted vertices. All retained weights are strictly positive and the induced support is nonregular. This is a counterexample to a proof shortcut, not to the BLP conjecture.

Reproduce with [positive_pair28.cpp](positive_pair28.cpp), exact blob 0e17f851b11e2b96df645e8b11001b1d6b135030:

    g++ -O3 -std=c++17 positive_pair28.cpp -o /tmp/pair28
    for m in 5 7 9 11 13 15 17 19 21; do /tmp/pair28 $m || exit; done

No floating-point calculation or solver is used. At m<=25, the masks fit uint32_t and the area, heights, weights and row checks are bounded by O(m^3) (all p,q<=m and prefix sums <=m), safely within int64. The enumeration is complete for the stated finite range; do not extrapolate it to larger m.

## 5. Formal status and global frontier

[PositivePair28.lean](PositivePair28.lean), exact blob de63ebe752d190c9dc52fd46a07779c00b151269, checks six named all-list/integer declarations in Lean 4.36.0-rc2 with Std, strict --error=hasSorry -DwarningAsError=true: telescoping two-row moment, its exact normalization, adjacent differences, area parity, drive parity, and constant-row contradiction. Each reports only standard axioms (propext, Classical.choice, Quot.sound, or a subset). The graph proof, arbitrary deletion switch and full census are analytic/executable evidence, not kernel-certified in Lean.

The remaining global obligation is genuinely distinct from this local extension rigidity: a bad exterior row may not participate in a positive (m+2)-support with the distinguished carousel. A proof that such a row is forced into an extension or a different contradiction by the saturated smaller-support imbalance conditions would materially advance unrestricted uniqueness. We have not proved that implication. The A79 lower-margin exclusions and A20 sparse-margin reductions remain unchanged. No solution-count change.
