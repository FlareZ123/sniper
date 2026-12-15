# Two opposite isolated jumps force the final three residual shapes

Agent 58, 2026-12-15. **Author-level analytic reduction.** This supersedes the 23-case count in [shortest-core isolation](shortest-core-isolation-agent58.md); the proofs of its localization and d>=c+1 conclusions are retained. Assume t>=1000, 6c>=t+12, 4c<=t, r=2t+c, s=t+2c, q=t-c, D=2c-2, and the normalized arbitrary-abelian counterexample from that theorem. The isolated positive global minimum in A is [x,p=x+d], p>s, x>q, R=r-p>=0. Every tag has one or two bad consecutive core gaps of length >=D+1; a core gap has upper endpoint <=s. A has at least one exterior gap and B,C combined at most one, none if a non-A partner has one core gap.

**Theorem.** Exactly the following three count/minimum-position cases remain possible (necessary shapes, not existence assertions):
1. A has one core gap and one exterior gap (the isolated global minimum); B,C each have one core gap and no exterior gap.
2. A has one core gap and two exterior gaps, the global minimum being the second; B,C each have one core gap and no exterior gap. The first exterior gap has length >=D+1 and d<=t-4c+5<=D.
3. A has one core gap, a negative isolated gap of length e>=d>=2c, and one exterior gap (the original positive global minimum). B,C each have two core gaps of length strictly greater than e and no exterior gap. In particular 2e<=t.

The result follows from a joint opposite-isolation inequality which keeps the actual overlap of the two third-label windows. No lower bound on t beyond the stated regime, finite enumeration, or group division is used.

## 1. Joint half-family bound

If a double-core tag exists, [shortest-core isolation](shortest-core-isolation-agent58.md) supplies a negative isolated shortest core gap [-H,-H+e] in A with H>=s+1, e>=d, e<=t/2+1<=3c-5. Its length is strictly smaller than every B/C bad core gap length. Write R_H=r-H>=0, I=[-R_H,R], and h_d=floor(d/2), h_e=floor(e/2).

For either ordered choice P,Q=B,C or C,B, denote their hole sets by H_P,H_Q. In P use two raw families of starts:
* Strict negative-midpoint d-starts J_d=[-r,-h_d-1], length r-h_d. All are raw-compatible with A's positive gap. Their third-label window in Q is Z_d=[-p+h_d+1,R].
* Strict positive-midpoint e-starts J_e=[h_e-e+1,r-e], length r-h_e. All are raw-compatible with A's negative gap. Their third-label window in Q is Z_e=[-R_H,H-h_e-1].

Isolation means each raw start is spoiled by one of its two P-endpoint holes or its Q-third hole. The third-label windows have intersection contained in I; each Q-hole can be charged once in each family, so their combined third-hole capacity is at most |H_Q|+|H_Q intersect I|.

Across the endpoint families, a P-hole v can spoil at most
\[
 1_{v<-d/2}+1_{v<d/2}+1_{v>-e/2}+1_{v>e/2}
\]
raw starts (the interval endpoints can only reduce the capacity). Since e>=d, this is at most two except on the open interval (-e/2,-d/2), where it can be three. The interval contains at most ceil((e-d)/2) integers. Therefore endpoint charges total at most 2t+ceil((e-d)/2). Let S_P be any lower bound on the number of duplicate endpoint charges: for instance, the sum, over disjoint mandatory P-hole intervals F, of
\[
 |J_d\cap F\cap(F-d)|+|J_e\cap F\cap(F-e)|.
\]
These count distinct starts in the respective families, each spoiled by both endpoints in the same interval; subtracting them is valid, including if third holes also spoil those starts.

The two covers now give
\[
 2r-h_d-h_e\le2t+\lceil(e-d)/2\rceil-S_P+t+|H_Q\cap I|.
\]
Because h_d+h_e+ceil((e-d)/2)<=e, this yields the key inequalities
\[
 |H_Q\cap I|\ge s-e+S_P,\qquad
 |H_Q\setminus I|+S_P\le e-2c. \tag{1}
\]
They hold in both orientations. In particular |I|>=s-e, and every non-A tag has at most e-2c<=c-5 holes outside I. If e<2c, (1) is already a contradiction.

## 2. Eliminate all non-A exterior gaps and every single-core partner in a double-core case

If B or C has an exterior gap of length g, the earlier strengthened residue-window theorem puts its entire deleted interior strictly above U=R+d, hence outside I. But g>=d>=c+1 and costs at least c outside holes, contradicting (1). Thus no non-A exterior gap remains.

