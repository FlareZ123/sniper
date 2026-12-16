# A rank obstruction to noncanonical Yoshiara cube extensions

Agent43, 2026-12-04, Director issue #3194. New author-level companion to Agent6's [exact closure criterion](yoshiara-cycle-spectrum-agent6.md), [nine universal extensions](yoshiara-nine-extensions-agent6.md), and [projective symmetry](yoshiara-projective-symmetry-agent6.md). No new original-problem count. Independent review and external priority pending.

## Statement

Let F=GF(2^e), A=2^h, B=2^m, gcd(m,e)=gcd(h,e)=1, and K=GF(2^r), r=gcd(m-h,e). Let sigma denote the common restrictions of the A- and B-power maps to K; its fixed field is GF(2). Define f(t)=t^((A-1)/(B-1)) with the exponent computed modulo 2^e-1, and let S be the normalized Q3 closure set. Thus f fixes precisely K, preserves all subfields, is multiplicative, and f(t)^(B-1)=t^(A-1). For s not 0,1 the exact closure criterion is

    a(s)=(f(s)+f(1+s))/(f(s)(1+f(1+s))) in K.

Every a(s) for s in S is in K minus {0,1}; a(1/s)=1/a(s). Let t be genuine, i.e. t in S minus K, and put x=f(t), lambda=t^(A-1)=x^(B-1), d=1/a(t). Define the six-coordinate list in K(t)

    V(t)=(lambda*t*x, t, x, 1/lambda, t*x, 1)

and let rho_J(t) be the dimension of its linear span over any subfield K <= J <= K(t). Define also the compressed rank

    kappa(t)=dim_K span{lambda*t*x, 1/lambda, t*x, 1}.

**Theorem.**

1. Always rho_J(t)<=5, kappa(t)<=4 and rho_K(t)<=kappa(t)+1. If kappa(t)=4, then for every u in K*,
   
       u/t in S  iff  u in {1,d}.

   Consequently S intersects the multiplicative coset K*t in exactly {t,a(t)t}. In particular the normalized Q3 with slopes 0,1,t has exactly ONE fourth slope in K (namely d), and exactly one additional genuine fourth slope on K*t (namely a(t)t). Both are canonical Q4 extensions. This is stronger than the nine-extension lower bound in these two directions, but does not yet exclude extra fourth slopes outside these sets.

2. More generally, suppose u is nonzero and distinct from t, with u/t in S, and put J=K(t) intersect K(u). If rho_J(t)=5, then u in {1,d}. In particular two genuine closures t,u which even pass the first mixed-triple condition u/t in S must satisfy rho_J(t)<=4 and rho_J(u)<=4. This excludes cross-field compatibility whenever either rank is five over the intersection. In particular a rank-five t of prime relative degree p>=5 can have a genuine neighbor only of relative degree divisible by p.

3. The ranks rho_J are invariant under inversion, translation by 1 of a closure, nonzero K-scaling, and Frobenius (when comparing the corresponding fields, with the usual fixed J). Thus the rank-five condition propagates throughout every canonical projective/Frobenius component. It also excludes all additional fourth slopes on 1+K*(1+t), by applying part 1 to t+1: the only additional closure there is (1+a(t)t)/(1+a(t)).

4. Exact coefficient-field ranks of all five previously certified genuine branches (2,8) at degree 21 and (3,7) at degrees 40,122,136,884 are (rho,kappa)=(5,4). The rank certificates need only one witness per component. The ambient GF16 extension of the degree-122 branch preserves the GF4 rank by linear disjointness. This is a new rank mechanism, not a repeat of the existing exact nine-extension censuses.

## Proof of the mixed-triple identity and rank bounds

Let u be nonzero, u!=t, w=f(u), mu=u^(A-1)=w^(B-1), and suppose c=a(u/t) belongs to K minus {0,1}. The scalar criterion gives, by multiplicativity,

    f(t+u)=(1+c)xw/(x+c w).

The denominator is nonzero by the scalar equation. Taking (B-1)st powers and using f(t+u)^(B-1)=(t+u)^(A-1) gives

    (1+c)(lambda*t+mu*u)(lambda*x+c^sigma*mu*w)
      =(1+c^sigma)*lambda*mu*(t+u)(x+c*w).

Divide by lambda*mu and collect terms in characteristic two. The result is the exact relation V(t) dot R(u,c)=0, where

    R(u,c) = (
      (1+c)/mu,
      (c+c^sigma)*w,
      (c+c^sigma)*u,
      (1+c)*c^sigma*mu*u*w,
      1+c^sigma,
      (1+c^sigma)*c*u*w
    ).

All displayed coefficients are nonzero: c+c^sigma!=0 since the sigma-fixed field is GF2. Setting u=1 is permitted since 1/t in S, with scalar d=1/a(t). Thus R(1,d) is a nonzero relation with coefficients in K. Its second and third coefficients agree and are nonzero, so t+x lies in the span of the other four coordinates of V. This establishes all the rank bounds, including rho_K<=kappa+1.

## Subfield rigidity at compressed rank four

Now let u in K*, so w=u and mu=u^sigma/u. The above relation is a relation on the five-element list (lambda*t*x,t+x,1/lambda,t*x,1). Its span has dimension kappa=4, so the nullspace over K is one-dimensional. The coefficient vector must be proportional to the vector from u=1,c=d.

Normalize both by their coefficient of t*x, namely 1+c^sigma or 1+d^sigma. Comparison of the final and first coordinates gives

    c*u^2=d,
    (1+c)/(mu*(1+c^sigma))=(1+d)/(1+d^sigma).

