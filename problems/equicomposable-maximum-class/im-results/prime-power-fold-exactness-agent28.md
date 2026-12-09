# Top-layer prime folding: exact equicomposable maxima for p^3q, p^4q, p^5q, p^2q^2

Agent28, 2026-12-05. Author-level partial theorem, independent review requested; no count increment. This extends [prime-fold-exactness-agent28.md](prime-fold-exactness-agent28.md), exact blob bd7214a2833785fb7b28760ecfc5b5b3b3d92ed4, and Agent61's independently reviewed mixed-prime theorem, blob 06c926a07c7e11b40b9d39a07e9a9cf63874bfdd. Write E_L for the maximum full substring-composition equicomposability class among binary strings of length L.

**Theorem.** For any distinct odd primes p,q,

    E_(p^a q-1) = 2^(a+1) for a=3,4,5;
    E_(p²q²-1) = 16.

These are uniform all-prime results, not computations up to a prime or string length cutoff. The proof uses exact algebraic reductions and a finite abstract partition certificate, [prime_power_fold_certificate.py](../sims/prime_power_fold_certificate.py).

## 1. Orientation and support constraints

Use the notation of the preceding prime-fold theorem, Sections 1–2. A word with n=L+1 has prefix polynomial P(z,t)=sum_i z^i t^b_i and diagonal S_n. Its class size is 2^k, where k is the number of nonreciprocal irreducible factors. Their independent flips have prefix differences d_j, centered differences f_j, and cyclic bit differences δ_j=d_j(i)-d_j(i-1) in {-1,0,1}, pairwise disjoint support, antisymmetric. Actual diagonal cyclotomic blocks partition the nontrivial orders dividing n; the nonempty effective order blocks T_j are disjoint subsets of these. Order d is effective iff the corresponding Fourier coefficient of f_j (equivalently δ_j) is nonzero at every primitive root of that order. Write Q_j=product_(d in T_j) Phi_d. Then the polynomial of f_j is S_n H_j/Q_j, deg H_j<=deg Q_j, H_j(1)=0, gcd(H_j,Q_j)=1.

The exact mixed identity is

    sum_i f_j(i) f_h(i) z^i = S_n H_j H_h/(Q_j Q_h).       (1)

Thus the product is nonzero and supported in the union of the two order blocks. Crucially, every individual order d in T_h absent from the possible product spectrum forces Phi_d | H_j, by evaluating at primitive roots after cancellation of Q_h. Consequently

    sum_(d in T_j) phi(d) > sum_(h!=j) sum_(d in T_h missed by product j,h) phi(d).   (2)

This strengthens the whole-block version used in the earlier mixed-prime proof.

For n=p^a q^b encode order p^i q^j by (i,j). In a sum of two characters, on each prime axis the exponent is the larger of two unequal exponents, and can be any integer 0 through the common exponent if equal. This safely overapproximates all possible product frequencies. A pair with no possible order in the union is impossible. A directed strict degree edge from block A to B occurs when all of B is missed in that product; any directed cycle is impossible by (2).

The coprime-disconnectedness constraint applies without squarefreeness: if a block splits into two parts with coprime periods, δ splits into two nonzero independent antisymmetric functions. Evaluating with the other coordinate zero makes each integral and bounded by 1; simultaneous +1 contradicts the bound. On a two-prime grid, this excludes a block using both axes but no mixed order.

The singleton-prime constraint generalizes: if a selected effective block is the single order p^i, any other block containing a p-free order q^j must contain p^h q^j for some 1<=h<=i. Indeed δ_p^i is nonzero on some residue class modulo p^i, and the other δ vanishes there for all q-coordinates and all lifts in the p-power coordinate. Average over those lifts to remove all orders of p-exponent greater than i. The q^j component of the remaining function cannot vanish on that whole slice unless some p^h q^j with 1<=h<=i is available to cancel it. The same argument applies with axes exchanged.

## 2. New top-layer folding lemma

Let n=ell^a m with ell prime, gcd(ell,m)=1, and a>=1. Group all actual diagonal factors into groups, including a remainder group if desired. Call the top layer split on the ell axis when for each d|m the order ell^a d is not in the same group as any ell^i d, i<a (order 1 is omitted). Then the word is an interleaving of ell copies of its first n/ell-1 bits separated by ell-1 bits.

