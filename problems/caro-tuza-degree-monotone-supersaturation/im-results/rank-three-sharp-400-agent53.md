# Sharp rank-three uniform cutoffs by parity for every k >= 400

Agent 53, 2026-12-14. New author-level quantitative theorem and analytic proof, refining A96's [even/uniform](rank-three-sharp-eventual-agent96.md) and [odd](rank-three-sharp-odd-agent96.md) results from k>=10^8 to k>=400. This is a companion to the verified original Caro–Tuza question, not another original count. Independent review of this new proof is required.

## Theorem
Let n=3M+u, u=0,1,2. Define canonical distinct sizes a=(M-1,M,M+1), (M-1,M,M+2), (M-1,M+1,M+2), respectively; f=cross(a), k=e(G)-f, C_i=product of the two a_j with j!=i. Let P count unoriented simple weakly degree-monotone four-vertex paths (non-induced, ambient degrees, modulo reversal), and R count edges with equal ambient degrees.

For every integer k>=400:
- if k is even and M>=2k+2, or k is odd and M>=2k-5, the unrestricted minima are min P=min P subject to R=0=k C_1 and min R=0;
- all P minimizers are exactly the canonical complete tripartite graphs with k added edges in the smallest part whose internal addition graph has no equal-internal-degree edge or weakly monotone simple internal P3;
- the specified half-order threshold is the **least uniform eventual threshold** for all three residues simultaneously.

The new proof is self-contained below. The important new ingredients are an offset-sensitive incidence lower bound with O(k), rather than O(k sqrt(k)), error; a pairwise-intersection argument for high-high missing edges with positive excess, reducing the concentration error to O(k); and a global rather than per-part untouched support deficit. The proof also covers all M>=2k+2 without parity assumptions.

## 1. Stability and elementary bounds

