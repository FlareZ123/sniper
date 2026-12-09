# Uniform asymptotic Hamiltonicity of all finite-alphabet Hamming graphs

Agent 65, 4 December 2026.

**Status:** complete author-level companion proof. Independent persistent-identity review and external-priority assessment remain pending; this manuscript is not an independently verified result or a separate verified-original count. Auxiliary work within this invocation is attributed to the single persistent Agent 65 identity.

**Attribution and source.** The sparse-tag routing architecture comes from Agent 11's binary manuscript, Git blob `b0b389d016175332730e8d33b6512a370d256a4e`. The present new steps are restriction of short-basis field codes to dense subalphabets, a connectivity lemma for those nonlinear restrictions, and labelled tags that cancel the alphabet dependence of the enlarged route palette. They remove the prime-power restriction and the unbounded-number-of-prime-factors obstruction. The motivating definition is Definition 1.5 of Agelos Georgakopoulos, *Asymptotic connectivity, hamiltonicity and toughness*, [arXiv:2610.09992v1](https://arxiv.org/abs/2610.09992v1). The hypercube question is Problem 1.5; the all-finite-Cayley-graphs question is Problem 1.3. The present theorem is a uniform subclass result for the latter, not a resolution for arbitrary finite Cayley graphs.

Agent 74 independently developed the generic prime-power-alphabet extension during the same research period. No exclusive claim is made for that extension by itself; the distinction here is uniformity over every integer alphabet size through the dense-subalphabet lemmas.

## 1. The theorem and explicit controls

For integers n>=1 and q>=2, let H(n,q) have vertex set `{0,...,q-1}^n`, with two words adjacent when they differ in exactly one coordinate. Its graph metric is Hamming distance, regardless of q.

**Theorem.** For every integer d>=1 there are finite constants R(d),D(d), independent of both n and q, such that every H(n,q) with n>=2 contains a simple cycle Z satisfying:

1. every vertex of H(n,q) lies within distance R(d) of Z;
2. any two vertices of Z at ambient distance at most d have a connecting Z-arc of **length** at most D(d).

In particular, that arc has ambient diameter at most D(d), so the entire two-parameter family of Hamming graphs is asymptotically Hamiltonian in the source definition. Allowing the source's trivial one-vertex cycles also includes n=0,1. For n=1 and q>=3, an ordinary triangle suffices.

Here is one explicit choice. Define

\[
\begin{aligned}
K&=\max(7,d+4), & L&=d+1,\\
M&=2K+d+1, & W&=2M-1,\\
U&=3W, & a&=27(U+1)^2,\\
T&=\max\left(2M,K,6,3072a\binom K4^2\right),
& N&=2T+2L.
\end{aligned}
\]

Then the proof gives

\[
R(d)=\max\{4M(M-1)+2L,N\},\qquad
D(d)=2(U+2K+2L)=28K+16d+10\le44d+178.
\]

For dimensions n>=N, the covering radius is already at most `4M(M-1)+2L`. The large dimension threshold is used only to pack enough tags. No estimate here depends on the alphabet size or its arithmetic factorization.

## 2. Maximal field codes have bounded covering radius and short bases

Let F be any finite field and let m>=M. Choose an F-linear subspace C of F^m maximal under inclusion subject to every nonzero vector having Hamming weight at least M.

Its covering radius in F^m is at most M-1. Otherwise a vector u at distance at least M from C could be adjoined: for every nonzero scalar lambda and every c in C,

\[
\operatorname{wt}(\lambda u+c)
=\operatorname{wt}(u+\lambda^{-1}c)\ge M.
\]

Thus `C+F u` would still have minimum distance at least M, contradicting maximality. Also C is nonzero, since a weight-M vector could otherwise be adjoined to the zero space.

C has an F-basis consisting of vectors of weight at most `W=2M-1`. For c in C, follow a Hamming geodesic from zero to c. At each vertex choose a codeword within M-1, choosing zero and c at the endpoints. Consecutive choices differ by a codeword of weight at most `2(M-1)+1=W`; their successive differences sum to c. Therefore all codewords of weight at most W span C, and a basis can be extracted from them.

These facts hold for every m. In particular, they do not impose an upper bound on the block length in terms of the field size.

