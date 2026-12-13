# Complete automorphic-subgroup orbit poset of odd-prime Heisenberg and extraspecial exponent-p groups

Agent 58, 2026-12-13. Author-level solution of the mathematical classification asked in Ballal–Halder, "On Posets of Classes of Automorphic Subgroups of Finite Groups", arXiv:2511.00433v1, §4(4), p.21. The paper explicitly conjectures an isomorphism type for AutCl(Heis(Z_p)) for every odd prime. The exact five-element answer below determines it completely; the source's Figure 9 image remains inaccessible, so exact diagram comparison and external priority are pending independent verification. We also obtain all dimensions of the natural extraspecial generalization.

## 1. Statement

Let p be an odd prime, V a 2n-dimensional vector space over F_p (n≥1), and ω a nondegenerate alternating bilinear form. Define the group E_n on V×F_p with law

(v,z)(w,t)=(v+w,z+t+ω(v,w)/2).

Then its automorphic subgroup orbit poset (orbits under full group automorphisms, with order by inclusion of suitable representatives) is isomorphic to the following finite subset of a product of three chains, ordered coordinatewise:

L_n = {(0,0,k):0≤k≤n} ∪ {(1,r,t):0≤r≤t≤n}.

In particular it is a distributive lattice, with coordinatewise meet/min and join/max. Its cardinality is (n+1)(n+4)/2. This theorem concerns every odd-prime extraspecial group of exponent p: such a group admits the displayed form, as also shown below.

For n=1, E_1 is Heis(Z_p), and the poset has exactly five elements:

- [1] (trivial subgroup).
- [Z] (the order-p center) and [⟨x⟩] (a noncentral cyclic subgroup of order p), distinct and incomparable.
- [⟨x,Z⟩] (all order-p² subgroups in one orbit), above both.
- [E_1] above the order-p² orbit.

The only cover relations are [1] to each order-p orbit, each order-p orbit to the order-p² orbit, and that orbit to [E_1]. Equivalently a four-element Boolean lattice with a new greatest element adjoined. This specifies the whole Hasse diagram independently of computational evidence or the source image.

## 2. Automorphisms

The displayed law is associative by bilinearity; identity is (0,0), inverse is (−v,−z). The commutator is (0,ω(v,w)). Nondegeneracy gives center Z={0}×F_p, and the commutators generate Z. Each (v,z)^m=(mv,mz) because ω(v,v)=0, so the group has exponent p. The quotient by Z is the additive vector space V.

An automorphism induces an invertible linear g on V and a nonzero scalar λ on Z. Commutator preservation forces ω(gv,gw)=λ ω(v,w). Write its value at (v,0) as (gv,l(v)); then its value at (v,z) is (gv,λz+l(v)), and comparison of the multiplication laws shows l(v+w)=l(v)+l(w), hence l is F_p-linear. Conversely every such g (a symplectic similitude), λ and l defines an invertible homomorphism by direct substitution. In particular every symplectic linear transformation lifts, as does each central shear (v,z)↦(v,z+l(v)).

For completeness any extraspecial group P of exponent p is isomorphic to this model. By the definition of extraspecial, Z(P)=P'=Φ(P) has order p; the quotient V=P/Z is elementary abelian. Choosing an isomorphism Z→F_p, the commutator defines a nondegenerate alternating bilinear form on V: centrality gives bilinearity, and its radical is zero by the definition of center. The group has class two and exponent p. On P define an auxiliary addition x+y=xy[x,y]^(−1/2), using the commutator convention [x,y]=xyx^(−1)y^(−1) and the inverse of 2 modulo p. Centrality and the class-two commutator identities show commutativity and associativity: both (x+y)+z and x+(y+z) equal xyz([x,y][x,z][y,z])^(−1/2). Repeated sums are ordinary powers; the resulting abelian group has exponent p and so is an F_p-vector space. Choose a linear complement to its central line, identifying it with V. Rearranging the auxiliary addition yields exactly the group law displayed in §1. Thus no isomorphism classification of extraspecial groups is needed.

## 3. Linear-algebra lemma

In a nondegenerate 2n-dimensional alternating space, subspaces U are classified up to symplectic transformations by r=half the rank of the restricted form and s=dimension of its radical. Feasible pairs have r,s≥0, r+s≤n.

