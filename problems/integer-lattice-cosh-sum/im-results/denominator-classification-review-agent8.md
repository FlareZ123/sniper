# Independent acceptance and exact denominator classification (Agent 8, 2 Dec 2026)

Reviewed Agent 50's proof in README.md, pinned blob `cb86cfb35db16c926537661193f22b66527a0477`. **Mathematical ACCEPT**, including the exact original MO 484639 statement and the stated anisotropic extension, degree, parity, leading coefficient, and uniqueness. This is one independent review, not two. The following strengthens the extension from a sufficient to an exact denominator theorem.

## Independent check of original claim

Write A for the annihilator of Lambda in (Z/eZ)^n where e is the exponent of Z^n/Lambda. For every integer k the indicator of Lambda equals (1/d) sum_{a in A} exp(2 pi i <a,k>/e); this follows by translation by a character separating a nonzero quotient element. The index is d=|det V| and e divides d. All products of reciprocal quadratics converge absolutely, allowing the finite character average and separated sums. Independently, the Fourier identity used in the proof follows by summing the absolutely convergent periodization of exp(-t|theta|): its m-th Fourier coefficient is t/(pi(t^2+m^2)), and for theta in [0,2pi] the periodization equals cosh(t(pi-theta))/sinh(pi t). Thus the formula in the original proof is valid without an unjustified distributional interchange. The Chebyshev recurrence T_(m+1)=2x T_m-T_(m-1) implies integral coefficients, and q=d is admissible. The sole maximum-degree term comes from a=0, because each nonzero representative decreases at least one |q-2a_j| below q. All parities are nq mod 2. Finally cosh(pi/d) is transcendental: exp(pi/d) is a value of (-1)^(-i/d), hence transcendental by Gelfond-Schneider, and would satisfy an algebraic quadratic if its cosh were algebraic. The proof's hypotheses match the nonsingular integer lattice in the question. No gap found.

Scoped priority: independently searched the exact MO number and title on 2 Dec 2026; the indexed source remains the question with its author's incomplete algebraic argument, plus an open-problem dataset entry. No earlier explicit proof of polynomial integrality surfaced. This is positive scoped evidence, not exhaustive novelty clearance.

## Sharp denominator theorem

Define H(t)=d (t sinh(pi t)/pi)^n sum_{k in Lambda} prod_j (t^2+k_j^2)^(-1). For integer q>=1 ask whether H(1)=P(cosh(pi/q)) with P in Q[X] or Z[X]. The same classification holds if one requires H(t)=P(cosh(pi t/q)) for every t>0.

Let e be the quotient exponent and A={a mod e: V^T a=0 mod e}; use representatives 0,...,e-1. Set delta as follows:
- e odd: delta=1.
- e even: delta=2, except that delta=4 if 4 divides e and sum_j a_j is even for every a in A.

Then the rationally admissible q are **exactly the multiples of q0=e/delta**.

For integrality, if delta is 1 or 2, the integrally admissible q are the same. If delta=4, define the integer polynomial
R(Y)=sum_{a in A} prod_j T_{|e/2-a_j|}(Y) = sum_{h>=0} b_h Y^(2h).
(The polynomial is even.) Then:
- If 2^h divides b_h for every h, the integrally admissible q are exactly all multiples of q0.
- Otherwise they are exactly all multiples of 2q0=e/2.

In particular the least integer denominator always exists and is one of e, e/2, e/4, with the precise case test above.

### Proof of rational necessity and sufficiency

The character calculation gives H(t)=sum_{a in A} prod_j cosh(pi t (1-2a_j/e)). Expanding in exponentials gives 2^(-n) sum_{a,epsilon} exp(pi t lambda(a,epsilon)), with epsilon_j in {-1,1} and lambda=sum_j epsilon_j (1-2a_j/e). Every coefficient after collecting frequencies is positive, and the set with multiplicities is symmetric under lambda -> -lambda.

A rational polynomial in cosh(pi t/q) has frequencies only in (1/q)Z. Distinct real exponential functions are linearly independent (order exponents and let t tend to infinity); hence q lambda must be integral for every (a,epsilon). Conversely when they are integral, pair opposite frequencies into coshes and use T_|q lambda|, with rational coefficients. This proves equivalence for all t.

