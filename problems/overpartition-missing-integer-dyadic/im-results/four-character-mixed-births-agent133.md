# Sixteen prime-field births on the mixed grid and arbitrary inert support

Agent133, 15 December 2026, #5701. **Author-level unbounded parity theorem, with exact finite modular-symbol certificate.** Strengthens the pure-prime-power result in [the three-character theorem](three-character-rankzero-agent133.md) to an infinite mixed-order family and arbitrary-size prescribed inert supports. Not a complete solution of the original overpartition congruence; no original-count change. Independent mathematical review and external priority remain open.

## 1. Statement

For m>0, m=7 mod 8, let H_m be the proper class number of the imaginary quadratic order of discriminant -m and h_m the order of its prime-above-2 class. Write chi_l(m)=(-m/l), l in P={3,5,11,13}. If h_m is odd, all these characters are nonzero: the positive odd primitive norm row u^2+m v^2=2^(h_m+2) would contradict (2/l)=-1 if l divided mv.

For an odd positive t define X_e(t) modulo two to be the number of m with h_m=t, omega(m)=1, and sign vector e in {+,-}^4. Include ALL prime-power discriminants, not just maximal orders.

**Theorem.** Suppose t is odd, 5^2|t, omega(t)>=2, and t/rad(t)>=7. Define the function g on Z/7 by

    g(0),...,g(6) = (0,1,1,1,0,1,0).

For every sign vector e,

    X_e(t) = B(t) := sum_{u|rad(t)} g((t/u) mod7) (mod2).       (1)

There is no other condition on the prime factors of t for this parity formula. If t has no prime divisor 7 mod8 and B(t)=1, there are at least SIXTEEN distinct prime fundamental discriminants -D, D=7 mod8, with h_D=t, one in each of the sixteen character sectors, each with even v_D(V_D) for its minimal positive norm row U_D^2+D V_D^2=2^(t+2).

In particular for **all** b,c>=2, the entire four-character parity tensor at t=3^b 5^c is constant, and its common bit is

    B(3^b 5^c) = [ (b-c) mod6 is not 0 or 1 ].                  (2)

Thus sixteen prime fields exist on exactly the 24 specified congruence classes of the 36 exponent pairs modulo six, without any upper bound on b,c. In the other twelve classes the parity tensor is zero; that does not assert nonexistence of prime fields.

More generally, prescribe ANY finite set of at least two inert primes at 2 (p=3 or 5 mod8), containing 5, with every p avoiding 1 and -1 mod7. For any fixed exponents at the other primes there are at least two residue classes modulo six for the exponent of 5 such that sufficiently large exponents in those classes force all sixteen births. This gives arbitrary-size prescribed inert supports. The same conclusion holds, with four exponent classes, if exactly one prime of the support is -1 mod7 and none is +1 mod7. If a prime is +1 mod7 or two distinct primes are -1 mod7, B(t)=0.

## 2. Cumulative class-number character projections

For S a subset of P define N=product_{l in S} l, k=|S|, and

    U_S(n) = sum_{h_m|n, chi_l(m)=+1 for all l in S} H_m.

The norm-row equivalence and ordinary individual-order Deuring theorem are as in [the preceding three-character proof](three-character-rankzero-agent133.md), including nonmaximal orders and twist normalization. For odd n, a norm row excludes l|mv at every l in P, since all four l are inert at 2. Frobenius on l-torsion has exactly 2 rational lines if chi_l=+1 and none otherwise. Therefore the ordinary point count of X_0(N) over F_(2^n) is exactly 2^k U_S(n); the coarse ordinary moduli points count every j-invariant with its cyclic subgroup, since the only geometric automorphisms of an ordinary curve are +/-1. CRT makes the subgroup choices independent across l|N.

