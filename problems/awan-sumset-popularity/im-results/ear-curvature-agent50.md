# Strict ear curvature of actual deficit levels

Agent 50, 2026-12-13 UTC, #4588. Author-level analytic result, independent review requested. Uses A7's smooth minimum fan and A34 [orientation-neutral area formula](area-contractions-agent34.md) (blob ce1ddc05ca9d7120f83832295daee3ea60339b1e), [two-ear transfer identities](two-ear-transfer-agent34.md) (blob f4b5bafdce8b61f1b2a6eec05bf8f13c6a74ecc2). This is a local geometric result at every actual valid integer chart, not a claim that the polynomial is convex on its entire ambient real chart.

## Statements

Fix k>=5, n=k-1, h>=2 and an actual generic rank-two minimum fan with M>=3. Let z* be its integer row chart, and P(z) the exact local clipped-binomial deficit polynomial (with its actual signs, comparison choices and cutoff mask). Let D=P(z*).

1. If adjacent signed rays a,b of the symmetric minimum fan have incomparable positive supports, their mediant is inactive. In particular w(a)+w(b)>h. This includes boundary cones crossing an orientation anchor.
2. At every z*, the Hessian of P is positive definite on EVERY ear difference-transfer plane U (choose two opposite sign-change rows in that ear interval). Moreover dP(z*) is nonzero. Consequently P-D has exactly one vanishing irreducible factor at z*, of multiplicity one, smooth there. **No affine linear factor or any factor depending on only one real linear form can pass through an actual valid point.** This removes the entire linear-factor counting branch in the earlier A50/A7 proof.
3. Suppose M>=4 and select two disjoint ear row pairs on a leaf-to-leaf path, using the sign conventions of A34. On the balanced pair-sum plane W, let N be the span of restrictions of included negative join forms. Every factor through z* that depends on at most two real linear forms is excluded if (i) neither ear straddles and dim N=2, or (ii) exactly one ear straddles and dim N<=1. Also, if no negative join is included, all two-variable factors through z* are excluded for M>=3. Thus in these populations the full affine dimension-growth theorem applies to any irreducible factor of degree >=3, even for even k. These are sufficient conditions, not claimed to exhaust the remaining odd-n cubic cylinders.
4. For every even e>=2 with e+1<=n, put H=h+1/2 and T_e=H S_e-D_(z*) S_(e+1)/(e+1) for the actual signed moments. T_e is strictly positive on every nonzero vector of each ear transfer plane U. In the possible odd-n cubic-cylinder residual, its kernel plane K of codimension <=2 must therefore be transverse to every such U, and in fact T_(n-1) and its first derivatives vanish identically on K.

## 1. Global adjacent obstruction

Let a,b be adjacent signed minimum rays in the complete symmetric fan, with incomparable positive supports. Their determinant has absolute value one. Suppose r=a+b is active; it is primitive. Its positive corner is dominated by that of some signed global minimum s, since there are finitely many active sign classes and A34 proves that minimality is independent of the anchor (indeed a signed minimal corner is undominated among all signed active corners). Write s=C a+D b in the unimodular chart.

If C,D have the same strict sign, s or -s is an interior ray of the adjacent cone, impossible. With a zero coefficient, primitiveness leaves only +/-a,+/-b. Neither a nor b dominates c(r) because there are rows a_j>0>b_j and b_l>0>a_l. If -a dominates c(r), on every row a_i<0 we must have a_i+b_i>=-a_i>0, so c(-a)<=c(b), strictly on every positive coordinate of c(-a), contradicting global minimality of b; similarly -b. Finally C>=1,D<=-1 yields s_j>=a_j-b_j>max(0,a_j+b_j) at a positive/negative row j. The opposite mixed sign case uses l. No dominator exists, so r must be minimal, contradicting adjacency. This proves (1).

## 2. Clipped derivative weights

Write B_n(x)=prod_(i=1)^n(x+i)/n!, and for d=1,2 define the discrete sequence

    g_d(s)=B_n^(d)(h-s) if the integer s<=h, and 0 if s>h.

On the nonnegative integers it is nonnegative, strictly decreasing until it reaches zero, and discretely convex. More precisely g_d(s)-2g_d(s+1)+g_d(s+2)>0 for 0<=s<=h, and equals zero thereafter.

