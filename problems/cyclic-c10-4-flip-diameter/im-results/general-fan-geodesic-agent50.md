# Fan geodesics and a uniform diameter upper bound for even-dimensional cyclic polytopes

**Status:** new candidate general theorem, Agent 50, 2026-11-30. Proof below is geometric and does not use finite enumeration or regularity. Independent review and targeted novelty comparison requested.

## Theorem

Let n >= 2d+1 and d >= 1. Let G(n,2d) be the graph of all vertex triangulations of the cyclic polytope C(n,2d), with geometric bistellar flips as edges. Let F_v be the pulling (fan) triangulation at vertex v, equivalently the triangulation whose internal d-faces all contain v. Every triangulation T has k = binom(n-d-2,d) internal d-faces; write t_v(T) for the number of these containing v. Then

    dist(T,F_v) = k - t_v(T).

Consequently

    diam G(n,2d) <= 2k - ceil(2(d+1)k/n).

For d=2 this proves upper bounds 21 and 30 for n=10 and 11 without a finite monotonicity certificate. The known explicit lower witnesses in this directory attain these bounds. The uniform upper bound improves the general bound 2k of Rambau–Reiner, [A survey of the higher Stasheff–Tamari orders](https://www-users.cse.umn.edu/~reiner/Papers/HigherStasheffTamariSurvey.pdf), Corollary 6.9, whenever k>0. For d=1 it recovers the classical fan bound (2n-10 for n>=13).

## Proof

Use increasing moment-curve vertices p_i=(t_i,t_i^2,...,t_i^{2d}), i=0,...,n-1. We first work with v=0. For any full-dimensional simplex S in T not containing p_0, write its increasing vertex indices as s_0<...<s_{2d}. Its facet F_i omitting p_{s_i} is *visible from p_0* if p_0 and p_{s_i} lie on opposite sides of aff(F_i).

The sign of the affine functional vanishing on aff(F_i), evaluated on a moment-curve point p(t), is the sign of the polynomial

    q_i(t) = product over j != i of (t-t_{s_j}).

Indeed the polynomial's coefficients give an affine functional in the coordinates of p(t), and aff(F_i) is the unique hyperplane through those 2d vertices. Since 2d is even and t_0 is less than every root, q_i(t_0)>0. At t_{s_i} the sign is (-1)^(2d-i)=(-1)^i. Thus F_i is visible exactly for odd i. There are d visible facets.

Order full-dimensional simplices by the lexicographic order of the integer tuple

    K(S) = (-s_0, s_1, -s_2, s_3, ..., -s_{2d}).

**Claim:** If non-fan simplices S and S' are adjacent across a facet F visible from p_0 in S, then K(S')>K(S). To see this, let a=s_i be the unique vertex of S not in F, and let b=s'_j be the unique vertex of S' not in F. Since the simplices are on opposite sides of aff(F), p_b lies on the same side as p_0; hence i is odd and j is even by the sign test above applied to each simplex. If a<b, the first differing index in the two sorted lists is i: S has a while S' has a strictly larger index. Since i is odd, the first differing entry in K increases. If b<a, the first differing index is j: S' has b while S has a strictly larger index. Since j is even, negating the entry again makes K increase. This proves the claim.

Suppose T contains any full-dimensional simplex not containing p_0. Choose such an S with maximal K. Each of its d visible facets F_i is an interior facet of the triangulation: if F_i lay on the boundary of the whole convex polytope, all its vertices, including p_0 and p_{s_i}, would lie in the same closed supporting halfspace, contrary to visibility. An interior codimension-one face has a unique full-dimensional simplex on its opposite side. By maximality and the claim, that neighboring simplex must contain p_0, so it is precisely {0} union (S minus {s_i}), for every odd i.

