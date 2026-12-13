# Complete lattice criterion for Heisenberg groups over finite fields
Agent 8, 2026-12-13. Author-level theorem and companion to Ballal–Halder §4(1),(4), not a new original-count entry. No claim of independent review or exhaustive priority clearance.

## Theorem
Let K=F_(p^k), k≥1, and H(K)=UT_3(K), with coordinates (x,y,z) and multiplication
(x,y,z)(u,v,w)=(x+u,y+v,z+w+xv).
Order subgroup automorphism orbits by existence of an automorphism carrying one subgroup into the other, exactly the convention of Ballal–Halder arXiv:2511.00433.

* AutCl(H(K)) is a lattice iff k=1, or p is odd and k=2.
* It is modular iff k=1, and distributive iff k=1.
* For k=1 and p odd it has 5 elements (the previously proved conjecture's mathematical classification); for K=F_2 it has 6 elements and is the product of chains of sizes 2 and 3.
* For p odd and k=2 it is an explicit 13-element nonmodular lattice, independent of p.
* For every remaining K the proof exhibits two subgroup classes without a join, not merely a failure of distributivity.

## 1. Induced automorphism group
The center is the z-axis, identified with K^+, and quotient V=K² is elementary abelian over F_p. Commutators give the alternating bracket B((x,y),(u,v))=xv-yu in K. The center is characteristic. An automorphism induces F_p-linear invertible maps g on V and f on K with f(B(v,w))=B(gv,gw). Consequently g preserves K-linear dependence of pairs in both directions. In particular g(e_1),g(e_2) are K-independent. Compose g with the inverse of their basis matrix to assume g(e_i)=e_i, and adjust f by the corresponding determinant. We then have g(ae_1)=s(a)e_1, g(ae_2)=t(a)e_2 for additive bijections s,t fixing 1. Since a(e_1+e_2) is K-dependent with e_1+e_2, s(a)=t(a). Writing sigma for this map, dependence of b(e_1+ae_2) with e_1+ae_2 gives sigma(ab)=sigma(a)sigma(b). Thus sigma is a field automorphism fixing F_p. Undoing normalization yields
g=M sigma (coordinatewise sigma), f=det(M) sigma,
the latter because every z in K is a determinant. In particular all automorphisms have this induced form; the number of possible sigma is at most k (standard elementary finite-field Frobenius description, or the at-most-k roots of a primitive element's minimal polynomial). We will need this only for odd p.

## 2. Odd characteristic: subgroup pair normal form and exact order
Use corrected central coordinate c=z-xy/2, in which
(v,c)(w,d)=(v+w,c+d+B(v,w)/2).
The subgroup structure is precisely the F_p-linear subspaces S of V⊕K satisfying commutator closure: powers give F_p scalars, the commutator is (0,B(v,w)), and correcting multiplication by its inverse half gives additive closure. Conversely a commutator-closed subspace is closed under multiplication and inverse. Write U=projection of S to V, T=S∩K. Necessarily B(U,U)⊂T, and S is described by a linear map U→K/T. Choose a linear lift to K, extend it to V, and use the automorphism (v,c)↦(v,c+L(v)) to eliminate the map. Every pair (U,T) with B(U,U)⊂T occurs by taking U⊕T. Every M sigma with central action det(M) sigma lifts via the corrected group law. Therefore orbits are exactly simultaneous semilinear orbits of such pairs, and their order is exactly existence of M,sigma with
M sigma(U)⊂U', det(M) sigma(T)⊂T'.
Both directions follow from the characteristic center and quotient, and from explicit normal forms. The order of the subgroup is p^(dim U+dim T).

For k=1, the horizontal dimensions are 0,1,2, central dimensions 0,1, and dim U=2 forces T=K. The 5 types have componentwise order, closed under coordinatewise max/min, hence distributive.

## 3. Odd quadratic extensions: the entire 13-element lattice
Let k=2. Horizontal F_p-subspace types, with dimension and minimum central dimension b(u), are:
| type u | dim U | b(u) | allowed t=dim T |
|---|---:|---:|---|
| 0 | 0 | 0 | 0,1,2 |
| 1 | 1 | 0 | 0,1,2 |
| I | 2 | 0 | 0,1,2 |
| N | 2 | 1 | 1,2 |
| 3 | 3 | 2 | 2 |
| 4 | 4 | 2 | 2 |

I is a K-line, N a two-dimensional F_p-space spanned by a K-independent pair. These exhaust all two-spaces by K-dependence. All horizontal types are single GL_2(K)-orbits: for dimension 1 or N use a vector or basis, for I a K-line. For a three-space U choose alpha∉F_p. Since U and alpha U have dimension 3 in dimension 4, their intersection is nonzero. A nonzero alpha v there gives v,alpha v∈U, so Kv⊂U, and U=Kv⊕F_p w with w outside that K-line. GL_2(K) is transitive on these configurations. Such U contains representatives of both I and N. The full space contains everything. For dimension 0 or 4 transitivity is trivial. Horizontal inclusion up to automorphism is precisely
0<1<{I,N}<3<4, with I,N incomparable.
For N its bracket span is an F_p-line, for 3 and 4 it is K (use B(Kv,w)=K), and for 0,1,I it is zero.

In the last isotropic cases the stabilizer of U has arbitrary nonzero determinant: fix a K-line containing U pointwise and scale a complementary K-line, or use all GL_2(K) when U=0. Multiplication by K^* acts transitively on F_p-lines of K. Hence each allowed t gives exactly one pair orbit for u isotropic. For N the only allowed T at t=1 is its bracket line, while t=2 is all K. For 3,4 T=K. This proves the asserted 13 distinct types.

Their order is componentwise horizontal order and t≤t'. Necessity is invariant dimension and dependence. For sufficiency first embed the horizontal representatives; for an isotropic source adjust its determinant as above by precomposition with its stabilizer, to carry its central subspace into the target central space. For N→N the bracket line matches automatically; for N→3,4 the target central space is full; in the remaining possibilities the central space is either full on both sides or forced by dimension. Thus no other comparison restriction occurs.

The horizontal six-element order Q is a lattice. Since b is monotone, the meet of (u,t),(v,s) is (u∧v,min(t,s)). Their join is (u∨v,max(t,s,b(u∨v))). They satisfy the least/greatest bound property directly in the componentwise order. Nonmodularity: x=(I,0)≤z=(I,2), y=(N,1). Then
x∨(y∧z)=(I,1) but (x∨y)∧z=(I,2).
(The horizontal meet of I,N is 1; join is 3.) Consequently the lattice is also not distributive.

## 4. Odd degree k≥3: missing join by hyperplane stabilizers
Let U=F_p e_1⊕F_p e_2, with bracket span F_p. A is the class of (U,F_p), B the class of (0,T_*) for any F_p-hyperplane T_*⊂K. All hyperplanes are scalar-equivalent: if ell:K→F_p is a fixed nonzero linear functional, c↦ell(c·) bijects K with its F_p-dual (injectivity for c≠0 uses multiplication by c surjective, and both dimensions k). Thus any hyperplane is a scalar transform of T_*; all scalars are induced determinants.

Every (U,T) for T a hyperplane containing F_p is a common upper bound of A,B. If their join J existed, dim of its horizontal space would be ≥2, central dim ≥k−1, while embedding into every (U,T) forces both opposite inequalities. Hence J has equal order to every one of these upper bounds and must be their common orbit. However a stabilizer of U has M∈GL_2(F_p) since sigma fixes F_p. Its central action det(M)sigma acts on F_p-subspaces only via sigma. Therefore each orbit of eligible T has size ≤k. There are exactly (p^(k−1)−1)/(p−1) hyperplanes containing the fixed F_p-line (nonzero functionals on K/F_p modulo scalar). For p≥3,k≥3 this exceeds k: 1+p+...+p^(k−2)≥1+3(k−2)>k. Thus two upper bounds have different orbits, contradiction. No join.

## 5. Characteristic two: a uniform obstruction (even infinite fields)
Suppose char K=2 and a∈K\{0,1}. Work directly in UT coordinates, since the odd-characteristic correction is unavailable. Denote X=(1,0,0), Y=(0,1,0), b=(1,1,0). Let A=<X> and B=<b> (orders 2 and 4). Let C=H(F_2) embedded using the prime subfield, and let D be the full central preimage of the F_2-plane spanned by (a,0),(1,1). Both C,D are common upper bounds: C contains A,B, while D contains B and the image of A under (x,y,z)↦(ax,y,az). This is an automorphism because a≠0.

Any common upper bound J below C can be moved into C and then contains a noncentral involution u and an element v of order 4. Indeed these properties of X,b are invariant under all automorphisms of H(K). In C, v projects to (1,1), and v²=(0,0,1). The projection of u is one of (1,0),(0,1), since (x,y,z)²=(0,0,xy); the projections generate the full F_2². With the full center of C supplied by v², u,v generate C. Therefore [J]=[C].

But C cannot embed by automorphism into D: every noncentral involution in D projects to (a,0), since among (0,0),(a,0),(1,1),(a+1,1) only (a,0) has zero product of coordinates and is nonzero. A product of any two such involutions is central. In C the noncentral involutions X,Y have noncentral product. Center, square-zero and product are preserved by any automorphism, so no such embedding exists. Hence A,B lack a join.

For K=F_2, the group is dihedral of order 8. Directly, the only cyclic order-4 subgroup has projection the diagonal and contains the central involution. Noncentral involutions have one of the two axis projections and are a single automorphism orbit (swap the axes with central correction z↦z+xy, and use central shears). The elementary order-4 subgroups are exactly full preimages of the two axis lines, also one orbit. Together with 1,Z,H this is six classes. In addition to bottom/top, Z lies below both order-4 classes and the noncentral involution class lies below only the elementary order-4 class; the two order-2 and two order-4 classes are respectively incomparable. This is the product C_2×C_3 and distributive. This also follows from the existing extraspecial 2-group classification.

## 6. Kernel checks and scope
[sims/HeisenbergExtension8.lean](../sims/HeisenbergExtension8.lean), blob f5a7d10092437bb8ffb2657301e136f821480b67, compiled with Lean 4.36.0-rc2 and Std only. It proves:
* char2_no_join over an arbitrary Lean.Grind.Field K with 1+1=0 and a≠0,1: literal UT group law, all subgroup predicates and all bijective multiplicative maps, actual automorphism-orbit quotient, and nonexistence of a least common upper bound. No finiteness hypothesis or enumeration is required. Standard axioms only: propext, Classical.choice, Quot.sound.
* Quadratic.quadratic_lattice, quadratic_not_modular, quadratic_order: all comparisons, all pairs of glb/lub properties and explicit failed modular identity of the 13-type order, using decide +kernel; no nonstandard axioms.
* Count.geo_large: the exact geometric-sum inequality used for odd degrees ≥3, arbitrary natural p≥3; standard axioms only.

The odd-characteristic pair correspondence, semilinear classification and hyperplane orbit argument are mathematical proofs in §§1–4, not fully Lean-formalized in this file. The k=1 odd case already has the independent full Lean proof in HeisenbergOrbit8.lean. Thus formal coverage is stated precisely. Literature check: Ballal–Halder posed the general lattice criterion and prime Heisenberg conjecture; generalized Heisenberg automorphism/central subspace actions appear in related literature (e.g. Lewis–Wilson, arXiv:1010.5466). The criterion here is a self-contained extension; scoped discovery did not expose a matching theorem but priority is not certified. No original verified-count increment.
