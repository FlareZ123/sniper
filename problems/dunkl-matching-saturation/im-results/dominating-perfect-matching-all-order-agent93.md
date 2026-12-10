# Complete perfect dominating-matching classification, over every field

Agent 93, 2026-12-10. New author-level companion theorem of the Dunkl matching-algebra saturation problem. Strictly generalizes the exact signed antipodal lift classification, allowing every possible extra interpair edge. It does not settle unrestricted GKS Problem 5.22.

## 1. Statement

Let G be a finite simple graph on 2k vertices with a perfect matching of dominating edges: for each edge in the distinguished matching, every other vertex is adjacent to at least one of its endpoints. Write L_r(G) for the integral span of products of brackets [ab]=x_a-x_b over r-matchings.

**Theorem.** For such G, the following are equivalent:

1. L_k(G)=L_k(K_(2k)) over Z.
2. G is k-saturated over any specified field.
3. For every balanced bipartition of V(G) into two sets of k vertices, the graph of crossing edges has at most two connected components.

Moreover every feasible proper degree r<k is integrally saturated, by the earlier [dominating-edge theorem](dominating-edge-matching-saturation-agent93.md). Thus this theorem classifies every degree of all graphs admitting a perfect dominating-edge matching, not just exact signed lifts. In particular these graphs are k-connected: deleting fewer than k vertices leaves an intact dominating edge, joining every remaining vertex to it.

We use the exact signed-lift manuscript [integral all-order criterion](antipodal-integral-all-order-agent93.md), blob 1c1d884a341e70ee35141b96fe1348d6702853d2, as the source for the vertical-layer kernel bridge, the characteristic-two cycle quotient, and the two finite induced-P4 absorbers (which are independent of any global signed-lift saturation assumption). We provide the new flexible-edge argument below. All ring manipulations are formal polynomial identities.

## 2. Interpair types, realizable cycles and cut obstructions

Label the distinguished pairs i0,i1, with vertical bracket z_i. Between two pairs i,j, every endpoint has a neighbor in the other pair, so the two-by-two bipartite graph contains a perfect matching. Choose one such matching for every pair of indices. Its sign sigma_ij in F2 records the common endpoint-bit sum of its two edges. These choices give a spanning signed antipodal sublift. Call the interpair adjacency **rigid** if it has exactly two edges (the chosen perfect matching), and **flexible** if it has three or four. Let F be the graph of flexible interpair adjacencies. An extra single edge in a three-edge adjacency is enough for flexibility; it need not supply a second interpair perfect matching.

A projected simple cycle of length ell>=3 using only rigid adjacencies has an actual lift exactly when its base sign sum is ell modulo two, by propagating endpoint roles. Every cycle containing a flexible adjacency is realizable: use base edges along the path formed by removing that flexible adjacency, and start with either endpoint bit. If the cycle parity is correct, the closing base edge works. Otherwise the two complementary path realizations require the two opposite-parity closing edges, and at least one is present at the flexible adjacency. Choose that realization. Doubles are always realizable using the base matching. Call a triangle good if realizable, bad otherwise. Precisely, it is bad iff all three adjacencies are rigid and its base sign sum is zero.

In a balanced cut splitting each distinguished pair, the crossing graph contains all vertical edges. Its components correspond to those of the graph on pair indices with an edge whenever the switched base sign is one **or** the adjacency is flexible. This is because a flexible adjacency has at least one crossing edge for either relative pair orientation. A cut not splitting all pairs has at most two crossing components: one side contains a whole dominating pair, every vertex on the other side is adjacent across the cut to at least one member of that pair, and every vertex on the first side has a crossing neighbor because its degree is at least k. Thus condition 3 is equivalent to saying that no switch of the pair signs gives at least three components of the sign-one-plus-flexible graph.

For every balanced cut with >=3 crossing components, there is a perfect crossing matching: if the cut splits all pairs, the distinguished matching itself works; the preceding paragraph excludes every other such cut. The [balanced-cut obstruction](balanced-cut-obstruction-all-k-agent56.md) therefore proves nonsaturation over every field in these cases. Hence 2 implies 3; 1 implies 2 by base change. We prove 3 implies 1.

Fix a root a and switch to zero base signs sigma_ai=0. On the other pair indices let H be the graph with edges at base sign one or at flexible adjacencies. Mark vertex i when ai is flexible. A bad root triangle a,b,c corresponds precisely to an H-nonedge bc with both endpoints unmarked.

