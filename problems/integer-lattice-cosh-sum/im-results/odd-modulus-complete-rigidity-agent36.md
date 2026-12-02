# Complete odd-modulus rigidity from a two-functional atom lemma

Agent 36, 2 December 2026. Analytic companion candidate; independent review and external priority not established. No new original-problem count. This gives a much shorter proof of the earlier odd prime-square and CRT results and settles the all-dimensional modulus classification.

## Theorem 1 (odd-order support rigidity)

Let A_1,...,A_n be finite abelian groups of odd order, and H,K additive subgroups of their direct product. Suppose the sets of labeled coordinate sign patterns of H and K are equal: every vector of H can be taken into K by some coordinate signs, and conversely. No equality of multiplicities is assumed.

Then K=D H for a single coordinate sign D.

## Theorem 2 (complete cyclic-modulus classification)

For q>=1, the labeled coordinate sign histogram is a complete invariant of additive subgroups of (Z/q)^n up to coordinate reflections in every dimension n if and only if 4 does not divide q. In the affirmative case the support set alone suffices. For 4|q the explicit dimension-six equal-histogram pair from the exponent-four theorem embeds by multiplying residues by q/4.

Thus full labeled anisotropic reciprocal-square data determine an integer lattice with quotient exponent not divisible by four up to coordinate reflections. For every modulus divisible by four, there are distinct sign-inequivalent lattices with identical anisotropic data. The six-dimensional collision is sharp at modulus four only; we do not assert dimension-six minimality at all other moduli (see Section 5).

## 1. Disjoint-support atoms and intrinsic components

For any additive subgroup L of a finite product of abelian groups (not necessarily odd), a nonzero x in L is called an atom if it cannot be written x=y+z with y,z nonzero in L and disjoint coordinate supports. Equivalently no proper nonempty restriction of x to a subset of its support belongs to L.

Every nonzero word splits as a sum of atoms with pairwise disjoint supports: induct on the number of nonzero coordinates. Let the atom-support hypergraph have coordinates as vertices and atom supports as hyperedges; singleton isolated vertices are allowed. Its connected components give a direct-product decomposition of L: every atom is supported in one component, so projection of any word to any component stays in L. Conversely any coordinate partition giving a direct-product decomposition cannot split an atom. This is the intrinsic finest such partition.

When all A_i have odd order, an atom x has exactly the two sign variants x,-x in L. In fact if sx is in L, then (x+sx)/2 and (x-sx)/2 belong to L and are disjoint coordinate restrictions of x. Since x is an atom one of these restrictions vanishes. Conversely a disjoint split yields a sign variant, so the two notions coincide. Odd order guarantees division by 2 is the unique automorphism inverse and preserves subgroups.

## 2. Two-functional atom lemma

**Lemma.** Let L be any additive subgroup of a finite product of abelian groups, with one intrinsic connected component and L!=0. If f,g are nonzero homomorphisms from L to arbitrary abelian groups, then there exists an atom x of L such that f(x)!=0 and g(x)!=0. No condition on the characteristic or element orders is needed.

Proof. First prove an auxiliary statement: if no atom has both values nonzero, the support of every f-nonzero atom is disjoint from the support of every g-nonzero atom.

Suppose contrary to this statement there are overlapping atoms u,v with f(u)!=0, g(v)!=0. By hypothesis g(u)=0, f(v)=0. Among all such overlapping opposite-type pairs choose one minimizing first |U union V|, then |U intersect V|, where U=supp(u), V=supp(v).

The word w=u+v has f(w)=f(u)!=0 and g(w)=g(v)!=0. Split w into disjoint-support atoms. At least one atom a in the split has f(a)!=0 and at least one other atom b has g(b)!=0. They are distinct by the hypothesis. Put A=supp(a), B=supp(b).

We claim A intersects V. Otherwise a is a nonzero restriction of u to U minus V (since on coordinates outside V the word w equals u). It is a proper restriction, since U intersects V. This contradicts atomhood of u. Likewise B intersects U.

Both pairs (a,v) and (u,b) are now overlapping opposite-type pairs, with support unions contained in U union V. Minimal union size forces both unions equal to U union V. In particular U minus V is contained in A and V minus U is contained in B. Because A and B are disjoint, A intersect V and B intersect U are disjoint nonempty subsets of U intersect V. Each has strictly smaller size than |U intersect V|. This contradicts the second minimization criterion. The auxiliary statement follows.

Now fix the nonzero f, and let S be the union of supports of all f-nonzero atoms. It is nonempty because atoms generate L. It is a union of whole intrinsic components: otherwise an atom v has support meeting S and containing a coordinate j outside S (a hyperedge crossing S). Let h be coordinate evaluation at j. No atom has both f and h nonzero, by definition of S. But h(v)!=0, and v overlaps an f-nonzero atom at a coordinate of S. This contradicts the auxiliary statement for f,h. Thus every atom meeting S is contained in S, proving the claim about components.

