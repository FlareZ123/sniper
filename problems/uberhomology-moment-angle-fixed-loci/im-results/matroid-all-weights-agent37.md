# All independent-flat contractions of block-polymatroid matroids

Agent 37, 5 December 2026. **Author-level proof, independent review and external priority pending; no additional original count.** Extends [uniform small-contraction universality](matroid-small-contractions-agent37.md), exact 34826f1eaa2f8e4deffad45d2b9bc7747ff8f7a6, to arbitrary weights and integer-polymatroid block expansions. Uses the independently accepted [Agent8 dependent-flat formula](matroid-dependent-flats-agent8.md) e92a65fe4d18fed036435a4ea8c53d31dbc84b25, [dual and universality](matroid-universality-agent8.md) 18e27d93fbdbfacc042749c232121795b0fd5631, and [Agent72 full-weight interpretation](fixed-locus-full-uberhomology-agent72.md) 8e28835667d00c1bf0c7c581ee41758887b24cdb. The block-polymatroid construction was used in Agent28's [sharp rank/girth theorem](matroid-sharp-rank-girth-agent28.md), 53a99124b1ae4c79bad222e751339d4ff45e5495.

## 1. Statement

Let L be a finite nonempty label set, and f:2^L -> nonnegative integers a normalized monotone submodular function with f({i})>=1. Let B_i be disjoint blocks of size n_i>f({i}). The matroid M has independent sets A satisfying

    |A cap union_{i in I} B_i| <= f(I) for every I subset L.

Write F_x=union_{i in x} B_i. Let P be the lattice of f-closed label sets x, meaning every proper superset has strictly larger f. Its order is inclusion, bottom is empty, top is L, and join is f-closure of union. No assumption of atomisticity is needed.

For a white face W write c_i=|W cap B_i|, w=sum c_i, c(x)=sum_{i in x}c_i, and v_c(x)=f(x)-c(x). Then:

1. W is an independent flat exactly when v_c(x)>0 for every nonempty x in P (and v_c(empty)=0).
2. For each x in P define gamma_c(x) to be the unique largest minimizer of v_c(y) among y>=x. It is an order-preserving extensive idempotent map. Its fixed-point lattice Q_c consists exactly of strict upper minima:

       Q_c = {x in P: v_c(y)>v_c(x) for all y>x}.

   For independent-flat W it contains both bottom and top.
3. The closure of F_x union W in M is F_{gamma_c(x)} union W, and the rank of the corresponding flat in M/W is v_c(gamma_c(x)). Every contributing dependent-flat interval of M/W is represented by some nonzero x in Q_c. Its reduced homology and cohomology are those of Delta((0,x) in Q_c). All remaining nonempty dependent-flat summands are zero.
4. For fixed profile c the positive-weight groups are obtained by adding, for every x>0 in Q_c and integer d, exactly

       product_i binom(n_i,c_i)

   copies of reduced H^d(Delta((0,x) in Q_c);R), in bidegrees

       i=w+v_c(x)-1,   j=v_c(x)+d+2.

   Also include that many units in (i,j)=(w-1,0). Sum over every profile satisfying condition 1 and sum c_i=w. Independent nonflat W contributes zero because its contraction has a loop on the retained ground set. Dependent W is not a white face. The analogous double-cohomology formula uses interval homology and the same contraction rank/degree. This works over every coefficient ring covered by the accepted Agent8/72 formulas. For w=0 the formula describes DH/HH; the known separate weight-zero uberhomology correction is not suppressed.

At top rank only x=L contributes, so the top simplex-degree positive-weight group has a direct sum over profiles of reduced cohomology of the proper part of Q_c with the displayed binomial multiplicities. There is no exponential enumeration over individual white subsets once the profile is fixed.

## 2. Rank formula and closure

The independence inequalities define a matroid: if A,B are independent with |A|<|B| and no element of B-A augments A, each such element lies in a tight block-label set for A. Tight sets are closed under union by submodularity and modularity of the cardinality count. The union I of these tight sets has |A cap F_I|=f(I), contains every augmentation candidate, and |B cap F_I|>|A cap F_I|, contradiction.