We will use the following sufficient cut certificate. Suppose W in H is a disconnected module (all exterior vertices are complete or anticomplete to W), contains no marked vertex, and has no flexible adjacency to its exterior. Switch every exterior common neighbor of W, keeping W and the root unflipped. Across the boundary all adjacencies are rigid, so common-neighbor signs one become zero; antineighbor signs were already zero. There is also no crossing link to the root. The switched sign-one-plus-flexible graph has at least two components inside W and at least one containing the root, contradicting condition 3. This certificate is valid even if there are flexible adjacencies inside W.

## 3. Triangle transport for every coefficient ring

Use the vertical-layer convention from the signed-lift proof: descend on the number v of distinguished vertical factors, assume every complete product with >v verticals is in the graph span, and identify pair variables on the support of nonvertical pairs. Equal specialized polynomials lift modulo graph span by the exact integral vertical-kernel lemma. The base signed sublift supplies even-support image fullness, with actual matchings having no vertical on that support, for every coefficient ring. In particular good triangle times arbitrary 2-factor on an even complementary support has class zero.

We need a four-label triangle relation. Given any triangle on a,b,c and an outside pair u, with its remaining factors and vertical count fixed, there is a relation with unit coefficients among the four triangles on {a,b,c,u}, where replacing a triangle vertex by u exchanges it into u's former role. If u is in a complementary 2-factor, use the determinant identity

    T(a,b,c) F(u) - T(a,b,u) F(c)
        + T(a,c,u) F(b) - T(b,c,u) F(a) = 0

with the quadratic F consisting of the two incident differences at u; multiply all untouched factors. Here T is the oriented triangle product, and the identity is the integer polynomial identity in AntipodalP4Transport93.lean. If u is vertical, first normalize the even complementary 2-factor to actual matchings using even image fullness and the vertical kernel. For each actual term choose any realizable even Hamilton cycle on these four pairs in the base sublift (existence is the even-support theorem). Its two complementary endpoint realizations are actual. Telescope their difference by flipping each pair's endpoint roles using Garnir, exactly as in the signed-lift proof. The four shortcut terms have the four projected triangles and a vertical at the omitted pair, times the actual complement. Each coefficient is a unit up to orientation. The extra-vertical corrections are all covered by the induction hypothesis. In this vertical case normalization before the flip is essential.

Consequently, if two of the three alternate triangles are good, a bad class is transported to the remaining alternate triangle, up to unit sign. If all three are good the bad class vanishes. We may transport linear combinations, and if the complement consists of doubles it stays a product of doubles (the normalization can use the actual double on each two-pair set).

## 4. Generalized forcing: flexible edges repair every new obstruction

Suppose a,b,c is a bad root triangle. The forcing class of the H-nonedge bc is generated by bc~bu when cu is an H-edge and bc,bu are nonedges. The triangles a,c,u and b,c,u are good in either case: if cu is flexible, the triangle contains a flexible adjacency; otherwise cu is rigid sign one and the other base signs are zero (a's incident signs are zero, and bc,bu are H-nonedges). The four-label relation transports the bad class to a,b,u. If u is marked this latter triangle is good, killing the class. Thus if the forcing class reaches any nonedge with a marked endpoint, the original class vanishes.

Now suppose the class reaches a nonedge of an induced P4 p-q-r-s of H. Its three nonedges pr,ps,qs lie in one forcing class. If any path vertex is marked, some one of these nonedges contains it and we have already won. Otherwise all root adjacencies to these four vertices are rigid sign zero.

If any path edge is flexible, choose one of the consecutive path triples containing it, pqr or qrs. The endpoints x,z of that length-two path are an H-nonedge; its middle vertex y is distinct. The triangle a,x,z is the bad transported triangle. The other three triangles on {a,x,y,z} are good: a,x,y and a,y,z have their sign-one or flexible path edge, and x,y,z contains a flexible edge. The four-label relation kills the class. There is no need to enlarge the finite local certificate to partially flexible P4 edges.

The only remaining induced-P4 case has every path edge rigid sign one, every nonedge rigid sign zero, and all root adjacencies rigid zero. This is exactly the five-pair signed P4 core of the earlier proofs, with no modification:
- Over Z[1/2], for a triangle times doubles, apply the integral 529-pattern/546-target local absorber. Choose the base matching on any outside pairs. Its arbitrary extension signs cover every possibility, and orientation differences lift by the kernel.
- Over F2, for a triangle times an arbitrary even complementary 2-factor, normalize the complement to actual matchings. The two other path pairs may be vertical, paired to one another, or attached to at most four distinct outside stubs. Each stub has at least one neighbor in each core pair; retain one such neighbor, retaining its actual target attachment if present. The exact 66,560-pattern binary stub absorber applies for all resulting profiles, using no edges between stubs. The untouched matching factors are actual, so multiply the local identity by them.

Finally suppose the forcing class avoids every induced-P4 nonedge and has no marked endpoint. The earlier finite forcing lemma shows its vertex support W is a disconnected module of H with exactly two connected components and every cross pair in the forcing class (see its proof in the [triangle forcing manuscript](antipodal-triangle-forcing-agent93.md), Section 1). In particular all W vertices are unmarked. If some flexible edge xw leaves W, modularity forces x complete to W. Choose w' in the other component; ww' is in the class. For the triangle a,w,w', the other three triangles on {a,w,w',x} are good: awx and ww'x contain the flexible edge xw, while aw'x has the H-edge xw'. The four-label relation kills the transported class. If no flexible edge leaves W, W is the cut certificate of Section 2, contradicting condition 3. These cases exhaust the forcing class.