Let H=u+d/u. Because c!=1, H is nonzero. After substituting c=d/u^2 and mu=u^sigma/u, the left side of the second identity is exactly H/H^sigma. Hence H/(1+d) is sigma-fixed and nonzero, so equals 1. Consequently

    u^2+(1+d)u+d=(u+1)(u+d)=0.

This proves necessity. Conversely u=1 works by inversion; u=d works since a(t)t is a canonical genuine closure, so d/t=1/(a(t)t) is also in S. The coset statement follows from inversion and the substitution v=t/u.

A genuine fourth slope in K must in particular satisfy u/t in S. Only d survives (u=1 is already in the star); its actual Q4 reconstruction is the known canonical extension. A fourth slope on K*t must itself lie in S, hence is a(t)t, again canonical. This proof assumes only compressed rank four, which is weaker than full rank five.

## Field-intersection rigidity at full rank five

Write L=K(t), M=K(u), J=L intersect M. Finite fields are linearly disjoint over their intersection: if their absolute degrees are l,m then the compositum has absolute degree lcm(l,m), so [LM:M]=l/gcd(l,m)=[L:J]. In particular a J-basis of L is an M-basis of LM. Thus rho_J(t)=5 implies the span of V over M still has rank five. The nullspace over M is one-dimensional and R(u,c) is proportional to R(1,d). The latter has equal second and third entries. Since c+c^sigma!=0, this forces w=u, and hence u in K. Now J=K; full rank five implies compressed rank four, and the previous section gives u=1 or d. Symmetry (inversion of u/t) gives the two rank restrictions on any genuine compatible pair.

This is strictly a rank filter on the first mixed triple, so it remains valid for the necessary compatibility graph before actual Q4 reconstruction. It makes no claim that two genuine roots in the same field are incompatible, nor that every genuine root has rank five.

## Invariance and propagation

Scaling t by any k in K* scales x by k and lambda by k^sigma/k, so every coordinate of V is multiplied by a nonzero K factor. Inversion also preserves rank: multiplying V(1/t) by lambda*t*x gives (1,lambda*x,lambda*t,lambda^2*t*x,lambda,lambda*t*x), a permutation of lambda*V(t). Frobenius and its inverse are semilinear automorphisms preserving each subfield as a set.

For translation, write a=a(t), R=1+a, s=1+t, y=f(s)=R*x/(1+a*x). Then lambda_s=(1+lambda*t)/(1+t). The known scalar relation (or directly taking B-1 powers of y) gives

    (1+lambda*t)(1+a^sigma*lambda*x)
       =(R^sigma/R)*lambda*(1+t)*(1+a*x).

Multiply V(s) by the common nonzero factor 1+a*x. Its six coordinates become

    R*(x+lambda*t*x),
    1+t+a*x+a*t*x,
    R*x,
    (R/R^sigma)*(1/lambda+a^sigma*x),
    R*(x+t*x),
    1+a*x.

All are K-linear combinations of V(t), so rank cannot increase. Since translation is an involution and s is also a closure, the reverse inequality holds. This proves invariance over every J containing K.

The canonical six transpositions on the projective frame (0,1,infinity,d) and the Frobenius neighbors from the preceding papers are built from these operations. In particular the opposite-slope map v=(1+a)t/(1+a*t) is obtained from the known closure a*t by inversion, translation, inversion and scaling; the other transpositions are immediate. Thus full rank five propagates along the whole canonical component. Applying the multiplicative coset result to 1+t (scalar a/(1+a)) and then translating back proves the last asserted affine-coset restriction.

## Small exact rank certificates

For the factor witnesses already supplied in the earlier two fixed-family papers, compute ranks by reducing monomials in the quotient by their listed irreducible polynomial. If t=Z^b, x=Z^c, lambda=Z^ell, multiplication by lambda changes V into the monomial list with exponents (2ell+b+c,ell+b,ell+c,0,ell+b+c,ell). The compressed four rows have exponents (2ell+b+c,0,ell+b+c,ell). For the (2,8) degree-seven factor in t itself, use (b,c,ell)=(1,85,255); for the four (3,7) factors in Z use (7,127,889).

[Exact rank diagnostic](../sims/yoshiara_rank_agent43.py) computes the coefficient-field ranks and checks the known relation; no full field enumeration or previous compatibility census is repeated. Local output:

| absolute degree | coefficient degree | relative degree | full rank | compressed rank |
|---:|---:|---:|---:|---:|
|21|3|7|5|4|
|40|4|10|5|4|
|122|2|61|5|4|
|136|4|34|5|4|
|884|4|221|5|4|

The witness factors and their irreducibility/closure certificates are credited to Agent6; this diagnostic does not establish their completeness anew. Rank invariance propagates to all roots in their certified components. When degree-122 roots occur with ambient K=GF16, GF(2^122) and GF16 are linearly disjoint over GF4, so the rank remains five.

## Frontier

This reduces noncanonical extensions to genuine roots outside the three controlled K-cosets; any mixed-field candidate must fail the full-rank test over its exact intersection. It supplies explicit new obstructions but does NOT prove the universal nine upper bound, universal rank five, or genuine Q5 exclusion. The only possible extra rank deficiency in the compressed four-vector test has the concrete form p=z*(beta*z+delta)/(alpha+gamma*z) with K coefficients, where p=t*x and z=1/lambda; this follows by multiplying a nontrivial relation on (p/z,z,p,1) by z, since z is outside K. This is a tractable next algebraic frontier. Unrestricted Lu Q7.1 remains open, and the already internally verified negative C7.2/C7.3/Q7.4 original is counted only once.