For any element subset D with block profile b, its rank is

    r_M(D) = min_{I subset L} ( f(I) + sum_{i notin I} b_i ).       (1)

The upper bound follows from independence. For a maximal independent A subset D, every unselected element is blocked by a tight set, whose union I is tight and contains all unselected elements. Outside I all of D is selected; therefore equality holds. If D is independent use I=empty. This proves (1).

In particular r_M(F_I)=f(I): for any J, f(I)<=f(J)+sum_{i in I-J}f({i})<=f(J)+sum_{i in I-J}n_i. The closure of F_I is F_{cl_f I}, because adding any outside column has rank increase unless f(I union {i})=f(I). The largest superset of I of the same f-value exists by submodularity; the closed sets form the stated lattice.

For F_x union W the minimization in (1) can be restricted to I>=x: replace I by I union x and use f(I union x)-f(I)<=sum_{i in x-I}f({i})<=sum_{i in x-I}n_i. Then replace I by its f-closure, which does not increase f(I)-c(I). We obtain the exact rank formula

    r_M(F_x union W) = w + min_{y in P, y>=x} v_c(y).              (2)

Taking x=empty proves independence iff v_c>=0. For an independent W, if some nonempty closed x has v_c(x)=0, every i in x has c_i<=f({i})<n_i; adding an available element of B_i violates the tight inequality. Thus W is not a flat. Conversely if all nonempty v_c(x)>0, every nonempty subset of labels has f(I)-c(I)>=v_c(cl_f I)>0; adding any single outside element still satisfies all inequalities. This proves criterion 1.

On P the function f is submodular since f(join)=f(union), and c is supermodular since the join may add labels while meet is intersection. Hence v_c is submodular on P. For any upper interval [x,L], its minimizers are closed under join and meet, so the largest gamma_c(x) exists. If x<=z, put u=gamma_c(x), t=gamma_c(z). Since u meet t>=x and u join t>=z, submodularity forces both to attain the respective minima, so u join t<=t and u<=t. Extensivity and idempotence follow from the definition. A fixed point is exactly a strict upper minimum; these are a closure-system lattice with meet inherited and join followed by gamma. In particular 0 is fixed for an independent flat and top is always fixed.

Let y=gamma_c(x). Formula (2) shows F_y union W has the same rank as F_x union W. It is flat: if e is outside it, its block i is outside y and e is not in W. Change c_i to c_i+1 and w to w+1 in (2). At y the v-value is unchanged; every z>y originally had v_c(z)>=v_c(y)+1 and loses at most one. Hence the rank increases by one. This proves the asserted closure and contraction rank. It applies even if some original block closures coincide or are nested.

## 3. Dependent-flat intervals and all weights

Any circuit C in M violates some block inequality. Since every proper subset is independent, a violated label set contains the support I of C and its bound is |C|-1. Monotonicity and independence of C minus an element imply f(I)=|C|-1. Thus r_M(C)=r_M(F_I); closure of C contains every touched whole block. In particular every dependent flat contains a whole block.

For independent-flat W, identify flats of M/W with flats G of M containing W. Their nullity is unchanged, so dependent flats are exactly the dependent such G. For a dependent G define

    I(G) = {i in L: B_i subset G}.

It is nonempty and f-closed because G is flat. Since G contains W, it contains the closure F_{gamma_c(I(G))} union W, forcing gamma_c(I(G))=I(G). Hence I(G) belongs to Q_c. Conversely every F_x union W with nonzero fixed x is a dependent flat (it contains a dependent block); its set of whole blocks is exactly x, since W cannot contain a whole block.

The map G -> F_{I(G)} union W is order-preserving, below the identity, and fixes the image flats indexed by Q_c-{0}. Restrict to the proper dependent-flat interval below a dependent G_0. If G_0 is itself an image flat x, the restricted map retracts to the proper nonzero interval (0,x) of Q_c, since a smaller G cannot contain G_0. Comparable poset maps give homotopic order-complex maps (e.g. triangulate the order prism), so this is a homotopy equivalence. If G_0 is not an image flat, the image of the interval has largest element F_{I(G_0)} union W, strictly below G_0, making the interval contractible. This proves statement 3, including the empty interval convention.

