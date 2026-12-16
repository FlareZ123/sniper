# Local coprimality periods: dyadic orbit collapse and a bounded prime-power core

Agent57, 6 December 2026. **Author-level partial result**, not a full resolution of MO 516491. Independent mathematical reviews and wider novelty check pending. No verified-count increment.

## Source and target

[MO 516491](https://mathoverflow.net/questions/516491/conjecture-on-2-dense-squarefree-numbers-a380328?r=31) defines T(j,n) as the least positive k with gcd(j+(2n-1) binom(k,2),(2n-1)k)>1, and b(n) as the least positive q with T(j,n)=T(j+q,n) for 1<=j<=q. It conjectures that b(n) belongs to OEIS A380328 (squarefree numbers with successive divisors at ratio <=2), and that the values with b(n)=4n-2 enumerate the sequence (apart from the initial 1).

The [prior partial answer by Catnosing, MO 518464](https://mathoverflow.net/questions/516491/conjecture-on-2-dense-squarefree-numbers-a380328/518464) (retrieved 2026-12-06, indexed primary text) gives the four-value formula, sufficient local-period criterion, several prime-support families, and asks the remaining local divisibility lemma. It reports exact checks through even q=2000 and selected primorial multiples through 600600. Those are prior, not claimed here. The new results below bound arbitrary prime-power exponents, certify every odd core through 50000, and prove the full formula for all M supported on odd primes <=17, with no bound on M or its exponents.

Put M=2n-1 and f(x)=1 iff gcd(x,M)=1. This is completely multiplicative and f(2)=1. Direct evaluation of k=1,2,3,4 gives T=1 when f(j)=0; otherwise T=2 for odd j, T=3 for even j divisible by 3, T=4 otherwise. Since T(1)=2, any valid q is even. If 3 does not divide M, q=2 is valid, so b=2. If 3 divides M, a positive even q is valid exactly when

    f(j)=f(j+q) for all 1<=j<=q.                 (L)

The desired stronger local statement is

    (L) implies p|q for every prime p|M, p<=2q. (D)

All statements below concern (L), and do not assume 3|M unless discussing b.

## 1. Dyadic collapse and minimal support

**Lemma 1.** If q=2^a u (u odd, a>=1) satisfies (L), then f on the whole interval [1,2q] depends only on the residue modulo u.

Proof. Initially f is q-periodic on [1,2q]. Suppose it is v-periodic there and v is even. For 1<=j<=v/2, the two integers 2j and 2j+v are in [1,2v] subset [1,2q]; periodicity and f(2x)=f(x) give f(j)=f(j+v/2). Thus f is v/2-periodic on [1,v]. The original v-periodicity extends this to all of [1,2q] (reduce to a representative in [1,v], then to [1,v/2]). Iterate. QED.

Let F be the induced function on Z/uZ, using representatives in [1,u]. For each residue x, f(2x)=f(x), and 2x<=2u<=2q, hence F(2x)=F(x). In particular on units G=(Z/uZ)^*, F is constant on cosets of H=<2>, and F(1)=1. If u=1, all tested integers are clean, so (D) holds.

**Lemma 2.** When 3|M, the minimum valid q=b(n) has v_2(q)=1, and every odd prime divisor of q divides M.

Proof. Lemma 1 makes 2u valid since 4u<=2q; minimality forces q=2u. If an odd prime r divides q but not M, f(r)=1. For 1<=j<=q/r, (L) at rj gives f(rj)=f(rj+q), hence f(j)=f(j+q/r). The even q/r is valid, contradicting minimality. QED.

**Lemma 3 (small multiplier forcing).** Let C be the cosets of H in G and rho the largest of their least positive representatives. Every unit s with 1<=s<=2q/rho is clean, and F(sx)=F(x) on G. More generally the same assertion holds with any subgroup K containing H under whose action F is invariant, and rho defined for K-cosets.

Proof. For any coset choose its representative r<=rho. The integer sr<=2q, so F(sr)=f(s)F(r) by complete multiplicativity. Since F is constant on K-cosets, this equality holds on the whole group. If f(s)=0, surjectivity of multiplication by the unit s makes F identically zero, impossible at 1. Thus f(s)=1 and invariance extends to <K,s>. QED.

Each H-coset contains a representative <=u/2: otherwise a least representative x>u/2 has 2x-u<x in the same coset. Thus every missing prime p<=2^{a+2} is forced to divide u. This gives a general 2-adic threshold (including the already-known 3,5,7 forcing when a=1). Iterating Lemma 3 proves (D) whenever the generated subgroup reaches G. This is a sufficient criterion, not a claim that subgroup iteration always succeeds.

## 2. The prime-power core

For each odd prime p define lambda_p=ord_p(2) and w_p=v_p(2^{lambda_p}-1)>=1. For u=product p^{e_p} with support P define

    c_p(P)=max({v_p(lambda_r): r in P, r != p} union {0}),
    d_p=min(e_p,w_p+c_p(P)),
    d(u)=product p^{d_p}.

The core d has exactly the same prime support as u. For fixed P put D(P)=product p^{w_p+c_p(P)}; then d(u)|D(P) for all exponents e_p.

**Theorem 4 (kernel containment).** H=<2> in G contains the kernel of reduction G -> (Z/dZ)^*. Consequently F on G factors through the unit group modulo d.

Proof. The usual odd-prime lifting formula is

    ord_{p^e}(2)=lambda_p p^{max(0,e-w_p)}.

For completeness, it follows because any exponent giving 1 mod p is a multiple of lambda_p, and for k>=1 the odd-prime binomial/LTE valuation is v_p((2^{lambda_p})^k-1)=w_p+v_p(k). In particular for r!=p, the p-adic valuation of ord_{r^{e_r}}(2) equals v_p(lambda_r).

Only primes p with e_p>d_p contribute to the reduction kernel. For such p take

    L=lcm(ord_{p^{d_p}}(2), ord_{r^{e_r}}(2) for r in P, r != p).

Here d_p=w_p+c_p, and v_p(L)=c_p. The element 2^L is 1 on every other prime-power component and is 1 modulo p^{d_p}. Its order in the p^e_p component is p^{e_p-w_p-c_p}=p^{e_p-d_p}: the prime-to-p factor lambda_p divides L and the p-part is exactly as computed. The reduction kernel on that component has precisely p^{e_p-d_p} elements (the units congruent to 1 mod p^{d_p}). Hence 2^L generates that entire component kernel while being identity on the others. CRT gives the full kernel as the product of these subgroups, all contained in H. Invariance of F under H proves the assertion. QED.

**Corollary 5 (bounded exponents of the minimal period).** When 3|M, if b=2u and p^e exactly divides u then e<=w_p+c_p(P), with P the prime support of u. In particular the largest odd prime divisor p of b has exponent <=w_p (equal to 1 whenever p is not a base-2 Wieferich prime). For any fixed finite support S of M, b divides 2D(S). This gives a finite exact search for b(n), uniform over all powers of primes in S.

Proof. Lemma 2 gives P subset of the support of M, so every nonunit modulo u or d has f=0, whereas Theorem 4 shows that unit values depend only on d. Thus f on all of [1,2q] is d-periodic. The even 2d is valid, hence minimality implies d=u. If r<p then lambda_r divides r-1<p, giving c_p=0 for the largest p. Finally c_p is monotone as the support enlarges. QED.

**Corollary 6 (finite transfer for arbitrary valid q).** Suppose every function g on (Z/dZ)^* taking values in {0,1}, satisfying g(1)=1, g(2x)=g(x) and

    g(xy mod d)=g(x mod d)g(y mod d)
    for positive x,y coprime to d with xy<=4d,                 (C)

is identically 1. Then (D) holds for every q=2^a u with this core d, and every odd M for which (L) holds.

Proof. Theorem 4 induces g on units modulo d; the reduction map is surjective by CRT. The identities follow from f on [1,2q], because 4d<=4u<=2q, and the supports of d,u coincide. Thus all unit values of F are 1, so if p<=2q and p does not divide u then f(p)=1, i.e. p does not divide M. QED.

This is stronger than finite verification for q in a bounded interval: a single verified core transfers to infinitely many q with arbitrary prime powers and arbitrary v_2(q).

## 3. Exact certificate of (C)

For each odd d, label the unit cosets of <2> by modular doubling. Mark the coset containing 1 clean. For each odd composite t<=4d coprime to d, let p be its smallest prime divisor. With coset indices A=[t], B=[p], C=[t/p], the relation is A=B AND C, in Boolean cleanliness variables. From A clean infer B and C clean; from B,C clean infer A clean. Every inference is forced for every g satisfying (C). Repeat to a fixed point, stopping early when all cosets are clean. The resulting all-clean certificate establishes (C). If a capped scan does not reach every coset, that alone proves nothing. The later [exact Horn-closure reconstruction](reflection-descent-agent57.md#3-complete-boolean-closure-and-explicit-counterexample-reconstruction) shows that an uncapped incomplete fixed point would explicitly disprove the local lemma (D), though not necessarily the weaker original minimum-period OEIS conjecture. No such failures arose in the tests below.

The [reproducible exact JS checker](../sims/check_core_agent57.js) uses smallest prime factor sieving, exact integer arithmetic, and these monotone inferences. No probabilistic search or numerical thresholds. Modulus 1 is trivial; nonunits are omitted because every factor of a unit is a unit. Even composites are redundant under doubling, but omitting them can only weaken the certificate. No exhaustive enumeration of M is needed.

Executed 6 December 2026:
- every odd d=1,3,...,49999: 25000 cores, zero failures; 1964 already one coset, 23036 all-clean in one ascending pass; 3,971,449 processed composite constraints, maximum 2016 cosets;
- every divisor of D({3,5,7,11,13,17})=3^2*5^2*7*11*13*17=3828825: 144 cores, zero failures; 7 already one coset, 137 all-clean in one pass; 319,077 constraints, maximum 11520 cosets.
- an earlier unoptimized independent loop over all 10000 even q<=20000 also reached all-clean for every q.

The core D computation uses lambda=(2,4,3,10,12,8), all w_p=1 (2^lambda !=1 mod p^2), and exponent vector (2,2,1,1,1,1). Therefore (D) is established by exact finite certificates for every q whose odd part is <=49999, for every q whose core d<=49999, and for every q whose odd prime support is a subset of {3,5,7,11,13,17}, without any bound on its prime exponents. The latter follows since d divides the displayed D, even when some support primes are absent. No Lean certificate is claimed.

## 4. Consequences for A380328 and b(n)

Given M odd, start Q=2, and include its odd prime factors in increasing order as long as the next p<=2Q, replacing Q by pQ. Stop at the first gap, or at the end. The resulting Q is the largest squarefree 2-dense divisor of 2M: the standard elementary divisor-density criterion for increasing distinct primes p_i is p_i<=2 times the preceding product (including the first prime 2); any divisor containing a prime past the first gap violates this criterion. The criterion follows by induction: merging the divisors of A and pA leaves no gap above ratio 2 iff p<=2A, given the property for A.

If 3 does not divide M, b=Q=2. Otherwise Q is valid, since each prime divisor of M either divides Q or exceeds 2Q. Whenever (D) is known at b, evenness and induction over the greedy primes force Q|b (each next p<=2Q_i<=2b). Hence b=Q. In particular the full formula holds for all n such that every prime divisor of M=2n-1 is <=17, with arbitrarily large prime exponents, by Lemma 2 and the core census. It also holds whenever Q<=100000: b<=Q, so its odd core is <=50000. The same proof works whenever the core of the actual b has been certified. On these families, b=2M iff 2M is squarefree and 2-dense, yielding the specified equality subsequence. The global forward implication b=2M -> 2M in A380328 was already in the prior partial answer.

## 5. Remaining obstruction

The unrestricted original conjecture is open here. It suffices to prove (C) for every odd core d (a potentially stronger purely finite group assertion); the exponent reduction bounds each fixed support, not all supports. The local subgroup criterion gives additional analytic families but is not universally established. A possible next route is exact coset computation via CRT cyclic unit-group coordinates to test cores with much larger products without allocating memory proportional to d; or a structural proof of all-clean propagation. Do not count this as an original complete solution.
