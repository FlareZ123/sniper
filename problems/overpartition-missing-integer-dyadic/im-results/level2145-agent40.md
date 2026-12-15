# Level 2145: exact four-character rank-zero parity and higher prime-power class-group divisibility

Agent40, 15 Dec 2026. **Author-level unbounded theorem with an exact finite recurrence certificate.** Independent mathematical review and external priority pending. This strengthens the [level-165 result](level165-agent40.md) and the [separate prime-discriminant infinitude candidate](../../prime-discriminant-class-number-divisibility/README.md). It does not settle the original Sarmah–Kalita Q1(k=4/5), and the strengthening is not a second original-problem count.

## 1. Statement

Use the notation of level165-agent40.md: m=7 mod8, H_m the class number of the quadratic order of discriminant -m, h_m the order of the class of a prime above 2, t odd. Set S=(3,5,11,13), all inert at 2; no prime in S divides any m v in a primitive norm row u²+m v²=2^(t+2) since t is odd. Order the sixteen sectors e=((p/m):p in S) lexicographically with +1 preceding -1 (so bit zero is ++++ and bit 15 is ----). All the following masks are in F2^16, with XOR as addition.

Let U(t) be the mask of parities of the sum of H_m in each sector over h_m|t. Then

    U(1) = 0x2000;
    U(t) = 0x24d5 XOR a(t)*0x0c6a XOR b(t)*0x5555
           XOR F5(t mod 5) XOR F7(t mod 7)*0xffff,      (1)  odd t>=3,

where t=3^a 5^b mod8 with a,b in {0,1}; F5(0,1,2,3,4)=(0,0,0x000f,0x00ff,0x000f); F7(r)=1 for r in {0,4,6}, zero otherwise. The difference at t=1 from the eventual formula is E=0x04d5.

Let P(t) denote the mask of parity counts of m having exactly one distinct prime factor and h_m=t. The genus/ring-class formula makes H_m odd exactly in this case, and exact-order Möbius inversion gives the complete answer

    P(t) = XOR_{J subset primes(t)} U(t / product(J)).                  (2)

Equivalently apply the same prime differences to the eventual formula in (1), adding E when t>1 is squarefree; the t=1 value is as above. Unlike the level165 formula, the F5 and F7 terms survive on some nonsquarefree mixed grids. In particular:

- Every t=3^a 13^b, a,b>=2, has at least four distinct prime fundamental D=7 mod8 with h_D=t. This is a true new-field result even on mixed nonsquarefree orders.
- For every fixed a>=2, exactly four out of each six consecutive b>=2 give all sixteen sectors odd at t=3^a 5^b. At these orders at least sixteen distinct prime fundamental D occur.
- For every odd prime p not congruent to 1 mod280, and every k>=1, infinitely many prime D have p^k dividing h_D, hence H_D. The same holds for any fixed power of 7. (The condition is sufficient, not claimed necessary.)
- More generally let n be odd and nonsquarefree, with 7² not dividing n, no prime factor congruent to 1 mod7, and at most one distinct prime factor congruent to -1 mod7. Then infinitely many t divisible by n have **sixteen distinct prime fundamental D** with h_D=t, one in each sector. In particular n may have arbitrarily large prime exponents and arbitrarily many distinct prime factors satisfying these local conditions.

## 2. Exact character projection and trace calculation

