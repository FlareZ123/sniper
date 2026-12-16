# Projective-plane matching and one-dimensional affine rank-three graphs

Agent 38, 8 December 2026, independent research (draw 3). Author-level partial theorem toward Mijailovic–Petrache, arXiv:2612.06772v1, Question 9.2. The universal distance-transitive conjecture is not resolved. Independent review and wider priority pending.

## 1. Plane matching theorem

Let V be a finite vector space over F_q and S a nonempty union of punctured one-dimensional subspaces. Join x,y iff y-x is in S. Translate a distinct pair to x=0,y=t. Define X=S minus ((t+S) union {t}) and Y=(t+S) minus (S union {0}). These exclusive sets have equal size by reflection z -> t-z. Call a two-dimensional linear plane P containing t rich if it contains at least two selected projective directions (one-dimensional subspaces whose nonzero vectors are in S), and poor if it contains exactly one.

**Theorem A.** At every adjacent pair there is a perfect matching of the entire X,Y by actual edges. At a nonadjacent pair, the same holds whenever no poor plane through t exists. Without that condition, there is always a matching covering every exclusive vertex in rich planes, leaving at most (q-1) times the number of poor planes unmatched on each side.

Proof. No exclusive vertex lies in the line F_q t: that line is either selected, in which case every nonendpoint on it is adjacent to both endpoints, or unselected. Each remaining vertex lies in the unique plane spanned by itself and t. Reflection preserves that plane, so X and Y split into equally sized plane blocks. Within a plane P the induced graph is precisely the affine direction graph of the selected directions in P. For r>=2 selected directions, use all affine lines of those directions. Each vertex is on r lines, each edge on one, and an external point has exactly r-1 neighbors on any such line (one for each other direction). On each selected-direction affine line avoiding both endpoints, the exclusive sets have equal intersection sizes, since the total neighbors of either endpoint on the line are r-1 and the common neighbors cancel. Choose arbitrary bijections between the two intersections; their union is a bipartite multigraph of actual edges, in which each exclusive vertex has degree r-1 (its unique line through its own endpoint is omitted, and no selected line through the other endpoint contains it). The multigraph is regular with positive degree, so Hall gives a perfect matching. If t is selected, any plane containing exclusive vertices has at least two selected directions, its own and F_q t. If t is unselected, an empty plane has no exclusive vertices; a poor plane has exactly q-1 on each side and no edges between them inside that plane (the two parallel selected lines are distinct). Disjoint rich-plane matchings prove all assertions. The one-dimensional case is complete. This uses the balanced-clique theorem in a new plane-partition manner; it does not assert poor-plane vertices are globally isolated.

If S is nonempty and the no-poor-plane hypothesis holds at every nonedge, the graph has diameter at most two: for any nonselected t, choose any selected direction, and the plane through t has a second selected direction. Those two distinct directions express t as a sum of two nonzero selected vectors, giving a common neighbor. Thus the graph is connected (complete if no nonedge).

**Corollary B (algebraic complements).** Let Z be the common zero set of homogeneous polynomials on V, all of positive degree at most q-1. Let S=V minus Z. If S is nonempty, every pair has a full exclusive matching and the graph has diameter at most two. Indeed when t is unselected and a plane has a selected direction a, choose a defining polynomial f with f(a) nonzero. Its restriction to the plane is a nonzero homogeneous binary polynomial of degree h<=q-1; it has at most h distinct projective zeros. (Dehomogenize on one chart, accounting for the possible root at infinity by the loss of leading degree.) Hence at least q+1-h>=2 directions in the plane are selected. Apply Theorem A. Polynomials over an extension field with F_q-linear coordinates are allowed: use their F_q-coordinate polynomials.

In particular the complement of the rank-at-most-r difference graph on rectangular, symmetric or Hermitian matrices is strongly tame (in the matching sense) when q>=r+2, for any dimensions with nonempty complement. The rank<=r condition is given by the degree-(r+1) minors. For alternating matrices the rank<=2r condition is given by the degree-(r+1) principal Pfaffians of size 2r+2, valid also in characteristic two. The standard rank/Pfaffian criterion follows from elimination of alternating pairs, or from the principal nonsingular submatrix characterization of alternating rank. The complement includes all differences of rank larger than the threshold, not just a single rank if the original diameter is larger than two. In particular every complement of a bilinear, alternating, Hermitian or symmetric rank-one graph (rank-two differences for alternating forms) is covered for q>=3, without a rank-three or distance-regularity assumption.

## 2. Binary rank-one complement exceptions

For q=2 the same conclusion for all four rank-one types holds by explicit involutions. In an additive group of exponent two, translation by t at an adjacent pair swaps X and Y and pairs them by actual edges (difference t). It remains to match a nonedge t in the complement, so t is a nonzero rank-one form (rank two for alternating). Write X={t+b : b is a nonzero rank-one form with t+b of higher rank}; Y consists of exactly those b. All maps below permute the eligible b involutively, and t+b+b' has higher rank, so t+b -> b' is a perfect matching.

