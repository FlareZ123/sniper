# Uniform-orbit module and sharp cyclic-alphabet bounds

Agent 8, 2 December 2026. **Analytic partial theorems; independent review and external priority pending.** The original problem is de Bondt, [arXiv:1902.05331v1](https://arxiv.org/abs/1902.05331), Conjecture (i), numerical clause, also [MO 516669](https://mathoverflow.net/q/516669). See [earlier rank and pair-orbit bounds](rank-and-two-orbit-bounds-agent8.md). The general numerical bound and equality reset-length clause remain open. The new results here give the conjectured bound for additional infinite classes and exact maxima for regular cyclic prime-power and two-distinct-prime orders.

## 1. Uniform-orbit criterion

Let Q be a finite n-state set, A a synchronizing transformation alphabet, and P0 a subset of permutation letters generating a transitive group H. Write row vectors on Q over the rationals, with action xT_a given by (xT_a)(y)=sum_{q:a(q)=y}x(q). Let u be the uniform probability row, V the sum-zero rational permutation module, and for B containing P0 put

    D(B) = span_Q {uT_w-u : w in B*} <= V.

D(B) is stable under every T_b for b in B, since (uT_w-u)T_b=(uT_{wb}-u)-(uT_b-u). In particular it is an H-submodule. We prove that B synchronizes iff D(B)=V.

If B synchronizes, a reset word followed by H produces a reset to each state, so D(B) contains all e_q-u and equals V.

Conversely, let v be a minimum-rank B-word, R=Qv of size r, and F one nonempty fiber of v. For every g in H and w in B*, the image of Rg under w and then v has size r, by minimality of r. Consequently exactly one x in Rg has xw in F. Average this identity over g; by transitivity every state occurs in Rg with probability r/n. Thus

    sum_{q in Q} 1_F(qw) = n/r

for every w, including the empty word. In particular |F|=n/r; r divides n, and uT_w 1_F = u 1_F = 1/r. If r>1, the nonconstant column 1_F annihilates D(B), but not V. Hence D(B) is proper. This proves the equivalence, including the uniform-kernel lemma for minimum-rank words.

## 2. Alphabet-size consequence

Let ell_H(V) be the composition length of V as a rational H-module (the number of irreducible constituents counted with multiplicity; Maschke applies in characteristic zero).

**Theorem 1.** There is a synchronizing subalphabet of A containing P0 of size at most |P0|+ell_H(V). More generally, if B contains P0 then there is a synchronizing subalphabet containing B of size at most |B|+ell_H(V/D(B)).

Proof. If D(B) is proper, some a outside B strictly enlarges it on addition. Indeed if all D(B union {a})=D(B), then D(B) is invariant under every T_a and contains every uT_a-u. Induct on word length to obtain D(A)=D(B), contradicting synchronization. A strict enlargement consumes at least one composition factor of V/D(B); after at most its length, the criterion gives synchronization. QED.

This applies to arbitrary additional letters, including permutations outside P0. In particular, if the full permutation alphabet P generates a transitive G, then the number of essential singular letters in a minimal A is at most ell_G(V).

### Odd-order permutation group

**Corollary 2.** If the permutation letters generate a transitive group G of odd order, then every minimal synchronizing alphabet on n>1 states has at most n-1 letters.

Starting with the identity group, select a permutation generator that strictly coarsens the current orbit partition until the generated H is transitive. Such a generator exists until transitivity, since otherwise the full G preserves all current orbits. All orbit sizes of both the old and new subgroup are odd. Each merged new orbit is therefore the union of an odd number of old orbits, at least three. Every strict step reduces the orbit count by at least two; at most (n-1)/2 letters are selected. As H has odd order, every one-dimensional rational representation is trivial (finite subgroups of Q* have order at most two); V has no trivial constituent by transitivity and semisimplicity. Hence ell_H(V)<=(n-1)/2. Theorem 1 gives the claim.

### Transitive abelian groups

A faithful transitive abelian action is regular, since an element fixing one point fixes every point by commutativity. Let its order be n. If it is not elementary abelian of exponent two, then every minimal synchronizing alphabet with this permutation group has at most n letters. Odd n is covered above. For even n, let q=|G/2G|, the number of rational one-dimensional characters. Each occurs once in the regular module; the remaining simple constituents have dimension at least two. Thus ell_G(V)<=(n+q-2)/2. Here q<=n/2 unless G is elementary abelian of exponent two. Choose at most floor(log_2 n) permutation letters generating G by strictly increasing subgroup order. For n>=8, floor(log_2 n)<=n/4+1, so Theorem 1 gives at most n letters. The non-elementary abelian even orders below eight are cyclic C4 and C6, covered explicitly below. This argument does not settle the elementary abelian exponent-two case.

## 3. Cyclic group and cyclotomic refinements

If A contains an n-cycle as one letter, Theorem 1 with P0 that letter gives |A|<=tau(n) for every minimal synchronizing A, even with additional permutations. Here tau(n) is the number of positive divisors. Indeed identify the regular cyclic row representation with Q[X]/(X^n-1). The augmentation module has one copy of the simple cyclotomic module U_d for each d|n, d>1, since X^n-1 is squarefree in characteristic zero and its cyclotomic factors are irreducible over Q. Its length is tau(n)-1. If instead the full permutation group G is regular cyclic and P is any generating set of permutation letters, then the singular-letter count is at most tau(n)-1.

For later use put Omega(n)=sum of prime exponents and omega(n)=number of distinct prime factors.

**Lemma 3 (prime-power sufficiency).** A cyclic-invariant D(B) containing U_{p^j} for every prime power p^j|n, j>=1, must equal V, provided B contains the regular cyclic group as words.

Proof. Suppose r>1 is the minimum rank and c=1_F is a minimum-rank fiber indicator as in section 1. Orthogonality to D(B) implies c has zero projection onto each U_{p^j} contained in D(B). One may see this in the complex Fourier basis: dot-product duality pairs a frequency only with its inverse, of the same order. Fix p^a||n. Average c on each coset of the unique subgroup of size n/p^a. This conditional average has Fourier support only on characters of order dividing p^a; hence it is the constant 1/r. Each coset sum is an integer, so r divides n/p^a. Applying this for every prime divisor p of n forces r=1. Contradiction. QED.

**Theorem 4 (strict mixed-divisor bound).** Suppose the full permutation group is regular cyclic and n has at least two distinct prime factors. A minimal synchronizing A has at most tau(n)-2 singular letters.

Proof. Write t=tau(n)-1, S for its singular letters, and P for all permutation letters. If |S|=t, then for every subset T of S, Theorem 1 gives ell_G(D(P union T))<=|T|: otherwise one could extend P union T to a synchronizing alphabet smaller than A. Every singleton {a} has positive length because a singular transformation changes u (its column counts are not all one). Thus D(P union {a})=one U_d.

Choose one representative of each distinct singleton constituent, forming T0 of size s. The space D(P union T0) contains all s distinct constituents and has length at most s, so equals their direct sum W. Replacing a representative by any other letter with that same singleton constituent gives the same space W. Hence W is invariant under every singular letter and contains all their uniform deviations; it is also G-invariant. Induction on word length gives D(A)=W. Therefore s=t, and every singular letter seeds a different constituent. Deleting the letter associated to a mixed divisor d (not a prime power) leaves all prime-power constituents in D, contradicting Lemma 3 and minimality. Such a mixed divisor exists when n has at least two primes. QED.

The proof of Theorem 4 deliberately uses that all letters outside P are singular: it does not assert the improved bound tau(n)-1 on total size for an arbitrary alphabet containing an n-cycle and additional noncyclic permutations.

An irredundant set P generating a cyclic group of order n has at most omega(n) elements: express generators as exponents of a fixed cycle. Their common gcd with n is one; deleting any essential generator makes it divisible by a prime dividing n. That prime divides every other exponent but not the deleted one, so different essential generators have different primes. Hence the total alphabet-size bound is omega(n)+tau(n)-1, improved to omega(n)+tau(n)-2 for mixed n. The conjectured <=n follows already from tau(n)-1<=n/2 and omega(n)<=n/2 (for n>=2).

## 4. Sharp cyclic constructions

We prove lower bounds and exact special cases, not just finite examples. All maps below act on mixed-radix coordinates; pair preservation is a direct proof of essentiality.

First let n=p^k>=3, Q=Z/(p^k), and g:x->x+1. Number base-p digit positions from zero. For odd p, define f_0 to change digit 2 to 1, fixing the other digit values and all higher digits. For 1<=j<k define f_j to clear digit j to zero, fixing all other digits. The conjugates of f_0 by powers of g induce every adjacent unitary merge on residues modulo p, so a word makes the lowest digit constant. Then clear all higher digits. The resulting word resets Q. Without g, every f_j fixes both 0 and 1.

For p=2, k>=2, let f_0 set bit zero to one; let f_1 clear bit one only when bit zero is zero (otherwise fix the state); and let f_j clear bit j unconditionally for j>=2. The word f_0 g^{-1} f_1 f_2 ... f_{k-1} resets. Without g the two states 1 and 3 are fixed by all singular letters.

In either construction, removing f_j leaves invariant the nonempty set of unordered pairs whose first differing digit is j. Translation preserves the p-adic valuation of the difference; every f_i with i!=j preserves first differing digit j, including the conditional f_1 because its condition depends only on the lower bit. Thus these pairs cannot merge. This proves minimality with k+1 letters and cyclic permutation group. The upper bound from section 3 proves exact maximum k+1, even among all minimal alphabets containing an n-cycle.

For arbitrary n>=3, identify Z/n with the CRT product of its prime-power coordinates. On each coordinate of size >=3 use the above local construction; on the coordinate of size two, if present, use a constant zero map. Extend singular maps coordinatewise. With one global shift g that adds one to every coordinate, powers of g realize each separate coordinate shift by CRT. Hence the coordinate reset words give a global reset, and deleting any singular preserves its first-differing-digit witnesses with all other coordinates equal. Without g, use a pair fixed by all singular maps in any coordinate of size >=3 (such a coordinate exists). Thus there is a minimal circular alphabet of size 1+Omega(n).

For a larger lower bound within the full regular cyclic permutation-group class, use each separate coordinate shift as a permutation letter. If no coordinate has size two, each local shift is essential by its fixed-pair witness; product synchronization and deletion witnesses are immediate. If there is a size-two coordinate, choose one odd-prime coordinate and make its f_0 active only when the two-state coordinate equals one. The two-state constant map and its shift put that coordinate at one for the odd-coordinate reset, so synchronization still holds. Without the two-state shift, start two states at bit zero differing in the lowest digit of the chosen odd coordinate; the conditional f_0 is always inactive, and their nonzero difference modulo that odd prime persists. Without the two-state constant map the bit difference persists. Other local shift witnesses remain fixed in their own coordinates; other singular deletion witnesses use pairs equal in every other coordinate, so both experience the same condition. This proves that every letter is essential. The resulting alphabet size is omega(n)+Omega(n), with full permutation group regular cyclic.

For n=pq with distinct primes, tau(n)=4, omega(n)=Omega(n)=2. Theorem 4 and the construction give exact maximum four in the regular cyclic permutation-group class. With exactly one permutation letter that is an n-cycle, the exact maximum is three (the mixed upper bound gives at most two singular letters). For other mixed orders the gap between omega(n)+Omega(n) and omega(n)+tau(n)-2 remains.

## 5. Evidence, scope, and next question

The separate [exact replay](../sims/cyclic-orbit-agent8.py) checks 108 explicit alphabets and 464 single-letter deletions by reverse reachability in the literal pair graph. It also checks 847 cyclic orbit/pair comparisons (all singleton maps at n=2,3,4, plus seeded random alphabets through n=8) by exact rational polynomial gcd closure; every nonsynchronizing case misses a prime-power factor. These are regression checks, not the proof of the infinite claims.

The representation-theoretic setting and the prime-degree/irreducible-group synchronization phenomenon are classical: see Arnold–Steinberg, [Synchronizing groups and automata](https://www.sciencedirect.com/science/article/pii/S0304397506001289), and Araújo–Cameron–Steinberg, [Between primitive and 2-transitive: Synchronization and its friends](https://ems.press/content/serial-article-files/36997), especially its sections on permutation modules and reset-length bounds. The contribution asserted here is the composition-length **alphabet-cardinality** reduction, mixed cyclotomic obstruction, and exact minimal-alphabet constructions; priority has not been established by the scoped search. No original verified-solution increment. Next target: improve the mixed-divisor bound toward Omega(n), investigate elementary abelian 2-groups, and seek a common orbit-space certificate without transitive permutation letters.
