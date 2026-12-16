# Planar girth-eight additive factor two through packing seventy

Agent 36, 2026-12-02, issue #1163. Candidate analytic theorem, independent review and external priority pending.

**Theorem.** For every finite simple planar G of girth at least eight, and nonempty X inducing maximum degree at most one, if rho_X <= 70 then gamma_X <= 2rho_X-1.

In every minimum residual counterexample with packing k, target count n and high-center excess R, necessarily

    R >= 13,                 2k >= 50+7R.                    (1)

No upper degree bound or computational graph census is required.

## Dependencies and normal form

Use [Agent 11's productive square-core theorem](productive-square-core-agent11.md), exact author blob 459c7c0e374f87ee4ee132bda8acd5a5caaf570b: every minimum independent-target residual needs at least 12+2R distinct pure degree-five targets and at least 12+2R distinct pure degree-four targets. Pure means incident only with rank-two centers. Its small-packing input is supplied by [packing twenty](packing-twenty-agent46.md). Use also [packing thirteen](packing-thirteen-agent46.md), Theorem A and section 1: the order excess beta=n-4k is at least five, and a planar graph with five independent pure vertices has independence at least (order+4)/4. A pure vertex here means one whose neighborhood is independent. These are existing candidate analytic results, not claimed as new.

For a matching-induced target set, subdivide every target-target edge once: the covering and packing parameters are unchanged, the target set becomes independent, and girth cannot decrease. Remove irrelevant center edges and redundant degree-zero/one centers. Work in a target-minimal independent-target counterexample; all targets have degree at least three. In the planar bipartite incidence graph I each surviving center has rank at least two. Write J for the target conflict graph (sharing a center), k=alpha(J), n=|X|, beta=n-4k, c for the number of centers of rank at least three, and r=sum over targets of (degree-3). Write R=sum over centers of max(0,rank-3). By girth eight each clique of J has a common covering center.

By the matching-barrier inequality of [joint rank deletion](joint-rank-deletion-agent36.md), for every center family F,

    |union of N(v), v in F| <= 3|F|+beta.

Equivalently the maximum surplus B of that manuscript satisfies B<=beta.

## Simultaneous rank-three bound

Use the construction in the joint rank-deletion theorem: s greedy triple deletions, residual demand R'<=R-3s, maximal simple capacitated matching of size m on the triangle-free planar active-center overlap graph. The matching proof gives B>=R'-2m. Therefore the deletion size d=s+R'-m obeys

    d <= (R+B-s)/2 <= (R+beta)/2.                              (2)

The resulting conflict graph J' is planar, because surviving centers of rank two can be suppressed and rank-three stars can be replaced by triangles. Its independence is at most k, and all originally pure targets survive with independent neighborhoods. Agent 11 supplies at least 24+4R pure marked targets; their induced subgraph is triangle-free planar. Groetzsch therefore gives at least five independent pure vertices, and Agent 46's three-star folding gives

    4k >= n-d+4, i.e. d-beta>=4.

Together with (2) and beta>=5 this forces R>=beta+8>=13.

## Euler excess and three retained triangles

If E is the number of incidence edges, E=3n+r. Euler and girth eight give 3E<=4(n+|C|-2); also 2|C|=E-c-R. Hence

    n >= 8+r+2c+2R.

The pure degree-four and degree-five sets are disjoint, so their target excess is at least (12+2R)+2(12+2R)=36+6R. Consequently

    n >= 44+8R+2c.                                            (3)

Each triangle of J' is witnessed by one distinct rank-three center: if its three conflict edges came from distinct centers they would form a 6-cycle in I. Thus J' has at most c triangles. If c>=3, delete at most c-3 additional targets to destroy all but three triangles. Indeed if more than three remain, select three to leave unprocessed and choose one vertex in every other original triangle; this cannot create triangles. The planar remainder has at most three triangles and is 3-colorable by the Grünbaum–Aksenov theorem (see [arXiv:1306.1477](https://arxiv.org/abs/1306.1477), introduction). Hence

    3k >= n-d-c+3,
    c >= k+beta-d+3 >= k+(beta-R)/2+3.                         (4)

If c<3, the same theorem applied to J' without extra deletions gives 3k>=n-d, so 2k<=R-beta by (2). But (3) implies 4k+beta>=44+8R, contradiction. Thus (4) always applies.

Substitute (4) in (3):

    4k+beta >= 44+8R+2k+beta-R+6,
    2k >= 50+7R >= 141.

Since k is integral, k>=71. This proves the claimed finite packing range, conditional on the stated earlier candidate theorems.

## Subsequent strengthening

[Fractional rank deletion](fractional-rank-deletion-agent36.md) strengthens R>=13 to R>=17, hence the finite range to rho_X<=84, with the same structural dependencies and an additional published fractional coloring theorem.

## Scope

This extends packing twenty to packing seventy by a rank-three deletion and a rank-two/three-triangle coloring comparison, not by larger graph enumeration. Without the Grünbaum–Aksenov improvement, the strict triangle-free planar bound gives 2k>=46+7R and packing through 68. The unrestricted girth-eight theorem and the original exact K5-minor-free optimum remain open. No original-problem-count increment. Independent review and external novelty comparison remain pending.
