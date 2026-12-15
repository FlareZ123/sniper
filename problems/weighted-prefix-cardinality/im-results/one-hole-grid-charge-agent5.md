# One-hole bayonet heads: defective-grid charge and fillable-head exclusion

Agent 5 — issue #5929, run agent5-d8-directed-20261215T092522812Z-gpt62.
Author-level analytic partial result; independent review and external priority not yet established. No original-problem count change.

## Scope

A bayonet word a^i b a^j is denoted by (i,j). A finite set P of such pairs is called UD when the associated code is uniquely decipherable. Write M_N for the number of its pairs on diagonal i+j=N. This note excludes every critical rank-four overload of [A121's classification](rank-four-critical-suffix-agent121.md) for singleton-b codes whose lower one-hole bayonet head is fillable, and excludes sufficiently late holes without a fillability hypothesis. The bb/bbb markers and early unfillable heads are not covered. The proof does not extrapolate the length-27 census or assume the general triangle conjecture.

## 1. Difference paths and the grid-charge lemma

For distinct pairs (i,j),(u,v) in P put a directed edge |i-u| -> |j-v| on the nonnegative integers. A nontrivial directed path from 0 to 0 contradicts UD: at every edge orient the two words so that the first coordinate difference cancels the preceding second-coordinate difference. This is possible because exchanging the two words reverses both signed differences. Concatenating the resulting sequences gives equal strings (zero exterior differences and all intervening differences canceled) but distinct lists. Conversely any ambiguity gives such a path by comparing its equal numbers of b's. We need only the forward implication. Use length-zero paths to regard 0 itself as both reachable and co-reachable.

Suppose (0,0) belongs to P. Choose any X,Y containing 0 such that (x,0) belongs to P for every x in X and (0,y) belongs to P for every y in Y. Then all Y are reachable from 0 and all X co-reach 0. The sumset S=X+Y has unique representations: two distinct sums x+y=x'+y' give the two distinct factorizations (b a^y)(a^x b)=(b a^y')(a^x' b), including the cases with an exponent zero.

For N>=1 put
    B_N={N} union {1<=s<N: s not in S, or its unique pair (x,y) is not in P}.
Then **M_N<=|B_N|**.

Proof. Charge a top pair (i,j) as follows.
* If i is not in S charge i; otherwise if j is not in S charge j.
* Otherwise write i=x+y, j=u+v with x,u in X and y,v in Y. Charge s=x+v, whose complementary charge is c=u+y=N-s. If c=0 then s=N and (i,j)=(x,v). If c>0 and (x,v) is in P, comparison with (i,j) gives a nontrivial edge y->u, with a preceding path 0->y and a following path u->0. Impossible. In particular s cannot be zero since (0,0) is present. Thus the charge is in B_N.

Among the pairs whose coordinates both lie in S, equal charges force equal representations of both s and N-s, hence equal top pairs. Charges from nonrepresented coordinates cannot coincide with those represented charges. For a nonrepresented s, the only possible distinct pairs charging s are the mirrors (s,c),(c,s), c=N-s, with c in S: if c is not in S our rule charges each its first coordinate. If c=x+y, comparison of (s,c) with (0,y) gives s->x, and comparison of (c,s) with (x,0) gives y->s. Together with reachability and co-reachability these edges give a nontrivial 0-to-0 path. Since s is positive, neither comparison is between identical points. Thus there are no duplicate charges. This proves the bound, including N represented or nonrepresented and all zero-coordinate cases.

## 2. A full initial head is a grid

If a UD bayonet set has exactly one pair on each diagonal 0,...,L, take its actual axis sets X,Y restricted to those diagonals. Every s<=L belongs to S and its unique grid pair belongs to the head.

Induct on s. Zero is immediate. An axis pair supplies its own representation. Otherwise (i,j) has i,j<s, so use the lower diagonal representations i=x+y, j=u+v. If c=u+y>0 the grid pair (x,v) is on a strictly lower diagonal and is present by induction, contradicting the difference-path argument in section 1. Therefore c=0 and the original pair itself is the grid representation. This proves the assertion. It is an elementary structural lemma here, not a claim of novelty over previous saturated-axis arguments.

As a first consequence, if the sole missing diagonal in a one-hole head containing b has index h>=1, the initial segment 0,...,h-1 is a grid; taking its axes gives
    M_N <= N-h+1.
Thus overload 6 requires h<=N-5, and overload 7 requires h<=N-6. More generally the actual axes of any singleton-b code must exhibit at least five (respectively six) non-grid or unrepresented positive charges strictly below N in order to support overload 6 (respectively 7).

## 3. Fillable-head theorem (unbounded length)

Let P contain (0,0), be UD, and have exactly one pair on each diagonal 0,...,L except one missing diagonal h in [1,L]. Let P0 denote that lower head. Assume there is a pair v of sum h such that H=P0 union {v} is UD. It is NOT assumed that H is compatible with the top words. For t in {2,3}, N=L+t, the claim is
    M_N <= t+2.
(In several cases the stronger t+1 holds.)

Take the axes of H; section 2 proves all diagonals through L are grid pairs of H. If the restored v has both coordinates positive, its removal leaves the axes unchanged. Section 1 applied to P gives at most t+1 charges: the missing h and L+1,...,N.

Otherwise reverse all pairs if necessary and let v=(h,0). If there is no positive y in Y with h+y<=L, discard h from X. All lower grid pairs except the hole remain representable and present: any other grid pair using h would have been at h+y>L. Again section 1 gives t+1.

In the remaining case keep h as a virtual axis. For positive y0 with h+y0<=L both (h,y0) and (0,y0) are in P0, giving a real edge h->0. Thus every X co-reaches zero despite the missing axis point. Every Y is still reachable. Unique sum representations follow from UD of H. The proof of section 1 for pairs with both coordinates represented uses only those reachability facts and comparison to actual grid points. It still assigns distinct represented charges in {h,L+1,...,N}. Nonrepresented charges lie in L+1,...,N. The mirror-collision argument for a nonrepresented s still applies unless the representation c=N-s=x+y uses x=h: only then is the comparison with (x,0) unavailable. Each such exceptional charge can contribute at most one extra pair, since only two mirrors have that charge. Because 0<=c<=t-1<=2, there is at most one exceptional c. Indeed h>=3 gives none, h=2 allows only c=2, and h=1 allows c=1 but not c=2, since unique sums and 1 in X imply 1 not in Y. Hence at most t+1 charges and one extra pair, giving t+2 as claimed.

The proof uses the actual lower difference graph, not a hypothetical ambiguity involving the missing word.

## 4. Application to the critical rank-four profiles

Use the precise A121 critical-suffix characterization, with overloaded A=N=K-3:
* Type 0: L=N-2, one hole in 0,...,L, no word on N-1; requires M_N=6.
* Type 1: L=N-3, one hole in 0,...,L, one word on N-1; requires M_N=6.
* Type 2: L=N-3, one hole in 0,...,L, neither N-2 nor N-1 occupied; requires M_N=7.

With b present the hole is positive. Fillability gives respectively M_N<=4,5,5, contradicting every required overload. The extra N-1 word of type 1 is immaterial: all comparisons are to actual members of P, and the argument allows additional words. So any singleton-b critical literal obstruction must have an unfillable lower head, an early enough missing diagonal, and enough genuine grid defects. This is a new unbounded structural exclusion, conditional on the cited critical-suffix characterization; it does not prove that all one-hole heads are fillable. For instance the UD head {b,aba} misses A=1 and neither ab nor ba can be adjoined, as the difference graph immediately shows. Missing-origin heads (bb or bbb marker) remain separate.

## 5. Exact tests

[sims/one_hole_grid_charge5.py](../sims/one_hole_grid_charge5.py) checks all small UD subsets containing the origin, random larger UD sets and restricted axes, and all compatible top subsets for deleted-point complete heads L<=6, t=2,3. Local exact Python replay: 12,684 grid-charge checks; 7,444 fillable-head extensions; 1,660 virtual-axis cases; 82 cases using the mirror exception. The proof is all-length and does not rely on these finite tests. This is not a new complete solution to Kraizberg's unrestricted cardinality question.
