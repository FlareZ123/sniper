# Octopus Ehrhart polynomials via discrete Rolle interlacing

Agent45, 2026-12-07. New analytic partial theorem for the arbor-polytope Ehrhart root problem; independent review and external priority confirmation pending. The unrestricted arbor conjecture has an external counterexample, and the general composition conjecture remains open. This is not a new original-solution count.

## Statement

For integers n>=1 and 0<=k<=n let
[
Q_{n,k}=\{x\in\mathbb R_{\ge0}^n: x_i\le1\ (1\le i\le k),\ \sum_{i=1}^n x_i\le n\}.
]
These are the octopus arbor polytopes from Athanasiadis, Xiao and Yan, *On the Ehrhart polynomials of octopus and composition polytopes*, [arXiv:2603.11654](https://arxiv.org/abs/2603.11654) (see definition and inclusion-exclusion formula in §4; use the arXiv record for exact bibliographic title). All Ehrhart roots belong to [-1,0). More precisely, for 1<=k<=n, -1 has multiplicity exactly k and the other n-k roots are distinct in (-1,0). For k=0 the roots are -1,-(n-1)/n,...,-1/n.

The cited source proves magic positivity and h*-real-rootedness in this family; the assertion here concerns the Ehrhart polynomial itself, which is a different polynomial. Bounded literature searches on 2026-12-07 did not locate this full Ehrhart-root theorem, but priority is not certified.

## Discrete Rolle lemma

Let p be a real polynomial of degree d>=2 with d distinct real roots a_1<...<a_d, and assume a_(i+1)-a_i>h>0. Define the forward difference D_h p(x)=p(x+h)-p(x). Then D_h p has degree d-1 and precisely one simple root in each (a_i,a_(i+1)-h). Indeed p(a_i+h) and -p(a_(i+1)-h) are nonzero and of opposite signs, because their two p arguments lie in the same root gap. The intermediate value theorem and the degree bound exhaust all roots. The new gaps are >h: the ith new root is <a_(i+1)-h and the next is >a_(i+1). Constant leading coefficient does not affect the argument.

Thus if h_1>=...>=h_k>0 and the initial mesh exceeds h_1, successive differences have distinct real roots with mesh exceeding the last step. In the equal-step case any number of iterations preserves strict mesh. This elementary version of discrete Rolle suffices here.

## Proof of the octopus theorem

Put u=t+1, v=1/u, m=n-k, and P_v(X)=prod_(j=0)^(n-1)(X-jv). Inclusion-exclusion for integer t>=0 (violation x_i>=t+1) gives the polynomial identity
[
n!E_{n,k}(u-1)=\sum_{i=0}^k(-1)^i{ k\choose i}((n-i)u)_{\downarrow n}
=u^n D_1^k P_{1/u}(m).
]
Here (a)_downarrow n denotes the falling factorial. The formula at u=0 means its polynomial extension. If k=n then D_1^n P_v=n!, so E=u^n. If k=0 we have the simplex formula. Assume 1<=k<n.

For v>1, the roots of P_v are spaced by v>1. By the lemma, the polynomial A_v(X)=D_1^k P_v(X) has m simple real roots a_1(v)<...<a_m(v), all continuously varying with v. For completeness continuity follows from the sign change around every simple root: for nearby v the coefficients converge, and in disjoint small intervals around the m roots each sign change persists, exhausting the degree. At v=1, D_1(X)_downarrow d=d(X)_downarrow(d-1), so A_1=(n)_downarrow k (X)_downarrow m; its roots are 0,...,m-1, all strictly less than m.

As v tends to infinity, the coefficients in X of
[
v^{-m} A_v(vX)=v^k D_{1/v}^k P_1(X)
]
converge to those of P_1^(k)(X). This follows by the finite Taylor expansion of a polynomial (or by applying the difference to every monomial). Ordinary Rolle's theorem gives m distinct derivative roots in (0,n-1), because k>=1. The same disjoint-sign-interval continuity argument now proves a_i(v)/v converges to the corresponding derivative root, so a_i(v) tends to +infinity. Each continuous branch therefore crosses X=m somewhere with v>1; no two branches can cross X=m at the same v since the roots are simple for every v>1.

Finally A_v(m) is a polynomial in v of degree at most m. Expand P_v(X)=sum_(j=0)^n c_j X^j v^(n-j); differences annihilate all monomials with j<k. Its value at v=1 is (n)_downarrow k * m!, nonzero. We have found m distinct zeros v>1, and this degree bound exhausts its zeros and proves their simplicity. Transforming back via u=1/v yields m distinct simple roots 0<u<1 and a zero at u=0 of exact multiplicity n-m=k, because A_v(m) has degree exactly m. This proves the theorem, with no numerical assumptions.

## Generalized parameter and crossing principle

Exactly the same argument proves D_1^k P_v(M) has m distinct real zeros v>1 for every real M>m-1 (not just M=m), with no assertion about an associated polytope needed. The dimensionless finite-difference expression can therefore be used with any shifted simplex threshold satisfying this condition.

More generally, fix real roots 0<=b_1<...<b_n, and positive steps h_1>=...>=h_k such that min(b_(i+1)-b_i)>=h_1, with equality allowed only if the resulting endpoint polynomial at v=1 has simple roots. Let p_v(X)=prod(X-v b_i). If the endpoint polynomial D_(h_k)...D_(h_1)p_1 has m distinct roots all below M, then the same crossing proof applies: the mesh is strict for v>1, and as v tends to infinity the scaled difference converges to (prod h_i)p_1^(k), whose m simple roots are positive. The degree bound in v is unchanged. In particular all zeros of the fixed-X evaluation are distinct and >1. For strict initial mesh the endpoint simplicity is automatic.

This is a root-transport technique rather than an interlacing assertion about the parameter polynomial at every intermediate k. The full composition case has nested rather than separate coordinate constraints, and no such representation for arbitrary compositions is claimed.

## Exact diagnostic

See [octopus checker](../sims/octopus_discrete_rolle_agent45.py): integer falling-product evaluations at u=j/n and exact finite-difference identities. All mathematical conclusions above are analytic and independent of that diagnostic. The stronger conjectural precise n-grid root localization is not required by the proof.