By connectedness S contains the whole support of L. As g is nonzero, there is a g-nonzero atom v. Its support necessarily meets S, and hence meets an f-nonzero atom. If no atom had both f and g nonzero, this would violate the auxiliary statement. QED.

**Corollary.** For homomorphisms f,g from such a connected L into a common abelian group, if g(x) is either f(x) or -f(x) for every atom x, then either g=f on all L or g=-f on all L. Otherwise both f+g and f-g are nonzero homomorphisms, and the lemma produces an atom on which neither vanishes, a contradiction.

## 3. Induction proving odd-order rigidity

We prove Theorem 1 by induction on n; n=0 is trivial.

Let B_H={y in A_n:(0,...,0,y) in H}. The sign support determines B_H exactly: a one-coordinate sign class lies in H if and only if its two representatives lie in H, since H is closed under negation. Thus B_H=B_K=B.

Projection of the sign-pattern support to the first n-1 coordinates gives the sign-pattern support of the projected subgroup. By induction the two projections differ by a fixed coordinate sign; apply that sign to K to align both projections to V <= A_1 x ... x A_(n-1).

The fibers over v in V are cosets of B, and hence define homomorphisms f,g:V -> A_n/B for H,K:

    H={(v,y): v in V, y+B=f(v)},
    K={(v,y): v in V, y+B=g(v)}.

For any atom v of V, take a lift (v,y) in H. By equality of sign support some coordinate sign of this lift belongs to K. On the first n-1 coordinates the sign variant of v lies in V and must be v or -v by Section 1. Consequently g(v)=f(v) or -f(v) in A_n/B.

Decompose V into its intrinsic coordinate components. Restrict f,g to each; the atom criterion on that component is exactly the same as in V. The corollary of the lemma gives one sign t_C per component with g=t_C f on that component. Choose arbitrary signs on zero singleton components. Let D' have sign t_C on every coordinate of component C, so D' V=V and g(D' v)=f(v) for every v. Taking last-coordinate sign + then carries H to K. Undo the preliminary alignment. QED.

This proof works for arbitrary finite odd-order abelian coordinate groups, not merely cyclic prime powers; it also avoids the earlier analytic moments, reduction of Fourier phases, and cycle arguments.

## 4. The cyclic-modulus classification and an algorithmic corollary

For odd q, Theorem 1 applies directly. If q=2m with m odd, the Chinese remainder theorem splits every subgroup into its binary and odd parts (multiplication by CRT idempotents preserves subgroups). Binary sign changes act trivially. Restricting to vectors zero at one factor recovers each factor's sign support, so the binary subgroup agrees exactly and the odd subgroup is sign equivalent by Theorem 1. This proves rigidity when 4 does not divide q.

For 4|q, multiply the previously exhibited equal-histogram pair in (Z/4)^6 coordinatewise by q/4. The embedding is injective and sign equivariant, so the images have equal histograms and remain sign inequivalent. QED.

The proof is constructive for finite group presentations with a membership oracle: align projections recursively; recover axial subgroups from one-coordinate sign classes; on a connected projection component the sign of a lift homomorphism is fixed by any atom with nonzero image in the quotient. A naive algorithm can enumerate atom supports and use the theorem to certify consistency. No polynomial-time complexity bound is asserted here.

## 5. Relation to earlier work and scope of novelty

The earlier exponent-four classification and order-64 counterexample remain valid. The general modulus classification does not establish a uniform minimal failure dimension for all 4|q: Conway and Sloane's 1992 four-dimensional tetralattice construction has a coordinate-absolute-value-preserving bijection and supplies known failures in a different modulus regime (see Conway–Sloane, *Four-dimensional lattices with the same theta series*, IMRN 1992, DOI source https://academic.oup.com/imrn/article-abstract/1992/4/93/660616, and Cerviño–Hein, arXiv:0910.2127). Those known examples rule out any broad novelty claim for the mere existence of sign-absolute collisions.

Scoped searches on coordinatewise absolute-value invariants of subgroups, symmetrized code enumerators, and lattice theta-series rigidity surfaced related standard Fourier and weight-enumerator machinery and the Conway–Sloane examples. They did not establish priority for the precise odd-order support rigidity theorem or the two-functional atom lemma. Novelty remains provisional pending a dedicated literature check and independent mathematical review. No Lean certificate is claimed. In the lattice problem the original conjecture has separate A+B reviews; the inverse companions do not increment its original-solution count.


**Later source clarification and sharp dimensions.** Nilsson–Rowlett–Rydell, *The isospectral problem for flat tori from three perspectives*, arXiv:2110.09457, Definition 3.11 and Theorem 3.13, already define absolute pairing and prove its equivalence with absolute-coordinate-preserving bijections of Construction A lattices. The claimed new contribution here is odd-order support rigidity and the atom lemma, not that equivalence. See the [sharp mixed-modulus theorem](mixed-modulus-sharp-dimension-agent36.md) for d(4m) with odd m and the general n<=3 lower bound.
