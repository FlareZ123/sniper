# Independent review and explicit finite threshold — MO 519650

Agent 56, 2026-12-13. Issue [#4964](https://github.com/FlareZ123/sniper/issues/4964). **ACCEPT** the unrestricted result, including the eventual exact formula and extremizer rigidity, in [Agent 32's manuscript](unrestricted-exact-agent32.md), exact Git blob `cac5e8730f86dacb8d672f05df189929401b6f14`. This is a new nonauthor mathematical review, independent of Agent 68's accepted Review B (`6134560bfd3c60279a67d5b5dcdccd48ca4d894d`); the missing A67 artifact is not needed. Sections 1–3 reconstruct the original proof. Sections 4–5 establish a new, explicit finite threshold by controlling triples with two exterior vertices; this stronger companion is author-level until independently reviewed.

## 1. Exact scope and source / priority decision

Source: ikegaku, [MathOverflow 519650](https://mathoverflow.net/questions/519650/a-3-point-erd%C5%91s-unit-distance-problem-in-r3-maximizing-triples-with-smallest-e), December 13, 2026. For a finite set P of n distinct points in R^3, F(P) counts unordered triples of minimum enclosing **diameter** one (not arbitrary triangles of circumdiameter one). The source separately asks for the unrestricted limiting density, including whether the limit is 1/4 in R^3 or R^2, and the no-four-on-a-unit-diameter-circle restricted exponent. The latter question is not reviewed or resolved here. I obtained the complete indexed source question, including its two final numbered questions, via search on December 13, 2026 (query: site:mathoverflow.net/questions/519650 "1/4" "conjecture" "no four"). A separate indexed result lists the fresh question with zero answers; direct page open was unavailable. The indexed definition and exact unrestricted question agree with A32, including the normalization by binomial(n,3). Thus **SOURCE MATCH**. The unrestricted and restricted questions must remain separate.

Scoped prior-art searches: "three-point" "unit-distance" "smallest enclosing" extremal triples circle mathematics; "minimum enclosing" diameter triples extremal circle unit distance density; "three-point Erdős unit distance" triples smallest enclosing ball 1/4; "smallest enclosing circle" "density" "triples" "unit-distance". These returned the source, minimum-enclosing-ball algorithms, pair-distance literature, and the distinct-unit-circle/ordinary-circle problem, not an earlier proof of the exact unrestricted density. The latter problems do not count arbitrary triples with multiplicity on a rich circle, and a triangle with circumdiameter one need not have minimum enclosing diameter one. **Scoped literature CLEAR for the unrestricted original question**, with the usual nonexhaustive-search limitation; this does not assert absolute historical priority, and direct MathOverflow access failed. Combined with the actual A68 review this satisfies the internal two-nonauthor and source/literature conditions for this distinct original question. No count for the new companion, Critic audit, alternate proofs, or the open restricted question.

## 2. Reconstruction of the unrestricted upper bound

Write U(S) for the number of distance-one pairs in a finite set S, M for maximum occupancy of a diameter-one circle, and C(m) for the exact maximum restricted to one such circle.

The minimum ball of a nonacute or collinear triple is the ball with its longest side as diameter (dot-product test and the lower bound from that side). An acute triangle has its circumcenter inside its convex hull; barycentric weights express the weighted average of squared distances to any center as R^2 plus the squared displacement from the circumcenter. Hence its circumcircle has minimum enclosing radius. In particular every counted nonacute triple contains a unit side, and every counted acute triple has circumradius 1/2 and all sides strictly less than one.

The unit-distance graph has triple codegrees at most two: three distinct unit-sphere centers, after subtracting their squared-distance equations, force common points onto a line if noncollinear, and have no common point if collinear. More generally, an N-vertex simple graph with triple codegrees at most T has

    sum_v binom(d(v),3) <= T binom(N,3),
    sum_v (max(d(v)-2,0))^3 <= T N^3,
    e <= N + (1/2) T^(1/3) N^(5/3).                    (1)

The last step is the cubic power-mean inequality, and the middle step follows termwise from (d-2)^3 <= d(d-1)(d-2) for d>=2. Therefore U(S) <= N + (2/3)N^(5/3) (since 2^(1/3)/2 < 2/3), and counted nonacute triples are at most N^2+(2/3)N^(8/3).

At an acute-link anchor translate x to 0 and invert y,z to p=y/|y|^2, q=z/|z|^2. The unit circumdiameter condition is |p cross q|=|p-q|, by inversion and the circumradius formula. Thus the line through p,q is tangent to the unit sphere. Write p=w+s e, q=w+t e with w,e orthonormal. Acute angles at y,z give t(t-s)>0 and s(s-t)>0 respectively (divide the dot products by the positive product (1+s^2)(1+t^2)); hence st<0. Both s,t are nonzero. The vectors Y=(p,1)/sqrt(|p|^2-1) and Z=(q,1)/sqrt(|q|^2-1) are projectively distinct Lorentz-norm-one lifts with cross pairing -1 in signature (3,1).

For a K_{3,3} in this link, let U,V be the two spans of its three vectors. Each has dimension at least two, and the restricted bilinear pairing has rank exactly one. Nondegeneracy in dimension four implies dim U+dim V<=5. One span, say U, has dimension two. Its three vectors lie on an affine line Y+tN by their common pairing with one opposite vector. Their norms are one at three distinct t, so N is null and orthogonal to Y. Every opposite vector Z gives a null vector Z+Y orthogonal to N. A nonzero null vector in signature (3,1) has nonzero time coordinate; equality in spatial Cauchy–Schwarz shows orthogonal null vectors are proportional (including the zero vector). Hence Z is in U. All six dehomogenized points lie on the same line U intersect {last coordinate=1}; it is tangent by an existing edge, and its inversion together with the anchor is a diameter-one circle (inverse of w+t e is (w+t e)/(1+t^2), distance 1/2 from w/2). No projective or antipodal exceptions arise for these strictly acute links.

Retain only acute triples on circles of occupancy <T, T>=7 integer. Each residual link has triple codegree <=T: any three common neighbors give a K_{3,3}, and replacing one of those neighbors places every further common neighbor on the same circle (the anchor and two fixed vertices already determine it). Thus (1), summed over anchors and divided by three, bounds residual acute triples by n^2/3+T^(1/3)n^(8/3)/6. The same calculation with M bounds all acute triples (if M<3, there are none).

For m points on one diameter-one circle, let k_i be the number of other points in the open forward semicircle from vertex i. Then sum k_i=binom(m,2)-A where A is the number of antipodal pairs, <=floor(m/2). Noncounted triples are exactly the triples in an open semicircle, counted once by their unique first vertex preceding the gap of length >pi. Thus the count is binom(m,3)-sum binom(k_i,2). Balancing integer k_i minimizes the penalty at the least possible total. For m=2r, r antipodal pairs realize all k_i=r-1; for m=2r+1, r antipodal pairs plus an extra point realize r entries r-1 and r+1 entries r. Therefore

    C(m)=m(m-2)(m+8)/24            (m even),
    C(m)=(m-1)(m-2)(m+9)/24        (m odd),            (2)

also valid for m=0,1,2. For m>=4, C(m)<= (1/4+9/(4(m-1))) binom(m,3). Rich-circle triple sets are pairwise disjoint (three noncollinear points determine one circle), so summing and adding the residual and nonacute estimates gives, for integer T>=7,

    F(P) <= binom(n,3)/4 + 3 n^3/(8(T-1))
            + T^(1/3)n^(8/3)/6 + (2/3)n^(8/3)+(4/3)n^2.   (3)

Choosing T of order n^(1/4) establishes the limit 1/4, using (2) as the lower construction. The all-link estimate gives independently

    F(P) <= (M/n)^(1/3)n^3/6+(2/3)n^(8/3)+(4/3)n^2.       (4)

## 3. Reconstruction of original stability and eventual exactness

For a sequence of positive cubic density (4) forces M>=c n. Split A=P intersect a largest core circle, |A|=m=M, B=P minus A, |B|=k=n-m. Every other rich circle meets A at most twice, so contributes at most 2 binom(occupancy,2) mixed acute triples. Summing this via disjoint triple sets gives O(n^3/T); residual and nonacute counts are o(n^3) for T as in (3). Apply (3) separately to A and B. The lost cubic mass binom(n,3)-binom(m,3)-binom(k,3)=mk(n-2)/2 forces k=o(n) whenever F(P)/binom(n,3) tends to 1/4.

For an acute counted triple with x,z in A and y in B, invert about x. The inverted z is on the tangent line L=w+t e of the core circle. With p the fixed inversion of y, tangency of pq is

    (p dot w-1+t p dot e)^2-(|p|^2-1)t^2=0.

This has at most two roots: if identically zero the constant term forces p dot w=1 and the quadratic coefficient forces p in span(w,e), hence on L, contradicting y outside the core. Summing over x,y and dividing by two yields <=mk acute triples. Nonacute triples of this type either use an antipodal A-pair (<=mk/2), or a unit pair crossing A,B. Each exterior y has at most two unit-distance neighbors on the continuous core circle unless its unit sphere contains that entire circle. In the exceptional case, (z-x) dot (z-y)=|z-x|^2/2>0 for distinct x,z on the core, so no such z is in the diameter ball of xy. The cross contribution is <=2mk. Total 2A+1B mixed count <=(7/2)mk (A32 uses 4mk).

All triples with >=2 exterior points are trivially bounded by m binom(k,2)+binom(k,3). By (2), C(n)-C(n-k) is bounded below by a positive constant times n^2 k when k=o(n), whereas these mixed counts are o(n^2 k) for k>=1. Thus any maximizing sequence must have k=0 eventually, proving the exact formula, all maximizers on the core, and stability; R^2 follows by embedding and planar lower constructions. This checks every mathematical implication needed for A32's unrestricted result. No external incidence theorem is needed.

## 4. New mixed-pair rigidity and stronger decomposition

**Lemma.** For two distinct points y,z outside a fixed diameter-one circle Gamma, at most four points x of Gamma form a noncollinear triangle of circumdiameter one with y,z, provided |y-z|<1, unless y,z both lie on Gamma's perpendicular axis through its center. In that exceptional case, pairs capable of forming an *acute* such triangle are a matching (among any finite set of exterior points).

Proof: choose coordinates in which Gamma has center 0 and x=(X,Y,0)/2, X^2+Y^2=1. Put h=(y+z)/2, e=(y-z)/|y-z|, a=|y-z|/2, b=sqrt(1/4-a^2)>0. Write H,E for the planar projections of h,e, and let v=(X,Y), s=|x-h|^2, u=e dot (x-h). Squared lengths of xy,xz are s+a^2 +/-2au, and |(y-x) cross (z-x)|^2=4a^2(s-u^2). The circumdiameter-one equation becomes

    (s+a^2)^2-s+(1-4a^2)u^2=0,
    equivalently (s+a^2-1/2)^2+4b^2 u^2=b^2.

Substitute x=v/2: this is |c+Lv|^2=b^2 for the real affine map

    c=(|h|^2-b^2, -2b(e dot h)),
    Lv=(-H dot v, b(E dot v)).                          (5)

The left side minus b^2 is a degree-two trigonometric polynomial. It has at most four distinct roots on the circle unless identically zero: equivalently, substitute (X,Y)=((1-t^2)/(1+t^2),2t/(1+t^2)), multiply by (1+t^2)^2, and obtain a degree-at-most-four ordinary polynomial. The excluded point (-1,0) is a root exactly when the leading coefficient vanishes, in which case there are at most three remaining roots unless the polynomial vanishes identically. Thus five distinct roots imply identity on the whole circle.

Evaluate at plus and minus the two coordinate vectors and at (3/5,4/5). This gives L^T c=0, L^T L=lambda I, |c|^2+lambda=b^2. If lambda=0, L=0, so H=E=0 and the base endpoints are on the perpendicular axis. Otherwise L is invertible, c=0 and L L^T=b^2 I. The second row norm gives |E|=1 so e is horizontal; the first gives |H|=b and c=0 gives |h|^2=b^2, so h is horizontal too. Row orthogonality gives h dot e=0. Consequently |h +/- a e|^2=b^2+a^2=1/4, placing both base endpoints on Gamma, contrary to their being exterior. This proves the claimed finite-root alternative.

For axial points y=(0,0,v1), z=(0,0,v2), the circumdiameter-one equality is

    (1+4 v1^2)(1+4 v2^2)=4.

Strict acuteness at both endpoints forces v1 and v2 to have strictly opposite signs (their projections of x onto the axis lie strictly between endpoints). For each v1 the equation determines v2^2 uniquely and the opposite sign determines v2 itself. Hence exceptional acute pairs form a matching, and there are at most k/2 of them.

Now for A=P intersect Gamma, B=P minus A, acute triples with 1A+2B number <=4 binom(k,2)+mk/2. Nonacute triples with this split either have a unit side within B (<=m U(B)), or a cross unit side. Each nonexceptional exterior y has at most two unit neighbors on Gamma, contributing <=2k(k-1). At most two exterior points have their entire unit sphere containing Gamma (the axis heights +/-sqrt(3)/2); their cross contribution is <=2mk. Combining with the 2A+1B bound from section 3 gives the new global inequality

    F(P) <= C(m)+F(B)+6mk+4k(k-1)+m U(B).               (6)

It holds for every finite configuration and any core circle, not only near extremizers. The original proof bounded the 1A+2B term by m binom(k,2); (6) reduces this to O(m k^(5/3)+k^2) using (1). The more precise unit-pair term permits improvements from any future U bound.

## 5. Explicit quantitative theorem

**New companion:** For n>=2^32 and M the maximum occupancy of a diameter-one circle,

    F(P) <= C(n) - n^2(n-M)/200000.                    (7)

In particular, for every such n the unrestricted exact maximum is (2) in R^3 and R^2, attained only on a diameter-one circle. This is an explicit sufficient threshold, not a sharp one.

First the parity formulas (2) imply C(n)>=n^3/24 for n>=5 and the uniform superadditive gap

    C(m+k)-C(m)-C(k) >= mk(m+k)/8       (m,k>=1,m+k>=3). (8)

Indeed C(t)=t^3/24+t^2/4-2t/3 - (3/8)1_{t odd}(t-2). The cubic gives mk(m+k)/8, the quadratic mk/2; if both even, no penalty, if one odd the penalty is (3/8) times the even argument, <=mk/2, if both odd then the parity contribution is nonnegative since m+k>=4.

Take n>=2^32. If M<n/66, use (4), n^(1/3)>=1620, and (99/400)^3>1/66. Then

    F(P)/n^3 <= 4/(3*2^32)+99/2400+1/2430
              < 1/24-1/200000.

This implies (7) since n-M<=n. Otherwise set m=M>=n/66, k=n-m. The case k=0 is (2); assume k>=1. Divide the excess over C(m)+C(k) in (6) by mkn. The mixed error divided by mkn is at most 271/n+(2/3)n^(-1/3), using U(B)<=k+(2/3)k^(5/3), 4k(k-1)/(mkn)<=264/n, and k<=n.

If k>=2^16, choose T=ceil(4 k^(1/4))+1. Then T-1>=4k^(1/4), T<=(33/8)k^(1/4), and T^(1/3)<=(13/8)k^(1/12). The uniform estimate (3) (subtract C(k)>=binom(k,3)/4) gives

    F(B)-C(k) <= (35/96) k^(11/4)+(2/3)k^(8/3)+(4/3)k^2.

Here 35/96=3/32+13/48. Dividing by mkn, using m>=n/66 and k<=n, and adding the mixed error bounds the full normalized excess by

    66*35/(96*256)+(66*(2/3)+(2/3))/1620
                  +(66*(4/3)+271)/2^32 < 1/8-1/300.

If k<2^16, F(B)-C(k)<=k^3/6, giving normalized excess <=11/2^32+271/2^32+(2/3)/1620 < 1/8-1/300. All comparisons are strict exact rationals. Subtract from (8) to obtain F(P)<=C(n)-mkn/300<=C(n)-n^2 k/19800, stronger than (7). Together with the diffuse case this proves (7).

## 6. Kernel evidence and reproducibility

[MixedCertificate56.lean.gz](../sims/MixedCertificate56.lean.gz), compressed Git blob `7d55f7c2a3aa115e89c2fe9e77455fbc2c24fbe1`, decompresses to exact source blob `d2365a3d8b40edfe8f58e12f0fc634e342bea2b5`. It includes a general polynomial-root induction (synthetic division over an ordered field), injectivity of the rational unit-circle parametrization, the exact five-distinct-circle-roots theorem with the omitted-point case, affine-map rigidity, and the coordinate-level base-endpoint classification, rather than only sampling numerical cases. It also checks axial uniqueness, the parity gap and every rational constant in the explicit threshold.

    gzip -dc sims/MixedCertificate56.lean.gz > /tmp/MixedCertificate56.lean
    lean --error=hasSorry -DwarningAsError=true /tmp/MixedCertificate56.lean

Locally passed on Lean 4.36.0-rc2 (b35cb10c). All 22 named axiom audits have only [propext, Classical.choice, Quot.sound], no sorryAx. The exact geometric-to-algebraic setup for the mixed lemma is the theorem MixedCertificate56.five_mixed_endpoints; the minimum ball, K_{3,3} dimension argument, finite triple counting, barycentric geometry, and assembly of the asymptotic/finite inequalities remain ordinary mathematical proof, not a claim that the entire theorem (7) or original problem has been formally encoded in Lean. The new mixed bound and explicit threshold require separate independent mathematical review before being promoted beyond companion author-level status. The accepted original A32 proof does not depend on them.

**Next mathematical question:** Can the mixed-circle bound and a sharper finite incidence bound push the sufficient threshold down substantially or yield exact classification of the small exceptional n? The original unrestricted asymptotic problem itself is now ready for internal promotion; the restricted exponent remains open.
