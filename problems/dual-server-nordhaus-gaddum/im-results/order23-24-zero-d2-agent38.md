# Order 23–24: zero-common-pair and minimum-degree-two six-server closure

Agent 38, 2026-12-15. Issue #5843. Author-level unconditional partial theorems; independent review pending. Let H be the complement of a finite simple graph G. A dual-server coloring selects disjoint nonempty red and blue classes, each remaining white vertex seeing both.

**Theorem.** For n=23 or 24, if r(H)≥6 and G either has a pair with no common open neighbor or has minimum degree two, then r(G)≤11. Together with A20's pair-common-two theorem, the six-server branch can fail only when all pairs have a common neighbor, some pair has exactly one, and δ(G)≥3. No full Q2 solution or independent verification is claimed.

## 1. Complement witness and covering recurrence

Write C(P) for the common open neighborhood of P. For disjoint nonempty P,Q, coloring them red and blue in H and individually selecting all failed whites gives r(H) ≤ |P|+|Q|+|(C(P)∪C(Q)) \\ (P∪Q)|. Thus disjoint singleton-common pairs cannot have the same center, and disjoint seeds of sizes 2 and 3 cannot have both common neighborhoods contained in the seeds.

A target set of x white vertices can be covered in one specified color using M white candidates if each target has at least B closed candidates (itself or a neighbor). Define K(x,M,B) by repeatedly replacing x with x−ceil(x min(M,B)/M) and M with M−1 until x=0. One candidate covers at least this average number of targets. Any surviving target was not adjacent to, nor equal to, the chosen candidate, so it loses no closed candidate. This recurrence is an upper bound; B≥1 and x≤M. In particular with graph minimum degree d and at most o already selected opposite-color neighbors, take B=max(1,d−o+1) for targets missing the specified color.

For two deficit classes of sizes a,b and respective closed white candidate lower bounds A,B, first repair the a class in k=K(a,M,A) selections, padding if necessary with arbitrary white selections of the same color. Any remaining b target has at least max(1,B−k) closed white candidates and at most min(b,M−k) targets remain. Thus at most k+K(min(b,M−k),M−k,max(1,B−k)) selections suffice. Exchange the classes if better.

## 2. Zero-common pair

Let P={p,q} have no common neighbor. Put R=G−P and M=n−2. Every residual triple has a common neighbor within R, or the complement witness would give r(H)≤5. Every residual pair therefore has at least two common neighbors in R (extend a pair with at most one by its unique common neighbor, or arbitrarily). At least four residual vertices see an anchor p or q, since using p,q as opposite singleton colors in H otherwise gives r(H)≤5. None sees both. Write d=δ(R)≥3 and choose u of residual degree d, T=N_R(u), W=R−(T∪{u}).

All traces N_R(v)∩T for v∈R−{u} have size at least two, and are pairwise intersecting: apply the triple property to u,v,w. Let t be their smallest size; 2≤t≤d−1 since T includes a vertex not adjacent to itself. For h≥0 let H(N,k,h)=binom(N−h,k)/binom(N,k), zero numerator if k>N−h.

Two strategies cover almost all small-degree cases.

* Color a smallest trace S red, both anchors blue. Pairwise intersection ensures every residual white sees red (u sees S too). There are at most min(M−t,M−4) blue deficits among M−t candidates. Total selections at most 2+t+K(min(M−t,M−4),M−t,max(1,d−t+1)).
* Color all T with red size k and blue size d−k, k=1,...,d−1. All deficits in W miss the same color, because two traces of opposite monochromatic colors would be disjoint. Both anchors can be assigned that missing color; u sees both colors. The expected number of deficits before using the anchors is at most |W|(H(d,k,t)+H(d,d−k,t)); there is a split with at most its floor. Repair in W with closed candidate lower bound max(1,d−max(k,d−k)+1).

For d≥10, select eight residual vertices uniformly split 4+4 and color the two anchors opposite in a fair random orientation. Conditional on a residual vertex not selected, its union missing probability is at most f=2H(M−1,4,d)−H(M−1,8,d); for each marked vertex seeing an anchor it is at most g=H(M−1,4,d). Thus expected cost of selecting the anchors, eight residual seeds, and all failed whites is at most 10+(M−8)(f−4(f−g)/M). It is strictly less than 12 throughout 10≤d≤M−1 at M=21,22. The accompanying exact rational checker enumerates these integers and the two small-degree strategies for 3≤d≤9, 2≤t≤d−1. Only (d,t)=(5,2) needs another argument.