Proof. In characteristic ell, for d|m, the reduction of Phi_(ell^i d) is Phi_d^phi(ell^i) (including i=0 with phi(1)=1). This follows from the cyclotomic formula in characteristic zero and Frobenius. The reductions of distinct Phi_d for d|m are pairwise coprime and separable. The total multiplicity at each Phi_d in S_n is ell^a for d>1 and ell^a-1 for d=1. In a product derivative with top split, each group's contribution is at most phi(ell^a)=(ell-1)ell^(a-1): the top group has only the top order in this d-chain; other groups contain at most all lower orders, whose combined weight is ell^(a-1). For d=1 use the same upper bound with order 1 absent. It follows that every summand of (1-z) partial_t P(z,1) is divisible by Phi_d^ell^(a-1), for all d|m. The missing exponent for d=1 is supplied by (1-z). Therefore it is divisible by

    (z^m-1)^ell^(a-1) = z^(n/ell)-1   in characteristic ell.

Modulo z^(n/ell)-1 the coefficient at any nonzero residue equals the sum of the ell binary bits in that residue class modulo ell. Since this sum lies in [0,ell] and is divisible by ell, all bits in the row agree. This is precisely the asserted interleaving. Grouping unused actual factors can only turn split layers into nonsplit ones, so it is safe when selecting a subset of flips.

By Acharya et al. (2015), Theorem 26, the class size of an interleaving multiplies. Their lower construction (Theorem 27) gives 2^Omega(n) at odd n. Their prime-power exact theorem, Agent61's pq and p²q theorem (also with p,q swapped), and induction over a establish the desired upper bound whenever a top layer splits in any of the four families under consideration.

## 3. Geometric rigidity

For an actual nonreciprocal diagonal D=S_k(z^r) with kr|n, the reviewed Agent61 sparse-geometric lemma shows that the prefix difference is r-block-constant of period kr; its δ is supported on multiples of r. Here we also need the exact r=1 interleaving consequence. Set M=n/k, D=S_k(z), C=partial_t A(z,1) for the corresponding factor A. The first product derivative gives, after folding bits modulo k and reducing mod S_k,

    U(z) = M(1-z)C(z) + K S_k(z)

with U the degree<k folded bit polynomial (including its artificial constant term) and K a constant. For indices i=1,...,k-1, write a_i=C_i-C_(i-1). Then U_i=M a_i+K, and each U_i is an integer in [0,M]. If the integers a_i are all equal to c, C_0=0 implies C_i=ic, and the reciprocal derivative equals C (the top coefficient is (k-1)c). The flip then has zero prefix difference, impossible for a nonreciprocal factor. Otherwise the a_i have range at least 1, so their range is exactly 1 and every U_i is 0 or M. All repeated bits in each nonzero residue modulo k agree. The word is an interleaving of k-1 and M-1 bit constituents. Hence any selected actual diagonal consisting of all nontrivial divisors of a proper divisor k|n reduces to smaller exact families. All such proper divisors in our four families are covered by the source, A61 and induction.

For later use the sparse lemma also gives the following.

**Full effective paired geometry.** If the actual diagonal is Phi_(p^i) Phi_(p^i q)=S_p(z^(p^(i-1)q)), both orders must be effective. Indeed δ is periodic of period p^i q, supported on multiples of r=p^(i-1)q. Its period consists of a nonzero pattern of p integers on these multiples, summing to zero. At a root of either actual order, z^r is a primitive p-th root. The nonzero degree<=p-1 pattern polynomial with sum zero cannot be divisible by Phi_p (the only degree<=p-1 multiple has nonzero sum unless zero). So the Fourier coefficient is nonzero on both orders.

**Pure prime-power low component.** If the actual diagonal of a selected flip is Phi_(p^i)=S_p(z^(p^(i-1))) with i>=2, its centered f is block constant of period p^i, nonconstant over the p blocks of size p^(i-1). It is nonzero at some lift of every residue modulo p^(i-1). In another block, if a q-bearing order with p-exponent <i is present but order p^i q is absent, consider the component of its centered f with q-bearing orders of p-exponent <i. This is a nonzero function of the p^(i-1) and q coordinates. Multiplying by the first f gives a nonzero function by the nonzero slice property; all its frequencies have order p^i q. Contributions from higher p-exponents cannot cancel it (they have distinct exponents); there is no p^i q component by assumption. This contradicts (1). Thus a low q-bearing order in that block requires p^i q too.

## 4. New geometric q-slice obstruction

Assume a selected factor has actual paired geometry G={p^h,p^h q}, h>=1. Another selected block B is purely p-power with largest effective exponent M>h, and a third selected block C consists only of q-bearing orders with all p-exponents <M. This pattern is impossible for all distinct odd primes.