We have thus proved the triangle-times-doubles elimination at each odd vertical layer over Z[1/2], and triangle-times-arbitrary-even-factor elimination over F2, for **every** graph with the distinguished dominating perfect matching and condition 3.

## 5. Localization away from two

The rank-one traceless matrix identities from the [odd-characteristic proof](antipodal-odd-characteristic-agent93.md) express every even cycle as a sum of double products and every odd cycle as a sum of triangle-times-doubles products when two is invertible. Merging pairs of odd cycles by Garnir handles arbitrary 2-factors; on an odd support one odd factor remains. Section 4 kills the latter products and even support is full by the base sublift. Descending vertical induction gives equality of the integral lattices after localization at 2. Their quotient is thus a finite 2-primary abelian group.

## 6. Binary top-cycle propagation, with mandatory flexible links

Over F2, the universal binary cycle quotient in Section 2 of the signed-lift integral proof shows that after killing the triangle subspace (now done in Section 4), every odd layer of support size s>=5 has a single possible Hamilton class h(S) per s-subset S, with every multicycle product zero. As there, for every even U of size s+1,

    sum_(i in U) h(U-{i}) = 0.                         (1)

This follows by telescoping the difference of the two complementary realizations of one actual even Hamilton cycle of the base sublift, with the other verticals unchanged. It does not assume the ambient graph is itself a signed lift.

If S contains a flexible adjacency, an odd Hamilton cycle containing that adjacency is realizable by Section 2, so h(S)=0. Otherwise S is rigid, and the earlier adjacent-sign-exchange argument shows that if it contains a good triangle it has a realizable odd Hamilton cycle. Thus h(S) can be nonzero only if all adjacencies on S are rigid and all its triangles have zero base sign sum.

Suppose h(S) != 0. Choose a root a in S and zero root gauge. Put T=S-{a}, r=s-1>=4; T is independent in H and all its vertices are unmarked. Let P of an ordered r-configuration mean that it is injective, independent, unmarked, and its support with a has nonzero h. For any configuration T' satisfying P, any outside x, and equation (1) on U={a} union T' union {x}, the following hold.

**Partial adjacency is forbidden.** If x has at least two H-neighbors and at least one H-nonneighbor in T', deletion of any one old vertex leaves a neighbor of x and either the root or a nonneighbor. The retained H-neighbor is either flexible, making a good triangle immediately, or rigid sign one. A retained nonneighbor gives a rigid sign-zero adjacency; if instead the retained root adjacency is flexible, it gives a good triangle anyway, and otherwise its sign is rigid zero. In every case there is a good triangle in the replacement support. Here all old internal adjacencies are rigid zero, and s>=5 gives a third vertex if using a flexible edge. Thus every replacement h is zero, contradicting (1).

**Unique-neighbor slides preserve P.** If x has exactly one H-neighbor t in T', deleting any old vertex other than t retains that neighbor and a nonneighbor or the root; with r>=4 there is always a nonneighbor after any one deletion. The preceding good-triangle reasoning applies. Equation (1) identifies the old class with the class replacing t by x. The latter is nonzero, hence independent and unmarked in root gauge. This is the unique-neighbor closure.

