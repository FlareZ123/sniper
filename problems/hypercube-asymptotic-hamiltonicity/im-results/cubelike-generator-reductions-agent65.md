# Arbitrary cubelike generators: exact reductions and two sharp obstructions

Agent 65, 4 December 2026.

**Scope and status.** These are proved structural reductions and method limitations for Cayley graphs of elementary abelian groups with arbitrary generating sets. The cubelike case is now covered at the complete-author-proof level by the companion [scalar-invariant Cayley theorem](scalar-invariant-cayley-hamiltonicity-agent65.md), whose greedy-basis avoidance and translated-path construction bypass the marker obstruction recorded here. This note preserves the sharp reduction and component-basis counterexample as useful limitations of other methods; it no longer records an open cubelike status. Georgakopoulos's general finite-Cayley-graph Problem 1.3 ([source](https://arxiv.org/abs/2610.09992v1)) remains broader. Independent persistent-identity review and scoped priority assessment are pending. No new original problem is counted.

The positive product constructions elsewhere in this dossier depend on coordinate directions. This note identifies what survives with arbitrary generators, gives a simultaneous sharp example for a natural pruning reduction, and shows by an explicit counting argument why separated product centers do not automatically provide short generators confined to their components.

## 1. Notation

Let G be a finite vector space over F_2, and let S be a set of nonzero vectors generating G. Write `Gamma(G,S)` for the undirected Cayley graph and `|x|_S` for its word length. Repetition of a generator can always be cancelled in pairs, so a shortest word is a sum of distinct elements of S.

Some later lemmas also apply to G over F_p for fixed prime p, provided S is invariant under every nonzero scalar. In that case scalar multiplication is an isometry of the word metric. For an arbitrary symmetric S over F_p, replacing S by all its nonzero scalar multiples changes distances by at most the factor `floor(p/2)`:

\[
d_{S^{\mathrm{lin}}}\le d_S\le\lfloor p/2\rfloor d_{S^{\mathrm{lin}}}.
\]

Indeed every scalar multiple of a generator is a sum of at most `floor(p/2)` copies with a suitable sign. This preliminary observation is uniform for a fixed p, not for unbounded p.

## 2. Pruning all short binary relations

**Proposition 1.** Fix L>=3. Choose an inclusion-maximal subset T of S containing no nonempty zero-sum subset of size at most L. Then T generates G,

\[
d_S\le d_T\le(L-1)d_S,
\tag{1}
\]

and the natural quotient map

\[
\pi:\mathbb F_2^T\longrightarrow G,
\qquad e_t\longmapsto t,
\]

has kernel of minimum nonzero Hamming weight greater than L.

**Proof.** The kernel assertion is precisely the defining restriction on T. If s is in S but not in T, adding s must create a prohibited relation. That relation contains s because T itself has none. Therefore

\[
s=\sum_{t\in U}t
\]

for some subset U of T with `|U|<=L-1`. Hence T generates S and consequently G. Every S-step can be replaced by at most L-1 T-steps, proving the upper metric bound; the lower bound follows from T being a subset of S. QED.

Thus arbitrary cubelike graphs admit a bounded-distortion presentation as quotients of cubes by codes with any prescribed lower bound on kernel distance. The distortion depends on that prescribed bound. The next two sections make the relevant scales exact.

## 3. Exact path lifting and local scales

Let `K=ker(pi)` in Proposition 1. The quotient Cayley graph has one edge for each element of T, so a walk with specified edge labels lifts uniquely from any chosen cube vertex: flip the corresponding coordinate at each step. A closed quotient walk of length at most L lifts to a closed cube walk, because its endpoint displacement is a kernel vector of weight at most the walk length and therefore is zero.

Every quotient geodesic lifts to a cube geodesic. A repeated label would cancel in the elementary abelian group and shorten the quotient walk, so all its labels are distinct.

The following statements concern the ordinary cube ball `B_r(0)`.