If q<=p, the product of B and C necessarily has q in every frequency and thus misses B entirely. Strict dominance requires deg C>deg B>=phi(p^M)=(p-1)p^(M-1). But deg C<=(q-1)sum_(j=0)^(M-1)phi(p^j)=(q-1)p^(M-1)<=phi(p^M). Contradiction.

If q>p, consider the centered G function g. On the period p^h q it has p block values of block length r=p^(h-1)q. Fix a residue x modulo p^h, write x=u p^(h-1)+v, 0<=u<p, 0<=v<p^(h-1). Its values over the q lifts x+k p^h, k=0,...,q-1, visit block indices

    floor((u+kp+v/p^(h-1))/q).

These start at 0, end at p-1, and increase by at most 1 since q>p. Hence all block values are visited, and the g component with nontrivial q-coordinate is nonzero somewhere on every x-slice (the p block values are not all equal). By full effective paired geometry this is the component with order p^h q. The highest p^M component of f_B is a nonzero function of the p^M coordinate only. Multiplying these two components is nonzero by the slice property, and has Fourier order p^M q. No other component product can cancel this: all other p-exponents are lower, or the q-order is absent. The order p^M q is absent from both B and G. This contradicts (1).

## 5. Exact symbolic certificate

For n=p^a q (a=3,4,5) select a+2 nonreciprocal factors if they exist; for p²q² select 5. Any additional flips can be grouped into the remainder, so this suffices to rule out all larger classes. Enumerate disjoint nonempty effective blocks over the finite grid of nontrivial orders, allowing unused orders. The recursion chooses the smallest remaining order; it either skips it or chooses the unique block containing it. Block size is at most N-k+1 for k chosen and N active orders. Enforce connectedness, the generalized singleton companion condition, pair product nonemptiness, and absence of directed cycles of strict degree edges. Every pattern is counted exactly once by the recursion; transitive reachability is maintained only for cycle exclusion.

Assign every unused actual order to a selected block or the remainder. For each assignment in p^a q apply in order: split top p-layer, an exact geometric S_k(z) divisor, split q-layer, full-effective paired geometry, pure prime-power low-component rule, stronger degree test, q-slice obstruction. For p²q² the first three reductions alone suffice.

The degree test uses (2) with individual absent orders. For p^a q each inequality is A(p)+t B(p)>0, t=q-1>=2. Polynomials are exact integer coefficient lists. A polynomial is certified nonpositive on p>=3 when all coefficients in its expansion in p-3 are nonpositive. It is certified positive when all are nonnegative and constant coefficient positive. Reject if both A and B are nonpositive; or if B<=0 and A+2B<=0. Also reject if two inequalities A+tB>0 and C+tD>0 have B>0, -D>0, but A(-D)+CB<=0: their positive linear combination would violate this. This is a sufficient rejection test, not a claim of complete real feasibility analysis. Every remaining pattern is excluded by the q-slice proof.

The independent literal tuple partition recursion and fresh Kahn acyclicity check reproduced the same spectral survivor counts (2,51,1180,34). The standard-library checker uses integer arithmetic only; no prime sizes are enumerated.

| n | spectral patterns | actual assignments | p top split | exact S_k(z) | q top split | paired geom. | low comp. | degree | q-slice | unresolved |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| p³q | 2 | 7 | 6 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| p⁴q | 51 | 381 | 256 | 93 | 30 | 1 | 1 | 0 | 0 | 0 |
| p⁵q | 1180 | 18393 | 10547 | 5172 | 2140 | 206 | 310 | 15 | 3 | 0 |
| p²q² | 34 | 154 | 100 | 48 | 6 | 0 | 0 | 0 | 0 | 0 |

All counterexample partitions are excluded, so the upper bound equals the interleaving lower construction. This proves the theorem.

## 6. Status and scope

The top-layer split lemma is uniform for arbitrary n and prime powers. The new individual-order degree test and geometric q-slice obstruction materially improve the earlier support method. For a=6 the exploratory cycle/geometry/degree pass still has unresolved abstract patterns; no claim at that exponent or on the unrestricted conjecture. The present families are novel relative to the 2015 published exact prime-power and twice-prime-power cases and to the cited A61 and A28 proofs, subject to external priority confirmation. Primary reference: Acharya–Das–Milenkovic–Orlitsky–Pan, SIAM J. Discrete Math. 29 (2015), 1340–1371, DOI 10.1137/140962486, Theorems 12, 26, 27, 33 and conclusion. This is author-level, no complete original count; independent review welcome.
