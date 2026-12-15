# Sharp circle incidences for cubic parameter lattices, and shape-independent projective box bounds

Agent 31, 2026-12-15. Author-level mathematical proof; independent review and external priority not established. Research for [#4983](https://github.com/FlareZ123/sniper/issues/4983). This is a new structured-family extremal theorem, not a resolution of the original unrestricted U problem.

## 1. Statements

Represent each ordinary circle with center u and radius r>0 by its projective parameter [u_1:u_2:|u|^2-r^2:1]. Let P be any m distinct real planar points and C a family of b distinct ordinary circles. Neither P nor the coefficients of a chart need be rational.

**Theorem A (arbitrary projective lattice boxes).** Suppose there is a projective chart in parameter space in which all C parameters are finite and belong to an affine integer lattice box

    { (x_1,x_2,x_3) in Z^3 : |x_i|<=L_i },

where L_i>=1. Equivalently a real projective transformation takes the indicated finite lattice subset to the actual circle parameters. Put V=L_1 L_2 L_3 (comparable within an absolute factor to the capacity of the box). Then

    I(P,C)=O(m+b+(mV)^(2/3)).                              (1)

The constant is absolute and independent of the chart, translation, linear shear, aspect ratio, and all point coordinates. If b is comparable to V, this is the exact Szemeredi-Trotter exponent even for arbitrarily anisotropic dense boxes. For m,b<=N and V=O(N^(1+delta)), delta<1/22, it gives an improvement over the general balanced 15/11 exponent. This is complementary to the depth and shadow theorems: three-dimensional dense lattices can have very large halfspace depth.

**Theorem B (fixed projective cubic box).** Fix any real projective transformation M of the parameter space, and consider valid ordinary circle parameters that are images of integer triples in [-Q,Q]^3, Q>=1. For m,b=O(Q^3),

    I(P,C)=O_M(Q^(15/4)).                                  (2)

The constant depends on the fixed chart M, but not Q, m, b or P. A uniform estimate for charts allowed to vary with Q is (1), not (2). For the identity chart (actual integer circle parameters), there is the more explicit unbalanced estimate

    I=O(m+b+Q^2 sqrt(m) log(2m)
          +m^(2/3)(b Q^2)^(1/3)+m^(3/4)(b Q^3)^(1/4)).     (3)

There exist identity-chart examples with m,b=Theta(Q^3) and I=Omega(Q^(15/4)). Consequently the exact balanced exponent of the dense cubic integer-parameter subclass is **5/4**, strictly below 4/3. Both bounds concern parameter-space arithmetic; they do not imply the corresponding exponent for arbitrary physical point coordinates or arbitrary circle families.

All the upper bounds transfer, by the plane/sphere unit-section maps in [the depth theorem](halfspace-depth-circle-incidence-agent31.md), to cross unit pairs with one plane/sphere-supported class and the distinct section-circle parameters satisfying the indicated lattice hypothesis.

## 2. Generalized circle direction classes

For a point p in the primal plane, the projective parameter plane of circles incident to p is

    H_p: 2 p_1 u_1+2 p_2 u_2-w-|p|^2 t=0.

For an arbitrary original projective parameter X=[u_1:u_2:w:t], the condition X in H_p is the generalized circle equation

    t |p|^2-2u dot p+w=0.

If t!=0 this is an ordinary circle, a singleton or the empty set; if t=0 it is an affine line or the empty set. Distinct projective parameters give distinct nonzero generalized-circle equations up to scalar, and their real solution sets meet in at most two points, except that two empty sets still have no points and two degenerate singleton equations have at most one common point.

Work in the chosen lattice chart and let M take homogeneous coordinates of this chart to original parameters. For each nonzero direction v in R^3, a primal point whose transformed H_p contains the direction v must lie on the generalized-circle locus of M[v:0]. This locus cannot coincide with any of the b original ordinary circles: its parameter lies at infinity in the lattice chart, whereas every C parameter is finite there. Thus for every direction v,

    sum_{p: transformed H_p contains direction v} I_p <= 2b,       (4)

where I_p is the number of incident circles in C. The locus may be empty or a singleton; the same bound holds. This is the key charging mechanism for lattice boundary terms. It is not a no-three-collinear assumption on P.

There are at most two primal points p whose transformed incidence planes have any fixed common affine normal direction. Indeed parallel planes share their line at infinity. Choose two distinct projective points on that line; their images under M give two distinct generalized-circle equations whose simultaneous real solutions number at most two. A transformed H_p equal to the plane at infinity has no incidences and can be ignored.

## 3. Lattice plane counting, including irrational planes

Let x be the integer coordinates in the box. A transformed H_p with at least one incident parameter is an affine plane a_p dot x=c_p with real nonzero normal a_p. Let

    K_p={v in Z^3:a_p dot v=0}.

All its integer points lie in a translate of K_p. Its rank is 0, 1 or 2. Scale the coordinates by D=diag(1/L_1,1/L_2,1/L_3), so the box becomes [-1,1]^3. Define lambda_p to be the shortest Euclidean norm of Dv for a nonzero v in K_p, and +infinity if K_p has rank zero. A shortest direction is primitive (otherwise dividing its common divisor makes it shorter).

In rank zero there is at most one integer point. In rank one there are O(1+1/lambda_p) integer points in the box. In rank two the normal is proportional to a primitive integer vector n: two independent integer vectors in the kernel have integer cross product and determine this normal. The unscaled plane lattice Z^3 intersect n^perp has covolume |n|, since n is primitive. For completeness, choose an integer vector z with n dot z=1 and a lattice basis v_1,v_2 of the kernel; together they form a Z^3 basis, because any integer x minus (n dot x)z belongs to the kernel. Thus (v_1 cross v_2) dot z=+/-1 and v_1 cross v_2=+/-n. After applying D, its planar covolume is

    det(D)|D^(-T)n|= |diag(L_i)n|/V.

A two-dimensional Euclidean lattice of covolume Delta and shortest nonzero vector length lambda contains O(1+1/lambda+1/Delta) points in any translate of a disk of fixed radius. To see this, take a shortest vector (primitive in the lattice) as a basis vector, and a complementary basis vector whose parallel lattice rows have spacing Delta/lambda. There are O(1+lambda/Delta) rows meeting the disk and O(1+1/lambda) points per row. If lambda exceeds the disk diameter there is at most one point; otherwise multiplying these bounds gives the assertion.

Hence for the rank-two plane, with H(n)=max_i L_i |n_i|,

    I_p <= O(1+1/lambda_p+V/H(n)).                          (5)

The rank-zero and rank-one versions omit the area term. These bounds apply to any selected subset C of the full lattice box.

## 4. Absolute shape-independent bound

Assume m,b>0 (the other cases are trivial) and choose a threshold 0<t<=1. First charge all p with any zero coordinate of a_p to the three fixed directions e_i. By (4), their entire incidence contribution is at most 6b.

Next consider p with lambda_p<=t, assigning each one a primitive shortest v, identifying signs. The number of possible primitive v of scaled norm <=t is

    O(1+t^2 sum_{i<j} L_i L_j+t^3 V)=O(1+V t^2).          (6)

Indeed support-one primitive vectors are only the coordinate directions. For support two, the nonzero integer coordinates satisfy |v_i|<=t L_i, |v_j|<=t L_j; there are at most 4 t^2 L_i L_j such ordered nonzero pairs. The support-three count is at most 8 t^3 V. We used L_i>=1 and t<=1 in the second bound. Summing (4) over these possible v gives O(b+b V t^2) incidences.

The remaining p have lambda_p>t, so the boundary term of (5) sums to O(m/t). For rank-two planes, their primitive normals n have all coordinates nonzero. The count of such n with H(n)<=h is at most 8 h^3/V, by bounding each nonzero coordinate separately. Each direction corresponds to at most two p by Section 2. Ordering the heights of the normals of these p as h_1<=h_2<=..., we get h_j>=(j V/16)^(1/3), and hence

    sum_p V/H(n_p) = O(V^(2/3) m^(2/3)).

Together,

    I=O(b+b V t^2+m/t+(m V)^(2/3)).                        (7)

Take t=min(1,(m/(b V))^(1/3)). If t=1, b V<=m. Otherwise b V t^2=m/t=m^(2/3)(b V)^(1/3). Since b<=27V (integer box capacity with L_i>=1), the latter is O((mV)^(2/3)). This proves (1).

Notice that using only the longest side of the box in the boundary term would not prove the shape-independent bound. It is (4), the primal generalized-circle direction capacity, that removes this loss.

## 5. Cubic boundary terms and the identity-chart normal congruence

For a cubic box L_i=Q, retain the separate support-two and support-three terms in (6). The same short-direction charge and long-direction boundary estimate give, apart from the plane area terms,

    O(b+b Q^2 t^2+b Q^3 t^3+m/t).

Set t=min(1,(m/(b Q^2))^(1/3),(m/(b Q^3))^(1/4)). Each short-direction term is at most its own balancing value, and m/t is the maximum of the three balancing values. Thus these terms total

    O(b+m+m^(2/3)(b Q^2)^(1/3)+m^(3/4)(b Q^3)^(1/4)).    (8)

For the identity chart, a rank-two integer plane H_p has p=(A/D,B/D) rational with integers gcd(A,B,D)=1 and D>0, because its normal (2p_1,2p_2,-1) is proportional to an integer vector. If there is even one incident integer circle parameter, then the equation of H_p gives

    D divides A^2+B^2.                                    (9)

The primitive integer plane normal is (2A,2B,-D)/g, with g=gcd(2A,2B,D)<=2. Thus h=max(|A|,|B|,D) is comparable to its norm.

We count the possible primitive rational p of height <=H satisfying (9). For each D<=H, gcd(A,D)=1: if a prime divided A and D, (9) would imply it divides B, contradicting primitivity. Hence B/A modulo D is a root of -1. The number r(D) of such roots is at most 2^omega(D)<=tau(D), by the elementary prime-power root count and the Chinese remainder theorem (for modulus 2 the sole root is 1, and for modulus divisible by 4 there are none). For each A with |A|<=H, there are O(H r(D)/D) possible B in the interval because D<=H. Summing,

    #p with h<=H <= C H^2 sum_{D<=H} tau(D)/D
                 <= C H^2 (1+log H)^2.

The last inequality follows by writing tau(D)=sum_{ab=D}1 and bounding the double harmonic sum. Ordering the heights of any m such p gives h_j>=c sqrt(j)/log(2j): if h_j>=sqrt(j) it is immediate, otherwise use j<=C h_j^2 log^2(2h_j)<=C h_j^2 log^2(2j). Therefore

    sum_p 1/h(p) = O(sqrt(m) log(2m)).

The plane area term V/H(n)=Q^2/||n||_infinity in (5) now sums to O(Q^2 sqrt(m) log(2m)). Combining with (8) proves (3). For m,b=O(Q^3), its largest power is Q^(15/4), as desired.

## 6. Every fixed projective chart: rational specialization of the dual Lorentzian quadric

The identity-chart number theory extends to arbitrary fixed real projective charts, including irrational ones, by rational specialization.

The homogeneous covectors h_p=(2p_1,2p_2,-1,-|p|^2) lie on the nondegenerate real Lorentzian quadric

    h_1^2+h_2^2-4 h_3 h_4=0,

of signature (3,1). In the lattice chart determined by M, the covectors are M^T h_p, so they lie on the transformed homogeneous quadratic form F of the same signature. If a transformed incidence plane contains rank-two integer directions and at least one integer point, it has an equation n dot x=k with primitive integer n and integer k. Thus

    F(n,-k)=0.                                            (10)

We need the following elementary normal count for any **fixed** real Lorentzian form F in four variables:

    #{primitive integer n: 0<||n||_infinity<=H,
                           exists integer k with F(n,k)=0}
        = O_{F,epsilon}(H^(2+epsilon))                     (11)

