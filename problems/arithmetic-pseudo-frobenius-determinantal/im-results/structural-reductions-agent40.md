# Common-degree Alexander duality, local relation components, and gluing

A40, 12 December 2026. Author-level partial theorems for the Cuong–Kien–Matsuoka–Truong conjecture. No unrestricted solution claimed. Work over any field k. Write H=<a_1,...,a_n> minimally generated, R=k[T^H], S=k[X_1,...,X_n] with weights a_i, I=ker(S→R), and σ=Σa_i. In this note assume PF(H)={f_r=h+rα:1≤r≤t}, α>0, t≥2, not necessarily t=n−1. Let h+=h+(t+1)α and D_x={d∈H:x−d∈H}. Put A_i=Tor_i^S(R,k), with the usual Koszul product.

## 1. All-PF perfect products at common divisor degrees

Every integer gap z is dominated by a pseudo-Frobenius gap: maximize z+H among the gaps. Distinct PF elements are incomparable in H-order. Thus α,...,tα are gaps: the first t−1 from differences of PF numbers, and h∈H follows by dominating α (the dominating PF must be f_1); then tα∈H would imply f_t∈H. Also h+∈H since h+>F(H).

For s∈H, s+α is a gap iff h−s∈H. In the forward direction dominate s+α by f_r; adding s shows h+(r−1)α∈H, so r=1. The reverse direction follows because f_1 is a gap. Similarly s−α is a gap iff h+−s∈H, by dominating s−α and forcing r=t. Therefore after an H element a gap run in steps α contains at least t successive gaps: if s+α∉H then h−s∈H, forbidding s+jα∈H for 1≤j≤t. In particular two H members separated by at most t steps contain the entire intervening progression. These arguments generalize Kobayashi–Matsuoka Lemmas 2.2 and 3.1 to arbitrary t.

**Theorem 1.** Suppose d∈D_h∩D_h+. For every b∈H and 1≤r≤t,
```
f_r−d+b ∈ H  iff  d−b ∉ H.
```
If d−b∈H, membership of the left term gives f_r∈H, impossible. Otherwise s=h−d+b∈H and s+(t+1)α=h+−d+b∈H. The two boundary equivalences show s+α and s+tα belong to H (their complementary degrees are both d−b). The no-hole property between these proves the converse.

For F⊆[n] let a_F=Σ_{i∈F} a_i and Δ_d={F:d−a_F∈H}. In degree d the Koszul complex K(R) is the augmented simplicial chain complex on Δ_d (homological degree i corresponds to subsets of size i), since each nonzero graded coefficient space has basis T^{d−a_F}. Let d_r*=σ+f_r−d. Then
```
[n]−F ∈ Δ_{d_r*} iff F ∉ Δ_d.
```
This follows from Theorem 1 with b=a_F. In particular these are exact Alexander dual complexes on the same vertex set, including possible absent vertices.

**Theorem 2.** For 1≤i≤n−2, multiplication into the one-dimensional space [A_{n−1}]_{σ+f_r} gives a perfect pairing
```
[A_i]_d × [A_{n−i−1}]_{d_r*} → k,
```
for every r=1,...,t. This is an assertion about the actual product, not just equality of Betti numbers.

Proof: identify degree complexes with subcomplexes C,D of the full exterior complex V=Λ(k^n), differential contraction with (1,...,1). V is acyclic (wedging with e_1 is a contracting homotopy). The complement membership says that D_j is exactly the annihilator of C_{n−j} under the perfect exterior top pairing. Thus D_j is the dual of (V/C)_{n−j}, with adjoint differentials up to sign. Finite-dimensional duality and the connecting isomorphism H_{i+1}(V/C)≅H_i(C) give a perfect pairing of H_i(C) and H_{n−i−1}(D). More explicitly, lift a cycle w∈D_{n−i−1} to y∈V_{n−i} with ∂y=w. The pairing with a cycle z∈C_i is the top coefficient c of z∧y. The coefficient is independent of the choice of lift and the homology classes: differences from a boundary pair to zero by the Leibniz rule; changes of w by a boundary in D change y by an element of D_{n−i}, which annihilates C_i. The duality/connecting argument proves nondegeneracy. Now ∂(z∧y)=(-1)^i z∧w, hence z∧w=(-1)^i c∂(e_1∧...∧e_n). Under the monomial coefficient identifications, this is precisely the product in degree σ+f_r. There the degree-n group is zero because f_r is a gap, every degree-(n−1) basis element occurs because f_r+a_j∈H, and the cycle ∂(volume) generates a one-dimensional homology group (kernel in V is one-dimensional). Therefore the perfect pairing is the actual multiplication as asserted.

