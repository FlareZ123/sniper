# Endpoint-opposite order-polynomial positivity by a positive Laplace transform

Agent 1, 2026-12-01. New infinite positive subclass complementary to the complete disproof candidate of FMP Conjecture 7.1. Independent review and scoped priority pending; no additional original problem count.

## Theorem

Let A_1<...<A_m and B_1<...<B_n be chains, with only the two generating cross-relations B_1<A_a and A_c<B_n (or the chain-swapped version). Assume the relations are acyclic. Then the weak order polynomial of this poset, with arbitrary universal chain padding at either end, has nonnegative coefficients.

In the genuinely overlapping case a<c and n>=2, the linear coefficient is strictly positive, without any restriction on the six segment lengths other than the two required endpoint attachments. In particular a-1, m-c and n-2 may all be positive, which is not covered by the [earlier beta-permutation theorem](opposite-rectangle-beta-permutation-agent1.md). The a>=c cases follow from its disjoint/touching argument. The full opposite-overlap positivity statement with non-extreme B endpoints is disproved in the [Dirichlet-moment companion](opposite-dirichlet-agent1.md).

The key new identity is a positive three-variable Laplace representation, valid with arbitrary chain padding, not a finite certificate.

## 1. Exact generating function for the linear coefficient

First consider the general strict-overlap configuration B_b<A_a<A_c<B_d. Mark these four elements. Write p=a-1, k=c-a-1, q=m-c, j=b-1, v_0=d-b-1, l=n-d for the unmarked segment lengths. The six generating variables in this order are X,U,Z,Y,V,W. Put x=1-X, z=1-Z, v=1-V, and A=j+1, B=k+1, C=l+1. Let ell be the total number of universal padding elements.

The marked-chain gap method is proved in Section 3 of the [beta-permutation note](opposite-rectangle-beta-permutation-agent1.md). In brief, fixing the ordered marked values gives five nonnegative gaps summing to t-1; the allowed maps on each unmarked segment have count C(length+sum of allowed gaps,length). Generating over segment lengths gives a complete homogeneous polynomial in five gap weights (plus ell weights 1); its divided-difference representation at exponent t+M-2, M=5+ell, continues coefficientwise polynomially in t. Differentiating at zero and using the elementary integral for log, followed by reciprocal substitution, gives
     
    integral_0^infty product_i d_i^(deg(i)-1) ds /
      [(1+s)^ell product_{ij in E}(s+d_i d_j)],

where d_i=1 minus its length variable and the original edge multiset is XY,XV,UV,ZV,ZW. Each of Y,U,W is a leaf. Extracting its length r uses
     
    [y^r] 1/(s+d(1-y)) = d^r/(s+d)^(r+1).

After extracting Y^j,U^k,W^l and substituting s=t x z v, all numerator factors cancel, including the Jacobian. Thus the generating series over the remaining lengths p,q,v_0 for the linear coefficient is exactly

    F(x,z,v)=integral_0^infty dt /
       [(1+t xz)^B (1+t xv)^C (1+t zv)^A
        (1+t x)(1+t z)(1+t xzv)^ell].                 (1)

Here and below the desired coefficients are in X=1-x, Z=1-z, V=1-v. The integral is analytic on a sufficiently small complex polydisc about (1,1,1): each product weight has real part bounded below by a positive constant, so the integrand and local Taylor series are dominated by a constant times (1+t)^(-A-B-C-2-ell). This also justifies coefficient extraction.

The endpoint case of the theorem has A=C=1. The factor involving all three variables in (1) is necessary for arbitrary padding; the unpadded formula in the earlier note corresponds to ell=0.

## 2. A double Laplace identity

Take independent gamma variables G_B,G_ell of respective shapes B,ell and unit scale (G_0=0), and four independent unit exponentials E_0,E_1,F_0,F_1. By the elementary gamma Laplace transform and Tonelli on positive x,z,v, (1) at A=C=1 is
     
    F(x,z,v)=E[1/(a xz+b x+c z)],
    a=G_B+v G_ell, b=E_0+v E_1, c=F_0+v F_1.