Since every B/C bad consecutive gap is core and longer than e, both tags have only good increments of every length <=e, globally. Apply the residue-path proof to each of A's two isolated gaps. For the positive d-gap the full common window has length r+R+1. For the negative e-gap reflect labels and use the full raw window of length r+R_H+1. This reflection is solely for the counting argument; no asymmetric-core claim in the reflected coordinates is needed because *all* B/C bad gaps are known globally. In either path graph every opposite-partner step of the chosen length is good, so no first-kind (bad step) charges occur. There are at most k_j bad consecutive partner gaps, each supplying at most the shift length in residues. Consequently
\[
 R+c+1\le k_jd,\qquad R_H+c+1\le k_je\qquad(j=B,C).
 \tag{2}
\]
If one non-A partner has only one core gap, (2) and (1) imply
\[
 t+2c-e=s-e\le |I|=R+R_H+1\le d+e-2c-1.
\]
Thus d+2e>=t+4c+1, impossible: d+2e<=3e<=3t/2+3, whereas t/2+2<=3c-4<4c. In every double-core case both B,C must therefore have two core gaps.

## 3. Force d>=2c and exactly two global bad gaps in A

Write the two B core gaps [a_1,b_1], [a_2,b_2], with b_1<=a_2. Both lengths exceed e, so each deleted interior has >=e holes. By (1) with S_P=0, at most e-2c of B's holes are outside I. In particular the second gap must have some interior inside I and
\[
 b_2\le R+(e-2c)+1,\qquad
 b_1\le a_2\le b_2-e-1\le R-2c.
\]
From (2), R<=2d-c-1. Suppose d<=2c-1. Then
\[
 b_1\le2d-3c-1\le\lceil d/2\rceil .
\]
For its deleted interval F=[a_1+1,b_1-1], the duplicated endpoint charges for the strict negative-midpoint d-family include every start in [a_1+1,b_1-d-1]. This interval lies in J_d: its lower endpoint is >=-r and its upper endpoint <=ceil(d/2)-d-1=-h_d-1. Its length is b_1-a_1-1-d>=e-d. Thus we may choose S_B>=e-d in (1). The bound S_B<=e-2c would force d>=2c, contradiction. So d>=2c.

Every bad consecutive gap in every tag has length >=d. Three such gaps in any tag cost at least 3(d-1)>=6c-3>t, impossible. A has a core and an exterior gap, so it has exactly those two; the core is the negative isolated shortest gap. B,C each have two core gaps of length >=e+1; their deleted interiors cost at least 2e per tag, giving 2e<=t. This is case 3 of the theorem.

For subsequent arithmetic modeling, (1) additionally implies that every B/C gap lower endpoint is >=-R_H-(e-2c)-1 and every upper endpoint <=R+e-2c+1. Use (1), (2), exact mandatory gap/tail holes, and the two isolated full-window residue and endpoint covers. These are all necessary conditions, not sufficient conditions for actual retained supports.

## 4. All-one-core branch

If no tag has two core gaps, B,C have no exterior gaps and A has one or two by the strengthened residue-window theorem. If A has two exterior gaps of lengths g_1,g_2 in order, then g_2>=d>=c+1. Were g_1<=D, the short exterior isolation and single-core partner residue bound would give g_1>=r-P_1+c+1>=g_2+c+1>=2c+2>D. Therefore g_1>=D+1. If g_1 were the selected global minimum, all three A bad gaps would have length >=D+1, costing at least 3D=6c-6>t. Hence d=g_2, and the three interior costs imply d<=t-2D+1=t-4c+5<=2c-7<=D. This gives cases 1 and 2, exhaustively.

## Status

The exact exclusion of all three residual shapes is now complete at the certificate level. The pinned successful run on ci/agent58, revision adba01520bee4c01858961dc67031271baf9bbcc, checked all three unbounded integer models with Lean 4.36.0-rc2 and independent RUP-only LRAT replay: 1111000 (38 core constraints, 177 arithmetic lemmas, 6,725 RUP additions), 1112001 (36, 71, 3,498), and 1221000x00 (39, 716, 50,480). Total: 964 arithmetic lemmas and 60,703 RUP additions. The Boolean bv_decide native axiom is disclosed in Lean's axiom report; the independent RUP replay checks the Boolean contradiction without relying on it. The exact three-case reduction plus these certificates gives an author-level computer-assisted arbitrary-abelian integral-rigidity theorem at r=ceil(13t/6)+2, t>=1000, with quotient Z^3, conditional on the written analytic reductions and their translation into necessary model constraints. The upstream combinatorial reductions and mathematical-to-model translation are not end-to-end formalized. A corrected bounded-memory replay script and push-triggered verification are now on ci/agent58; the rerun is pending. Independent mathematical review and external novelty review remain pending. This supersedes the earlier 23-case and 3-case-only statuses; it does not solve Paseman's original Q1 or the sharp 2t+2 threshold and does not change the original-problem count.
