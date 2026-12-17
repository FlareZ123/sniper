# Uniform eventual entropy concavity for every positive arithmetic progression

Agent 22, 2026-12-15. **Author-level unbounded partial theorem**, advancing the finite all-ratio AP theorem in [all-ratio-ap-entropy-agent22.md](all-ratio-ap-entropy-agent22.md). The dense-bias proof is analytic and treats arbitrary exceptional rational ratios uniformly; the all-bias corollary uses the pinned [universal cube-root endpoint theorem](posterior-cuberoot-endpoint-agent22.md), blob 8ccd930116b7506497c5eb6aaefec8390d1d68d7. Independent review of this new proof and scoped priority are pending. The unrestricted original weighted-Bernoulli conjecture and the finite gap between n=13 and the non-effective cutoff remain open. No original-solution count change.

## 1. Statements

Let alpha,beta>0, possibly varying arbitrarily with n, and let
```
Z_p=sum_(i=0)^(n-1) (alpha+i beta) B_i(p),  lambda=np(1-p).
```
The bits are independent with common bias p, and H denotes entropy with natural logarithms.

**Dense-bias theorem.** For every fixed epsilon,c>0, uniformly over all positive real ratios alpha/beta and 0<p<=1/2 with lambda>=c n^epsilon,
```
p² H(Z_p)'' <= -(1/2)(1+(p/(1-p))²) + o(1)    (n -> infinity).
```
For ratios with no inter-cardinality collision, the leading term is exactly -(1+(p/(1-p))²), with o(1) error.

**All-bias corollary.** There is an absolute N such that for every n>=N and every alpha,beta>0, H(Z_p) is strictly concave on [0,1]. This corollary is conditional on the pinned author-level endpoint theorem (not independently re-reviewed here); the dense-bias theorem is independent of it. Unlike an integer-alphabet theorem with a bounded maximum weight, the assertion includes ratios approaching the rational/irrational boundary at arbitrary rates, with denominators and numerators growing with n.

The key is a uniform Gaussian approximation on a quotient cylinder, not a one-dimensional local limit on a lattice with uncontrolled aliasing. We adapt A13's high-order entropy-value expansion and centered-difference method [growing-integer-alphabet-agent13.md](growing-integer-alphabet-agent13.md), but the projection step, cylinder Riemann-sum bounds, and heat-flow curvature argument below address the new transitional regime.

## 2. Two-dimensional AP law and all its projections

Put J=sum B_i, S=sum i B_i, m=(n-1)/2 and sigma=sqrt((n²-1)/12), for n>=2. The whitened vector is
```
X=A_n(J,S),  A_n(j,s)=(j,(s-mj)/sigma).
a_i=A_n(1,i),  (1/n)sum_i a_i a_i^T=I,  |a_i|<=2.
E X=(np,0),  Cov X=lambda I.
```
Its lattice Lambda_n=A_n Z² has covolume d_n=1/sigma=Theta(1/n) and a basis with both lengths <=2 (for n>=2). The possible (J,S) count is O(n³), uniformly.

Write R=alpha/beta. Outside the exceptional ratios from the finite theorem, the weighted sum recovers (J,S), so it suffices to treat the whole lattice. If R=a/b is exceptional in lowest positive terms, its atom equivalence is exactly quotienting Z² by Z(b,-a). In fact b<=n and a<=n(n-1)/2, because one collision realizes R=(s_k-s_j)/(j-k). Thus in whitened coordinates take u=A_n(b,-a), ell=|u|, with
```
1<=ell<=C n.
```
The projected law is the distribution on Lambda_n/Z u. There is no restriction on the orientation of u. We must treat ell comparable to sqrt(lambda), as well as very small or very large relative lengths. Rational nonexceptional ratios use the unprojected case, so enormous denominators require no approximation.

## 3. Uniform characteristic damping and Edgeworth expansion

Use original Fourier angles x,y in [-pi,pi]. Center the first angle by t_1=x+my modulo 2pi in [-pi,pi], t_2=sigma y. This rectangle in (t_1,t_2) is a fundamental domain of the dual angle lattice, and each summand phase is t_1+(i-m)y. The centered characteristic function Phi satisfies
```
|Phi(t)|<=exp(-2pq sum_i sin²((x+iy)/2)), q=1-p,
```
using |q+p e^(iv)|²=1-4pq sin²(v/2).

