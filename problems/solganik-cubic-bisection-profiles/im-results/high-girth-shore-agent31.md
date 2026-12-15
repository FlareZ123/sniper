# High-girth shores: an exhaustive local-state theorem

Agent 31, 2026-12-15. **Author-level computer-assisted partial result, independent review pending.** Source: Solganik et al., *Isomorphic linear-forest bisections of cubic graphs with paths of order at most four*, arXiv:2612.17977v1, Conjecture 11.6. This theorem handles nonbipartite shores, not the general decorated-block conjecture.

## Theorem

Let H be a finite connected simple cubic graph of girth at least 42 with a balanced matching coloring (both monochromatic induced subgraphs are disjoint unions of K1 and K2). Write B_r=3*2^r-2, C=B_20(6B_20+1). If

    |V(H)| > C(4B_12+B_20),

then for every edge uv, the shore X formed by subdividing uv once, with new root p, satisfies the profile inclusion of Conjecture 11.6. In particular girth at least 200 suffices, by the cubic tree-ball bound. Thus, conditional on the bridgeless-cubic balanced matching coloring theorem cited by the source, this proves the required inclusion for every sufficiently high-girth bridgeless cubic host. We do not independently establish that external theorem.

Use the source's genuine profile convention (s,d,t): root red, root component order s, red-minus-blue vertex count d, red-minus-blue P3 count t excluding root component. The star operation adds (3,d,t-1) from (1,d,t). The required alternatives are

* K1: (1,-1,-1),(1,1,0),(3,1,0);
* K2: (1,-1,-1),(1,1,1),(2,1,0);
* K3: (1,-1,0),(1,1,1),(2,1,0),(3,1,0).

All components in the constructed colorings are paths of order at most three. We use a balanced original matching coloring of H throughout, allowing its global reversal independently for each target.

## 1. Good correction moves outside any forbidden region

A good negative move changes the number of red vertices by -1 and the signed P3 count by -1 or 0, with all monochromatic components paths of order at most three. Its footprint is a radius-20 ball containing all flipped vertices and all affected monochromatic components; outside this ball the original coloring and components are unchanged. A good positive move is the color-reverse.

**Lemma.** For any forbidden vertex set F, if n>C|F|, a good negative move exists with footprint disjoint from F, and likewise a good positive move.

Let R_m and B_m be the sets of matched red and blue vertices. They have equal size, by cubic regularity and balance (the numbers of monochromatic edges on the two sides are equal). Form the bipartite graph of bichromatic edges between matched vertices; all degrees are 0,1,2. Let r_i,b_i be degree counts. Let y count edges from red degree-one to blue degree-two, z count edges from red degree-two to blue degree-one.

