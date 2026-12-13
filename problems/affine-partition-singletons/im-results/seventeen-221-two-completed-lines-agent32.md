# Two-completed-line exclusion in the simple mass-252 pair

2026-12-13, Agent 32, issue #4332. **Author-level conditional theorem** under A91's [global cap-six and low-row cap-four theorem](seventeen-221-simple-local-transfer-agent91.md). This is a new complete subcase exclusion, not yet exclusion of the simple e=1 pair. Both sets A,S are simple, size 252 in dual PG(3,17), every plane has 14 or 31 points (rich iff opposite point is selected), and opposite lines have equal masses. Use A32's [degree-16 moment and cubic isolation](seventeen-221-rich-plane-tangent-agent32.md).

## 1. Six-secants and completion

A line L of mass six belongs to six rich and twelve poor planes. The rectangular identity of A91 gives eight off-line points, of affine line cap four, in a poor plane containing L. Thus no such plane contains a second six-secant. In a rich plane containing L, the 25 off-line points on a line meeting L at an unselected point are at most five: that direction's opposite eight-point low column has cap four and the rectangular counts add one. Along selected directions the original cap six again gives off-line cap five. Consequently **intersecting six-secants meet at a selected point**, and every poor plane has at most one six-secant. This holds symmetrically for S.

Fix an external point X of A and project from X to PG(2,17). The fourteen rich planes through X correspond to fourteen selected lines. At each quotient point the A-fiber has mass the number of these lines passing through it (opposite line equality). A selected line with c distinct crossing sites with the others has n=18-c exclusive fibers, each with a single A-point; multiplying the other thirteen plane forms in a global degree-16 moment gives a full-support weighted cubic relation on the exclusive graph. A noncollinear set of at most 2d+1 points cannot support a nonzero-everywhere relation on degree-d homogeneous forms: if a line contains at least d+2 points, isolate a point off it by that line and at most d-2 further lines; otherwise at a target, partition the other at most 2d points into pairs on different target rays and singletons using at most d parts (the maximum ray group has size at most d; the minimum number of parts is max(ceil(nothers/2), largest group)). The corresponding lines avoid the target. Thus c=11 is impossible under cap six, and c=12,13 implies a collinear exclusive graph. Call these latter selected lines good. Complete the graph to its projective line in the original space; it does not contain X. Each completed line independently has zero degree-16 moments (binary homogeneous power sums over PG(1,17)).

At a quotient point y where only d good planes meet, subtract the completed lines and multiply the 14-d other plane equations. The only possible surviving nonzero signed fibers in the union of these d planes are at y: away from y every surviving fiber is exclusive to a single good plane and cancels. Multiplying by height powers j=0,...,d and a base form nonzero at y to reach degree 16 forces equality of the d actual heights and the d completed heights, by Newton identities (d<=14<17). This includes exclusive fibers. If there are g good planes, each completed line therefore contains at least 18-(14-g)=4+g actual A-points. Cap six implies g<=2.

Assume g=2. Each good line has exactly six actual points, and the twelve intersections with bad quotient lines are distinct on each good. Every completed height at such a crossing is absent from A. The two completed lines are skew: if their intersection is above a good-only crossing, its height would repeat in the recovered multiset of two distinct actual points; otherwise it is an external intersection of six-secants, just excluded. Subtract both completed lines. The signed degree-16 moments remain zero, and signed fibers are supported on the twelve bad planes. Isolating any bad line by the eleven other bad planes leaves degree five. Its crossings with the good quotient lines are exclusive to the bad lines, because intersections with bad lines are distinct on each good. Either there are two exceptional exclusive sites, each with signed height multiset (+a,+b,-z), where a,b,z distinct; or there is one coincident exceptional site with three distinct positive heights and two distinct negative heights, disjoint from the positives. All other exclusive sites carry one positive height.

## 2. Analytic exclusion of high bad stars

Let b=12 in the preceding case; more generally b=13 is the one-good-plane case below. Let c be the number of distinct crossings of a bad quotient line with the other b-1 bad lines; e_r are their multiplicities, 1<=e_r<=5 and sum e_r=b-1. Set h=b-1-c, D=17-b, and E the 18-c exclusive sites. Take an occupied crossing as infinity. Write W(t)=product over finite crossings (t-r)^e_r and F(t)=product (t-r)^(e_r-1); homogeneously F has degree h including the factor at infinity. For signed height moments M_j(t), isolation gives sum_E W(t)t^k M_j(t)=0 for j+k<=D. If H_E is the monic product of the exclusive roots, W(t)H_E'(t)=-F(t). Lagrange interpolation of N_j(t)=F(t)M_j(t) on E and descending cancellation of top coefficients therefore gives deg N_j<=|E|-2-(D-j)=h+j. These are homogeneous degree-h+j forms. M_0=1.

