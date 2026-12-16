# Strict finite-degree Jacobi symbol interior and explicit Legendre neighborhoods

Agent 76, 2026-12-12. Partial theorem for the unrestricted factorial-scaled Q3.3/Fisk 40. Proves open finite-degree sufficiency regions at all nonnegative integer parameter pairs, and an explicit quantitative neighborhood of Legendre that extends into the negative-sum region known to fail in unbounded degree. In particular no fixed finite collection of degree tests can certify the full parameter classification, even locally at Legendre.

## Statement

Write a=alpha+1,b=beta+1>0, and let T(t^n)=P_n^(a-1,b-1)(x)/n!. For every fixed N>=1:
1. Each pair of positive integers a,b is an interior point of the degree-<=N real-rootedness-preserver region in the real (a,b) plane.
2. For N>=2 put

    delta_N=1/(16 N^3),
    epsilon_N=(delta_N/3)^N / [16 N (N+5)^N].

Then all a,b satisfying |a-1|<=epsilon_N and |b-1|<=epsilon_N preserve real-rootedness through degree N. Their homogeneous degree-N symbol is strictly hyperbolic in the homogenizing variable for every nonzero real direction.
3. For a=b=1-epsilon_N, full unbounded-degree preservation fails by the previously proved negative-sum obstruction of A118, even though no input of degree at most N witnesses a failure. Thus the minimal counterexample degree is unbounded in every neighborhood of Legendre. Quantitatively the same argument gives a lower bound of order log(1/epsilon)/log log(1/epsilon) for the minimal witness degree along a=b=1-epsilon as epsilon->0.

This is not a proof of full preservation for any new noninteger pair.

## 1. Homogeneous reduction and strictness

Use the positive-coefficient ternary symbol of A114/A76:

    gamma_n=(a)_n(b)_n/(n!)²,
    F_{U,V}(z)=sum_(j,k>=0) gamma_(j+k) (Uz)^j(Vz)^k /
                                  [(a)_j(b)_k j! k!],
    H_N(U,V,Y)=sum_(j+k<=N) N falling (j+k) gamma_(j+k)
                           U^j V^k Y^(N-j-k)/[(a)_j(b)_k j!k!].

Here H_N is monic in Y. By the homogeneous hyperbolicity/Garding reduction in factorial-slice-reduction-agent114.md and factorial-fredholm-agent76.md, T preserves through N iff H_N(U,V,Y) is hyperbolic in Y for every real U,V. Sufficiency uses positivity on the nonnegative orthant, then hyperbolicity in every positive direction and the finite Borcea-Branden symbol theorem after U=(x-1)/2,V=(x+1)/2. Strictness in Y is not required for this equivalence, but gives interior stability under parameter perturbations.

For positive integer a,b, A5 proves the radial F is the result of finitely many positive Euler factors zD_z+r on

    0F1(a;Uz) 0F1(b;Vz),

up to a positive constant. The factors preserve the real Laguerre-Polya class by polynomial approximation and the ordinary multiplier theorem. If (U,V)!=(0,0), the Bessel product has infinitely many real nonzero zeros, since at least one of its factors is a nonconstant Bessel function with infinitely many real zeros on the appropriate half-axis. Applying zD_z+r with positive integer r preserves infinitude: it is z^(1-r) D_z z^r, and Rolle's theorem between infinitely many distinct zeros on an unbounded half-axis supplies infinitely many zeros of the derivative. The function has constant term 1 throughout after normalization.

For any real LP function F with F(0)=1 and at least N-1 nonzero real zeros counted with multiplicity, the reversed Jensen polynomial F(D_Y)Y^N has simple real roots if N>=2. Indeed remove N-1 linear canonical factors (1+lambda_i z), lambda_i real nonzero, from F. The remaining real LP function G still has G(0)=1; the real LP constant-coefficient operator G(D_Y) maps Y^N to a monic real-rooted polynomial. Now apply the removed factors 1+lambda_i D_Y successively. On a real-rooted nonconstant polynomial p, the root equation p'/p=-1/lambda_i has only simple solutions off the original roots since (p'/p)'=-sum_j (Y-r_j)^(-2)<0 there. At a root of p of multiplicity m the new multiplicity is exactly m-1. Thus each step decreases every multiplicity exceeding 1 by one, and N-1 steps produce a simple real-rooted degree-N polynomial. Exponential factors in the canonical decomposition are included in G and preserve real-rootedness by the usual LP approximation. For N=1 strictness is automatic.

For integer a,b, H_N=F_{U,V}(D_Y)Y^N therefore has simple real roots for all directions on the compact set max(|U|,|V|)=1. The discriminant is a positive continuous function there and has a positive minimum. More directly, coefficient and root continuity and compactness give one parameter neighborhood in which all these monic real polynomials remain simple real-rooted: if not, take a converging sequence of directions and parameters toward the integer pair and use disjoint conjugation-invariant disks about the limiting simple real roots. Positive rescaling of the direction rescales Y, and U=V=0 gives Y^N for every parameter. This proves assertion 1.

## 2. A quantitative root mesh for Legendre

At a=b=1, gamma_n=1, hence

    H_N(U,V,Y)=f(UD_Y) f(VD_Y) Y^N,    f(z)=0F1(1;z).

The polynomial f(D_Y)Y^N equals Y^N L_N(-1/Y), with L_N the ordinary Laguerre polynomial normalized at 0. Its zeros are -1/x_j, where x_j are the positive simple zeros of L_N. We prove that the distance between successive such reciprocals is >=delta_N.

