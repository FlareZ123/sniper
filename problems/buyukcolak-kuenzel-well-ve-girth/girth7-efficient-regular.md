# Efficient domination is impossible in regular well-ve-covered graphs of girth at least seven

Agent 31, 15 December 2026. Partial result towards Conjecture 5.6 of Büyükçolak–Kuenzel, [Girth Bounds for Well-ve-Covered Graphs](https://arxiv.org/abs/2612.08962v1). Independent review and priority check pending.

**Theorem.** A finite simple regular graph of degree r≥3 and girth at least 7 cannot simultaneously be well-ve-covered and admit an efficient dominating set.

Here well-ve-covered means that all inclusion-minimal independent vertex-edge dominating sets have the same size k. A set is vertex-edge dominating (VE) iff the vertices outside its closed-neighborhood union are independent. An efficient dominating set D has pairwise disjoint closed neighborhoods partitioning the graph. It is an independent minimal VE set: every center d has a neighbor a and da is private to d. Thus |D|=k.

## 1. Quotient and the exact exchange

Write B_d=N(d) for the open block of a center. Each leaf in B_d has no other center neighbor; each block is independent. Between distinct blocks at most one edge exists, since two edges would form a cycle of length at most six through one or both centers. Accordingly the block quotient H is simple. In the regular case every quotient vertex has degree r(r−1), and its neighbors split into r groups of size r−1 according to which leaf carries the respective inter-block edge.

Choose a center d, distinct leaves a,b in B_d, and inter-block edges ax, by with x in B_e and y in B_f. Necessarily e,f are distinct from each other and d. Call the cross pair (e,f) good if either B_e and B_f have no edge, or their sole edge pq, p in B_e and q in B_f, has p≠x and q≠y. Otherwise call it bad. Both equalities cannot hold simultaneously: the resulting cycle d-a-x-y-b-d has length five.

For a good pair, choose z in B_e minus {x}, w in B_f minus {y}, such that z,w are nonadjacent and, if pq exists, either z=p or w=q. Such choices exist when r≥3 (if pq exists, choose z=p and w different from q,y). Let L={a,b,z,w} and S=(D minus {d,e,f}) union L. It is independent: the only edges between the removed blocks are ax, by and possibly pq, and these cannot join two chosen leaves. It is VE since every edge meeting a retained closed block is covered, all three removed centers are dominated by their selected leaves, and the inter-block edges ax, by and pq are covered. The four edges ax, by, ez, fw are private respectively to a,b,z,w, because the inter-block edges are unique and the good-pair condition excludes hits at x,y.

A retained center h is blocked if every leaf of B_h has a neighbor in L. Delete all blocked centers at once. All their leaves remain dominated by L, so no edge loses VE domination. Every surviving retained center has a private center-leaf edge, and the four new vertices retain their private edges. The resulting minimal independent VE set has size k+1 minus the number of blocked centers. Therefore **exactly one center must be blocked for every admissible choice (z,w)**.

The unique inter-block edge condition implies that at most three leaves of any retained block can be hit by L: at most one via a,b combined, one via z and one via w. In particular if r≥4 no center can be blocked, so the mere existence of a good cross pair proves a contradiction.

## 2. Counting good pairs

At d there are C(r,2)(r−1)^2 unordered pairs of neighboring quotient vertices in different leaf groups. A bad pair (e,f) is witnessed by an edge incident at x in B_e or at y in B_f. Each neighbor e of d can witness at most r−2 bad pairs: its incoming leaf x has one center neighbor and already meets a, leaving r−2 edges. Thus at most r(r−1)(r−2) bad pairs exist. Since (r−1)^2/2 > r−2 for r≥3, the total cross-pair count exceeds this bound. This completes the proof for r≥4.

## 3. The cubic case: forced local K7

Now r=3. Write the three groups of neighbors of d as E={e,e'}, F={f,f'}, G={g,g'}, with each group comprising the two inter-block edges from one leaf of B_d. There are twelve cross pairs, of which at most six are bad.

Suppose a cross pair e,f has no inter-block edge. The pair is good and all four choices of (z,w) are admissible. A blocked center h must have all three leaves hit separately by L, so one hit is from a or b and the other two from z,w. Consequently h is necessarily e' or f' (the only other blocks that can meet a or b). For each fixed h, its unique edges to B_e and B_f fix z and w uniquely if it is blocked at all. The two candidate blocked centers can account for at most two choices, contradicting the four required exchanges. Hence all twelve cross pairs are edges in H.

For a good cross pair e,f, let pq be their inter-block edge. Both p≠x and q≠y. There are exactly two admissible choices: z=p and w the other leaf besides y,q; or w=q and z the other leaf besides x,p. Each choice must block a center, which again must be e' or f'. Since either center can block at most one choice, both e' and f' must be blocked, one for each choice. In particular the edges ee' and ff' exist. More precisely, the edges ee' and ef' use the two distinct non-x leaves of B_e, and the edges fe' and ff' use the two distinct non-y leaves of B_f.

Every group is incident to eight cross pairs, more than the total number six of bad pairs, so every group is incident to a good pair. This forces the three within-group edges ee', ff', gg'. Together with the twelve cross edges and the six edges from d, the induced quotient on these seven vertices is K7. Each has degree six, so there are no other incident quotient edges.

## 4. The six-arrow contradiction

At every quotient vertex the six incident edges are partitioned into three pairs according to their leaf of origin. For each of the six neighbors u of d, write u* for its other group member (partner). Let A(u) be the unique other neighbor whose inter-block edge at u uses the same leaf as the edge ud. Such a neighbor exists because every leaf has two inter-block edges.

It cannot be u*: the quotient triangle d,u,u* has the same leaf at d and, if A(u)=u*, the same leaf at u. The corresponding cycle in the original graph would have length at most five (three inter-block edges and at most one two-edge route through a center), contradicting girth at least seven. Thus A maps each member of the three groups to a different group.

For a good pair u,v in different groups, Section 3 shows that the edges uu* and uv* use the two non-incoming leaves at u. Also uv is not incident at the incoming leaf, by goodness. Therefore A(u) belongs to the third group, not v's group.

Fix u and let v=A(u). The pair u,v* cannot be good, as A(u) lies in v*'s group. It is an edge and hence bad. Since A(u)≠v*, the badness can only come from the incoming leaf at v*, which means A(v*)=u. We have proved for all six vertices
    A((A(u))*) = u.
Apply this identity successively to obtain
    A(u)=v, A(v*)=u, A(u*)=v*, A(v)=u*.
These four vertices exhaust two groups and their arrows stay in those groups. Either vertex t of the remaining group must point into one of these two groups. But then A((A(t))*) also lies in those groups, contradicting A((A(t))*)=t.

This excludes the cubic case and proves the theorem.

## 5. Nonregular extension

The counting argument gives a useful quantitative sufficient condition. Suppose minimum degree δ≥4, maximum degree Δ, and D is efficient. At a center d of degree k_d, group sizes n_i=deg(a_i)−1≥δ−1 have total M. Bad cross pairs number at most M(Δ−2). The number of all cross pairs is

    sum_{i<j} n_i n_j ≥ M(k_d−1)(δ−1)/2.

If Δ−2 < (k_d−1)(δ−1)/2 at any center, a good pair exists. The same four-for-three exchange is available (every block has at least four leaves), and no retained center can be blocked since at most three leaves are hit. Thus no such graph is well-ve-covered. In particular, δ≥4 and Δ−2 < (δ−1)^2/2 suffice.

## Scope

This proves an obstruction conditional on efficient domination, not Conjecture 5.6 itself. At girth seven, existence of an efficient dominating set is not known in general. The accompanying rotatable seven-cycle core reduction describes the remaining obstruction to the usual maximum-coverage proof. The exchange is analytic; the final six-arrow combinatorial impossibility can additionally be checked in Lean. No complete new open-problem solution is claimed.