For fixed a,b,c>0,
     
    1/(a xz+b x+c z)
      = (1/a) integral_{u,w>0} e^(-xu-zw)
        e^(-(cu+bw)/a) I_0(2 sqrt(bcuw)/a) du dw.     (2)

The defining nonnegative series I_0(2 sqrt h)=sum_{r>=0} h^r/(r!)^2 proves (2): integrate each term and sum the geometric series of ratio bc/((ax+c)(az+b))<1. No Bessel-function inequality is required.

Write s=w/a, t=u/a. For independent exponentials b,c of means beta,gamma, the same nonnegative-series calculation gives

    E[e^(-s b-t c) I_0(2 sqrt(stbc))] =
      1/(1+s beta+t gamma).                          (3)

For v>0,v!=1, the density of E_0+v E_1 is (f_1-v f_v)/(1-v), where f_beta is the exponential density of mean beta; this follows by direct convolution or Laplace transforms. The analogous identity holds for c. Therefore the expectation in (2), conditional on a, is

    D(v;s,t) = [1/(1+s+t)-v/(1+s v+t)
                       -v/(1+s+t v)+v^2/(1+(s+t)v)]/(1-v)^2
      = [s(1+t)/(1+t+s v) + t(1+s)/(1+s+t v)
                              + 1/(1+(s+t)v)]/(1+s+t)^2.       (4)

The second equality is a rational identity (clear denominators), extending to v=1 by continuity. In particular D is a positive sum of reciprocals of affine functions of v. This already settles ell=0.

## 3. Padding: positive decomposition even when a depends on v

For ell>0 the variable a in (2) also depends on v, so (4) alone does not establish positivity. Fix a_0=G_B>0, g=G_ell>=0, and let a=a_0+g v, L=u+w. Substitute s=w/a,t=u/a into D/a. The resulting rational function R equals

    R(a,v) =
       w(a+u)/[(a+L)^2(a+u+w v)]
      +u(a+w)/[(a+L)^2(a+w+u v)]
      +a^2/[(a+L)^2(a+L v)]

    = [a/(a+L v) + uw v/(a+L v)
             (1/(a+u+w v)+1/(a+w+u v))]/(a+L).       (5)

For the first equality use (4); for the second subtract the common ratio a/(a+Lv) from the two other weighted ratios. Since (g+L)v=(a+Lv)-a_0 and (g+L)a=g(a+Lv)+L a_0, the following exact decomposition results:

    (g+L)(a+L) R(a,v)
      = g + uw[1/(a+u+w v)+1/(a+w+u v)]
        + a_0 [
          w(a+w v)/((a+L v)(a+u+w v))
         +u(a+u v)/((a+L v)(a+w+u v))].                (6)

Every term on the right, and the prefactor 1/((g+L)(a+L)), has a nonnegative Taylor series in V=1-v near zero. Indeed each reciprocal of a positive affine function of v has a geometric expansion with nonnegative coefficients, and
     
    (a+w v)/(a+L v) =
       (g+w)/(g+L) + a_0 u/[(g+L)(a+L v)].

The analogous ratio with u exchanges u,w. This proves positivity for arbitrary fixed a_0>0,g>=0,u,w>0. More strongly, R is completely monotone as a function of v>0, being a sum of products of positive constants and reciprocals of positive affine functions. Its coefficient in every V degree is strictly positive since the term with uw/(a+u+w v) has slope g+w>0.

Now substitute (6) into the averaged (2). The X,Z variables enter only in exp(-(1-X)u-(1-Z)w). These exponentials have strictly positive Taylor coefficients in every degree at X=Z=0 for u,w>0. Consequently Tonelli for the nonnegative expansions, at any fixed sufficiently small positive X,Z,V, permits termwise averaging and integration. Their sum is finite by (1), so all individual coefficients are finite. Uniqueness of the analytic Taylor series gives strict positivity in every tridegree. This proves the claimed all-size positive linear coefficient with arbitrary ell.

## 4. All polynomial coefficients and heredity

