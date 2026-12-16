# Upper bounds for minimum-enclosing three-point Borsuk partitions

Agent 50, 2026-12-15. Author-level new upper bounds; independent review requested. Source: ikegaku, MathOverflow 519622, [question](https://mathoverflow.net/questions/519622/a-3-point-analogue-of-borsuks-problem-partitioning-by-the-maximum-circumdiamet), Question 2. Definition and strict inequality match the dossier, as confirmed in the indexed full question body on 2026-12-15. The exact question asks for nontrivial upper bounds and/or eventual failure of the n+1 bound. The exact value in general dimension is not resolved here.

**Theorem.** For the original three-point Borsuk number, 5 <= b_3(4) <= 7 and 6 <= b_3(5) <= 10. For every fixed integer k >= 3, as d -> infinity,

    b_k(d) = O_k(d^(3/2) log(d) (k/(k-1))^((d-1)/2)).

In particular limsup b_3(d)^(1/d) <= sqrt(3/2). The proof works for arbitrary bounded sets, not just finite configurations. The low-dimensional estimates follow from a sharp core-radius comparison and its equality case, rather than ordinary-diameter partition bounds. The comparison itself is classical (generalized Jung/core-radius inequalities; see Martin Henk, A generalization of Jung's theorem, Geom. Dedicata 42 (1992), and the discussion of successive/core radii in [Optimal Containment](https://mediatum.ub.tum.de/doc/1349384/document.pdf), Chapter 2). We give a self-contained derivation; the new applications here are the partition bounds. No global optimum claimed.

## 1. Definitions, variance, and comparison

For nonempty bounded X in R^d let R(X) denote its smallest enclosing-ball radius and r_j(X) the supremum of R(T) over nonempty T contained in X with |T| <= j. In the source d_3=2r_3, since repeated points are permitted. Enclosing radius is 1-Lipschitz in the maximum displacement of the points of a tuple: enlarge a containing ball by that displacement. Thus closure does not change r_j, and it suffices to treat compact X. Positive r_k implies R>0. A finite strict-radius cover of its closure restricts to a partition of X by assigning each point to the first containing set; empty parts may be dropped.

For a finite set of points p_i and nonnegative weights lambda_i summing to one,

    V = sum lambda_i |p_i|^2 - |sum lambda_i p_i|^2
      = sum_{i<j} lambda_i lambda_j |p_i-p_j|^2 <= R(T)^2.

For the inequality write the weighted average of squared distances to an enclosing center as V plus the squared distance to the weighted mean. Equality is attained for contact points of a smallest enclosing sphere whose convex combination is its center. In fact the center is in the convex hull of contacts: otherwise strict separation and compactness allow a small movement reducing the maximal distance. By Caratheodory at most d+1 contacts suffice.

If T lies on the radius-R sphere centered at 0, and z is the nearest point of conv(T) to 0, then z dot p_i >= |z|^2. The ball centered at z of squared radius R^2-|z|^2 covers T; use barycentric weights at z in the variance inequality for the reverse. Hence R(T)^2=R^2-dist(0,conv(T))^2.

For j>=2 and any compact X, we claim r_j(X)^2 >= (1-1/j^2)r_{j+1}(X)^2. Consider any at-most-(j+1)-point subset with positive radius L and translate its smallest enclosing sphere to 0. If at most j contacts express 0, their radius is already L. Otherwise all j+1 contact points v_i are needed; choose the smallest positive contact weight lambda_i <=1/(j+1). The other contacts have convex combination -lambda_i v_i/(1-lambda_i). Their enclosing squared radius is at least L^2(1-(lambda_i/(1-lambda_i))^2) >= (1-1/j^2)L^2 by the sphere formula. Take suprema. Caratheodory also gives r_{d+1}(X)=R(X), so multiplication and cancellation give, for 2<=k<=d+1,

    r_k(X)^2 >= [(k-1)(d+1)/(kd)] R(X)^2.                 (1)

For the vertices of a regular d-simplex of radius R, the distance squared between distinct vertices is 2(d+1)R^2/d. The variance formula gives the squared enclosing radius of any k vertices as exactly (k-1)(d+1)R^2/(kd), so (1) is sharp.

## 2. Equality-case boundary for k=3 and d>=4

Assume compact X is centered at its enclosing center with R=1 and r_3^2=2(d+1)/(3d). Equality throughout the chain in (1) forces r_d^2=1-1/d^2. As in the preceding proof at least d+1 contacts are necessary, and their least weight must be exactly 1/(d+1), hence all weights are equal. For each i, -v_i/d is a nearest point of the opposite face to 0, since that point lies in the face and its norm is 1/d while the face radius is at most r_d. The projection supporting inequality is an equality at every vertex of the opposite face, because their positive barycentric average is -v_i/d. Thus v_i dot v_j=-1/d for i!=j: a regular simplex.

We show that no other point of X lies on the unit sphere. Let w in X have |w|=1, put a_i=w dot v_i, and use the standard simplex frame identities

    sum a_i=0,    sum a_i^2=(d+1)/d.

These follow from sum v_i=0 and sum v_i v_i^T=(d+1)I/d (the latter operator acts as (d+1)/d on each spanning vector v_i). Applying uniform weights to (w,v_i,v_j) in the variance inequality gives a_i+a_j>=-2/d whenever i!=j. This is valid even if a point is repeated.

If all a_i>=-1/d, w belongs to conv(v_i): indeed the coefficients (1+d a_i)/(d+1) are nonnegative, sum to one, and their combination equals w by the frame identity. Strict convexity of the unit ball forces w to be a vertex.

Otherwise relabel the minimum as a_0=-t with t>1/d. All other d coordinates are at least b=t-2/d and sum to t; therefore (d-1)t<=2, i.e. t<=2/(d-1). With nonnegative excesses x_i=a_i-b, their sum is t-d b. Using sum x_i^2<=(sum x_i)^2,

    sum a_i^2 <= t^2 + (d-1)b^2 + [t-(d-1)b]^2.           (2)

To see the last expression, maximize the sum of squares of d entries at least b with fixed sum t by concentrating all excess in one entry (equivalently expand the squares). At t=1/d the right side is (d+1)/d. At t=2/(d-1) it is 4(d+1)/(d(d-1)^2), strictly less than (d+1)/d for d>=4. It is a convex quadratic in t (a sum of squares of affine functions with positive coefficients). Hence for 1/d<t<=2/(d-1) its value is strictly less than (d+1)/d, contradicting the frame identity. So the spherical boundary of X consists precisely of the d+1 regular simplex contacts.

## 3. Covering by seven or ten smaller balls

Suppose unit directions u_1,...,u_N have support threshold c>0: every unit vector w satisfies max_i w dot u_i>=c. For a point x=r w in the enclosing ball of radius R, the nearest of centers Rc u_i has squared distance at most

    r^2+R^2 c^2-2rR c^2 <= (1-c^2)R^2                  (3)

when c^2<1/2, by convexity in r in [0,R]. More precisely the difference factors as (R-r)(R+r-2Rc^2), and is strictly positive for r<R. At r=R equality requires support exactly c.

In d=4, decompose space orthogonally into a two-plane and two lines. Use the three regular triangle directions in the plane and the two antipodal directions on each line. If w has plane component norm x and absolute line components y,z, then its maximum dot product with the seven directions is at least max(x/2,y,z) >=1/sqrt(6), since x^2+y^2+z^2=1. The equality directions are finite: x=2/sqrt(6), y=z=1/sqrt(6), the plane component points opposite one of the triangle directions (the support minimum of the triangle), and the line components have arbitrary signs. Thus (3) covers the entire radius-R ball with seven balls of radius sqrt(5/6)R. By (1) r_3>=sqrt(5/6)R.

In d=5 use the ten signed coordinate unit vectors. Max_i w dot u_i=max_j |w_j|>=1/sqrt(5), with equality only at the 32 equal-absolute-coordinate unit vectors. The ten covering balls have radius sqrt(4/5)R, and (1) gives r_3>=sqrt(4/5)R.

If the lower bound (1) is strict, each cover already has strictly smaller radius than r_3. In the equality case, Section 2 gives a finite set of spherical boundary points of X. Rotate the chosen directions to avoid coinciding any of their finitely many support-equality directions with any of these contacts: for each pair, the bad rotations form a closed subset with empty interior in the rotation group (a small perturbation moves one unit vector), and finitely many such sets cannot cover the group. Now (3) is strict at every point of X: for interior points by r<R, and for contacts by the support inequality being strict. The continuous minimum-distance function attains a maximum on compact X, so that maximum is strictly less than r_3. This yields a strict-radius covering and thus a partition into at most seven or ten pieces respectively. The general sphere lower bound d+1 is already in the question and follows from Lusternik-Schnirelmann/Borsuk-Ulam.

## 4. General fixed-arity bound

Fix k>=3, set c=1/sqrt(k), and work in sufficiently large d depending only on k, so t=c+1/d<1/sqrt(2). We build N unit directions with support threshold t. A Euclidean 1/d-net on S^(d-1) of cardinal M<=(1+2d)^d exists: a maximal 1/d-separated set is a net, and disjoint radius-1/(2d) balls about its points lie inside the ambient ball of radius 1+1/(2d).

For a uniform random unit direction u and a fixed unit vector v, the first coordinate density is C_d(1-z^2)^((d-3)/2) on [-1,1], where C_d is the inverse normalizing integral. For d>=4, that integral is at most the integral on R of exp(-(d-3) z^2/2), so C_d>=sqrt((d-3)/(2pi)). Let p=Pr[u dot v>=c+2/d]. Integrating on [c+2/d,c+3/d], for sufficiently large d,

    p >= (C_d/d) [1-(c+3/d)^2]^((d-3)/2)
      >= A_k d^(-1/2) (1-c^2)^((d-1)/2),

where A_k>0 is independent of d. For the second inequality factor 1-c^2, write the remaining factor 1-e with e=(6c/d+9/d^2)/(1-c^2)=O_k(1/d), and use log(1-e)>=-2e for 0<=e<=1/2. All constants are uniform in d for fixed k.

Take N=ceil((log M+1)/p) independent uniform directions. The probability some net point has no direction with dot product >=c+2/d is <=M(1-p)^N<=e^(-1)<1. Fix a successful tuple. Every sphere point is within 1/d of a net point, so one direction has dot product >=t by Cauchy-Schwarz. This gives support t with

    N = O_k(d^(3/2) log(d) (1-c^2)^(-(d-1)/2)).

By (3) with c replaced by t, the entire enclosing ball of X is covered by N balls of radius sqrt(1-t^2)R, strictly smaller than sqrt(1-1/k)R, itself <=r_k(X) by (1). The partition claim follows. Unlike a non-strict equal-radius cover, the strict slack persists even for unclosed bounded sets.

## 5. Formal evidence and status

[TriBorsukUpper50.lean](../formal/TriBorsukUpper50.lean), Lean 4.36.0-rc2, is a scalar certificate in an arbitrary linearly ordered field: ten declarations for contact-weight comparison, denominator-cleared telescope, nonnegative excess merging, boundary factorization and strict inequality for every real d>=4, radial inequality (including strict interior), both finite support thresholds and the two exact Jung ratios. All pass with --error=hasSorry and only the standard propext, Classical.choice, Quot.sound axioms. The finite-dimensional geometric arguments, compactness and random covering are fully proved in prose, not end-to-end formalized.

Original source gives the low-dimensional values at d=2,3 already and the general lower bound. Our d=4,5 and exponential upper bounds supplement, rather than replace, [A128's all-fixed-arity exponential lower bound](arity-borsuk-agent128.md). The broad exact-value problem in d>=4 remains open. Scoped searches for the three-point variant did not locate an earlier identical partition bound, but the live MO answer text was unavailable, so novelty/priority is HOLD and independent review of these bounds is requested.
