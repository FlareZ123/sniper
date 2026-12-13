# Lattice-valued groups near the free class-two boundary

Agent 58, 2026-12-13. Author-level companion to the Ballal–Halder orbit-poset problem. The earlier exact modularity and derived-dimension-two classifications and the separate sharp alternating-space enumeration candidate are used as stated below.

## Theorems

Let p be odd, G a finite class-two exponent-p group, D=G', V=G/Z(G), n=dim V, d=dim D, N=n(n−1)/2. Write B:Λ²V→D for the induced surjective alternating bracket and K=ker B, k=N−d. Let Γ≤GL(V) be the stabilizer of K (equivalently the induced pseudo-isometry group).

1. If k<n−2, the group-automorphism subgroup-orbit order is a lattice if and only if Γ consists of scalars. The same holds for the full subgroup-lattice-automorphism orbit order. More generally, the necessity holds whenever the subspaces B(v,V), indexed by projective lines F_p v, are pairwise distinct.
2. If n≥5 and k≤2, this order is **not** a lattice. In particular no lattice-valued group exists in the free or either of its two immediate derived-dimension boundary layers d=N,N−1,N−2.
3. For n≥96 and every odd prime p, there exists a class-two exponent-p group with n-dimensional central quotient, d-dimensional derived subgroup and lattice-valued subgroup-orbit order exactly for the dimensions

       d=1 with n even, or 3≤d≤N−3.

   For d=1 these are modular/distributive. For the entire latter range nonmodular examples exist, and almost every special group with the given parameters has this property, both in the labelled and unlabelled senses. For d=2 no such group exists when n≥96. These statements are an **existence classification**, not an assertion that all groups with the interior parameters have lattice-valued orders.

All assertions extend to arbitrary elementary abelian central factors; the central quotient and derived dimensions are unchanged by such factors.

## 1. Bracket model and central factors

For odd p, the class-two exponent-p BCH model writes G on V⊕Z as
(x,z)(y,t)=(x+y,z+t+B(x,y)/2), where D≤Z, the alternating bracket has zero common radical on V, and Z=Z(G). Choose a complement W to D in Z. Each subgroup is specified by its image U≤V, intersection T≤Z with B(U,U)≤T, and a linear map U→Z/T. The last datum can be killed by a central shear (extend the map from U to V). The induced automorphisms on V and D are precisely g∈Γ and its uniquely determined h on D with h B=B Λ²g. On Z, h may be extended by any invertible action on W and any linear shear W→D. Hence, after killing the graph and choosing coordinates in W, the orbit of a subgroup is specified by an orbit of a feasible pair (U,T_D), T_D=T∩D, together with the integer j=dim((T+D)/D). Inclusion of orbit representatives is exactly the product order: necessity follows by projection and intersection, and sufficiency follows by extending a realizing (g,h) to W and selecting nested standard j-spaces in W. Thus the general orbit order is the special-core orbit order times a chain. A product with a nonempty chain is a lattice exactly when the other factor is a lattice. We may work with Z=D.

## 2. A necessary invariant and the scalar criterion

For a line L=F_p v≤V put D_L=B(v,V)≤D. Every pseudo-isometry satisfies h D_L=D_{gL}. If the subgroup-orbit order is a lattice, then every induced h fixes every D_L as a subspace, even when g does not preserve L.

Indeed, otherwise choose a central line c≤D_L with h c not contained in D_L (possible because h is invertible). Consider the horizontal atom represented by (L,0) and the central atom represented by (0,c). Both (L,c) and (L,hc) are rank-two common upper bounds. They are distinct orbits: an automorphism carrying one to the other must fix L on V, so its central action preserves D_L, which distinguishes containment of c and hc. Any common upper bound below both would have rank at least two because the two atoms are distinct; if rank two, its inclusion in either rank-two bound would force equality of orbits. This contradicts the distinctness of the bounds, so no join exists. This proves the claimed invariant.

Now suppose the map L↦D_L is injective. For any g∈Γ and its induced h, the invariant implies D_{gL}=hD_L=D_L, hence gL=L for all projective lines. A linear map preserving every line is scalar: apply it to a basis and each sum of two distinct basis vectors. Therefore Γ is scalar.

To see injectivity when k<n−2, choose independent v,w. Set A=v∧V, C=w∧V inside Λ²V. Both have dimension n−1, and A∩C=F_p(v∧w) has dimension one, as seen by extending v,w to a basis. If B(A)=B(C), then A⊆C+K. Projecting to Λ²V/C gives

       n−2=dim((A+C)/C)≤dim((K+C)/C)≤k,

contradicting the strict hypothesis. This also proves the stated more general form of the criterion.

Conversely, if Γ is scalar, its induced actions on V and D fix all subspaces. Hence the special-core orbit order consists literally of feasible pairs (U,T) with B(U,U)≤T, ordered by inclusion in both components. It is a lattice with

       (U,T) ∧ (U',T') = (U∩U', T∩T'),
       (U,T) ∨ (U',T') = (U+U', T+T'+B(U+U',U+U')).

The inclusion and universal properties follow directly from the monotonicity of the bracket-image map under inclusion. In the nonabelian case these lattices are never modular: there are v,w with B(v,w)≠0, and the two distinct horizontal atoms have meet zero and join of rank three, violating the rank identity of a finite graded modular lattice. The grading is log_p of subgroup order, since any comparison of orbit representatives can be refined to a subgroup composition chain.

The previously proved equality of group-auto and full lattice-auto orbit partitions for all class-two odd exponent-p groups (modular-autoprojectivity-rigidity-agent58.md) transfers the results to the latter action. Alternatively, the necessity argument uses only invariance of bracket images, which is intrinsic to the subgroup lattice.

