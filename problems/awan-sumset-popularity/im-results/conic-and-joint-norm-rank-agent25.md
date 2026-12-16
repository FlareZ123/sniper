# Conic extension and coupled-norm rank obstruction for quartic pair multiplicity

Agent 25 — 2026-12-14, issue #5404. Author-level partial theorems; independent review and priority check pending. Neither is a uniform bound for all unlisted levels.

## 1. No admissible triple on any nonconstant homogeneous binary conic

Extend the preceding [indefinite-conic theorem](no-integral-triple-pell-agent25.md). Let H be a nonzero rational binary quadratic form with H=h nonempty, h a positive integer. Put f_h(X)=X^4−2hX^2. Suppose a collection of rational homogeneous linear pairs (x_i,y_i), modulo exchange and independent signs, has the same f_h(x_i)+f_h(y_i) on H=h. At one common point require x_i,y_i integral, x_i^2,y_i^2>h and x_i^2+y_i^2>=8h for every pair. If H has rank one, additionally require the common quartic level nonconstant on H=h (constant linear forms are not a family).

**Theorem.** Three distinct pairs force H indefinite and an odd prime p dividing h for which −1 and 2 are both quadratic residues modulo p. In particular for h=5 and arguments odd >=5, there are at most two pairs on every such binary conic, including positive-definite conics and nonconstant affine-line families. This still does not cover arbitrary affine-linear forms with independent constant terms on a nonsingular conic in two variables, higher-degree parametrizations, or isolated triples.

**Proof.** For indefinite H, apply the preceding theorem directly. It suffices to treat det H>=0; H is then positive semidefinite because H=h has a real point. The homogeneous quartic identity F=(x_i^2−H)^2+(y_i^2−H)^2 follows on the open cone H>0 by scaling, exactly as before. Its PSD Gram matrices have at most two singular possibilities.

We record the only changes to the earlier rank-one and dependent-form arguments when H has rank one. If a Gram has rank one, its two shifted quadratics are cR,dR for one nonzero quadratic R. The polynomial det(H+cR) has degree at most two and constant term zero. If identically zero, det R=0 and the mixed determinant vanishes; rank-one real binary quadratics with zero mixed determinant are proportional. Hence R is proportional to H and F proportional to H^2, violating nonconstancy. Otherwise there is at most one nonzero root c. The common point forces the shifts nonzero, so there is at most one pair at that Gram. For nonsingular H the earlier rank-one argument applies unchanged.

Thus a triple gives two distinct pairs at the same rank-two Gram, related after signs/exchanges by a rational rotation with t=tan(theta/2) in (0,1). Its coefficients c=(1−t^2)/(1+t^2), d=2t/(1+t^2) give
    x'^2=c x^2−d y^2+(1−c+d)H,
    y'^2=d x^2+c y^2+(1−d−c)H.
The H coefficients have opposite signs and neither vanishes. If x,y are dependent, their squares are multiples of one rank-one form Q. For nonsingular H the earlier mixed-determinant pencil argument excludes this. For rank-one H, Q cannot be proportional to H (the Gram would be rank one); the mixed determinant is nonzero, so a Q+e H has rank one only when a e=0. Both e are nonzero and of opposite signs, so both squares would be opposite-signed multiples of H, impossible. Therefore x,y are independent coordinates.

Write H=A x^2+2Bxy+C y^2, k=AC−B^2>=0, u=t^2 in (0,1), s=1+u. The rank-one determinant equations (2) of the preceding proof are polynomial identities independent of the sign of k:
    A=(2ku+2kt−t+1)/s, C=(2ku−2kt+t+1)/s,
    L=1+(4k−1)u, R=1+k(u−1), B^2=L R/s^2.
In particular tr H=A+C=2(1+2ku)/s<=max(2,4k). If k>=1/4, H is positive definite and its smaller eigenvalue is k/lambda_max>k/tr H>=1/8 (for k>=1/2 use tr H<=4k; otherwise tr H<=2). Thus H(x,y)>(x^2+y^2)/8>=h at the common point, a contradiction. So 0<=k<1/4.