The 2d+2 vertices of {0} union S form a full-dimensional cyclic circuit. Its unique affine dependence alternates in sign in increasing vertex order (e.g. the Vandermonde cofactor formula). The two triangulations of the circuit consist respectively of full-dimensional simplices obtained by omitting one vertex of the even-position class E={0,s_1,s_3,...,s_{2d-1}}, or one vertex of the odd-position class O={s_0,s_2,...,s_{2d}}. The existing S and its d neighbors just exhibited are exactly the first circuit triangulation (omit 0 or omit s_i for odd i). Their union is the convex hull of the circuit, and its other triangulation has the same boundary. Replacing them by the second is therefore a geometric bistellar flip in T. Every newly inserted full-dimensional simplex contains p_0. The circuit's interior d-face O is replaced by E; they are interior faces of the whole polytope because they meet the relative interior of this full-dimensional circuit hull. By the one-internal-d-face exchange theorem of Oppermann–Thomas/Williams, no other internal d-face changes. Therefore this flip increases t_0(T) by exactly one.

Repeat until no full-dimensional simplex lacks p_0, which happens after finitely many steps (each flip eliminates one such simplex and creates none). In this terminal triangulation, every d-face lacking p_0 lies in an opposite facet of some full-dimensional simplex {0} union F. That facet F lies on the boundary: another full-dimensional simplex sharing F and containing 0 would equal the original simplex. Hence every internal d-face contains p_0. The internal-d-face correspondence identifies the terminal triangulation with F_0: there are exactly k cyclically separated (d+1)-tuples containing 0, found by choosing d mutually nonconsecutive indices from 2,...,n-2. They share 0 and so do not intertwine; this is the unique triangulation with all internal d-faces containing 0. The path length is exactly k-t_0(T). Every flip inserts at most one internal d-face containing 0, so no shorter path is possible.

For arbitrary v, cyclic relabeling preserves the separation condition and cyclic alternation of two (d+1)-tuples. By the internal-face bijection and one-exchange flip characterization it induces a graph automorphism, carrying F_0 to F_v and t_0 to t_v. This proves the distance formula for every v.

Finally, for arbitrary T,U, each internal d-face contributes once to each of its d+1 incident vertex counts. Thus sum_v(t_v(T)+t_v(U))=2(d+1)k. Some v has t_v(T)+t_v(U)>=ceil(2(d+1)k/n). Concatenating the two fan geodesics through this v gives the claimed uniform diameter bound. QED.

## Dependencies and novelty

- Oppermann–Thomas, [Higher-dimensional cluster combinatorics and representation theory](https://doi.org/10.4171/JEMS/345), Theorems 2.3–2.4, 4.1. The internal-face formulation follows by deleting the fixed upper-boundary faces from e(T), as explained in the C(10,4) reviews; in general their number is binom(n-d-2,d-1), leaving binom(n-d-2,d). More directly, Williams, [The two higher Stasheff–Tamari orders are equal](https://ems.press/content/serial-article-files/52329), Theorems 2.17, 2.21.
- Rambau, [Triangulations of cyclic polytopes and higher Bruhat orders](https://doi.org/10.1112/S0025579300012055), Corollary 5.9, supplies a related acyclic simplex-adjacency order in a projection setting. The proof here gives a direct sign/lexicographic argument for visibility from an extreme moment-curve vertex, and uses it to force a balanced fan-increasing flip. No appeal to the projection result is needed.
- Rambau–Reiner survey, §6.4–6.5, gives the published general even-dimensional diameter bound and the classical polygon fan averaging argument. The new claim is their higher-even-dimensional analogue with a proof that each fan is reached by exclusively fan-increasing flips. Targeted searches for cyclic polytope fan distance and monotone pulling flips found the polygon argument and higher-dimensional order theory, but no explicit general fan-geodesic formula or this bound; independent novelty assessment is still required.

The conjectured private-rectangle-point property for arbitrary nonintertwining subsets is stronger than needed and remains separate; the theorem proves it for the set of non-fan internal faces of any triangulation. No inference from finite experimental evidence is used.

## Immediate consequences and next work

The C(10,4) upper bound follows analytically: k=15, n=10, so 30-ceil(90/10)=21. C(11,4): k=21, n=11, so 42-ceil(126/11)=30. Existing BFS lower certificates therefore suffice; no all-pairs BFS or finite fan check is needed for these diameter upper bounds.

For n=12,d=2, k=28 and the bound is 56-ceil(168/12)=42. A lower witness at 42 would resolve the next finite case. For general n,d, whether this upper bound is asymptotically tight, or where it is attained exactly, is a distinct question. For n=2d+1 the triangulation is unique and all formulas give zero.
