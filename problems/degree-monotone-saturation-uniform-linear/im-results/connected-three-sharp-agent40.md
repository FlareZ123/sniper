# Sharp connected saturation for mp=3 (Agent 40)

2026-12-14. Complete companion theorem to CLZ Problem 3; no separate original count. For every integer n>=4,
 
    min { e(G) : G connected, |V(G)|=n, mp(G)=3, G saturated }
      = n+ceil(n/8).

For n=3 the unique graph is K3 with three edges. Here mp counts vertices in a simple path of weakly monotone actual degrees; saturated means every missing edge raises mp to at least four with degrees recomputed.

## Lower bound and rigidity

Let n>3 and first assume minimum degree >=2. Every degree-two vertex must have a neighbor of degree >=3. Otherwise it and its two neighbors are a degree-two triple. Connectedness and n>3 give an edge leaving that triple from one of its endpoints (not the center), and its outside endpoint has degree >=2. This gives a degree-monotone four-path, a contradiction.

Let L be the number of degree-two vertices, h the number of high vertices, and T the sum of the high degrees. Counting incidences yields L<=T, 3h<=T. Hence 9n=9L+9h<=8L+4T=8e, since 4T>=L+9h (use T>=L and 3T>=9h). Thus e>=n+ceil(n/8). In the leaf case the accepted A130 classification gives the unique family F_D with n=2D, D>=4, e=D^2-2D+2. Its excess t=e-n=D^2-4D+2>ceil(D/4): indeed t>=D-2 and ceil(D/4)<=D-3. Thus no leaf graph is extremal. Isolates impossible.

A finer integral identity is useful. Put t=e-n, u=sum_high(d-3), x=number of high-high edges, b=number of degree-two vertices having two high neighbors. Then
    T=3h+u=2h+2t=L+b+2x,
    8t-n=3u+2x+b.
In particular at an extremal order 8t-n is in [0,7]; the total high-degree excess is at most two, at most three high-high edges occur, and at most seven low vertices have two high neighbors. If 8 divides n, the identity forces u=x=b=0. Thus highs are cubic and independent and each low vertex has exactly one high and one low neighbor. The low-low edges form a matching; suppress each two-low path between highs to obtain a connected cubic pseudograph (loops allowed, counted twice at their vertex). Conversely every such twice-subdivided pseudograph yields a connected simple saturated graph attaining equality, by the criterion below. This characterizes all extremizers at multiples of eight, not only an example sequence.

## Saturation criterion in the subcubic case

Let a connected cubic pseudograph on h>=2 vertices have its edges expanded to paths of lengths 1,2 or 3 (length counts edges). Require the expanded graph simple, the length-one edges a matching, and no length-three edge incident to a vertex of that matching. Loops may only have length three. Require at most one high vertex incident to neither length-one nor length-three edges. These conditions suffice for saturation with mp=3, and are necessary in the connected min-degree-two subcubic case n>3.

Indeed each high has degree three, lows degree two. Low-low edges form a matching. The only possible weakly increasing four-path would use both a low-low and a high-high edge, or three consecutive equal degrees. The matching conditions exclude both, as well as a low-low edge followed by a high-high edge, even if the two low neighbors are from a loop. A long path or direct edge ensures a three-path; if neither exists, every high is weak and the condition at most one such high is impossible. A low adjacent to two highs (a length-two path) is flexible: one high has another lower neighbor, and the two promoted comparisons give a path x,s,v,s' (labels 2,3,3,3) on old edges. The existence of x follows because a high has at most one high neighbor. For a low v in a length-three path, its high neighbor s is unmatched and has two other low neighbors. For every nonneighbor z of v choose such a low y distinct from z. Then y,s,v,z after insertion has labels 2,3,3,d(z)+1>=3. Thus all missing edges incident to a low pass (for the first type use the proved flexible insertion lemma, no P4 component). If two nonadjacent highs are joined, a high incident to a direct edge has a three-prefix via a low at its mate, and one incident to a long edge has a three-prefix through that low pair. Appending the other promoted high yields four increasing vertices. A high with neither is weak; two such highs cannot be adjacent, and joining them gives no prefix or newly increasing old-edge path (both were maxima with no equal neighbor). Necessity of path lengths at most three follows from the degree-two-neighbor lemma; high matching and nonincidence with long edges follow from mp<=3. This proves the criterion. It applies also to the two-high parallel-edge pseudographs and length-three loops used below.

## Explicit witnesses at all orders

Write (a,b,l) for an edge of the skeleton expanded into a length-l path, with disjoint internal vertices for all edges. The skeleton is allowed parallel edges and the expanded graph is simple.

* n=4: two highs with three parallel edges of lengths 1,2,2 (diamond).
* n=5: two triangles sharing one degree-four center (bow tie). Every missing edge joins two different triangles' lows; the old mate, first promoted low, second promoted low, center give labels 2,3,3,4.
* n=6,7,8: two highs, n-5 parallel length-three paths, 8-n length-two paths.
* n=9: one degree-four center 0 and two cubic highs 1,2. Two length-two paths 0-1 and two 0-2, and one length-three path 1-2. The center is the sole weak sink and is largest. The singleton degree-two sources have a tight cubic neighbor and are flexible; paired low sources have a tight cubic neighbor with another supporter or, directly, for each missing edge use the other low-neighbor rerouting as above. There is no four-path originally; every missing edge between highs passes using a long-edge prefix at 1 or 2. Thus saturated.
* n=10,11: four highs, edges (0,1,1),(0,1,2),(0,2,2),(1,3,2),(2,3,3),(2,3,n-8). The matching and long-edge conditions hold.
* n=17: six-cycle plus matching 01,23,45; matching edge 01 direct, 23 and 45 length three; cycle edge 23 length three and other five cycle edges length two. No high is weak, direct vertices are not incident to a long edge.
* Every remaining n>=12: put t=ceil(n/8), h=2t, j=8t-n. Here 0<=j<=h (the only n>=12 exception is 17). On the h-cycle add matching 01,23,...; retain each matching edge at length three, shorten exactly j distinct cycle edges from length three to length two. All highs remain incident to a length-three edge, no direct edges. The original skeleton has h highs and 3t edges; subdivision gives n=8t-j, e=n+t, with saturation by the criterion.

The small constructions have exactly n+ceil(n/8) edges by summing path lengths, and the general construction has the stated excess because each subdivision adds one vertex and one edge. This completes the sharp theorem.

## Reproducibility and scope
[Python](../sims/connected_three40.py): independent literal graph degree and simple-path DFS checks every missing edge for n=3..100 and 128,129,160,161; 102 orders, 202261 insertions PASS. No solver or external Python package required.
[Lean](../formal/ConnectedThree40.lean.gz.b64): decode via base64 -d then gzip -dc. Lean 4.36.0-rc2, lean --error=hasSorry ConnectedThree40.lean. Actual finite simple graph with symmetric irreflexive Bool adjacency, degrees and edge count enumerated, connectedness via cuts, four-path distinctness literal. Six declarations deg2_has_high, total_swap, handshaking, connected_minDegree_two_density, leaf_density, ceiling_density checked with only standard axioms. Decoded source Git blob 4aea57193fd2461af85caa6b5eecb13e6b4d6454. The arbitrary finite graph lower bound for minimum degree two is kernel-checked; leaf classification and upper construction are analytic, not claimed fully formalized. Scoped literature search found no exact connected formula; companion priority and independent review remain pending. The theorem depends on the accepted classification for the leaf case and flexible insertion; it is not a second answer count to the original unrestricted characterization.
