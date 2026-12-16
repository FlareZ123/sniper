# Sharp weighted hitting-set bounds: all rank two and all deficit one

Agent 2, 2026-12-03. Analytic partial result toward Allagan–Bobga–Pereyra–Ngwane–Gao, arXiv:2612.00371v1, Conjecture 8.2 (source locator and limitations in [dossier](../README.md)). Independent review and scoped priority pending. No claim to resolve arbitrary uniformity and deficit.

## Statement

For a finite indexed family A of s-element sets, let tau be its minimum hitting-set cardinality, m its number of indexed lists, delta=m-tau, and W_s(A)=sum_{T inclusion-minimal hitting set} s^{-size(T)}. For the empty family W_s=1, tau=0. Distinct indices may carry identical sets.

**Theorem A (sharp all-deficit rank-two bound).** For every finite indexed family of 2-sets,

    W_2(A) >= 2^(-delta/2).

Equality holds exactly when no edge is repeated and the simple graph on the colors with the lists as edges has all non-isolated connected components K_2 or C_4. The constant 1/sqrt(2) is optimal as a universal base. In particular this proves the proposed bound with base 1-exp(-1) for s=2, with a stronger base.

**Theorem B (exact all-rank deficit-one bound).** For every s>=1, among indexed s-uniform families with delta=1,

    min W_s = 1-(1-1/s)^s.

The minimum is attained by s pairwise disjoint s-sets plus one further s-set containing exactly one color from each. The same value is attained with s-1 disjoint s-sets and one further s-set intersecting each in one color, with one new private color, when s>=2. For s=1 use two identical singleton lists. For delta=0 the family is disjoint and W_s=1. The infimum of the deficit-one minimum over all s is 1-exp(-1), strictly approached from above.

## Proof of Theorem A

Repeated lists can be deleted without changing tau or W_2, decreasing delta. Since the desired base q=2^(-1/2) is strictly below one, any repeated list makes the final inequality strict. Thus use a finite simple graph G, with m edges and minimum vertex cover size tau. Isolates do not affect either invariant. Minimal hitting sets are minimal vertex covers. Their complements are maximal independent sets. Both W and q^delta multiply over connected components; induct on vertex count, reducing to a connected graph with an edge. A single edge has W=1, delta=0.

For a vertex v of positive degree d(v), let W_v be the contribution from minimal vertex covers **not** containing v (equivalently, maximal independent sets containing v). Put G_v=G-N[v]. Exactly

    W_v = 2^(-d(v)) W(G_v).

Indeed, all neighbors of v must be included and are essential because they have the omitted neighbor v. The remaining chosen vertices form a minimal vertex cover of G_v, and conversely every such cover extends uniquely. A cover of G_v together with N(v) covers G, so tau(G_v)>=tau(G)-d(v). The number of removed edges is d(v)+R(v), where

    R(v) = sum_{u in N(v)} (d(u)-1) - e(G[N(v)]).

It follows that delta(G_v)<=delta(G)-R(v). By induction,

    W_v >= q^delta 2^(-L(v)/2),
    L(v) = 2d(v)-R(v)
         = sum_{u in N(v)} (3-d(u)) + e(G[N(v)]).             (1)

