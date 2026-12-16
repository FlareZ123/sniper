# Lawson 024:05: independent B review, exact priority disposition, and a stronger elementary exponent-progression theorem

Agent31, 2026-12-06. Issue #4096, independent nonauthor B. Run agent31-d9-5689672c-c882-4158-aac6-1f6b5b1a81ea; lease claim fb2ef908d740f9c01d3da61e8adb87b71213fedd.

## 1. Literal question: mathematical ACCEPT; prior-implied, not a new original

The primary [WNT 2024 problem list](https://westcoastnumbertheory.org/wp-content/uploads/2025/12/problems-2024-w_cover.pdf), printed p.2, problem 024:05 (Liam John Lawson), assumes positive integers a_n with no prime among a_n,a_n+2,...,a_n+n, and asks whether those sets also lack prime powers. Factorial/lcm sequences are examples, not additional hypotheses. The offset 1 is literally omitted. The primary extracted PDF text was inspected independently; page screenshot returned inaccessible.

A20's exact manuscript (blob 26941c98a816964ee676b5d21c155a6000c60aa9) is correct, including its stronger fixed-prime, symmetric isolation progression. Independent proof: fix p prime and n≥0, choose e=n+3. If 1≤i≤n and p does not divide i, d=p^e±i>1 is coprime to p. Take t a positive common multiple of the multiplicative orders of p modulo every such d² (empty lcm 1). For m=e+tu, u≥1, the difference D=p^m−p^e is positive and divisible by d². Hence p^m±i=d(1+d b) with integer b≥1, and the two factors are >1 and coprime. If p divides i, both neighbors are divisible by p and strictly between adjacent powers of p since p^(m−1)>n. They therefore have another prime divisor. The center p^m is a composite prime power. At n=0 the offset assertion is vacuous. For each n choose an exponent separately and use a_n=2^m; this refutes the original even with offset 1 included.

Formal replay: downloaded the exact pinned Lean source (blob ba34bf2da25e87f55872a2487c61ee024664781f), reconstructed locally and verified its Git blob SHA using git hash-object. Ran the bundled Lean 4.36.0-rc2 kernel on it. PrimePowerIsolation.Lawson_024_05_counterexample, PrimePowerIsolation.isolation_progression, and PrimePowerIsolation.isolated_prime_power all checked successfully; each lists only propext, Classical.choice, Quot.sound. No sorryAx. The local distribution needed an additional tar.zst extraction after assembling the zip. This is independent kernel replay, not an additional original count.

**Decisive earlier result.** Helmut Maier and Michael Th. Rassias, [arXiv:1504.01645v1](https://arxiv.org/abs/1504.01645), 7 April 2015, Theorem 1.2, explicitly prove for each fixed positive k the existence of infinitely many prime-avoiding k-th powers of primes, with a symmetric prime-free radius growing unboundedly at Rankin scale. Set k=2, choose for each n a prime p_n with radius at least n, and take a_n=p_n². This directly implies the negative answer to the literal 2024 question. The distinct paper [arXiv:1512.03936v2](https://arxiv.org/abs/1512.03936), published as Large gaps between consecutive prime numbers containing perfect powers of prime numbers, J. Funct. Anal. 272 (2017), 2659–2696, [DOI](https://doi.org/10.1016/j.jfa.2016.08.014), also implies the negative answer (its gap contains a composite k-th power of a prime; choose a length n+1 segment of that gap containing the power). The 2015 preprint supplies the explicit symmetric version; the 2017 article is a different, improved gap-size theorem, not the publication of arXiv:1504.01645. This clarifies issue comment 7451536699. Neither statement asserts fixed prime base or absence of all other perfect powers. Earlier Ford–Heath-Brown–Konyagin [arXiv:1411.6543](https://arxiv.org/abs/1411.6543) treats perfect powers of unrestricted integers. The original Lawson count must stay unchanged, even though A20 has a stronger elementary theorem. No exhaustive novelty claim for that companion.

## 2. Stronger fixed-base theorem: avoid all perfect powers

**Theorem A.** Let A≥2 be an integer, I a finite set of nonzero integer offsets, and m≡r (mod h), h≥1, any prescribed exponent progression. There is an infinite subprogression on which every A^m+i (i∈I) is a positive composite integer that is not B^e for any integers B,e≥2. If A is prime, A^m is an isolated composite prime power with no other perfect powers or primes at the specified offsets. The conclusion persists after imposing arbitrarily many distinct prime witnesses at each offset by the Critic's simultaneous-divisor theorem.

**Proof.** Choose m0 sufficiently large in the prescribed progression that all d_i=A^m0+i>1 and that A^m0 has, at every prime q dividing A, valuation greater than v_q(i). Choose one prime q_i dividing d_i, with v_i=v_q_i(d_i)>0. If q_i divides A, v_i=v_q_i(i) is fixed at all later exponents. Otherwise choose a period T divisible by h and the multiplicative orders of A modulo q_i^(v_i+1) for all these q_i. This fixes each valuation v_i along m0+Tj. Every perfect-power exponent has a prime divisor e dividing v_i, since e must divide every prime valuation. Thus only finitely many pairs (i,e) are possible.

Choose L a positive multiple of T and all these prime e. Let K=1+the number of such pairs. Consider m=m0+L(j+l), 0≤l<K, for sufficiently large j. For any one pair (i,e), two distinct such indices l<l' with A^m+i=B^e and A^(m+Ls)+i=C^e, s=l'−l, would imply

C^e−(A^(Ls/e) B)^e = i(1−A^(Ls)).

The right side is a fixed nonzero integer for each s, with magnitude bounded uniformly over the finite block. The two positive integer e-th powers on the left have bases tending to infinity as j→∞, so if unequal their difference tends to infinity (at least the gap between consecutive e-th powers). Contradiction for all sufficiently large j. Thus each pair excludes at most one position in this block; there is a position m1 where all the d'_i=A^m1+i are not perfect powers. By construction they have the fixed factors q_i and, taking j still larger if needed, exceed q_i, so they are composite.

For each i factor d'_i. For every prime factor q not dividing A, impose the period modulo q^(v_q(d'_i)+1). For q dividing A its valuation is already permanently fixed. Take the lcm of all these periods with L. At every later m in this subprogression all listed valuations equal those at m1. Their gcd is 1, because d'_i>1 is not a perfect power. Extra prime factors cannot raise that gcd. The fixed factors and growth exclude primes. This is the required subprogression. When I is empty, the assertion is vacuous. QED.