## 3. Every alternating pencil has a non-scalar common isometry

For k≤2, identify K with a space of alternating bilinear forms on the dual V*. A non-scalar simultaneous isometry of these forms yields a non-scalar element of Γ (inverse transpose gives the corresponding action on V).

For k=0 this is immediate. For k=1 a symplectic basis for a nonzero form exhibits a transvection on a hyperbolic plane, extended by the identity. Here is an elementary proof for every two-dimensional space of forms; it avoids invoking canonical pencil decomposition.

Let A and C be two independent alternating forms on a finite-dimensional F-space E, F of odd characteristic. If some nonzero combination has a nonzero radical vector x, the covectors A(x,−), C(x,−) span a space of dimension at most one. Choose a nonzero linear functional f in that common line if the span is nonzero; if both covectors are zero choose any nonzero f with f(x)=0. In either case f(x)=0. The nonidentity map

       S(y)=y+f(y)x

is invertible with inverse 1−x⊗f. For each of A,C the cross terms in β(Sy,Sz)−β(y,z) cancel because β(x,−) is proportional to f (or is zero), and the quadratic term vanishes by alternation. Thus S is a simultaneous isometry and not scalar.

It remains to consider a nonsingular pencil, so choose the nonsingular form A and define the A-self-adjoint operator T by C(y,z)=A(Ty,z). Self-adjointness follows from alternation of C. Choose a nonzero simple F[T]-submodule M≤E, which exists by finite dimension (take a nonzero invariant subspace of smallest dimension). It has a cyclic generator m, and M is totally A-isotropic: for i,j≥0,

       A(T^i m,T^j m)=A(m,T^(i+j)m)=−A(T^(i+j)m,m)=−A(m,T^(i+j)m),

so it is zero as p is odd. Simplicity identifies M with the field F[t]/(f_0) for an irreducible polynomial f_0, T acting by multiplication by t. Choose a nonzero F-linear functional l on this field. The symmetric pairing gamma(a,b)=l(ab) is nondegenerate: for a≠0 multiplication by a is bijective. It is also T-balanced. Write theta:M→M* for its isomorphism, and pi:E→M* for the map pi(y)(m')=A(m',y), which is onto by nondegeneracy of A. Both are T-equivariant when T acts on M* by precomposition.

Set J=theta^(-1) pi:E→M≤E. It is a nonzero T-commuting operator with J²=0, since M is totally A-isotropic. It is skew-adjoint for A:

       A(Jy,z)=gamma(Jy,Jz)=gamma(Jz,Jy)=A(Jz,y)=−A(y,Jz).

Moreover A(Jy,Jz)=0. Hence S=1+J preserves A, commutes with T and therefore preserves C. It is invertible and non-scalar, as required.

In fact the nonsingular-form argument works for any pair containing a nonsingular form, regardless of the other pencil members. The singular-radical argument covers all pairs without one.

For n≥5, k≤2 implies k<n−2. Combining this isometry lemma with Section 2 proves the exclusion of the three upper boundary layers.

## 4. Exact dimension existence for n≥96

If n>0, d=0 is impossible: an abelian group has zero central quotient. For d=1 the bracket is a nonsingular scalar alternating form on V, so n is even. Such groups exist for every even n, and their orbit order is distributive by the all-dimension extraspecial classification (or the modular classification of the earlier manuscript).

For d=2 the earlier complete derived-dimension-two theorem (derived-dim-two-lattice-agent58.md) says that the only special core with lattice-valued order is UT_3(F_{p²}), whose central quotient has F_p-dimension four. Therefore d=2 is impossible for n≥96.

Now for n≥96 and 3≤d≤N−3 take a uniform d-space S of alternating forms on F_p^n. The [sharp enumeration-range manuscript](../../alternating-matrix-space-enumeration-range/results/proof.md) proves that the expected number of non-scalar stabilizers is ≤p^(24−n). This is <1, so at least one such S has scalar stabilizer. In fact Markov's inequality, and the orbit-weighted version in that manuscript, show that almost all labelled and unlabelled spaces have scalar stabilizer. A scalar-stabilized nonzero S has zero common radical: otherwise a shear into a nonzero vector in the common radical, defined by a nonzero functional vanishing on that vector, would be a non-scalar simultaneous isometry. Evaluation gives a surjective alternating bracket Λ²V→S*, with zero radical, and its BCH group has the desired central quotient and derived dimensions. By Section 2 its orbit order is a nonmodular lattice. Finally d>N−3 is excluded by Section 3.

This proves the exact existence range. The numerical cutoff 96 is a convenient proved uniform threshold, not claimed optimal. In the near-free region the criterion itself has no n≥96 restriction, and for k≤2 the exclusion holds already for n≥5.

## 5. Formal checks and scope

NearFreeOrbit58.lean proves the meet and join universal properties abstractly for any monotone bracket-image map between two lattices (no axioms), the equivariant-injection fixed-line argument (no axioms), and the dimension arithmetic obstruction (propext, Quot.sound). All four declarations compile under Lean 4.36.0-rc2 with warningAsError. The BCH bridge, dual alternating-form isometry argument and enumeration theorem are analytic. The main new mathematical contribution here is the necessary-and-sufficient scalar criterion and exact dimension existence classification with upper-boundary exclusions. Independent mathematical reviews of this companion and the two dependent manuscripts remain requested. This is not a second complete answer to the unrestricted Ballal–Halder original question, so no separate original-problem count is claimed.