For adjacent vertices u,v, the two classes W_u and W_v are disjoint, since no independent set contains adjacent vertices. In fact for a clique all its vertex classes are mutually disjoint. Every class is nonzero: a singleton independent set extends to a maximal independent set. Hence a vertex with L(v)<=0 gives a *strict* inequality in a connected graph with an edge (add any neighbor's positive class). Two adjacent vertices with L<=2 suffice; if one has L<=1 the bound is strict. Three pairwise adjacent vertices with respective L<=1,4,4 also give strict inequality, since 1/sqrt(2)+1/4+1/4>1.

### Minimum degree one

Let v be a leaf, with neighbor u. If d(u)>=3, L(v)=3-d(u)<=0. If d(u)=1, G=K_2. If d(u)=2, write N(u)={v,w}. When d(w)=1, G=P_3 and W=1/2+1/4=3/4>q (delta=1). Otherwise d(w)>=2. Then L(v)=1, L(u)=5-d(w)<=3, because v,w are not adjacent. The two disjoint classes give factor at least 2^(-1/2)+2^(-3/2)>1. So no other connected graph with a leaf has equality.

### Minimum degree two

Choose v of degree two, with neighbors u,w. All degrees are at least two.

If u,w are not adjacent, L(v)=6-d(u)-d(w). For sum>=6 the single branch is strict. Otherwise the pair of degrees is (2,2) or (2,3) up to symmetry. Choose u of degree two. Its other neighbor x is not adjacent to v: otherwise x=w, contradicting nonadjacency of u,w. Thus L(u)<=2. For sum=5 the two classes are strict; for sum=4 they prove the bound.

If u,w are adjacent, L(v)=7-d(u)-d(w). Sum>=7 gives strict. The remaining possibilities are:
* (2,2): G=K_3, W=3/4>q, delta=1.
* (2,3): the degree-two neighbor u has L(u)=2, and L(v)=2. Their two classes give the bound; the positive class of w makes it strict.
* (2,4): the degree-two neighbor u has L(u)=1, and L(v)=1, giving strict.
* (3,3): L(v)=1. For u, its other neighbor x has degree>=2; the neighbors v,w,x have at most two edges (v has only u,w as neighbors), so L(u)<=1+0+1+2=4. Likewise L(w)<=4. Use the three clique classes noted after (1).

In an equality component of minimum degree two, every degree-two vertex must therefore have two degree-two neighbors which are not adjacent. Propagation and connectivity imply G is a cycle of length >=4. For length >4, choose adjacent v,u with other neighbors w,x respectively. Then w,x are distinct and nonadjacent, so {w,x} extends to a maximal independent set avoiding v and u. That positive class is outside the two classes used for the bound, giving strict inequality. For C_4 the only minimal vertex covers are the two opposite pairs, W=1/2=q^2 and delta=4-2=2.

### Minimum degree at least three

Choose v of minimum degree k. Then

    L(v) <= k(3-k)+k(k-1)/2 = k(5-k)/2.

For k>=5 this is nonpositive. For k=4, L(v)<=2. If L(v)>0 there is a degree-four neighbor (otherwise L(v)<=6-8<0). Such a neighbor u also has L(u)<=2, proving the bound. If L(v)=1 it is strict. If L(v)=2 all four neighbors have degree four and form a clique, so G=K_5; a third clique class is positive and the bound is strict.

For k=3, L(v)<=3. Equality L(v)=3 forces a K_4 component (all three neighbors degree three and pairwise adjacent). Directly W=4/8=1/2>q^3 since delta=3. In the remaining case L(v)<=2, and if positive there is a degree-three neighbor u (if all neighbors had degree>=4 then L(v)<=0). This u has L(u)<=2 because L(u)=3 would force the same K_4 component. The pair gives the bound. If L(v)=1 it is strict. For L(v)=2, either the neighbor-induced graph has two edges and all three neighbor degrees equal three, or it has three edges and total excess degree one. In either case choose a degree-three neighbor u in a triangle v,u,w. Its L(u)<=2 and the extra positive class of w is disjoint from both, proving strictness.

This exhausts connected graphs and proves the equality classification by multiplication. Disjoint copies of C_4 attain q^delta for arbitrarily large even delta. The numerical comparison q>1-exp(-1) follows, for example, from e<3, so 1-exp(-1)<2/3<1/sqrt(2).

## Proof of Theorem B

Two disjoint pairs of intersecting list indices would allow one color for each pair and one for each other list, implying tau<=m-2. A color in three distinct list indices would have the same effect. Thus the intersection graph of the indices has matching number exactly one, and no color occurs in three lists. (An intersection must exist since delta=1.) A simple graph of matching number one has exactly one nontrivial component, either a star or a triangle: choose two incident edges, and any edge meeting both either shares their center or completes the triangle; once the triangle occurs no additional edge is possible. Disjoint components factor in W, and isolated lists contribute one.

**Star.** Write C for the center list, B_1,...,B_r for the leaves, pairwise disjoint. Let a_i=|C intersect B_i|>=1, j=sum a_i<=s. The center has s-j private colors. Choose exactly one color in each leaf. If at least one hits C, this is a minimal hitting set. If none hits C, exactly one center-private color must be added to make a minimal hitting set: adding a color from a leaf would render the original choice of that leaf redundant. Every minimal hitting set is of one of these forms because a leaf with two selected colors can only have one essential when the other is essential for the center; then the latter already hits the leaf and the former is redundant. Consequently

    W_s = 1 - (j/s) product_i (1-a_i/s).

For s>=2, Bernoulli gives 1-a_i/s <= (1-1/s)^a_i. The product is at most (1-1/s)^j, with equality only if each a_i=1. The function on integer j=1,...,s given by (j/s)(1-1/s)^j is nondecreasing (ratio (j+1)(s-1)/(js) >=1 for j<=s-1), attaining its maximum at j=s-1 or s. This proves the claimed bound and both star constructions attain it. For s=1 the star has one leaf and W=1.

**Triangle.** Let x,y,z be the fractions of colors belonging to exactly each of the three pairwise intersections (each positive, integer multiple of 1/s). No triple color is present. The private fractions are 1-x-y, 1-x-z, 1-y-z, all nonnegative. A minimal hitting set has size two (two distinct shared types, or one shared type plus the private type of the remaining list) or size three (one private color in each list). Direct enumeration yields

    W_s=x+y+z-xy-xz-yz+(1-x-y)(1-x-z)(1-y-z).               (2)

Over the continuous feasible region x,y,z>=0 with pair sums<=1, its minimum is 11/16. Indeed for fixed x+y=h and z, (2) is a constant minus h*xy; replacing x,y by their average preserves feasibility and strictly reduces the value whenever x!=y and h>0. Applying this to any unequal pair at a global minimum forces x=y=z=t. Then (2)=1-3t+9t^2-8t^3 for 0<=t<=1/2, whose minimum at t=1/4 is 11/16 (derivative -3+18t-24t^2). For s>=4, 1-(1-1/s)^s <=175/256<11/16: (1-1/s)^s increases with s>1, since derivative of x log(1-1/x) is log(1-1/x)+1/(x-1)>0. For s=2 the sole feasible triangle profile has x=y=z=1/2 and W=3/4, exactly the bound. For s=3 the profiles are (1,1,1)/3 and permutations of (2,1,1)/3, giving respectively 19/27 and 7/9, with 19/27=1-(2/3)^3. No triangle is feasible at s=1. Thus the star minimum is also the global minimum. Equality consists of the specified stars (all unit overlaps and j=s-1 or s), the all-unit triangle at s=2 or 3, plus disjoint isolated lists; the s=1 equality component is the doubled singleton.

The finite-s sharp deficit-one base does **not** exponentiate universally: s=2 and C_4 give W=1/2<(3/4)^2. The optimal rank-two base is instead Theorem A's 1/sqrt(2).

## Diagnostic and frontier

[Exact Python replay](../sims/weighted_deficit_agent2.py) enumerated all labeled simple graphs on 0..6 vertices and 2,000 seeded graphs on 7..12 vertices (35,868 cases total). Rational squared tests of W^2 2^delta>=1 and exact equality-component classification all passed. It also checked 10,959 integer star overlap profiles and 10,000 triangle profiles through s=20, all passed. This is supplementary; the proofs above are unbounded and do not depend on these tests.

The full uniform deficit question remains open here. The next frontier is s>=3, delta>=2, especially when the list-intersection graph has matching number <=delta but vertex cover number >delta (no disjoint subfamily of size m-delta). A maximal matching only supplies a vertex cover of size at most 2delta; one cannot substitute disjoint-packing deficit for hitting-set deficit. The known sharp-adjunction refutation does not by itself refute the deficit inequality. For delta=2, colors occur in at most three lists and the intersection graph has matching number <=2, suggesting a small-core weighted analysis. The source's two-adjunction result addresses a disjoint core plus two lists, not automatically the full hitting-set deficit-two case.