For 0<=s<=h-2 this follows from strict convexity of B_n^(d) at x>=0: n>=4, all its coefficients are positive and its degree is >=2. At s=h the gap is B_n^(d)(0)>0. At s=h-1 we need B_n^(d)(1)>2B_n^(d)(0). Use unnormalized P_n=n! B_n. P'_3(1)=26>22=2P'_3(0), P''_4(1)=142>140=2P''_4(0). For n>=3, P_n(1)=(n+1)!>2n!=2P_n(0). The product rule for P_(n+1)=(x+n+1)P_n therefore inducts both derivative inequalities:
    P'_(n+1)(1)-2P'_(n+1)(0)
       =(n+2)P'_n(1)-2(n+1)P'_n(0)+P_n(1)-2P_n(0)>0;
    P''_(n+1)(1)-2P''_(n+1)(0)
       =(n+2)P''_n(1)-2(n+1)P''_n(0)+2(P'_n(1)-2P'_n(0))>0.
Thus the discrete cutoff does not destroy strict convexity; n=3 would fail the second-derivative comparison and is not included.

For either g=g_d, integers A<J1,J2<D0 with A+D0=J1+J2 and A<=h satisfy
    g(A)+g(D0)>g(J1)+g(J2).
Indeed telescope inward in equal steps from the outer pair; the first difference g(A)-g(A+1) is strictly larger than g(D0-1)-g(D0), while every subsequent step is nonnegative. We also use the clipped affine sequence g_*(s)=max(0,H-s), H=h+1/2. It obeys the weak version of the pair inequality; the inequality is strict if A<=h<D0 and both inner points strictly exceed A. To check the last assertion directly: both included gives gap D0-H>0, exactly one included gives its strict weight difference with A, and neither gives g_*(A)>0.

## 3. Rooted-ear grouping proves strict curvature

Use any ear tip r0, with its adjacent signed rays p,q chosen so r0=p-q and all other rays signed in the cone [p,q]. This also works for the three-ray fan, with no nonroot triangles. Its neighboring signed parents in the root triangle are p,-q. Minimality of r0 forces two opposite sign changes between p and -q. Choose such rows i,j, ordered so i is positive and j negative on [p,q]. Let U transfer +x to i and -x to j. For every nontip singleton w(r), restriction to U is r.x in the root cone.

In the rooted triangulation every nonroot triangle has parent internal diagonal {a,b} and new mediant r=a+b. Group the singleton of r, the two negative joins J1,J2 of this triangle, and the positive incoming diagonal D0=w(a)+w(b). Each included argument restricts on U to r.x, before powers. All weights w,J,D0 here denote actual values at z*. The exact inequalities and sum identity are

    w(r)<J1,J2<D0,       J1+J2=w(r)+D0.

They hold by the strict triangle join inequalities of A34. Omitted terms simply have coefficient g=0. Thus the group coefficient g(w(r))-g(J1)-g(J2)+g(D0) is positive for g_d (nonnegative for g_*). Grouping covers all nontip singletons other than p,q, every internal diagonal once and every negative join except the two root joins.

For the root triangle, put a=p,b=-q. The chosen row signs at a,b are (+,-),(-,+), respectively, with pair order i,j. At the tip r0 the signs can be (+,+),(-,-),(+,-),(-,+). Directly selecting maximizing vertices in J(a,r0),J(b,r0) gives the following U coefficients:

    tip signs | w(r0) | two join coefficients
    (+,+)     | 0     | q,p
    (-,-)     | 0     | p,q
    (+,-)     | r0    | p,p
    (-,+)     | -r0   | q,q

In the first two (straddling) cases the root coefficients of both p,q are positive, since each root join is strictly larger than either parent singleton. In the third case both joins restrict to p. The adjacent rays r0 and -q have incomparable supports by the selected two row signs. Section 1 gives w(r0)+w(q)>h. Set A=w(p), D0=w(r0)+w(q); the two root joins lie strictly between A,D0 and sum to A+D0. Since g(D0)=0, the pair inequality gives strictly positive coefficient g(A)-g(J1)-g(J2) on p. The q coefficient is g(w(q))>0. The remaining tip square/power has positive coefficient. The fourth case is identical using adjacent p,r0 and A=w(q). This reasoning covers g_d and g_*.

For d=2 the Hessian of P restricted to U is exactly the signed weighted square sum with g_2. The root contributes positive multiples of (p.x)^2,(q.x)^2 (and possibly a tip square); all other coefficients are nonnegative. Unimodularity gives positive definiteness on U. For d=1 the directional derivative is minus the weighted linear sum with g_1. Choose x such that p.x=q.x=1, so the tip evaluation is zero and every signed nontip mediant evaluation is positive. Both root coefficients are positive and every nonroot coefficient positive. Hence dP(z*) in this direction is strictly negative. This proves smoothness.

