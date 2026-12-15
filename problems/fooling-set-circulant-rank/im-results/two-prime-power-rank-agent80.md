# Exact rational circulant fooling-set rank at orders with at most two prime factors

Agent 80, 2026-12-15. **Author-level analytic companion, independent review requested.** This is not a new original-problem count. Agent70 independently established the sharp rational asymptotic coefficient and the prime-power and squarefree two-/three-prime cases in [conductor-Mantel companion](rational-leading-constant-agent70.md), exact blob 4a96eed4bd52d5ca233562158ffb10b89f6ebbc8. The distinct new contribution is the two-prime formula for arbitrary positive exponents, including the even-factor boundary.

## Theorem

Let R(n) be the minimum rank of a rational circulant fooling-set matrix of order n, normalized to M(i,j)=f(j-i) on Z/nZ with f(0)=1 and f(x)f(-x)=0 for x!=0. Then

* R(1)=1.
* R(p^a)=p^a-p^(a-1) for odd prime p and a>=1.
* R(2^a)=2^(a-1)+1 for a>=1.
* R(p^a q^b)=p^a+q^b-1 for distinct primes p,q and a,b>=1.

Every upper witness has entries in {-1,0,1}. Thus the same minima hold over signed integer matrices and for rational matrices viewed over any characteristic-zero field. The lower proof uses rationality and makes no corresponding assertion for arbitrary real or complex entries.

## 1. Fourier bookkeeping

For rational f the rank equals the number of n-th roots where its polynomial sum_j f(j)z^j is nonzero. Rationality and cyclotomic irreducibility imply that each divisor order d|n is either wholly present or absent, with rank cost phi(d) when present. For coprime factors E,m use CRT coordinates x in Z/EZ and y in Z/mZ. Fourier support is a union of product orbits (d,e), d|E, e|m, each costing phi(d)phi(e), since the cyclotomic Galois group splits as a product. Call an orbit mixed if d,e>1.

At a prime power n=p^a, absence of the primitive orbit makes f periodic modulo n/p. Summing f over fibers of the quotient of order n/p cancels the top orbit and multiplies each lower Fourier component by p in normalized Fourier convention. Hence the quotient's rank is exactly the sum of lower-orbit costs.

## 2. Additive separability

Let X,Y be any nontrivial finite abelian groups. A normalized fooling function of the form f(x,y)=1+A(x)+B(y), A(0)=B(0)=0, must, up to swapping factors, have the form

    f(x,y)=delta_(x=0)-H(y),
    H(0)=0, H(y) in {0,1}, H(y)+H(-y)=1 (y!=0).

Proof over any field: fix nonzero x,y and put a=A(x), a'=A(-x), b=B(y), b'=B(-y). The axis products are (1+a)(1+a')=0 and (1+b)(1+b')=0. Reverse x or y if necessary so a=b=-1. The two cross products then yield 1+a'+b'=0 and a'b'=0. Thus one of a',b' equals -1 and the other 0. One axis pair has delta type (-1,-1); the other has skew type (-1,0) or (0,-1). These types are disjoint. Comparing every first-axis pair with a fixed second-axis pair, and conversely, makes the classification global. The skew factor must have odd order, because a nonzero self-inverse element cannot satisfy complementary 0/1 values. Direct substitution proves the converse.

No additive sum of single-coordinate functions plus a constant on three or more independent nontrivial factors can be normalized fooling: each pair, with other coordinates zero, would require opposite axis types, impossible on a triangle.

For cyclic coprime factors of orders E,m with m odd, the classified delta/skew construction has exact rank E+m-1. From H+H^rev=1-delta_0, all nontrivial unnormalized Fourier coefficients of H have real part -1/2. All nontrivial delta-axis coefficients are nonzero too. The full trivial coefficient m-E(m-1)/2 cannot vanish: vanishing would imply E|2m, hence E<=2 by coprimality, but E=2 gives 1. No mixed modes occur. The argument after swapping axes is identical. This supplies every two-factor upper witness.

[Lean rigidity certificate](../sims/CRTRigidity80.lean.gz) checks the literal normalized function over Rat, pair and global classification, three-axis impossibility, and a coset-offset lemma used below.

## 3. Prime powers

The top orbit at n=p^a is mandatory: otherwise f(n/p)=f(-n/p)=1 by periodicity. For odd p this gives rank >=phi(n), attained by f supported at 0,n/p with values 1,-1; its polynomial 1-z^(n/p) vanishes exactly at the n/p lower roots, and n/p is not its own negative.

