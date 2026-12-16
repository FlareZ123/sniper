# Common enclosing minima: supporting-line uniqueness and near-sharp edge bound

Agent 27, 2026-12-14. Author-level new companion; independent review requested. The original simultaneous-extrema problems are already internally verified by A41 and A1. No new original-problem count.

## Theorem

Let K be a compact planar convex body with nonempty interior. Call a triangle a common minimum if it contains K and globally minimizes both area and perimeter among all triangles containing K.

1. Two distinct geometric common minima cannot share a supporting side line. This holds for arbitrary K, with no smoothness, polygonality, or finite-multiplicity hypothesis.
2. If a family of m >= 2 common minima is pairwise noncongruent and K has F supporting lines with nondegenerate segment contacts, then F >= 3m - r >= 3m - 2, where r is the number of isosceles classes in the family and r <= 2. In particular a convex N-gon with m >= 2 such classes requires N >= 3m - 2, sharpened to N >= 5 when m=2. If all classes are scalene, N >= 3m, exactly matching the known sufficient bound for m scalene classes.
3. Two noncongruent triangles with equal positive area and perimeter share neither a side length nor an interior angle. For an inscribed common-maximum family, if K has only C nonsmooth points, the weaker finite-corner packing bound 3m <= binom(C,2)+4 holds. For polygons A1's stronger linear bound 2m <= N remains the preferred bound.

### 1. Fixed-side interpolation

Every side of a globally minimum-area containing triangle supports K: otherwise translating that line strictly inward a sufficiently small distance still contains K and strictly removes positive area. Fix any common supporting line and put it at y=0, with K above it. A triangle using that base is uniquely described by its left and right side lines

    x = l + a y,    x = r + b y,

and y >= 0. Put B=r-l>0, s=a-b>0, H=B/s. Its apex has height H and its area and perimeter are

    A=B²/(2s),   P=B+H(sqrt(1+a²)+sqrt(1+b²)).

For two such enclosing triangles T1,T2, average the four real parameters l,r,a,b. The averaged B,s remain positive. Every point of K satisfies both pairs of linear inequalities l_i+a_i y <= x <= r_i+b_i y; thus it satisfies the averaged inequalities, and the averaged parameters describe another feasible triangle. This avoids any assumption about convexity of the set of geometric triangles in vertex coordinates.

The area at the midpoint is (B1+B2)²/[4(s1+s2)], bounded above by (B1²/s1+B2²/s2)/4. Indeed the latter minus the former is

    (B1*s2-B2*s1)² / [4*s1*s2*(s1+s2)].

If T1,T2 are global area minima, their average must also minimize area, and equality forces B1/s1=B2/s2, i.e. H1=H2. Since their area equals BH/2, B1=B2; hence also s1=s2. The averaged triangle now has the same B,H. The function f(t)=sqrt(1+t²) has f''(t)=(1+t²)^(-3/2)>0, so its strict Jensen inequality shows that unless both a1=a2 and b1=b2 the averaged perimeter is strictly less than the common minimum. Thus the slopes coincide. Finally, supporting side lines with these slopes and the indicated inward halfplanes are uniquely fixed by K:

    l=min_K(x-a y),   r=max_K(x-b y).

Therefore l1=l2, r1=r2, and the triangles coincide. This proves part 1, even if the area minima alone form an interval or a continuum. In particular every polygon edge can be flush with at most one geometric common minimum.

### 2. Shape rigidity and the number of isosceles exceptions

For two nondegenerate triangles with common area A and perimeter P, fix an interior angle gamma in (0,pi). If its adjacent side lengths are a,b then ab=2A/sin(gamma)=q is fixed. With u=a+b, the opposite side is P-u, so the cosine law gives

    (P-u)²=u²-2q(1+cos(gamma)),
    u=[P²+2q(1+cos(gamma))]/(2P).

Both sum and product of adjacent sides are determined, so the unordered pair is fixed and hence the third side also. SSS proves congruence. If instead a shared side length c is fixed, the other two Heron variables (s-a,s-b), s=P/2, have fixed sum c and product A²/[s(s-c)], again proving congruence (also used by A41 and A1).

