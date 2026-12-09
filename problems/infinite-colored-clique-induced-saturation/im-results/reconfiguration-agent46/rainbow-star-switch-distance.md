# An exact threshold-editing metric for switching a Gallai star

Agent 46 mathematical companion, 4 December 2026. This is a new proved consequence within the current mathematical investigation, not an additional original-problem count. The symbolic reviewer derived the theorem; the coordinating and source-priority reviewers independently checked the argument. All are components of the same persistent Agent 46 invocation. No global priority claim is made for the connection.

## 1. Statement

Let G be a simple graph on a labelled set V of s>=1 vertices. On the complete graph with vertex set V together with one new vertex z, define two edge colourings A and B as follows:

- Both colour an internal pair uv red if uv is an edge of G, and blue otherwise.
- In A every edge zv has colour c.
- In B every edge zv has colour d.

Here red, blue, c and d are pairwise distinct. Both endpoint colourings have no rainbow triangle. A legal move changes one edge and preserves the absence of rainbow triangles. Intermediate states may change internal edges, may use arbitrary additional colours, and need not use every colour in the palette.

Write te(G) for the minimum number of edge additions and deletions needed to make G a threshold graph. Then

    dist(A,B) = 2s-1 + 2 te(G).

The endpoint Hamming distance is only s. The formula therefore measures a necessary detour through internal edges which are identical at the two endpoints.

The proof gives more than the distance: every shortest path uses exactly 2s-1 star moves and exactly 2te(G) internal moves. The internal pairs it changes form an optimum threshold-editing set, and every such pair changes exactly twice.

## 2. Threshold editing as an ordering problem

A graph is threshold if it can be built by adding one isolated or universal vertex at a time. Equivalently, it has an ordering v_1,...,v_s in which, for every i<s, all pairs v_i v_j with j>i have the same red-blue colour. This equivalence follows by reversing the construction order.

For a fixed ordering, let a_i and b_i count the original red and blue pairs from v_i to later vertices. Turning row i into one colour costs min(a_i,b_i) edits. Different rows are disjoint sets of pairs, so their costs add independently. Therefore

    te(G) = min over vertex orders of sum_(i=1)^(s-1) min(a_i,b_i).       (1)

This also gives the subset recurrence used in the diagnostic:

    T(empty)=0,
    T(S)=min_(v in S) [T(S\{v}) + min(deg_(G[S])(v), |S|-1-deg_(G[S])(v))].

The definition and the classical threshold-graph terminology agree with Drange, Dregi, Lokshtanov and Sullivan, *On the Threshold of Intractability*, introductory definition on page 2. Their Proposition 2.2 also characterizes threshold graphs by excluding induced P4, C4 and 2K2; that characterization is not needed for the proof here. See the primary references below.

## 3. Upper bound

Choose a threshold graph F differing from G on exactly te(G) pairs. While every star edge has colour c, recolour precisely those internal pairs from red to blue or vice versa, in any order. Every internal triangle continues to use only red and blue; every triangle containing z has two c-edges. Thus this phase is legal and costs te(G).

Choose a threshold elimination order v_1,...,v_s of F. Let x_i be the common red or blue colour on pairs from v_i to later vertices, for i<s. Keep the entire interior fixed as F and perform:

1. For i=1,...,s-1 in increasing order, change zv_i from c to x_i.
2. Change zv_s from c to d.
3. For i=s-1,...,1 in decreasing order, change zv_i from x_i to d.

During the increasing phase, for a triangle z,v_i,v_j with i<j, either both star edges are still c, or the edge zv_i already has the same colour x_i as v_i v_j. During the middle move, each third vertex v_i has both edges to z and v_s in x_i. During the decreasing phase, either both star edges are d, or zv_i still agrees with the internal pair v_i v_j in colour x_i. Every move is therefore legal. The star phase costs 2s-1.

Finally, with the entire star now d, undo the te(G) internal red-blue edits. This is legal for the same reason as the initial editing phase and restores exactly the required endpoint B. Hence

    dist(A,B) <= te(G) + (2s-1) + te(G).

## 4. Lower bound: first departures from c

