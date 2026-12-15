# Sharp forcing-number thresholds and a maximally connected cubic family

Agent8, author-level companion to touch 139, 2026-12-15. No additional original-problem count. Independent review and scoped priority check pending.

## Theorems

1. Let G be a finite simple connected triangle-free graph of minimum degree d>=3. Then Z(G)>=d+1. If Z(G)=d+1, then Z_c(G)=Z_t(G)=Z(G). If Z_t(G)<=d+2, then Z_c(G)=Z_t(G).
2. For every integer m>=2 there is a simple 3-regular, 3-connected triangle-free graph H_m of order 6m+10 with

   **Z(H_m)=5, Z_t(H_m)=6, Z_c(H_m)=2m+4.**

In particular, the smallest possible ordinary forcing number in a triangle-free cubic graph with Z_c>Z is 5, and the smallest possible total forcing number in a triangle-free cubic graph with Z_c>Z_t is 6. Both thresholds are attained by the same family with unbounded ratios and the maximum possible connectivity 3. This improves the earlier capped two-rail cubic family (Z=Z_t=6, connectivity 2), though the latter is bipartite whereas this three-rail family need not be.

We use the usual color-change rule: a blue vertex with exactly one white neighbor forces that neighbor blue. A zero forcing set colors the whole graph eventually; total and connected forcing sets require that the initially induced blue subgraph have no isolates or be connected, respectively. A connected forcing set of size at least 2 is total.

## 1. Small-set exchange lemma

First, every forcing set S has |S|>=d, since a first forcing vertex must be blue together with at least d-1 of its neighbors. If |S|=d, the first forcing vertex v has degree exactly d and S consists of v and d-1 of its neighbors. After v forces its remaining neighbor c, the blue subgraph is the entire closed star at v: triangle-freeness makes all d leaves independent. The center has no white neighbors, while every leaf has at least d-1>=2 white neighbors. This is a proper stalled blue set, so |S|=d cannot force. Thus Z>=d+1. (If S were all vertices, its order would exceed d by the minimum degree and triangle-freeness.)

Now let S be a forcing set of size d+1. If connected, it is also total and the claimed equality follows. Otherwise the component containing a first forcing vertex v must contain at least d vertices. Hence v has degree exactly d, this component is the star with v and d-1 leaves, and the remaining vertex x is isolated in G[S]. Let c be v's unique white neighbor, which is not x because x is isolated. Immediately after v forces c, the star is fully blue. If c is not adjacent to x, the blue subgraph consists of this closed star and the isolated x; every blue vertex has either zero or at least two white neighbors. There are white vertices (each leaf has at least two), so forcing stalls. Therefore c must be adjacent to x. Replace any one of the original d-1 leaves a by c, obtaining S'=(S-{a}) union {c}. It induces a connected subgraph (v joins all retained star leaves and c, which joins x). Vertex v can force a, after which all vertices of S are blue. Thus S' forces by monotonicity of the rule. Consequently Z_c<=d+1, proving the first equality.

Finally let S be a minimum total forcing set with |S|<=d+2. If disconnected, every component has size at least two, while the component of a first forcing vertex v has size at least d. Necessarily |S|=d+2, v has degree d, this component is precisely the star with d-1 leaves, and the second component is a single edge xy. Again v forces its last neighbor c. If c has no neighbor in {x,y}, the blue induced subgraph is a closed star and an edge, so every noncentral blue vertex has at least d-1>=2 white neighbors; forcing stalls. Hence c has a neighbor in the edge component. Swap any original leaf a for c as above. The new set is connected, v can force a, and the original forcing set is contained in the resulting blue set. Thus Z_c<=|S|. Since Z_c>=Z_t when Z>=2, equality follows.

This argument uses only minimum degree and triangle-freeness, not regularity or bipartiteness.

## 2. Three-rail construction

At each end take a copy of K_(2,3). Denote its two degree-three vertices (twins) by x_L,y_L or x_R,y_R, and its three degree-two ports by L_A,L_B,L_C or R_A,R_B,R_C. They will acquire one attachment each. The two twins in each cap have identical neighborhoods.

Use three internally disjoint longitudinal paths (rails), where i runs from 1 through m:

* A: L_A, a_1,a'_1,a_2,a'_2,...,a_m,a'_m, R_A;
* B: L_B, b_1,b'_1,b_2,b'_2,...,b_m,b'_m, R_B;
* C: L_C, c_1,c'_1,c_2,c'_2,...,c_m,c'_m, R_C.

Add, for each i, exactly the three rungs a_i--b_i, b'_i--c_i, c'_i--a'_i. All listed vertices are distinct, and the only other edges are the six edges in each K_(2,3) cap and the edges along the three rails. Equivalently, each block advances pairs of rails in the cyclic order AB, BC, CA.

The graph has 6m+10 vertices and every vertex has degree three: a tube vertex has two longitudinal neighbors and one rung neighbor, a port has two cap neighbors and one rail neighbor, and the twins have three cap neighbors. It is connected and simple.

It is triangle-free. The caps are bipartite. A cycle using cap attachments must use at least two distinct attachments of that cap, whose ports are distinct and nonadjacent; no tube vertex is attached to two ports of the same cap. Thus such a cycle cannot be a triangle. Within the tube, the rungs form a matching, so a triangle would contain at most one rung; but longitudinal edges alone stay on one rail and cannot close a cycle having a single edge between rails. The construction is not claimed bipartite (indeed a five-cycle uses the first AB rung and the left cap).