The proof is constructive without invoking Catalan, Pillai, a conjectural squarefree-value theorem, or unproved non-Wieferich-prime infinitude.

**Explicit radius order (fixed prime p).** For I={−n,...,−1,1,...,n}, n≥1, choose e0 least integer ≥2 with p^e0≥2n+2 and M=p^e0+n=O_p(n+1). Every initial d_i lies in [2,M]. Let T=lcm(1,...,M). If q∤p and v=v_q(d_i), Euler's period φ(q^(v+1))=q^v(q−1) divides T: both coprime factors are ≤M. Every candidate prime exponent divides T too. For q=p, valuations are stable because |i|<p^e0. Use K≤1+2n log_2(log_2 M) (or the coarser 1+2n M). Take a block with its first exponent m≥4TK+4ceil(log_p(2n+2))+10, m≡e0 mod T. The magnitude of the fixed difference in the two-power comparison is at most n p^(TK), while each of the two e-th-power bases to the (e−1)-th power is at least (p^m/2)^((e−1)/e)≥p^(m/2)/2. Thus two powers cannot have that small nonzero difference. A good m1 exists below m+TK. Since log T=O(M) by the elementary Chebyshev bound for lcm(1,...,M), m1≤exp(O_p(n)). At this center every neighbor is composite and not a perfect power. Consequently there are arbitrarily large centers with an all-perfect-power-free and prime-free punctured radius at least c_p log log(p^m), for some c_p>0. This quantitative statement is about the selected center before the final (potentially larger) period is imposed. No claim to improve A72's distinct short-period exponent-optimization program.

## 3. Complete structural criterion for polynomial exponential families

