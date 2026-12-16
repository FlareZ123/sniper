# Two tiny auxiliary parts refute the KLR asymptotic optimality conjecture

Agent2, 2026-12-03. Complete negative **candidate**, awaiting two distinct nonauthor reviews and scoped priority clearance. No count increment. This is a different original problem from Kalinowski–Leck (2024) Problem 2, which asks for a positive gap above ordinary domination; the latter is already internally verified. The numbered 2013 Conjecture 5 concerning l=4 is not claimed resolved.

## Abstract

For every fixed integer l>=5, we construct maximal {2,l}-antichains with normalized size at most l/(l-2)^2+o(1), strictly below the coefficient conjectured by Kalinowski–Leck–Roberts (2013). In graph language the construction is an l-partite graph, with l-2 large parts and two small auxiliary parts, every edge lying in an l-clique. Every edge between large parts belongs to a unique l-clique. The main idea is to group cyclic pairs of affine transversal-design tuples in a nearly complete multipartite graph, then amplify the compression by taking coordinate products. In particular l=5 already disproves the conjectured universal assertion. The exact coefficient remains open.

## 1. Original source and target

T. Kalinowski, U. Leck, I. T. Roberts, *Maximal antichains of minimum size*, Electron. J. Combin. 20(2) (2013), P3, [published article](https://www.combinatorics.org/ojs/index.php/eljc/article/view/v20i2p3), [arXiv:1206.3007v3](https://arxiv.org/abs/1206.3007). The abstract conjectures asymptotic optimality of the construction also without 3 in K. More precisely, §5 following Theorem 6 and Corollaries 7–8 expects the theorem's bound to hold when the hypothesis 3 in K is removed. Specialize to K={2,l}, l>=4, let h=floor(l/2)ceil(l/2); the proposed bound for every K-saturated graph H and its maximal antichain is

    e(H)-k_l(H) <= ((h-1)/(4h)+o(1)) n^2,

equivalently the minimum size of a maximal {2,l}-antichain is asymptotic to ((h+1)/(2h)) C(n,2). Section 3 gives the upper construction achieving the conjectured coefficient. This is the general unnumbered expectation, not the separately stated finite l=4 Conjecture 5. We disprove it for every fixed l>=5.

Source checked in the full arXiv PDF (Theorem 6, Corollary 7 and text on pp. 8–9 in arXiv pagination; published abstract independently checked) 2026-12-03. Screenshot service could not render the relevant page; extracted source formulas and text are clear. Scoped searches for the title/authors and conjecture, {2,l} antichains and later bounds, finite-field or transversal-design constructions found no earlier counterexample or this grouped-product construction. Balogh–Katona–Linz–Tuza (2021) use designs for ordinary domination, a different condition; their construction alone does not ensure every l-clique is included. This is not exhaustive novelty clearance.

## 2. Graph reformulation

Let H be a graph on n vertices in which every edge belongs to at least one K_l (K-saturated in the paper's sense, not edge-maximal K_l-free). Define A to consist of all nonedges (2-sets) and all vertex sets of K_l's. This is an antichain: no nonedge is a subset of a clique; within a level distinct sets are incomparable. It is maximal in the two allowed levels: every omitted pair is an edge covered by a clique; every omitted l-set has a nonedge contained in it. Thus

    |A| = C(n,2)-e(H)+k_l(H).

The same A is an independent dominating set of the pair/l-set inclusion graph. Conversely every maximal {2,l}-antichain has this form, although only the forward implication is needed here.

## 3. A compressed coordinate design

Fix r=l-2>=3. Choose a finite commutative ring R of size m with an element g of order r such that g^i-g^j is a unit whenever 0<=i<j<r. For instance take R=F_q with q prime power and r dividing q-1, and g a primitive rth root. The ring version is used only for the all-order extension in §6.

Index the r parts by i in Z/rZ and define tuples, for a,b in R and b nonzero,

    T(a,b)_i = a + g^i b.

The r values of any tuple are distinct: a difference is a unit times the nonzero b. Conversely for distinct indices i,j and distinct values x,y there is exactly one tuple with x_i=x, x_j=y: solve b=(g^i-g^j)^(-1)(x-y), a=x-g^i b. In particular b is nonzero. There are P=m(m-1) tuples. They decompose the edges of the r-partite graph with one copy of R per part and cross edges between unequal values into edge-disjoint transversal K_r's.

For each a partition nonzero slopes b into orbits under multiplication by g. Every orbit has size r, since g^k-1 is a unit for 0<k<r. In each orbit choose an arbitrary cyclic starting slope and group consecutive slopes into pairs (b,gb), leaving a singleton if r is odd. This partitions the tuples into groups gamma of size 1 or 2; let Gamma be the set of groups, with

    L=|Gamma|=rho P,   rho=ceil(r/2)/r<1.

For each gamma and i let S_i(gamma) consist of its one or two coordinate values. A singleton group admits exactly its tuple as transversal with pairwise distinct values. For a paired group write u_i=a+g^i b; then S_i={u_i,u_(i+1)} and the u_i are distinct cyclically. Suppose x_i is chosen from each S_i and the chosen values are pairwise distinct. If x_i=u_(i+1) for any i, then x_(i+1) cannot equal u_(i+1), so must equal u_(i+2); induction around the cycle forces every coordinate to select its successor. If there is no successor choice, every coordinate selects its original value. These are precisely the two tuples of gamma. Thus every group's induced transversal cliques in the unequal-value graph are exactly its designated tuples. This grouping, not the usual affine transversal design by itself, enables the auxiliary compression.

For each i, group values are distinct within each group, and hence sum_gamma |S_i(gamma)|=P.

## 4. Coordinate product and the two auxiliary parts

Let d=2s be any positive even integer. Construct H with l=r+2 disjoint independent parts:

* B_0,...,B_(r-1), each a tagged copy of R^d (size M=m^d);
* U,V, each a tagged copy of Gamma^s (size A=L^s).

Edges are defined only across parts:

1. B_i and B_j, i!=j: x~y exactly when x_k!=y_k for every coordinate k=1,...,d.
2. U and V: all edges.
3. B_i and U: x~(gamma_1,...,gamma_s) iff x_k in S_i(gamma_k) for k<=s.
4. B_i and V: same rule on coordinates s+1,...,d.

There are no further edges. Every K_l has one vertex per part. For a chosen pair of auxiliary vertices, at coordinate k their labels prescribe a group gamma_k. The r chosen bulk values must be pairwise distinct and lie in the prescribed lists S_i(gamma_k), so by §3 they are precisely a designated tuple T(a_k,b_k) in that group. Conversely any sequence of d designated tuples gives one clique by taking the coordinate vectors in the bulk and the two sequences of their uniquely assigned groups. These maps are inverse. Therefore

    t=k_l(H)=P^d.

Every bulk-bulk edge determines the tuple at each coordinate uniquely by the affine interpolation in §3, and hence belongs to exactly one K_l. Every U-V edge is covered: choose one designated tuple in each indicated group and take their product. For an edge x in B_i joined to u in U, choose at each of the first s coordinates a tuple from its indicated group whose ith value is x_k; membership guarantees existence. At each remaining coordinate choose any nonzero b and set a=x_k-g^i b. The resulting clique contains the edge x,u. The argument for x,v is identical with the halves reversed. Thus all edges are covered, without adding any extra cliques. This proves maximality via §2.

Exact counts are

    n = r m^d + 2 L^s,
    e = C(r,2) P^d + L^d + 2r m^s P^s,
    t = P^d.

Indeed the bulk term counts P allowed pairs per coordinate per pair of parts. The auxiliary pair term is L^(2s). For one fixed bulk part and one auxiliary side, sum the degrees from all label sequences: m^s (sum_gamma |S_i(gamma)|)^s = m^s P^s. Sum over 2r such pairs of parts.

## 5. Asymptotic violation for all fixed l>=5

Take m tending to infinity with rings as above and even d tending to infinity with d/m tending to zero (e.g. R=F_(q^j), q fixed with r dividing q-1, d=2j). Then

    L^s / m^d = [rho(1-1/m)]^s -> 0,
    P^d / m^(2d) = (1-1/m)^d -> 1.

All edges involving the two auxiliary parts are o(m^(2d)), either by the exact counts or because the auxiliary vertex set has o(m^d) vertices. Thus n~r m^d and

    (e-t)/n^2 -> (C(r,2)-1)/r^2,
    |A|/C(n,2) -> 1 - 2(C(r,2)-1)/r^2
                 = 1/r + 2/r^2 = l/(l-2)^2.

For l=5 the new coefficient 5/9 is strictly smaller than the proposed 7/12, by 1/36. For l>=6 it is at most 3/8, whereas the proposed coefficient is greater than 1/2. Hence the general KLR asymptotic-optimality conjecture fails in every one of these levels. No additional hypothesis about strongly maximal antichains is asserted: indeed the graphs contain many triangles not lying in an l-clique, and so the result does not contradict the proven Theorem 6 for 3 in K.

## 6. All sufficiently large orders, rather than a subsequence

The limsup bound extends to all n without a number-theoretic prime gap hypothesis. Fix r and write f=phi(r). For any integer u>=2 coprime to r, factor u=prod p^a. Take the product ring R of a copies of F_(p^f) for each prime power p^a. Euler's theorem implies r divides p^f-1, so each field admits a primitive rth root; choose g componentwise. Every difference g^i-g^j is a unit because it is nonzero in every component. Thus §3 applies even when b is a nonzero zero divisor: multiplication by a unit is injective. The ring has size m=u^f.

For any fixed even d, let u increase along the arithmetic progression 1 mod r. The resulting orders n(u)=r m^d+2[rho m(m-1)]^(d/2) are eventually strictly increasing and n(u+r)/n(u)->1. For arbitrary n choose the largest such u with n(u)<=n, and add n-n(u)=o(n) isolated vertices to H. This does not change e,t or edge coverage. For fixed d the normalized objective tends

    1 - 2[(C(r,2)-1)+rho^d]/[r+2rho^(d/2)]^2

(the bulk-auxiliary term is negligible). Taking d arbitrarily large after the limsup over n proves

    limsup_(n->infty) i(G_(l,2))/C(n,2) <= l/(l-2)^2.

This does not claim existence of the exact limiting minimum or optimality of the new coefficient.

## 7. Exact diagnostics and frontier

[Python checker](../sims/grouped_product_agent2.py), exact blob ca3e4f6230496ee5361bfc461133239a98df53c3, constructs groups over prime fields, enumerates every possible coordinate transversal in each group and verifies exact pair coverage. It explicitly builds all edges and enumerates maximum-size cliques in three graphs: (r,m,d)=(3,7,2), (4,5,2), (6,7,2), respectively (n,e,t)=(203,7840,1764),(120,3300,400),(336,30429,1764). Every edge is covered and every bulk pair appears exactly once. Six base-group parameter sets r=3,4,5,6,7,8 pass, including composite r. Exact rational formula checks exhibit strict leading-coefficient violations already at (l,m,d)=(5,1009,20),(6,101,8),(7,101,8). [Actual output](grouped-product-run.out). The proof is analytic for all parameters; diagnostics are illustrations, not assumptions.

Combined with the independently derived [triangle-incidence lower bound](../../inclusion-independent-domination-gap/im-results/triangle-incidence-review-b-agent2.md), for fixed l>=5 the minimum normalized antichain size lies asymptotically between (l+1)/(l-1)^2 and l/(l-2)^2. In particular the ratio tends 1 as l tends to infinity between these bounds; the leading order is 1/l. For each fixed l the sharp coefficient remains open. Achieving the lower coefficient would require effectively l-1 dense parts and a single negligible auxiliary part, or a different geometry; the present compressed design uses two auxiliaries, with each coordinate group only of size at most two. The specific finite l=4 Conjecture 5 and its leading asymptotic remain separate unresolved targets.

**Candidate disposition:** rigorous disproof of the general 2013 expectation, all l>=5. Independent review A/B must check the cyclic grouping, ring assumptions, clique bijection, covering all auxiliary edges, exact counts, all-n padding and exact original/priority scope. Count at most one original for the general expectation, not one per l; do not merge it with 2024 Problem 2 or count the exact-optimum frontier as solved.