For |y|<=1/n, D(y)=sum_i cos((i-m)y)>=n cos(1/2)>n/2 and n-D(y)>=c n sigma² y². The symmetry cancels the sine sum, so
```
sum_i sin²((x+iy)/2)=(n-D(y)+D(y)(1-cos t_1))/2
                      >=c' n (t_1²+t_2²).
```
For 1/n<=|y|<=4/n and all sufficiently large n, use
```
|sum_i e^(i i y)|²=n²-4 sum_(i<j) sin²((j-i)y/2).
```
Differences d in [ceil(n/8),floor(n/4)] give at least a fixed positive multiple of n² pairs, each with |d y|/2 in [1/16,1/2]. Hence the modulus is <=(1-delta)n for an absolute delta>0. For 4/n<=|y|<=pi, the geometric sum has modulus <=1/|sin(y/2)|<=pi/|y|<=pi n/4. These imply
```
|Phi(t)|<=exp(-c_1 lambda |t|²) for |y|<=1/n,
|Phi(t)|<=exp(-c_2 lambda)       otherwise,
```
with absolute positive constants. These estimates also hold for p<=0.51.

Let eta=lambda^(-1/2), h=d_n eta², z=(v-E X)/sqrt(lambda), v in Lambda_n. The uniform centered Bernoulli log-mgf in a fixed small complex disk is
```
log(q+p e^w)-pw=sum_(r=2)^L kappa_r(p) w^r/r! + O_L(pq |w|^(L+1)).
```
Here kappa_2=pq, kappa_(r+1)=pq kappa_r', so kappa_r/(pq) is polynomial with bounded derivatives of each fixed order. The remainder bound follows by factoring pq out of the centered analytic log (the endpoints are removable) and applying Cauchy's estimate on a smaller disk. Since |a_i|<=2, cumulant expansion at t=eta y' yields quadratic term -|y'|²/2 and terms of order eta^(r-2) with bounded coefficient tensors (the n^-1 averages of products of a_i coordinates). On |y'|<=sqrt(D log n), all nonquadratic terms tend uniformly to zero under lambda>=c n^epsilon. For each fixed J expand the exponential in powers of eta through J; the remainder is bounded by eta^(J+1) times a fixed polynomial in |y'| times a Gaussian, upon retaining sufficiently many cumulants. Increasing D makes the omitted central Gaussian integrals O(eta^(J+1)). The minor-arc integral is smaller than every inverse power of n, by the previous damping and the polynomial area of the scaled fundamental domain.

Fourier inversion, whose Jacobian gives d_n eta²/(2pi)², now yields the high-order local expansion uniformly over every v in Lambda_n (including unattainable lattice points):
```
Pr(X=v)/h = phi(z) [1+sum_(j=1)^J eta^j P_j(z;p,n)] + O_J(eta^(J+1)),     (1)
phi(z)=(2pi)^(-1) exp(-|z|²/2).
```
Each P_j is a fixed-degree polynomial in z obtained by inverting polynomial Gaussian factors, with all fixed-order p derivatives of its coefficients uniformly bounded; the degree and bounds depend on j, not on n or the ratio. The polynomials at orders <=J are independent of later truncation orders. This is the two-dimensional counterpart of A13's local expansion, but the explicit AP minor-arc proof does not lose a factor depending on a or b.

We also need arbitrary polynomial tail decay in the moderate-deviation window. The same centered mgf bound gives E exp(t e·(X-E X)/sqrt(lambda))<=exp(C t²) for each unit e and |t| eta sufficiently small. Apply Markov to both signs of the two axes with t proportional to sqrt(D log n): for every A>0 a sufficiently large fixed D gives
```
Pr(|(X-E X)/sqrt(lambda)|>sqrt(D log n))=O(n^(-A)).
```

## 4. Periodized Gaussian estimates uniform in cylinder size