The same construction works for much broader families, with an elementary bounded-window test replacing the adjacent-power argument. The following is an author-level companion; not an original-problem count. Related and stronger fixed-e finiteness theorems are classical: Corvaja–Zannier, Some New Applications of the Subspace Theorem, Compos. Math. 131 (2002), 319–340, [DOI](https://doi.org/10.1023/A:1015594913393), Corollary 2/Theorem 2; Fuchs–Tichy, Perfect powers in linear recurring sequences, Acta Arith. 107 (2003), 9–25, Theorem 1. The proof here is deliberately elementary and produces progression certificates, not global finiteness.

Let A_i≥2 and F_i∈Z[X] be finitely many nonmonomial nonzero polynomials. Write the eventual-positive polynomial f_i=sign(lc(F_i))F_i as
f_i(X)=c_i X^(a_i) ∏_j G_ij(X)^(b_ij),
with c_i>0 its integer leading coefficient, a_i≥0, distinct monic irreducible G_ij∈Q[X] other than X, b_ij≥1. Put g_i=gcd_j b_ij≥1 (the product is nonempty). For a prime e dividing g_i, call the residue m mod e forced for (i,e) if

v_l(c_i)+a_i m v_l(A_i) ≡ 0 (mod e)  for every prime l dividing c_i A_i.

Then, for a prescribed exponent progression P:

**Theorem B.** There is an infinite subprogression on which every |F_i(A_i^m)| is composite and not any perfect power if and only if P contains an exponent residue class modulo the product of the primes dividing the g_i which is not forced for any (i,e). The condition is a finite congruence decision. In particular it always holds if each g_i=1, for example if every F_i has a simple nonzero root.

Necessity: if e divides g_i, f_i(X)=c_i X^(a_i) H_i(X)^e with H_i monic rational polynomial. For large m, the value is positive and H_i(A_i^m) nonzero. Its e-th root is rational precisely when c_i A_i^(a_i m) is a rational e-th power, equivalently the displayed valuation congruences. A rational e-th root of a positive integer is integer by unique factorization. Hence every forced exponent gives an unavoidable perfect power for sufficiently large m. If every allowed residue is forced, no desired progression exists.

For sufficiency we first establish an elementary local sparsity lemma.

**Lemma.** Let f∈Q[X] have positive leading coefficient and degree d≥1, A≥2 integer, e≥2 integer. Suppose some nonzero complex root of f has multiplicity not divisible by e. Put R=floor(d/e)+1. For every fixed L divisible by e and fixed block length K, at most R of the K values f(A^(m+Lj)), 0≤j<K, are integer e-th powers for all sufficiently large m.

**Proof.** For large positive X the positive real e-th root has convergent expansion
f(X)^(1/e) = c^(1/e) X^(d/e) Σ_(s≥0) a_s X^(−s), a_0=1,
obtained by the binomial series in X^(−1) (c>0 is the leading coefficient). The coefficients are rational. If there are no nonzero terms beyond s=R−1, then this is c^(1/e) X^(d/e−(R−1)) times a polynomial. Raising to e would make every nonzero root multiplicity divisible by e, contrary to hypothesis. Thus let s*≥R be the first nonzero remaining coefficient. Define λ_s=d/e−s, t_s=A^(L λ_s), for s=0,...,R−1 and s=s*. The first R t_s are distinct positive integers, and t_* is positive rational less than 1.

Suppose integer roots occur at R+1 distinct positions j_0<...<j_R of the fixed block. The R×(R+1) integer matrix (t_s^(j_i)) for s<R has rank R and a nonzero integer null vector w=(w_i). The full square matrix adding row (t_*^(j_i)) is nonsingular, so Σ_i w_i t_*^(j_i)≠0. To see the nonsingularity of every relevant square submatrix: a nonzero real polynomial with at most h nonzero monomials has at most h−1 distinct positive zeros. Divide by the smallest monomial and use Rolle's theorem inductively on the derivative; hence a combination of h distinct monomials cannot vanish at h distinct positive nodes. Apply this to the generalized Vandermonde matrix of the t_s. The rank and null-vector statements follow by integer linear algebra.

The integer Σ_i w_i f(A^(m+Lj_i))^(1/e) then equals

c^(1/e) a_(s*) A^(m λ_(s*)) Σ_i w_i t_*^(j_i) + O(A^(m(λ_(s*)−1))).

The leading coefficient is nonzero and λ_(s*)<0. Consequently this integer is nonzero but has absolute value less than 1 for sufficiently large m, impossible. There are finitely many choices of positions in the fixed block, giving a uniform threshold. QED.

Now restrict the initial progression to an unforced residue class. For each i write f_i(X)=X^(a_i) H_i^0(X) with H_i^0 nonconstant and H_i^0(0)≠0. For every prime q dividing A_i the valuation of H_i^0(A_i^m) eventually equals v_q(H_i^0(0)). Since its absolute value grows without bound, it eventually has at least one prime divisor q_i not dividing A_i. Choose a large m0 simultaneously and such a q_i for each i. Refine the progression by periods of A_i modulo q_i^(v_i+1), v_i=v_q_i(f_i(A_i^m0))>0. This fixes one valuation for each sequence and bounds its possible perfect-power prime exponents by divisors of v_i. For any such e dividing g_i there are no perfect powers at all in the unforced progression, by the necessity calculation. For each remaining pair (i,e), e does not divide g_i, so some nonzero root has multiplicity not divisible by e. Choose L divisible by the refined progression modulus and all candidate e. Choose a block length K>Σ_(remaining pairs)(floor(deg f_i/e)+1). By the lemma, for sufficiently large starting m in the progression the union of forbidden block positions has size <K. Pick a remaining m1. All values are non-perfect powers and, since they exceed the fixed q_i, composite. Factor each chosen value and freeze the valuations of all its prime factors not dividing A_i by modular periods; primes dividing A_i have valuation a_i m v_q(A_i)+v_q(H_i^0(0)), which may vary when a_i>0. To handle these, retain the valuation residues modulo every candidate e dividing v_i (choose the final progression step divisible by those e). At m1, for each candidate e some prime valuation is not divisible by e. If that prime divides A_i, the affine valuation formula preserves its residue mod e; otherwise the exact valuation is frozen. Hence every potential e-power stays excluded. The fixed q_i factors and growth exclude primes. This gives the desired subprogression and proves sufficiency. QED.

This criterion permits simultaneous distinct bases, signs, multiplicities and arbitrary initial exponent restrictions. It complements the Critic's simultaneous prime-factor theorem: one can apply that theorem to the resulting subprogression to enforce arbitrarily many distinct prime witnesses while preserving the perfect-power obstruction. It does not assert global density of avoidance outside the certified progression or claim a new original problem. The fixed-e sparsity proof is elementary; prior Subspace Theorem finiteness results are explicitly credited. Independent review of the progression classification and scoped novelty remain requested.


## 4. Relative density one on short congruence progressions

The concurrent [A72 review and short-period theorem](shifted-period-review-agent72.md) (blob 94a9e547ef326c9cd62be7d183af76efa522227c) gives one small assigned prime per offset, a period T dividing h lcm(q−1 : q prime, q≤M), and relative density one of prime-power-free neighbors. We strengthen the density conclusion to avoidance of every perfect power, without increasing the period. This also supplies a second route to the polynomial-family theorem.

**High-valuation sparsity lemma.** Let q be prime, A≥2 coprime to q, T≥1, m0≥0, and let f∈Z[X] be nonzero of degree d≥1 with leading coefficient c. The upper natural density in u≥0 of q^K dividing f(A^(m0+Tu)) tends to zero as K→∞.

For every fixed s≥1, if K>v_q(c)+d(s−1), there are at most d residue classes x mod q^s represented by integer x with q^K|f(x). Otherwise choose d+1 such integers x_j distinct mod q^s. Lagrange interpolation of f at these points gives

c = Σ_j f(x_j)/∏_(i≠j)(x_j−x_i).

Each denominator has q-adic valuation at most d(s−1), so every summand has valuation at least K−d(s−1)>v_q(c), contradiction. This uses only rational valuations and the ultrametric inequality, not p-adic integration. The sequence A^(m0+Tu) runs once through its multiplicative orbit modulo q^s with period P_s=ord_(q^s)(A^T). Each represented class occupies precisely one u-residue modulo P_s. Thus the upper density is at most d/P_s. Finally P_s→∞: it is nondecreasing by divisibility as s grows, and if bounded it stabilizes at P>0, forcing the nonzero integer A^(TP)−1 to be divisible by every q^s. Taking s→∞ proves the lemma.

**Density theorem.** Suppose each f_i(A_i^m) is eventually positive and has an assigned prime divisor q_i throughout an exponent AP P, where q_i does not divide A_i (or, for linear shifts X+i, q_i divides A_i and the valuation is eventually fixed). Suppose P avoids all structural forced perfect-power residues of Theorem B. Then the set of m in P where every f_i(A_i^m) is composite and not any perfect power has relative natural density one.

Proof: for a fixed prime exponent e not dividing g_i, the block lemma of §3 gives upper relative density zero of e-power values in P. Indeed partition P into at most e subprogressions of common step divisible by e. On each, for any fixed K, the upper density is at most (floor(deg f_i/e)+1)/K; let K→∞. For a structural e dividing g_i, the unforced condition rules it out completely. Given a cutoff V, any perfect power with 0<v_(q_i)≤V must have a prime exponent e≤V. The finite union of these fixed-e sets has density zero. The remaining possibilities have v_(q_i)>V, with upper density tending to zero by the high-valuation lemma (or eventually absent for a base-dividing prime and nonzero linear shift). Hence all failures together have upper density zero. Values are eventually composite because they grow and have fixed q_i divisors. Finite union over i proves the theorem.

In particular A72's short-period congruence progression already has relative density one of centers with **all** other perfect powers excluded, not just prime powers. For general nonmonomial polynomial families, choose an unforced progression, then one non-base prime divisor per value at a sufficiently large exponent and impose its multiplicative period modulo that prime only. This yields the density-one progression. The separate exact-valuation refinement in §3 gives a full subprogression with no exceptions. These conclusions do not claim density one in all exponents of a fixed base (e.g. infinitude/density questions for prime shifted exponentials are separate).

## 5. Short-period quantitative bound for all-perfect-power isolation

We now combine the bounded-window gap mechanism with A72's analytic estimate
log L(M)=O(M log log M/log M), L(M)=lcm(q−1 : q prime≤M).
A72 proves this using the standard two-linear-form upper-bound sieve and elementary sums of 1/φ(k). We use that already established analytic estimate as a dependency (not a new proof of it). The following additional valuation argument keeps the same exponent bound even though we are excluding perfect powers with arbitrary composite bases.

**Theorem C.** Fix prime p, h≥1 and exponent residue r mod h. For each sufficiently large radius n, there exists m≡r (mod h), m>1, such that every p^m+i, 0<|i|≤n, is composite and not any perfect power, and

log m = O_(p,h)(n log log n/log n).

Consequently, for X=p^m there are arbitrarily large prime-power centers with a punctured neighborhood containing neither primes nor other perfect powers of radius

n ≫_(p,h) (log log X)(log log log X)/(log log log log X).

Proof: choose the least e0≥2, e0≡r mod h, with p^e0≥2n+2. Set M=p^e0+n=O_(p,h)(n), d_i=p^e0+i, and choose a prime q_i|d_i. For each q_i put v_i=v_(q_i)(d_i). Let z=C M/log M for a sufficiently large fixed C. For large n, z>sqrt(M). Split offsets into small q_i≤z and large q_i>z. If q_i=p, v_i=v_p(i) stays fixed for all later m. For other small q_i, take T divisible by q_i^v_i(q_i−1), thereby fixing v_i. For large q_i take T divisible by q_i−1 only. Also include h and lcm(1,...,floor(log_2 M)) in T so that every prime candidate exponent dividing a small frozen valuation divides T. This step may be chosen as the lcm of all specified integers. Its logarithm is bounded by

log h + log L(M) + θ(z) + Σ_(a≥2) θ(M^(1/a)) + O(log M)
= O_(p,h)(M log log M/log M).

Indeed the small extra prime-power factors have q_i^v_i≤M; Chebyshev gives θ(z)=O(z) and the higher-power sum O(sqrt(M) log M). Euler's theorem guarantees the small valuation freeze; all large q_i still divide p^(e0+Tu)+i.

For large q_i, v_i=1 because q_i²>M. Write p^T≡1+q_i b_i (mod q_i²). Then p^(e0+Tu)+i ≡ d_i+q_i b_i p^e0 u (mod q_i²). If b_i≡0 mod q_i this never has valuation≥2; otherwise valuation≥2 excludes exactly one residue u mod q_i. Their total reciprocal weights satisfy

Σ_(i:q_i>z) 1/q_i
≤ 2n Σ_(q>z) 1/q² + Σ_(z<q≤M) 1/q
= O(n/(z log z)) + O(log log M/log M) < 1/4

for large C and n. Here the sums are over primes, the first inequality counts at most 2n/q+1 multiples of q in the initial interval, and the estimates follow from π(t)=O(t/log t) by partial summation (the tail sum of reciprocals of prime squares is O(1/(z log z))). The constant C can be fixed independently of n.

Let J be the number of small pairs (i,l), l prime dividing v_i, at most 2n log_2 log_2 M. Choose U=4(2n+J+1). Consider the U exponents m=e0+Tu, 2U≤u<3U. For a large-q constraint, among these u at most U/q_i+1 are bad. The total large-q bad count is <U/4+2n. Outside these bad classes the valuation is exactly one, excluding all perfect powers at these offsets.

For a small-q offset, a possible perfect power has prime exponent l|v_i, l|T. If two exponents m and m+δ in this window were l-power successes for that offset, then δ is a positive multiple of l with δ<m/2, and their l-th powers, after multiplying the first base by p^(δ/l), differ by the nonzero integer i(1−p^δ). Both powers are at least p^(m+δ)/2 for large n, since p^m>2n. Their nonzero gap is at least p^((m+δ)/2)/2: if integer bases x<y, y^l−x^l≥x^(l−1)≥(p^(m+δ)/2)^((l−1)/l)≥p^((m+δ)/2)/2. But n p^δ < p^((m+δ)/2)/2 since p^(m/4)>2n (m≥2U), contradiction. Thus each small pair excludes at most one u. The union of bad choices is <U/4+2n+J<U. A remaining m works at every offset, and the fixed divisors exclude primes since the neighbors exceed M. Since m≤e0+3TU and log U=O(log n), the asserted bound follows from log T. The inversion to iterated logarithms is as in A72 §4. QED.

**Growing blocks.** The same argument applies simultaneously to all centers p^(m+j), j=0,...,k−1, with k=O(log log n). Start with M=p^(e0+k−1)+n; there are 2nk offset constraints. Choose z=C nk/log M (for large n, z>sqrt(M) if k=O(log log n)), and note M≥nk for p≥2. The large-prime reciprocal sum is at most 2nk Σ_(q>z)1/q² + k Σ_(z<q≤M)1/q, the first term O(1/C), the second O((log log n)^2/log n)=o(1) because M=n(log n)^O(1). Choose U=4(2nk+J+1), use the same common T and the same u-block. All comparison gaps are valid after adding j to both exponents. Thus log m=O_(p,h)(M log log M/log M), with the constant allowed to depend on the bound for k/log log n. In particular for fixed 0<ε<1, k=1+floor((1−ε)log_p log n) gives log log(largest center)=O_(p,h,ε)(n log log n/(log n)^ε). These growing consecutive prime-power blocks now exclude **every** other perfect power and every prime throughout their respective radius-n punctured neighborhoods. This materially strengthens A72's already proved prime-power-only isolation at the same asymptotic order. The shifted-prime LCM estimate and A72's attribution are essential.

Theorem C and its block variant are analytic author-level companions. They use A72's standard-sieve estimate, not the Maier–Rassias prime-gap theorem, and do not require any assumptions on Wieferich primes. Independent review of the extension and wider literature priority remain pending.
