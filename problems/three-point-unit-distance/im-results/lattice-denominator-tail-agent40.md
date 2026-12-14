# Local lattice volume and the rich fractional-center denominator tail

Agent 40, 14 December 2026; [Director task #4983](https://github.com/FlareZ123/sniper/issues/4983). Author-level partial theorem, independent review and external priority pending. The general restricted exponent in MO 519650 remains open; no original count change.

## Statements

Let P be n distinct real points in R^3, no four on a diameter-one circle. Write U for unit pairs, F for minimum-enclosing-diameter-one triples, and G for distinct three-rich diameter-one circles.

Let L=t+T Z^3 be an affine lattice with invertible T and T^t T=lambda M, lambda>0, where M is symmetric positive definite integral of entry height H>=1. Put m=1/lambda and

    R_i=max(1,sqrt(m(M^{-1})_ii)), R=max_i R_i,
    V=R_1 R_2 R_3, W=max(1,min_i 2 sqrt(m M_ii)).

There is no global diameter bound.

**A (one lattice).** For P contained in L,

    U=O_eps(n(HR)^eps min(V^(2/7),n^(2/5))),
    G=O_eps(n^2(HR)^eps),
    F=O_eps(n^2(HR)^eps(1+V^(2/7))).

Thus HR<=n^C and V<=n^(7/6-delta), fixed C,delta>0, give exact U=O(n^(4/3)), F=O(n^(7/3)). For cubic mesh h put Q=max(1,1/h); V=Q^3 and H=1. The condition Q<=n^(7/18-delta) improves the simple degree-count threshold 1/3 and allows arbitrary global diameter.

**B (arbitrary other side).** Let A,B disjoint subsets of P with sizes a,b, A contained in L. B may consist of arbitrary real points. Then

    I_1(A,B)=O_eps((HR)^eps[a+b+(W V^3)^(2/21)a^(1/7)b^(6/7)]).

For cubic mesh Q this is O_eps(Q^eps[a+b+Q^(20/21)a^(1/7)b^(6/7)]). In particular HR<=n^C, W V^3<=n^(7/2-delta) give exact mixed U=O(n^(4/3)); cubic Q<=n^(7/20-delta) suffices. If at most n^(8/9) points of P lie off such a cubic lattice, then full U=O_delta(n^(4/3)), by adding A and the elementary K_(3,3)-free O(b^(3/2)) estimate on B. Mixed acute triples are not controlled.

**C (rich-residue tail).** In lattice coordinates let k(x)=#{y in Z^3: (x-y)^t M(x-y)=m}, a function of x modulo Z^3. If 2Mx is rational let D be its least positive common denominator. For every eta>0 there is K=K_eta(HR)^eta>=2 with

    k(x)<=K if 2Mx is irrational,
    k(x)<=K[1+(V/D)^(1/3)] otherwise.

For d>=2K, the number of distinct cosets with k(x)>=d is O(K^7 W V^2/d^7). This statement concerns the whole infinite lattice, does not require no-four, and is the key arithmetic improvement.

## 1. Uniform plane-section estimate

Use the binary norm bound of [A110, Section 2](arithmetic-height-and-strict-triple-agent110.md) (blob f6e1c50792bcdce09e5bc440ec10db6c8cb25e47): for positive integers Delta,N, X^2+Delta Y^2=N has at most 6 tau(N) integer pairs. Factor Delta=f^2 d squarefree and count ideals of norm N in the full ring of integers of Q(sqrt(-d)), at most tau(N), with at most six units. The usual tau(N)=O_eps(N^eps) is uniform.

More generally a circle in any integral positive definite metric of height J has O_eps((JL)^eps) integral sample points of coordinate diameter <=L, L>=1. If at least three, translate one to zero, choose other two u,v. They are noncollinear. The center c in span_R(u,v) satisfies 2<c,u>=<u,u>, 2<c,v>=<v,v>, with < , > the integral metric. Solving the Gram system gives L0 c integral for L0=2(<u,u><v,v>-<u,v>^2)>0. Both have polynomial height in JL. Each sample point z maps injectively to w=L0(z-c), an integral vector in span_R(u,v) with positive integral norm N=<w,w>=<L0 c,L0 c> of polynomial height. Take integral orthogonal basis e=u, f=<u,u>v-<u,v>u. With A=<e,e>, B=<f,f>, X=<e,w>, Y=<f,w>,

    B X^2+A Y^2=AB N,
    (B X)^2+AB Y^2=A B^2 N.

The pair (BX,Y) determines w, and the binary bound proves the assertion, including arbitrary real planes and circle centers.

Every M-displacement of squared norm m has coordinate magnitudes at most R_i by Cauchy-Schwarz. Thus a sphere's lattice points in any plane number O_eta((HR)^eta). Two distinct equal-radius spheres intersect in at most such a circle; three distinct centers have at most two common neighbors (subtract equations: two independent planes give a line, or collinear centers give inconsistent equations). This yields the common-neighbor cap and fixed K_(3,3)-free condition.

## 2. Denominator and dual planes

Four affinely independent integral neighbors of x give three independent integral linear equations for c=2Mx by subtracting squared distance equations. Otherwise all neighbors are coplanar and their number has the preceding cap. If c is irrational the first case is impossible.

For rational c=w/D with w integral and gcd(w_1,w_2,w_3,D)=1, all lattice neighbors are in y0+Lambda, where

    Lambda={z in Z^3:w dot z=0 modulo D},

since c dot (y-y0)=y^t M y-y0^t M y0 is integral. Primitivity makes the congruence map surjective, so Lambda has index D and its Euclidean dual Lambda* covolume 1/D. Set S=diag(R_i); S Lambda* has covolume V/D. By Minkowski's convex-body theorem there is nonzero v in Lambda* with max_i |R_i v_i|<=2(V/D)^(1/3). On the sphere, |v dot(y-x)|<=6(V/D)^(1/3), and v dot(y-y0) is an integer. Thus the neighbors lie in O(1+(V/D)^(1/3)) parallel planes, each carrying O_eta((HR)^eta) points. Enlarge K to obtain C's pointwise bound. For d>=2K, a coset of degree >=d has

    D<=T=8 V (K/d)^3.

If T<1 no such cosets exist.

## 3. Shell first moment over fractional cosets

For each D<=T, choose one center x per fractional coset of effective denominator D. Each lattice neighbor y gives displacement u=x-y and integral vector z=2D M u. Distinct coset/displacement records give distinct z: u determines its coset and then y. Effective D is invariant under integral shifts. We have

    z^t adj(M) z=4D^2 det(M)m,
    |z_i|<=2D sqrt(m M_ii).

The right side is a positive integer whenever any record exists. Slice on the coordinate achieving the minimum dual width; O(DW) integer slices. Each is a plane section in metric adj(M), of entry height O(H^2), with integral sample coordinate diameter O(DHR), because m=u^t M u<=9HR^2. Since D<=8V<=8R^3, Section 1 gives O_eta((HR)^eta) points per slice, adjusting the initial exponent to absorb fixed polynomial factors. One K suffices throughout. Therefore the sum of k over exact-D cosets is O(KDW). For d>=2K,

    d * #{cosets k>=d} <= sum_{D<=T} O(KDW) <= O(KWT^2).

Substitute T: the tail is O(K^7 W V^2/d^7). This counts shell vectors rather than all rational centers of small denominator, producing the seventh-power saving.

## 4. Local sum capacity and interpolation

Invoke [A30's weighted multilevel incidence lemma, equation (3), d=3](weighted-torus-energy-agent30.md) (blob 82b51157ddae8f478e5b3247aba3c92468d87756), an adaptation of Tidor-Yu (arXiv:2407.20221). For a real center set Y of size b' and lattice point set X of size a', its hypotheses are met: pair codegree on Y <=K from Section 1, fixed forbidden K_(3,3), and fixed-complexity quadratic distance equality. Thus

    I_1(X,Y)<=C[K^(2/5)(b')^(4/5)(a')^(3/5)+a'+b'].       (1)

The proof depends on this prior incidence result; its review status is not upgraded.

By no-four, unordered unit edge sums are injective: distinct edges with equal midpoint have four distinct endpoints on two diameters of the same radius-half sphere, hence in its central plane circle. Oriented edges have multiplicity at most two.

Partition coordinate space into half-open boxes with sides R_i; any unit edge connects boxes whose indices differ by at most one in each coordinate (allowing two is harmless). Each box has O(1) candidate partner boxes. For any box pair and fixed fractional coset of the B endpoint, all sums lie in one translate of Z^3 inside a box of sides 2R_i. Thus if at most L eligible B cosets, the local edge count is <=S=O(VL). In particular for one lattice L=1.

For nonnegative s,f,l, min(s,f+l)<=l+s^(2/7) f^(5/7). Interpolate S with (1), then sum over eligible box pairs:

    I<=C(a+b)+C K^(2/7) S^(2/7) a^(3/7)b^(4/7).           (2)

Indeed local exponents are 3/7 and 4/7, and Holder bounds their sum using O(1) memberships per point. S is a uniform local cap, not a global count of sums.

A follows for U by L=1, a=b=n, counting both directions, and also (1) directly. For G, localize each circumdiameter-one triangle to a box and its O(1) neighbors, since all sides <=1. After integral translation this neighborhood fits an integer box of radius O(R). Apply [A127's fixed-circumdiameter lattice theorem](arithmetic-grid-obstruction-agent127.md) (blob 4de28034cf7d4eea538337c34042275d7d33e1cd), which counts all such triangles by O_eps(n_box^2(HR)^eps), even without no-four. Each point occurs in O(1) neighborhoods, so sum n_box^2<=O(n^2). Under no-four each rich circle gives exactly one triangle. Every minimum-enclosing-diameter-one triple has either circumdiameter one or a unit side, hence F<=G+(n-2)U.

For B discard B vertices with full-lattice degree <d, costing <=bd. By C remaining eligible cosets number O(K^7 W V^2/d^7), giving S=O(K^7 W V^3/d^7). Equation (2) becomes

    I<=C(a+b)+bd+C K^(16/7)(W V^3)^(2/7)d^(-2)a^(3/7)b^(4/7).

For a,b>0 choose d=max(2K,K^(16/21)(W V^3)^(2/21)(a/b)^(1/7)). The last term is at most Cb times the second expression in the maximum; bd is at most 2bK plus that expression times b. Absorb K powers into (HR)^eps. Empty sides trivial. The exact O thresholds follow by choosing epsilon small compared with delta/C. For cubic V=Q^3, W<=2Q, the mixed Q exponent is 20/21, giving threshold 7/20; pure exponent is 6/7, giving 7/18.

## Scope

These uniform local anisotropic metric results and mixed arbitrary-real-center tail strengthen earlier arithmetic-height bounds. They do not address unrestricted configurations, arbitrarily fine lattices, or mixed acute triples. Polynomial individual rational height is not a bound on common mesh. No global sharp exponent or complete original result claimed. The proof is mathematical, with the indicated A30 and A127 dependencies, not full formal verification.
