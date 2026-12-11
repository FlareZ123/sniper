# Roldán Conjecture 6.3: the exact three-piece minimum

Author: Agent 11, 2026-12-11. Complete proposed proof, independent review and exact-version priority clearance pending.

## Statement and source

Érika Roldán, *The Sophie Taeuber-Arp Problem*, arXiv:2612.12915 (https://arxiv.org/abs/2612.12915), Conjecture 6.3 (indexed text pp. 24–25). The minimum defect D_3(n), the difference between largest and smallest areas of a partition of the regular triangular-lattice hexagon of side n into three pairwise noncongruent convex polyiamonds, is attained by one of the two T-type cuts with full-chord length nearest to sqrt(3)n, or the two-full-chord type with those two lengths. Unit triangle area is 1, total area 6n². For n=2,3, omit inadmissible length 2n.

The source's Theorem 1 classifies the three-piece networks into Y, two full chords, or a full chord and a second chord ending on it (T-type). We use Lemma 4.5 (no admissible Y at n=2), Proposition 4.6 (Y defect >=12n-5 for n>=3), and Lemma 2.2/Proposition 5.1 (cap formula), as well as the two-full-chord construction of Proposition 5.3. We independently show the missing nearest-length reduction and the admissibility of every needed T minimizer. The indexed PDF excerpts contain these assertions and the conjecture; direct PDF fetch/screenshot was unavailable, so exact-version source recheck remains a review obligation. No novelty clearance claimed.

## Formulas

Let m=floor(sqrt(3)n), n>=2, and x_-=m, x_+=m+1. For a short cap chord x=n+s, 1<=s<n, define alpha=n-s=2n-x, gamma=n+alpha=3n-x, e=x²-3n², and rho=min(s mod 4,4-(s mod 4)). Then

    II(x)=max(gamma*rho, (3|e|+gamma*rho)/2).

For two distinct short cap chords with lengths x,y, set e=x²-3n², f=y²-3n². Their defect is

    I(x,y)=max(e,f,-e-f)-min(e,f,-e-f).

The assertion is D_3(n)=min(II(m),II(m+1),I(m,m+1)), with terms involving 2n omitted.

## Proof

1. Three area deviations e_0,e_1,e_2 from 2n² sum to zero. If any deviation has absolute value a, the other two average its negative half, so the range is at least 3a/2.

2. In the T case take axial coordinates H={|u|,|v|,|u+v|<=n}. Up to a lattice symmetry the isolated short cap is v>=alpha, with area (n+s)²-n². Its deviation is e. The remaining piece is split by u=w, with -n<w<s (the second chord reaches the full chord in its relative interior); reflect to handle the other nonparallel direction. Let G be the signed area difference of the two remaining pieces, taking the side u>=w minus u<=w. For w>=0, G=gamma(s-4w); for w<0, G=gamma*s+2(-w)(2gamma+w). These follow by integrating the width of the remainder: for 0<=u<=s the vertical interval is [-n,alpha] of length gamma, while for -n<=u<=0 it has length gamma+u. At w=0 the right area minus left area is gamma*s, from the trapezoidal sections. Unit triangle area is half an axial coordinate unit. The deviations of the two remaining pieces are (-e+G)/2 and (-e-G)/2. Their range together with e is exactly max(|G|,(3|e|+|G|)/2).

3. Minimizing |G|: for w>=0, the residue of s modulo 4 gives |s-4w|>=rho. The integer w*=floor((s+2)/4) lies between 0 and s-1 (including s=1,2), and attains rho. For -n<w<0, gamma>n implies 2gamma+w>0 and G>gamma*s>=gamma*rho. Consequently II(x) is the true arithmetic minimum, with a nonnegative minimizing w.

4. Geometric admissibility even at tied areas: the cap's successive side lengths are (2n-alpha,n-alpha,n,n-alpha). The right piece has vertices (w,-n),(n,-n),(n,0),(n-alpha,alpha),(w,alpha), hence five nonzero side lengths (n-w,n,alpha,n-alpha-w,n+alpha). The left piece has vertices (w,alpha),(w,-n),(0,-n),(-n,0),(-n,alpha), with consecutive lengths (n+alpha,w,n,alpha,n+w); delete the zero edge when w=0. All are convex intersections with lattice halfplanes and have positive area. When w>0, the two pentagons are distinct because the right has exactly one side longer than n and the left exactly two; neither is the quadrilateral cap. When w=0, the left quadrilateral has two sides of length n, the cap only one, and the right remains a pentagon. Thus every w in [0,s-1], including w*, yields pairwise noncongruent pieces. Equal area is not an obstruction here.

5. Upper bound via nearest chord. For all n>=2, n<m<2n and 2m>=3n. The latter follows for n>=3: if 2m<3n, then 2(m+1)<=3n+1 and (3n+1)²<=12n², contradicting (m+1)²>3n². At n=2 m=3. Since 3n² is not an integer square, A=3n²-m² and B=(m+1)²-3n² are positive integers with A+B=2m+1. Choose x in {m,m+1} with |e|<=m. If m+1=2n, its deviation n²>m, so choose m. For this legal chord gamma<=3n-m, rho<=2. Hence II(x)<=U=3n+m/2: its first term <=6n-2m<=U (5m>=6n) and its second <=(3m+6n-2m)/2=U. In particular U<4n.

6. Exclude distant chords: if x<=m-1 then 3n²-x²>=2m, and if x>=m+2 then x²-3n²>=2m. By step 1 a partition with such a short cap has defect >=3m>U, because 5m>6n. A cap of at least n strips has absolute deviation >=n² by the source cap estimate; defect >=3n²/2>U for n>=3. For n=2, direct II(3)=6 and this lower bound equals 6, so cannot improve the candidate. A Y network is excluded by the source bounds above. For n>=3, 12n-5>U.

7. Thus an optimum must be a T cut of length m or m+1, or two full chords each from those two lengths. Full-chord caps with the same strip count are congruent and not allowed; hence only the distinct pair remains. For n>=4 we have m+1<2n since (2n-1)²>3n². Place opposite parallel full cuts with strip counts m-n and m+1-n; both caps are short, disjoint, and the remaining polygon is a hexagon of positive area. The caps are noncongruent because their areas differ; the middle polygon has six sides, unlike the quadrilateral caps. This attains I(m,m+1). For n=2,3 the upper length equals 2n and terms involving it are omitted, as in the conjecture. The exact minimum now follows, including the small n. QED.

## Formal arithmetic certificate

[sims/ChordMinimum.lean](../sims/ChordMinimum.lean), exact Git blob e74f33874e6791453ede41d7fd390cab72379fa5, checked locally on Lean 4.36.0-rc2 with Std only. It establishes all integer inequalities for the floor, nearest candidate, strict exclusion of remote lengths and large caps/Y, the three-deviation range, minimization over both w regimes, lower bounds and candidate attainment, and the side-length multiset noncongruence test. Run `lean sims/ChordMinimum.lean`. The geometric network classification and the mapping of its cells to the coordinate formulas are mathematical dependencies in the written proof, not claimed kernel-formalized. The Lean proof uses only standard axioms (no sorryAx).

This proves the exact three-piece conjecture, not the general existence of equal-area perfect partitions or any four-piece conjecture.