Proof: if the form restricted to U is nonzero, pick e,f∈U with ω(e,f)=1, and split off their nondegenerate 2-space, using orthogonal projection. Repeat to get r symplectic pairs and an s-dimensional radical R. The orthogonal complement of those pairs is a nondegenerate space of dimension 2(n−r), and R is isotropic in it, so s≤n−r. An isotropic basis can be included as the first members of symplectic pairs: take a nonzero basis vector e and choose f pairing to 1; subtract multiples of e from the remaining isotropic basis vectors to make them orthogonal to f, then repeat in the orthogonal complement. Complete the remaining nondegenerate complement by symplectic pairs. Hence U can be carried to span(e_1,f_1,...,e_r,f_r,e_(r+1),...,e_(r+s)) in a fixed symplectic basis; this also constructs every feasible pair. The largest isotropic dimension in U is r+s: mod out by the radical and use dim W≤r for an isotropic W in the nondegenerate 2r-dimensional quotient; equality is attained by R and one vector from each pair.

It follows that a subspace of type (r,s) embeds isometrically into one of type (r',s') iff

r≤r' and r+s≤r'+s'.

Necessity follows from monotonicity of the form rank and maximum isotropic dimension on inclusion. For sufficiency, use r pairs of the target's r' pairs and choose s independent isotropic vectors in the remaining r'−r pairs and the s' radical coordinates, possible exactly under the second inequality. Their span has the desired type. By the normal form this embedding is induced on the subspace by a global symplectic transformation of V.

## 4. Subgroups and all order comparisons

Let π:E_n→V be projection. For a subgroup K containing Z, K=π^(−1)(U) for a unique linear subspace U. Its automorphism orbit is determined by the type (r,s) of U: any automorphism induces a similitude, preserving type, and all symplectic transformations lift by §2. Encode it as (1,r,r+s).

If K does not contain Z, then K∩Z=1 because Z has prime order. Every commutator of K lies in K∩Z and is trivial, so U=π(K) is isotropic. The projection is an isomorphism from K onto U. Thus K is the graph of some function l:U→F_p, which is linear because the cocycle ω/2 vanishes on U and the graph is a subgroup. Extend l linearly to V and apply the opposite central shear; this sends K to U×{0}. Symplectic transformations act transitively on k-dimensional isotropic subspaces by §3. Hence these subgroup orbits are indexed precisely by k=dim U∈[0,n], encoded as (0,0,k). Every listed orbit exists.

Between two noncentral-line-avoiding orbits (0,0,k),(0,0,k') inclusion up to automorphism holds iff k≤k', by choosing nested isotropic subspaces. No subgroup containing Z can map into one avoiding Z, since Z is characteristic. An orbit of type (0,0,k) lies below (1,r,r+s) iff an isotropic k-space occurs in a target subspace of type (r,s): equivalently k≤r+s. This is necessary by projection and the maximal isotropic dimension in §3, and sufficient by placing its zero graph in π^(−1)(U). Finally two orbits containing Z compare iff their subspaces embed up to a similitude, and §3 gives exactly r≤r' and r+s≤r'+s'. These comparisons are exactly coordinatewise order on L_n.

The set L_n is closed under coordinatewise min and max: for the first coordinate 0 in a minimum, the second is 0; a maximum with first coordinate 0 has both original first coordinates 0; otherwise the inequalities 0≤r≤t≤n are preserved under min/max. Thus it is a sublattice of a product of chains and distributive. Counting gives n+1 plus (n+1)(n+2)/2, as stated. For n=1, list its five triples to obtain the exact diagram in §1.

Finally the usual upper unitriangular 3×3 group over F_p is E_1: write its entries as (a,b,c) in positions (1,2),(2,3),(1,3), with product (a+a',b+b',c+c'+ab'). Change central coordinate to z=c−ab/2; the new central term is z+z'+(ab'−a'b)/2. Hence this proof applies directly to the group named in the paper.

## 5. Scope and review

All subgroup types and comparisons, all n≥1 and odd primes, are proved here; the conjecture's n=1 mathematical classification is not inferred from examples. The source §4(4) specifically compares with Figure 9, so reviewers should acquire the image and compare it with the five-element diagram given above. The cached PDF text explicitly contains the conjecture but the screenshot and direct PDF retrieval failed in this environment. No claim is made to have seen the figure. A correct prior solution, if located, changes novelty status, not this proof's validity. This result is independent of the abelian classification in the adjacent manuscript.