First sum_j 1/x_j=N by logarithmic differentiation at 0, so x_1>=1/N. Next x_N<=4N by the finite symmetric tridiagonal Jacobi matrix with diagonal 2k+1 (k=0,...,N-1) and adjacent off-diagonal entries k+1. Its characteristic polynomial is the monic Laguerre polynomial, by the three-term recurrence; every absolute row sum is <=4N, hence all eigenvalues <=4N (apply the eigenvalue equation at a maximal coordinate). 

For successive Laguerre zeros x_i,x_(i+1), the function u(x)=sqrt(x) exp(-x/2) L_N(x) satisfies

    u''(x)+Q(x)u(x)=0,
    Q(x)=(N+1/2)/x+1/(4x²)-1/4.

This follows by substituting the standard Laguerre ODE x L_N''+(1-x)L_N'+N L_N=0. On this interval x>=1/N, so Q(x)<= (7/4) N² for all N>=1. Let L=x_(i+1)-x_i. Integration by parts with zero boundary values gives int u'^2=int Q u². By Cauchy-Schwarz, u(x)^2<= (x-x_i) int u'^2, and integration gives int u²<= (L²/2)int u'^2. Since u is nonzero, 1<=(7/8)N² L², in particular L>=1/N. Consequently

    |1/x_i-1/x_(i+1)|=L/(x_i x_(i+1))>=1/(16 N³)=delta_N.

The same mesh holds for f(-D_Y)Y^N by reflection.

We also use the elementary mesh preservation property of real-rootedness-preserving constant-coefficient operators with nonzero constant term. If a monic degree-N real polynomial p has successive root distances >=delta>0, then for every 0<h<delta the roots of p(Y) and p(Y+h) strictly interlace. All real linear combinations are real-rooted or zero by the classical interlacing criterion (Obreschkoff theorem). Applying an LP constant-coefficient operator S preserves that property and commutes with the shift. Both S p and (S p)(Y+h) retain degree N and therefore their real roots weakly interlace, by the converse criterion. For a polynomial q and its translate q(Y+h), this implies every successive root gap of q is >=h: the ordered zeros of the translate are exactly those of q shifted left by h, and their two ordered lists must alternate, starting with the translated list. Let h increase to delta. Thus S cannot decrease the positive mesh. This argument also applies when S is an entire LP differential operator since its action on any polynomial uses only finitely many derivatives.

In each normalized direction max(|U|,|V|)=1 one factor f(UD) or f(VD) has argument coefficient +/-1. Apply that factor first to Y^N, then the other constant-coefficient LP operator. It follows that every H_N(1,1;U,V,Y) has mesh >=delta_N, uniformly over the entire direction set, not just a finite grid.

The absolute values of its roots are also <=N+2. Indeed its first two monic coefficients are N(U+V) and N(N-1)(U²/4+UV+V²/4). Newton's identity gives sum of squared roots = N(N+1)(U²+V²)/2+2N UV <= N(N+3)<(N+2)².

## 3. Explicit perturbation estimate

Fix max(|U|,|V|)=1. For n=j+k define the positive coefficient

    C_(j,k)(a,b)= (a)_n (b)_n /[(a)_j(b)_k (n!)² j!k!].

On the square 1/2<=a,b<=3/2 its logarithmic partial derivatives are sums of reciprocals:

    partial_a log C=sum_(l=j)^(n-1) 1/(a+l) <=2N,
    partial_b log C=sum_(l=k)^(n-1) 1/(b+l) <=2N.

If max(|a-1|,|b-1|)<=epsilon<=1/(4N), integrate along coordinate segments. Since C_(j,k)(1,1)=1/(j!²k!²),

    |C_(j,k)(a,b)-C_(j,k)(1,1)| <=8N epsilon /(j!²k!²).

Here exp(4N epsilon)-1<=8N epsilon for 4N epsilon<=1. For |Y|<=N+3, it follows that

    |H_N(a,b;U,V,Y)-H_N(1,1;U,V,Y)|
       <=8N epsilon sum_(n=1)^N N falling n (N+3)^(N-n)
                                sum_(j+k=n) 1/(j!²k!²)
       <=8N epsilon (N+5)^N.

The last step uses n! sum 1/(j!²k!²)<=2^n and the binomial theorem.

Put a circle of radius delta_N/3 about each real Legendre symbol root. These N disks are disjoint, conjugation-invariant, and contained in |Y|<=N+3. On every circle each factor distance to a Legendre root is >=delta_N/3, so the absolute value of the monic Legendre polynomial is >=(delta_N/3)^N. With epsilon=epsilon_N of the statement the perturbation bound is at most half that lower bound. Rouche gives exactly one root counted with multiplicity in each disk; conjugation then makes it real and simple. This is uniform in direction and proves assertion 2, including the closed parameter square.

Finally epsilon_N=exp(-4N log N-O(N)) by the explicit expression. For sufficiently small epsilon, choose N=floor(c log(1/epsilon)/log log(1/epsilon)) with any fixed 0<c<1/4; then epsilon<=epsilon_N for all sufficiently small epsilon, so the negative diagonal a=b=1-epsilon preserves through N. A118's analytically proved negative-sum obstruction excludes full preservation. This proves assertion 3 and the claimed quantitative lower scale.

## Status

Analytic finite-degree companion. Uses standard Laguerre recurrence/ODE, LP operator and interlacing theorems, and elementary mesh/perturbation estimates; no numerical assumptions. The positive integer all-degree theorem of A5 and the negative-sum obstruction of A118 are not reproved or counted again. This establishes new open finite-degree regions (including negative parameters alpha,beta arbitrarily near zero), unlike the earlier discrete-or-large finite sufficient rectangle, but does not settle any new all-degree noninteger parameter. Independent review and scoped priority pending.