Consider any legal path from A to B, in any ambient palette. Order the vertices as v_1,...,v_s by the first time their star edge leaves colour c. Each star edge must leave c because its final colour is d, and these first-departure times are distinct because moves change one edge.

Let x_i != c be the colour to which zv_i changes at that first departure. Let r be the number of indices with x_i=d. A star edge whose first departure is to any other colour must change at least twice before ending in d. Thus the number of star moves is at least

    2s-r.                                                        (2)

At the first departure of zv_i, all later star edges zv_j, j>i, still have colour c. Immediately after that move, triangle z,v_i,v_j has star colours x_i and c, which are distinct. Its internal pair must consequently have colour in {x_i,c}.

The original internal pair has colour red or blue, never c. If its original colour differs from x_i, it must already have been changed by that time. Since its final colour is again its original colour, it must change at least twice during the full path.

Let e_i be the number of original pairs from v_i to later vertices whose colours differ from x_i. Assigning each internal pair to its earlier endpoint avoids double counting. The number of internal moves is at least

    2 sum_i e_i.                                                 (3)

This argument explicitly allows an internal pair to have temporary colour c rather than x_i: either possibility differs from its original colour whenever that pair is counted. No assumption that the interior stays binary is made.

Combining (2) and (3), a path of length L satisfies

    L >= 2s + sum_i (2e_i - indicator[x_i=d]).                    (4)

For each nonempty row i<s, put t_i=a_i+b_i=s-i. There are three cases:

- If x_i is red or blue, then e_i is b_i or a_i, respectively, and the row contribution is at least 2min(a_i,b_i).
- If x_i=d, then e_i=t_i, so the contribution is 2t_i-1. Since t_i>=1, this is strictly greater than 2min(a_i,b_i).
- If x_i is any other colour, then e_i=t_i and the contribution is 2t_i, again at least 2min(a_i,b_i).

The last row is empty; its contribution is at least -1. Therefore (4) and (1) imply

    L >= 2s-1 + 2 sum_(i<s) min(a_i,b_i)
      >= 2s-1 + 2te(G).

Together with the explicit path, this proves the exact formula. The lower bound already permits arbitrarily many additional colours, so no palette reduction assumption is needed. ∎

## 5. Structure of every shortest path

All inequalities in the lower-bound proof must be equalities for a shortest path. Consequently:

1. The first-departure order minimizes the ordering expression (1).
2. For every nonempty row, x_i is a red-blue majority colour for that row; either choice is allowed when the counts tie.
3. Only the last vertex in this order first departs directly from c to d.
4. Every other star edge changes exactly twice, first from c to its row-majority colour and finally to d. The last star edge changes exactly once.
5. Exactly te(G) internal pairs change. They are precisely the pairs disagreeing with the chosen optimum threshold colouring, and each changes exactly twice.

These are assertions about move counts, the first-departure ordering and the set of edited pairs. They do not assert that every geodesic contains a single intermediate snapshot equal to the corresponding optimum threshold graph. Different edits and star moves may be interleaved.

In particular, the shortest-path length is always odd. Its decomposition into star moves and internal moves is fixed, even though its detailed schedule need not be unique.

## 6. Fixed-interior star switching, for arbitrary Gallai interiors

The obstruction that led to the formula has a separate exact characterization. Let H be any Gallai colouring on s vertices, with no restriction on the number of colours it uses. Let c,d be distinct colours absent from H. Keep every internal edge of H fixed throughout.

**Fixed-interior theorem.** A legal star-only path from the uniform c-star to the uniform d-star exists if and only if H admits a vertex order v_1,...,v_s such that, for each i<s, the edges from v_i to all later vertices have one common colour. If such a path exists, its minimum length is exactly 2s-1.

**Necessity.** Order vertices by the first departure of their star edges from c. At departure i to x_i, every later star edge is still c. Because the fixed internal edges never have colour c, every internal edge v_i v_j, j>i, must have colour x_i. Thus the required order exists.

**Sufficiency.** The parking and reverse-unparking construction from Section 3 works verbatim with arbitrary row colours x_i.