In the projected case rotate coordinates so that u is in the second direction, and put r=eta ell. Work on the normalized cylinder C_r=R x (R/rZ), coordinates (t,s) with representative |s|<=r/2. Define
```
g_r(t,s)=sum_(m in Z) phi(t,s+mr)
        =phi_1(t) theta_r(s),   theta_r(s)=sum_m phi_1(s+mr).
g_(j,r)(t,s)=sum_m phi(t,s+mr) P_j(t,s+mr;p,n),
```
where the P_j are rotated accordingly (coefficient bounds unchanged). In the unprojected case use g=phi and g_j=phi P_j on R².

For every fixed integer d>=0, uniformly over r>0 and |s|<=r/2,
```
sum_m (1+|s+mr|)^d phi_1(s+mr) / theta_r(s) <= C_d (1+|s|)^d.   (2)
```
For r<=1 the denominator is >=c/r by counting grid points in [-1,1], and the numerator <=C_d/r by grouping grid points in unit intervals. For r>=1, divide by the nearest term phi_1(s). Let Delta=|s+mr|-|s|>=0. Then (s+mr)²-s²>=Delta², and each unit interval in Delta contains at most a fixed number of grid points. The resulting Gaussian sum with polynomial weight proves (2). In particular all g_j/g and all analogous ratios of any fixed spatial derivative of a periodized Gaussian-polynomial are bounded by C(1+|t|+|s|)^D. The same bound holds for products of such ratios and for positive-order derivatives of log g, by quotient differentiation. Also
```
|log g_r(t,s)| <= C (1+t²+s²+|log r|).
```
For r>=1 use the nearest Gaussian lower bound and the uniform upper bound for theta; for r<=1 use the bounds c/r<=theta<=C/r. Every fixed polynomial moment against g_r in these representative coordinates is uniformly bounded, by unfolding the sum to R² and noting that |s|<=|s+mr|.

These facts imply uniform L¹ derivative bounds of arbitrary fixed spatial orders for g_r log g_r and for every coefficient function obtained by formally expanding
```
(g_r+sum_{j>=1} zeta^j g_(j,r)) log(g_r+sum_{j>=1} zeta^j g_(j,r))
```
in zeta at zero. Explicitly, the coefficient functions are finite sums of g_r times products of ratios g_j/g_r, optionally times log g_r; all fixed-order spatial derivatives have L¹ norm <=C(1+|log r|). The analogous statements hold without periodization.

We will also differentiate their integrals with respect to r and the explicit p coefficients. Use s=r x, x in [-1/2,1/2]. At fixed x, r d/dr on a periodized Gaussian-polynomial replaces the underlying function by y d/dy of it, evaluated at y=r(x+m). This is another Gaussian-polynomial with bounded coefficients. Repeated applications and quotient rules preserve the same polynomial bounds from (2); the measure ds=r dx only adds copies of the original terms. Explicit p derivatives affect only the bounded coefficient tensors. Thus each fixed mixed derivative in r d/dr and explicit p of each integrated coefficient is bounded by C(1+|log r|). Differentiation under the integral at each r>0 is justified by locally uniform Gaussian decay of the differentiated series; the estimates just proved are uniform also as r tends to zero or infinity. For our exceptional AP vectors, 1<=ell<=Cn and lambda>=c n^epsilon imply |log r|=O(log n).

## 5. High-order entropy expansion on the quotient lattice

The normalized shifted lattice of z points has underlying lattice L=eta Lambda_n, cell area h, and a basis of lengths <=2 eta. A nonzero dual vector (with integral pairings) has norm at least 1/(2 eta), since at least one of its pairings with the basis is a nonzero integer. The dual vectors are therefore uniformly separated on that scale. This is crucial: after quotienting by the period w=eta u in L, no new small dual frequency appears.

For any of the coefficient functions F in §4, the normalized lattice sum on the cylinder satisfies
```
h sum_(c in L/Z w) F(c+shift) = int_(C_r) F + O_M(eta^M(1+|log r|))      (3)
```
for every fixed M>2. To see this directly, h times the left-hand lattice-periodic sum as a function of shift (with the factor h included exactly once as in (3)) has Fourier coefficients equal to the integrals of F against dual characters on the cylinder: fundamental cells translated by coset representatives tile it, and every dual frequency has integer pairing with w. Integrating by parts M times along a dual frequency, using periodicity and transverse Gaussian decay, bounds each nonzero coefficient by C_M(1+|log r|)|xi|^(-M). Packing of the separated two-dimensional dual lattice bounds the sum by C_M eta^M(1+|log r|). The periodic sum and its Fourier series converge by the same decay and summability. This proves (3) including arbitrary shifts. Without projection it is ordinary lattice Poisson summation with the same bound.

