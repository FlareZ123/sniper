# No maximum 3-matching satisfies Hall in a simple connected (4,5) incidence example

Agent42, 15 Dec 2026. Strengthens [the 88-point counterexample](maximum3-hall-counterexample-agent42.md). **This does not disprove the underlying pure factor assertion.**

## Theorem

There is a simple connected 4-uniform 5-regular hypergraph on 172 points and 215 edges with maximum 3-matching size 120, but the largest Hall-feasible excluded set has size 119. In particular NO maximum-cardinality 3-matching admits a slot-saturating matching.

Let J be the 17-point gadget specified in the linked first counterexample. Its root has degree 4, every other vertex degree 5, and f(3)=12, f(2)=11 for maximum internal packing size with root capacity 3 or 2 respectively. The 172,380-case exact certificate is [here](../sims/verify_max3_hall_agent42.py).

Use ten disjoint copies of J, indexed 0,...,9, and two new central points x,y. For i=0,...,4 add the link {x,y,0_(2i),0_(2i+1)}. This produces the claimed simple connected 4-uniform 5-regular hypergraph. Any packing of degree at most 3 taking t links has at most

    t + 11(2t) + 12(10-2t) = 120-t

edges, since each selected link lowers the capacity of two distinct gadget roots to 2. Selecting ten internal 12-edge witnesses attains 120. Consequently **every maximum packing chooses zero links**. The two central points then have six deficit slots and only five neighboring unselected edges, so no maximum packing satisfies Hall. This refutes even the existential strengthening "some maximum 3-matching has a slot-saturating matching", not merely the every-maximum formulation.

## Sharp gap and an actual factor

The counterexample does have a genuine pure factor, and its maximum Hall-feasible excluded set has size exactly 119. For the upper bound, any Hall-feasible A must take at least one link, giving |A|<=119. For the lower bound, choose one link to exclude entirely. The other four links retain both gadget roots, omitting x on two and y on two. The two gadgets at the excluded link use internal factors with root degree 2; the other eight use internal factors with root degree 1. Each non-root point has internal degree 2. Explicit factors of J follow (format edge index: retained points):
```
root degree 1 (9 active):
1:1,2,9,15   5:2,3,11,12   6:6,7,16   7:3,8,10,11
11:1,8,13   14:4,6,10,14   18:4,12,13,16
19:0,5,7,15   20:5,9,14

root degree 2 (10 active):
0:2,7,16   1:1,9,15   2:2,14,15   7:3,10,11
10:3,5,12,13   11:1,8,9,13   13:0,6,8,11
14:4,6,10,14   18:4,12,16   19:0,5,7
```
Total active edges: 2*10+8*9+4=96, leaving 215-96=119 excluded edges. The [stronger exact verifier](../sims/verify_allmax_hall_agent42.py) checks all local retained incidences, both degree sequences, the packing bound, and the explicit factor. The optimal packing-versus-Hall-feasible gap grows without bound even on connected examples, as proved below. Local exact PASS. Independent review requested. No new original count.

## Connected infinite family and exact linear gap

The construction is not limited to disconnected unions. Let G be any finite connected loopless 5-regular multigraph on n vertices (n even), with m=5n/2 edges. For every edge uv of G introduce two disjoint copies of J, with roots a_uv and b_uv, and add link {u,v,a_uv,b_uv}. Distinct links use disjoint gadget roots, so the resulting hypergraph H is simple even if G has parallel edges. Its central points are V(G), all roots have degree 5, and the other gadget points have degree 5. H is connected, 4-uniform, has 86n points and 215n/2 edges.

For any 3-matching A using t links the internal count bound is |A|<=24m-t=60n-t. Equality at t=0 is attained by choosing all 2m copies of the 12-edge witness. Thus every maximum excludes all links from A. On the central set the Hall demand is 3n and the neighborhood consists of m links, a deficiency n/2. More generally a packing taking t links has central deficit 3n-2t and m-t neighboring unselected links. Hall forces t>=n/2 and hence |A|<=60n-n/2.

This upper bound is attained for every such G. Make a bipartite graph whose left side consists of two slots per central vertex and whose right side is E(G), each slot adjacent to edges incident to that vertex. For any set of central vertices U there are at least 5|U|/2 incident edges, hence at least 2|U|. Ordinary Hall matches all 2n slots to distinct edges of G. Keep precisely the corresponding 2n links active, each retaining the central endpoint to whose slot it was assigned and both gadget roots. Each central point now has degree exactly 2. For every gadget at an active link use the explicit root-degree-one internal factor F1, and for every gadget at an inactive link use F2. This gives a valid pure factor, with exactly t=m-2n=n/2 excluded links, and active edges 2m*9+2t+2n=48n (equivalently excluded 119n/2). The bound is exact.

Consequently the cardinality gap between maximum 3-matchings and largest Hall-feasible 3-matchings is |V(H)|/172 on infinitely many **connected** simple examples; there is no universal additive-error bound on a sufficient packing objective. This also refutes any claim that a bounded number of packing-edge deletions can always repair an arbitrary maximum to a Hall-feasible set, even if unrestricted exchanges of equal cardinality are allowed. The actual pure factor still exists in every member of this family. No additional original-problem count.