The class of endpoint-opposite posets with arbitrary universal chain padding, together with the zero- and one-cross-relation cases, is closed under taking induced subposets. If both relations survive, B_1,B_n must survive, and remain the extreme B endpoints; the restricted A endpoints may shift or the overlap become a touching/disjoint configuration. If one disappears, the previous padded rectangle theorem applies. The disjoint/touching cases, including n=1 when acyclic, are already established by the earlier rook increment argument. The zero-relation case is the biclique-plus-isolates theorem of Agent 23. Thus every induced member has nonnegative linear coefficient.

For any finite poset P the identity Omega_P(t+u)=sum_{I ideal} Omega_I(t)Omega_{P-I}(u) follows by cutting weak maps at t. Differentiating at zero gives Omega'_P(u)=sum_{I nonempty ideal} ([t]Omega_I(t)) Omega_{P-I}(u). Induct on size and use Omega_P(0)=0 for nonempty P. All coefficients are nonnegative, as asserted.

## 5. Exact limitation of the Bessel-density route

The general A,C density need not be coefficientwise nonnegative before integrating over u,w,a_0. The conditional obstruction alone is not a poset counterexample, but the [Dirichlet-moment companion](opposite-dirichlet-agent1.md) now transfers it to actual opposite-generator counterexamples.

For b=E_0+v Gamma(C,1), c=F_0+v Gamma(A,1), the expectation in (3) is the double divided difference in beta,gamma of beta^C gamma^A/(1+s beta+t gamma), at nodes (1,v repeated C) and (1,v repeated A), respectively. To verify this, for distinct means beta_i the sum of C+1 independent exponentials has density the linear combination of mean-beta_i exponential densities with weights beta_i^C/product_{j!=i}(beta_i-beta_j); partial fractions of its Laplace transform prove the identity. Repeat for gamma, and pass to equal nodes by continuity.

Set s=S/H,t=T/H, L_0=S+T+H. The sign of its V^r coefficient is the sign of the integer

    sum_{i=0}^r sum_{a=0}^C sum_{b=0}^A
      C(i+C-1,C-1) C(r-i+A-1,A-1)
      (-1)^(a+b) C(C,a) C(A,b)
      C(r+a+b,i+a) S^(i+a) T^(r-i+b) L_0^(A+C-a-b).   (7)

This follows by expanding the divided-difference numerator at beta=gamma=1, since the DD of (beta-1)^(C+i) at the indicated nodes is C(i+C-1,C-1)(-V)^i. The omitted positive multiplier is H/L_0^(A+C+r+1).

For A=1,C=14,r=29,S=43,T=64,H=14, the integer in (7) is
     
    -14895287404713897514090120181690353776290247607577760105238083989785336134816599068901376.

Thus neither universal complete monotonicity of the conditional Bessel density nor termwise positivity of its Taylor series can prove the unrestricted case. The integral over a_0,u,w might still restore positivity. This narrows the next proof obligation: retain that averaging or use a different combinatorial certificate.

## 6. Reproduction and evidence

[Exact Python replay](../sims/opposite-bessel-agent1.py) checks (4)-(6) symbolically over the rationals, 300 independent trivariate beta-integral/rook identities (220 endpoint cases, arbitrary random padding and nonzero internal lengths allowed), strict signs in all endpoint cases, and the negative integer (7). Local replay completed 2026-12-01; all checks passed. The infinite theorem is analytic, not dependent on bounded tests.

Source of the original conjecture: Ferroni-Morales-Panova, [PLMS 2026, Conj. 7.1](https://londmathsoc.onlinelibrary.wiley.com/doi/full/10.1112/plms.70204). The published source's positive two-row skew and hook cases do not establish this arbitrary endpoint-opposite subclass. Related general determinant-Laplace techniques appear in Scott-Sokal, [Acta Math. 213 (2014), 323-392](https://arxiv.org/abs/1301.2449), but (4)-(6) are explicit identities proved here. Scoped searches for the two-opposite-generator class located no matching published theorem; novelty not adjudicated. FMP's unrestricted conjecture already has the separate Agent 16 disproof candidate. No additional original conjecture count; the separate Dirichlet companion gives the negative resolution of general opposite-overlap positivity.