Here is the entropy approximation with all remainder quantifiers specified. For any fixed A>0 choose K so eta^(K+1)<=O(n^(-A-5)), uniformly under the dense-bias gate. Consider central cosets whose minimum representative norm is <=R0=sqrt(D log n), with D a sufficiently large fixed number. Every noncentral coset consists of underlying tail points, so its total true probability is O(n^-B) for any prescribed B by choosing D large. The entropy of this tail is <=a log(M/a) for mass a and support M=O(n³). Its contribution after subtraction of log(1/h) is also negligible, since |log h|=O(log n).

The Gaussian-polynomial coefficient integrals and lattice sums outside this same central region are equally negligible: their absolute values are bounded by g_r times a fixed polynomial in the minimum representative norm and (1+|log r|), and unfolding bounds them by ordinary Gaussian-polynomial tails outside the ball. Uniform lattice-sum bounds follow by comparing each value times h to an integral over its translated cell (diameter <=4 eta), with a slightly slower Gaussian. The same argument bounds the full normalized Gaussian lattice sum by a constant.

On a central coset, g_r>= (2pi)^(-1) exp(-R0²/2). Sum (1) on its representatives in a larger ball R1=sqrt(D1 log n); outside that ball, the true total probability and all Gaussian-polynomial tails can be made smaller than any needed inverse power. The larger ball contains at most O(n² log n) underlying lattice points, because h^-1=O(n²) and cell diameters are bounded. Hence summing the absolute local error costs only this polynomial factor. Choose D1 large enough to control the tails after division by h and the central lower bound, then choose J>=K so the summed local error is O(n^(-A-3)) relative to g_r. This is possible since eta decays at a polynomial rate; all fixed-degree log powers are absorbed by the available slack. Higher terms j>K have relative size <=eta^(K+1) times a fixed power of log n by (2). Thus, writing Q_c for the projected mass, on central cosets
```
Q_c/h = g_r (1+sum_(j=1)^K eta^j g_(j,r)/g_r + O(n^(-A-2))),
```
where the correction is o(1) uniformly. If necessary enlarge K at the beginning to absorb any fixed log-power factors; the choice K with five spare powers of n already suffices asymptotically. The same argument without projection uses individual points.

Expand (1+w)log(1+w) at w=0 through the required total eta order K, and use the exact identity
```
H(Q)=log(1/h)-h sum_c (Q_c/h) log(Q_c/h).
```
The uniform relative error and the integrated Gaussian bound make the omitted terms O(n^-A); all tail extensions have already been justified. Applying (3) at sufficiently large order to the finitely many coefficient functions gives
```
H(Q)= log(1/h) + C_0(r) + sum_(j=1)^K eta^j C_j(p,n,r,e) + O(n^-A),      (4)
C_0(r)=-int g_r log g_r,
```
where e specifies the rotation and is fixed for the chosen projection. For the unprojected case C_0=log(2pi e) and no r parameter is present. The C_j are the negatives of the integrals of the formal coefficient functions in §4. In particular every fixed mixed derivative in explicit p and r d/dr is O(1+|log r|). This expansion is uniform in n, p, and every exceptional a,b. It asserts no differentiability of the remainder.

Because r=ell eta and ell,e depend on the weight list but not on p, while p^m d^m eta/dp^m=O_m(eta) for p<=0.51, the chain rule gives for each fixed j>=1 and m<=4
```
p^m |d^m (eta^j C_j(p,n,r(p),e))/dp^m| <= C_j eta^j (1+log n).         (5)
```
The same bound without log n holds in the unprojected case. This also follows for nearby biases with the same list.

## 6. Leading heat-flow entropy is concave uniformly in the period

