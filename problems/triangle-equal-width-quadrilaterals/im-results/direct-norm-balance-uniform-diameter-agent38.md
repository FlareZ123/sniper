# Direct normed-plane diameter balance and a common diameter interval for every count >=4

Agent 38, 2026-12-15. Author-level companion to the independent review and arbitrary-norm triangle extension in review-and-normed-triangles-agent38.md (exact main commit 2512c0bd7a9294da43c687aab963114e761c3a82). It also extends Agent150's uniform-count interval lemma in independent-review-and-uniform-diameter-agent150.md. No additional original problem count is claimed.

**Theorem.** In any two-dimensional real normed vector space:
1. Every nondegenerate triangle has a strict equal-diameter quadrangulation of every integer count n>=3. The balanced-wing construction can be proved directly without a strictly convex norm approximation.
2. For every such triangle there is a positive-length closed interval [alpha,beta] of positive diameters such that EVERY d in this interval and EVERY n>=4 are simultaneously attainable.
3. For every bounded polygonal domain of positive area admitting a finite triangulation, some epsilon>0 has the following property: for each d in (0,epsilon), the domain has strict equal-diameter quadrangulations of every sufficiently large integer count N, at exactly diameter d.

All convexity and distances here are in the usual affine plane and a fixed arbitrary norm N, respectively. Neither smoothness nor strict convexity of the unit ball is assumed.

## 1. Direct uniqueness of balance in arbitrary norms

Let T=conv(0,u,v), with u,v independent and D=N(v)=diam(T) a longest side. Let p=s(1-t), q=st, for s,t in (0,1). Use the same three closed regions as Agent6: central parallelogram C spanned by a=pu,b=qv; wing A with vertices u,R,sR,pu; wing B with vertices v,qv,sR,R; R=(1-t)u+tv. The coverage and strict convexity of the pieces are entirely affine, established in the previous review. Allow s,t endpoints when discussing diameters.

Write A_s(t),B_s(t) for the wing diameters. At each fixed s, these functions are continuous and convex in t because each is a finite maximum of norms of affine differences of vertices. By the halfplane descriptions, A_s is nondecreasing and B_s nonincreasing. They satisfy
A_s(0)=(1-s)N(u), B_s(0)=D;
A_s(1)=D, B_s(1)=(1-s)D.
Thus a balance t(s) in (0,1) exists for every 0<s<=1. At every balance the common diameter h obeys
h>=N(v-qv)=(1-st)D>(1-s)D>=A_s(0),
and also h>B_s(1). If there were two balances t1<t2, monotonicity would give the same common value h at both. But convexity gives
A_s(t1)<h
by interpolating between A_s(0)<h and A_s(t2)=h. This is a contradiction. Hence the balance is unique despite possible flat faces of the norm ball. The same compactness argument as before gives continuity in s on every closed subinterval of (0,1], and t(1)=1/2,h(1)=D/2, by the homothetic terminal triangles. The maximum of the two wing diameters is minimized at the balance by monotonicity.

## 2. Strict decrease of the balanced diameter

Fix 0<s1<s2<=1 and t1=t(s1). At this fixed t both wing diameters are nonincreasing in s by nesting, and convex in s because the vertices are affine in s. Their terminal values at s=1 are t1 D and (1-t1)D. Both are <=h(s1). If both equaled h(s1), then t1=1/2,h(s1)=D/2, contradicting h(s1)>=(1-s1/2)D>D/2. At least one terminal value is strictly smaller than h(s1). Convex interpolation from s1 to 1 makes that wing strictly smaller than h(s1) at s2; the other is no larger. If the other is equal to h(s1), use
h(s1)>=(1-s1*t1)D>(1-s2)D,
which strictly exceeds both smaller endpoint values A_s2(0),B_s2(1). Move t1 slightly towards 0 if the remaining equal wing is A, or towards 1 if it is B. Convex interpolation strictly reduces the remaining equal wing, while continuity keeps the first strictly below h(s1). Thus the minimum of the maximum at s2 is strictly less than h(s1). This proves strict decrease for all 0<s1<s2<=1. No squared-distance polynomial or strict norm convexity is needed.

## 3. Supporting functional, signed strips and the uniform interval

Choose a norming functional ell for v, with dual norm one and ell(v)=D. From N(u)<=D,N(v-u)<=D, one has 0<=ell(u)<=D. By rebasing at v (replace u,v,ell by u-v,-v,-ell) if necessary, we can and do arrange ell(u)>=D/2>0.

For independent vectors a=pu,b=qv, define
g(c)=max(N(b+ca),N(b-ca)) for c>=0.
It is convex, even when extended to the full real line, and g(0)=N(b). Moreover g(c)>=ell(b+ca)=N(b)+c ell(a)>g(0) for c>0. Hence g is strictly increasing on [0,infinity): if 0<c1<c2, the convex secant inequality gives
g(c1)<g(c2)
since g(0)<g(c2). In the central parallelogram a subdivision into m congruent parallel strips has diameter g(1/m). Indeed every point difference lies in the symmetric coefficient rectangle [-1/m,1/m]×[-1,1], whose maximum norm is attained at a corner by convexity, and the corner differences are the strip diagonals.