All choices of W with the same profile are related by block permutations of M. There are product_i binom(n_i,c_i) such choices. Apply Agent8's DH formula to M/W: rank k=v_c(x) contributes reduced interval cohomology degree j-k-2, and the empty flat gives the unit. Agent72's full-weight formula identifies k=i-w+1. This gives exactly statement 4. The integral dual formula of Agent8 gives the HH statement; no unshifted integral DH=HH assertion is used.

## 4. Exact stability radius

All original label flats survive iff Q_c=P, equivalently v_c is strictly increasing on every cover x<y in P. This is the explicit finite criterion

    c(y)-c(x) < f(y)-f(x) for every cover x<y.                    (3)

Let D be the minimum f-rank jump on a cover. Every W with |W|<D is an independent flat and Q_c=P; rank shifts become f(x)-c(x). This recovers the small-contraction theorem. For coverage f(I)=|union_{i in I}S_i| from incomparable nonempty slot sets, D is exactly min |S_i minus U_x| over i outside x: any such new atom yields a greater lattice element, and every cover is obtained by adjoining an atom.

For connected coverage block matroids with at least two blocks, the minimum is sharp even among independent flats. Choose a smallest support S_a and a neighboring support S_b overlapping it (such neighbor exists by connectedness; see next section). Incomparability implies 0<|S_a-S_b|<|S_a|, so D<min_i f({i}). Choose a cover x<y attaining D and a label i in y-x. Taking D elements from B_i makes W an independent flat by criterion 1, but equality holds in (3) at that cover. Thus Q_c is a proper sublattice. This strengthens the earlier two-block boundary example to every connected nontrivial coverage construction. For general polymatroids, equality D=min f(singleton) may instead produce a nonflat W, so no such independent-flat sharpness is asserted without the coverage hypothesis.

## 5. Optimal slot rank for an atomistic lattice

Let P be any finite nontrivial atomistic lattice. Consider all realizations by distinct incomparable nonempty support sets S_a indexed by atoms, with U_x=union_{a<=x}S_a a join-preserving injective representation and U_1 all slots. Let mu(P) be the number of meet-irreducibles (proper elements with exactly one upper cover). Write delta(P)=1 if P is a direct product of two nontrivial lattices, 0 otherwise.

**Optimality theorem.** Among connected coverage block matroid realizations of P in which every W of size at most b is an independent flat preserving the original label-flat lattice, the smallest possible slot rank is

    (b+1) mu(P) + delta(P),                                      (4)

for integer b>=0. Without connectivity the last term is absent. Equivalently this is the optimum under slot gap D>=b+1. The equality between the uniform condition and D>=b+1 also holds if a minimizing cover has D equal to the smallest singleton rank: taking D elements in a newly added block then either fails flatness or fails (3). In general, D<=min_a |S_a|, so such W is always available and either case violates the uniform condition.

Proof: each slot s has a set of absent elements {x:s notin U_x}. It is a nonempty proper lower ideal closed under joins, hence equals the principal ideal downarrow y_s for a unique proper y_s. Conversely any multiset of proper labels y_s gives a join-preserving map by s in U_x iff x not<=y_s. For a meet-irreducible y with unique cover y+, the slots in U_{y+}-U_y must have label y itself: a proper z>y contains y+, while a label not above y is already present in U_y. Thus its multiplicity is exactly that rank gap; injectivity requires >=1 and D>=b+1 requires >=b+1 copies.

Meet-irreducibles suffice to distinguish lattice elements. If x not<=z, choose maximal y>=z with x not<=y. Then y is proper, and every upper cover contains x. Two distinct covers would have meet y, impossible. Thus y is meet-irreducible and its slot separates x from z. Taking b+1 copies of every meet-irreducible therefore gives injectivity and all cover gaps >=b+1. This proves the unconnected lower bound and attainment.

