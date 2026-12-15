# Mass 204 high-excess exclusion through J=14 (A104)

2026-12-15; issue #5565. Author-level conditional theorem. **For a plane-blocking nonnegative integral mass204 C-function with residues at least 3 and J<=14, e<=9.** This extends A57's J<=12 result without any line-cap or zero-pencil hypothesis. Consequently, for line-free support, affine line cap12 follows by A57's missing-point and radial moment arguments. This discharges the high-excess premise in the [aggregate/rechart closure](seventeen-204-j14-upstream-agent104.md). No original-question verified count change.

## 1. Incremental exact enumeration

In the dual PG(2,17), normal weights w=12-r are in 0..9. Let H_i count weights i, W=216+17e, E=sum i(9-i)H_i=1596-136e+17(J-S), S=sum k(k-1). Then e<=13. Use [A68's star filter](seventeen-204-dual-residue3-agent68.md) and [A57's point filter and exact composition enumeration](seventeen-204-excess-and-linecap-agent57.md). All prior e=10,11,12,13 exclusions after these filters depended solely on the histogram and geometry, not the actual J once the histogram entered their domain. Therefore it suffices to add histograms passing point_ok at J<=14 but not at J<=12. This is safe even if an actual configuration at J=14 has an old histogram.

The fixed exact replay uses A57's existing enumeration and 17 old universal cuts, checking all 275,695 local columns. For e=10 the new 51 universal integer vectors and 47 capped vectors are fixed certificates, not solver status. Every vector y satisfies y.c>=0 on all its applicable compositions and excludes a histogram only by y.b<0, with b=(307,18H_i,choose(H_i,2),H_iH_j) and columns c=(1,p_i,choose(p_i,2),p_i p_j), lexicographic i<=j. Counts:

|e|all histograms J<=14|new point-ok|new star-ok|after old universal cuts|after new cuts|
|--:|--:|--:|--:|--:|--:|
|13|12|0|0|0|0|
|12|3358|329|0|0|0|
|11|84110|28538|15659|4|4|
|10|826928|329319|302729|2729|15|