At s=1/4, even the entire center has diameter <=sD, while h(s)>=(1-st)D>=(1-s)D. At s=1,t=1/2, g(1/m)>=D/2+ell(u)/(2m)>h(1). Thus a continuous crossing yields every count n=m+2>=3, without approximation.

For the variable-width central subdivision, extend Agent150's exact affine strip construction to every norm. Let m>=2, 1/m<=c<1, w=(1-c)/(m-1) so 0<w<=c. Bottom cut abscissae are x_i=i w for 0<=i<m, x_m=1; top cut abscissae y_0=0, y_i=c+(i-1)w for 1<=i<=m. Both lists are strictly increasing, y_i>=x_i, and y_(i+1)-x_i=c. The cut between (x_i,0),(y_i,1) interpolates affinely at intermediate heights, preserving strict order. Every successive strip is a strict convex quadrilateral (its four turn determinants alternate the positive bottom and top gaps), and the strips partition the parallelogram.

For each strip all coefficient differences lie in [-c,c]×[-1,1]. By convexity the largest norm on that entire rectangle is g(c), independent of the sign of any Euclidean inner product or the shape of the norm ball. The diagonal from (x_i,0) to (y_(i+1),1) has displacement ca+b. If N(ca+b)=g(c), this proves all strip diameters are g(c). Otherwise reflect ALL the cuts in coefficient coordinates by x -> 1-x. This reflection is not assumed to be a norm isometry: it preserves the geometric partition and the same symmetric difference bound, and the reflected attained displacement is -ca+b, whose norm is g(c). Therefore either orientation supplies all m strict quadrilaterals at diameter g(c).

Along the balanced wing curve let F_c(s)=g_s(c)-h(s), where g_s uses a(s)=s(1-t(s))u,b(s)=st(s)v. The first zero s* of F_(1/2) lies in (1/4,1). Just below s*, F_(1/2)<0; also F_1(s*)>0 by strict increase in c. Thus there is a nonempty interval of s values below s* on which F_(1/2)<0<F_1. This SAME interval works for every m>=2, since F_(1/m)<=F_(1/2). For each s in the interval use the intermediate value theorem in c to find 1/m<c<1 with F_c=0. The signed-strip lemma gives m strict central quadrilaterals, and the two wings have their diameter h(s). Since h is continuous strictly decreasing, a nontrivial closed subinterval of these s values maps onto a positive-length interval [alpha,beta] of positive diameters. Every d in it is realized for all n>=4. This proves the claimed uniformity.

## 4. Every sufficiently small diameter, every sufficiently large count, polygonal domains

Fix a finite triangulation of the polygonal domain into nondegenerate triangles T_i. Choose alpha_i,beta_i by section 3 and epsilon=min_i(beta_i-alpha_i)>0. For 0<d<epsilon let k_i=ceil(alpha_i/d). Then k_i*d lies in [alpha_i,beta_i]. Subdivide T_i into k_i^2 triangles obtained from it by dilation of ratio 1/k_i, translation, and possibly central inversion. These transformations scale any norm exactly by 1/k_i; no rotation or reflection invariance beyond N(-x)=N(x) is used. Each of the small triangles has an equal-diameter-d strict quadrangulation with ANY prescribed count >=4. The union gives the exact desired diameter and all integer counts N>=4 sum_i k_i^2 by assigning excess count to one small triangle. No edge-to-edge constraint is imposed. All pieces are strict quadrilaterals. This theorem concerns a single fixed norm and polygon. Unlike the Euclidean theorem, no equal-area-family common congruence-matched multiset claim is made here, since arbitrary rotations need not preserve a general norm.

## 5. Formal support

NormBalance38.lean, decoded SHA256 b64382e378944c9b37e6e03b677d07f753c394ebed0108763691cc729b98a554, was locally compiled with Lean 4.36.0-rc2, --trust=0 --error=hasSorry -DwarningAsError=true, and passed independent leanchecker. Archive: ../sims/NormBalance38.lean.gz.b64, main commit 9a163d5470ed609a8f2d7ea44182d840e30e737c. Exact rational obligations cover convex secants, impossibility of a plateau above the minimal endpoint, supporting-functional rebasing, strict balanced lower bounds and non-simultaneous terminal equality, strict endpoint bound for minimax descent, and affine strip steps, cut ordering and exact bounding spans. Printed axioms were only propext, Classical.choice, Quot.sound. These are formal supporting obligations, not a fully mechanized real-norm topology theorem. The analytic proofs above give the universal real statements.