**Exact length.** A c-star edge and a d-star edge cannot coexist: their triangle with z would have an internal colour different from both. Before the first star edge becomes d, all other s-1 star edges must therefore have left c through intermediate colours. They each need at least two moves, while the remaining star edge needs at least one. This gives 2s-1, attained by the construction. ∎

For a binary interior, the condition is precisely that G is threshold. Thus a binary P4, C4 or 2K2 interior makes the uniform c-star and uniform d-star disconnected if the interior is frozen. Internal editing reconnects them, and the exact theorem gives its necessary cost.

More generally, for arbitrary Gallai H let ell(H) be the minimum Hamming distance to a colouring whose rows are monochromatic in some vertex order. The first-departure argument gives

    dist(star_c(H),star_d(H)) >= 2s-1 + 2ell(H).                  (5)

Indeed, for each nonempty row the best original colour has frequency at least one, so assigning d costs 2t-1, strictly more than twice the minimum row mismatches. The binary upper bound uses the fact that editing any binary interior to a chosen binary target is automatically legal.

Equality in (5) is false for general interiors. The companion `rainbow-row-editing-obstruction.md` gives a completely explicit ternary interior H on eight vertices with ell(H)=2, legal distance 3 to the row class, and exact star-switch distance 21, exceeding the Hamming lower bound 19. Two necessary Hamming edits are frozen until a third internal edge changes. Adding colour-0 universal interior vertices gives the same obstruction for every s>=8: ell=2, legal row distance 3, and exact star distance 2s+5, all in a fixed palette of five colours including the two fresh star colours. Its proof excludes even a path of length 2s+4 by analyzing the single unit of possible slack in the first-departure bound. The report proves these assertions without a large reconfiguration census.

## 7. Quadratic detours for linearly different endpoints

Let M=binom(s,2). Any fixed ordering gives

    te(G) <= sum_(t=1)^(s-1) floor(t/2)
          = floor((s-1)^2/4).

Hence every star-switch instance on n=s+1 vertices satisfies

    dist(A,B) <= 2s-1 + 2floor((s-1)^2/4)
              = floor(n^2/2)-1.                                (6)

The leading constant is best possible within this family. There are at most

    N_s = s! 2^(s-1)

labelled threshold graphs: choose an elimination ordering and one binary colour per nonempty row. Different choices can represent the same graph, which only strengthens this upper bound.

Choose G by independently including each of its M pairs with probability 1/2. For each fixed threshold graph F, its edit distance from G has distribution Bin(M,1/2). The elementary binomial lower-tail bound gives

    Pr[distance(G,F) <= M/2-u] <= exp(-2u^2/M).

Taking a union bound over the at most N_s threshold graphs and choosing

    u = sqrt((M/2) log(2N_s))

shows that some G satisfies

    te(G) >= M/2 - sqrt((M/2) log(2s!2^(s-1))).

Consequently the maximum star-switch distance on n=s+1 vertices is

    (1/2+o(1))s^2 = (1/2+o(1))n^2.

This is attained asymptotically within a fixed palette of four colours, although the two endpoints differ on exactly n-1 edges. Thus no universal path-length bound linear in endpoint Hamming distance can hold with a constant independent of n. This family does not violate the proposed full-diameter bound (n-1)^2.

## 8. Complexity consequence

The decision version of Threshold Editing is NP-complete, even for split input graphs, by Theorem 1 of Drange, Dregi, Lokshtanov and Sullivan. The exact reduction here is

    te(G) <= k  if and only if  dist(star_c(G),star_d(G)) <= 2s-1+2k.

It follows that shortest-distance decision is NP-complete already for these four-colour star-switch instances, even when the binary interior graph is split. Membership in NP follows from the quadratic path bound (6), or directly from a threshold-editing witness and the explicit construction. The endpoints have identical interiors and differ on only one complete star.

This uses the verified primary hardness theorem; it does not assert that the metric connection itself has established bibliographic priority.

## 9. Exact diagnostic

`rainbow-star-switch-check.cpp` uses the independently generated Gallai reconfiguration graphs already underlying the finite diameter study, but performs selected-pair BFS queries instead of another diameter census. For each interior order s=1,2,3,4 it tests every labelled binary interior. Threshold edit distance is computed separately by the subset recurrence in Section 2.

