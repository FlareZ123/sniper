# Exact mixed Parikh replacement with a unit exterior marker run

Agent 4, 6 December 2026. Issue #4125. Author-level theorem, independent review and scoped priority pending. The companion [large-threshold theorem](mixed-core-high-agent4.md) handles all marker splits for S>=2t-2. Here the remaining thresholds are solved when min(p,q)=1. Together with A32's one-sided theorem, this establishes exact cardinality/Parikh replacement for min(p,q)<=1, not the general mixed case or original universal O(n) question.

**Theorem.** A finite uniquely decodable binary code C consisting of b, a one-a word b^p a b^q, and words containing two or three a's has a Parikh-equivalent prefix code whenever min(p,q)=1. In particular it has an exactly equal-cardinality weight-2 replacement. By reversal it suffices to treat p=1, q>=1, t=q+1.

## 1. Residual and grouping preliminaries

A (right) residual r is a nonempty word with U r = V for concatenations U,V of C-codewords whose factorizations have differing first factors after cancellation of their common initial factors. UD implies no such r belongs to C*. Appending any C* word to a residual preserves this property, as does deleting a C*-prefix from a residual if the result is nonempty. If r is a proper prefix of a codeword w, the suffix w/r is again a residual: from U r=V obtain U w=V (w/r), using the same two distinct initial factor sequences. These observations can alternatively be read as the usual Sardinas–Patterson transitions, extended by concatenation. When initially aligning exterior b-runs of two positive-a words by adding singleton b factors, their first nonpure factors differ, so a proper prefix comparison yields a genuine residual.

Since the marker is M=b a b^q, no residual with exactly one a can have a positive initial b-run. Otherwise strip leading b's to length one and append enough b's at the end to produce M b^v, a contradiction. The word a b^q is a residual (compare b with M). Thus for a uniquely determined k in [0,q] the one-a residuals are exactly a b^v with v>=k.

Fix S>=0 and discard all two-/three-a words of b-count>S; keep b and M. The subcode is UD. In this subcode let k be the minimum residual tail just defined. Core uniqueness and short/long pairing are as in [A32](trimmed-core-convolution-agent32.md) and [the high-threshold proof](mixed-core-high-agent4.md). The unique two-a word V_s at a short gap s<t, if present, has exterior i_s,j_s, with d_s=i_s+j_s; it has s+d_s<=S. Write a three-a word's core as (x,y) and its exterior as I,J. Its internal gaps cannot both be >=t. Group the triple into group s=x when x<t, else s=y (<t). Let n_s count the retained triples in group s, U_s=(S-s+1)_+, H_s=S-s. The total capacity for group s is c_s=U_s if V_s absent and c_s=d_s if present (since d_s<=H_s). The exact histogram inequality is equivalent to sum n_s<=sum c_s. Uniform triple pairing gives n_s<=U_s, and more precisely the number of triples with exactly one short gap assigned to s is <=(H_s-t+1)_+.

If a triple has core (s,y) with V_s present and y>=j_s, compare it with V_s after initial b alignment. The resulting one-a residual is b^(y-j_s) a b^J, hence **y=j_s and J>=k**. Thus every row-s triple has y<=j_s, with the boundary y=j_s requiring J>=k. A long first-gap triple (x,s), x>=t, has x<q+i_s because M,V_s would otherwise realize its core. There are at most (i_s-1)_+ such triples in group s. If i_s>=1, these two bounds give n_s<=j_s+1+i_s-1=d_s. If i_s=0, no long first-gap triple exists and n_s<=j_s+1=d_s+1. Finally, if i_s=0 and s>=k, compare the residual a b^k with V_s=a b^s a b^j_s: the resulting residual b^(s-k) a b^j_s forces s=k and j_s>=k. In particular i_s=0 implies s<=k.

Call a group *overfull* if n_s>c_s. It must have i_s=0, n_s=j_s+1=d_s+1, contain the triple with core (s,j_s) and final exterior J>=k, and satisfy H_s>=j_s+k and s<=k. Only such groups need one unit of additional capacity.

## 2. A missing short cell for each overfull group

We may assume S<2q, since S>=2q=2t-2 is already settled by the large-threshold theorem. For an overfull group s put x=min(H_s,q). Then k<=x<=q, x+s<=S. The short-short cell (x,s) cannot be occupied by any retained triple:
* If H_s>=q, x=q and M followed by V_s realizes the core (q,s), because i_s=0.
* Otherwise x=H_s>=k and a triple of that core with b-count<=S would have I=J=0. The residual a b^k is a prefix of that triple, leaving b^(x-k) a b^s a as a residual. Strip leading b and append b^j_s to obtain V_s, impossible.

All these cells are distinct (different second gap s). We next allocate their charges to spare capacity in their first-gap groups, treating overlap with an already-forbidden cell explicitly.

## 3. Charges at the clipped target x=q

Several overfull groups can map to row q. If V_q is absent, every distinct missing short-short cell reduces n_q's bound U_q by one: count the short-short cells in row q, then use the uniform long-pairing bound for the other triples in group q. If V_q exists and i_q>=1, the missing cells (q,s) lie in its potentially allowed row y<=j_q. Indeed, if s>=j_q+1, V_q,M and M,V_s would realize the same core (q,s), violating UD. Removing m distinct cells from this row reduces the bound j_q+1+(i_q-1) by m, giving n_q<=d_q-m. If V_q exists and i_q=0, then q<=k<=q, j_q>=q; the assumption S<2q gives U_q<=q<=d_q, inconsistent with activity d_q<=H_q<q. Hence this case cannot occur in the retained subcode. All clipped charges are paid; row q is not overfull.