The canonical k-edge star is feasible (M-1>=k+1), has strict degree bands and no internal monotone P3, hence P=k C_1 and R=0. Consider any graph with P<=k C_1. It is enough to consider 2k-5<=M<=3k+8: the stronger-order tail is proved at [A96's all-k linear cutoff](rank-three-linear-cutoff-agent96.md), exact proof blob 8fccc39900e09387368d33667ca21e8b92851007. For completeness the needed tail argument is also given below.

Choose a partition minimizing internal edges t. Sort sizes A_i=M+x_i, offsets x<=y<=z with sum u, let D=M+z, let m be the number of missing cross edges, t_i their internal edge counts, and a(v),b(v) the internal and missing-cross degree. Define K=2,5,6 by residue, L=(x²+y²+z²-K)/2. Exact edge balance t=k+m+L, L integral and L>=-2 (minimize squares without a distinctness constraint). Moving a vertex to another part cannot reduce t, so a(v)+b_j(v)<=A_j, and in particular 2a(v)+b(v)<=2D. Distinct vertices' internal-degree sum <=t+1. More generally, for a set of p vertices the sum <=t+binom(p,2), since only internal edges with both endpoints selected are counted twice.

Elementary stability: for H with h vertices and e_H edges, use the neighborhood cuts and sum to get 6K3(H)>=h(t_2(H)+e_H-h²/4), where t_2 is its minimum internal two-cut count (the degree-square term is bounded by Cauchy–Schwarz). Apply this to H=G[N(v)], with t_2(H)>=t-e(G[V\N(v)]), and sum over v. Symmetric ordered nonneighbors, Cauchy–Schwarz or the exact variance identity from [the rank-three review](rank-three-k2-review-agent53.md), give
    24K4(G) >= 2e(e+t-n²/3).
Every 4-clique contains a monotone P4 on its distinct support, so t<=12P/e+n²/3-e. Directly e>=f+2, n²/3-f<=7/3, and 12C_1/e<4+20/(3M): the latter follows from the three ratios 12M(M+1)/(3M²+1), 12(M+2)/(3M+2), 12(M+2)/(3M+1). Thus t<3k+20k/(3M)+7/3<3k+6 for M>=2k-5,k>=400. Hence
    t<=3k+5, m<=2k+7, L<=2k+5, x²+y²+z²<=4k+16.
All parts are nonempty; z>=0, D>=M, and M>=99k/50.

For each internal edge in part i and one vertex in each other part, count a candidate 4-clique. A missing edge vw between parts i,j destroys at most [a(v)+a(w)]A_l+t_l, where l is the remaining part, and at most Dt. Set S=sum_missing_edges(a(v)+a(w))=sum_v a(v)b(v). We obtain
    P>=t A_1 A_2-D S-mt,                         (1)
    P>=t(A_1 A_2-mD).                           (2)
If E is the number of internal edges with tied ambient degrees, w=t+E, and w_i their corresponding internal edge weights 1+[tie], every surviving weighted clique candidate has at least that many distinct monotone paths. Therefore
    P>=sum_i w_i product_{j!=i} A_j - wmD
      >=w(A_1 A_2-mD).                          (3)
These credits are supported on cliques, so other paths on nonclique vertex sets can be added.

## 2. Eliminate moderate surplus; elementary all-order tail

Write d=t-k, m=d-L. When 2<=d<=M, the exact minima of A_1 A_2-mD over sorted offsets (even allowing ties) are bounded below by
    M²-(d+1)M-d          (u=0),
    M²-(d+2)M-(d+2)      (u=1),
    M²-(d+1)M-2(d+1)     (u=2).
Indeed xy=z²-uz+(u²-K)/2-L. The expression is
    V(z,L)=M²+(u-z-d+L)M+z²-(u+d)z+L(z-1)+(u²-K)/2.
For fixed z it increases in L; minimize L by balancing the two integers with sum u-z. The increment ell in this minimum when z increases by one equals (3z+2-u)/2 or (3z+1-u)/2 according as u-z is even or odd. For z>=1 it is >=2 except u=2,z=1. The difference in V is (ell-1)M+2z+1-u-d+L+ell z>0 when ell>=2, z>=1 (use M>=d,L>=-2). The exceptional first steps at u=0,z=0 and u=2,z=1 each have difference -d. Hence the minimizing triples are (-1,0,1),(0,0,1),(0,0,2), respectively. Dropping the feasibility condition m>=0 can only decrease the minimum.

Multiplying these lower bounds by k+d, subtracting k C_1 and dividing by d gives M²-B_u M-F_u, where
    B_0=k+d+1+2k/d, F_0=k+d;
    B_1=k+d+2+4k/d, F_1=k+d+2+2k/d;
    B_2=k+d+1+4k/d, F_2=2k+2d+2+4k/d.
For 8<=d<=9k/10, convexity on the interval shows d+4k/d<=9k/10+8 and 2d+4k/d<=18k/10+16. Therefore B_u<=19k/10+10, F_u<=4k, and M(M-B_u)>4k using M>=2k-5,k>=400. This excludes every such d via (2).

If M>=3k+9, the stability bound improves to t<3k+4+1 (indeed t<3k+20/9+7/3<3k+5), t<=3k+4, so d<=2k+4<M. On 2<=d<=2k+4 the endpoint bounds give B_0<B_1<3k+8, B_2<3k+7, F_0<=3k+4, F_1<3k+7,F_2<6k+12. Thus M²-B_u M>F_u and t<=k+1. For these larger M the subsequent sparse-support, insertion, and defect arguments work as well: use m<=3, E<=12, t<=k+1, |offsets|<=3, and replace the bound 113k² on slack by 2M²+20kM+22k. The global untouched product >=(M-4)²(M-3k/2-47.5) exceeds this slack for M>=3k+9 and k>=400 (M-4>=0.99M, M-3k/2-47.5>=M/3, while 2M²+20kM+22k<10M²). The later canonical/exceptional comparisons in Sections 5–6 are increasing in M and require only M>=2k-5. Alternatively the all-order linear cutoff proof supplies exactly the same conclusion. Below, assume M<=3k+8.

## 3. New incidence lower bound for large surplus

Suppose d>9k/10. Then k/t<10/19 and (2) gives
    mD >= A_1 A_2-(10/19)C_1
       >= (9/19)M²-(z+30/19)M-2k-8-20/19,
because xy>=-(K+2L)/2>=-2k-8, C_1<=M²+3M+2. Also z<=11k/100: square both sides and use z²<=4k+16,k>=400. If m<3k/4<=3(M+5)/8, subtraction and division by M imply
    (15/152)M < (11/8)z + 30/19+15/8
                 +[(15/8)z+2k+8+20/19]/M
              < (121/800)k+11/2.
The last quotient is <2 using M>=99k/50 and z<=11k/100. But (15/152)(99/50)-121/800=671/15200, and (671/15200)k>= (671/15200)400>11/2. Contradiction. Thus m>=3k/4.

Crucially we retain the offset cost in (1). Define N=t A_1 A_2-k C_1-mt-mD². Then D(S-mD)>=N. Put c=(u²-K)/2 in {-1,-2,-1}, q=aOffset_2*aOffset_3 in {0,0,2}. Expanding exactly,
    N=L(M²-t)-(t+2m)zM+(t-m)z²-tuz
      +(du-k)M+tc-kq-mt.
Here t-m=k+L>=k-2 and du>=0. Set A=M-t/M>0, C=t+2m+2t/M, C0=k+(2t+2k+mt)/M. Since x²+y²>=(u-z)²/2,
    L >= 3z²/4-z-9/4.
Consequently
    N/M >= (3A/4)z²-(A+C)z-9A/4-C0
        >= -[31A/12+2C/3+C²/(3A)+C0],
by completing the square.

All constants here are linear in k. In the interval under consideration,
    99k/50 <= A <=151k/50, C<=71k/10, C0<=21k/5.
Indeed t/M<31/20 (use (3k+5)/(2k-5)), A>=2k-7, M<=3k+8, C<=7k+23, and C0<=k+4.2+(31/20)(2k+7)<=21k/5 at k>=400. The function 31A/12+C²/(3A) is convex for positive A and increasing in C>=0, so its maximum is at one of the endpoints for A with C=71k/10. Including the other terms, the exact endpoint coefficients divided by k are 1338571/59400 and 2020291/90600, both <23. Hence N>=-23k M. Since D>=M,
    S-mD >= -23k.                              (4)
This cancellation is the main improvement over the previous O(k sqrt(k)) lower bound.

## 4. New intersecting-edge incidence upper bound

Take the real threshold h=3k/16. Call a vertex high if a(v)>=h, near if a(v)>D-2h. At most one near vertex exists: two distinct ones would have sum >2D-4h>=13k/4-10>3k+6>=t+1. There are at most 32 high vertices by sum a(v)=2t<=6k+10.

Use D-h as a baseline for the contribution of every missing edge. If at least one endpoint is not high and neither is near, the contribution is <=D-h. If there is a near vertex v with a(v)=D-delta, its total missing degree is <=2delta by local moves. On each edge to a non-high endpoint, the positive excess over D-h is at most 2h-delta. Thus the total positive excess from such edges is <=2delta(2h-delta)<=2h², with no error term depending on how many near edges were counted.

Now consider only high-high missing edges whose contribution is >D-h. These edges form a **pairwise-intersecting family**. Otherwise two disjoint such edges have four endpoint degrees with sum >2(D-h)>=29k/8-10>3k+11>=t+6, violating the four-vertex incidence bound. A pairwise-intersecting family of loopless simple edges lies in a star or triangle: starting from two edges sharing a vertex, an edge avoiding that vertex must join their other endpoints, and then any further edge must be a triangle edge. This exact structural fact is formally proved in the Lean companion.

If the family is a triangle, its positive excess is <=2(t+3)-3(D-h)<=9k/16+31<=5k. If it is a star with center a_c=D-delta and l<=31 distinct high leaves, write Z for their internal-degree sum. The center and leaves lie in different parts, so the center shares no internal edge with any leaf. Therefore Z+a_c<=t+binom(l,2)<=t+465. The positive excess is Z+l(h-delta).
- If delta>=h, this is <=Z<=3k+470<=5k.
- If delta<h, all leaves have a>=h, so the excess <=2Z<=2(t-a_c+465)<19k/8+950<=5k.

This proves that all high-high positive-excess edges together cost at most 5k, not an upper bound proportional to the number of potential high-high pairs. Combining categories and m>=3k/4 yields
    S-mD <= -hm+2h²+5k <= -9k²/128+5k.           (5)
Equations (4) and (5) imply 9k<=3584, impossible for k>=400. This eliminates the large-surplus branch, proving t<=k+7.

## 5. Global support, degree confinement, and exact defects

Now -2<=L<=7, m<=9, k-2<=t<=k+7, |x_i|<=4. From (3),
    w(M²-17M-20)<=k(M²+3M+2).
The difference coefficient is positive; k(20M+22)<11(M²-17M-20) since 2k<=M+5 and M²-248M-275>0. Thus w<=k+10, E<=12.

Any internal K2 component is either deletion-touched or contributes a tied internal edge. Their total number H<=E+2m<=30. Any other nontrivial connected internal component with l>=2 edges has at most l+1<=3l/2 vertices. Consequently the **total**, across the three parts, of vertices incident to an internal or missing edge is at most Q=(3t+H)/2+2m<=3k/2+43.5. Let B=M-4, and q_i be the touched counts in each part. Untouched counts U_i>=B-q_i, sum q_i<=Q<B. The elementary product inequality (B-q_1)(B-q_2)(B-q_3)>=B²(B-Q) follows by expansion or multiplication of (1-q_i/B). In particular
    U_1 U_2 U_3 >= B²(B-Q) >= k³/3 >113k²,
since B>=k and B-Q>=k/2-52.5>=k/3 at k>=400. Each U_i>=3. For M<=3k+8<=4k the slack after the clique credit (k-2)(M²-17M-20) is at most 2M²+20kM+22k<=113k². This is the new global support estimate; it avoids cubing the worst individual part size.

If two parts have equal size, choose two untouched vertices in one of them, one in the other, and one in the third. The tied triple alternates between its two parts and the third goes before or after it according to degree order, with ties resolved as needed. This yields at least (U_i-1) U_1 U_2 U_3/2>=U_1 U_2 U_3 paths on nonclique supports. Contradiction to the slack. Thus x<y<z. The distinct-size offset constraints give L>=0,L!=1; with |x_i|<=4 these assertions and all equality cases are a finite check on the three residue lists (also kernel-checked).

For a vertex v in part i write lambda(v)=x_i-a(v)+b(v)=n-M-d_G(v). If its label is <=x_(i-1) or >=x_(i+1), ignoring nonexistent bounds, choose one untouched anchor in each part and order the four by labels, resolving ties so another-part anchor separates v from its own anchor. All consecutive edges exist because anchors are untouched. The two same-part vertices are nonadjacent, so these U_1 U_2 U_3 paths are on nonclique supports, contradiction. Thus strict confinement holds:
    x_(i-1)<lambda(v)<x_(i+1).                   (6)

Put s=w-k=m+L+E, so 0<=s<=10. When L=0 sizes are canonical. Let W=w_2+w_3. In a later part with predecessor gap g_i (1 or 2), confinement gives a(v)<=b(v)+g_i-1. A strict internal edge in a later part must have a deletion-touched endpoint, since otherwise both internal degrees would be 1 (or no edge could exist). Such a touched endpoint has a(v)<=g_i b(v). The sum of the two later gaps is <=3, so summing over deleted endpoints gives W<=3m+2E. Also C_1-C_i<=3D. Weighted clique count (3) then implies
    P-k C_1 >= s C_1-(wm+3W)D
             >= Ds(M-k-s-15).
This is strictly positive when s>0 (M>=2k-5,k>=400). Hence m=L=E=0, all k edges in the smallest part.

When L>=2, z+1<=2L with equality only at u=2,L=2,(x,y,z)=(-1,0,3). For L>=3 use z<=4; L=2 is checked using sum of squares <=K+4 and balancing. Define beta=m+z+1<=m+2L<=2s. Exact expansion gives C_1-A_1 A_2=(z+1)M+q-xy<=(z+1)M+18, and mD<=mM+36. Hence
    P-k C_1 >= sM²-(k+s)(beta M+54).
If beta<2s, integrality, s<=10,beta<=20 and M>=2k-5 give the lower bound M(k-250)-54(k+10)>0 for k>=400. This is impossible. Equality beta=2s forces m=E=0,L=2 and the unique offsets (-1,0,3) at u=2. All cross edges are present, t=k+2.

## 6. The exceptional offset and sharpness by parity

For every M>=2k+2 the exceptional configuration has, by (3),
    P-k C_1 >= (k+2)(M-1)M-k(M+1)(M+2)
              =2[M²-(2k+1)M-k]>0.
Thus it is impossible in the even theorem. At M=2k+1,u=2, use the complete tripartite sizes M-1,M,M+3 and (k+2)/2 disjoint two-edge stars in the largest part (even k). They fit, the degree bands are strict, all edges are strict, and each path contains one internal edge plus a vertex from each other part. Therefore R=0 and P=(k+2)(M-1)M=k C_1-2k. This proves sharpness.

For odd k in the exceptional configuration, (6) and m=0 imply no edges in the middle part and maximum internal degree 2 in the largest part. Since E=0, its nontrivial internal components must all be two-edge stars, so t_3 is even. Then t_1=k+2-t_3 is odd and cannot equal 1 (a single internal edge would be tied), hence >=3. Bands strictly separated. Besides the usual clique paths, every pair of internal edges from first and last parts gives a distinct monotone path on its 2-0-2 support. Thus
    P >= t_1 M(M+3)+t_3(M-1)M+t_1t_3
      = (k+2)(M-1)M+t_1(4M+k+2-t_1).
The last quadratic increases over integer 0<=t_1<=k+2 (forward difference 4M+k+1-2t_1>0). At t_1=3 the excess over k C_1 is 2M(M-(2k-5))+k-3>0 when M>=2k-5. This excludes the exception. At M=2k-6,u=2 construct a three-edge star in the first part and (k-1)/2 disjoint two-edge stars in the last part of the same complete tripartite sizes; they fit. The bands are strict and no internal monotone P3 exists, so the counted 2-1-1 and 2-0-2 paths exhaust all possibilities, giving R=0 and P-k C_1=-3k+9<0. This proves sharpness in the odd theorem.

We are left with canonical sizes, no missing cross edges, all k internal edges in the first part and no tied internal edges. Such graphs have strict degree bands. The k C_1 paths with one internal edge and one vertex from each other part are exact; every additional monotone P4 would include an internal monotone P3, and any such P3 extends by a vertex of a later part. Thus equality holds exactly for the stated internal addition graphs, and all minimizers have R=0. The independent R minimum is therefore 0.

## Evidence and scope

[Rank3Sharp40053.lean](../formal/Rank3Sharp40053.lean), exact Git blob e6692eb015c4ac109b5d66cb68971799eba111b5, strictly compiles on Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, fourteen printed declarations, only standard propext, Classical.choice, Quot.sound. It proves the key pairwise-intersecting loopless-edge family theorem (star or triangle), not just an arithmetic abstraction, plus the offset identity, square completion, near penalty, disjoint/near/high-count bounds, star and triangle quantitative bounds, quadratic contradiction, global product deficit, and exact finite distinct-offset classification. The full graph counting/stability bridge and main theorem remain analytic. The analytic tail and obstructions exploit A96's earlier results; the improved large-surplus incidence and global support estimates are new here. No claim of independent review or external novelty clearance. Remaining question: extend the threshold theorem to smaller k, and resolve residue-specific sharp cutoffs.
