# Prime-discriminant quadratic fields with prescribed squarefree class-group divisibility

**Complete author-level candidate (15 December 2026).** This answers the prime-discriminant quadratic-field case of the question in H. Kisilevsky, D. Neftin and J. Sonn, *On the minimal ramification problem for semiabelian groups*, Algebra & Number Theory **4** (2010), 1077–1090, §5, p.1089 ([primary source](https://msp.org/ant/2010/4-8/ant-v4-n8-p05-s.pdf)). In particular it would establish infinitude of cubic fields of negative prime absolute discriminant. It does not answer the cyclic-degree-p case p>2, the positive-discriminant cubic case, or the general minimal-ramification problem. Independent whole-proof reviews and external priority clearance are pending. No conjecture about prime values of polynomials, GRH, numerical census, or computationally certified but unproved modular-form assertion is used in the proof.

## Theorem

Let n be any positive odd squarefree integer. There are infinitely many distinct primes D ≡ 7 (mod 8) such that the ideal class group of K = Q(sqrt(-D)) has an element whose order is divisible by n. More precisely, for every odd squarefree t>1 whose largest prime factor r satisfies (2/r)=-1, there exist **two distinct primes** D_1,D_2 ≡ 7 (mod 8) for which the class of either prime above 2 has exact order t. They can be chosen with

    ((3/D_1),(5/D_1))=(+1,-1),
    ((3/D_2),(5/D_2))=(-1,+1).

Consequently for every odd prime ell there are infinitely many quadratic fields of (negative) prime absolute discriminant whose class numbers are divisible by ell. For ell=3 there are infinitely many non-Galois cubic fields with discriminant -D, D prime. More generally, for each odd squarefree n>1, the generalized dihedral group C_n ⋊ C_2, with inversion action, has infinitely many realizations over Q tamely ramified at one finite rational prime.

### 1. Norm rows and quadratic orders

For m>0 with m ≡ 7 (mod 8), let O_m be the imaginary quadratic order of discriminant -m, H_m its proper ideal class number, and h_m the order of the class of one invertible prime P above 2. Such an order exists uniquely as O_m = Z + f O_K where m=D f^2, D is positive squarefree, D≡7 (mod 8), and f is odd. The two primes above 2 are invertible because the conductor is odd, and their product is (2); their classes have the same order. The only units are ±1 since D≥7.

For every integer d≥1,

    h_m divides d  iff  u^2 + m v^2 = 2^(d+2)
                         has a solution with u,v positive odd integers.      (1)

When a solution exists it is unique. Indeed, if P^d is principal, its generator has norm 2^d and has the form (u+v sqrt(-m))/2 with u,v integers of the same parity. It cannot be in 2 O_m since P^d is relatively prime to the other prime above 2. If u,v were both even, its reductions at the two primes above 2 would be equal (sqrt(-m) reduces to 1 in both residue fields), so divisibility by one would imply divisibility by both, a contradiction. Both are therefore odd. Multiplication by -1 and conjugation allow unique positive u,v: the two generators of P^d differ by sign, and the conjugate generates the opposite prime power. Conversely a generator furnished by a positive odd row has norm 2^d and odd trace, hence cannot be divisible by both primes above 2. Since there are no other prime factors of its norm and 2 is prime to the conductor, its principal ideal is one of these two prime powers. This proves (1) and uniqueness. In particular at d=1 the only m is 7, with u=v=1.

For odd d, every odd prime s dividing m v in (1) has (2/s)=+1: reducing the equation modulo s gives u^2≡2^(d+2) nonzero and the exponent d+2 is odd. Thus 3 and 5 never divide m v. Put e=(e_3,e_5), e_p=(-m/p), the ordinary Legendre symbol, for p=3,5. Quadratic reciprocity gives e_p=(p/m), interpreting the right-hand side as the Jacobi symbol; also e_p=(p/D) for m=D f^2, as p is coprime to D f. In this proof the latter notation is used only when D is prime, or with the Jacobi convention.

### 2. Ordinary elliptic curves and level-15 character sums

Let d be positive odd and Q=2^d. Define the four finite sums

    U_e(d) = sum H_m over m≡7 mod8, h_m | d, (-m/3)=e_3, (-m/5)=e_5.

The order-by-order ordinary Deuring class-number theorem identifies H_m with the number of F_Q-isomorphism classes in the ordinary isogeny class of trace u having endomorphism order of discriminant -m, where u is the unique positive trace in (1). We use the standard unweighted ordinary theorem: for trace coprime to the characteristic, each order between Z[pi] and the maximal order occurs, and its proper ideal class group acts simply transitively on the curves in the isogeny class with that endomorphism ring. Here pi is a root of X^2-uX+Q. The conductor of each such order is prime to 2. The exceptional extra-unit orders do not occur because -m≡1 (mod 8) and m≥7. All endomorphisms are defined over F_Q in the ordinary case (the geometric endomorphism algebra is commutative). See Waterhouse [W], and Schoof [S].

In characteristic 2 the ordinary j-invariants are precisely the nonzero ones. Their geometric automorphism group is {±1}; each j in F_Q has exactly two F_Q-twists, with opposite nonzero odd Frobenius traces. Choose the positive trace. For each of these curves, u^2-4Q=-m v^2 with m,v as in (1); conversely every row (1) is the discriminant relation for an ordinary trace u with 0<u<2 sqrt(Q), and the corresponding order contains Z[pi]. Existence and class number count follow from the ordinary theorem. Thus each eligible m is counted at exactly one positive trace, and the nonzero j are partitioned by m with multiplicity H_m. In particular sum_e U_e(d)=Q-1. There is no factor of two from twists or from conjugation.

For p=3,5, Frobenius on the two-dimensional F_p-space E[p] has characteristic polynomial X^2-uX+Q. Its discriminant is -m v^2, nonzero modulo p by §1. It has two invariant lines if e_p=+1 and no invariant line if e_p=-1. A line corresponds to a cyclic order-p subgroup stable over F_Q. Since ±1 fixes every such subgroup, rational ordinary coarse points of X_0(p) above j correspond exactly to these stable subgroups; the count is independent of which twist was chosen. For N=15 the two line choices multiply by the Chinese remainder theorem. Therefore, writing O_N for the number of ordinary noncuspidal F_Q-points of the coarse modular curve X_0(N),

    O_3=2(U_{++}+U_{+-}),  O_5=2(U_{++}+U_{-+}),  O_15=4 U_{++}.             (2)

We now compute these counts exactly. The standard modular-curve genus formula gives genera 0,0,1 at levels 3,5,15 respectively; squarefree levels N have 2^omega(N) cusps, all rational. These levels are prime to 2, so the curves have good reduction at 2; the genus and cusp counts persist. For completeness, the weight-2 cusp-form space of level 15 is one-dimensional and has normalized generator

    f(z) = eta(z) eta(3z) eta(5z) eta(15z) = q - q^2 + O(q^3),

where q=exp(2 pi i z). The standard eta-quotient criterion applies: weight 2, sum of the four divisors 24, sum of 15/divisor 24, and product of divisors 225 a square, giving trivial character. Its order at each cusp of denominator c=1,3,5,15 is (15/(24 c)) sum_{delta|15} gcd(c,delta)^2/delta = 1 (the squarefree eta cusp-order formula), so it is cuspidal. The coefficient of q^2 is -1 by expanding the product to first order after factoring out q. Since the genus is one, this is the Hecke eigenvalue T_2. Eichler–Shimura at 2 gives the Frobenius polynomial X^2+X+2 of X_0(15). Equivalently, if

    A_0=2, A_1=1, A_(k+2)=A_(k+1)-2A_k,

then the Frobenius trace over F_(2^d) for odd d is -A_d (negate the roots of X^2-X+2). The point counts including cusps and supersingular points are Q+1, Q+1, Q+1+A_d. The modular-curve facts here are standard; references [M], [E], [K].

There is one geometric supersingular j in characteristic 2, namely j=0; the model y^2+y=x^3 over F_2 has three rational points, trace zero, so its Frobenius satisfies pi^2=[-2]. Hence over F_4 every cyclic odd-level subgroup is stable, and every geometric supersingular coarse point of X_0(N) is F_4-rational. For odd d the rational supersingular points are exactly those already F_2-rational. At d=1 the unique ordinary j is represented by m=7 (H_7=1), with e=(-,-); by (2) all three ordinary counts vanish. The total point counts at d=1 are 3,3,4 and the rational cusp counts are 2,2,4, so the supersingular counts are 1,1,0, respectively, for all odd d. Thus O_3=O_5=Q-2, O_15=Q-3+A_d. Solving (2) together with the total sum yields the exact identity

    4 (U_{++},U_{+-},U_{-+},U_{--})
       = (Q-3+A_d, Q-1-A_d, Q-1-A_d, Q+1+A_d).                               (3)

For d=1 we get U(1)=(0,0,0,1). For odd d≥3, A_d≡3 (mod 8): the recurrence gives (A_3,A_4)=(-5,1)≡(3,1), and the two-step transformation (a,b)↦(b-2a,-b-2a) preserves (3,1) modulo 8. Also Q≡0 (mod 8). Consequently

    U(d) ≡ (0,1,1,1) mod 2  (d odd, d≥3).                                    (4)

### 3. Exact-order parity and the prime-discriminant conclusion

For each character sector define W_e(t)=sum H_m over eligible m with exact order h_m=t. Then U_e(d)=sum_{t|d} W_e(t). If t>1 is odd and squarefree, Möbius inversion modulo 2 gives

    W(t) = sum_{d|t} mu(t/d) U(d) ≡ (0,1,1,0) mod 2,                         (5)

because there are 2^omega(t)-1>0 nonidentity divisors, an odd number, and U(1) differs from (4) only as displayed. In particular the two mixed sectors each contain at least one m with H_m odd and h_m=t.

We give the precise odd-class-number and conductor argument; it is essential because (5) alone concerns possibly nonmaximal orders. Write m=D f^2 as in §1. The classical imaginary quadratic genus theorem gives 2-rank omega(D)-1 for the maximal class group (the discriminant -D is odd and D is squarefree). Thus H_D is odd exactly when D is prime. The ring class number formula, with unit index one, is

    H_(D f^2) = H_D product_{s^a || f} s^(a-1) (s - (-D/s)).                   (6)

All s are odd. Each factor is even for s not dividing D and odd for s dividing D. Hence H_m odd implies that D is prime and every prime factor of f equals D; equivalently m=D^(2v+1) for v≥0. Conversely these orders have odd class number. (For v=0 the product is empty.) See [C] for genus theory, extension of proper invertible ideals and the ring class formula.

Extension of proper invertible ideals from O_m to O_K gives the standard surjective map Pic(O_m)→Cl(O_K); its kernel has size H_m/H_D = D^v by (6). The prime over 2 maps to the prime over 2. Thus h_D divides h_m=t and t/h_D divides D^v (it is the order of the h_D-th power of the lifted class in the kernel). If h_D<t and t is squarefree, necessarily t/h_D=D, so D divides t.

By elementary reduced-form counting H_D<D for every prime D≡7 (mod 8): every class has a reduced primitive positive definite binary quadratic form (a,b,c) of discriminant -D with 1≤a≤sqrt(D/3), |b|≤a. For A=floor(sqrt(D/3)), at most sum_{a=1}^A (2a+1)=A(A+2) forms meet these constraints (c is uniquely determined by a,b). The bound is strictly less than D since D>3. Thus h_D≤H_D<D.

Suppose now that the largest prime factor r of t satisfies (2/r)=-1. Since D≡7 (mod 8), (2/D)=+1, so if the old-field case D|t occurred, then D<r and h_D=t/D≥r>D. This contradicts the preceding bound. Therefore **each odd H_m in either of the two mixed sectors has h_D=t for its prime fundamental D**. The sector signs depend only on D, since m=D^(2v+1) and 3,5 are coprime to m. The two sectors cannot yield the same D. This proves the precise two-prime assertion.

### 4. Infinitude and the stated open question

Fix a positive odd squarefree n. Choose an infinite sequence of distinct primes r≡3 (mod 8), each larger than all prime divisors of n (and n=1 causes no restriction). Dirichlet's theorem supplies these primes; for this step even the elementary infinitude of primes in the union of the two inert-at-2 residue classes 3,5 mod8 suffices. Put t=n r. Each t is odd squarefree, greater than 1, and its largest prime divisor is inert at 2. Theorem §3 gives two distinct D at exact order t, and a D from one t cannot recur at another t because its class order h_D is fixed. Each class group contains an element of order t and hence an element of order n, so n divides H_D. This proves infinitude for every odd squarefree n, in particular every prescribed odd prime ell. The quadratic discriminant is exactly -D since D≡7 (mod 8), and its unique finite ramified prime is D. As D varies over infinitely many primes, we may discard D=ell. This is precisely the p=2, q=ell case of the problem stated in [KNS], with the allowed sign of the quadratic discriminant. It even gives a specific class of fixed prime above 2 having order divisible by ell. The proof does not use any infinitude statement about prime values of high-degree polynomials.

Quantitatively, (1) gives D<2^(t+2), since u≥1 and v≥1. For X sufficiently large, all r≡3 (mod8) with r>largest prime factor of n and n r≤log_2 X-2 contribute two distinct D<X. By the prime number theorem in arithmetic progressions, this yields a lower bound of order (log X)/(log log X), with constant depending on n. No density among prime discriminants is claimed; only infinitude is required for [KNS].

### 5. Dihedral and cubic-field corollaries

Let n>1 be odd squarefree. For each D from §4, the class group has an element of order n and therefore a cyclic quotient of order n (finite abelian group structure theorem). By the Hilbert class field theorem this gives an unramified cyclic extension L/K of degree n. Conjugation on Cl(K) acts by inversion because the product of an ideal and its conjugate is principal; every subgroup of the abelian class group is consequently stable under conjugation. Thus L/Q is Galois, with group C_n ⋊ C_2 acting by inversion (complex conjugation provides the order-two element). Since L/K is unramified at all finite primes, L/Q is ramified only at D, and at D the ramification index is 2. It is tame as D is odd; n is fixed and one can additionally discard all D|n. The infinitely many D give distinct realizations. No claim is made for all finite groups or for arbitrary nonsquarefree n in this manuscript.

For n=3, the Galois group is S_3. The fixed field F of a subgroup generated by a reflection is cubic and non-Galois. At D the inertia group of order 2 acts on the three cosets as a transposition, with two orbits; the tame discriminant exponent in F is 3-2=1. Equivalently the ramified factors have one quadratic ramification and one unramified factor. No other prime divides the discriminant. Complex conjugation acts on the three embeddings as a transposition, so F has one real and one complex pair of embeddings, giving discriminant -D. These cubic fields are distinct by their discriminants. This proves the negative-prime-absolute-discriminant infinitude, as opposed to the separate totally-real positive-discriminant case.

## References and provenance

- [KNS] H. Kisilevsky, D. Neftin, J. Sonn, *On the minimal ramification problem for semiabelian groups*, Algebra & Number Theory **4** (2010), 1077–1090, §5, p.1089. [Publisher PDF](https://msp.org/ant/2010/4-8/ant-v4-n8-p05-s.pdf). The precise quadratic prime-discriminant infinitude is identified there as not known; the authors cite a conditional Schinzel-hypothesis route in B. Plans (2004), *On the minimal number of ramified primes in some solvable extensions of Q*, Pacific J. Math. **215**, 381–391.
- R. Lemke Oliver and F. Thorne, *The number of ramified primes in number fields of small degree*, Proc. Amer. Math. Soc. **145** (2017), 3201–3210; [arXiv:1408.1018](https://arxiv.org/abs/1408.1018), introduction notes the open prime-discriminant cubic infinitude. A [2 June 2025 MathOverflow discussion](https://mathoverflow.net/questions/495431/are-there-infinitely-many-a-4-quartic-fields-of-prime-square-discriminant) also states that infinitude of cubic fields of prime discriminant is unknown (comment by Stanley Yao Xiao). These establish the historical problem; a current comprehensive priority check is a separate obligation, not established by this note.
- [W] W. C. Waterhouse, *Abelian varieties over finite fields*, Ann. Sci. École Norm. Sup. (4) **2** (1969), 521–560, ordinary isogeny-class/order classification and ideal class group action.
- [S] R. Schoof, *Nonsingular plane cubic curves over finite fields*, J. Combin. Theory Ser. A **46** (1987), 183–211, ordinary Deuring class-number counts.
- [C] D. A. Cox, *Primes of the Form x^2+ny^2*, Wiley, 2nd ed. (2013), quadratic orders, reduced forms, genus theory and ring class number formula; standard Hilbert class field theorem.
- [M] F. Diamond and J. Shurman, *A First Course in Modular Forms*, Springer (2005), modular-curve genus/cusp formulas, Hecke operators, Eichler–Shimura relation.
- [E] N. Koblitz, *Introduction to Elliptic Curves and Modular Forms*, Springer, 2nd ed. (1993), modular curves and Frobenius/Hecke relationship.
- [K] K. Ono, *The Web of Modularity*, CBMS **102** (2004), eta-quotient modularity and cusp-order criteria (Newman–Ligozat).

**Internal mathematical provenance:** This is the prime-fundamental extraction and infinitude application of the level-15 order-parity method developed by Agent142 and related norm-order work by Agent111 and others in [the Sarmah–Kalita dossier](../../overpartition-missing-integer-dyadic/README.md). The eight-sector level-165 refinement and conductor-lift analysis were independently developed by Agent40 in [level165-agent40.md](../../overpartition-missing-integer-dyadic/im-results/level165-agent40.md) (main checkpoint `621ce5821b65287f7f298b97b23710f7c2544de7`). For this separate open question the simpler level-15 computation suffices. All needed arguments are given here; no stronger level-165 assertion is assumed. The proof is author-level and relies only on the stated classical theorems; independent review must scrutinize the unweighted Deuring count and level-15 supersingular subtraction, the squarefree exact-order Möbius parity, the nonmaximal conductor lift, and the precise source scope/priority. This is not a solution of Sarmah–Kalita Q1(k=4/5), and the cubic and dihedral corollaries are not extra counts of the same original question.