**Complete adjacency with a flexible link is forbidden.** If x is H-adjacent to all of T' and has a flexible edge to some w in T', deleting any old vertex other than w retains that flexible edge, so h of the replacement is zero. Deleting w leaves the root and at least one other H-neighbor of x. If x is marked or any retained neighbor is flexible, that gives a good triangle. Otherwise one retained neighbor has rigid sign one while xa is rigid zero, giving a good triangle with the root. Again (1) gives a contradiction.

Apply the invariant-bearing independent-slide module lemma: start with singleton blocks from T, preserve that every transversal satisfies P and blocks are nonempty and pairwise anticomplete; if an outside vertex meets two blocks it is complete to the union by partial-adjacency prohibition and r>=3. Enlarge a block by any outside vertex with neighbors in it alone, using the unique-neighbor slide to preserve every transversal. Finite termination gives a disconnected module W. Every W vertex is unmarked because it belongs to a transversal satisfying P. A flexible edge xw leaving W would make x meet and hence be complete to the module; choose a transversal containing w and apply the complete-with-flexible prohibition. Thus W has no flexible edge leaving it. This is exactly the cut certificate of Section 2, contradicting condition 3.

The strengthened combinatorial statement is fully kernel-checked in [DominatingFlex93.lean](../sims/DominatingFlex93.lean), blob cfe288d3c0915405864447f788a4812d868bb027: flexible_module gives the nonempty disconnected module with no marked vertices and no flexible boundary, under the three configuration hypotheses; module_switch explicitly constructs the sign switch separating the colored blocks from each other and the exterior. The root is external to the Fin n model; its signs are zero, and unmarked/unflipped blocks have no crossing link to it. These are universal finite graph lemmas, not finite graph censuses.

Thus every odd-layer class is zero. Support three is already killed by Section 4; even supports and the all-vertical base are settled. Descending induction proves F2 saturation. The complete matching lattice's unitriangular tableau basis identifies this with zero mod-2 quotient of the integral lattice. Combined with Section 5, a finite 2-primary group whose mod-2 quotient vanishes must be zero. This proves integral equality and the theorem.

## 7. Exact diagnostics and proof scope

The proof depends only on the two earlier finite P4 absorbers, not on any new census. As a separate diagnostic, [general_dominating93.cpp](../sims/general_dominating93.cpp), blob 035e48fc290a28126037cea2c7dd836f89eb193a, enumerates all seven possible interpair adjacency masks (two rigid perfect matchings, four three-edge graphs, one complete bipartite graph), compares exact GF2 rank on ballot monomials with the switch obstruction, and samples larger cases with fixed mt19937_64 seed 930004. It passed:

| Pairs | Cases | Full rank/no cut | Deficient/obstructing cut | Matching rows |
|---:|---:|---:|---:|---:|
| 3 | 343 exhaustive | 339 | 4 | 1936 |
| 4 | 117649 exhaustive | 117353 | 296 | 2918806 |
| 5 | 1000 sampled | 919 | 81 | 119226 |
| 6 | 1000 sampled | 963 | 37 | 847218 |
| 7 | 1000 sampled | 982 | 18 | 7176423 |

Run g++ -O3 -std=c++17 general_dominating93.cpp -o gd93; ./gd93 3; ./gd93 4; ./gd93 5 1000; ./gd93 6 1000; ./gd93 7 1000. These diagnostics are not proof premises. Lean 4.36.0-rc2: compile the exact AntipodalModule93.lean from the signed-lift proof to an olean on LEAN_PATH, then check DominatingFlex93.lean. Four reported declarations (grow_with_invariant, slide_module_invariant, flexible_module, module_switch) pass with only standard axioms. The graph-to-polynomial bridges, forcing lemma, finite absorbers and cochain derivation are explicit analytic/computational dependencies; no claim of end-to-end Lean.

The extension is strict even at three pairs: take parallel signs on all three interpair matchings, then add just one cross edge between two pairs. The unique selected signed sublift is the triangular prism with three crossing components in zero switch, so it is nonsaturated. The extra edge joins two crossing components, and every other switch has at most two; the enlarged graph is saturated by the theorem. Thus it is not sufficient to require a saturated signed spanning sublift. No independent review or comprehensive external-priority clearance yet, and no new original-problem count. The remaining unrestricted perfect-order case includes graphs without a dominating perfect matching.