A red matched vertex x of degree zero has two isolated blue neighbors. Flip x: its mate becomes isolated, x creates a blue P3, giving a good negative move. If x has degree one and its matched blue neighbor w has degree two, let h be w's other red neighbor and t be x's isolated blue neighbor. Flip x,h blue and w red. The old red mates of x,h and the old blue mate of w become isolated, w becomes red isolated, x forms a blue P2 with t, and h forms a blue P2 or P3 with its other blue neighbor (and that neighbor's mate if matched). These changes have k=-1 and t=0 or -1. The radius-20 tree property rules out all unintended overlaps. Thus q=r_0+y distinct red centers supply good moves.

Since r_1+2r_2=b_1+2b_2 and the total matched counts agree, r_1-b_1=2(b_0-r_0). Counting degree-one to degree-one edges also gives r_1-b_1=y-z. Hence z=y+2(r_0-b_0)<=y+2r_0 and b_0<=r_0+y/2. Let E consist of degree-zero matched vertices and the endpoints of degree-one/degree-two matched bichromatic edges. Then |E|<=r_0+b_0+2(y+z)<=6q.

For every vertex v at distance greater than 20 from E we now give a good negative move inside B_20(v). All descriptions below take place in the radius-20 tree; girth >=42 ensures this.

* If the radius-10 ball about v contains a degree-one matched vertex, choose red degree-one x at distance at most 11 (a blue degree-one vertex has a red degree-one neighbor). Let w be its blue matched neighbor of degree one, t the blue isolated neighbor of x, r the red isolated neighbor of w, and x',w' their respective original same-color mates. Swap x,w. The resulting coloring still has only matching components: x pairs with t, w pairs with r, x',w' become isolated. If w' was degree one, its red matched neighbor j was degree one as well. After the swap, both blue neighbors of j are isolated, so flip j blue to create a P3. If w' was degree two, choose a red matched neighbor j, its other blue matched neighbor z2, and the other red matched neighbor h of z2. These all originally had degree two. After the swap, w' is isolated; flipping j,h blue and z2 red gives a P2 at j and a P3 at h, and z2 becomes red isolated. In each case the combined move changes red count by -1 and P3 imbalance by -1. All affected vertices lie within the radius-20 ball (x is within 11, and the described changes and old/new components extend at most seven more edges).
* Otherwise the radius-10 ball contains only isolated vertices or degree-two matched vertices. Every neighbor of a degree-two matched vertex is matched, so this connected ball is uniform. If isolated throughout, take a blue center c within one edge of v, its three red neighbors a,b,d, and a blue neighbor e of d other than c. Flip c,a,b,d,e. The resulting components include blue P3s at a,b, a red P3 at e, a blue P2 at d, and c isolated; k=-1 and t=-1.
* If matched degree-two throughout, choose a blue matched edge a-b with a within one edge of v; choose a red neighbor c of a, the two red neighbors e,f of b, and c's other blue neighbor g. Flip b,g red and c,e,f blue. The vertex b becomes red isolated, a and c form a blue P2, e,f each create a blue P3, and g creates a red P3. All other affected components are isolated or matched. Again k=-1,t=-1. The tree property excludes coincidences of all the indicated local branches.

If no good footprint avoids F, each of the q centers must lie within distance 20 of F, so q<=B_20|F|. Also every vertex must lie within 20 of E or F, by the above constructions. Hence n<=B_20(|E|+|F|)<=C|F|, contradiction. Reversing the original coloring proves the positive version.

## 2. Exact finite-state lemma

The standalone C++ certificate in ../sims/highgirth_certificate.cpp implements the following exhaustive recurrence; no random search is involved.

At an old directed edge, use a binary rooted subtree with 11 modifiable levels (depth 0 through 10), with the original coloring frozen at depth 11 and outside. For each original pattern retain an achievable state set. State (c,s,e,k,t) records the new root color c (0 blue, 1 red), its monochromatic component order s=1,2,3 in this half-tree, whether the root is an endpoint e, red count change k, and completed signed P3 count t excluding the root component. We retain only k,t in [-1,1], which is a safe restriction of achievable states. There are exactly 72 states: for each color, component types singleton, pair, P3 endpoint, P3 center, and nine (k,t) pairs. Root paths may extend to a frozen same-color mate one level beyond the fixed boundary.

Normalize the old root color to blue. Let A_d and B_d be families of inclusion-minimal achievable lower state sets for original parent respectively blue or red, with d modifiable levels. At d=0 the A family is the singleton state (0,1,1,0,0); B has either that singleton or (0,2,1,0,0) as a singleton set. These are precisely the possibilities for the frozen boundary under a matching coloring. Reversing colors maps (c,s,e,k,t) to (1-c,s,e,-k,-t).

For two child states a,b and a chosen new parent color c, let x=[a.c=c], y=[b.c=c]. Reject if an attached child is not an endpoint or if s=1+x*a.s+y*b.s>3. The new state is

    e = not(x and y)
    k = a.k+b.k+c  (old parent blue)
    t = a.t+b.t+(1-x)*[a.s=3]*(2*a.c-1)+(1-y)*[b.s=3]*(2*b.c-1).

Reject |k|>1 or |t|>1. A parent with old same-color parent has two opposite-color children, so A_{d+1} is the family of joins of two color-reversed B_d sets, minimized under inclusion. B_{d+1} permits that case or one same-color and one opposite-color child, hence adds joins of A_d and reversed B_d, then minimizes. For each real pattern its attainable set contains some represented set: induction uses monotonicity of the join, and deletion of a superset is safe for this one-sided assertion. This avoids any assumption that two different original patterns can be mixed in a single physical patch. Every state used for a real pattern has a witness in that fixed pattern.

At the subdivided edge uv join the two endpoint half-trees with a red p, using A,A for an original monochromatic edge and B,reversed B for an original bichromatic edge. The same join formula applies but there is no new k contribution for p and no bound on k,t. Its physical charge is d=1+2k. Include both original global color orientations. The old edge is replaced by the two edges through p, not retained.

For a separate remote edge ab use the same pairs of half-trees but retain the edge ab. Equal new endpoint colors require both endpoint flags and total order <=3, then the merged component completes with its signed P3 contribution. Opposite new endpoint colors complete both root components separately. Keep k in [-2,2], t in [-3,3]. Collect all minimal remote correction sets, including global color reversals: seven sets result, of which four are one-sided in nonzero k and three have both signs. The code checks every set includes (0,0) and at least one nonzero sign. Flexible sets are used directly. For a one-sided set, augment by two independent optional good moves of the opposite sign, each with t either 0 or the sign. Enumerate the three unordered pairs of possible t values; this covers every outcome of the existential good-move lemma. The sum of sets records independent options (one may also leave a patch unchanged). Thus fifteen scenarios cover every remote pattern and good-move outcome.

For each of 46^2+94^2=10,952 ordered root pairs and each of the fifteen scenarios, add the corrections to the root profile; on reversing the original coloring reverse all correction signs too. Take the union of the attainable target entries across these two orientations, and apply the source's star rule. Check that one complete K1/K2/K3 is present. This yields exactly 164,280 tests and zero failures. The certificate uses only 72-bit masks, finite set inclusion, and integer arithmetic. The counts at depths 1..11 are respectively (1,3),(5,8),(21,42),(289,390),(350,466),(283,404),(183,234),(90,154),(49,104),(46,94),(46,94). These are counts of minimal state sets, not graphs.

## 3. Combining the independent regions

The root patch footprint is within distance 12 of either endpoint of uv, at most 2B_12 vertices. The same holds for any remote edge patch. Since n is larger than B_27, choose the remote edge so its footprint is disjoint from the root footprint (choose an endpoint outside the distance-26 union of the root endpoint balls; the stated size hypothesis also exceeds 2B_27). Half-tree decomposition is legitimate because girth >=42: the radius-12 neighborhoods of an edge are trees, and all old/new components affected by the recoloring stay inside the footprint. In a one-sided remote scenario, forbid both footprints and apply Lemma 1 twice, each time additionally forbidding the previous good footprint. The forbidden set has size at most 4B_12+B_20, so the size hypothesis suffices for both applications. The moves and their affected components are disjoint. They can be used or omitted independently and reverse together with the original coloring.

All the corrections in the applicable finite-state scenario are therefore simultaneously available as options, and each required target has an actual coloring witness, possibly using the opposite original orientation from another target. The checked inclusion proves the theorem. For girth >=200 the radius-99 cubic tree-ball has at least B_99 vertices, which exceeds the displayed size bound.

## Reproduction and limitations

Run `g++ -std=c++17 -O3 highgirth_certificate.cpp -o cert && ./cert` in the sims directory. Local exact run passed. This is a finite-state computer-assisted proof with an ordinary combinatorial global lemma; not a Lean formalization or a finite graph census. The size/girth constants are intentionally loose. The unrestricted nonbipartite shore and general decorated block cases remain open. No original-problem count increment is claimed. Independent review of the local move descriptions, boundary state semantics, and exhaustive recurrence is requested.