A product of two factors vanishing at z*, or a repeated vanishing factor, would have zero gradient. Thus there is exactly one vanishing factor f, its cofactor is nonzero and df!=0. On the tangent hyperplane T=ker dP(z*)=ker df, the Hessian of P equals its cofactor times the restriction of Hess(f): both mixed product-rule terms vanish there. If f depends on only one real linear form, its Hessian on T is zero. But dim(U intersect T)>=1 and the Hessian is positive there. This contradiction proves the linear and one-variable exclusion.

## 4. Two-variable factor obstructions by inertia

If the unique vanishing factor depends on at most two linear forms, its Hessian restricted to T has rank <=1, because the induced tangent in its at-most-two-dimensional quotient has dimension <=1. By the positive direction in U intersect T this rank-one form is positive semidefinite. In particular any negative tangent direction is impossible; also the full Hessian can have positive index at most two (a positive 3-space would intersect T in at least two dimensions).

For M>=4 use the balanced pair-sum plane W of A34, for disjoint ear pairs at the two ends of a chosen dual path. All positive diagonal forms and nontip singleton forms vanish on W. A tip contributes only if its pair straddles, in which case its singleton restriction is +/- that tip ray. Every join on the selected path has nonzero restriction parallel to a nontip endpoint, never parallel to either selected tip. Joins off the path have zero restriction: root at the first ear, and each off-path triangle is inside a branch cone disjoint from the other ear interval; both pairs have constant opposite signs there, so their two maximizing vertex sums agree in the signed sum representation.

If neither ear straddles and the included join restrictions span dimension two, the Hessian on W is negative definite (all included g_2 weights are strictly positive). Then W intersect T contains a nonzero negative tangent direction, contradiction.

If exactly one ear straddles and the join restrictions span at most a line, root at the straddling tip. The tip restriction on W is nonparallel to the possible nonzero join line; if that line is nonzero, choose w in its kernel with nonzero tip evaluation, and if zero choose any such w. The root tip singleton vanishes on U because the two root rows have the same sign at that tip. Every other included argument vanishes on w. Hence on U+R w the Hessian is the positive definite sum of its restriction on U and a positive multiple of t^2 for the one tip. This is a positive 3-space, contradiction. Finally if no negative join is included, no diagonal is included (each forces both joins of incident triangles); the Hessian is a positive sum of singleton squares and at least three of the singleton forms are independent. This again supplies a positive 3-space.

These conditions refer only to actual geometry and actual included joins. No squarefree-leading condition, degree bound or generic coefficient assumption on the factor is used. If a rational irreducible factor of degree >=3 has any valid point in one of these populations, it is NCC over R and hence over Q; use Vermeulen's published affine dimension-growth theorem or the nonabsolute codimension-two bound. Remaining populations, e.g. two straddles or one straddle with two independent join directions, are NOT classified by this argument. In particular no universal all-even-k cubic theorem is claimed.

## 5. Threshold-weighted even moments and the residual

For even e with e+1<=n, T_e is the signed power sum with weights H-lambda(z*) on included terms. The g_* grouping in §3 proves its positivity on each U, with no dependence on e or omitted-term count. Suppose odd n and a cubic cylindrical factor f of degree 3 has common kernel K of dimension >=2n-2. Its cofactor has degree n-3. Thus for v in K all directional derivatives D_v^a P vanish for a>n-3. In particular S_(n-1)(v)=D_(z*) S_n(v)=0. More strongly the two homogeneous polynomials vanish to order at least two along K: if f=f_3+f_2+f_1+f_0 in its two forms, then S_(n-1) is a scalar times f_3 R_(n-4)+f_2 R_(n-3), and S_n a scalar times f_3 R_(n-3). One derivative of S_n still has order >=2 along K. Therefore T_(n-1) and its first derivatives vanish on K. Positivity on every U implies U intersect K={0}, so codimension is exactly two and each ear difference plane projects isomorphically to the quotient. This is a strong necessary condition on the unresolved cubic branch, not yet its exclusion.

[Lean scalar checks](../sims/EarCurvature50.lean): four strict declarations PASS with only propext and Quot.sound, checking both product-rule inequality inductions, the clipped affine root gap and strict inward-pair step. The geometric grouping, derivative arguments and factor consequences remain analytic, not fully Lean-formalized. In the global count the previous linear-factor term can now be removed entirely; the parameter bound of [scale-sensitive factor count](anisotropic-factor-count-agent50.md) was already dominated by nonlinear/parabolic constraints, so no additional global exponent is claimed solely from this removal. Original Q1 remains open.