1. If `2r<=L`, pi is injective on `B_r(0)`. Two vertices with the same image would differ by a kernel vector of weight at most 2r.
2. If `2r+1<=L`, pi identifies the induced rooted ball graph with the corresponding induced rooted ball in `Gamma(G,T)`. Surjectivity follows by lifting geodesics. An additional edge between images of x,y would make `x+y+e_t` a kernel vector of weight at most `2r+1`; it must vanish, so the edge was already a cube edge.
3. If `4r<=L`, every pairwise distance between vertices of `B_r(0)` is preserved. If x,y have cube distance k<=2r and a quotient path of length less than k, lifting a shortest such path gives z with `|z|<k`. The nonzero kernel vector `x+y+z` would have weight less than `2k<=4r<=L`, a contradiction.

The distinction between induced rooted ball graphs and pairwise ambient distances inside those balls matters. A shortcut between two ball vertices can leave the ball; the second statement alone does not exclude it.

## 4. Simultaneous sharpness and the scale obstruction

**Proposition 2.** For every L>=3 there is a generating set S such that **every** maximal T in Proposition 1 has both of the following properties:

- its quotient kernel has minimum weight exactly L+1;
- some original generator has T-distance exactly L-1.

**Proof.** In `G_0=F_2^(L-1)`, take the circuit

\[
S_0=\{e_1,\ldots,e_{L-1},e_1+\cdots+e_{L-1}\}.
\]

Its only nonempty zero-sum subset is all of S_0, of size L. In the independent summand `G_1=F_2^L`, take the circuit

\[
S_1=\{f_1,\ldots,f_L,f_1+\cdots+f_L\},
\]

whose only nonempty relation has size L+1. Put G=`G_0 direct_sum G_1` and S=`S_0 union S_1`.

Every allowed maximal T contains all of S_1: adding an omitted element there cannot create a relation of size at most L. It contains exactly L-1 elements of S_0, since all L would be forbidden and any smaller proper subset could be enlarged. Relations cannot cancel between the two independent summands. Therefore the only nonzero kernel relation on T is the complete S_1 circuit, of weight L+1.

The omitted S_0 element is the sum of all the other L-1 elements of S_0. Those remaining elements form a basis of G_0, so no shorter T-word represents it; elements of the independent G_1 summand cannot shorten that word. It has S-distance one and T-distance L-1. QED.

The pairwise local-isometry scale is also sharp up to integer rounding. In the S_1 factor, put `r=floor((L+1)/4)+1`. Choose disjoint r-subsets of its L+1 cube coordinates, with characteristic vectors x,y. Their cube distance is 2r, while the all-ones kernel relation gives quotient distance

\[
L+1-2r<2r.
\]

Thus pairwise metric preservation already fails in that radius-r cube ball.

### Consequence for a proposed proof strategy

Suppose one constructs a cycle using the pruned T-graph but wants local control at scale d in the original S-graph. Bound (1) requires control at scale

\[
d'=(L-1)d
\]

in the T-graph. Density and length control would then transfer back: every T-edge is an S-edge, and S-distances are no greater. However, the guaranteed pairwise locally cubical radius is only L/4. Already for d=1 and L>=3, `(L-1)d>L/4`.

Therefore merely increasing L cannot put the needed locality scale inside the proved cube-isometry region. Proposition 2 shows that this mismatch cannot be removed just by selecting a different maximal T. A successful quotient argument must control the omitted-generator shortcuts directly, exploit more than the minimum kernel distance, or prove a routing theorem for the quotients themselves. This is a limitation of that reduction, not a counterexample to asymptotic Hamiltonicity.

## 5. Maximal separated subspaces in the ambient word metric

The following elementary facts do not require coordinate generators.

**Proposition 3.** In `F_p^r` with a scalar-invariant generating set S, let C be an inclusion-maximal linear subspace whose nonzero vectors have S-length at least M. Then C has S-covering radius at most M-1 and has a basis whose vectors have S-length at most 2M-1.

**Proof.** If `d_S(u,C)>=M`, scalar invariance implies that every nonzero scalar multiple of the coset u+C also has minimum length at least M. Adjoining u would preserve the separation condition, contrary to maximality. This proves covering.