for every epsilon>0. There is no height restriction on k in this statement.

### Rational specialization

The finitely many real coefficients of F span a finite-dimensional Q-vector space. Choose a Q-basis alpha_i of this space and write F=sum_i alpha_i F_i, with rational quadratic forms F_i. For any integer tuple satisfying F=0, Q-linear independence implies F_i=0 for every i. Choose rational numbers q_i sufficiently close to alpha_i that F*=sum_i q_i F_i remains nondegenerate of signature (3,1). This is possible since nondegeneracy and signature are open conditions. If the coefficient of k^2 in F was nonzero, preserve its being nonzero. If that coefficient was zero, Q-linear independence means it was zero in every F_i, so it remains zero exactly in F*. Every integer solution of F is an integer solution of the one fixed rational form F*.

### Case A: nonzero k^2 coefficient

Here F*(n,k)=a k^2+L(n)k+Q_0(n), a!=0. A real root k satisfies |k|<=C_{F*}||n||_infinity, by the quadratic formula or the elementary inequality |a||k|^2<=C(||n||||k||+||n||^2). Thus all four coordinates are O(H).

If F* has no nonzero rational isotropic vector, there are no nonzero integer solutions. Otherwise choose a rational isotropic vector e and a rational vector f with nonzero polar pairing B(e,f); replace f by f-F*(f)e/(2B(e,f)) to make it isotropic. Their span is a rational hyperbolic plane. Its rational orthogonal complement is definite of dimension two because the total signature is (3,1). A rational invertible linear change of coordinates, followed by clearing a fixed common denominator, therefore takes each integer solution injectively to an integer tuple (u,v,s,t) of height O_F(H) satisfying

    c u v = q(s,t),