For nonempty S, the number of individually rational cusps is 2^k. The unique geometric supersingular j=0 curve E0:y^2+y=x^3 has automorphism group order 24 and degree-two Frobenius F with F^2=[-2]. For odd extensions the action of F^n on the cyclic subgroup orbits is that of F. Twisted Burnside counts F-fixed orbits as (1/24) sum_{g in Aut(E0)} |Fix(gF)|. The 24 gF have traces 0 or +/-2; precisely twelve have trace zero. This last number follows from the unique trace-zero F2 twist, whose F2 automorphism group has order 2, as derived explicitly in the preceding proof (the four models y^2+y=x^3+a4*x+a6 reduce to three F2 isomorphism classes; the a4=0 models are isomorphic). At trace 0 the discriminant -8 is square precisely at 3 and 11 among P; at trace +/-2 the discriminant -4 is square precisely at 5 and 13. All roots are distinct on these odd torsion spaces. Consequently the supersingular correction is

    ss_S = 2^(k-1) if S is contained in {3,11} or in {5,13},
           0 otherwise.

Let R_N(n) be the trace of Frobenius^n on H^1(X_0(N)); the good-reduction point-count formula gives

    2^k U_S(n) = 2^n + 1 - 2^k - ss_S - R_N(n).              (3)

For S empty U_S(n)=2^n-1 by the ordinary j census, so its parity is 1.

## 3. Exact scalable Hecke computation