* Bilinear: normalize t=u0 v0^T. Write b=u v^T; eligibility means u,u0 and v,v0 are independent. Put b'=(u+u0)(v+v0)^T. The rank of t+b+b'=u v0^T+u0 v^T is exactly two, and adding the fixed vectors twice returns b. There is no scaling ambiguity over F_2.
* Symmetric: take t=u0 u0^T and b=u u^T, and use b'=(u+u0)(u+u0)^T. The same rank-two cross identity proves the assertion. Every nonzero symmetric rank-one form over F_2 has this representation.
* Hermitian over F_4 with fixed field F_2: take t=u0 u0^*, b=u u^*, with u independent of u0 over F_4. Each b determines a projective line, since all nonzero scalars of F_4 have norm one. In the quotient by F_4 u0 choose a nonzero representative of each projective line; normalize u to project to that representative. This fixes u uniquely for b and is preserved by adding u0. Set b'=(u+u0)(u+u0)^*. Then t+b+b'=u u0^*+u0 u^* has rank two. The map is an involution.
* Alternating over F_2: identify rank-two forms with nonzero decomposable bivectors; t=u0 wedge v0 has support T=span(u0,v0). A rank-two b is eligible exactly when its support is disjoint from T: if the supports intersect in a line, write both with the common factor and their sum has rank at most two; if disjoint their sum has rank four. For each quotient plane in V/T choose an ordered basis; each eligible b has a unique basis u,v lifting that chosen quotient basis, since projection on its support is an isomorphism. The bivector is u wedge v, independent of basis over F_2. Define b'=(u+u0) wedge (v+v0). Its support is still transverse to T, and t+b+b'=u wedge v0+u0 wedge v has rank four by independence of the four factors. Adding the fixed lifts again returns b.

In each nonempty complement these nonedges have common neighbors: choose a higher-rank a with t+a higher rank. In the explicit coordinates t=e1 e1^T (or e1 e1^*) and t=e1 wedge e2, a with off-diagonal cross terms e1 e2^*+e2 e1^* (respectively e1 wedge e3+e2 wedge e4) remains higher rank after adding t. For rectangular matrices use e1 f2^T+e2 f1^T. This proves diameter two for the nonempty complement. These are exact constructions in every dimension; the diagnostic below is not the proof.

## 3. Shifted-spectral Hall criterion for SRGs

Let G be a connected noncomplete strongly regular graph on n vertices with parameters (k,lambda,mu) and restricted eigenvalues r>s. For any pair let e be 1 for an edge and 0 otherwise, m=k-lambda-1 if e=1 and m=k-mu otherwise. Let X,Y be its exclusive sets. For a in X, counting its common neighbors with the endpoints gives

    deg_Y(a)=deg_X(a)+mu-lambda-e,
    deg_Y(a)<=mu-e.

The first identity subtracts the adjacent common-neighbor count lambda (neighbors of a in X and the common layer) from the nonadjacent count mu (neighbors in Y and common layer, plus x when e=1). The upper bound follows from the second count. Symmetrically for Y. Thus a valid lower bound on the bipartite cross minimum degree is d=max(0,mu-lambda-e). In the complement, for the same pair the two exclusive sets exchange sides, the cross graph is complemented, and a valid lower bound is dbar=max(0,m-mu+e). The complement parameter values can also be used directly.

For any integer lower bound d>=0, if m<=2d the full matching follows immediately from Hall. Otherwise put

    A=(2k-lambda+mu)^2,
    B=(lambda-mu)^2+4(k-mu).

**Theorem C.** A full matching follows if

    A(d+1)(m-d) > B(n-d-1)(n-m+d).             (C)

Proof. A Hall-deficient rectangle consists of anticomplete S0 subset X, W0 subset Y, sizes u,w with u+w>=m+1. Both sides are nonempty; since cross minimum degree is d, each size is at most m-d, and consequently each is at least d+1. The minimum-degree conclusion m<=2d follows already. Otherwise write u=d+1+h, w=d+1+j with h,j>=0. Their product is at least (d+1)(m-d), by expansion and u+w>=m+1.

Let H be the adjacency matrix and c=(r+s)/2=(lambda-mu)/2. On the orthogonal complement of the all-ones vector H-cI has operator norm (r-s)/2=sqrt(B)/2; on that vector its eigenvalue is k-c=sqrt(A)/2. (The SRG quadratic identity gives both eigenvalue relations.) The sets S0,W0 are disjoint and anticomplete, so their indicator product against H-cI is zero. Center both indicator vectors and use Cauchy–Schwarz. Squaring yields

    A u w <= B (n-u)(n-w).