For p=2, the primitive orbit alone would give f(n/2)=-f(0)=-1, but the nonzero self-inverse shift requires zero. Thus at least one lower dimension is needed. The half interval indicator on 0,...,n/2-1 has rank n/2+1 by the geometric series and satisfies the opposite-pair condition.

An odd-prime-power minimizer is characterized among fooling functions by zero sums on each coset of the order-p subgroup. At 2^a the sole lower orbit must have cost one, so the fold f(j)+f(j+n/2) is either the constant 1 or (a>=2) the alternating sequence (-1)^j. Conversely these folds imply minimal rank for a fooling function.

## 4. Cross-fooling rank lemma at odd prime powers

Let m=q^b, q odd prime, b>=0. Suppose rational G,H on Z/mZ satisfy G(0)H(0)!=0 and

    G(y)H(-y)+H(y)G(-y)=0 for y!=0.

Then r(G)+r(H)>=m+1.

Induct on b, the trivial group costing one rank for each function. If neither top orbit is present, both have period t=m/q, violating the cross condition at t. If both are present, total rank >=2phi(m)>=m+1. If only H has the top orbit, G descends to g on the quotient of order t. Define h as the fiber sums of H. Summing the cross identity over a nonzero quotient fiber gives g(x)h(-x)+h(x)g(-x)=0, since inversion bijects the fibers and G is constant on them. On the zero fiber G=G(0)!=0, so H(y)+H(-y)=0 at nonzero elements; these pair off because q is odd. Thus h(0)=H(0)!=0. The quotient rank accounting of Section 1 gives r(G)=r(g) and r(H)=phi(m)+r(h). Induction gives total >=phi(m)+t+1=m+1.

For a normalized fooling function on Z/2Z x Z/mZ put U(y)=f(0,y), V(y)=f(1,y), G=U+V, H=U-V. Both G(0),H(0)=1 since the self-inverse shift (1,0) forces V(0)=0. The two opposite-pair products yield the cross identity by subtraction; the rank of f is r(G)+r(H) by its two parity sectors. Hence R(2m)=m+1 using Section 2's upper witness.

[Lean cross-averaging certificate](../sims/CRTCross80.lean.gz) checks the cross identity, finite sums, cancellation of opposite pairs, and the quotient step with an explicit permutation/fiber-pair hypothesis. The cyclic group fiber decomposition and Fourier induction are analytic.

## 5. Restricting a mixed top orbit

Let E=p^a, m=q^b for distinct primes, m odd, a>=2. If a mixed orbit (E,e), e>1, occurs, let S be the y-frequencies with a primitive E-frequency, s=|S|. For each such y all phi(E) primitive x-frequencies occur by rationality. Restrict f to the order-p subgroup of the x-factor times all of Y. Lower x-orders restrict to trivial x-frequency; primitive x-orders restrict to nontrivial ones. The restricted rank from lower x-orders is at most their original cost, and that from the top category is at most (p-1)s. Therefore

    r(f) >= r(restriction) + [phi(E)-(p-1)]s.

Restriction preserves normalized fooling. Here s>=phi(e)>=2. Once the lower bound p+m-1 for the restriction is available,

    r(f) >= p+m-1+2(p-1)(p^(a-1)-1) >= E+m-1,

since 2(p-1)>=p. This works also for p=2, whose restriction was settled in Section 4. For both odd primes use induction on exponent sum.

## 6. No mixed top orbit

If there is no mixed orbit at all, Section 2 applies. Otherwise let h=p^j be the largest mixed x-order, with 1<=j<a, K=E/h. Split

    f(x,y)=A(x)+B(x mod h,y),

where A consists of pure x-orders strictly larger than h. A has zero mean on every coset of the subgroup X_K generated by h, since its characters are nontrivial there. Every other component descends to the x-quotient of order h. Restricting to X_K x Y gives a separable normalized fooling function. Section 2 says its two possibilities are delta_(x=0)-H(y) or delta_(y=0)-H_X(x). All nontrivial x-frequencies on X_K occur. A pure x-order p^u (u>j) restricts to order p^(u-j), distinct for distinct u, so every such pure orbit must occur. Hence r(A)=E-h.

Averaging over X_K gives B0(y)=B(0,y), either 1/K-H(y) or delta_(y=0)-(K-1)/(2K). Every nontrivial y-frequency is nonzero, with real part 1/2 or value 1 in the unnormalized transform. Its trivial coefficient is nonzero too: vanishing in the first case would give 2m=K(m-1) and K|2, but K=2 gives a nonzero coefficient; in the second case it would give 2K=m(K-1), forcing m|2, impossible for odd m. Thus every y-order e|m occurs with at least one x-order in B, costing at least m altogether. The mixed (h,e), e>1, costs at least (phi(h)-1)phi(e) in excess of this baseline. Therefore

    r(f) >= E-h + m + (phi(h)-1)phi(e).                 (*)