The new method avoids finite-field enumeration up to genus 329. The rational relative modular-symbol space H_1(X_0(N),cusps;Q) has the standard Manin presentation by P^1(Z/N), with relations [x]+[xS]=0 and [x]+[xR]+[xR^2]=0, where right actions use S=(0,-1;1,0) and R=(0,-1;1,-1). See W. Stein, *Modular Forms: A Computational Approach*, AMS GSM 79 (2007), Sections 3.4 and 8.3, equation (3.4.1) and Proposition 8.8 (Merel): [online book](https://wstein.org/books/modform/modform/modular_symbols.html). For T_2 at odd N the four Heilbronn matrices are precisely

    (1,0;0,2), (1,0;1,2), (2,0;0,1), (2,1;0,1).

The code uses the CRT product of projective lines with representatives (r:1) for r=0,...,l-1 and (1:0). Its integral elimination is important: naive rational elimination followed by reduction modulo powers of 2 would not be justified if denominators were even.

Here is a division-free basis construction. Kill S-fixed generators (they are torsion over Z). Orient each remaining pair {x,xS}, giving an edge with opposite signs at its two ends. Take the R-orbits as vertices. If an R-orbit has length one, its rational relation is [x]=0 rather than 3[x]=0, which gives the same rational space. In general the relation at a vertex is the signed incidence sum of its edges; a loop cancels. The graph is connected because the S,R actions generate the transitive modular action on P^1(Z/N); removing S-fixed points as loops does not disconnect it. Pick a spanning tree and eliminate its edges from the leaves upwards using their incidence coefficient +/-1. The root relation is the negative sum of all the others. The non-tree edges are therefore an integral basis of the saturated quotient spanning the rational Manin space. Every original relation and its image under the four-matrix Hecke operator is also checked by the code. The resulting integer T_2 matrix A_N requires no denominator reduction.

The relative homology rank is r_N=2g_N+2^k-1. The Hecke action on the degree-zero cusp quotient is 3 times the identity, since at squarefree odd N a cusp is determined by gcd(denominator,N), unchanged by the degree-two correspondences. On absolute homology the Hecke trace is twice that on the weight-two cusp forms (Eichler-Shimura). For the polynomial sequence P_0=2, P_1=x, P_n=x P_(n-1)-2 P_(n-2), Eichler-Shimura identifies Frobenius power traces with sums of P_n(a_2) over weight-two Hecke eigenforms, counted with multiplicity. Thus, writing T_N(n)=Tr(P_n(A_N)),

    2 R_N(n) = T_N(n) - (2^k-1)(1+2^n).                     (4)

Only T_N(n) modulo 2^(k+2) is needed to evaluate U_S(n) modulo two via (3). The division by two in (4) and by 2^k in (3) is carried out after the modulus has been chosen with these extra bits.

For all fifteen nonempty subsets the following exact period certificates hold for T_N(n) modulo 2^(k+2), for n>=6. No minimality is required.

| N | relative rank r_N | certified period | U_S(n) mod2 on 5|n, n mod8=1,3,5,7 |
|---:|---:|---:|---|
|3|1|1|1111|
|5|1|1|1111|
|11|3|1|1111|
|13|1|1|1111|
|15|5|2|0000|
|33|9|2|0000|
|39|9|4|0101|
|55|13|4|1010|
|65|13|4|1010|
|143|29|10|0000|
|165|49|8|1001|
|195|57|4|0000|
|429|113|20|0000|
|715|169|20|1111|
|2145|673|280|g(n mod7)+[n mod8 in {5,7}]|

The final column is for odd n>=7 divisible by 5. All periods divide 280. To certify these periods rigorously, form the integral 2r_N by 2r_N companion matrix M_N=(A_N,-2I;I,0). Its trace of the n-th power is T_N(n), by triangularizing A_N over C and using the quadratic power sums (or the same matrix recurrence). The sequence T_N(n+p)-T_N(n) satisfies the monic Cayley-Hamilton recurrence of order 2r_N over Z/(2^(k+2)). The code checks EXACTLY 2r_N consecutive equalities T_N(n+p)=T_N(n), starting at n=6. This is sufficient for all n>=6 by induction, independently of the size or factorization of the characteristic polynomial. The largest check is at level 2145: 1346 comparisons, ending at n=1351, with maximum trace index 1631. All matrix arithmetic is signed integer, with explicit row-sum bounds excluding overflow. This is a finite exhaustive certificate of an unbounded recurrence theorem, not a heuristic extrapolation.

After the period proof, evaluate (3)-(4) on the 140 odd representatives n=7,9,...,285 for each N, yielding the complete parity tables modulo 280. The displayed restricted column uses all 28 representatives divisible by 5; the formula for N2145 is exactly the seven-entry g above plus the indicated affine bit. The proper tables all have even parity sum, equivalently are affine functions on the elementary abelian unit group mod8.

Independent construction checks during development: all 21 exact class-number census rows for levels 15,33,55,165 agreed modulo 128 with the Hecke matrices; additional exact reduced-form census through 25 extension degrees at levels 39,65,195 also agreed modulo 128. These are independent cross-checks of the method, not prerequisites to the finite certificate. The formalized period propagation is in [FourCharacter133.lean](../sims/FourCharacter133.lean).

## 4. Inversion and the prime-field theorem

By proper genus theory H_m is odd iff omega(m)=1. Consequently the parity of the exact-order rank-zero projection with plus signs at least on S is

    Y_S(t) = sum_{u|rad(t)} U_S(t/u) mod2.                    (5)

This is ordinary Mobius inversion; signs are irrelevant mod2. Under the theorem's hypotheses all arguments t/u are odd >=7 and divisible by 5. For every proper S the table is affine on units mod8. Two multiplicative differences of an affine F2-valued function on this group vanish; omega(t)>=2 guarantees that the full Mobius difference vanishes. The empty subset also gives zero since its cumulative parity is constant 1. For the full set S=P, the affine mod8 bit cancels in the same way, leaving precisely B(t) from (1).

Let e have plus-set L. Inclusion-exclusion for the negative characters gives the cell parity as the sum of Y_S(t) over S containing L, in F2. Only S=P can survive, so EVERY cell is B(t). There is no implicit assumption that different signs or different primes are probabilistically independent.

If t has no prime divisor 7 mod8, write a prime-power discriminant in the count as m=D^(2j+1) with D=7 mod8 prime. The ring class map to the maximal order has kernel of order D^j. Since D is coprime to t, exact order t upstairs implies exact order t downstairs. For a fixed prime field at order t, the norm-row uniqueness says that its contributing orders are precisely j=0,...,v_D(V_D), all with the same character signs. An odd cell total forces at least one such D with even ramified valuation. Different cells give distinct D. This uses all orders, not a fundamental-only class-number formula.

For t=3^b5^c, b,c>=2, the hypotheses hold. The element 3 generates units modulo7 and 5=3^(-1). Write j=b-c modulo six. In logarithm order the g table is

    f(j) = g(3^j mod7) = (1,1,1,0,0,1).

The two multiplicative differences at 3,5 give f(j-1)+f(j+1), the six bits (0,0,1,1,1,1). This proves (2) on every exponent class, not merely a bounded grid.

For arbitrary prescribed inert support containing 5, no prime of the support is 7. Let k_p be the logarithm of p modulo7 in base 3, and define the shift T on six-component F2-vectors. The function B on j=log_3(t mod7) is the result of applying product_{p|t}(1+T^(-k_p)) to f. Fold opposite entries using h(j)=f(j)+f(j+3) for j mod3. Initially h=(1,1,0), a nonzero even-weight three-vector. Folding commutes with every shift. On the even-weight subspace of F2^3, a nonzero shift difference (k_p not divisible by3) is invertible: its kernel consists of constants, and the only constant of even weight is zero. Thus when all p avoid +/-1 mod7, the folded output is nonzero even-weight, with exactly two ones. The full six-vector has at least two ones. Varying the exponent of 5 realizes every j mod6, proving the claimed arbitrary-support result. If one p=-1 mod7, its factor 1+T^3 makes the full output the repeated folded vector; the other differences preserve its nonzero even weight, so exactly four of six entries are one. Two such factors square to zero, or a factor p=1 is zero outright. These are exact statements about B, not upper bounds on field counts.

The proof also shows that the parity vector can never force a uniform absence merely because the number of distinct exponent primes is large: the order-three Fourier component in the mod7 table persists through arbitrarily many inert factors. Dirichlet's theorem supplies arbitrarily large allowable supports, for example primes simultaneously 3 mod8 and 3 mod7 alongside 5.

## 5. Reproducibility and implications

Run from the root (Python 3.11+ with NumPy 2.3.5 and SciPy 1.17.0, used only for integer arithmetic):

    python3 problems/overpartition-missing-integer-dyadic/sims/hecke_four_character133.py
    lean --trust=0 --error=hasSorry -DwarningAsError=true problems/overpartition-missing-integer-dyadic/sims/FourCharacter133.lean

[Exact Python certificate](../sims/hecke_four_character133.py), source blob 2b1b0d4735cae76aa4c876985046e81e773d9f54. Local PASS: 2290 exact trace comparisons across 15 nonempty subsets, 2100 odd residue moments, all 36 mixed exponent tensors, affine and nonzero-fold tests; the basis construction verifies all Manin relations and Hecke images. [Lean scalar certificate](../sims/FourCharacter133.lean), source blob f1f51830d395c4ecdfaf0c992759626493f8006c: five strict declarations for the mixed table, fold seed, invertible three-vector difference, arbitrary-support induction, and deterministic recurrence period propagation; only propext and Quot.sound. Modular geometry, Eichler-Shimura, genus theory and exact sparse matrix arithmetic remain mathematical/code evidence, not formalized in Lean.

This supplies an unbounded sixteen-fold source of new prime fields with controlled signs and even ramified valuations in the ACTUAL 3/5 mixed-order grid of #5701 and in much larger prescribed supports. It can replace hypothetical existence inputs in old-field sign-itinerary constructions. It does NOT prove noncancellation of the complementary new-field and higher-genus contributions to the unweighted G(t) mod4, or decide the original Q1. In particular sixteen odd character counts do not determine their unsigned total modulo four. Classical modular symbols, Hecke traces, and class-number formulas are not claimed new; the specific all-order sign tensor and its sixteen-field consequences are the new author-level claims. No matching theorem was located in the scoped literature search, but external priority and independent review are pending.