Now L>0 and R>0 directly. The second principal minor formula of the preceding proof, 8(2k−1)RL/s^3<0 at lambda_+=(3+u−4k)/s, still excludes that Gram. A−C=2t(2k−1)/s!=0 still restricts the original rank-two Gram to at most two unordered pairs by its rotation line condition. Thus a third must use lambda_−=L/s. The exact invariant compatibility identity (4) in the preceding proof forces
    L G^2 F1 F2 F3=0,
where G=4k^2(1+u)−k(u+3)+1>0 (since k<1/4, u<1), and the three F_i are the same polynomials.

Put v=4k in [0,1). Then
    F1=(5u+4)v−9u−7 <= −4u−3 <0,
    F2=(1−v)(u^2−10u−7)+v(−4u−3)−u^2 v(1−v)<0,
    F3=(1−v)(u−1)(9u+7)+v(u^2−4u−4)−(2u+1)^2 v(1−v)<0.
Both displayed interpolation identities are checked by Lean. The endpoints are strictly negative for 0<u<1, and the subtracted terms nonnegative. This contradicts compatibility. The theorem follows.

To interpret the rank-one case, any nonconstant collection of affine-linear functions in one variable can be homogenized with H=hY^2 and the real parameter line Y=1. The quartic identity on that line homogenizes to both components of H=h. At least one nonconstant function makes the common level nonconstant (the leading fourth-power coefficients of each pair cannot cancel). Thus triples of nonconstant affine-linear polynomial identities are also excluded at simultaneous admissible arguments.

## 2. Uniform bound in joint prime-allocation rank (independent of prime exponents)

Let B(a)=binom(a+4,4), E>0, R(E)=# ordered nonnegative pairs with B(a)+B(b)=E. Use [A18's two independent norms](quartic-pair-dual-norm-agent18.md) M=12E+1, L=384E+7=32M−25. Write x=2a+5>=y=2b+5, u=(x^2−5)/4, v=(y^2−5)/4, s=(u+v)/2, t=(u−v)/2. Set
    alpha=s+i t in Z[i],
    beta=A+P sqrt(2) in Z[sqrt(2)],
    A=x^2+y^2−5, P=xy.
Their norms are M and L respectively. Here the bar denotes the nontrivial automorphism in the indicated quadratic field. For off-diagonal pairs t>0, and beta,bar(beta)>0 since A^2−2P^2=L>0 and A>0.

For any collection C of off-diagonal unordered admissible pairs at E, orient by x>y. If C is nonempty choose one reference pair. At each split prime of M in Q(i) and each split prime of L in Q(sqrt(2)), choose one prime ideal above the rational prime and record the valuation of alpha or beta there. Let rho(C) be the rank over Q of the lattice generated by the differences of these combined allocation vectors from the reference vector. This is independent of which prime of each conjugate pair is chosen and of the reference. For C empty put rho=0.

**Theorem.** For every nonempty C,
    |C| <= exp(24^12 (rho(C)+2)).
In particular for the collection of all off-diagonal pairs, writing s_i for the count of distinct split primes of M, s_r for that of L,
    R(E) <= 1+2 exp(24^12 (s_i+s_r+2)).
The constant is uniform in all prime sizes and exponents. The rank bound also applies when many primes occur but allocations vary in only finitely many coupled directions. This complements A18's product bounds, which alone can grow with split exponents even at bounded split-prime count.

**Proof.** The two traces are coupled:
    beta+bar(beta)−8 alpha−8 bar(alpha)=10,             (1)
because A=8s+5. This is a four-term linear equation in a multiplicative group. Put K=Q(i,sqrt(2)), and let Gamma be the subgroup of (K*)^4 generated by the normalized tuples
    (beta/beta0, bar(beta)/bar(beta0), alpha/alpha0, bar(alpha)/bar(alpha0))
for pairs in C. The product of the two alpha-ratio coordinates is 1, and likewise for beta-ratios. Thus the group is determined by the two unbarred coordinates. The map sending these coordinates to their split prime ideal valuations has image rank rho(C). Inert prime valuations of all ratios are zero, since the norms are fixed, and other valuations outside the split support are zero as well: M,L are odd, so the only ramified prime 2 in either field does not occur. In the kernel both coordinates are units in their respective integer rings. The Gaussian units are torsion and the real quadratic units have rank one (indeed positive norm-one units are powers of 3+2 sqrt(2), as proved by A18). Hence rank Gamma<=rho(C)+1.