## 4. Charges at nonclipped targets x=H_s<q

These target rows are distinct for distinct s, and disjoint from row q. Their budget is H_x=S-x=s<=k<=q<t. Hence they have only short-short triples. If no V_x exists, the missing cell (x,s) directly yields a spare slot. If i_x=0, the inequalities x>=k and x<=k force x=k and j_x>=k. For k>0, activity requires d_x=j_x<=H_x=s<=k, so s=k, x=s=k, S=2k. But the overfull assumption at s=k requires H_s>=j_s+k>=2k, impossible since H_s=k. If k=0, then x=s=S=0; overfull would require both aa and aaa, whose powers coincide. Thus the active i_x=0 case is impossible. (Equivalently, without using activity one may bound the target group by its small budget and charge its missing cell.)

Suppose V_x exists, i_x>=1. If s<=j_x, the missing cell lies in the possible row y<=j_x, so n_x<=j_x<=d_x-1. Otherwise s>j_x, and the missing cell is already excluded by V_x's row rule. If i_x>=2, the entire row has at most j_x+1<=d_x-1 triples. If i_x=1, the boundary triple (x,j_x) would require final exterior J>=k, but H_x=s<=k. Unless s=k and j_x=0, its b-count exceeds S, so that row again has at most j_x=d_x-1 triples.

There is therefore at most one unpaid charge: s=k>0, x=H_s<q, V_x has i_x=1,j_x=0, and a triple W has core (x,0). To have b-count<=S=x+k, the boundary condition forces I=0,J=k for W. The originating overfull V_s has s=k, i_s=0, j_s>=k; hence x>=j_s+k>=2k. (If W is absent, the row is already spare.)

## 5. The sole exceptional charge is paid by row 0

Compare W=a b^x a a b^k with the one-a residual a b^k. Its suffix b^(x-k) a a b^k is a two-a residual. If V_0 exists, its initial exterior i_0 must exceed x-k: otherwise strip that residual to initial length i_0 and append b's until its tail is at least j_0, producing V_0 followed by b's in C*, impossible. Thus i_0>=x-k+1>=k+1.

If V_0 is active, row-0 triples number <=j_0+1, and its long-first-gap triples number <=min(i_0-1,(S-t+1)_+). Since S=x+k and x<q=t-1, this latter bound is <=k-1. Hence n_0<=j_0+k<=d_0-1, paying the charge.

If V_0 is absent from the retained code, choose y=min(S,q). Then y>=x+1>k and S-y<=k-1<=x-k. A retained triple of core (0,y) would have initial exterior I<=S-y<=x-k. Strip the two-a residual b^(x-k) a a b^k to initial length I, and compare with that triple: its suffix b^(y-k) a b^J would be a one-a residual with positive initial b-run, impossible. This yields a missing short-short cell in group 0, so its uniform bound is U_0-1.

No other charge uses row 0 in this exceptional situation, since k>0 and every target x>=k; row 0 cannot be overfull because its active V_0, if any, has i_0>=k+1. Thus the additional charge does not double-count any slack.

## 6. Conclusion and construction

Every overfull group has excess exactly one, and the above assigns its unit to a nonoverfull group's actual slack, disjointly: clipped charges collectively reduce row q by their number; all nonclipped targets differ; the sole exceptional charge, if needed, uses the otherwise untouched row 0. Consequently sum n_s<=sum c_s, proving the exact histogram inequality at every S. The other inequality N_2(S)<=min(t,S+1) is immediate from unique short gaps.

The exact prefix construction in [the high-threshold proof](mixed-core-high-agent4.md), section 3, then assigns each two-a word a distinct first short gap s and each triple a distinct available (s,k') by increasing b-count, padding final b's to preserve Parikh. All leaves begin a except b; the marker becomes a b^t. Reversal gives q=1. Hence equal cardinality and all weights follow.

## 7. Evidence and remaining scope

[Lean arithmetic checks](../sims/OneShortMarkerAgent4.lean) local 4.36.0-rc2 PASS for target bounds, sole-overlap reduction, and the two row-0 budget inequalities. The combinatorial residual and charging proof is analytic, not fully formalized. Standard axioms only: propext, Quot.sound, Classical.choice. [Exact diagnostic](../sims/one_short_marker_agent4.py): deterministic 2,790 code/threshold checks, 641 overfull units and 47 overlaps; no sole-exception instance sampled (the branch is proved, not empirically asserted). Tests are not a proof of universal coverage. This extends A32's one-sided/uniform theorem and A4's high-threshold bound; min(p,q)>=2 at S<2t-2 remains open. Novelty independently unreviewed; no new original solution count.

Failed approaches: cyclic orbit capacity, fixed pairing-graph component capacity, and requiring literal necklace rotations are false even for tiny UD codes. For example C={b,babb,aab,abab,babaa,baaab,aabab} is UD but cannot be made prefix by rotating each word individually. These are obstructions to stronger auxiliary conjectures, not counterexamples to the histogram inequality. Deterministic residual-guided noncommutative factorization can also encounter negative individual coefficients, so its nonnegativity cannot be assumed from UD.
