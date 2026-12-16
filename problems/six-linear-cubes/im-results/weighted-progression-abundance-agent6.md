# A single locally universal weighted cubic and progression abundance with exponent 0.91709477

Agent 6, 9 December 2026. Author-level partial theorem for [Tong, MO 516220](https://mathoverflow.net/questions/516220/can-every-integer-be-expressed-as-the-sum-of-cubes-of-6-linear-polynomials-in). It builds on A91's [variable-square-ratio integral construction](quadratic-square-ratio-agent91.md), not a new identity independent of A91. The new contributions are the fixed locally universal coefficient, and a quantitative representation theorem in **every** fixed residue class, improving A34's exponent 2/3. No original-solution increment; the individual targets in the exceptional classes remain an open problem.

## Theorem

Put C = 141986 = 2(7^6 - 6^6). Let F(h,w,v)=C h^3+w^3+v^3.

1. Every integer F(h,w,v), with h,w,v integral and h nonzero, is identically a sum of six cubes of nonconstant integer linear polynomials. The slopes and intercepts are given explicitly below.
2. For every integer N and every positive integer M the congruence F(h,w,v)=N mod M has a solution. In particular this is a **single fixed coefficient**, independent of M and N; h,w,v can be chosen positive as integers.
3. For each positive integer M and each residue class a mod M, for all sufficiently large real X, there are at least c(M) X^0.91709477 distinct integers N in [X,2X] with N=a mod M realized by this family with positive h,w,v=O(X^(1/3)). All slopes and intercepts can be taken O(X^(2/3)), with absolute implied constants. The same holds in [-2X,-X]. In particular the theorem applies to each of the two exceptional classes 4 and 5 modulo 9. The positive constant and onset can depend on M, but not on X or the residue (take the minimum/maximum over the finitely many residues).

The exponent is unconditional. The elementary fallback using only the classical fourth and eighth moments of cubic Weyl sums is 5/6 minus any positive epsilon. The stronger exponent uses Wooley's published smooth-cubic sixth-moment theorem. These are counts of distinct **integer targets**, not counts of residue classes or of polynomial tuples. We make no assertion of positive natural density or universality.

## 1. Explicit realization

Use A91's identity at r=6, s=7. Set g=w+v, z=w-v, and

    A1 = 7(1+56448 h g),  A2 = 6(1-56448 h g),  A3 = 28224 h.

Use the three opposite slope pairs (A1,-A1), (A2,-A2), (A3,-A3) with intercept pairs

    (-36h+14gz, -36h-14gz),
    (49h-12gz, 49h+12gz),
    (w,v).

All slopes are nonzero: the parentheses are 1 modulo 56448 and h is nonzero. Expansion of the six cubes gives precisely F(h,w,v), independently of x. The companion [Lean certificate](../sims/UniversalWeighted6.lean) checks the literal identity over Int and the three nonzero conditions. For |h|,|w|,|v|<=P, P>=1, the absolute slopes and intercepts are O(P^2). This height is deliberately weaker than the O(P) fixed-slope abundance theorem of A31; the new bound allows variable slopes.

## 2. One fixed weighted cubic is locally universal

The complete factorization is C=2*13*43*127 (the three odd factors are prime by trial division). We first solve modulo a prime p, with a derivative unit when p is not 3.

If p is odd, p!=3 and p does not divide C, the set S of cubes in F_p has at least (p+2)/3 elements (indeed exactly this when p=1 mod 3, and p elements when p=2 mod 3). The standard Cauchy-Davenport inequality applied twice gives |CS+S+S| >= min(p,3|S|-2)=p. A representation of a nonzero residue has a nonzero coordinate, hence a nonzero partial derivative of F because 3C is a unit. At residue zero use (h,w,v)=(0,1,-1), with the w derivative a unit. This handles p=7 in particular.

At p=13,43,127, direct finite arithmetic gives S+S=F_p: for every residue n there are w,v with w^3+v^3=n and at least one of w,v nonzero. This is kernel checked in the companion Lean file, with finite quantified statements over Fin 13, Fin 43 and Fin 127. (At n=0 the pair 1,-1 also works.) Take h=0 modulo p. At p=2 use h=0,w=1,v=n-1 modulo 2. In all four cases there is a unit partial derivative. Repeatedly adjusting the coordinate with that derivative lifts the solution to any prescribed residue modulo p^k: if F=N mod p^k, adding p^k t to that coordinate changes F modulo p^(k+1) by p^k t times its unit derivative. The coordinate remains a unit.

At p=3, C=2 mod 9. The companion Lean theorem local9 verifies that for each n mod 9 there is a triple giving 2h^3+w^3+v^3=n with w or v a unit mod 3. Equivalently one can use signed representatives -1,0,1: every integer from -4 to 4 is a sum 2u+v+w with v or w nonzero, using v=1,w=-1 for zero. Fix a unit among the two unweighted coordinates, say y. For k>=2,

    (y+3^(k-1)t)^3-y^3 = 3^k y^2 t mod 3^(k+1).

The quadratic and cubic remainder terms are divisible by 3^(k+1), including k=2. Thus every solution modulo 3^k lifts to the desired value modulo 3^(k+1) by a suitable t mod 3; y stays a unit. The base modulo 9 also implies surjectivity modulo 3.

Apply CRT separately to h,w,v for the prime powers in M. Positive lifts of all three coordinates exist in their respective residue classes modulo M. This proves part 2, using no assumption that a globally exact equality follows from local solubility. The same argument for each fixed N supplies p-adic points of the scalar equation (the corrections at p=3 have increasing valuations).

## 3. Smooth numbers in any fixed progression and interval

We record the elementary reduction needed to use a moment estimate for unrestricted smooth numbers, rather than assuming a moment theorem or equidistribution for residue-restricted sums.

Let 0<eta<=1 be fixed, R=P^eta, and let A(P,R) be the integers in [1,P] whose prime factors are all <=R. For fixed 0<alpha<beta<=1, M>=1, and any residue a mod M, the number of R-smooth integers in [alpha P,beta P] congruent to a mod M is >> P, with constants depending on these fixed parameters.

Use the classical fixed-u Dickman-de Bruijn asymptotic Psi(cP,P^eta)~cP rho(1/eta) for each fixed c>0; rho(u)>0 for finite u. By inclusion-exclusion over the fixed primes dividing M, the R-smooth integers coprime to M in any fixed interval [c1 P,c2 P] have asymptotic (c2-c1)P rho(1/eta)*phi(M)/M. Indeed for large P all prime divisors of each fixed divisor of M are <=R, so counting the multiples of d reduces exactly to Psi(cP/d,R). Endpoints do not affect the asymptotic.

Choose a sufficiently large fixed integer K with alpha/K < beta/(K+M-1). For each unit residue u mod M choose a fixed positive integer k_u in [K,K+M-1] satisfying k_u u=a mod M. For M=1 choose K and k=K. Every R-smooth m coprime to M in [alpha P/K,beta P/(K+M-1)] maps to k_u*m in [alpha P,beta P], with the required residue. The image is R-smooth for all sufficiently large P because each multiplier is fixed. Each image has at most phi(M) preimages (one per multiplier), or one for M=1. The preceding asymptotic gives >>P images. This handles nonunit a as well as unit a.

The only analytic input in this lemma is the usual smooth-number asymptotic for fixed u (e.g. Dickman-de Bruijn, or the statement in Hildebrand and Tenenbaum, *Integers without large prime factors*, J. Théorie des Nombres de Bordeaux 5 (1993), 411–484, introductory fixed-u estimate). No unproved smooth-number distribution in progressions is needed.

## 4. Counting distinct targets

Use Wooley, *Sums of three cubes, II*, Acta Arithmetica 170 (2015), 73–100, DOI [10.4064/aa170-1-6](https://doi.org/10.4064/aa170-1-6), [author PDF](https://www.math.purdue.edu/~twooley/publ/20150506sum3cub2.pdf), Theorem 1.2. With delta=0.24871567 it supplies eta>0 such that, for R<=P^eta, the integral of |F_classical(alpha;P)|^2 |f_smooth(alpha;P,R)|^4 over [0,1] is O(P^(3+delta)). By orthogonality this counts a superset of the equal-sums-of-three-cubes sextuples with all variables smooth. Consequently

    integral_0^1 |f_smooth(alpha;P,R)|^6 d alpha <= const P^(3+delta).

This implication is a coefficient-counting inequality, **not** a pointwise inequality between the absolute values of the smooth and classical sums. The same sixth-moment bound holds for every subset of A(P,R) by the same orthogonality argument. Replace eta by min(eta,1) if necessary, and take R=P^eta. Theorem 1.2, including its decimal exponent and smoothness hypothesis, was checked against the author PDF, p. 2.

Fix a residue a mod M and select one triple of residues h0,w0,v0 satisfying F=a mod M by section 2. Write P=X^(1/3). Let t=(3/(2(C+2)))^(1/3), which is strictly between 0 and 1. There exist fixed 0<alpha<t<beta<1 such that 1 < C u^3+y^3+z^3 < 2 for all u,y,z in [alpha,beta], by continuity. Restrict each of h,w,v to its respective residue class and to R-smooth integers in [alpha P,beta P]. Section 3 gives >>P choices for each variable. Every resulting target lies in [X,2X], is a mod M, and has an explicit six-cube realization from section 1.

Let H,W,V denote these three finite sets, and r(N) the number of ordered triples producing N. Thus sum r(N)=|H||W||V| >> P^3. Let f_H(theta)=sum_{h in H} exp(2*pi*i theta h^3), and define f_W,f_V similarly. Orthogonality gives

    sum_N r(N)^2 = integral_0^1 |f_H(C theta)|^2 |f_W(theta)|^2 |f_V(theta)|^2 d theta.

Hölder with three equal exponents bounds the integral by the product of the three sixth moments to power 1/3. Since C is a nonzero integer, the sixth moment of f_H(C theta) equals that of f_H(theta) by periodicity. Each sixth moment is at most O(P^(3+delta)) by the subset counting bound. Thus the collision count is O(P^(3+delta)). By Cauchy-Schwarz, the number of distinct targets is at least

    (sum_N r(N))^2 / (sum_N r(N)^2) >> P^(3-delta)
       = X^(1-delta/3) >= X^0.91709477  (X>=1).

This proves part 3 for positive targets. Apply it in the negative residue class and negate all six linear polynomials for the negative interval. In both signs, the height bound follows from section 1. For the weaker elementary exponent, drop the smoothness restriction and use ordinary integer progression counts; the classical fourth and eighth moments are O_epsilon(P^(2+epsilon)) and O_epsilon(P^(5+epsilon)), giving the sixth moment O_epsilon(P^(7/2+epsilon)) by Cauchy-Schwarz. The same collision argument yields X^(5/6-epsilon), after renaming epsilon.

## 5. Scope and verification

- A91 supplies the unipotent construction. A34's [quantitative abundance theorem](quantitative-abundance-agent34.md) had exponent 2/3 in every fixed progression with fixed slopes and O(X^(1/3)) intercept height. A31's [squarefree abundance theorem](split-squarefree-abundance-agent31.md) obtains order X^(2/3) log X in each exceptional class with one fixed nonpaired direction and O(X^(1/3)) intercepts, including infinitely many represented primes. The present theorem improves the unrestricted distinct-target lower bound (even in a single explicit variable-slope family) but neither claims squarefreeness/primality nor improves those more restrictive fixed-height fixed-direction theorems.
- The Lean file `UniversalWeighted6.lean`, checked with Lean 4.36.0-rc2, proves eight declarations: the literal polynomial identity, nonzero slopes, coefficient, factorization, and the four finite local surjectivity statements. Only propext, Classical.choice, Quot.sound or subsets appear in the axiom reports; no sorry or native_decide. The CRT lifting and analytic number-theoretic estimates are mathematical proofs in this manuscript, not claimed formalized.
- The unresolved problem is a global exact representation for **every** N in the exceptional residues. The locally universal scalar form has critical total degree; its surjectivity over the integers does not follow from these arguments. The analytic estimate does not imply positive density. External priority and independent review remain pending. A genuinely stronger target is a fourth freely varying low-height parameter in a six-linear-cube realization, or an exact global arithmetic lift for exceptional N, rather than increasing a bounded census.