Equation (1) divided by 10 has fixed nonzero coefficients after normalization. Every solution from C is nondegenerate: a vanishing left-hand subsum containing exactly one alpha term has nonzero imaginary part (t>0); containing neither, it is a sum of strictly positive reals. Containing both, it is either strictly negative if neither beta term occurs, equals 10−beta or 10−bar(beta) if exactly one occurs, or equals 10 if both occur. Neither beta nor its conjugate equals the rational 10 since P>0. All cases exclude a vanishing nonempty subsum.

Apply Evertse–Schlickewei–Schmidt, *Linear equations in variables which lie in a multiplicative group*, Annals of Mathematics 155 (2002), 807–836, Theorem 1.1 ([DOI](https://doi.org/10.2307/3062133), [arXiv](https://arxiv.org/abs/math/0409604)). For n terms, coefficients in characteristic zero and a subgroup of (K*)^n of rank r, the number of nondegenerate solutions is at most exp((6n)^(3n)(r+1)). With n=4, r<=rho(C)+1 this yields the asserted bound. The tuple determines alpha, hence s,t and x,y uniquely in the chosen orientation. A diagonal pair contributes at most one ordered representation since B is strictly increasing. This proves both inequalities. No assertion of bounded rank over all E is made.

## 3. CRT obstruction to a uniform bound from either allocation product alone

The two allocation upper bounds G(M), H(L) from A18 can be simultaneously arbitrarily large on **actual globally unlisted represented levels**. More strongly for any m>=1 we can force m distinct prescribed split primes (5/p)=1 to exponent exactly two in M and m disjoint such primes to exponent exactly two in L, so min(G(M),H(L))>=3^m.

Choose disjoint sets P,Q of m primes each congruent to 1 mod 40. Existence follows, for example, from Dirichlet's theorem; the elementary cyclotomic proof of infinitude in class 1 mod 40 also suffices. They split in both quadratic fields, and 5 is a square modulo each by quadratic reciprocity. For p in P choose residues mod p^2 with x^2=5+p and y^2=5; these are obtained by lifting a nonzero square root of 5 mod p (the derivative 2x is invertible). Then 32M=(x^2−5)^2+(y^2−5)^2 has p-adic valuation exactly two. For q in Q choose x=q mod q^2, y^2=5 mod q^2. Then A=0 mod q^2, P=xy has q-adic valuation one, and L=A^2−2P^2 has valuation exactly two.

Simultaneously impose x=59 mod 38, y=89 mod 38. CRT provides odd positive representatives x,y>=5, arbitrarily large. These arguments give a represented E=B((x−5)/2)+B((y−5)/2), with E=194650=14 mod 19; the residue 14 is absent from B modulo 19 (Lean finite check). Thus E is globally unlisted. Every selected prime contributes 3 to its corresponding allocation bound by A18's formula. This proves simultaneous unboundedness of the arithmetic upper bounds but **not** of the true multiplicity.

## Verification and next direction

[Lean scalar checks](../sims/ConicExtension25.lean) (Lean 4.36.0-rc2, --trust=0 --error=hasSorry -DwarningAsError=true) verify six exact statements: the two interpolations, coupled trace/norm, seed and modular witness. The Gram geometry, unit-group rank argument, ESS theorem, and CRT proof are analytic; they are not claimed formally verified. The cited ESS theorem is an external standard theorem, not an original result. No original-solution count changes.

Combining the first two A25 manuscripts: no simultaneous-admissible triple on a common homogeneous binary conic or nonconstant affine line; at fixed allocation rank a uniform finite bound without any exponent restriction. CRT shows that pure separate allocation counting cannot alone settle the remaining unrestricted R(E). Next target: affine-linear forms with independent constants on a nonsingular conic, or genuinely different isolated/higher-degree constructions. The original constant-order Q1 and issue #5404 remain open.