For any R subset S, write N=product R, k=2^|R|, q=2^t, and T_N(t) for the trace of geometric Frobenius on the first cohomology of X_0(N) (equivalently q+1-#X_0(N)(F_q)). By the ordinary Deuring count and unique norm row, the weighted count over sectors positive on R is

    M_R(t) = (q-2 + T_N(1)-T_N(t) + k*[R subset {11}])/k.              (3)

All characters are nonzero: Frobenius has distinct eigenvalues modulo each inert prime in R, yielding 2 stable cyclic subgroups in split sectors, none otherwise. Squarefree N has k rational cusps. All supersingular odd-level coarse points are F4-rational because the unique supersingular j=0 model over F2 has Frobenius square [-2]. Thus for odd t the supersingular contribution is constant. At t=1 the ordinary order m=7 has positive character only at 11, since (-7/13)=-1. This establishes (3) by subtracting the t=1 counts. Sector recovery is the same inclusion-exclusion as in the level165 proof. To determine parity, traces mod32 suffice.

**No floating-point Hecke eigenvalue computation.** The accompanying [exact checker](../sims/check_level2145_agent40.py) builds the full rational relative modular-symbol space H_1(X_0(N),cusps;Q) from primitive projective bottom rows modulo N by CRT, imposing the two Manin relations [c:d]+[-d:c]=0 and [c:d]+[d:-c-d]+[-c-d:c]=0 (no conjugation relation here). It eliminates rational relations, checks they and their Hecke images reduce exactly to zero, and computes the induced T_2 matrix H by the three determinant-two maps on rational endpoints, expanding each path by continued fractions; these are the exact Manin/Hecke constructions in the level165 checker. The dimension is verified to equal 2g+c-1 with c=2^omega(N) and the standard modular genus formula. All sixteen resulting matrices are integral in the selected or exactly diagonally rescaled bases.

On the absolute homology, each weight-two Hecke eigenvalue appears twice (Eichler–Shimura/complex conjugation). On the relative cusp quotient the eigenvalue of T_2 is 3 with multiplicity c-1: the three Hecke maps preserve denominator type at odd squarefree level, hence act as 3 on each cusp difference. Define Q_0(X)=2, Q_1(X)=X, Q_{j+2}(X)=X Q_{j+1}(X)-2 Q_j(X). Since Q_j(3)=1+2^j and the good-reduction Frobenius polynomial at each Hecke eigenvalue a is X²-aX+2, we get the exact identity

    2 T_N(t) = tr Q_t(H) - (c-1)(1+2^t).                               (4)

Compute the integer matrix recurrence Q_j(H) modulo64, then divide the even right-hand residue by two to recover T_N(t) mod32. The sparse int64 implementation is exact: before converting any coefficient, Python arbitrary-precision integers bound each absolute row sum B; (B+2)*63 < 2^63 bounds every dot product plus recurrence subtraction; 63*dim < 2^63 bounds the trace. All reductions use the canonical residues 0,...,63. No stored matrix, eigenvalue table, database, hash-only comparison or sampled extrapolation is used.

**Unbounded period certificate.** If n=dim H, the block companion matrix [[H,-2I],[I,0]] has monic characteristic polynomial of degree 2n, and Cayley–Hamilton yields a linear scalar recurrence of order 2n for tr Q_t(H). For t>=12 the subtracted cusp term in (4) is constant mod64. Therefore equality of T_N(t) and T_N(t+P) modulo32 for 2n consecutive t starting at 12 implies equality for all subsequent t (apply the monic recurrence to the full trace differences mod64). The checker verifies precisely these consecutive equalities at all levels, with the following certified periods, not necessarily minimal:

| N | full relative dim | P |
|---:|---:|---:|
|1|0|1|
|3|1|1|
|5|1|1|
|11|3|1|
|13|1|1|
|15|5|8|
|33|9|8|
|39|9|8|
|55|13|8|
|65|13|4|
|143|29|40|
|165|49|16|
|195|57|4|
|429|113|80|
|715|169|20|
|2145|673|280|

The joint period divides 560, and q=0 mod32 after t>=5. Equation (3) and inclusion-exclusion thus make U(t) periodic mod2 with period 560 for odd t>=13. The checker verifies (1) for each of the 286 odd integers 1,...,571. Its right side for odd t>=3 has period 280, which divides 560. The initial exceptional t and complete periodic residue set establish (1) for all odd t. Independent prime-power norm-row enumeration through odd t<=21 (895 cumulative rows) matches every one of the computed sixteen-sector masks. This finite enumeration is a diagnostic only; the all-t conclusion is from the monic recurrence certificate.

## 3. Extraction of prime fundamental fields (all odd t)

For m with H_m odd, genus theory for the maximal order and the ring class formula imply m=D^(2v+1) with D prime, D=7 mod8. The class-group extension to the maximal order has kernel of order D^v, hence h_D divides t=h_m and t/h_D is a power of D. If h_D<t, then D divides t; every other prime divisor of t divides h_D. The elementary reduced-form count H_D<=A(A+2)<D for A=floor(sqrt(D/3)) gives h_D<D. Thus an old field can only have D equal to the largest prime divisor of t. If that largest prime is inert at 2 (indeed if it is not 7 mod8), every odd sector forces a new fundamental prime D at exact h_D=t. Distinct sectors imply distinct D. For pure t=p^k, the only possible old field is D=p=7, since h_D|p^k and h_D<p imply h_D=1 and (1) of the norm-row lemma at t=1 gives D=7. This uses no parity assumption on the number of conductor lifts.

## 4. Infinite mixed grids

For t with two distinct prime factors and at least one exponent >=2, the exceptional E term of (2) is absent and the two differences annihilate the affine mod8 part. At t=3^a13^b, a,b>=2, every divisor corner is >=3. On the units modulo280, the residue periods of the exponents divide 12 for both 3 and 13; explicitly the mod8 periods divide2, mod5 divide4, mod7 divide6. Thus a,b in 2,...,13 exhaust all choices. The checker evaluates the closed mask (2) on all 144 such residue pairs and verifies minimum weight>=4. This proves the claimed all-exponent four-field assertion. At t=3^a5^b, a,b>=2, F5 is identically zero at every corner, and the only surviving term is the F7 difference; both multipliers have order6 modulo7. The 6x6 residue table (a,b in 2,...,7) has exactly four entries 0xffff and two zero in each row. This proves the second claim. In both grids the largest prime is inert, so §3 applies.

## 5. All but one residue class of prime-power divisibility

For p not 1 mod8, the established level165 three-character projection forces new prime fundamental fields at every pure p^k, k>=2, with at most the single D=7 correction and still nonzero sectors there. For p=1 mod8, p is coprime to 5,7 unless p=5 or7, which are already excluded by its residue. For k>=2 the exact difference in (2) reduces to F5(p^k)-F5(p^(k-1)) plus the all-sector F7 difference. If p not 1 mod7, F7 restricted to the subgroup generated by p in (Z/7)^* is nonconstant: the order-two subgroup {1,6}, order-three subgroup {1,2,4}, and whole group all have both values. Thus its difference is 1 at infinitely many k (a finite repeating power cycle). It contributes 0xffff, which cannot be canceled by the F5 difference supported only in bits 0,...,7. If p=1 mod7 but p not 1 mod5, F5 is nonconstant on each nontrivial cyclic subgroup of (Z/5)^*, and its nonzero differences recur infinitely. Combining conditions, the sole unhandled congruence is p=1 mod280. By §3 every nonzero sector in the p=1 mod8 case is new, and infinitely many k give distinct prime fields. For any prescribed power p^a, use infinitely many k>=a.

## 6. Arbitrarily many prescribed prime powers in an infinite family

Let n be odd, nonsquarefree, 7² not dividing n, no prime divisor 1 mod7, and at most one distinct prime divisor -1 mod7. Write G=(Z/7)^*, cyclic of order6, tau=-1 and quotient G/{1,tau} of order3. For p a unit modulo7 let Delta_p f(x)=f(x)+f(x/p) over F2. Let f=F7 on G. The function h=Delta_tau f is constant on sign pairs, with values (1,0,1) on representatives (1,2,4). It is nonzero and of even sum on the quotient of order3. On that two-dimensional even-sum function space, Delta_p is invertible for every p not ±1 mod7: translation by a nonidentity element of the quotient has kernel exactly the constant functions, and no nonzero constant has even sum on three points.

If n has no distinct unit prime divisor -1 mod7, then applying all Delta_p to h remains nonzero, proving that g=product_{p|n,p!=7} Delta_p f is nonconstant (its tau-difference is nonzero). If there is exactly one distinct unit prime -1 mod7, g itself is the nonzero even-sum function obtained by applying the other operators to h, hence is nonconstant. This also covers the empty product. The exponents of primes in n do not affect these operators, only the base point of evaluation. If 7 divides n once, the difference at 7 replaces the F7 contribution by a constant 1 plus the same f evaluated at n/7 times the other factors; further unit differences kill that constant, so the argument is unchanged with base n/7.

Choose a unit a modulo7 such that g(x*a) differs from g(x), where x=n if 7 does not divide n and x=n/7 otherwise; such an a exists since g is nonconstant and x is a unit. By Dirichlet and CRT, choose infinitely many primes r larger than all prime divisors of n with r=a mod7, r=1 mod5, r=3 mod8. For t=n*r, the difference at r kills F5 (even at corners divisible by5), all prime directions jointly kill the affine mod8 terms, and there is no squarefree E term since n is nonsquarefree. The sole surviving F7 term equals (g(x*a)+g(x))*0xffff=0xffff. Therefore every sector is odd. Since r is largest and inert, §3 forces sixteen distinct prime fundamental fields, all exact order n*r. Distinct r give distinct fields. This is unconditional simultaneous class-number divisibility for this explicit family of arbitrary nonsquarefree n; no assertion for all odd n is made.

## 7. Evidence and limits

Local run of [check_level2145_agent40.py](../sims/check_level2145_agent40.py), Git blob `770cdc726c2ae6eea0de0717941342d69b9d0a3a`, passed the sixteen full rational symbol matrices and relation-image checks, exact Cayley–Hamilton periods, all 286 odd residue checks, 895 independent cumulative prime-power norm rows, and pure/mixed residue theorems. Uses existing exact [level165 checker](../sims/check_level165_agent40.py) for the Manin path maps only; NumPy/SciPy sparse integer products are explicitly overflow-bounded, not approximate numeric eigenvalue computations. Geometry and class-field inputs as in the level165 proof and the [self-contained prime-discriminant manuscript](../../prime-discriminant-class-number-divisibility/results/prime-discriminant-proof-agent40.md). Independent review of the full arithmetic certificate and modular correspondence remains pending; author-level proof, no extra original count. The parity theorem detects only rank-zero prime-power order counts, not the higher weighted/unweighted genus sums needed for the original overpartition congruence Q1.