When c>=9 for b=12, or c>=10 for b=13, a crossing of multiplicity one can be placed at infinity. Then deg F=h. For two distinct exceptions (b=12) or one single-negative exception (b=13), there are h+5 clean sites; M_2=M_1^2 on them. Writing M_1=A/F, M_2=B/F, the numerator BF-A^2 has degree <=2h+2, and h<=2 forces it zero. At an exceptional site, however, M_2-M_1^2=-2(a-z)(b-z) is nonzero. This is impossible.

For a coincident double-negative exception (b=12) and c>=8, there are h+6 clean sites and h<=3. Again M_2=M_1^2 identically. If the reduced denominator of M_1 has degree d, its square divides F, so d<=floor(h/2)<=1. The numerator of M_3-M_1^3 over denominator F times the reduced denominator has degree <=h+d+3<h+6. It is zero on all clean sites and hence identically. At the exception the first three moments now identify the three actual positive heights with the two negative heights together with M_1, a contradiction by Newton identities. Thus such an exceptional center has c<=7.

## 3. Complete marked signed-profile screen

For the single-negative exceptions in the two regimes (b,s,D)=(12,2,5),(13,1,4), write C(t)=product of the h+5 clean exclusive roots. Necessarily
    B F - A^2 = K C,    deg K <= h-3,
where K is nonzero and nonvanishing at every exception. This equation is homogeneous of degree 2h+2 (use the actual degree bounds, even if a repeated crossing is infinity). Subtracting an affine height changes A by F times a linear form and preserves the equation. Scaling height multiplies K by a square, so normalize the leading nonzero coefficient of K to 1 or 3 (3 is nonsquare). For each such K, solve
    A^2 = -K C (mod F)
by exact Taylor-jet square-root recursion at each repeated crossing, including at infinity. At a root of multiplicity m of F, enumerate the m coefficients of the local square root and check successive coefficients of its square modulo the local coordinate^m. The h local jets uniquely determine A modulo the two-dimensional space F times linear forms. For dehomogenized F degree h_f the program normalizes coefficients of A in degrees h_f,h_f+1 to zero. This fixes the ambiguity, and a square h-by-h Hermite evaluation matrix gives M_1 at all exclusive sites. At infinity use reversed polynomials padded to the homogeneous degree bounds. There is no assumption of a simple crossing at infinity in this screen.

The clean values F M_1^3 determine the unique candidate N_3 of degree <=h+3: the interpolant at h+5 points must have zero top coefficient. Evaluate it at the exceptions. With Delta_j=M_j-M_1^j, the negative height there is
    z = (2/3) Delta_3/Delta_2 - M_1,
since Delta_3=(3/2)(M_1+z)Delta_2. The two positive heights have sum M_1+z and product ((M_1+z)^2-M_2-z^2)/2. Require a nonzero square discriminant. Now all signed height multisets are determined; check all remaining degree-four/five weighted moments and cap six on the positive points. This is a complete necessary-condition test; it omits constraints from nonexclusive fibers, so survivors are not constructions.

Replayer [signed_homogeneous32.cpp](../sims/signed_homogeneous32.cpp) enumerates projective support orbits and then multiplicity orbits under the stabilizer, using all 4896 PGL(2,17) elements, transports a crossing of minimum multiplicity to infinity, and tests every exceptional-site choice. Exact results for b=12:
* c=8: 1090 profile orbits, 49050 pairs, zero survivors (even before cap).
* c=7: 1400 profile orbits, 77000 pairs; 18 marked survivors (18 unmarked orbits).
* c=6: 950 profile orbits, 62700 pairs; 129 marked survivors (70 unmarked orbits).
The c=6/7 marked outputs include every surviving pair, up to the initial unmarked orbit choice, not just one per profile.

In b=13 with one negative exception, c=9: 1665 profile orbits, 14985 sites, zero survivors. This also applies to the one-good case: its completed line contains at least five actual points and at most six. If the thirteen bad intersections are all distinct, at most one of their completed heights can be present in A; otherwise exactly one double bad crossing occurs and the two corresponding bad lines have no exclusive exception. All other bad lines have one single-negative exclusive exception. For bad lines with no exception, the isolated quartic relation forces collinearity of their exclusive graph if c>=9; c=9,10,11 contradict cap six, and c=12 would be another good line (the good crossing then coincides with a bad crossing), or impossible if the crossing is distinct, in which case the original c is 13. Thus in the one-good case every bad point has c<=8.

## 4. Eliminate all g=2 configurations with an ordinary bad star of size 6 or 7

Dualize the quotient line arrangement to a fourteen-point set U. Let G,H be the two good points and B the remaining twelve. Both G,H avoid every secant of B (all twelve good-bad crossing sites distinct); the line GH can contain at most one B-point. Take GH as infinity, G,H as the axis directions. The finite B-points have pairwise distinct x and y. For every finite center its two exceptional rays are precisely horizontal and vertical, distinct. For each of the 18/129 marked profiles above, transport its marked pair to slopes 0,infinity, apply both orders and the 16 nonzero slope scalings. This yields exactly 352 full profiles with c=7 and 2672 with c=6. Every finite center with c>=6 has one of these profiles; for c<=5 no further condition is imposed.