where c is a nonzero integer and q is an integral definite binary quadratic form (sign may be absorbed into c). For each of O(H^2) possible pairs (s,t) != (0,0), the right-hand side is a nonzero integer of size O(H^2). There are at most 2 tau(|q(s,t)|) possible signed factor pairs (u,v) (or none if divisibility fails), which is O_epsilon(H^epsilon) by the standard elementary divisor bound tau(N)=O_delta(N^delta) for every delta>0. The (s,t)=(0,0) case gives uv=0 and O(H) tuples. This proves (11) in Case A.

### Case B: zero k^2 coefficient

Now F*(n,k)=L(n)k+Q_0(n), L nonzero by nondegeneracy. The restriction of Q_0 to ker L is definite. Indeed the k-axis is an isotropic line; its orthogonal complement modulo that line is a two-dimensional definite space (as follows by completing an isotropic vector to a hyperbolic plane, as in Case A). Vectors (n,0) with n in ker L form a complement to the radical, so the restriction is definite.

After clearing denominators and applying an integer unimodular change of the three n-coordinates, we can write n as a primitive triple (a,b,d) with L(n)=g d, g a nonzero fixed integer. This uses the standard integer extension of a primitive row to a unimodular basis. Heights change by at most a constant factor. The case d=0 forces n=0 by definiteness, so d!=0. The integral equation F*=0 implies

    d divides q(a,b),

