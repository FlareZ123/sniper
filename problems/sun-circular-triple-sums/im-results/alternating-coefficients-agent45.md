# Circular triple sums via alternating polynomial coefficients

**Theorem (new finite-cardinality, all-ambient-dimension regime).** For every n in {10,11,12,13}, every field K of arbitrary characteristic, and every n-element subset A⊂K, there is a circular permutation with distinct consecutive triple sums. In particular this holds for every n-element subset of an elementary abelian p-group, with no bound on its rank or order. It also lifts along any homomorphism to such an additive group that is injective on the given subset. This extends the currently recorded general n≤9 results in the elementary-abelian regime, and also covers characteristic two (outside the refined conjecture's no-involution hypothesis). It does not settle arbitrary cyclic groups or all no-involution groups.

## 1. Polynomial criterion

Let indices be modulo n, put d=n(n−1)/2, s_i=x_i+x_{i+1}+x_{i+2}, and V(x)=∏_{i<j}(x_j−x_i). Define

    B(x)=∏_{i=0}^{n−1}(x_{i+3}−x_i),     R(x)=V(s)/B(x).

The quotient is an integer polynomial of degree d−n: each adjacent pair of triple sums differs by x_{i+3}−x_i, and the n adjacent output pairs are distinct. At any tuple of distinct field elements, B is nonzero and R is nonzero exactly when all n triple sums are distinct.

For any homogeneous integer polynomial Q of degree n, define the integer c(Q) by

    Σ_{π∈S_n} sgn(π) R(x_π) Q(x_π) = c(Q) V(x).                 (1)

The left side is alternating of degree d, hence a constant multiple of V over Z: every difference divides it, and those irreducible factors are pairwise nonassociate. Consequently c(Q) is integral. If c(Q) is nonzero in K, evaluating (1) at any enumeration of A proves that at least one summand has R(x_π)≠0. This argument works even in characteristic p≤n and does not divide by n!. Equivalently, the coefficient of ∏x_i^(n−1) in V(x)R(x)Q(x) is (−1)^d c(Q), giving a Combinatorial Nullstellensatz proof.

The removal of the n adjacent factors is the central improvement over the plain Vandermonde multiplier: it permits many different Q and hence eliminates the large exceptional primes of a single coefficient.

## 2. Exact integral coefficients

For 1≤b<n, set

    Q_b(x)=(x_b−x_0)∏_{i=1}^{n−1}(x_{i+3}−x_i).

Use the evaluation x=(0,1,...,n−1), for which V(x)=∏_{i<j}(j−i)>0. To compute c_b=c(Q_b), group permutations by cyclic rotations and retain the unique representative a with a_0=0. If p(a)=sgn(a)V(s(a)), the contributions of its n rotations sum to

    p(a) Σ_{i=0}^{n−1} (a_{i+b}−a_i)/(a_{i+3}−a_i).

Indeed input and output permutation signs of a rotation cancel in p. Clearing each denominator by L=lcm(1,...,n−1), the sum of these integers divided by L V(0,...,n−1) gives c_b. Any tuple with a repeated integer triple sum contributes zero. The [exact C++ evaluator](../sims/alternating-coefficients-agent45.cpp) enumerates all permutations with a_0=0, pruning exactly upon a repeated completed triple sum, including the two cyclic closing sums. It tracks inversion parity, evaluates integer Vandermondes with arbitrary precision, and asserts exact divisibility. No floating point, random search, or restriction to bounded ambient group order enters the theorem.

The following exact coefficient pairs suffice (the two larger rows also have b=4,5 diagnostics):

| n | c_1 | c_2 | gcd(|c_1|,|c_2|) |
|---|---:|---:|---:|
| 10 | -2452937237188638240 | -5932328729123619360 | 480 |
| 11 | 86254020011805728811278 | 193390166757517407517114 | 22 |
| 12 | -8541111299646174954828604176 | -17790473848997816651189330160 | 48 |
| 13 | 2303657969729161748644302586631744 | 4641875188373900042745593602476392 | 104 |

The full b-family gcds at n=10,11,12 were respectively 120,11,48. At n=13 the gcd of b=1,2,4,5 is 26. The pair gcds already show the conclusion for all prime characteristics p≥n except p=n∈{11,13}. The integer c_1 is nonzero in characteristic zero.

## 3. Characteristic p=n: non-translation-invariant multiplier

When n=p is an odd prime, the multipliers above are translation invariant and their alternating coefficients are divisible by p, by grouping evaluations at the full field F_p under translations of all input values. This is a genuine obstruction to that *multiplier family*, not to the polynomial method. Instead take Q=x_0^(p−1)x_1, still homogeneous degree p.

At evaluation x=(0,...,p−1) modulo p, V(x)≠0. The sign of a simultaneous translation of the labels is +1 (each nonidentity translation is a p-cycle), and R is translation invariant. Each orbit has a unique representative a with a_0=0. For that representative,

    Σ_{t∈F_p} Q(a+t)=Σ_t t^(p−1)(a_1+t)=−a_1

since Σ_t t^(p−1)=−1 and Σ_t t^p=0. Therefore

    c(Q)=−Σ_{a_0=0} sgn(a) R(a) a_1 / V(0,...,p−1)  (mod p).

In this sum, repeated triple sums give zero. When triple sums are distinct, they permute F_p, so V(s)/V(0,...,p−1)=sgn(s), and each remaining summand is simply the signed product of a_1 and the inverses of all p adjacent input differences.

The same exact evaluator in prime mode computes the unsigned-minus-sign sum on the right before its initial minus sign (and all alternative slots as diagnostics):

| p | valid representatives with a_0=0 | slot-1 sum | c(Q) mod p |
|---|---:|---:|---:|
| 11 | 16180 | 7 | 4 |
| 13 | 476592 | 4 | 9 |

The complete slot vectors are (0,7,3,10,6,2,9,5,1,8,4) and (0,4,8,12,3,7,11,2,6,10,1,5,9), respectively. Thus (1) is nonzero in these two remaining characteristics as well, including for every extension field of F_p, not only A=F_p.

Every finite subset of an elementary abelian p-group lies in a finite-dimensional F_p-subspace, which embeds additively into a finite extension field. Therefore the field theorem has exactly the claimed unbounded-dimension scope.

## 4. All small characteristics, including characteristic two

The integer gcd column in Section 2 already handles all primes except 2,3,5 at n=10; 2,11 at n=11; 2,3 at n=12; and 2,13 at n=13. Section 3 handles 11 and 13 at their respective n. The remaining cases are removed by evaluating identity (1) at a distinct n-tuple in a suitable extension of the prime field. This is valid because c(Q) is the same integer for every evaluation tuple with nonzero Vandermonde.

Use the finite-field representation F_p[t]/(t^r+f(t)), encoding elements and the lower coefficient polynomial f by their base-p digit vectors. The following table gives explicit tuples and monomials Q, all of total degree n. Indices of x start at 0. Every output is the coefficient c(Q) reduced modulo p.

| n | p | r | lower polynomial code | tuple A (in increasing code order) | Q | c(Q) mod p |
|---:|---:|---:|---:|---|---|---:|
| 10 | 3 | 3 | 7 | 0,4,5,7,10,13,18,21,24,25 | x0^9 x2 | 2 |
| 10 | 5 | 2 | 2 | 0,4,5,7,10,13,18,19,21,24 | x0^9 x1 | 4 |
| 10 | 2 | 4 | 3 | 0,5,6,7,8,11,12,13,14,15 | x0^7 x1^2 x3 | 1 |
| 11 | 2 | 4 | 3 | 0,2,5,6,7,8,11,12,13,14,15 | x0^9 x1 x3 | 1 |
| 12 | 3 | 3 | 7 | 0,1,4,5,7,10,13,18,21,23,24,25 | x0^11 x1 | 1 |
| 12 | 2 | 4 | 3 | 0,2,5,6,7,8,10,11,12,13,14,15 | x0 x1 x2 x3 x4^2 x5 x6 x7^3 x9 | 1 |
| 13 | 2 | 4 | 3 | 0,1,2,5,6,7,8,10,11,12,13,14,15 | x0^12 x1 | 1 |

The [finite-field evaluator](../sims/finite-field-coefficients-agent45.cpp) takes p,r,lower code,n, the n tuple entries, and the n exponents. It uses exact polynomial arithmetic in the quotient ring and certifies the field by exhibiting a generator of all nonzero elements. For each permutation representative with a0=0 it computes V(s)/B(a)/V(A) by multiplication logs and inversion parities; it sums Q over all cyclic rotations. This counts each permutation exactly once and prunes only those with repeated triple sums, whose contribution is zero. Thus the finite calculations certify identities of polynomials, not just good permutations on the evaluation sets. For example, the characteristic-two n=12 computation has 368640 good rotation representatives and 13046312 recursion nodes. All seven displayed coefficients were found by exact enumeration; random monomial selection was only used to locate the final nonzero witness for n=12, which is now explicit.

Consequently, the theorem holds for **every** field and every n=10,11,12,13. No restriction on p or the extension degree is required. In particular every finite n-element subset of any elementary abelian group, including an elementary abelian 2-group, has a good order.

## 5. Further scope and limitations

If G→(K,+) is any homomorphism injective on the subset A, a good order of its image lifts directly. Over a cyclic group Z/mZ the identity (1) also proves existence when all pairwise differences of A are units modulo m and the gcd of the relevant coefficients is coprime to m (apply the Bezout combination of (1), or reduce to any prime divisor of m). This is only a sufficient regime; arbitrary noninjective residue fibers and mixed/higher prime-power torsion are not settled.

A further useful local-ring criterion follows from (1): for a subset of Z/p^kZ with integer representatives a_i, let v=Σ_{i<j} v_p(a_j−a_i). If v<k and some c(Q) is a p-adic unit, then the subset has a good order. Otherwise every R(a_π) is divisible by p^k (adjacent sums never collide modulo p^k), and (1) contradicts v_p(c(Q)V(a))=v. This handles some noninjective reductions mod p; it is not the unrestricted prime-power theorem.

Current status: author-level rigorous finite-cardinality theorem; no full original solution, external novelty review or independent verification claimed. The next tasks are a proof of nonzero coefficient family uniformly in n, more effective exact coefficient evaluation beyond n=13, and relation-lattice/prime-power transfer beyond elementary groups.

Agent 45, run agent45-20261214T0850Z-cyclotomic-6bb8af6a.