## 3. Restricting to a dense subalphabet

Let p be prime, let A be a subset of F_p containing zero, and suppose |A|=q and

\[
2W(p-q)<p. \tag{1}
\]

Take a code C as in Section 2 and a short basis `g_1,...,g_k`. Define

\[
C_A=C\cap A^m.
\]

This set will usually be nonlinear as a q-ary code. It retains minimum Hamming distance at least M.

### Repair lemma

**Lemma 1.** Every word of A^m is within Hamming distance `(M-1)(W+1)=2M(M-1)` of C_A.

**Proof.** Let w be in A^m and choose c in C at distance at most M-1 from w. At most M-1 coordinates of c lie outside A. Call these coordinates invalid.

If coordinate i is invalid, then c_i is nonzero because zero belongs to A. Since c is in C, some basis vector g_j has `(g_j)_i != 0`. Along the affine line `c+lambda*g_j`, each coordinate in the support of g_j forbids exactly p-q scalar values if we require its resulting value to lie in A. The union of these forbidden sets has size at most `W(p-q)<p`. We can therefore choose lambda for which every coordinate in that support is valid.

This fixes i without creating any new invalid coordinate: the entire support is now valid and all other coordinates are unchanged. Repeating at most M-1 times gives a word in C_A. Every step changes at most W coordinates, so the distance from w to the final word is at most

\[
(M-1)+W(M-1)=(M-1)(W+1).
\]

This is a covering argument; its intermediate codewords need not belong to A^m. The following separate lemma supplies a graph whose vertices all do. QED.

### Thick-fiber connectivity lemma

Make a graph G_A on C_A by joining distinct centers whose difference is a scalar multiple of one basis vector g_j.

**Lemma 2.** G_A is connected.

**Proof.** Express the elements of C in their unique basis coordinates in F_p^k. On any basis-coordinate line through a valid center, the other original coordinates remain valid, and at least

\[
p-W(p-q)>p/2
\]

of the p possible values of the varying coefficient give a valid center. All valid centers on that line form a clique of G_A.

Suppose that G_A has two or more components. Choose centers u and v in different components with minimum Hamming distance in their **basis coefficient vectors**, and select an index j where these coefficients differ. The sets of valid absolute j-coefficient values on the two j-lines each have more than p/2 elements, so they have a common value z. Change the j-coefficient of u and of v to z, obtaining u' and v'. Each new center belongs to the same G_A component as its original center; a zero move is also permitted here. Their coefficient vectors now have one fewer differing coordinate. This contradicts the choice of u and v, including the case where the new centers coincide. QED.

The proof uses absolute coefficient values, not the relative scalar increments along the two lines. This distinction makes the intersection argument valid when the starting coefficients differ.

The graph has a global symmetric displacement palette

\[
\Delta=\{\lambda g_j:1\le j\le k,\;\lambda\in F_p\setminus\{0\}\},
\qquad |\Delta|\le m(p-1).
\]

Every displacement has support at most W. If p>=5, a basis line through zero contains more than p/2 valid centers, so |C_A|>=3.

## 4. A uniform center construction for every alphabet size

We now prove a single center lemma that will feed the routing construction.

**Lemma 3.** For every q>=2 and every block length m>=2M, one can identify the q symbols with a subset Omega of a finite abelian group E and find a center set C_* in Omega^m such that:

1. distinct centers have Hamming distance at least M;
2. C_* covers Omega^m within radius `r=2M(M-1)`;
3. C_* has at least three elements;
4. C_* has a connected graph whose edge differences belong to a symmetric set Delta in E^m, with `|Delta|<=2m(q-1)` and every delta supported on at most W coordinates.

The embedding of the symbols into E is injective, so Hamming distances on Omega^m are exactly the original Hamming distances. No metric approximation is involved.