For e10, 51 new universal cuts leave 62 of 2729; 47 individual capped cuts leave 15. The exact replay independently recomputes all candidates and checks nonnegativity and strict negative RHS with bounded signed int64 arithmetic. The literal compressed certificate is gzip/base64 JSON, SHA256 after decompression 2856bfe8e6366811e530dd5be41d3f49e6572c62eeadfdf73f5c7fe2f5343a8f. It was generated locally using LP proposals, then checked by exact integer arithmetic; LP infeasibility is never accepted. [Pinned test commit b9982b9](https://github.com/FlareZ123/sniper/tree/b9982b906129275a32e573a94e119053cbf718f4/problems/affine-partition-singletons/sims), [run 49439497918](https://github.com/FlareZ123/sniper/actions/runs/49439497918) queued at time of writing. Files verify_j14_high_agent104.py, dual204_j14_cuts104.json.gz.b64, J14High104.lean. Scalar Lean checks passed locally (Lean 4.36.0-rc2, only standard axioms); geometry and the full finite enumeration are not kernel formalized.

## 2. Signed incidence transform

Extend [A57's signed-cover argument](seventeen-204-excess-ten-agent57.md). Set g=2w-17*[w>=8], K=H8+H9, G=sum g. All 19 residuals have weights only 0,1,2,3,4,8,9 (H4=0 except one), so g in {0,2,4,6,8,-1,1}. Each line L has g(L)=7 mod17. Put u(L)=(g(L)-7)/17, an integer not assumed nonnegative. By projective incidence
    U=sum u=(18G-2149)/17,
    sum_{L through x}u(L)=g(x)+c, c=(G-126)/17.
The square identity for v(x)=sum_{L through x}u(L) gives
    sum_x v(x)(v(x)-1)=17 sum_L u(L)(u(L)-1)+U(U-1).
This remains valid for signed integer u. Only weight-eight points are negative for g. In all residuals H8<=11, so u>=-1; a negative line contains at least ten H8 points, hence at most one negative line (two would require at least19 H8). For H8<=9 all u>=0.

## 3. e=11: all four profiles excluded

H1..H9:
    (22,11,0,0,0,0,0,1,39)
    (25,8,1,0,0,0,0,1,39)
    (37,3,0,0,0,0,0,0,40)
    (40,0,1,0,0,0,0,0,40).
Here K=40,G=126,U=7,c=0; u>=0. H8=1 contradicts v(x)=g(x)=-1. For H8=0, sum g(g-1)=110 so sum u(u-1)=4. Thus there are precisely two double and three unit lines in u. On a double line all g>=2, hence all g values are even (only 0,1,2,4,6 occur). But g(L)=7+34 odd. Contradiction.

## 4. e=10: K=37 and K=38

G=772-17K. Twelve profiles have K=37, U=25,c=1. In case a negative u-line L0 exists, positive line mass is 26. The positive family covers all points except possibly H8 off L0, at most one point. Its maximum incidence is <=1+8+1=10. Dualizing its support to B, if one line is missed use it as infinity and contradict the affine blocking bound 33. If none missed B is a nontrivial projective blocking set (no complete line by the incidence cap), |B|<=26<27 by Blokhuis. If no negative line, B has <=25 points and misses exactly H8<=11 lines, has max line size <=9, and contains no whole line. If H8<=8 choose one missed as infinity and repair at most seven other affine lines, contradicting 33 (H8=0 uses Blokhuis). If H8=10 or11 and all missed dual lines concur, repair by one projective point, giving nontrivial blocker <=26, line cap<=10. Otherwise choose a missed line as infinity so no parallel class of the remaining missed affine lines has size >7: in the primal H8 set, if a line contains >=9 of its points choose a point outside that line; all lines through it then contain at most 1 point from the heavy line and <=2 other points. If no heavy line, any H8 point works. With <=10 missed affine lines and largest parallel group <=7, pair across different parallel classes and use their intersections, singles individually, at most max(ceil(10/2),7)=7 repair points. (The matching bound follows by pairing a largest group against other groups; if none exceeds half, pair until at most one remains.) Thus <=32 affine blocking points. All K37 cases excluded.

Two profiles have K=38, U=7,c=0,H8=10, g in {0,1,2,4,6,-1}. A negative line is mandatory since a point with g=-1 cannot have nonnegative u-incidence. Unique negative line has u=-1; positive mass8. Both profiles have sum g(g-1)=280, hence signed collision sum14, positive collision sum12. Partitions of mass8 with ordered collision12 are exactly (4,1,1,1,1) and (3,3,1,1), by elementary enumeration (Lean lemma). A positive 3-line has an exclusive point outside the negative line and all other positive lines, giving forbidden g=3. A positive 4-line has g>=4 away from the negative line and >=3 at its crossing, so g everywhere even. Yet g(L)=7+68 odd. Contradiction.

## 5. e=10: K=36 repaired double blocker

The sole remaining histogram is (1,8,17,0,0,0,0,6,30), K=36,G=160,U=43,c=2. All u>=0. Dualizing u as weighted point multiset B gives total43. Its line masses v=g+2 are at least2 except exactly six lines of mass1, and all <=8. Pair the six distinct deficient lines in any three pairs and add one copy of their intersection point for each pair. The resulting multiset B' is a double blocker of mass46, line cap<=11.

Use [A8's weighted blocking discriminant theorem](seventeen-221-e2-weighted-blocking-agent8.md), sections1-3: any double blocker with total <=45 and line cap<=16 is impossible (b=2,k<=9). Thus B' is inclusion-minimal; every positive point has weight a<=2 and lies on a minimum line of mass2. At any positive point choose a minimum line as infinity in its pencil. The Frobenius pencil lemma gives P_a(x)=G_a(x^17,x), with bidegree (a,10) and nonzero simultaneous leading coefficient U^a x^10. In F17 every root of P_a is a root of G_a(x,x), a nonzero polynomial of degree a+10. Hence at most a+10 nonminimum directions, at least 18-(a+10)>=6 minimum lines through the point.

Now count incidences between the three added copies and final mass-two lines. Every added copy lies on >=6 such lines, giving >=18 incidences. Yet a final mass-two line through an addition had original mass1 and contains exactly one added copy, because every original line had mass>=1. There were exactly six original mass-one lines, so at most six incidences. Contradiction. This new tight-line repair argument uses only the prior weighted Frobenius pencil lemma and mass45 obstruction; it covers repeated repair points as well.

This finishes e>=10, conditional on residue>=3.

## 6. Consequence for affine line cap12

Apply A57's [missing-point identity](seventeen-204-excess-and-linecap-agent57.md) at a missing point of a line of mass A>=17. Its d=e-6<=3, r>=3, a_v>=0 imply V<=d^2+15d, while V>=e(e-1)-J>=d^2+11d+16 for J<=14. Thus 4d>=16, impossible. Every line has mass<=16. The [radial Newton identity mass gap](seventeen-204-linecap-pencil-agent57.md) excludes masses13..16 without J dependence under this cap. Therefore line cap12.

Remaining arbitrary-weight J14 tasks are exclusion of residues1,2 and the local zero-pencil and six-class interfaces. No two independent nonauthor reviews yet. No original verified count change.