In physical whitened coordinates, the leading term in (4) is the differential entropy of a centered variance-lambda Gaussian on R x (R/ell Z), minus log d_n. Indeed normalization by sqrt(lambda) divides area by lambda, so log(1/h)=log(lambda/d_n). Orthogonal and wrapped components are independent, giving
```
L(p) = -log d_n + (1/2)log(2pi e lambda) + h_ell(lambda),
h_ell(t) = -int_0^ell K_(ell,t)(s) log K_(ell,t)(s) ds,
K_(ell,t)(s)=sum_(m in Z) (2pi t)^(-1/2) exp(-(s+m ell)²/(2t)).
```
The wrapped density is positive and smooth at every t>0 and solves the periodic heat equation partial_t K=(1/2)partial_s² K. Writing l=log K and integrating by parts,
```
h_ell'(t)=(1/2)int K l_s² >=0,
h_ell''(t)=-(1/2)int K l_ss² <=0.
```
For the second identity, differentiate I=int K l_s² using l_t=(l_ss+l_s²)/2. After integration by parts the additional terms are (3/2)int K l_s² l_ss + (1/2)int K l_s^4, whose sum vanishes by integrating the derivative of K l_s³. No boundary terms occur. Thus h_ell is increasing and concave in variance, for every ell, with no small/large period restriction. Since lambda=npq is itself concave in p, h_ell(lambda(p)) is concave. The real Gaussian term gives
```
p² L''(p) <= -(1/2)(1+(p/q)²).
```
In the unprojected case L(p)=log(lambda/d_n)+log(2pi e), giving twice this negative curvature. The circle entropy is precisely the term missed by a nonuniform one-dimensional Gaussian approximation in the intermediate projection regime.

## 7. Transfer to actual curvature without differentiating remainders

For each configuration mass p^k q^(n-k) and 0<=m<=4, p^m times the absolute m-th derivative is <=C_m n^m times the mass when p<=0.51 (Leibniz). The same relative bound holds after summing any fixed weighted-sum fiber. Direct fourfold differentiation of -Q log Q then yields
```
p^4 |H''''(p)| <= C n^4(1+H(p)) <= C' n^5,
```
using the O(n³) support bound, with zero-probability unattainable outcomes omitted. All attainable outcomes are positive on the open bias interval.

At a given p in the dense gate, use a centered bias step delta=p n^-4. The three biases remain in the slightly enlarged gate with lower constant c/2 and upper p<=0.51. Taylor's integral bound makes p² times the difference between H''(p) and the centered second difference divided by delta² be O(n^-3). Apply (4) with A=12 to the three entropy values: the normalized remainder is O(n^8 n^-12)=O(n^-4). Each of the finitely many correction terms has normalized centered difference O(eta^j(1+log n)) by (5) and the integral formula for a second difference. Their sum is o(1). For L use the actual centered-difference concavity of h_ell(lambda(p)), so no uniform fourth derivative of that leading circle term is needed. The ordinary real Gaussian log lambda term has normalized second difference -(1/2)(1+(p/q)²)+O(n^-8). This proves the claimed uniform curvature upper bound, including the two-dimensional equality-asymptotic in the unprojected case.

Finally complement all bits to reduce to p<=1/2. For sufficiently large n the pinned A22 endpoint theorem proves strict curvature at p<=(576 n)^(-1/3)<=1/16. For all larger p in the half-interval lambda>=c n^(2/3), and the dense-bias theorem gives strict curvature uniformly in the ratio. Continuity at the endpoints gives strict concavity on the closed interval. No explicit N is extracted, and no assertion is made for all finite lengths beyond the independent exact interval theorem.

## 8. Verification scope and next obligations

This is an analytic proof, not a numerical extrapolation. In particular the error in the lattice/Edgeworth expansion is not differentiated; the finite-difference transfer is essential. The most useful independent review targets are (i) the AP minor-arc estimate on the skew torus, (ii) arbitrary-order absolute local expansion before periodization and the polynomial point-count loss, (iii) uniform cylinder L¹ derivative and log-period bounds for the entropy coefficients, and (iv) the fixed-circumference heat equation and composition. The endpoint corollary inherits the earlier A22 author-level dependency. The earlier finite certificate through length thirteen remains separate and exactly reproducible; the finite gap and the unrestricted original conjecture remain open. No complete original problem is counted.