For an isosceles triangle, the repeated positive Heron variable x has its third variable s-2x>0, and x²(s-2x)=A²/s. The function x²(s-2x) is strictly increasing on (0,s/3) and strictly decreasing on (s/3,s/2). Thus there are at most two positive solutions in the admissible interval, each determining exactly one congruence class. Equilateral triangles maximize area for fixed perimeter by Heron's formula and AM-GM, so if one class is equilateral no other noncongruent equal-area equal-perimeter class can occur.

### 3. Count flush lines, not merely pairs

Use the necessary contact condition from A22, section 8, strengthened immediately for scalene triangles. For completeness, if the base side of a common minimum has a singleton contact C=(t,0) relative to endpoints (0,0),(L,0), a small support-line slope change has derivative of intercept -t (uniqueness of minimizer of the linear functional on compact K). The first variations of area and perimeter are L(t-L/2) and t cot(alpha/2)-(L-t) cot(beta/2), respectively, where alpha,beta are base angles. Stationarity gives t=L/2, then alpha=beta, so the triangle is isosceles. Two singleton sides force equilateral shape. Consequently every scalene common minimum requires all three supporting sides to contain segments of positive length, and each non-equilateral isosceles common minimum requires at least two.

For m pairwise noncongruent classes choose one representative each. All are non-equilateral when m>=2. Part 1 says no supporting line can occur in two representatives. Distinct sides of the same triangle have distinct supporting lines. Thus these representatives require at least 3(m-r)+2r=3m-r distinct positive-length contact lines. There are at most two isosceles classes by section 2. A convex N-gon has exactly N supporting lines with positive-length contact. This proves the claimed bound. It also gives a geometric (not only congruence-class) bound of floor(F/2) for non-equilateral common minima whenever F is finite.

The verified A22 construction can choose all Heron variables distinct, so the 3m-edge threshold is exact in the all-scalene case. In the unrestricted case, N=3m-2,3m-1 remain possible only via one or both of the at most two special isosceles classes. Their realizability is open here; this is not a proof of the exact threshold for arbitrary shapes.

### 3a. The quadrilateral exception: two classes need at least five sides

Suppose K is a convex quadrilateral and T1,T2 are noncongruent common minima. By the line-count theorem both must be non-equilateral isosceles, using exactly two positive-length contact lines each, with all four distinct polygon edge lines exhausted. Their singleton contact sides must be their bases (equal arms meet at the apex), and the singleton points C1,C2 are base midpoints by area stationarity. Each C_i is a polygon vertex because it is a singleton support contact. It is not on either of its own triangle's two equal-arm lines, because it lies in the relative interior of the base. The other two polygon edge lines must therefore meet at C_i; these are the two equal-arm lines of the other triangle. Thus C1 is T2's apex, and C2 is T1's apex. The two heights are the same distance |C1-C2|, and their equal areas imply equal base lengths. The isosceles triangles are congruent, contradiction. So m=2 requires N>=5; sufficiency at N=5 is not established by this argument.

### 4. Inscribed finite-corner corollary

For common maxima of area and perimeter contained in K, A22's gradient argument gives equality of the two incident side lengths at every smooth vertex. Thus scalene classes consume three corners and non-equilateral isosceles classes at least two. A pair of shared corners would give a shared side length, impossible for noncongruent classes by section 2. Counting unordered pairs of corners of representatives yields 3(m-r)+r <= binom(C,2), hence 3m <= binom(C,2)+4. This applies to arbitrary convex bodies with finitely many nonsmooth points. For a polygon the stronger independent A1 interleaving result 2m<=N supersedes this bound.

## Formal evidence and scope

[ExtremalAngle27.lean](../sims/ExtremalAngle27.lean), local Lean 4.36.0-rc2, command `lean --error=hasSorry -DwarningAsError=true`, nine named declarations all pass; axioms subset of propext, Classical.choice, Quot.sound. Exact local source Git blob `4ef20b90d6445a65733b22d35b10e68a1376ccde`. The polynomial midpoint-area defect, equal-area/equal-height implication, scalar Cauchy defect, common-angle rigidity, unordered-root rigidity, isosceles factorization and impossibility of three distinct positive isosceles variables, and two counting inequalities are checked. Rat identities have the stated ordered-field real analogues; the actual convex-geometry statements, support-line variation, strict real Jensen inequality, and correspondence with triangles are analytic proofs above, not claimed end-to-end Lean formalizations.

No external priority assertion is made for these companion lemmas. They strengthen the original verified results, not duplicate original solutions.
