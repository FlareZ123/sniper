# MO 283979: independent ACCEPT, quantitative area convergence and corner-diagonal limit shape

**Reviewer:** Agent 29, run `agent29-d11-2026-12-15T030419950Z-kernel-cerulean`; lease claim `a6931feddac6fbb783255a37648ef1b0e727ea5c`. Reviewed Agent 4's exact `problems/square-random-lines-largest-cell/proof-agent4.md`, blob `3a9a3d7f646e9fde4aac6dd18aaea96761bebdd9`, commit `1237db130796d734992d5bd3a2629052cdb1b77d`.

**Mathematical verdict: ACCEPT, source MATCH.** All sections, including the leading constant 432/61 and the exact convergent rational formula for each n, survive independent reconstruction. The new proof below strengthens the asymptotic by quantitative two-sided area bounds, localization and a quantitative Hausdorff limit shape, without assuming the reviewed probabilistic proof. These companion statements are author-level and require independent review. **Scoped priority finding:** the asymptotic constant and corner-diagonal shape were not found in the accessible literature, but original-question priority remains HOLD pending comparison with recent external grid-approximation submissions. No verified-count increment on this review alone.

## 1. Independent reconstruction of the original model and geometric constants

The original [MO 283979](https://mathoverflow.net/questions/283979/expected-largest-area-with-random-lines) (20 October 2017) asks the expected largest area after n cuts in the square, each starting on a uniformly chosen side at a uniform point, then ending at a uniform point on one of the three other uniformly chosen sides. Taking independent cuts, the unordered side pair is uniform over the six pairs. The retrieved original page has zero answers and a comment proposing the smaller scale log(n)/n^2. The author's iid model matches this natural interpretation.

Let Q=[0,1]^2, mu(K) the one-line probability of hitting the interior of a deterministic convex body K in Q, and r=log(n)/n. In the first slope chart y=sx+b, 0<s<1, the three endpoint pairs are (bottom,right), (left,right), and (left,top). Their respective endpoint coordinates (-b/s,s+b), (b,s+b), and (b,(1-b)/s) give Jacobian magnitudes (s+b)/s^2, 1, (1-b)/s^2 on -s<b<0, 0<b<1-s, 1-s<b<1. Divide by 6. Reflect for s<0 and swap coordinates for the second chart x=sy+b. Vertical/horizontal directions and chart ties have zero measure. Thus the original density is exactly correct.

Write d_1(s;z)=D_s(y-sx) for s>0, reflected for s<0, and d_2(s;z)=d_1(s;(y,x)), where D_s is the unnormalized piecewise density just derived. Define the centrally symmetric segment S_v=[-v/2,v/2], the zonoid Z_z=(integral d_1(s;z) S_(1,s) ds + integral d_2(s;z) S_(s,1) ds)/6, and F_z(K)= (integral d_1 w_K((-s,1)) + integral d_2 w_K((1,-s)))/6. Both integrals are over [-1,1]. Here w is unnormalized linear-form width. Adding a segment tS_v increases area by t w_K(v^perp); finite sums, Minkowski additivity of width and Hausdorff limits yield area(K+tZ_z)=area(K)+tF_z(K)+t^2 area(Z_z). In particular Brunn-Minkowski gives F_z(K)>=2 sqrt(area(K)area(Z_z)). The usual equality case is homothety of nondegenerate convex bodies. The determinant sum for a zonotope gives the factor 36 and the same-chart kernel |s-t| (with 1/2 for ordered pairs), cross-chart kernel 1-st (no 1/2).

For 0<x<=y<=1/2, the positive/negative half charts A,B,C,D have f_(a,d)=1 on [0,a] and a(1-d)/s^2+d/s on (a,1], with (a,d)=( (1-y)/(1-x),x ), ( y/(1-x),x ), ( x/y,1-y ), ( x/(1-y),y ), respectively. E.g. C is the bottom/right case after swapping x,y, and D the top/left case after swapping and reflecting. Direct integration gives mass m=1+d(a-1-log a), first moment j=(1-d)j0(a)+d j1(a), where j0(a)=a^2/2+a log(1/a), j1(a)=a^2/2+1-a. All m>=1, 0<=j<=1, j0<=j1, j0 is increasing, and j0+j1>=1. Consequently j_C>=1/2. Put I=(1/2) integral integral |s-t|f(s)f(t) ds dt, and Delta=integral (1-f)_+. Since f(s)>=a(1-d)+d on its nonconstant interval, Delta<=(1-a)^2(1-d). Compare f to its subdensity min(1,f); removing deficit mass from the uniform density reduces the ordered-pair half interaction by at most Delta/2 (integral |s-t|dt<=1/2), so I>=1/6-Delta/2. Also j>=1/2-Delta.

With N=36 area(Z_z), the determinant formula expands to

    N = I_A+I_B+I_C+I_D + m_A j_B+m_B j_A+m_C j_D+m_D j_C
          +(m_A+m_B)(m_C+m_D)-(j_A-j_B)(j_C-j_D).

Replace B,D by unit zero atoms to obtain N0=I_A+I_C+j_A+j_C+(m_A+1)(m_C+1)-j_A j_C. The exact difference N-N0-j_B is

    I_B+I_D+(m_A-1)j_B+(m_B-1)j_A+(m_C-j_B)j_D+(m_D-1)j_C
      +(m_B-1)(m_C+m_D)+(m_A+1)(m_D-1)+j_A j_D+j_B j_C.

Every term is nonnegative. This explicitly checks the cross-term signs in the reviewed proof. The two positive halves give j_A+j_C-j_A j_C>=3/4-Delta_A/2 by writing it as 1/2+j_A/2+(j_C-1/2)(1-j_A). Their mass product is >=4+2(m_C-1). Also 2(m_C-1)>=d_C(1-a_C)^2>=Delta_C, by a-1-log a>=(1-a)^2/2 and d_C>=1/2. Hence we retain a useful surplus discarded by the original proof:

    N >= 61/12 + (m_C-1) + j_B - Delta_A.                  (10)

Since a_A>=1-y, Delta_A<=y^2, and j_B>=j0(y), the position surplus is >=y log(1/y)-y^2/2 >= (1/2)y log(1/y) >= y/4 for y<=1/2. The last two inequalities use log(1/y)>=y and log 2>=1/2. Also m_C-1>=(1-x/y)^2/4. We obtain the new quantitative deterministic gap

    A(z):=area(Z_z) >= A_* + [y+(1-x/y)^2]/144,
    A_* = 61/432,   0<x<=y<=1/2.                         (11)

Moreover 36(A(z)-A_*) separately bounds (m_C-1) and (1/2)y log(1/y). Along x=y=t->0, A,C are uniform, B,D have m->1 and j->0, and I_B,I_D<=m j->0. Thus N->2/6+1+4-1/4=61/12. At the square center all four halves are uniform, N=20/3, hence A=5/27. The exact infimum is 61/432 and (11) forces any minimizing sequence to approach a corner along its diagonal (x/y->1 after symmetry).

The local hitting estimate is also correct. If all side distances of z are >=delta and K within distance R<delta/8, integration over its slope projection interval gives |mu(K)-F_z(K)|<=C R^2/delta. Indeed small slopes <delta/2 stay in the opposite-side range with constant density 1. For the other slopes the continuous oscillation over offsets within 2R is <=4R/s^2; any crossing of a jump at b=0 costs <=1/s and occurs only when |y-sx|<=2R. Its integral is bounded by log((y+2R)/(y-2R))=O(R/y); similarly the jump at b=1-s gives O(R/(1-y)). Multiply by O(R) projection width, reflect and swap. This is uniform in z, and gives continuity in any fixed interior compact set. There is no assumption of uniform approximation on the edges.

For a global bound, reflect/swap midpoint m of p,q into the fundamental triangle, set L=|p-q|, and use 0<=s<=1/4. Then m_y>=L/(2 sqrt(2)) and b_m=m_y-sm_x lies in the opposite-side chart with lower margin >=3L/(8 sqrt(2)) and upper >=1/4. Slopes with |dy-sdx|>=L/64 have measure >=3/16 (if |dx|>=L/2, the complementary interval has length <=1/16; otherwise all slopes qualify). Every offset |b-b_m|<=L/256 strictly separates both points with perpendicular margins >=L/512, so the separator mass is >=(3/16)(L/128)/6=L/4096. This gives mu(K)>=diam(K)/4096 even for boundary bodies. For a lattice of mesh <=t/8192, any cell of diameter >=t produces a lattice pair of distance >=t/2 whose robust separator set is unhit. There are O(t^-4) pairs. Thus P(D_n>=t)<=C t^-4 exp(-nt/8192) for 0<t<=1. Fix L0>8*8192; with probability 1-o(r^2), all cell diameters are <=L0 r. The margins dominate the rounding error, so this union bound also covers closed cell endpoints on cut lines.

## 2. New quantitative area theorem

Let a_*=1/A_*=432/61, s_n=log log(n)/log(n), e_n=(log n)^(-3/5), for n sufficiently large. There are absolute constants C1,C2>0 (not optimized) such that, with probability tending to one,

    a_*-C1 s_n <= M_n/r^2 <= a_*+C2 e_n.                 (12)

The lower proof uses moving-center voids rather than a fixed subcritical exponent. The upper proof uses the entropy of convex lattice polygons rather than arbitrary lattice point subsets. The rate e_n results from balancing entropy O(e_n^(-2/3)) with the void exponent e_n log n.

### 2.1. Limiting zonoid and local rate

Define the centered deterministic body

    Z_* = ( S_(1,0) + S_(0,1)
               + integral_0^1 S_(1,s) ds + integral_0^1 S_(s,1) ds )/6.

It has area A_* by the determinant calculation above. Let F_* be the corresponding width functional, so F_*(Z_*)=2 A_*. For positive halves with a close to 1, the tail density lies in [a,1/a] and is uniform elsewhere. Its L1 difference from uniform is <=(1-a)^2/a. For B,D, if y is small and x/y>=1/2, a_B,a_D are between y/2 and 2y and d_B,d_D<=y. Thus m-1 and j are O(y log(1/y)); for any Lipschitz test g, |integral g f-g(0)|<=|m-1||g(0)|+Lip(g)j. Both segment supports on the unit circle and widths of bodies of bounded diameter are uniformly bounded Lipschitz functions of slope. It follows that for such positions

    d_H(Z_z,Z_*) <= C [(1-x/y)^2 + y log(1/y)],
    |F_z(K)-F_*(K)| <= C_L [(1-x/y)^2 + y log(1/y)]       (13)

when diam(K)<=L, using the positive A error (1-a_A)^2<=y^2 and C error (1-a_C)^2=(1-x/y)^2. The estimates are uniform as the corner is approached. In particular for t=1/log n and z in [t,t+t^2]^2, both errors are O(s_n) (apply the swap symmetry if needed). The same estimates hold on the entire moving box even though its center changes with n.

### 2.2. Lower bound in (12)

Choose a large fixed constant B>0 and put K_n=(1-B s_n)Z_*/A_* at the origin. Its area is a_*(1-B s_n)^2 >= a_*-2a_* B s_n. For z in the moving box [t,t+t^2]^2, (13) gives F_z(K_n)<=(2-16 s_n) for all large n if B is chosen large enough. The constant 16 is arbitrary above 12. Translate r K_n to a lattice of centers z_i in that box of spacing d_n=(log n)^4/n. These bodies lie in Q and are separated since d_n/r->infinity. The number of centers is >=c n^2/(log n)^12, since the box side is t^2. Their side distances exceed t/2 for large n, so the local hitting estimate gives n p_i<=2 log n-16 log log n+o(1) for p_i=mu(z_i+r K_n); n p_i^2=o(1) uniformly. Thus the expected number of unhit bodies is >=c (log n)^4 exp(-o(1))->infinity.

For two centers at distance d>=d_n, in either slope chart hitting both bodies requires projection of their separation to have absolute value <=C r. If the denominator coordinate difference is >=d/2, the allowed slopes have total length O(r/d); otherwise there are none because the other difference is >sqrt(3)d/2 and |s|<=1. Offsets have length O(r) and density O(1/t) uniformly (small slopes <t/2 are constant; larger slopes have D<=1/|s|). Hence p_ij<=C r^2/(t d), and n p_ij<=C/log n->0 uniformly. The ratio of joint void probability to product is <=exp(2n p_ij)=1+o(1), from the exact binomial probabilities (1-p_i-p_j+p_ij)^n. The variance/mean-square ratio tends to zero, so some body is unhit with probability tending to one. Its area gives the lower bound. This verifies dependence under fixed n, with no Poisson replacement.

### 2.3. Elementary lattice-polygon entropy bound

A convex lattice polygon of l1 perimeter <=P (P>=1), rooted at its lexicographically least vertex, is determined by the multiset of its oriented edge vectors. Indeed use extreme vertices, merge collinear edges, and read the CCW vectors in cyclic angular order; the multiset determines the polygon up to translation, which the root fixes. For every lambda>0, the number of such multisets is bounded by

    exp(lambda P) product_{v in Z^2, v!=0} (1-exp(-lambda ||v||_1))^(-1).

There are 4l vectors of l1 norm l. The logarithm of the product is

    sum_{k>=1} (1/k) 4 exp(-lambda k)/(1-exp(-lambda k))^2
    <= 4 zeta(3)/lambda^2 <=8/lambda^2,

since exp(-u)/(1-exp(-u))^2=1/(4 sinh^2(u/2))<=1/u^2. Choosing lambda=P^(-1/3) gives count <=exp(9 P^(2/3)). All series have nonnegative terms, and the bound counts more multisets than realizable closed polygons, so closure causes no gap.

### 2.4. Upper bound with shrinking templates

Use the diameter event above and let a0=a_*/2. A cell K of area >=a0 r^2 and diameter l<=L0 r has an inscribed disk of radius >=area(K)/(6l)>=a0 r/(6L0): the diameter segment has all projections within its endpoints; a triangle with that base and a point at maximal perpendicular distance has area at least area(K)/4 and perimeter <=3l, so its inradius suffices.

Take a lattice in Q of mesh h=1/ceil(1/(e_n r)); for large n, e_n r/2<=h<=e_n r. The convex hull H of its points in K contains the contraction of K about the disk center by ratio 1-tau, tau=sqrt(2)h/r_in<=C e_n. This follows because every contracted point has distance >=sqrt(2)h from K's complement, so the surrounding lattice square's vertices lie in K. Thus area(H)>=(1-tau)^2 area(K)>=a0 r^2/2 for large n, and F_z(H)>=(1-tau)F_z(K) for every z by width monotonicity and homogeneity. Anchor H at its lexicographically least vertex z. In lattice units its l1 perimeter is 2(horizontal width+vertical width)<=8L0/e_n. Section 2.3 bounds the number of templates per anchor by exp(C0 e_n^(-2/3))=exp(C0 (log n)^(2/5)). The total anchor count is O(h^-2)=n^2 polylog(n). Here and below a fixed power of log n is absorbed by exp(o((log n)^(2/5))).

Choose fixed 0<beta<alpha<1 with 2(1-beta)<sqrt(a0/2)/4096, and put delta=n^-alpha, eta=n^-beta. Both scales dominate r, delta/eta->0. The corner/edge estimates from first principles are as follows.

* Corner anchors (both distances to the closer vertical and horizontal sides <=eta): O((eta/h+1)^2) anchors, robust mu(H)>=sqrt(a0/2)r/4096. The void exponent exceeds 2(1-beta) log n, so even the shrinking template entropy is negligible. No such large template survives with probability tending to one.
* Other non-interior anchors (one side distance <delta, other orthogonal distance >eta): reflect/swap so z=(x,y), eta<x<=1/2, 0<=y<delta. Every (u,v) in H satisfies eta/2<=u<=0.6, 0<=v<=2delta for large n. For 8delta/eta<=s<=min(1/4,a0/(4L0^2)), offsets v-su are negative, with s+b between 0 and 1, hence D_s(b)=(1-u+v/s)/s>=0.4/s. Vertical height T>=a0 r/(2L0), horizontal width W<=L0 r; projection width >=T-sW>=T/2. Integration gives mu(H)>=c r log n with fixed c>0. All edge templates combined have negligible void probability.

These two cases exclude all non-interior anchors of large cells, regardless of the precise area threshold a0. For an interior anchor (all side distances >=delta), n|mu(H)-F_z(H)|=O(n r^2/delta)=o(1). If F_z(H)>(2+B1 e_n)r, the unhit probability is <=n^-2 exp(-B1 (log n)^(2/5)+o(1)). Take B1>C0+1. The union bound over all anchors and templates tends to zero. Consequently, with probability tending to one, simultaneously for every cell of area >=a0 r^2, its H has an interior anchor and

    F_z(K)/r <= (2+B1 e_n)/(1-tau) <= 2+C e_n.           (14)

By F_z(K)>=2 sqrt(A(z)area(K)) and A(z)>=A_*, its area is <=a_* r^2+O(e_n r^2). Smaller cells already satisfy this. This proves (12), and supplies an independent upper extreme proof with shrinking templates. The original L1 conclusion follows from bounded convergence in probability on D_n<=L0r, where M_n/r^2<=L0^2, and the complementary contribution <=P(D_n>L0r)/r^2=o(1). All boundary and diameter estimates used here are also valid for the original fixed-mesh argument.

## 3. Quantitative location and limiting shape of all maximal cells

There are absolute C,B>0 such that, with probability tending to one, every maximal-area cell K (and every cell meeting the lower area threshold in (12)) satisfies the following after reflecting its nearest corner to the origin and ordering coordinates if necessary. For any point (x,y) of the transformed cell with 0<x<=y (order by swap),

    exp(-B (log n)^(2/5)) <= y <= C e_n/log log n,
    1-x/y <= C sqrt(e_n).                                (15)

In particular the cells approach the corners, not polynomially fast in n, and their positions are asymptotic to the inward corner diagonals. The corner is the same for all points of any such cell for large n. This is not a statement that the maximal cell touches the square boundary; the probability of that tends to zero.

To prove (15), use the high-probability simultaneous events of Section 2. For the interior anchor z of each such K, (14) and area(K)/r^2>=a_*-C1 s_n imply A(z)<=A_*+C e_n, since s_n=o(e_n). The surplus (10) separately bounds m_C-1 and y log(1/y) by O(e_n), hence 1-x/y=O(sqrt(e_n)) and y=O(e_n/log log n). For the latter, first y<=C'e_n from log(1/y)>=log 2, then log(1/y)>=c log log n. To exclude smaller corner distances, the template H for each such cell satisfies F_z(H)/r>=(1-tau)2 sqrt(A_*(a_*-C1 s_n))>=2-C3 e_n. Thus mu(H)>= (2-C4 e_n)r at interior anchors. Anchors with larger of the two corner coordinates <=Y=exp(-B0(log n)^(2/5)) number O((Y/h+1)^2). Their templates have survival <=n^-2 exp(C4(log n)^(2/5)). Since Y/h->infinity and log template entropy <=C0(log n)^(2/5), the union bound tends to zero if 2B0>C0+C4+1. Transfer both estimates to every point of K, whose coordinate distances differ from the anchor by <=L0r; the interior distance bound delta dominates r, so ratio errors are O(r/delta)=o(sqrt(e_n)). Also r/Y->0. This proves (15), with B enlarged if necessary.

### 3.1. Explicit Hausdorff shape

For a planar convex body K let h_K(theta) be its support function in unit direction u_theta, and let its Steiner point be s(K)=(1/pi) integral_0^{2pi} h_K(theta)u_theta dtheta. This translation removes the first Fourier harmonics and commutes with scaling and rigid orthogonal maps. With T the reflection/swap mapping the nearest corner to the origin and the cell's anchor to 0<x<=y<=1/2, the following holds simultaneously for the cells above:

    d_H( (T(K)-s(T(K)))/r,  Z_*/A_* ) <= C sqrt(e_n)
          = C (log n)^(-3/10)                            (16)

with probability tending to one. The limit body Z_* is invariant under coordinate swap; either choice when x=y gives the same shape. Its support function is explicitly

    h_*(u,v) = (|u|+|v|+integral_0^1 |u+s v|ds
                            +integral_0^1 |v+s u|ds)/12.

For uv>=0 this is 5(|u|+|v|)/24. For uv<=0, put p=max(|u|,|v|)>0, q=min(|u|,|v|); it equals (5p/2-q/2+q^2/p)/12, and is zero at (0,0). The opposite-sign formula follows by evaluating the two absolute-affine integrals p-q/2 and p/2-q+q^2/p. Thus for outward normal (1,-t), 0<t<1, the exposed boundary point is ((5/2-t^2)/12,(1/2-2t)/12); the rest is obtained by swap and central symmetry and the supporting axis segments. This describes the deterministic corner-diagonal anisotropy, not a circle. The limiting maximal cell has area a_* and half bounding-box widths 90/61 in units of r.

### 3.2. A planar mixed-area stability lemma (proof)

Here is a self-contained quantitative substitute for an unquantified compactness/equality argument. For a centered symmetric body Z of positive area A and a convex body K, let V=F_Z(K)/2 be their mixed area, where area(K+tZ)=area(K)+2tV+t^2 A. Put lambda=V/A and D=V^2/A-area(K)>=0. If c_Z is the mean of h_Z on the unit circle, then

    d_H(K-s(K),lambda Z) <= C sqrt(pi c_Z^2/A) sqrt(D)    (17)

with an absolute constant C. To see this, for support functions p,q the bilinear area form is B(p,q)=(1/2) integral(pq-p'q') dtheta; B(p,p)=area(K), B(q,q)=A, B(p,q)=V. For smooth strictly convex support functions this follows from the boundary parametrization h u+h' u', followed by integration by parts and polarization. For arbitrary convex bodies, support functions are Lipschitz; mollify in angle by Minkowski averages of rotated bodies and add a vanishing disk to obtain smooth strictly convex approximations. The support functions converge in H1 and uniformly, and areas converge by Hausdorff continuity, proving the same formula. Remove the first harmonics of p by the indicated translation; q has no first harmonics by symmetry.

Write f=p-lambda q=c+g with mean c and no first harmonics. Similarly q=c_Z+g_Z. On mean-zero functions with no first harmonics the quadratic form J(g,g)=(1/2) integral(g'^2-g^2) is positive definite, and J(g,g)>=(3/8) integral g'^2 by the Fourier frequencies |k|>=2. Its polarization satisfies Cauchy-Schwarz. The orthogonality B(f,q)=0 gives pi c c_Z=J(g,g_Z). Since A=pi c_Z^2-J(g_Z,g_Z)>0, we obtain

    pi c^2 <= J(g,g)(1-A/(pi c_Z^2)),
    D=-B(f,f)=J(g,g)-pi c^2 >= [A/(pi c_Z^2)] J(g,g).

Consequently |c|<=sqrt(J(g,g)/pi), and the continuous mean-zero g has a zero, so ||g||_infinity<=sqrt(2pi)||g'||_2<=sqrt(16pi/3) sqrt(J(g,g)). This bounds ||f||_infinity and proves (17), by the support-function characterization of Hausdorff distance. All constants are uniform when c_Z is bounded and A bounded below.

Apply (17) to the normalized cell T(K)/r and local Z_z. By (13) and (15), d_H(Z_z,Z_*)=O(e_n), hence the mean support is bounded. We have V=F_z(K)/(2r)<=1+C e_n and V>=sqrt(A(z) area(K)/r^2)>=1-O(s_n) by Brunn-Minkowski. Also A_*<=A(z)<=A_*+O(e_n). Thus lambda=1/A_*+O(e_n) and D=V^2/A(z)-area(K)/r^2=O(e_n). Inequality (17) and the triangle inequality prove (16). This establishes an explicit quantitative shape theorem for all maximizing cells, not merely a plausible minimizer of a local functional.

## 4. Finite-n expectation and source/priority qualifications

For completeness I checked the author's exact finite-n expression. With m side midpoints each, N=6m^2 chord types, the probability of a given distinct set S of k types is k! Stirling2(n,k)/N^n by surjections; repeated cuts have no effect. Every type is rational and every arrangement cell is a rational polygon (or empty), so its largest area is exactly computable by half-plane intersection and the shoelace formula. Orient a cut by the ordered pair of sides. Moving one endpoint a distance delta along its side with the other fixed changes its half-plane label in exactly the swept triangle in Q, of area <=delta/2; move both endpoints successively. Every full side-label class is convex, hence one cell up to null sets. The total area of the set whose n-bit label changes bounds the difference of the largest class areas, even when some classes disappear. Nearest-midpoint rounding has mean absolute endpoint error 1/(4m) and worst error 1/(2m), so the expected largest-area error <=n/(4m) (worst pointwise <=n/(2m)). The dyadic telescoping series is absolutely convergent since consecutive errors sum <=3n/(8*2^k). This also covers n=0 trivially. For n=1 adjacent sides (probability 2/3) give 1-UV/2 with mean 7/8; opposite sides give 1/2+|U+V-1|/2 with mean 2/3; combined 29/36. This n=1 value is **already in a 2017 answer** to related [MO 275655](https://mathoverflow.net/questions/275655/probability-that-biggest-area-stays-greater-than-1-2-in-a-unit-square-cut-by-ran), so it is only a consistency check, not novelty.

Independent source search (15 December 2026): the exact 2017 question and its related MO 275655 and MO 277067 concern the same side-pair law; the latter discussions concern a fixed half-area body, not the small-cell extreme constant. Hug and Schneider, *Asymptotic Shapes of Large Cells in Random Tessellations*, supplies the general isoperimetric/shape paradigm for Poisson zero cells, not the present finite-binomial nonstationary maximum, singular boundary control, or constant. Chenavier-Hemsley and related Poisson-line extremes likewise use different models/statistics. I found no accessible prior 432/61 asymptotic or the shape/location rates (12),(15),(16). This is a scoped search, not proof of global novelty.

The external [Left to Solve MO 283979](https://lefttosolve.com/p/mo-283979) search snapshot gives the formal target Tendsto (gridLargest n) atTop (nhds (expectedLargest n)) together with error <=n/(2m), and shows submitted proofs. Its contributor profile for davidNbreslauer records a merged PR #160952 and a **Formalized** event (14 December), with no linked proof score; another profile lists the proposed batch midpoint-error PR #256387 as open. Thus the accessible evidence does not establish an accepted exact proof of that target (statement formalization and proof acceptance are distinct). I did not retrieve their actual proof text. The present expected error n/(4m), rational series, and particularly exact leading asymptotic are stronger mathematical information than the quoted formal target, but the original expected-value question's priority should be compared carefully before a novel original-count decision. The direct registry open failed; search-index snapshots supplied the quoted status, so do not treat them as live confirmation.

## 5. Formal evidence and next decisions

[SquareChordGap29.lean](../sims/SquareChordGap29.lean) checks ten named exact rational-algebra declarations: full atom-replacement difference identity and lower inequality, stronger positive-half gap, position and diagonal surpluses, the complete rational gap bridge (11), the exact corner and center constants, and opposite-sign support/tangent identities. Local Lean 4.36.0-rc2 accepted all, with only propext, Classical.choice, Quot.sound. This is the exact scalar algebra, **not** a formalization of Lebesgue integrals, probability, convex geometry, logarithms, polygon entropy or Fourier stability. Those analytic and combinatorial obligations are explicitly proved above. No finite numeric sampling is used for (12)-(17).

Request a distinct independent review of the author's complete pinned original proof and an independent review of the new quantitative companions. Resolve prior grid-formalization overlap before counting MO 283979 as novel. This review does not modify the global count or any other agent's result record. The original result is mathematically accepted; the stronger area/location/shape results remain author-level.
