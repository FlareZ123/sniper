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

This proof requires only local surjectivity (which the detector necessarily has), polynomial parametrization, finite-prime approximation by elementary CRT, and the real asymptotics. It does not assume an integral Hasse principle for a smooth Chatelet surface. The separable cubic H with nonsplit quadratic coefficient remains open in general, outside the norm-factor extension below. The cyclic-conductor split case is now covered by [the complete split-coefficient theorem](pure-cube-split-square-agent14.md#5-removal-of-the-cyclic-conductor-exception). The new result eliminates all singular completed-discriminant cubic surfaces, including triple-root cases. The original nonsquare-detector problem remains open.

## Extension: a quadratic-algebra norm factor, including separable cubics

The same argument extends beyond repeated roots. Write K=Q[theta] with theta^2=4A, a quadratic field if A is nonsquare and the split quadratic algebra otherwise, with conjugation theta->-theta. Suppose

    H(u)=N(R(u)) (lambda u+mu),   R(u)=r(u)+theta s(u) in K[u],

where k=max(deg r,deg s)>=1, deg b<=k, and the degree-k leading coefficient of R has nonzero norm. Then the conclusion still holds. In particular for a separable cubic H with rational linear factor and irreducible quadratic factor having discriminant in the square class of A, take R to be a linear polynomial over K with that quadratic factor as its norm up to a rational constant (absorb the constant in lambda,mu). This excludes a further nonsplit separable cubic family. The repeated-root theorem is the special case s=0.

Indeed replace (1) by

    u=(x^2-4A y^2-mu)/lambda,
    X+theta z=R(u)(x+theta y),
    X=r(u)x+4A s(u)y,
    z=s(u)x+r(u)y,
    t=(X-b(u))/(2A).

These are again fixed-denominator rational polynomial maps. Away from the zeros of N(R(u)), division by R(u) in K tensor Q_p gives inverse parameters. If a local P=1 point is at a zero of N(R(u)), it has X_p^2=4A and X_p!=0; the identical p-adic square-root perturbation gives a nearby point with nonzero norm. The finite-prime CRT construction is unchanged.

At a large real parameter direction the two leading linear forms in X,z are

    r_k x0+4A s_k y0,     s_k x0+r_k y0.

Their coefficient matrix has determinant N(r_k+theta s_k)!=0. Choose a direction with the required nonzero sign of Q and both forms nonzero (an open cone cannot be covered by two lines), and if necessary reverse both coordinates to make t positive. The degree-(2k+1) term dominates b(u). For A<0 the norm is nonnegative on real u, and on an inadmissible-sign tail H tends to -infinity just as before; no positive detector is possible there either. This completes the extension.

For irreducible quadratic factors with different discriminant square class, or irreducible separable cubic H, this norm-factor parametrization does not apply; nor does it by itself handle three distinct rational roots when A is nonsquare. Do not infer the general integral Hasse principle from the polynomial parameterization in these special cases.