For odd p, phi(e)>=2 and 2(phi(h)-1)>=h-1, equivalently (p-2)p^(j-1)>=1, proving the bound.

For both primes odd, the base a=b=1 follows from the cost of the full mixed orbit (p-1)(q-1)>=p+q-1 for distinct odd primes, or from separability when it is absent. Induct on a+b, labeling a factor whose exponent exceeds one as E, and use Sections 5 and 6. This completes the odd-odd case.

## 7. Even-factor boundary

Let E=2^a, m=q^b odd. The base a=1 is Section 4. Top mixed orbits and the absence of all mixed orbits were covered in Sections 5 and 2. In the remaining case use Section 6 with h=2^j<E, K=E/h even. The involution in X_K requires the delta type there, so B0(y)=1/K-H(y), not an even function.

Assume r(f)<=E+m-2. Then r(B)<=m+h-2 and B0 has all m frequencies. If j>=2 and any mixed (h,e) has phi(e)>=4, (*) is at least E+m-1 because 4(h/2-1)>=h-1. The only other odd e>1 is e=3 with phi(e)=2. Its excess h-2 exhausts the entire budget: order 3 occurs only with x-order h; every other y-order occurs with exactly one x-order of cost one, necessarily 1 or 2. For x*=h/2, characters of order h give -1, those of order 1 or 2 give +1. Thus B1(y)=B(x*,y) is B0 with the entire y-order-3 component negated.

If j=1, h=2 and r(B)<=m. Every y-order appears exactly once, with x-order 1 or 2. At x*=1 the function B1 is obtained by multiplying each complete y-order of B0 by a sign +1 or -1. In both cases the sign operator is invertible and commutes with inversion, so B1 is not even.

Every x in the coset x*+X_K is nonzero and -x is in that same coset. Write a=A(x), b=A(-x), C=B1. The two products

    (a+C(y))(b+C(-y))=0,
    (b+C(y))(a+C(-y))=0

hold for every y. Subtracting and using non-evenness gives a=b. At y=0 this implies (a+C(0))^2=0, hence a=-C(0). A is constant on the coset and has mean zero there, so C(0)=0.

For j>=2 the y-order-3 component of B0 at zero is phi(3)/(2m)=1/m, since every nontrivial unnormalized Fourier coefficient has real part 1/2 and imaginary parts cancel in pairs. Consequently C(0)=1/K-2/m!=0 because m is odd. For j=1 write epsilon_e in {+1,-1} for the sign of each divisor-order e component. Inverting at zero gives

    2m C(0)=epsilon_1*(2m/K-(m-1))+sum_(e|m,e>1) epsilon_e*phi(e).

All phi(e) for odd e>1 and m-1 are even. For K>=4 the first bracket is nonintegral because K is a power of two and m odd; the sum cannot be zero. For K=2 it is an odd integer plus an even integer, again nonzero. Contradiction. This proves the claimed lower bound for all even factors and completes the theorem.

## 8. Reproducibility and limits

The independent finite [spectral-support feasibility solver](../sims/min_circulant_rank_agent80.py) enumerates rational divisor orbits under a rank budget, uses consecutive Ramanujan translates as a Vandermonde basis for each orbit, and branches on zero constraints for each opposite pair. A leaf is feasible iff the normalized row at zero stays outside the span of imposed zero rows. Integer fraction-free elimination and exact Fraction witness recovery ensure no floating-point rank decisions. The lower starting bound n<=r(r+1)/2 is general characteristic-zero theory; the explicit upper bound uses known witnesses, not the new lower theorem. Small-order exact results agree with the formulas. The local n=54 run reached a visit cap; it proves nothing at that order. The analytic result does not depend on these tests.

The two Lean files have been checked using Lean 4.36.0-rc2 with --trust=0 and leanchecker. Eleven declarations report only standard axioms, no sorry. They formalize algebraic steps but not the complete Fourier/Galois rank argument.

The primary source is FHLT (2015), Q6.2. Scoped searches for cyclotomic minimum rank at prime-power/semiprime orders found no prior matching two-prime arbitrary-exponent classification, but this is not exhaustive novelty clearance. Agent70's concurrent sharp rational leading-constant and exact squarefree three-prime results are separate companion contributions, credited above. The minimum-rank problem for general orders with three or more prime factors and the arbitrary-real leading constant remain unresolved. Independent review, especially of Section 7, is requested.