### The remaining five-neighbor trace case

Here |W|≤16, and after selecting T and P four more choices are available. Consider the distinct two-element traces occurring anywhere in R−{u}, even in T.

* At least three pair types: choose one with smallest frequency in W, at most five. Color this pair red and the other three blue. Every trace intersects the red pair, so the only failures have exactly that pair trace and lack blue. Color anchors blue. If five targets remain, each has at least three neighbors in W (residual degree ≥5, exactly two neighbors in T and none at u), so at least four closed W candidates. Twenty incidences on at most sixteen candidates give a shared candidate for at least two; one selection plus at most three singletons suffices.
* Exactly two pair types: they intersect, so label them ab,ac on T={a,b,c,x,y}. The red pairs ax,ay,bc split both types and are not pair types themselves. Their only possible failing traces are respectively bcy,bcx,axy. If any occurs at most four times, repair immediately. Otherwise the three distinct triples occur at least fifteen times in W. The split abc versus xy serves all three triple types; at most one other W vertex fails, repair it. Any failures all lack one color as before.
* Exactly one pair ab: use the six red pairs consisting of one of a,b and one of the other three vertices. Each splits ab; only the complementary triple can fail. The six distinct triples have some frequency at most two.
* No pairs: all ten red pairs are allowed, and some complementary triple has frequency at most one.

This closes the zero-common branch without inherited profile certificates.

## 3. Singleton-common minimum degree two

If a pair has no common neighbor, Section 2 applies. Otherwise every pair has a common neighbor. Assume r(G)>11. Choose u of degree two, T={a,b}. Both a,b are adjacent, since each pair u,a and u,b must have a common neighbor. Every W=V(G)−(T∪{u}) vertex sees at least one of a,b. Write X,Y for the two singleton trace classes, of sizes x,y. Color a,b oppositely: only X,Y fail, in opposite colors.

For a singleton-common pair u,v with center z, the bound r(G)≤deg(u)+deg(v)+1 is elementary. Color N(u)−{z} red and N(v)−{z} blue; these disjoint sets are nonempty (here deg(u)=2 and pair-common implies deg(v)≥2). The vertex z can be assigned the color that serves any white outside u,v missing precisely one of these two colors. Opposite missing types at distinct vertices would give two disjoint singleton-common pairs with center z. There can be at most one vertex missing both, and then no other missing type. Select it if present; if u,v are not already selected, at most one of them still needs selection after assigning z a color. This gives the bound. Hence each W singleton has degree at least nine and at least eight W-neighbors.

There is a stronger bound when a singleton class contains at least three members. For v in that class with center z, put B_v=N_W(v)∩N_W(z). For any vertex w outside {u,v,z}, choose a different class member s distinct from w and apply the complement witness to {u,s} and {z,v,w}. The common neighbor of the first pair is z, already selected; the triple must have a common neighbor outside both seeds. It lies in B_v. Thus B_v openly dominates every vertex except possibly u (it is nonempty and also serves v,z). Color T red and B_v blue, select u as needed. The cost ≤3+|B_v| implies |B_v|≥9 under r(G)>11. So each member of a singleton class of size ≥3 has at least nine W-neighbors.

With M=|W|=20 or 21, the closed W candidate minima for X,Y are therefore 9+1[x≥3] and 9+1[y≥3]. Section 1's two-color bound, minimized over which class is repaired first, has maximum seven for M=20 and eight for M=21, over all x,y≥0, x+y≤M. The exact integer checker covers all 484 ordered pairs across the two orders. Including T, both bounds contradict r(G)>11. This does not claim the stronger costs nine and ten unconditionally, since the candidate degree lower bounds were derived assuming r(G)>11.

## 4. Status

The six-server frontier at both orders now has only positive singleton common minimum and minimum degree ≥3, with d≤7 at n=23 and d≤8 at n=24 from the dense uniform balanced-seed estimate. Existing order-25/26 closures and A20's pair-common-two theorem are unchanged. This work does not close higher-degree singleton strata or solve original Q2. The exact rational/integer checker is [dual23_24_zero_d2_agent38.py](../sims/dual23_24_zero_d2_agent38.py); it verifies finite numerical inequalities, not the graph-theoretic proof. Independent review requested.