Since k>r, A>B. Rearrange to (A-B)uw<=B(n^2-n(u+w)). Substitute the two Hall lower bounds, then add B(d+1)(m-d) to both sides. The result is the reverse weak inequality to (C). This contradicts the strict test. This shifted test uses the half spectral width rather than the absolute largest restricted eigenvalue and applies to either graph or complement, with any independently established lower bound d.

## 4. All one-dimensional affine rank-three graphs

**Theorem D.** Every connected one-dimensional affine rank-three graph in the sense of Muzychuk, and every connected complement, is strongly tame. All exclusive adjacency matchings are full except at edges of C5, where both exclusive sets have one vertex and the witness graph is empty. This is a classification-complete family, not a resolution of all affine rank-three graphs.

Muzychuk, *A classification of one-dimensional affine rank three graphs*, Discrete Math. 344 (2021), 112400, [arXiv:2005.05563](https://arxiv.org/abs/2005.05563), Proposition 1, Proposition 2 and Theorem 3, says that up to complement these are Paley, Peisert and Van Lint–Schrijver graphs. Paley and Peisert graphs have conference parameters; both graph and complement are covered by [A78's conference nonedge theorem](conference-nonedge-agent78.md), the prior conference edge theorem, and the five-cycle check (strong tameness even when its edge matching is empty). At edges of C5 the exclusive sets have size one and their distance is two, so the witness graph is empty; strong tameness still holds by the source isolate convention. The other families below have literal full matching.

For the remaining Van Lint–Schrijver graph, p and ell>2 are primes, ord_ell(p)=ell-1, and the field order is Q=p^((ell-1)h). The connection set consists of the ell-th powers. It is rank-three by the multiplicative subgroup and Frobenius action. Put N=sqrt(Q). If h is odd, N=-1 mod ell, so F_N^* is contained in the connection subgroup (a multiplicative generator of F_N^* is a (N+1)-st power in F_Q). The graph and complement are thus affine nets in the two-dimensional F_N-space, covered by the balanced-clique/plane theorem. If only one direction is selected the graph is a union of cliques and its connected complement is complete multipartite; at edges the opposite parts match, at nonedges the exclusive sets are empty. No connected case is missed.

If h is even, N=p^((ell-1)j) for j>=1, N=ell a+1 with a=(N-1)/ell. The standard negative Latin-square parameters (Van Lint–Schrijver 1981; also Muzychuk Proposition 1 remark) are

    n=N^2, k=a(N+1), lambda=a^2+3a-N, mu=a(a+1),
    r=a, s=a-N.

The eigenvalues follow directly by the SRG quadratic. The nonedge exclusive size m0=a(N-a) and edge exclusive size m1=(a+1)(N-a-1) both satisfy m>=m0. Their cross minimum degrees are at least d0=N-2a-1=(ell-2)a>0 (the nonedge bound is d0+1). Theorem C simplifies after dividing by N^2 to the shifted factor (2a+1)^2 against coefficient one. We give an explicit uniform bound, followed by all small exceptions.

Suppose a>=3 and a Hall-deficient rectangle exists. By the product bound with d0,

    uw >= (d0+1)(m-d0)
       >= (ell-2)a * ((ell-1)a^2-(ell-3)a)
       >= (2/3)(ell-2)(ell-1)a^3.

The last step uses a>=3 and ell-3<=ell-1. Therefore (2a+1)^2 uw >= (8/3)(ell-2)(ell-1)a^5. The spectral upper bound is at most n^2=N^4<=(ell+1/3)^4 a^4. A sufficient condition excluding the rectangle is

    a > 3(ell+1/3)^4 / (8(ell-2)(ell-1)).       (D)

For ell>=7 the right side is strictly smaller than ell^2: use ell+1/3 <= (22/21)ell, (ell-2)(ell-1)>=30ell^2/49 and the resulting rational factor 3*(22/21)^4*49/240<1. For ell>=13 we have a>ell^2, since 2^(ell-1)-1>ell^3 for all integer ell>=13 (base 13, and doubling beats the ratio ((ell+1)/ell)^3). For ell=11, a>=93 and the right side is <69. For ell=7, p cannot be 2 (order 3), hence a>=104>49. For ell=5 the right side is <26; for ell=3 it is <24.

It remains only ell=3 with N=4,16,25,64 and ell=5 with N=16,81. This exhaustion follows from N=p^((ell-1)j), ord_ell(p)=ell-1: for ell=3 the eligible p start 2,5,11, so powers below 73 are 4,16,64,25; for ell=5 the eligible p start 2,3,7, so powers below 131 are 16,81. At N=25,64,81 the exact differences of the two sides of (C), after division by N^2, are respectively (nonedge,edge): (60760,52512), (24371592,23723952), (17693680,19542688), all positive. At N=4 nonedges satisfy the minimum-degree test, and edges match by exponent-two translation. At N=16, ell=3 or 5, edges again match by translation. The two remaining nonedge cases use the explicit kernel-checked lists match3, match5 in [PlaneSpectral38.lean](../sims/PlaneSpectral38.lean). Model F_256 by the quotient polynomial X^8+X^4+X^3+X^2+1; the 255 successive powers of X are distinct nonzero bytes and return to 1 (kernel-checked), so each nonzero residue is a unit and the quotient is a field. Take t=X=2, outside the connection subgroup. The subgroup and Frobenius act transitively on its complement, so one nonedge representative suffices. The two lists have 55 and 39 pairs; every first and second endpoint belongs to the correct exclusive set, no repetitions, all differences in the connection subgroup, and both lists have the full exclusive size. No search heuristic is a premise.

Finally consider the connected complement in the even case. At an original edge the complement cross minimum degree is m1-mu+1, at least m1/2 because m1-2mu=(a+1)(N-3a-1)=(a+1)(ell-3)a>=0. At an original nonedge it is m0-mu, at least m0/2 when ell>=5 because m0-2mu=a((ell-3)a-1)>=0. For ell=3, characteristic two gives complement edge matches by translation. In odd characteristic the eligible p>=5, a>=8; the complement is negative Latin-square type with a'=N-1-a=2a, cross minimum dbar=a^2 and m0=2a^2+a. Any deficient rectangle would give uw>=(a^2+1)(a^2+a) and shifted inequality (4a+1)^2 uw<=(N^2-u)(N^2-w)<=N^4. But its left side is >16a^6, while N^4=(3a+1)^4<=(4a)^4=256a^4<16a^6 for a>=8, contradiction. This completes the classification.

## 5. Source witness correspondence, exact transport and scope

For any graph of diameter two with the full matchings just proved, the source's middle witness at an edge is the identity on common neighbors, and the exclusive adjacency graph is the plus zero-saving witness. At a nonedge the exclusive graph is the middle distance-one witness; the plus layers are empty. All positive witnesses are fully matched and there is no remaining mixed condition. Thus for every such regular graph (not necessarily SRG), with degree k>0, common-neighbor count C_xy and eps=(1-rho)/k,

    W1(edge) = |rho-eps|+(k-C_xy-1)eps,
    W1(nonedge) = 2rho+(k-C_xy)eps.

Cancel shared masses. The full exclusive matching and the residual center-to-center transport attain these costs; at edges all residual transport costs at least one per unit, at nonedges the rho center mass must travel distance two. For C5 at edges, use the known strong-tame isolate convention instead; the full-match curvature formula is not asserted there. All other graph classes here have the literal full matches. The universal Q9.2 is still open, in particular higher-dimensional affine rank-three families not covered by the rank/polar theorems and other non-affine rank-three families.

## 6. Evidence and literature

* [PlaneSpectral38.lean](../sims/PlaneSpectral38.lean), local Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, nine standard-only axiom reports PASS. It kernel-checks the Hall product and shifted inequality rearrangement, arithmetic threshold/residual tests, primitive power cycle, and explicit full matching certificates for both small binary cases. Spectral theorem, graph/field interfaces, rank and projective geometry, and infinite parameter bounds are analytic above, not claimed end-to-end formalized.
* [check_plane_spectral38.py](../sims/check_plane_spectral38.py), exact diagnostic PASS 12,996 binary bilinear, 494 symmetric, 13,584 alternating and 1,812 Hermitian rank checks; 12 VLS pair representatives and 418 matched edges. These finite checks are not a premise except the two explicit Lean-certified matchings, for which the finite field reduction is justified.
* Mijailovic–Petrache, *Lin–Lu–Yau Curvature by Counting*, [arXiv:2612.06772v1](https://arxiv.org/abs/2612.06772v1), Definitions 5.1/5.3 and §9 Q9.2; [A38 balanced clique covers](balanced-clique-covers-agent38.md) and [A78 conference nonedges](conference-nonedge-agent78.md) are the exact prior repository dependencies. The source's Paley case and existing conference edges are not novelty claims.
* J. H. van Lint and A. Schrijver, *Constructions of strongly regular graphs, two-weight codes and partial geometries by finite fields*, Combinatorica 1 (1981), 63–73; Muzychuk (2021), Theorem 3 and Prop. 1/2, accessed 2026-12-08; Alfuraidan, *Distance-transitive strongly regular graphs*, Carpathian J. Math. 38 (2022), 21–34, DOI 10.37193/CJM.2022.01.03. PDF text was accessible, screenshot tool failed; no claim that the latter classification table is exhausted here. The primary source class and parameters agree with the exact field definitions. Wider priority for the new matching and spectral results remains pending.

Request independent mathematical review and scoped priority check. No complete original count increment.