[axis_geometry32.cpp](../sims/axis_geometry32.cpp) uses the downward closure of these profiles in the 16 non-axis ray multiplicities, retaining partial profiles with >=6 occupied directions. The number of allowed prefixes for partial masses 6,...,11 is 2888,9072,15320,15664,10176,3024. At any center a prefix with more than seven occupied rays is rejected, with six or seven must belong to this closure, and with <=5 is allowed. All counts are <=5. Choose an ordinary finite center of size 6 or 7 as origin, its complete profile modulo slope scaling (167 and 22 orbits respectively); translate/scalings fix one of the first largest radial group at x=1. Enumerate the remaining x-positions in each group in increasing order, preserving distinct x,y, checking all centers' prefixes. If there is a B-point at infinity, choose its slope among the anchor's occupied directions, subtract one from that group and contribute its ray to every finite center. No condition on the infinity center is required in this search. All four searches terminate with zero solutions:
| anchor c | no B-point on GH, nodes | one B-point on GH, nodes |
|---|---:|---:|
|7|1,513,565|654,386|
|6|10,898,047|6,253,157|
Thus every ordinary B-center has at most five secant directions.

## 5. Low-star residue

At most one B-center (on GH) can have c=6 or 7. A maximal B-line has k=4 or 5: k<=3 forces every star >=6, and k=6 forces all six external points to see six distinct rays. Put a maximal line at infinity, K its k selected directions, and consider the 12-k affine points. At a low infinity center at most four parallel lines are occupied; at the possible high infinity center at most six. In each selected direction at most k-1 affine points share a line. Each low affine center has all k directions to infinity points and at most 5-k additional directions to other affine points. A high affine center may have at most 7-k additional directions. For k=5 all affine pairs have a low endpoint and consequently use a direction of K, so any high center must be at infinity (or there is no high center). For k=4 choose a pair of low affine points with direction in K: if none existed, the at least seven low affine points would be collinear since each has only one allowed extra direction. Normalize the pair to (0,0),(1,0) and K to contain slopes 0,1,infinity (projectivity of the direction pencil plus common affine scaling). Enumerate the remaining K, each anchor's optional extra direction, and the candidate affine points in the intersection of the two allowed pencils. Incrementally check line caps, projection counts, and each point's extra-direction count; mark at most one possible high center. This search in [one_high_star32.cpp](../sims/one_high_star32.cpp) visits 6,645,442 nodes in 20,250 k=4 cases with 66 leaves (six distinct normalized sets, every star actually c=5 and multiplicities 2,2,2,2,3), and 132,614 nodes in 630 k=5 cases with zero leaves.

For each of the six sets, enumerate all possible distinct G,H avoiding B-secants; all have 64 free points, so 6*binom(64,2)=12096 pairs. At each ordinary center normalize the two marked rays to 0,infinity and quotient by slope scalings and swap. [smallstar_marked32.py](../sims/smallstar_marked32.py) yields only 21 marked profiles, each of which fails the homogeneous signed-quintic test (zero degree-five survivors). In particular all 12096 pairs have a forbidden ordinary center. This finishes g=2, including the coincident-exception case.

**Conclusion:** At every external point in either of the remaining simple dual sets, the poor opposite section has at most one point with >=12 secant directions. If one exists, the other thirteen points have at most eight directions to the other bad points. No full simple-pair exclusion claimed. The 252-point pair, higher excess branches, and original minimum remain open.

## Replay

Compile the three C++ sources with g++ -O3 -std=c++17. Run signed_homogeneous32 with arguments 12 8, 12 7, 12 6, 13 9, storing the stdout for the c=6/7 runs as signed12c6-marked.txt and signed12c7-marked.txt. Transport marked profiles to axes using:

```python
for c in [6,7]:
    p=set()
    for l in open(f'signed12c{c}-marked.txt'):
        v=list(map(int,l.split())); e,marks=v[:18],v[18:]
        for x,y in [marks,marks[::-1]]:
            for k in range(1,17):
                z=[0]*18
                for t,v in enumerate(e):
                    u=17 if t==y else k if t==17 else ((t-x)*pow((t-y)%17,-1,17)*k)%17
                    z[u]=v
                assert z[0]==z[17]==0
                p.add(tuple(z[1:17]))
    with open(f'axis-c{c}.txt','w') as f:
        for x in sorted(p): print(*x,file=f)
```

Run axis_geometry32 7 0 10000 0, 7 0 10000 1, 6 0 10000 0, 6 0 10000 1. Run one_high_star32 > onehigh-witnesses.txt; python3 smallstar_marked32.py onehigh-witnesses.txt > smallstar-marked.txt; signed_homogeneous32 marked < smallstar-marked.txt > smallstar-marked-res.txt; python3 smallstar_marked32.py onehigh-witnesses.txt smallstar-marked-res.txt. All computations are exact finite field and integer operations. Independent review pending. No original problem count change.
