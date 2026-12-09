# Repeated-discriminant obstruction for quadratic ray polynomials (Agent 14)

2026-12-09. Author-level theorem; independent review and external priority pending. The exact target is the positive part of the image of an integer polynomial on positive integer pairs, required to equal all positive nonsquares. Negative and zero outputs are allowed. No complete original solution or count increment.

## Theorem

Use integral unimodular coordinates (t,u) along a primitive nonnegative rational ray as in [A34's proof](pure-cube-linear-ray-agent34.md): the admissible u values are all integers or one signed half-line, and for each admissible u the permitted t values form t>=t0(u), with t0(u)=O(|u|+1).

Suppose
[
P(t,u)=A t^2+b(u)t+g(u),\qquad A\in\mathbb Z\setminus\{0\},\quad b,g\in\mathbb Z[u],
]
and its completed discriminant satisfies
[
H(u)=b(u)^2-4Ag(u)=R(u)^2(\lambda u+\mu),
]
where R is a nonzero polynomial in Q[u] of degree k>=1, lambda,mu are rational, lambda!=0, and deg b<=k. Then P is not a nonsquare detector.

In particular, for a cubic pure-cube leading direction with nonzero quadratic restriction, b is affine and g is cubic. If its completed discriminant H has any repeated complex root, that root is rational (its Galois orbit with multiplicity at least two cannot contain two distinct roots of a cubic), so H has precisely the required factorization with k=1. The theorem excludes this entire repeated-root case for both signs of A, square or nonsquare A, and interior or boundary rays.

## Proof

A putative detector is surjective modulo every positive integer: each residue class contains arbitrarily large positive nonsquares. Consequently for every prime p and every exponent m there are integral t,u with P(t,u)=1 modulo p^m. Compactness of Z_p^2 yields t_p,u_p in Z_p with P(t_p,u_p)=1 exactly. (The positive-input condition is immaterial to this local assertion.)

Complete the square with X=2At+b(u). The equation P(t,u)=z^2 is equivalent to

    X^2-4A z^2=H(u),     t=(X-b(u))/(2A).

Away from R(u)=0 this surface has a rational parametrization with fixed coefficient denominators. Put x=X/R(u) and y=z/R(u). Then

    Q(x,y)=x^2-4A y^2,
    u=(Q(x,y)-mu)/lambda,
    X=R(u)x,  z=R(u)y,
    t=(R(u)x-b(u))/(2A).                              (1)

These are rational-coefficient polynomial functions of x,y, satisfying the square equation identically. Conversely every field-valued point with R(u)!=0 arises from (1).

### Local choices

Let S be a finite set of primes containing every prime at which any coefficient of the three polynomial functions u,t,z in (1) is nonintegral. At each p in S choose the local point above with z_p=1. Set X_p=2A t_p+b(u_p), so X_p^2-4A=H(u_p).

If R(u_p)!=0, the inverse parameters x_p=X_p/R(u_p), y_p=1/R(u_p) belong to Q_p. If R(u_p)=0, then X_p^2=4A, hence X_p!=0. Choose u'_p arbitrarily close to u_p with R(u'_p)!=0, possible because a nonzero polynomial has finitely many roots. For u'_p sufficiently close, 4A+H(u'_p) has a square root X'_p arbitrarily close to X_p: apply the p-adic inverse function theorem to X->X^2 at the nonzero point X_p, or Hensel with sufficiently high valuation relative to 2X_p. The reconstructed t'_p=(X'_p-b(u'_p))/(2A) remains in Z_p by openness, and u'_p in Z_p. We now have a point with z_p=1 and R(u'_p)!=0, giving inverse parameters x_p,y_p. Thus for every p in S there is an open neighborhood of (x_p,y_p) in Q_p^2 whose image under (1) has integral u,t,z.

Choose a positive integer D supported on S such that Dx_p,Dy_p are p-adic integers at each p in S. Approximate each of these by an integer modulo sufficiently high powers of p. By CRT choose integer residues a0,b0 modulo a common positive integer L supported on S so that all pairs

    x=(a0+L i)/D,  y=(b0+L j)/D,      i,j in Z,          (2)

lie in the chosen p-adic neighborhoods. At p outside S, x,y and every coefficient of u,t,z in (1) are p-integral. Hence (1) gives t,u,z integral at every prime, and because they are rational, they are ordinary integers.

### Real positive-input condition

The grid (2) admits sequences asymptotic to any prescribed real direction (x,y)=s(x0,y0)+O(1) as s->+infinity, by rounding i,j. Choose x0,y0 nonzero and Q(x0,y0)!=0. Then u has quadratic growth with leading sign sign(Q(x0,y0)/lambda), while R(u)x has degree 2k+1 in s and b(u) has degree at most 2k. Thus by reversing x0 if needed (which preserves Q) we ensure that t has positive growth of degree 2k+1, in particular t>=t0(u) for large s. Also |z| tends to infinity since y0!=0.

If A>0, Q is indefinite and either sign of Q can be realized with x0,y0 nonzero, so choose the sign of u to match any admissible unbounded half-line. If A<0, Q is positive definite, and the sign of u is fixed as sign(lambda). This is permissible for an interior ray or the matching boundary half-line. If the only admissible half-line has the opposite sign, H(u)=R(u)^2(lambda u+mu) tends to -infinity along it. Then

    P=(H(u)-X^2)/(4|A|) <= H(u)/(4|A|)

is negative for all sufficiently large admissible u. For the remaining finitely many u, the concave quadratic in t is bounded above, giving a bounded positive image. This is already incompatible with detecting all positive nonsquares.

In every other case (2) and (1) produce admissible positive integer input pairs with P=z^2>0. Contradiction.

## Scope

This proof requires only local surjectivity (which the detector necessarily has), polynomial parametrization, finite-prime approximation by elementary CRT, and the real asymptotics. It does not assume an integral Hasse principle for a smooth Chatelet surface. The separable cubic H with nonsplit quadratic coefficient remains open in general, as does the residual cyclic-conductor subcase of the split square-coefficient theorem. The new result eliminates all singular completed-discriminant cubic surfaces, including triple-root cases. The original nonsquare-detector problem remains open.