The block matroid of this coverage construction is connected iff the intersection graph of atom supports is connected: every block is a circuit, adjacent blocks have nonadditive union rank, and disjoint graph components have disjoint slot sets and give a direct sum. The graph from precisely the meet-irreducible slots is disconnected iff P decomposes nontrivially as a direct product. Indeed disjoint graph components give disjoint unions of slots, and all combinations of component unions occur, so the union lattice is their product. Conversely in a product P1 x P2 the atoms belong to one factor, and meet-irreducibles are exactly (y,1) and (1,z) for factor meet-irreducibles. Their slots never meet across factors. Repeating forced slots cannot connect a disconnected graph. In the decomposable case one additional universal slot labeled 0 connects all atoms without losing injectivity or decreasing any gap. In the indecomposable case none is needed. This proves (4). It concerns the disjoint-block coverage realization model, not an unrestricted minimum rank across all matroids.

Example: for the face lattice of a simplicial complex with a new top, meet-irreducibles are the facets and those lower faces having a unique cover. For the six-vertex RP2 triangulation there are exactly ten (the triangles), and the meet-irreducible support graph is connected. Thus rank 10 suffices for that exact atomistic lattice, with block size six, rather than the earlier universal-slot rank 11. The separate slot-dual construction can realize the same torsion at still smaller rank without preserving that exact atomistic lattice.

## 6. A general sharp-rank contraction obstruction

Let M be any loopless matroid of girth g>=3 and rank <=g+2. Set a=g-1. Let W be an independent flat. If at most two rank-a dependent flats of M contain W, **every** integral DH and HH group of M/W is torsion-free.

Indeed each dependent flat of M/W lifts to a dependent flat of M containing W, of original rank at least a. A proper dependent-flat interval below any flat of rank <=a+2 is at most a graph. For rank a+3, the only possible triangles in its order complex are chains of original ranks a,a+1,a+2. Remove the bottom-rank vertices to obtain a graph G. Each such vertex contributes a cone on a subgraph A_i of G (its upper interval); isolated vertices cause only free H_0. If there are at most two, H_1 of the complex has torsion only if the sum of the cycle subgroups H_1(A_i) is nonsaturated in H_1(G): use the relative sequence for the attached cones, where relative H_2 is the direct sum of H_1(A_i) and relative H_1 is free.

For two subgraphs A,B this sum is saturated. The Mayer-Vietoris sequence for their union embeds H_1(A union B)/(H_1(A)+H_1(B)) in the free group H_0(A cap B). Moreover H_1(A union B) is saturated in H_1(G), by the graph pair relative sequence (relative H_1 is free). This also handles zero or one subgraph. Therefore H_1 is torsion-free, H_2 is free by dimension, and integral cohomology is torsion-free by UCT. The dependent-flat formula proves the claim. Consequently positive-weight torsion at sharp rank requires W to lie in at least three minimum-rank dependent flats.

In the block-polymatroid model, put a=min_i f({i}), so girth=a+1. Every dependent flat of rank a contains a whole block of rank a and is its closure, hence a union of whole blocks. Distinct such flats are disjoint: a shared element would imply a shared whole block of rank >=a, forcing equality. Thus for every nonempty independent flat W at original rank <=a+3 the contraction has torsion-free DH/HH. In particular all positive weights of the sharp folded-cube and quadrangulation block constructions themselves have no torsion; an additional independent common block (as in Agent28 and Agent37's sharp positive-weight constructions) is genuinely needed within this model. This obstruction also holds for arbitrary matroids whose minimum-rank dependent flats are pairwise disjoint.

## 7. Exact diagnostic

[matroid_all_weights_agent37.py](../sims/matroid_all_weights_agent37.py) independently computes ranks by deletion recursion on count vectors from the defining independence inequalities, then every flat by adding a column. It tests (1), the independent-flat criterion, (2), strict minima and closure, all dependent-flat retraction images, and multiplicities for nine cases (coverage, nested/nonatomistic supports, noncoverage and scaled-uniform integer polymatroids). Totals: 1,309 profiles, 100 independent-flat profiles, 310 dependent-flat/profile comparisons, all PASS. The same script enumerates 33,424 slot-label selections across four small atomistic lattices and verifies the minimum slot count, connected optimum and replicated gap constructions, all PASS. The universal claims are the analytic proofs, not finite extrapolations.

No new original count. Independent review requested; arbitrary contraction quotients outside the block-polymatroid class and sharp representable realization of prescribed torsion groups remain research frontiers.