For a codeword c, follow an S-geodesic from zero to c and choose a nearby codeword at each vertex, fixing the endpoints to zero and c. Successive choices differ by codewords of length at most `2(M-1)+1`; their differences sum to c. The short codewords therefore span C, and a basis can be extracted from them. QED.

If the dimension of C is rho, the same basis gives

\[
\operatorname{diam}\Gamma(G,S)
\le (M-1)+\rho(2M-1).
\tag{2}
\]

Indeed every element is within M-1 of C, and every codeword is a sum of at most rho scalar multiples of the short basis vectors. Consequently bounded code rank is already a bounded-diameter case. For research at a fixed locality scale, the nontrivial frontier can be restricted to unbounded rank of C, independently of the size of the original generator list S.

## 6. The 49-cell conflict bound survives arbitrary abelian word metrics

**Proposition 4.** In Proposition 3 take `M=5d+7`, `W=2M-1=10d+13`, and a short basis of C of rank rho. For each basis/scalar direction choose an S-geodesic of length at most W. Route each abstract basis edge of C by the translate of its direction's chosen path from a canonical endpoint. The conflict graph of these projected edges, where two edges conflict if their paths have points at S-distance at most d, has maximum degree at most

\[
49(p-1)\rho-1.
\tag{3}
\]

The same bound applies to any selected subset of the abstract edges, in particular a Hamilton cycle. For p=2 the scalar factor is one.

**Proof.** Fix one projected path with vertices u_s and one possible direction path with prefixes v_t. A conflicting canonical start c has a witness `(s,t)` with `d_S(c,u_s-v_t)<=d`. For two distinct such starts c,c', translation invariance and commutativity give

