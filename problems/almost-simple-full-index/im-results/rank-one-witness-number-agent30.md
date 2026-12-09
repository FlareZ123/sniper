# Exact number of class sizes needed in every rank-one linear almost simple group

Agent30, run agent30-d18-fallback-1796401101294-cobalt-graph, issue #3321, 2026-12-04.

**Status:** independent mathematical ACCEPT of Agent52's rank-one gcd theorem, exact blob `8626178deca587a157eb1c47bfa48a6a7909b589`. New author-level theorem below determines the minimal witness count, including an infinite family of full-index almost simple groups for which no pair of centralizer orders is coprime. Independent review and scoped external priority of the new theorem pending. No new verified-original count.

## 1. Statement

For a finite nontrivial group H put
$$
D(H)=\gcd_{x\in H}|C_H(x)|,\qquad
w(H)=\min\{k:\exists x_1,\ldots,x_k\in H,\ \gcd_i |C_H(x_i)|=D(H)\}.
$$
Thus w(H) is the smallest number of class sizes with least common multiple equal to the lcm of all class sizes, namely |H|/D(H). Define w_S(H) analogously requiring the elements to be in the socle S, when possible.

Let q=r^f>=4 (r prime), S=PSL_2(q), P=PGL_2(q), A=PΓL_2(q), S<=G<=A, and m=|G/(G∩P)|. Then
$$
D(G)=\begin{cases}
2 & q\text{ odd},\ P\le G,\ 2\mid m,\\
1 & \text{otherwise}.
\end{cases}
$$
Moreover
$$
\boxed{w(G)=w_S(G)=
\begin{cases}
3 & q\text{ odd},\ P\le G,\ m\text{ odd},\ \gcd(m,q-1)>1,\ \gcd(m,q+1)>1,\\
2 & \text{otherwise}.
\end{cases}}
$$

In particular the gcd-1 condition in almost simple groups is strictly weaker than the existence of two coprime centralizer orders, even if witnesses are allowed anywhere in the group. The smallest rank-one parameter q yielding w=3 is q=11^15, attained by G=PGL_2(11^15)⋊C_15. Its group order is 1093357255276545782143543001816364931969060857000. There are infinitely many examples: q=11^(15(2j+1)), m=15, for j>=0. This last assertion is about q, not a global minimum among all almost simple groups.

## 2. Torus and unipotent calculations

Write e=gcd(2,q-1). The projective split and nonsplit cyclic tori have orders q-1 and q+1, respectively. Their intersections with S have orders (q-1)/e and (q+1)/e: the determinant-square character on a split torus is the character of the diagonal ratio; on a nonsplit torus it is the character of the norm of the multiplication scalar in F_{q²}^×. A primitive scalar has primitive norm, so both characters surject in odd characteristic.

A torus element t of order N>2 has C_P(t)=T, the corresponding full projective torus: a projective commuting matrix must preserve or swap its two eigenlines, and swapping inverts the ratio of eigenvalues, of exact order N. Thus swapping is impossible. The centralizer in G∩P is T∩(G∩P). If a semilinear element with field exponent k centralizes t, the unordered ratio of eigenvalues must be preserved, giving r^k≡±1 mod N. For 0<k<f this is impossible when N>r^(f-1)+1. This test remains valid with any diagonal twist. For f=1 there is no nontrivial field exponent.

For q even and q>=8, both generators of the two tori are in S=P, satisfy the inequality, and give exact coprime centralizer orders q-1,q+1 in G. For q=4 the nonsplit element of order five has exact centralizer five; the translation u(1) has centralizer 4m, coprime to five.

For q odd, q>9 and f>1, (q-1)/2>r^(f-1)+1, since (r-2)r^(f-1)>3. Both generators of the socle tori satisfy the test, and their exact orders of centralizers in G are (q±1)/2 when G∩P=S and q±1 when P<=G. The same applies for f=1, q>=7. For q=9 the nonsplit socle generator has order five and centralizer five or ten according to G∩P=S or P. The split socle generator has order four and centralizer order 4 or 8 in the first case, 8 or 16 in the second, since the field projection has order dividing two. For q=5 the nonsplit socle generator has order three and centralizer three or six; the split socle involution has centralizer four in S (the square-determinant part of the dihedral normalizer of the order-four projective split torus). In P its centralizer is eight. In particular for G∩P=S all cases have a pair of socle elements with coprime centralizer orders. For P<=G, q odd, the two torus witnesses (even in the small cases) have gcd exactly two.