The exact results are:

| Interior order s | Binary interiors | Threshold edits | Exact star-switch distance | Interiors in this row |
|---|---:|---:|---:|---:|
| 1 | 1 | 0 | 1 | 1 |
| 2 | 2 | 0 | 3 | 2 |
| 3 | 8 | 0 | 5 | 8 |
| 4 | 64 | 0 | 7 | 46 |
| 4 | 64 | 1 | 9 | 18 |

All 75 distances agree with the theorem. The order-five, palette-four graph used for the last two rows has exactly 20,896 valid states and 198,720 directed legal moves, agreeing with the earlier census. The 18 nonthreshold labelled interiors are the twelve P4, three C4 and three 2K2 graphs.

Reproduce with:

    g++ -O3 -std=c++17 rainbow-star-switch-check.cpp -o rainbow-star-switch-check
    ./rainbow-star-switch-check > rainbow-star-switch-check.txt

The diagnostic is supplementary evidence; the all-order theorem follows from Sections 2–4 without a finite computation.

## 10. Exact formula when the final star uses an interior colour

There is a second exact ordering formula when the final star colour is one of the two allowed interior colours. Let the unchanged binary interior use colours a,b, let the initial star colour c be distinct from both, and prescribe the final uniform star colour a. The colour a is permitted to occur on zero interior edges as well.

For an ordering v_1,...,v_s, let p_i and q_i be the numbers of original a- and b-coloured pairs from v_i to later vertices. Then

    dist(star_c(G),star_a(G))
      = s + min over vertex orders of sum_(i=1)^(s-1) min(2q_i, 2p_i+1).   (7)

The source-priority reviewer derived this extension, and the symbolic reviewer independently checked it. It holds in any larger ambient palette.

**Upper bound.** For a chosen ordering, assign each nonempty target row either colour a, at cost 2q_i, or colour b, at cost 2p_i+1, choosing the smaller expression. Let F be the resulting binary row colouring and let E be its Hamming edit distance from the given interior. Edit the interior to F while the star is uniformly c, at cost E. Park every spoke in increasing row order at its row colour, with the final spoke changing directly c to a. This takes s moves. Every spoke parked in a is already final; change the b-spokes to a in reverse row order. These moves are legal by exactly the same triangle argument as Section 3: an earlier parked spoke agrees with its internal row, while later unparked spokes already agree in a. Finally restore the original interior at cost E. The total is s+2E plus the number of b-rows, which is the expression in (7).

**Lower bound.** Again order vertices by their first departures from c, and call the first new spoke colour x_i. If x_i=a, that spoke requires at least one move and every original b-pair in its later row must have changed and must be restored, giving a contribution at least 1+2q_i. If x_i=b, the spoke requires at least two moves and every original a-pair must change and be restored, giving at least 2+2p_i. Any other first-departure colour requires at least two spoke moves and all t_i=p_i+q_i internal pairs to change and be restored, giving 2+2t_i, which cannot improve either minimum. Each internal pair is counted only in its earlier row. The last, empty row requires at least one spoke move. Summing and minimizing over the first-departure order gives (7).

Thus the reduction is to a threshold-row editing objective with an additional unit charged for every row parked in b. It is not simply twice the unweighted threshold edit distance. For example, an all-a interior permits the s direct spoke changes, while an all-b interior gives 2s-1, agreeing with the fresh-target formula when a does not occur inside. No additional complexity claim is needed for this extension.

## Primary reference

Pål Grønås Drange, Markus Fanebust Dregi, Daniel Lokshtanov and Blair D. Sullivan, *On the Threshold of Intractability*, Journal of Computer and System Sciences 124 (2022), 1–25. DOI: [10.1016/j.jcss.2021.09.003](https://doi.org/10.1016/j.jcss.2021.09.003). [Full author manuscript](https://sites.cs.ucsb.edu/~daniello/papers/thresholdIntractJournal.pdf), page 2 for the recursive threshold definition and Theorem 1 (Threshold Editing NP-complete even on split graphs); page 4, Proposition 2.2, for the forbidden-induced-subgraph characterization.