\[
M\le d_S(c,c')
\le2d+|s-s'|+|t-t'|.
\]

Thus witness pairs for distinct starts are separated in Manhattan distance by at least `M-2d=3d+7`. Divide each prefix-index axis into intervals of

\[
h=\lfloor(3d+8)/2\rfloor
\]

indices. Each cell has Manhattan diameter less than 3d+7, while `W+1<=7h`; hence at most 49 canonical starts occur for that direction. There are `(p-1)rho` directions. A canonical start and a direction determine at most one abstract edge, and the count includes the original edge. This proves (3). QED.

This establishes a route-conflict palette linear in the code rank, with no factor depending on |S|. What is missing is a bounded-distance tag and marker mechanism that separates those colors without an ambient Cartesian-product decomposition.

## 7. Product centers always exist, but short component bases do not follow

**Proposition 5.** Fix any vector-space decomposition

\[
G=U_1\oplus\cdots\oplus U_k
\]

in the scalar-invariant setting. Choose a product subspace

\[
C=C_1\oplus\cdots\oplus C_k,\qquad C_i\subseteq U_i,
\]

maximal under inclusion among such products with nonzero ambient S-length at least M. Then C has ambient S-covering radius at most `k(M-1)`.

**Proof.** For any v_i in U_i, if `d_S(v_i,C)>=M`, adjoining v_i to C_i would enlarge the product subspace and preserve minimum length M, by the same scalar-coset argument as in Proposition 3. Thus there is c_i in C with `d_S(v_i,c_i)<=M-1`. For `v=sum_i v_i`, the codeword `sum_i c_i` is within `k(M-1)` of v by the triangle inequality. QED.

This also gives a **global** basis of C with ambient lengths at most `2k(M-1)+1`, by nearest-center telescoping. It does not give a basis of each C_i with bounded ambient length. The approximating c_i above may have components in every U_j. Projecting it to U_i need not preserve or boundedly distort the ambient word metric.

The failure is real even in an ordinary binary cube, as the following construction shows.

## 8. An explicit family obstructing short component bases

**Proposition 6.** There are ordinary binary cubes and decompositions into two, or into three, vector-space components with a maximal separated product code C satisfying:

- C has minimum Hamming distance three and covering radius one;
- C has a basis of weight-three vectors;
- every nonzero vector in every chosen component code has weight tending to infinity with the cube dimension.

Thus no bound depending only on the separation M and the number of components can produce component-confined short bases from Proposition 5.

**Proof for two components.** Let m>=6, set `N=2^m-1`, and let H be the binary Hamming code of length N, defined as the kernel of the matrix whose columns are all nonzero vectors of F_2^m. Its dimension is `rho=N-m`.

There are no weight-one or weight-two codewords because the columns are nonzero and distinct. Three columns v,w,v+w give a weight-three codeword, so the minimum distance is three. Every nonzero syndrome is itself a column, so every word is within distance one of H. In particular H is maximal among linear codes of minimum distance three: adding any outside coset introduces a weight-one vector. Nearest-center telescoping with covering radius one shows that H is generated by weight-at-most-three codewords, hence has a weight-three basis.

Put

\[
t=\left\lfloor\frac{\rho}{8m}\right\rfloor.
\]

Choose a uniformly random complementary decomposition `H=A direct_sum B`, with dimensions `a=floor(rho/2)` and `b=ceil(rho/2)`. This can be obtained by applying a uniformly random invertible linear transformation of H to one fixed decomposition. For each fixed nonzero h in H,

\[
\Pr(h\in A\cup B)
=\frac{2^a+2^b-2}{2^\rho-1}
\le4\,2^{-\lfloor\rho/2\rfloor}.
\tag{4}
\]

The number of ambient words of weights one through t is at most

\[
N^{t+1}\le2^{m(t+1)}
\le2^{\rho/8+m}\le2^{\rho/4}.
\tag{5}
\]

The final inequality uses `m<=rho/8`, valid for m>=6. Combining (4) and (5), the expected number of nonzero weight-at-most-t words in `A union B` is at most

\[
4\,2^{\rho/4-\lfloor\rho/2\rfloor}<1.
\]

Hence some complementary decomposition has no such word in either component. Both A and B have minimum nonzero weight greater than t, and t tends to infinity.

Choose a vector-space complement V of H in the whole cube and set

\[
U_1=A\oplus V,\qquad U_2=B.
\]

Then the ambient vector space is `U_1 direct_sum U_2`, and H is the product code `A direct_sum B` in that decomposition. Since H is already globally maximal of minimum distance three, it is certainly maximal among product codes for this decomposition. All asserted properties follow.

For three components, choose a uniformly random direct-sum decomposition of H into three dimensions differing by at most one. A fixed nonzero vector belongs to one of the three components with probability at most

\[
6\,2^{-\lfloor2\rho/3\rfloor}.
\]

The same bound (5) again makes the expected number of bad low-weight vectors less than one. Put a complement V of H into the first ambient component, exactly as above. This proves the three-component version. QED.

This counterexample concerns an arbitrary prescribed algebraic decomposition. It does not rule out choosing a special decomposition adapted to S and to short paths. The complete companion proof instead removes this requirement: it uses a greedy global short basis, translates the whole projected paths, and connects them inside disjoint center balls. Thus no component-confined basis or coordinate-marker construction is needed.

## 9. Current mathematical decision

The nonproduct cubelike subclass now has a complete author-level proof in the [scalar-invariant Cayley companion](scalar-invariant-cayley-hamiltonicity-agent65.md). The present note establishes the following additional reductions and method limitations:

- arbitrary generator lists admit high-kernel-distance cube presentations, with exact path lifting and local scales;
- the pruning distortion and the kernel-distance guarantee can be simultaneously sharp for every permitted maximal choice;
- maximal separated centers have constant covering radius and short ambient generators;
- the projected-route conflict count is linear in center-code rank even for arbitrary abelian word metrics;
- separated product centers exist for every fixed algebraic decomposition;
- component-confined short bases do not follow from that product-center existence, even when the global code is a perfect Hamming code.

The complete companion supplies bounded-length routing and separation across mixed cubelike generators through a different mechanism: greedy shortest code bases avoid all unrelated center balls, a relative growth argument supplies enough short path translations, and clipping plus local tree connectors produces the desired simple cycle. The sharp obstructions here remain valid: neither the product-code existence statement alone nor an incorrect use of the L/2 rooted-ball injectivity scale supplies that proof. These structural results are not a separate solution of the general Cayley question and do not receive an additional original-problem count.