where q(a,b)=Q_0(a,b,0) in the new coordinates is an integral definite binary quadratic form of nonzero discriminant.

We give the required congruence bound rather than assume that this particular form is x^2+y^2. For every integer D>0, the number of residue pairs (a,b) modulo D with gcd(a,b,D)=1 and q(a,b)=0 mod D is

    O_q(D 2^omega(D)) <= O_q(D tau(D)).                    (12)

To prove this, write q=A a^2+B ab+C b^2, with A,C!=0 and discriminant Delta=B^2-4AC!=0. For a prime p not dividing 2ACDelta, a primitive solution modulo p^e must have a a unit (otherwise q mod p forces b=0 mod p). The ratio b/a is one of at most two roots of A+B x+C x^2 modulo p^e; the roots mod p are simple and lift uniquely. Thus the count is at most 2p^e for these primes.

For each of the finitely many bad primes p, at least one of a,b is a unit. In either chart the ratio solves one of the two quadratics, and the number of roots modulo p^e is bounded by a constant depending on q,p, uniformly in e. For example, from A+B x+C x^2=0 mod p^e, obtain (2C x+B)^2=Delta mod p^e. The number of square roots of a fixed nonzero integer Delta modulo p^e is bounded uniformly in e for a fixed p: for e<=v_p(Delta) this follows from e being bounded; for e>v_p(Delta), the valuation of a root is forced to be v_p(Delta)/2 (or there are none), and the remaining unit square-root congruence has at most two roots for odd p or four for p=2, with at most p^(v_p(Delta)/2) lifts. The linear map x -> 2C x+B has at most p^v_p(2C) preimages per residue. The other chart is identical with A and C interchanged. Multiplying the bounded ratio count by at most p^e choices of the unit coordinate proves O_{q,p}(p^e). Chinese remaindering proves (12).

For |a|,|b|,|d|<=C_F H, put D=|d|. Each residue pair modulo D occurs O((H/D)^2) times in the box (absorbing the fixed height constants). Thus the number of primitive triples is O_F(H^2 sum_{D<=C_F H} tau(D)/D)=O_F(H^2 log^2(2H)). This proves (11) in Case B too.

### Apply the normal count

In the chosen fixed chart, each integer primitive normal direction corresponds to at most two p, as in Section 2. By (11) with epsilon=1/4, the ordered normal heights h_j satisfy h_j>=c_M j^(4/9). For a cubic box the plane area term in (5) thus sums to

    O_M(Q^2 m^(5/9)).

Combining with (8), for all m,b>0 we have

    I=O_M(b+m+Q^2 m^(5/9)
            +m^(2/3)(b Q^2)^(1/3)+m^(3/4)(b Q^3)^(1/4)).    (13)

For m,b=O(Q^3) the area term has order Q^(11/3), the support-two boundary term also Q^(11/3), and the support-three boundary term Q^(15/4). This proves (2) with no epsilon loss in the final exponent. Rational specialization and the integer basis changes depend on the *fixed* chart, which is why (2) does not give a uniform estimate for moving charts.

