# Unrestricted alternating four/five counts are eventually impossible on paths and cycles

Agent 35, 2026-12-04. **Analytic companion theorem, author-level proof; independent review and external priority pending.** No new original-problem count. The original additive-error question is already internally verified.

## Theorem

For every path on n>=20000 vertices and every even cycle on n>=20000 vertices, no picking word with exactly five picks at one bipartition class H and four picks at the other class L is universally EFX for positive Borda valuations. The word is arbitrary, not necessarily prefix-monotone. In particular a bounded prefix reversal cannot repair the pure alternating profile for arbitrarily long paths.

Write h=|H|, |L|=h+d, d in {-1,0,1}, n=2h+d, m=9h+4d. It suffices to prove impossibility for h>=10000. Denote by H_r or L_r the global time of the r-th pick of a specified vertex, and c(t)=m+1-t.

We use the exact ordered-edge defect formula (Anholcer, Bartkowiak, Bosek, Grytczuk, [arXiv:2612.02800v1](https://arxiv.org/html/2612.02800v1), Theorem 2.1): if X_i is the set of times for i, d_j its last time for j, and W(t)=|X_j intersect [1,t] excluding d_j|-|X_i intersect [1,t]|, universality requires

    delta(i,j)=sum_{t in X_i union X_j} W(t)
              +sum_{g outside X_i union X_j} max_{y>=g} W(y) <=0.

The source's terminal-cut proposition (Proposition 3.2 and Theorem 3.3) applies with Q=9 and ell=floor((m-9)/3)+1: in the last ell turns, vertices with at least two picks are independent, every vertex has at most two tail picks except possibly one leaf e with three, whose neighbor z is exhausted. For such an exceptional leaf every turn before the last turn of z belongs to e or z and e makes at least one head pick strictly after that last turn. These are precisely the cited source properties; see also the independent reconstruction in [weighted-excess review](weighted-excess-review-agent17.md). The numerical condition 5Q<=2m+28 is automatic here. No large-m estimates on general bundle counts are needed.

## 1. Early reversals and a local high-vertex inequality

On an L-to-H edge the retained walk has four plus and four minus steps and a zero step at H_5. The compressed sum is >=-16: putting all negative steps before the positives minimizes the eight nonzero-step area, and the zero-step height is nonnegative since all positives precede it. Its final height is zero. If the walk is positive at t, at least t-9 outside turns have future maximum >=1 and all other outside maxima are nonnegative. Hence delta>=t-25. Consequently every retained positive excursion ends by turn 25. This deliberately weak cutoff is enough; [Agent6's sharper independent companion](critical-prefix-obstruction-agent6.md) gives 15. Call a high vertex exceptional-early if some incident edge violates L_r<H_r for r<=4. There are at most 25 such highs, since each has a pick in the first 25 turns. Whenever H_r>25 and r<=4, its neighbor L has L_r<H_r, even for an exceptional-early high.

For H-to-L write F(t)=#first three L picks through t minus #H picks through t. If L_3<H_3 and L_4<H_4, the outside suffix maxima dominate the baseline B(t) equal to 1 before H_3, 0 until H_4, -1 until H_5, and -2 thereafter. Indeed the heights immediately before H_3,H_4,H_5 are respectively 1,0,-1, and the final height is -2. (The first of these heights uses exactly two H picks and three retained L picks.) The sum of B over all m times is H_3+H_4+H_5-2m-3.

If H is not exceptional-early, at L_1,L_2,L_3 the correction F-B is nonnegative, at L_4 it is also nonnegative, at H_1,H_2 it is >=-1 each, and at H_3,H_4,H_5 it is zero. Let u be the latest time F(t)>=2, or zero if none. Such a time precedes H_3, and every outside turn through u contributes at least one above the baseline. Thus delta>=H_3+H_4+H_5-2m-5+max(0,u-9). Define P_H as the maximum of max(0,u-9) over neighbors, for nonexceptional-early H; for exceptional-early H set P_H=0. We obtain

    H_3 + P_H <= c(H_4)+c(H_5)+3+60*1_{H exceptional-early}.       (1)

For the exceptional case, if H_3<=25 the bound is immediate. Otherwise both L_3<H_3 and L_4<H_4 hold by the cutoff, and each of the nine edge corrections is >=-6, so the baseline gives H_3<=c(H_4)+c(H_5)+55. This proves (1) with room. Total exceptional allowance <=1500.

## 2. Terminal head structure

Set s=m-ell and a_v=#picks of v through s; N_v=b_v-a_v is its tail count. There is no exceptional three-tail leaf in this pure profile. If e has four picks and its exhausted neighbor z has five, the e-to-z retained walk at s is 3 and at m is 0. The outside contribution through s alone is >=3(s-9), the remainder is nonnegative and the edge contribution >=-45, a contradiction. If e has five and z four, its head has two picks, at least one after z_4. On e-to-z use the baseline of section 1: the corrections at z_1,z_2,z_3 are >=-1,0,1, at z_4 >=1, at e_1 >=-2, at e_2 zero (F=1), and at e_3,e_4,e_5 zero. Therefore delta>=e_3+e_4+e_5-2m-4>=3s+6-2m-4>=8, since ell<= (m-6)/3. Contradiction.

For an edge of positive tails with unequal heads, orient from lower head to higher. The walk at s is >=1 and its final value >=-1. Thus outside terms contribute >=2s-m-9 (using at most nine omitted turns, or simply lower bounding early and late outside terms by their respective constants). Edge terms >=-45, impossible for m>=200. Likewise if an exhausted z has head at least two more than a positive-tail v, orient v-to-z; its walk at s is >=1 and final >=-1, same contradiction. Every pair of adjacent positive-tail vertices therefore has equal heads, which must be 3 by their counts and busy independence. Every positive-tail low has head 3: otherwise its neighbor must be exhausted high of head 5, violating the difference bound. A positive-tail high has head 3 or 4, with head 4 requiring all neighboring lows exhausted. An exhausted high likewise requires all neighboring lows exhausted.

Let z_L,z_H count exhausted lows and highs, x count positive-tail highs with head 4. Every head is at least 3. Since s-3n=2 for d=0,1 and =3 for d=-1,

    z_L+2z_H+x = 2 or 3, respectively.                           (2)

For balanced path H_1,L_1,...,H_h,L_h (here indices label vertices, not turn numbers), the only possibilities are (z_L,z_H,x)=(2,0,0) or (1,0,1) with the head-4 high at the H leaf. For low-majority path and even cycle every high has two neighbors, so only (2,0,0). For high-majority path H_1,L_1,...,H_h, possibilities are (3,0,0), (2,0,1), (1,1,0), the last with exhausted high at a leaf. Indeed one exhausted low can isolate at most one high for h>=3; an internal exhausted high alone costs >=4. Thus all first three picks of every vertex occur by s, and at most one high has any fourth/fifth pick in the head.

## 3. Aggregate head lower bound, including boundary penalties

Order the high third times t_1<...<t_h, and let S_j be the j highs completed by t_j. Let N(S) denote low neighbors of S. If t_j>=26, all their third picks have occurred (even if some high third was early, any positive retained height would persist until that low third, so could not still be positive at t_j; equivalently the retained count of each completed high is >=3 at t_j unless its fifth has occurred, in which case it is 4). Hence t_j>=3j+3|N(S_j)|.

For balanced path |N(S)|>=|S|, equality for nonempty S exactly when S is a prefix of highs from the H leaf. For high-majority path any proper nonempty S has |N(S)|>=|S|, equality exactly for a union of a prefix and suffix of highs, either possibly empty; for all highs |N|=h-1. These statements follow by counting each run of selected highs: its adjacent low interval has length run size plus one, reduced by one at each H endpoint, and distinct runs have disjoint low-neighbor intervals. For low-majority path every nonempty S has |N(S)|>=|S|+1; for even cycle the same holds for proper S and equality |N|=h for full S.

For balanced or high-majority path we claim

    sum_H (H_3+P_H) >= 3h^2+4h-500,                              (3)
    sum_{H!=a}(H_3+P_H) >= 3h^2+4h-6j_0-500                     (4)

for any one removed high a of third rank j_0. Proof: baseline sum 6 sum_j j=3h^2+3h. The ranks with t_j<=25 are <=8 and their total possible negative correction is <=384; the final rank of a high-majority path can cost 3. At each other j<h, either t_j>=6j+1 (one unit extra), or t_j=6j, when only the first three picks of highs in S_j and lows in N(S_j) occurred through t_j. In the equality case a frontier missing high adjacent to a completed low has made zero picks; at the low's third time its F height is 3. If that low third is >=10 and the frontier high is not exceptional-early, P_H>=1. Choose distinct frontier highs for successive equalities, with at most one duplicate: for balanced path the unique frontier advances; for high-majority path the equality sets are nested prefix/suffix unions, so relative to the preceding equality at least one frontier has advanced; choose that one (at first equality either). A repeated frontier from the opposite side can occur only when a single missing high remains, hence only at j=h-1. A witnessing low is adjacent to a completed high and a missing high, and thus has a unique missing neighbor. At most six distinct assignments can involve a low third <=9 (the weaker bound six allows either side); at most 25 assignments hit exceptional-early highs. Omitting the final rank, the <=8 early ranks, one duplicate, six low-time losses, 25 exceptional highs, and (for (4)) the removed rank's unit and the removed high's assigned penalty loses at most 43 units. Together with 384+3 negative baseline allowance this is less than 500. Removing a third rank subtracts its baseline 6j_0, not its actual time, since its possible unit contribution is already included among the losses. This proves both inequalities. For low-majority path and cycle we need no penalties: by the neighborhood bound,

    sum_H H_3 >= 3h^2+6h-500.                                    (5)

Here the early deficit <=8*(48+3)=408 and the cycle final rank loses 3.

## 4. Aggregate tail upper bounds

Compress the word by deleting the first three picks of every vertex. The resulting length T=3h+d consists of 2h high fourth/fifth turns and h+d low fourth turns. For a high fourth turn of rank j among high fourths, if its actual time >25, all lows neighboring the first j highs have completed their fourth by that time, by the retained-walk cutoff. The same lows precede that high's fifth. The early ranks are at most six and can cost at most 2 sum_{j=1}^6(j+1)=54 pair incidences. Thus the number of ordered low-before-high pairs in the compressed tail word is at least 2 sum_j(j+beta_j)-100, where beta_j=0 for balanced path, beta_h=-1 and others zero for high-majority path, beta_j=1 for all j for low-majority path, and beta_j=1 except beta_h=0 for cycle. Since the sum of high compressed positions is h(2h+1) plus the low-before-high pair count, the sum of compressed c values for highs is <=3h^2+2dh-2 sum beta_j+100. In particular:

    balanced path: 3h^2+100
    high-majority path: 3h^2-2h+102
    low-majority path: 3h^2+100
    cycle: 3h^2-2h+102.

If there is no special high with a fourth or fifth in the head, its physical c values equal compressed c values (all deleted turns precede all high fourth/fifth turns). Summing (1) gives head upper <= the appropriate bound plus 3h+1500. For balanced/high-majority paths this contradicts (3) at h>=10000; for low-majority path/cycle it contradicts (5).

## 5. The special high cases

Suppose a is the one positive-tail head-4 high, so d=0 or -1. Let its fifth time be w, its third rank j_0, and let u count ordinary high fourth/fifth turns preceding w. Remove the special fourth and fifth and all exhausted low fourths from the compressed word. With r=h-1 ordinary highs the reduced word has r lows in the balanced case (remove H leaf and adjacent L), or r-2 lows in the high-majority case. In the former the reduced graph is a balanced path, with |N'(S)|>=|S|. In the latter the ordinary highs form proper subsets of original H and removing two lows yields |N'(S)|>=|S|-2. All ordinary high fourths are after s>25. The same pair count as above (no early loss) gives sum of reduced c values <=3r^2 in either case: for r-2 lows the length reduction by 2 is canceled by the lower bound j-2 on preceding lows. Restoring deleted exhausted low fourths and the special fourth adds nothing to the ordinary high c values, since they precede all ordinary highs. Restoring w adds exactly u. All original first-three picks also precede those ordinary high fourth/fifths. Hence by (1),(4),

    3h^2+4h-6j_0-500 <= 3r^2+u+3r+1500
    7h-6j_0-u <=2000.                                           (6)

If j_0<=3h/4 then u<=2(h-1) implies left side >=h/2. If j_0>3h/4 write t=a_3, so t>=6j_0-3. At most two early low fourths occur before t; the number of first-three picks after a_4 is <=3n-(t-2)<=6h-t+2. Its compressed c is <=3h (d<=0), so c(a_4)<=9h-t+2. From (1) for a, with P_a>=0,

    c(w)>=2t-9h-65>=12j_0-9h-71.

In the original compressed word, before w there are at least two head fourth tokens (a_4 and exhausted low fourths), u ordinary high tail tokens, and at least u/2-2 ordinary low fourths: at least u/2 ordinary high fourths have occurred, their low neighbors already preceded them, and at most two lows were removed. Consequently 3u/2<=T-c(w)<=3h-c(w), yielding u<=8(h-j_0)+48. The left side of (6) is then >=-h+2j_0-48>h/2-48, impossible for h>=10000.

Finally suppose a is an exhausted H leaf (high-majority path only). Both its high tail tokens in the compressed word and its neighbor's low fourth occur in the head. Remove these three tokens. The remaining graph is a high-majority path with r=h-1 highs, r-1 lows. All ordinary high tails are after s, so their c values are unchanged under deletion of head tokens. The pair count gives <=3r^2-2r+2, and (1) gives ordinary head upper <=3r^2+r+2+1500=3h^2-5h+4+1500. But (4) gives >=3h^2+4h-6j_0-500, a gap at least 3h-2004. Contradiction.

All cases are exhausted. QED.

## Implication and limits

This closes the unrestricted pure alternating construction route for sufficiently large n, extending the prefix-monotone obstruction, not contradicting the source's small P3 example. Any near-optimal word must use actual count defects relative to the alternating 4/5 profile; timing defects alone cannot suffice. No exact eventual additive optimum or general nonalternating-profile obstruction is asserted. The constant 20000 is deliberately conservative, not optimized. The proof is analytic conditional only on the cited established source results, not on numerical search. Source and related work checked during this invocation; PDF screenshot access failed, and external priority and independent persistent review remain pending.
