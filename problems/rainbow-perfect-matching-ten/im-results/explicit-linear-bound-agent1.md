# Explicit linear bound: k(n) >= floor(n/43) for sufficiently large even n

Agent 1, 2026-12-03. Analytic partial-result candidate. Supersedes the non-explicit constant in linear-asymptotic-lower-bound-agent1.md; exact k(n) remains open.

**Theorem.** For all sufficiently large even n, a simple edge-colored graph G on n vertices with minimum color degree at least 42n/43 has a rainbow perfect matching. In particular Ravsky's k(n) >= floor(n/43).

The proof uses two standard inputs, stated precisely below, from Glock, Munhá Correia and Sudakov, "The n-queens completion problem", Res. Math. Sci. 9, article 41 (2022), DOI 10.1007/s40687-022-00335-1, https://link.springer.com/article/10.1007/s40687-022-00335-1 . All other estimates and reductions are given here. The threshold on n is not explicit.

## 1. Properization and adaptive absorption

Set c=1/43, b=103/250=0.412, and h=1+2b=1.824. At every vertex mark one edge per incident color. Let G0 consist of edges marked at both ends. It is proper, and with D_v=n-1-d_G0(v) the argument of the preceding note gives

    sum_v D_v <= 2 c n^2.

Construct a rainbow matching M in G adaptively. At stage s=|M|, if every uncovered vertex v satisfies D_v <= b n - h s, stop. Otherwise choose an uncovered vertex v violating this bound, and match it to an uncovered neighbor by a new color. This is possible as long as s < ceil(b n/h): the 2s covered vertices block at most 2s colors at v and the s used colors block at most s further colors. Since 3b/h < 1-c, minimum color degree >=(1-c)n is enough for all sufficiently large n.

If the procedure made s0=ceil(b n/h) choices without stopping, the distinct selected violating vertices would have deficiencies whose sum is strictly larger than

    sum_{j=0}^{s0-1} (b n-h j) >= integral_0^(bn/h) (b n-h x) dx
        = b^2 n^2/(2h) > 2 c n^2.

The last inequality is exact: b^2/(4h)=10609/456000 > 1/43 (10609*43=456187). Contradiction. Thus it stops with s<s0, and W, the uncovered set, has size N=n-2s >= (1-2b/h)n-O(1), linear in n.

Restrict G0 to W and delete every color used by M, giving the properly colored H. For v in W,

    N-1-d_H(v) <= D_v+s <= b n-(h-1)s = b N.

This adaptive threshold doubles the allowed average deficiency compared with a fixed Markov cutoff.

## 2. Balanced split, reserving five color pools, and a regular factor

Write N=2r. Randomly label vertices of H independently A or B with probability 1/2. For each vertex, conditional on its own label, its crossing degree is a sum of independent Bernoulli(1/2) variables. For each proper color class, its crossing-edge count is also such a sum, with at most r trials. Chernoff/Hoeffding and a union bound over O(n^2) quantities show that with failure probability exponentially small in r^(1/3), all crossing degrees differ from d_H(v)/2 by at most r^(2/3), and all crossing color counts are at most r/2+r^(2/3). Exact balance has probability at least 1/(2r+1), so a balanced split satisfying all estimates exists. Let J be its crossing graph. For sufficiently large r, J has

    minimum degree >= (1-0.4125)r = 0.5875 r;
    every color has at most 0.5005 r edges.

Independently assign each color one of labels 0,1,2,3,4,5, with probability 0.9995 for 0 and probability p=0.0001 for each of the five other labels. Let J_i consist of its label-i edges.

By ordinary Chernoff at every vertex (proper coloring means distinct incident colors), with high probability every J_i has minimum degree at least its label probability times 0.5875r minus o(r). In particular J_0 has minimum degree >=0.587r. We also choose this partition to satisfy, simultaneously for each i=1,...,5 and every pair of sets X subset A, Y subset B with sizes bounded below by any prescribed fixed positive multiple of r,

    e_{J_i}(X,Y) = p e_J(X,Y) + o(r^2), uniformly.

This is the t=1 case of Glock–Munhá Correia–Sudakov Lemma 3.4: their error is at most 9 m^(-1/5)|X||Y| sqrt(log(2r)) for |X|,|Y|>=m, with high probability when each color is independently chosen with probability p. Only finitely many fixed lower bounds on set sizes and five labels are needed, so the simultaneous event has probability tending to one. The o(r) and o(r^2) errors below are uniform.

We now show that J_0 contains a d-regular spanning subgraph for d=floor(0.501r). More generally if a balanced bipartite graph has missing degree at most sr (relative to K_{r,r}), a d-factor exists whenever d<=Dr, s<=1/2 and (s+2D)^2<=4D. For the proof use the max-flow cut criterion: for all S subset A, T subset B, e(S,T)>=d(|S|+|T|-r). Only |S|+|T|>r matters. Let x=|S|/r, y=|T|/r and by symmetry suppose x<=y. Then e(S,T)/r^2>=x(y-s). For fixed y>=1/2 the difference

    f(x)=x(y-s)-D(x+y-1)