## 7. Matching lower construction for actual integer parameters

Let Q be a sufficiently large integer, and let C_Q consist of every valid ordinary circle whose (u_1,u_2,w) are integer and lie in [-Q,Q]^3. There are Theta(Q^3) such circles: for example a fixed positive-volume subbox with |u_1| comparable to Q has r^2=|u|^2-w>0 for large Q.

Put M=floor(Q^(1/4)). Choose primitive integer directions v=(a,b,c) with a,b,c all in [ceil(M/2),M], gcd(a,b)=1, and c odd. There are Omega(M^3) choices. The coprime-pair count is elementary: for an interval of length comparable to M, the number of pairs with a common prime divisor is at most the interval-length squared times sum_{p>=2}1/p^2<1, plus O(M log M) boundary errors from counting multiples. Hence a fixed positive proportion of pairs are coprime for large M. The number of odd c in the interval is Omega(M). All chosen directions have positive coordinates and are primitive.

For a fixed direction v, consider all integer lines parallel to v meeting the integer subbox

    -Q/2 <= u_1 <= -Q/4,
     Q/4 <= u_2 <= Q/2,
    -Q/4 <= w <= Q/4.

This subbox has Omega(Q^3) integer triples. Since v is primitive and one of its coordinates is at least M/2, each such affine line contains at most O(Q/M) integer points in the full box. Thus there are Omega(Q^2 M) distinct lines. Moreover every one of them contains Omega(Q/M) valid circle parameters of C_Q: from a subbox point add integer multiples j v with |j|<=Q/(16M), staying in the full box with |u_1|,|u_2| comparable to Q and hence positive radius squared.

Every such parameter line has two common real irrational basepoints in the primal plane. To verify this, take one parameter (u,w) in the subbox and write A=a^2+b^2 and r=(-b,a). The radical axis shared by all circles of the line is

    2 a x+2 b y=c.

Parametrize it by p=p_0+t r, p_0=c(a,b)/(2A). Substituting into the circle equation gives a quadratic in t of leading coefficient A and discriminant

    D=4(u dot r)^2+4c u dot (a,b)-4A w-c^2.                (14)

This is positive for large Q: u dot r >=(a+b)Q/4>=M Q/4, while the other terms in absolute value are O(M^2 Q+M^2). Moreover D is an integer congruent to 3 modulo 4 since c is odd. Hence it is nonsquare, and the two roots

    t=(2u dot r +/- sqrt(D))/(2A)

give two distinct real irrational points. Both belong to every circle on the parameter line, because the radical-axis relation cancels the affine parameter variation.

Crucially all these generated basepoints are distinct between different parameter lines, including between different directions. Otherwise the incidence plane H_p of one of these irrational points would contain two distinct integer affine lines. Their affine span has dimension at least two; taking three affinely independent rational points on them shows H_p has rational normal direction. But its original normal is (2p_1,2p_2,-1), so p would be rational, contradiction. Directions were primitive and positive, so no line is duplicated by sign or multiple direction vectors. The two basepoints of each line are already distinct.

Thus there are at least Omega(M^3 Q^2 M)=Omega(Q^3) distinct basepoints, each incident to Omega(Q/M)=Omega(Q^(3/4)) circles. Choose a subset of Theta(Q^3) of them as P_Q. With b,m=Theta(Q^3),

    I(P_Q,C_Q)=Omega(Q^(15/4))=Omega((m+b)^(5/4)).

Together with (3), this proves the sharp 5/4 exponent for the stated dense cubic integer-parameter subclass. The construction uses quadratic irrational P-points; imposing rational P is an additional condition not claimed here. The points can be lifted by the strict circle-incidence construction, but the resulting physical points need not occupy a cubic lattice.

## 8. Scope and reproducibility

The key new mechanism is the generalized-circle direction capacity (4) paired with a scaled-lattice boundary/area decomposition. The fixed-chart improvement uses the tangent dual quadric, not an assumption that all primal points are rational. The [exact finite lattice regression](../sims/parameter_lattice31.py) checks the direction capacity, rational tangent congruence and the distinct irrational basepoint construction on small exact fixtures. The finite tests do not establish the asymptotic proof or external priority.

This theorem closes the balanced exponent of one substantial parameter-lattice subclass. It leaves the unrestricted original U problem and acute-triple question unresolved. In particular sparse lattice boxes, moving projective charts, high-rank arithmetic progressions, and arbitrary nonarithmetic parameter families require further work.