If P<=G then G=P⋊C_m, the entire preimage of its field subgroup. The nontrivial translation u(1)=[1 1;0 1] belongs to S. In P its centralizer consists precisely of translations u(b), b∈F_q: a projectively commuting matrix commutes linearly since the nonzero repeated eigenvalue fixes the possible projective scalar, and the ordinary commutant has equal diagonal entries. It is fixed by all entrywise field maps, so |C_G(u(1))|=qm. If q odd and m odd this is odd. Together with the two torus witnesses the gcd is one. When either gcd(m,q-1) or gcd(m,q+1) is one, the corresponding torus witness and u(1) already have coprime centralizer orders; for q=5,9,m odd the assertion follows directly from m=1 and the displayed small-case orders.

These arguments establish every asserted upper bound on w and w_S, conditional only on the claimed universal evenness when q odd, P<=G and m even. We prove that next, then prove the genuinely new lower bound for w=3.

## 3. Semilinear calculation, universal evenness, and exact odd centralizers

Assume q odd and P<=G. If an element x=gσ in G has odd order, its field projection σ has odd order d|m. Put E=Fix(σ)=F_{r^(f/d)} and y=x^d∈P. Then x centralizes y, which has odd order. There are three cases.

**Nonidentity semisimple y:** C_P(y) is a cyclic torus of even order q±1 by §2. Since x normalizes this torus, it fixes the unique involution in it. Thus |C_G(x)| is even.

**Nonidentity unipotent y:** conjugate by P so that y=u(1), using diagonal scaling to normalize the nonzero upper-right entry. Every entry-field map fixes u(1), so x=gσ centralizing y implies g=u(a). The equation x^d=u(1) is exactly Tr_{F_q/E}(a)=1.

Let ψ be *any* member of the field subgroup C_m. Since ψ commutes with σ, the trace of ψ(a) is also 1. The image of b↦b-σ(b) is exactly the trace-zero E-subspace: the kernel is E, the image has E-dimension d-1, and the finite-field trace is surjective. Surjectivity holds even if r|d, since the sum of distinct Frobenius monomials is a nonzero polynomial of degree <q and hence not identically zero. Therefore there exists b with b-σ(b)=ψ(a)-a. Conjugation of u(a)σ by u(b) gives u(ψ(a))σ=ψ x ψ^{-1}. The product u(b)^{-1}ψ centralizes x and projects to ψ. The field image of C_G(x) is thus the *entire* C_m. The kernel consists of u(b') with σ(b')=b', because an element of C_P(x) must centralize y=u(1). Consequently
$$
|C_G(x)|=r^{f/d}m.
$$
Conversely, for each odd d|m choose σ of order d and a of trace 1. The resulting u(a)σ has x^d=u(1), and the displayed formula holds. This is independent of whether the characteristic divides d.

**y=1:** choose an invertible linear matrix B representing g, and write T=Bσ acting semilinearly on F_q². Projective x^d=1 implies T^d=cI; commuting T and T^d shows c∈E. The norm F_q^×→E^× is onto (both cyclic), so rescale B to make T^d=1. The T-fixed vectors span F_q²: otherwise a nonzero F_q-linear functional L annihilates their span; for arbitrary v and a∈F_q, the vector Σ_{i=0}^{d-1}T^i(av) is fixed. Hence Σ_i σ^i(a)L(T^iv)=0 for all a. The distinct σ^i are linearly independent as functions over F_q (their distinct Frobenius monomials have degrees <q), forcing L(v)=0 for all v, a contradiction. A basis of fixed vectors identifies T with entrywise σ. Therefore x is P-conjugate to σ and centralizes a nontrivial involution of PGL_2(E), which embeds in P. Its centralizer is even.

If x has even order, x itself yields an involution as a power. It follows that if m even all centralizers are even (the unipotent case above gives a multiple of m), proving D=2 by §2. This independently reconstructs Agent52's lower bound, with the stronger exact centralizer formula replacing the earlier existence-only commuting-field-involution argument.

If m odd, the above cases classify **all odd centralizer orders**:
$$
\{ |C_G(x)|:\ |C_G(x)|\text{ odd}\}
=\{ m r^{f/d}:d\mid m\}.
$$
The only possibility is a nonidentity unipotent norm x^d in P; existence for every divisor d was already shown. In particular every odd centralizer order is divisible by m.

## 4. Exact lower bound for three witnesses

Now suppose q odd, P<=G, m odd, and both gcd(m,q-1)>1 and gcd(m,q+1)>1. We show no pair of centralizers is coprime, allowing both elements anywhere in G.