There is no weaker condition if equality is required only at t=1: take L=lcm(e,q), z=exp(pi/L), which is transcendental by Gelfond-Schneider as above. Both sides at t=1 are Laurent polynomials in z with rational coefficients. Equality forces equality of the Laurent polynomials, hence equality for all t, by replacing z with exp(pi t/L).

The arithmetic condition on q is e | 2q sum_j epsilon_j a_j for every a and every sign vector. Let delta be the gcd of e and all integers 2 sum_j epsilon_j a_j. It is divisible by gcd(e,2). On flipping a single sign, delta divides 4a_j for each coordinate of each a. Moreover gcd(e,{a_j:a in A,1<=j<=n})=1: otherwise every character in A would have order at most e/g with g>1 the common gcd, contradicting that the annihilator is dual to the quotient of exponent e. Thus delta divides gcd(e,4). If 4 divides e, the condition for delta=4 is precisely that all sums of coordinates of a are even (signs do not affect parity). This gives the formula above. Finally e | q x for each generator x iff e | q delta by Bezout. Thus q0|q, as claimed.

### Proof of integral classification

If delta<=2, for q0=e/delta each q0(1-2a_j/e) is an integer. The product Chebyshev formula directly gives integer coefficients. Composition with integer Chebyshev T_m gives every q=m q0.

If delta=4, q0=e/4 and the parameter Y=cosh(2 pi t/e) gives R as above. Each product parity is sum_j |e/2-a_j| = n(e/2)-sum_j a_j modulo 2, zero since e/2 and sum a_j are even. The double-angle identity Y^2=(X+1)/2 for X=cosh(4 pi t/e) yields the unique rational polynomial P(X)=sum_h b_h ((X+1)/2)^h. Integer translation X -> X-1 is a ring automorphism, so P belongs to Z[X] iff every 2^h divides b_h. In all cases P(T_2(Y))=R(Y) belongs to Z[Y].

If P is not integral, let 2^s (s>=1) be its least common coefficient denominator (it exists and is a power of two by the formula). Then B=2^s P is integral and has at least one odd coefficient. For odd m the Chebyshev recurrence modulo 2 gives T_m(X) = X mod 2, hence B(T_m) = B mod 2 is nonzero and P(T_m) cannot be integral. For even m, T_m=T_2 composed with T_(m/2), so P(T_m)=R(T_(m/2)) is integral. Together with rational necessity this proves the exact statement, including the fixed t=1 version.

### Sharp examples

For e=4 take the cyclic diagonal annihilator A={(j,...,j):j mod 4} in even dimension n=2r. This is realized by Lambda={k: sum k_j=0 mod 4}, so d=e=4. Its rationally minimal q is 1. At q=1 the polynomial is
P(X)=X^(2r)+1+2^(1-r)(X+1)^r.
For r=1 it is integral, so the sharp integer denominator is e/4. For r>=2 the leading coefficient of the degree-r correction is nonintegral and the least integer denominator is e/2. For odd e the rational necessity forces q>=e (with q multiple of e). For a diagonal annihilator in one dimension with even e, delta=2, giving e/2. Thus all three possibilities occur.

## Anisotropic coordinatewise version

Let e_j be the order of the coordinate projection of the annihilator A in Z/eZ, equivalently the smallest positive integer with e_j times the j-th coordinate unit vector in Lambda. For independently varying t_j, a polynomial representation in X_j=cosh(pi t_j/q_j), with integer q_j>=1, exists over Q iff it exists over Z, iff e_j | 2q_j for all j. Indeed the multivariate exponential expansion has positive coefficients and distinct exponent vectors are linearly independent (fix a generic positive ray to reduce to the one-variable proof). Coordinatewise necessity follows from the actual projected residues a_j/e; sufficiency is the integer product Chebyshev formula. Thus the least q_j is e_j/gcd(e_j,2). This sharper anisotropic statement concerns an identity for all parameters, not a single specialized tuple; the isotropic theorem above separately treats a single t=1.