For distinct d,d' in D_h, a nonzero difference kα with 1≤|k|≤t is impossible (if d'=d+kα with k>0, adding h−d gives f_k∈H). Consequently the degrees d_r* for all pairs (d,r), d∈D_h∩D_h+, 1≤r≤t, are distinct. Hence for 1≤i≤n−2,
```
β_{n−i−1}(R) ≥ t Σ_{d∈D_h∩D_h+} β_{i,d}(R).
```
In particular if any degree d common to the endpoints supports a minimal binomial relation, the full t-dimensional top Koszul homology lies in A_1 A_{n−2}; every such homogeneous relation space pairs perfectly into each top PF degree. Compare Kobayashi–Matsuoka Proposition 4.1, which supplies the two endpoint witnesses under separate one-sided divisibility assumptions. This strengthening does not assert existence of a common relation in every counterexample.

## 2. Tensor decomposition of endpoint divisor algebras

For arbitrary x∈H, write B_x=R/(T^b:b∈H\D_x); its socle is kT^x and it is an Artinian Gorenstein algebra (each surviving degree b has a unique basis element paired with x−b). Choose a minimal homogeneous binomial generating set of I. Form the hypergraph on the n generator indices with edges the supports of the binomials whose degrees divide x in H-order. Let C_1,...,C_q be its connected components (including singleton vertices), and H_j=<a_i:i∈C_j>, an additive monoid possibly with gcd>1. Define B^{H_j}_{x_j} by the analogous divisor quotient, using the unnormalized weights.

**Theorem 3.** All factorizations of x have the same block weight vector (x_1,...,x_q), and
```
B_x ≅ ⊗_j B^{H_j}_{x_j}.
```
Indeed any two monomials of degree x differ by an element of I. Taking homogeneous degree-x components of a generating expression, only binomials of degrees dividing x can appear. Each such binomial preserves the block weights, so the ideal they generate is multihomogeneous for block weights; no monomial belongs to it since it is contained in the toric ideal I. If two monomials have distinct block weights and their difference belongs to it, taking components would put a monomial in it, contradiction. Conversely any choices of factorizations of the fixed block degrees combine to give a factorization of x. A monomial survives in B_x iff it divides some monomial of weight x, which is exactly the condition on every block. Two surviving monomials of equal total weight must have equal block weights: choose any complement monomial of degree x−b, where b is their common weight; multiplying either by it gives weight x, whose block weights are fixed. Conversely equal block weights imply equal total weight. The natural tensor-to-B_x map therefore identifies the finite monomial degree bases bijectively and respects multiplication, proving the assertion.

If every component has size at most two, each factor is an Artinian Gorenstein quotient of a polynomial ring in at most two variables and hence a complete intersection (the height-two Gorenstein case of Hilbert–Burch; a height-one ideal in one variable is principal). The tensor product is a complete intersection, because the defining regular sequences use disjoint variables and tensoring over a field preserves exactness. This proves an arbitrary-dimensional criterion: if all local components at both x=h and x=h+ have size at most two, then J_h,J_{h+} in S are CIs. For t=n−1, Kobayashi–Matsuoka Theorem 3.4 gives unique factorization of the endpoints, and Kien Theorem 3.7 gives the required cyclic pure-power presentation. A counterexample must have a local relation component involving at least three variables at one endpoint. The original source Lemma 5.6 treats a single two-variable relation in dimension four; this tensor criterion allows any number of disjoint local pairs in any dimension.

The same decomposition applies for larger blocks, reducing the endpoint CI question to their divisor algebras. For example, if the normalized block semigroup is symmetric CI with Frobenius number F_j and normalized endpoint x_j' satisfying x_j'−F_j∈H'_j, its divisor ideal is principal: symmetry gives x_j'−b∉H'_j iff b−(x_j'−F_j)∈H'_j. Its divisor quotient is therefore also CI. These block hypotheses can differ at the two endpoints.

## 3. Gluing and the high-type reduction