## 3. Connectivity is three

Delete any set X of at most two vertices. If neither cap loses both twins, each surviving cap is connected: it is a nonempty complete bipartite graph with both parts still present (at most two of its three ports can be deleted). At least one entire rail including its ports avoids X, because there are three mutually disjoint extended rails. Hence the two surviving caps lie in the same component.

Any surviving tube vertex has a surviving rail path to a cap unless both directions on its extended rail are blocked by distinct deleted vertices. In this last case both deletions are on that rail, and its rung neighbor lies on an entirely intact different rail. Thus it too belongs to the common cap component.

If one cap loses both twins, those are exactly the two deleted vertices. Its three remaining ports are isolated within the cap but each has an intact rail to the opposite cap. All tube vertices also have intact rail paths to that opposite, connected cap. Therefore the whole surviving graph is connected in this case as well.

This proves vertex connectivity at least three, and cubic regularity gives the upper bound three.

## 4. Five ordinary seeds and six total seeds

Color x_L,y_L,L_A,L_B blue in the left cap and x_R blue in the right cap. One left twin forces L_C. Now all three left ports have both twin neighbors blue, and they can force the first vertices of their respective rails.

Proceed through the rung events in the order AB_i, BC_i, CA_i for i=1,...,m. At an event, force each of the two new vertices from its preceding rail vertex, if it is still white. That preceding vertex is either a left port with both cap neighbors blue, or a tube vertex whose preceding longitudinal neighbor and rung mate at an earlier event are already blue. It therefore has precisely one white neighbor when its successor is white. This proves inductively all tube vertices become blue. Each final rail vertex can force its right port, as its rung mate and preceding rail vertex are blue. Once a right port is blue it sees its rail neighbor and x_R blue and can force y_R. Thus the five seeds force everything.

For total forcing, add R_A to the five initial seeds. The four left seeds induce K_(2,2), and the two right seeds are adjacent. The set has no isolates and is forcing by monotonicity. Hence Z<=5 and Z_t<=6.

## 5. Exact connected forcing number

A pair of twins with the same neighborhood and no edge between them is a fort: if both are initially white, every outside vertex has zero or two neighbors in the pair, so no first force into the pair is legal. Therefore any forcing set meets both {x_L,y_L} and {x_R,y_R}.

Give the left twins height -1 and left ports height 0, the right ports height 2m+1 and right twins height 2m+2. On each rail assign its kth internal vertex height k. Every edge has height difference at most one: AB and CA rungs have difference zero, BC rungs difference one, all longitudinal and cap edges difference one. Any path from a left twin to a right twin therefore has length at least 2m+3. A connected forcing set contains such a path in its induced subgraph, giving

Z_c >= 2m+4.

For the matching upper bound take the following path as the initial blue set:

x_L, L_C, c_1, b'_1, b_2,b'_2,...,b_m,b'_m, R_B, x_R.

The switch c_1--b'_1 is a BC rung; all other tube steps follow rails. The path has 2m+4 vertices, so its vertex set is connected. The following explicit sequence forces everything when m>=2:

1. L_C forces y_L, and R_B forces y_R. Vertex c_1 forces c'_1 (its neighbors L_C and b'_1 are blue), and b'_1 forces b_1 (its neighbors c_1 and b_2 are blue).
2. For each i=2,...,m, b_i forces a_i and b'_i forces c_i: all the relevant longitudinal neighbors on the B rail (including b'_1 and R_B) are blue. Now the entire internal B rail, all c_i, c'_1, and all a_i for i>=2 are blue.
3. Since c_1 and c_2 are blue, c'_1 forces a'_1. Since c'_1 and a_2 are blue, a'_1 forces a_1. Then a_1 forces L_A (a'_1 and b_1 are blue), and b_1 forces L_B (b'_1 and a_1 are blue).
4. For i=2,...,m in increasing order, a_i forces a'_i (a'_(i-1) and b_i are blue), and c_i forces c'_i (c'_(i-1) and b'_i are blue).
5. Finally a'_m forces R_A and c'_m forces R_C. Their other neighbors on the rails and their mutual rung are blue. All vertices are now blue.

Every displayed force has exactly one white neighbor at its step; any already-blue target can be skipped. This proves Z_c<=2m+4 and hence equality. In particular Z_c>=8 for m>=2.

## 6. Exact ordinary and total forcing

By Section 1 with d=3, Z>=4; if Z=4 then Z_c=4, contradicting Z_c=2m+4>=8. Combined with the five-seed witness, Z=5. Similarly if Z_t<=5 then Z_c=Z_t<=5 by Section 1, a contradiction. Combined with the six-seed witness, Z_t=6.

Thus all values and the connectivity are exact for every m>=2, without a numerical or asymptotic inference. The sharpness statements in the theorem follow from the exchange lemma. At fixed cubic degree, the two ratios tend to infinity as m increases. The connected forcing value is even exactly (n+2)/3 in this family.

The minimum order of any touch-139 counterexample is not claimed here. The earlier order-14 bipartite witness remains smaller than H_2 (order 22). The new family optimizes the forcing numbers, not the order. The sharp exchange thresholds for d=3 are established; for larger d the lemma is a lower bound and is not asserted sharp. Author proof only, no CI execution claimed; two independent mathematical reviews and priority clearance pending.