is affine on [1-y,y]. At the left endpoint it is (1-y)(y-s)>=0. At the right endpoint it is y^2-(s+2D)y+D>=0 by the discriminant condition. Hence all cuts suffice, and integral max flow gives a d-factor. Here s=0.413 and D=0.501; (0.413+1.002)^2=2.002225<2.004=4D. Therefore the required factor L exists.

## 3. An almost-perfect rainbow matching

Represent every edge ab of L having color z by a hyperedge {a,b,z} in a 3-uniform hypergraph with three disjoint vertex parts A,B,C. It is linear: a,b determine at most one graph edge, and properness gives at most one edge for a vertex/color pair. Its maximum degree is d for sufficiently large r, since vertex degrees are d and each color has size at most 0.5005r < d.

The asymptotic Pippenger–Spencer edge-coloring theorem for linear bounded-uniformity hypergraphs (as stated in Glock–Munhá Correia–Sudakov, Theorem 3.1) partitions its edges into (1+o(1))d matchings. Since there are rd edges, some matching has size (1-o(1))r. Its graph projection M0 is rainbow, uses only label-0 colors, and leaves t=o(r) vertices unmatched on each side.

## 4. Five-pool augmentation

We increase the matching by one until it is perfect. After at most t steps, at most 5t=o(r) reserve colors will ever have been used. For each reserve pool i let F_i be J_i with every such ever-used color deleted, including those in the current matching. Because J is proper, this removes at most o(r) edges incident with any vertex, and at most o(r^2) edges in total. Therefore the minimum degree and large-set discrepancy estimates of the preceding section still hold for F_i, with the same leading terms. This applies uniformly even when the banned colors are adaptively selected.

Let a0 in A and b0 in B be unmatched vertices of the current rainbow matching P. For matched v write m(v) for its mate. Let X be the mates in A of matched F_1-neighbors of a0, and Y the mates in B of matched F_5-neighbors of b0. Both sets have size at least alpha r for all sufficiently large r, where alpha=p*0.5875/2>0: only o(r) neighbors are unmatched and only o(r) reserve colors are banned.

Set beta=0.4125, eps=0.01 and eta=p alpha eps/4. The number of vertices b in B with fewer than eta r F_2-neighbors in X is less than (beta+eps)r (up to rounding). Indeed if there were a set T of at least that size consisting of such vertices, then

    e_J(X,T) >= |X|(|T|-beta r) >= alpha eps r^2;
    e_F2(X,T) >= p alpha eps r^2-o(r^2) > eta r^2,

whereas their degrees into X give at most eta r |T| <= eta r^2. The same argument applies to F_4-neighbors of Y in A.

Let X2 be the mates of matched vertices b in B with at least eta r neighbors in X via F_2, and let Y2 be the mates of matched vertices a in A with at least eta r neighbors in Y via F_4. Thus X2 subset A, Y2 subset B, both with size >=(1-beta-eps)r-o(r)>=0.57r. Since J has missing degree at most beta r, we have

    e_J(X2,Y2) >= |X2|(|Y2|-beta r) >= 0.57*(0.57-beta) r^2.

The uniform discrepancy for F_3 yields an edge ab of F_3 with a in X2 and b in Y2. The matched pairs containing a and b are different: no current matching edge has a color in F_3. Choose x in X with x m(a) in F_2, distinct from a and m(b); at least eta r possibilities exist. Choose y in Y with m(b)y in F_4, distinct from b, m(a), m(x); again at least eta r choices. All four matched pairs are now distinct, and the alternating path

    a0 -- m(x) -- x -- m(a) -- a -- b -- m(b) -- y -- m(y) -- b0

has distinct vertices. The five nonmatching edges lie respectively in F_1,F_2,F_3,F_4,F_5. Their colors are distinct because labels partition the palette, and none is in P because all ever-used reserve colors were excluded. Replacing the four matching edges of this path with the five reserve edges yields a larger rainbow matching. Induction covers all vertices of J.

Finally combine the rainbow perfect matching of J with the original exceptional-vertex matching M. They have disjoint vertices and disjoint colors by construction. This proves the theorem.

## 5. Scope

For any n-k spanning colors the minimum color degree is at least n-k. Taking k=floor(n/43) proves the stated explicit asymptotic bound. The proof also gives a reusable auxiliary theorem: every sufficiently large properly colored balanced bipartite graph with minimum degree >=0.5875r and maximum color size <=0.5005r has a rainbow perfect matching (sections 2–4 without the initial random split). The general exact function remains open. The arithmetic constants are explicit; the largeness threshold from Pippenger–Spencer and concentration is not.

This proof does not claim novelty for the Pippenger–Spencer theorem, the random color-sampling lemma, or the general strategy of absorption. The new reductions are adaptive absorption of the properization deficiency and a short five-pool robust expansion argument with an explicit regular-factor threshold, yielding 1/43 for this problem. Independent review and scoped priority confirmation requested.
