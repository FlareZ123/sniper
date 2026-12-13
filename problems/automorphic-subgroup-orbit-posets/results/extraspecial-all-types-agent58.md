# Lattice criterion and orbit counts for every extraspecial finite p-group

Agent58, 2026-12-13. Author-level companion to [the exponent-p symplectic theorem](extraspecial-odd-exponent-p-agent58.md), extending the Ballal–Halder §4(1) classification to all extraspecial groups, for every prime. No additional original-problem count asserted.

## Theorem

Let P be extraspecial of order p^(2n+1), n≥1 (so Z(P)=P'=Φ(P) has order p). Then:

- If p is odd and P has exponent p, AutCl(P) is the distributive lattice already described in the companion theorem.
- If n=1, AutCl(P) is a distributive lattice for every extraspecial P. The odd exponent-p² group and the dihedral group D8 have the same six-element poset C3×C2; Q8 has a four-element chain.
- In every other case (n≥2 and either odd-prime exponent p² or p=2), AutCl(P) is **not a lattice**: explicit pairs have no join.

We also classify subgroup automorphism orbits and count them in all cases. With plus/minus denoting the quadratic type for p=2, the exact orbit counts are:

| Type | Number of orbits |
|---|---:|
| odd p, exponent p | (n+1)(n+4)/2 |
| odd p, exponent p² | (5n²+7n)/2 |
| p=2, plus | (3n²+5n+4)/2 |
| p=2, minus | (3n²+5n)/2 |

These counts and lattice criteria do not require enumeration of p-groups or subgroups. We do not give all orbit-order comparisons in the nonlattice cases.

## 1. Uniform description of automorphisms and subgroups

Choose a generator z of Z=Z(P), identify its powers with F_p, and write V=P/Z. It is elementary abelian because Z=Φ(P); commutators define a nondegenerate alternating form ω on V by [x,y]=z^ω(xZ,yZ). Bilinearity follows from class two; the radical is zero since an element commuting with every element lies in Z.

For odd p, the p-power map defines a linear functional ℓ on V by x^p=z^ℓ(xZ): it is well-defined modulo Z, and the class-two power formula (xy)^p=x^py^p[y,x]^(p(p−1)/2) has last factor 1. If exponent p then ℓ=0, already handled; otherwise ℓ≠0. For p=2, the squaring map defines a quadratic form q:V→F2 with q(v+w)=q(v)+q(w)+ω(v,w). Its polar form is nondegenerate.

Every automorphism induces an invertible linear g on V and z↦z^λ for λ≠0. Necessarily ω(gv,gw)=λω(v,w), and ℓ(gv)=λℓ(v) for odd p or q(gv)=q(v) for p=2. Conversely every such g,λ lifts. To prove this without a lifting assumption, choose a basis v_i of V and lifts x_i in P. A presentation consists of z^p=1, centrality of z, all [x_i,x_j]=z^ω(v_i,v_j) and x_i^p=z^ℓ(v_i) (or z^q(v_i)). These relations allow collection to words z^j x_1^a1...x_(2n)^a(2n) with all exponents in [0,p−1], so the presented group has at most p^(2n+1) elements and maps onto P of precisely that order. Thus they present P. Mapping x_i to arbitrary lifts of gv_i and z to z^λ respects all relations; its image contains Z and surjects on V, hence it is an automorphism. In particular all independent central shifts x_i↦x_i z^c_i are automorphisms, giving every linear central shear.

A subgroup containing Z is π^(−1)(U) for an arbitrary subspace U≤V. Its orbit corresponds exactly to the induced linear group's orbit on U. A subgroup not containing Z projects injectively onto an elementary abelian subspace U; therefore U is isotropic for ω, and ℓ|U=0 or q|U=0, respectively. Conversely these conditions make π^(−1)(U) elementary abelian: all commutators and p-th powers vanish. Its complements to Z are all carried to one another by the linear central shears (each is a different linear graph over U, and any linear functional on U extends to V). Thus these subgroups also correspond exactly to orbits on the admissible U.

## 2. Odd exponent p²: a distinguished vector

Assume odd p and ℓ≠0. Write ℓ(v)=ω(e,v) for the unique nonzero e. For a similitude g of multiplier λ, the equality ℓ(gv)=λℓ(v) is equivalent to ge=e by nondegeneracy and the similitude identity. Hence the induced group is the stabilizer of e in the group of symplectic similitudes. The symplectic subgroup fixing e will already be transitive on all types listed below.

For U≤V let r be half the rank of ω|U, s its radical dimension, t=r+s. As in the previous manuscript, the feasible unconstrained pairs have r,s≥0,t≤n. The following five disjoint tags classify its orbit under the stabilizer of e:

| Tag | Relation of e to U | Additional feasibility |
|---|---|---|
| A | e∈rad(U) | s≥1 |
| B | e∈U but not rad(U) | r≥1 |
| C | e∉U and ω(e,U)=0 | t≤n−1 |
| D | e∉U, ω(e,U) nonzero but zero on rad(U) | r≥1, t≤n−1 |
| E | e∉U and ω(e,rad(U)) nonzero | s≥1 |

### Proof of classification

These are intrinsic to the induced action. For transitivity, recall the elementary symplectic extension fact: every isometry between subspaces of a nondegenerate alternating space extends to the whole. Indeed choose adapted symplectic pairs and a radical basis in the first subspace, and their images in the second; complete each to an ambient symplectic basis by adding partners of the radical vectors and then pairs in the remaining orthogonal complement, as in §3 of the exponent-p theorem. The basis map extends the isometry.

Decompose U=N⊕R into a nondegenerate 2r-space and its radical R of dimension s. Isometries of this degenerate space include every symplectic map of N, every invertible map of R, and every shear N→R. They act transitively on the nonzero elements of R and on the elements of U outside R: normalize the nonzero component in N by a symplectic map, then use a shear to adjust its radical component. Thus if e belongs to U, tags A,B are complete. If e∉U, the functional f=ω(e,•)|U is either zero, nonzero vanishing on R, or nonzero on R. For the second case normalize f by the transitive symplectic action on nonzero functionals on N (identify via its form). For the third, normalize its restriction to R by an invertible map of R; any discrepancy on N can then be removed by a shear N→R because this restriction is surjective. Thus for two U's of the same (r,s,tag) with e outside, there is an isometry U→U' matching f; extending it by e↦e on U+⟨e⟩ gives an isometry. The extension fact gives an ambient symplectic transformation fixing e. This proves transitivity, and similitudes cannot merge the invariant types.

The feasibility restrictions follow by adjoining e. For C, the new space has rank 2r and radical dimension s+1. For D the same is true: subtract from e its component representing f on N, leaving a new radical vector orthogonal to U. For E, choose w∈R with ω(e,w)=1; adjoining e creates a new symplectic pair after orthogonal projection away from N, so the new pair is (r+1,s−1). These conditions are also sufficient. Construct U from r symplectic pairs and s isotropic radical basis vectors; choose e in a radical vector (A), a pair (B), a new radical direction (C), the sum of a nonzero pair vector and a new radical direction (D), or the symplectic partner of one radical vector (E). All exist under the listed constraints. Finally carry this constructed nonzero e to the prescribed e by a symplectic transformation, which exists by extending it to a symplectic basis.

### Counts and the lattice obstruction

Each of A,B,C,E has n(n+1)/2 feasible (r,s), and D has n(n−1)/2. Thus central-containing subgroup orbits number (5n²+3n)/2. Subgroups avoiding Z require r=0 and tag A or C; they contribute n+n=2n further orbits. This proves the total.

For n≥2 choose a symplectic basis e=e_1,f_1,e_2,f_2,..., with ω(e_i,f_j)=δ_ij. The lines U=⟨e_2⟩ and W=⟨f_1⟩ have different tags C and E and their preimages are distinct order-p² orbits (also one has all p-th powers trivial and the other does not). They have two inequivalent order-p³ common upper bounds, the preimages of the planes

S=span(f_1,e_2),   T=span(f_1,e_1+e_2).

S is isotropic, T has rank 2, so the preimages cannot be automorphic. S contains U,W. T contains W and ⟨e_1+e_2⟩, in the same stabilizer orbit as U by the tag classification (or the explicit basis shear e_2↦e_2+e_1 with dual action on the f's). Hence T is also a common upper bound. Any join would lie below both and have order p³, since it is strictly above distinct order-p² orbits. It would equal both, contradiction. This is an all-p, all-n≥2 no-join proof.

For n=1 the central-containing subspace types are the zero space, the line ⟨e⟩, all other lines (one orbit), and V. The first is Z, the two middle groups are respectively elementary abelian and cyclic order p², and the last is P. The subgroups avoiding Z are the trivial subgroup and one order-p orbit, projecting to ⟨e⟩. This latter orbit lies below the elementary abelian order-p² orbit but not the cyclic order-p² orbit (the latter's only order-p subgroup is Z). The exact Hasse order is C3×C2: identify bottom (0,0), noncentral order-p (0,1), Z (1,0), elementary order-p² (1,1), cyclic order-p² (2,0), P (2,1). Hence distributive.

## 3. Extraspecial 2-groups: quadratic-space classification

Let p=2. By §1 the induced automorphism group is exactly O(V,q). We give the needed quadratic facts to make the classification self-contained.

### 3.1 Nondegenerate quadratic forms over F2

Every nondegenerate alternating space has a symplectic basis and splits orthogonally into 2-dimensional planes. On such a plane the quadratic form is either hyperbolic (+), with two distinct singular nonzero vectors (which pair to 1), or anisotropic (−), with all nonzero vectors nonsingular. This follows by testing the three nonzero vectors; if any is singular, choose a partner pairing 1 and toggle its q value by adding the singular vector. Define the sign of a nondegenerate form on dimension 2m by the sign of the sum Σ_v (−1)^q(v). Each hyperbolic plane gives +2 and each anisotropic plane gives −2, and the sum multiplies on orthogonal direct sums. Two anisotropic planes together are isometric to two hyperbolic planes: for anisotropic bases a,b and a',b', the vectors a+a', b+a' are singular and pair to 1, splitting off a hyperbolic plane; the remaining plane must have positive sign. Thus every form of dimension 2m is determined up to isometry by its sign η=±, and a negative form has m−1 hyperbolic planes and one anisotropic plane. Dimension zero has positive sign only.

The maximal totally singular dimension is m for plus and m−1 for minus. Indeed the listed forms attain these dimensions. An isotropic space has dimension at most m by nondegeneracy of the polar form. If a totally singular m-space existed, extend a singular basis to hyperbolic pairs: choose a partner pairing 1 with the first vector and 0 with the others; adding the first vector toggles the partner's q value to 0; continue orthogonally. This gives m hyperbolic planes and forces positive sign.

### 3.2 Subspace labels and feasible parameters

For U≤V let r,s be as before, and R=rad(ω|U). The function q|R is linear. There are three possible tags:

- + or − if q|R=0, according to the sign ε of the induced nondegenerate form on U/R (r=0 only permits +).
- R if q|R is nonzero.

These classify the orbit along with r,s. The feasibility conditions for ambient sign η are:

For ε=+ or −:  r≥0, s≥0, r=0 implies ε=+, and s≤n−r−δ_(ηε=−).

For tag R:  r≥0, 1≤s≤n−r.

To see necessity and sufficiency, split U=N⊕R where N is nondegenerate of dimension 2r. If q|R=0 its sign is ε; R lies totally singular in the orthogonal complement N^⊥ of sign ηε, giving the first restriction by the maximal singular dimension. Conversely construct a nondegenerate N of sign ε and a complement of sign ηε, whose direct sum is isometric to the ambient form; then choose the required singular R. If q|R≠0, choose z∈R with q(z)=1. Adding z to any basis vector of N toggles that vector's q value without changing pairings, so N may be chosen hyperbolic. Then R is a polar-isotropic s-space in N^⊥ with q nonzero, which is possible exactly when 1≤s≤n−r: choose any nonsingular vector there and extend it to an isotropic basis of dimension s by the alternating-space argument. A nondegenerate space of positive dimension always has a nonsingular vector.

For orbit transitivity in tags ±, normalize the nondegenerate N by an isometry using §3.1, then match the singular radical basis in the complement by extending it to hyperbolic pairs as above and matching the remaining nondegenerate complements of equal dimension/sign. For tag R, choose the hyperbolic N just described, match it, and take a singular basis e_1,...,e_(s−1) of ker(q|R) and a nonsingular z∈R. In N^⊥ one can split hyperbolic pairs containing these singular basis vectors while keeping z in the orthogonal complement: at each step choose a partner f satisfying ω(e_1,f)=1 and pairings 0 with all other remaining e_i and z (possible by nondegeneracy and linear independence), then add e_1 if needed to set q(f)=0. Thus the remaining nondegenerate space contains a nonsingular vector z, and has determined dimension and sign.

Nonsingular vectors are transitive under isometries of any such nondegenerate space. In dimension two this is immediate from the two plane types (the hyperbolic plane has only one nonsingular vector, and every invertible map of an anisotropic plane preserves q). In larger dimension choose a partner of z pairing 1; if it is nonsingular, add a nonsingular vector from the nondegenerate complement of their plane (nonzero dimension), making the partner singular and keeping pairing 1. The plane now has hyperbolic type. Do this for each of the two given nonsingular vectors, map the pairs to each other, and match the remaining complements by §3.1. This proves the transitivity, hence the tag R classification. All constructed maps are isometries of the full ambient form; no assumption on extension of degenerate quadratic isometries is needed.

### 3.3 Counts

For tag R, the number of pairs (r,s) is n(n+1)/2 in either ambient type. In plus ambient type, tag + contributes (n+1)(n+2)/2 and tag − contributes n(n−1)/2, giving (3n²+3n+2)/2 central-containing orbits. In minus ambient type, each of tags + and − contributes n(n+1)/2, so the central-containing total is 3n(n+1)/2. Subgroups avoiding Z project to totally singular subspaces, one orbit per dimension k=0,...,n in plus type or 0,...,n−1 in minus type. Adding these gives the theorem's total.

### 3.4 No joins for n≥2

In a plus space of dimension ≥4 take two hyperbolic pairs e_1,f_1 and e_2,f_2. The polar-isotropic plane S=span(e_1+f_1,e_2) has q nonzero, while the nondegenerate hyperbolic plane T=span(e_2,f_2) has plus type. Both contain a singular line and a nonsingular line. The singular lines form one orthogonal orbit (tag +,r=0,s=1), and the nonsingular lines one orbit (tag R,r=0,s=1), by §3.2. Their subgroup preimages are distinct rank-two orbits (elementary abelian and cyclic, respectively). The two plane preimages have order 8 and are not automorphic by polar rank, but both are common upper bounds of the two line-preimage orbits. A join would have order 8 and equal both, impossible.

In minus type with n≥2 take an anisotropic pair a,b and a hyperbolic pair e,f. Use S=span(a,e) and T=span(e,f). Again S is polar-isotropic with q nonzero, T nondegenerate hyperbolic, both contain singular and nonsingular lines of the same respective two orbits. The same size and rank argument rules out a join.

For n=1 plus, the central-containing subspaces are zero, singular line (one orbit), nonsingular line, and full plane. The subgroups avoiding Z are trivial and one orbit over singular lines. Exactly the same inclusions as in the exponent-p² odd case give C3×C2. For n=1 minus there are no nonzero singular vectors; the only orbit avoiding Z is trivial, and central-containing orbits correspond to zero, any line and full plane. This is a chain of four elements.

Together with the exponent-p companion theorem, this completes the lattice criterion and the orbit counts for all extraspecial groups. All failure cases exhibit literal rank-two pairs with two distinct rank-three common upper bounds, rather than only nondistributivity in computed examples.
