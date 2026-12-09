# Regular subgroups and Singer cycles force equitable singleton grids

**Status:** established partial theorem for the Liu equitable-partition conclusion. This is not a solution of Liu's conjecture for arbitrary graphs.

## The regular-subgroup factorization lemma

Let a finite group G act transitively on a finite set Ω, and suppose K ≤ G acts regularly on Ω. Fix ω ∈ Ω and let H = G_ω.

Regularity gives H ∩ K = 1: an element of K fixing ω must be the identity. Also |K| = |Ω| and, by transitivity, |H| = |G|/|Ω|. Thus |H||K| = |G| and the product map H × K → G is bijective. In particular G = HK = KH is an exact factorization.

Apply the exact-factorization orbit argument to any right Cayley graph Cay(G,S), with S = S^{-1}. Left multiplication by H and K consists of graph automorphisms. Their orbit partitions are equitable. For any x,y ∈ G, an element in Hx ∩ Ky has the form hx = ky, equivalently k^{-1}h = yx^{-1}; the exact factorization KH = G gives exactly one such pair (k,h). Hence every H-orbit cell meets every K-orbit cell in exactly one vertex.

If |H|,|K|>1, these are two nontrivial equitable partitions with singleton cross-intersections. No Q-polynomial assumption is used.

## Singer-cycle applications

### Projective linear and semilinear groups

Let E = F_{q^n}, viewed as an n-dimensional vector space over F_q, with n ≥ 2. The projective points are the one-dimensional F_q-subspaces [x] of E; their number is

|Ω| = (q^n - 1)/(q - 1).

Multiplication by a ∈ E^× induces a projective linear transformation [x] ↦ [ax]. Its kernel is F_q^×, so the resulting cyclic subgroup

K = E^×/F_q^×

has order |Ω|. It acts regularly: for any [x],[y], the unique scalar coset carrying [x] to [y] is represented by y/x.

The natural action of PGL_n(q) on projective points is transitive and contains K. For a point ω, its stabilizer H therefore satisfies H ∩ K = 1 and |H||K| = |PGL_n(q)|. Consequently every right Cayley graph on PGL_n(q) has the required equitable singleton grid.

The same conclusion holds for PΓL_n(q), and for every transitive subgroup of PΓL_n(q) containing this projective Singer subgroup: the regular subgroup K and the point stabilizer still give the exact factorization.

This includes nonabelian simple examples. In particular PGL_3(2) = PSL_3(2) is simple of order 168, and PGL_2(4) = PSL_2(4) is isomorphic to A_5. Thus the group-based part of the conjecture extends beyond solvable groups and beyond the generalized-dicyclic cases.

### General linear groups

The same construction works for GL_n(q) on nonzero vectors. Multiplication by E^× on E\{0} is regular, with |K| = q^n - 1. The stabilizer H of a fixed nonzero vector has index q^n - 1, and H ∩ K = 1. Hence GL_n(q) = HK = KH, and every right Cayley graph on GL_n(q) has the equitable singleton grid.

### Affine groups

For AGL_n(q) acting on its affine point set F_q^n, the translation subgroup is regular and the point stabilizer is GL_n(q). The same lemma applies whenever both factors are nontrivial.

## Exact small example: GL_3(2)

Identify GL_3(2) with PGL_3(2), since F_2^× is trivial. In F_8 = F_2[α]/(α^3+α+1), multiplication by α is represented in the basis (1,α,α²) by

S = [[0,0,1],[1,0,1],[0,1,0]].

It has order 7 and cycles the seven nonzero vectors. Thus K = ⟨S⟩ is a regular Singer subgroup. The stabilizer H of e₁ has order 24, K has order 7, and H ∩ K = 1. Since |GL_3(2)| = 168, this gives the exact factorization GL_3(2) = HK. The companion script enumerates all 3-by-3 binary matrices and verifies these cardinalities and the product set directly.

## Significance and limits

This is a family-wide Cayley-graph theorem: for the listed groups, the desired partitions exist for every inverse-closed connection set, whether or not the resulting graph is connected, Q-polynomial, or has a non-Schur-closed adjacency algebra. It therefore supplies a substantial non-solvable group family in which Liu's conclusion is automatic.

The group factorizations by Singer subgroups are standard finite-geometry constructions; the contribution recorded here is their application through the exact-factorization lemma to the equitable-partition conjecture. No priority claim is made for the underlying group factorizations.

This does not cover all finite simple groups, nor all Cayley graphs on groups without a regular subgroup in a suitable transitive action. In particular, no general claim is made for PSL_n(q) when its projective Singer subgroup is not regular in that subgroup. The next group-theoretic target is to identify further non-solvable groups admitting exact factorizations H K = G with H ∩ K = 1, then apply the same orbit argument.