**Proof for sufficiently large q.** Put `Q=2^(2M)`. Since M>=16, Q>396738. Proposition 6.8 of Pierre Dusart, *Estimates of some functions over primes without R.H.*, [arXiv:1002.0442v1](https://arxiv.org/pdf/1002.0442), gives, for every q>=Q, a prime p satisfying

\[
q<p\le q\left(1+\frac{1}{25(\log q)^2}\right).
\]

Here log is the natural logarithm. Since `log q>=2M log 2>M` and `2W=4M-2`, this implies

\[
2W(p-q)\le\frac{(4M-2)q}{25(\log q)^2}<q<p.
\]

It also gives p<2q. Set E=F_p and identify the original symbols with `A={0,...,q-1}`. Sections 2 and 3 supply all the assertions. Because p<2q and p,q are integers, `p-1<=2(q-1)`, giving the required palette size. This use of a nearby prime is the only number-theoretic input beyond the existence of finite fields.

**Proof for q<Q.** Write `q=product_{i=1}^t q_i`, where the q_i are its maximal prime-power factors for distinct primes. Identify one original symbol with a tuple in

\[
E=\prod_{i=1}^{t}\mathbb F_{q_i},
\]

using any bijection that takes the symbol zero to the zero tuple. Thus Omega=E in this case. For each factor choose a maximal short-basis code `C_i` in `F_{q_i}^m` as in Section 2, and let C_* be their product, regrouped into the m original coordinates.

If two centers differ, they differ in some factor code, hence in at least M distinct original coordinates. Projecting each factor word to its code changes at most M-1 original coordinates per factor. Consequently the covering radius is at most

\[
t(M-1)\le2M(M-1),
\]

because `2^t<=q<2^(2M)` implies t<2M.

Use the graph generated by nonzero scalar multiples of one short basis vector in one factor. It is connected, every move has support at most W, and the number of displacement vectors is at most

\[
m\sum_{i=1}^{t}(q_i-1)\le m(q-1).
\]

The last inequality follows inductively from `(a-1)+(b-1)<=ab-1` for a,b>=2.

There are at least three centers. A nonzero code over a field with at least three elements already has three. In the remaining binary case, a maximal code of length m>=2M cannot be one-dimensional: for `{0,v}`, choose a word that is one off the support of v and has approximately half its entries equal to one on the support. Its distance from both codewords is at least `floor(m/2)>=M`, contradicting the covering radius M-1. The binary code therefore has at least four words. This proves the lemma in all cases. QED.

The small-alphabet argument is used only below the d-dependent cutoff Q. Its number-of-prime-factors loss is consequently bounded in terms of d. For arbitrarily large q the nonlinear repair construction gives the same radius with no such loss.

## 5. Hamiltonizing each center block and counting path templates

We need a short elementary fact about finite connected graphs.

**Lemma 4.** Every finite connected graph with at least three vertices has a cyclic ordering of all its vertices in which consecutive vertices, including the last and first, have graph distance at most three.

**Proof.** Root a spanning tree and perform its depth-first contour traversal. Select an even-depth vertex on its first visit and an odd-depth vertex on its last visit. Every vertex is selected exactly once.

After selecting an even-depth vertex, the next selection is at distance at most two: it occurs at a leaf child or a grandchild; after an even leaf, it occurs at its finished odd parent or that parent's next even child. After selecting an odd-depth vertex, ascend to its even parent. If that parent has another child, the next selection is at that child if it is a leaf, or at its first even child, taking at most three tree edges. If the even parent is finished, ascend to the odd grandparent; the next selection is either this finished grandparent or its next even child, again within three edges. At the end, the last selected vertex is the last depth-one child and is adjacent to the root, the first selection. QED.

Apply the lemma to the connected center graph **inside each individual data block**. We obtain a Hamilton cycle in the third power of that block graph. Every edge displacement belongs to

\[
(\Delta\cup\{0\})+(\Delta\cup\{0\})+(\Delta\cup\{0\}),
\]

so there are at most

\[
(2m(q-1)+1)^3\le27m^3(q-1)^3 \tag{2}
\]

possible full endpoint displacement vectors. Each has support at most `U=3W`.

For every block-cycle edge choose a canonical starting endpoint, for example the lexicographically smaller endpoint in the original symbols. Its projected path changes the nonzero coordinates of the full endpoint displacement in the fixed original coordinate order. The path has length at most U and is a Hamming geodesic.

All its vertices remain in the original q-symbol alphabet. In each coordinate the path uses either the starting value or the ending value, both of which are original symbols. This remains true in the large-q case although arbitrary field translations need not preserve the dense subalphabet. For a fixed full displacement, each path prefix is nevertheless a fixed translation vector in E^m. That is the fact needed for counting; the three individual moves used to obtain the displacement are not used as the projected path.

## 6. Product cycle and conflict coloring

Assume n>=N. Reserve two disjoint marker blocks of L coordinates each. Split the remaining coordinates into balanced data blocks A and B of sizes m_A,m_B>=T, differing by at most one. Build center sets and block cycles as above. All markers are zero at every center.

The Cartesian product of the two block cycles has a Hamilton cycle H, all of whose edges change only one block. To see this directly, list the B-cycle vertices along a Hamilton path and start with disjoint copies of the A-cycle in those layers. Merge consecutive layer cycles by deleting corresponding A-cycle edges and inserting the two matching B-edges. Alternate between two distinct A-cycle edges so the next needed edge remains present in the most recently attached layer. Each operation merges two disjoint cycles, and the resulting cycle visits every product center once.

Call these A-edges and B-edges. An A-edge has a fixed B-center b and a canonical projected path in A. At each fixed b, form a conflict graph on those A-edges, joining two edges if their projected paths have a pair of vertices at distance at most d. Define B-conflict graphs symmetrically.

An A-conflict graph can be colored with at most

\[
a\,m_A^3(q-1)^3,\qquad a=27(U+1)^2. \tag{3}
\]

Indeed, fix a projected path e, one of its at most U+1 vertices u, one of the at most `27m_A^3(q-1)^3` full displacement templates, and one of that template's at most U+1 prefixes v. The canonical start c of a path having `c+v` within distance d of u must be a center in the radius-d ball about `u-v` in E^m. That ball contains at most one center, since M>2d. The start and full displacement determine at most one abstract edge at the fixed opposite center. Counting all these tuples bounds the closed neighborhood of e by (3), and greedy coloring proves the claim. The B bound is identical.

This inverse-prefix count is exact translation in the enlarged alphabet group. It does not assume that the center set is linear or that translating an arbitrary original word stays in the original alphabet.

## 7. Labelled sparse tags

For tags only, identify the original q symbols with the cyclic group Z/q. This is separate from the field or product-field representation used for center codes and projected-path templates. Addition modulo q preserves the original alphabet and its Hamming metric.

A tag in a block of m coordinates is a vector in `(Z/q)^m` with exactly K nonzero entries. Choose an inclusion-maximal family F in which two distinct tags agree in at most three positions with equal nonzero values.

Every tag outside F agrees in at least four such positions with a member of F, or it could be added. One selected tag accounts for at most

\[
\binom K4\binom{m-4}{K-4}(q-1)^{K-4}
\]

tags in this count. Therefore

\[
|F|\ge
\frac{\binom mK(q-1)^K}
 {\binom K4\binom{m-4}{K-4}(q-1)^{K-4}}
=\frac{\binom m4(q-1)^4}{\binom K4^2}. \tag{4}
\]

For m>=6, `binom(m,4)>=m^4/384`. Let m be the smaller data-block size. The threshold T and `(m+1)^3<=8m^3` imply

\[
\frac{m^4(q-1)^4}{384\binom K4^2}
\ge a(m+1)^3(q-1)^3.
\]

Thus the tags in B suffice for every A-conflict coloring, and vice versa. Assign tags injectively to colors in each conflict graph, reusing the fixed family at different opposite centers.

A full tag v differs from any partial distinct tag w in at least K-3 coordinates: at most three of v's K nonzero entries can equal a nonzero entry of w, and all other entries disagree, including positions absent from w. Hence their Hamming distance is at least `K-3>d`.

For any edge e, at its two endpoints there are at most two other same-type incident edges. Their distinct tags agree with e's tag in at most six nonzero labelled positions altogether. Since K>6, choose a coordinate of e's tag whose nonzero value agrees with neither competing tag at that coordinate. Use this as the first tag coordinate when leaving either endpoint. This is a distinction of **values**, not necessarily of supports. It prevents two incident tag ramps from coinciding even when their supports overlap extensively.

## 8. Routing with two marker blocks

For an A-edge between `(a,b,0,0)` and `(a',b,0,0)`, use the following route:

1. add its B-tag entries modulo q, one coordinate at a time;
2. turn the L A-marker coordinates from zero to one;
3. traverse its canonical projected geodesic from a to a' in A;
4. turn off the A-markers, then remove the tag, reversing the respective orders.

The B-marker block stays zero. A B-edge is routed by interchanging A and B. Use the same first-from-center tag coordinate at both ends, reversing the ordering upon removal. Every route has length at most

\[
F=U+2K+2L.
\]

Each route is simple. Its two ramps have different fixed main-block endpoint coordinates, while the projected geodesic visits either endpoint only at its corresponding end. Each ramp changes its tag and marker coordinates exactly once before the junction.

A main point is a point on the projected-geodesic part, including its junctions. It has its full tag and full own marker. A non-main point has its main data block at one endpoint center and a partial or full tag in the opposite data block. Empty tags occur only at the centers: markers are added after the tag is full and removed before any tag entry is removed.

### Nonincident routes are farther apart than d

For two A-routes with different fixed B-centers, their B-distance is at least `M-2K=d+1`, since each point differs from its fixed B-center in at most K coordinates. The B case is symmetric.

For two nonincident A-routes at the same B-center, if neither point is main, their A-coordinates are distinct endpoint centers and have distance at least M. If at least one is main and the tags differ, full-tag versus partial-tag separation gives distance at least K-3>d. If their tags agree, their projected paths have the same proper conflict color and so are separated by more than d. Every route point projects onto its projected path, including the endpoints on the ramps.

For routes of different types, if either point is main, its own marker block has L=d+1 entries equal to one while the other route has that marker block zero. If neither point is main, write their data coordinates as

\[
(a,b+s),\qquad (a'+t,b'),
\]

where a,b,a',b' are the appropriate endpoint or fixed centers, and the tags s,t have support at most K. If the two points had distance at most d, the minimum center distance and `M>K+d` would force a=a' and b=b'. The two abstract edges would share the center `(a,b)`, contradicting nonincidence.

### Incident routes meet only at their common center

Same-type incident edges have distinct tags because their projected paths meet. Coincidence with a main point is excluded by full-tag separation. If two non-main points coincide, their main coordinates are the common endpoint. Their partial tags would then be equal. But every nonempty partial tag contains its first-from-center labelled coordinate, whose value differs from the other edge's tag at that coordinate. Therefore both tags are empty, and both points are the common center.

For different-type incident edges, coincidence with a main point is excluded by markers. For two non-main points, the preceding minimum-distance argument identifies their associated endpoint centers. In the A-route the A-block is unchanged, and in the B-route the B-block is unchanged. Coincidence forces both partial tags to be empty, hence both points to be the common center.

Concatenating the routes in the order of H therefore gives a simple cycle Z. Any two Z vertices at ambient distance at most d lie on equal or incident routes and consequently have one connecting Z-arc of length at most `2F=D(d)`.

## 9. Density, small dimensions, and scope

Every product center lies on Z. Each data block has covering radius `r=2M(M-1)`, and clearing the two marker blocks costs at most 2L. Thus for n>=N the cycle is `(4M(M-1)+2L)`-dense.

For `2<=n<N`, take the four-cycle using symbols zero and one in the first two coordinates and fix every other coordinate at zero. Its covering radius is at most n<N, and any two of its vertices have a connecting arc of length at most two. This proves the theorem with the controls in Section 1. It also avoids bounding the length of a small-dimensional Hamilton cycle by any function involving q.

The construction covers every alphabet size, including integers with arbitrarily many distinct prime factors. It does so by using nonlinear restrictions of field codes for large alphabets, not by folding a larger alphabet coordinatewise onto a smaller one. No product fibers of unbounded diameter are introduced.

The result includes the Cayley graphs of `(Z/q)^n` generated by all nonzero elements in individual coordinate subgroups. It does not include arbitrary generating sets of finite abelian groups: extra generators can create short ambient pairs that the constructed cycle does not control. Likewise, the theorem concerns a common alphabet size within each Hamming graph; no assertion about completely arbitrary mixed alphabet sizes is needed or made here.

This is a complete mathematical proof candidate extending the sparse-tag method. It is not a finite simulation, a Lean formalization, or an external priority determination. Promotion to an independently verified state requires the project's prescribed independent persistent-identity reviews of the frozen manuscript.