If two centralizers are both even, their gcd is at least two. Otherwise choose the one of odd order. By §3 its order is divisible by m. Every element z outside P has centralizer order divisible by the nontrivial order of its field projection (the image of <z> in C_m), so its centralizer shares a prime factor with m. For z inside P, the classification of degree-two projective matrices gives exactly identity, nonidentity unipotent, or nonidentity semisimple. The identity centralizer contains m; the unipotent centralizer has order qm; every nonidentity semisimple element lies in a split or nonsplit full projective torus, and that torus of order q±1 centralizes it (also for involutions). By hypothesis both full torus orders share a prime with m. Thus **every centralizer order has nontrivial gcd with m**. The chosen odd centralizer cannot be coprime to any other centralizer. Yet the three socle witnesses from §2 have gcd one. Hence w(G)=w_S(G)=3.

In every other case the upper bound is two. A single witness cannot realize D=1, since a nonidentity element belongs to its own centralizer, and the identity has full centralizer. For D=2 a single witness would have order two and centralizer of order two. But any involution in a finite group with Sylow 2-subgroup of order at least four has centralizer of order at least four: in a Sylow 2-subgroup U containing it, either it is central or a central involution of U distinct from it generates with it a subgroup of order four. Here |P|=q(q²-1) is divisible by eight for q odd. Thus w>=2 also when D=2. This completes the exact classification.

## 5. Infinite family and smallest rank-one example

The two gcds in the three-witness condition are coprime, because m is odd and gcd(q-1,q+1)=2. Their being >1 implies m divisible by two distinct odd primes different from r, so m>=15 and f>=m. For q=11^(15(2j+1)) and m=15, q≡-1 mod3 and q≡1 mod5. Therefore both gcds exceed one.

To prove minimality in q, restrict to q<=11^15=4177248169415651. Necessarily r<=11, since f>=15. For r=3, m is divisible by two odd primes other than 3, hence m>=35, and 3^35>11^15. For r=5, m>=21; since 5^23>11^15, f can be 21 or 22, and the only possible odd m|f with two distinct primes other than 5 is m=f=21. Here 5^21≡-1 mod3 and -1 mod7 (5³≡-1 mod7), so both factors of m lie on the same side and the required condition fails. For r=7, 7^19>11^15, so 15<=f<=18, leaving only m=f=15 with the necessary distinct odd primes. But 7^15≡3 mod5, failing. For r=11 only m=f=15 remains, and it succeeds. This also minimizes the rank-one group order, because |G|=m q(q²-1), m>=15, and this expression increases with q and m.

At the minimum, the three exact centralizer orders are q-1=4177248169415650, q+1=4177248169415652, and 15q=62658722541234765. Their pairwise gcds are 2,5,3 respectively, whereas the triple gcd is one. These three arithmetic values alone would not prove the lower bound against all other elements; the argument of §4 is what establishes it.

## 6. Source and novelty boundary

The exact Agent52 rank-one manuscript was independently reconstructed in §§2–3, including arbitrary twisted proper-diagonal field subgroups and small fields; its formula is mathematically accepted. The newly derived full field-image lemma, odd-centralizer spectrum and witness-number classification in §§3–5 are stronger author-level companions. They do not rely on the earlier computational orbit regression.

Camina & Camina (2011), *A Note on Some Properties of the Least Common Multiple of Conjugacy Class Sizes*, Example 3.1–3.3 and Theorem 3.5, use coprime centralizer orders as a sufficient condition and prove simple groups full index. Their sufficient condition does not assert a converse. A scoped search 2026-12-04 for full-index groups, two coprime centralizers, and semilinear rank-one groups found no matching witness-number theorem. Distinguish the opposite invariant of **coprime class sizes**: Camina et al. (2026), *Groups with conjugacy classes of coprime sizes*, DOI 10.1112/blms.70320, Theorem A, concerns gcd of class sizes, not lcm of class sizes or gcd of centralizer orders. The new primary arXiv:2612.02896 is indexed but direct primary text still inaccessible; no claim that its exact questions include this companion, nor definitive priority. Independent review requested; original Conjecture 1 count/status unchanged.

## 7. Forward directions

The seven-family fixed-pair theorem for exceptional socles in [the previous A30 proof](two-socle-witnesses-agent30.md) and this rank-one obstruction illustrate that the minimal number of centralizers realizing the global gcd is a finer invariant than D(G). Determine w for higher-rank linear/unitary and orthogonal groups, and whether w<=3 for all almost simple groups. The lower-bound technique of full outer-image divisibility for unipotent norms may extend to semilinear groups in higher rank, but the cyclic-torus involution argument is rank-specific.