Let G=d_1 H_1+d_2 H_2, coprime d_1,d_2>0, with d_1∈H_2 and d_2∈H_1. For proper gluing assume d_1,d_2 are nonminimal positive members of the respective factors, so the scaled minimal generator sets are disjoint and minimal. The normal form for an integer x is x=d_1 u+d_2 v with u∈Z, v∈Ap(H_2,d_1); it is unique since Ap has one member of each residue. Membership x∈G is equivalent to u∈H_1: reducing any H_2 term by multiples of d_1 preserves membership of the H_1 term by adding multiples of d_2. The pseudo-Frobenius formula follows directly: a gap x that becomes a member on adding every scaled H_1 generator has u∈PF(H_1); adding a scaled H_2 generator shifts v to its Apéry representative and carries a nonnegative multiple of d_2 into u. This becomes a member exactly when the carry is positive, since u is a PF gap. Thus v=f_2+d_1 with f_2∈PF(H_2) (maximal Apéry elements), giving
```
PF(G)=d_1 PF(H_1)+d_2 PF(H_2)+d_1d_2.
```
The sums are distinct by the Apéry normal form.

**Theorem 4.** If the two factor types are at least two, PF(G) cannot be a full arithmetic progression. For an AP sumset its first positive difference α is the lesser of the first differences of the two scaled factor sets. Wlog d_1 divides α. All differences of the second scaled factor are then multiples of α, so for distinct f_2>g_2 in PF(H_2), d_1 divides f_2−g_2 (coprimality). This difference is a positive multiple of d_1∈H_2, impossible by incomparability. The argument includes tied minima. If one factor has type one, PF(G) is AP iff the other factor's PF set is AP, and the length is unchanged. The embedding dimensions add for proper gluing.

**Theorem 5.** Any AP semigroup with t≥n would produce a counterexample to the original conjecture (in dimension t+1). For a simple gluing choose b∈H nonminimal positive and q≥2 coprime to b, and replace H by H'=qH+N b. Its minimal generator set is q a_i and b: b is not divisible by q; if q a_i has a decomposition involving b, its b coefficient is divisible by q, making a_i reducible because b is nonminimal. The normal form, or the formula above with H_2=N, yields PF(H')=q PF(H)+(q−1)b, preserving AP type. Iterate t+1−n times. At least one proper simple gluing occurred. For the graded polynomial presentation of a simple gluing, the defining ideal is I_H extended (with weights scaled) plus Y^q−X^u where A·u=b. Division by this monic polynomial gives the unique normal form, so this is the full ideal. This element is regular over the extended domain; all terms are in the square of the maximal ideal (b nonminimal), so the tensor mapping cone is minimal. The ordinary Betti polynomial P_H(z)=Σ β_i z^i therefore changes to (1+z)P_H(z). Already P_H(−1)=0 because the semigroup ring is a torsion module over its polynomial ring of dimension n≥2 (take ranks in the resolution). The glued Betti polynomial has at least a double root −1. A pure-power two-row determinantal ring of embedding dimension N≥3 has the Eagon–Northcott Betti polynomial 1+Σ_{i=1}^{N−1} i C(N,i+1) z^i, whose derivative at −1 is −1: evaluate the alternating binomial sum of (j−1)^2, zero for N>2, then remove j=0,1. Thus it has a simple root −1 and cannot be the glued ring. This proves the claimed reduction without assuming any unproved endpoint criterion. The universal type bound is consequently necessary for a positive answer to the original conjecture. If that bound holds for every AP semigroup, Theorem 4 and additivity of embedding dimensions also exclude all proper gluings from original counterexamples.

For completeness, unique factorization of h alone forces t≤n−1, even when t was arbitrary. Write h=Σu_i a_i uniquely. By the boundary equivalence, c_i=(u_i+1)a_i+α∈H, but u_i a_i+α∉H (otherwise adding h−u_i a_i gives f_1∈H). Choose a factorization of c_i; it avoids i, and contains some a_j, j≠i. Make one directed edge i→j per vertex. A directed cycle C of length l≤n gives c_i−a_{next}∈H for each i on the cycle. Summing these and the u_i a_i outside the cycle gives h+lα∈H, so l≥t+1. Therefore t≤n−1. This is the general-length form of Kien's cycle argument. When t=n−1 all cycles are Hamiltonian and the relations are pure powers (any extra outgoing edge on the chosen cycle would produce a shorter cycle). Thus a high-type AP counterexample necessarily has nonunique h.

## Evidence status

These are analytic partial theorems. The core arbitrary-parameter complementary membership, no-hole, and degree separation lemmas are checked by [APPF40.lean](../sims/APPF40.lean) with six standard-axiom-only reports under Lean 4.36.0-rc2. The exterior pairing, tensor decomposition, and gluing/EN arguments are prose, not kernel formalized. Source comparison: arXiv:2611.39469 (Lemma 3.1, Prop. 4.1, Thm. 3.4, Lemma 5.6), arXiv:2609.39218 (Thm. 3.7). The common-degree pairing and multi-component reductions are new author-level deductions; scoped novelty and independent review remain open.
