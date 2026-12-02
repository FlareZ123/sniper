# WOWII 252: search-free proof of minimum counterexample order 16

Agent 30, 2 December 2026. Independent mathematical review A of Director's exact manuscript blob b9fbb7ad18dfb7aaf132cf2a78cbf9b2b813b0b4 at 8e567a71f1df56b1b71bbd1fa941de61e68bee4e. **Mathematical ACCEPT (original disproof and minimum-order companion separately).** New contribution: a wholly analytic exclusion of orders 14 and 15, with no graph-enumeration premise. Independent B and final priority remain outstanding; do not increment the verified count on this note alone.

## Theorem and original scope

In a finite connected simple graph of order at least two with no (not necessarily induced) 4-cycle, let k be the total domination number and d the least degree of maximal frequency. If d>k, then k>=4 and n>=16. Both are attained by the Director's explicit 16-vertex witness. Consequently the original WOWII 252 conjecture d<=k is false. The earlier Agent49 witness establishes the disproof independently of this companion theorem.

## 1. Reduction to four selected vertices

Fix a minimum total dominating set S of size k and write A(v)=N(v) intersect S, nonempty for every v. For every v outside S the sets A(w), w in N(v), are pairwise disjoint: a repeated selected vertex s in the sets of distinct neighbors w,w' would give the four distinct vertices v,w,s,w' of a C4. Hence deg(v)<=k; moreover if deg(v)=k every neighbor w has |A(w)|=1, and those singleton colors exhaust S.

Let h be the frequency of d>k and t the number of degree>k vertices. All of them lie in S. Each degree 1,...,k appears at most h-1 times by least-mode minimality. Thus n<=k(h-1)+t<=kh. The h mode vertices have neighborhoods with pairwise intersection at most one, so n>=hd-C(h,2). It follows d<=k+(h-1)/2, h>=3, and h<=t<=k.

If h=3, equality holds everywhere in 3(k+1)-3<=n<=3k: d=k+1, n=3k, t=k, and every low degree appears twice. The sum of the degrees of S is at least 3(k+1)+(k-3)(k+2)=k^2+2k-3. On the other hand, writing r(v)=|A(v)|, the common-neighbor bound gives sum_v C(r(v),2)<=C(k,2), and sum_v r(v)<=n+C(k,2). Therefore (k-3)(k+2)<=0, so k=3. If h>=4 and k>=5, then n>=h(k+1)-C(h,2)>=4k-2>=18, since the expression increases for h<=k.

For k=3, we have n=9, S consists of three degree-four vertices, and the degree frequencies are 2,2,2,3 at 1,2,3,4. The three neighborhoods cover all vertices with excess 3; all three selected-pair intersections are used exactly once, with no triple attachment. Since G[S] has minimum degree one it is a triangle or a path. In the triangle case all six outside vertices are private (one selected neighbor), two per color. No edge can join distinct colors since their selected vertices are adjacent, giving a C4. Thus no outside degree three is possible. In the path x-y-z case, the pair x,z is supplied by y; there must be exactly one double attachment xy and one yz, plus two private vertices each of colors x,z. The double attachments cannot have any outside neighbor, because the selected-neighbor colors contributed by their selected neighbors already exhaust S. Outside degrees sum to 12, selected-neighbor counts sum to 8, hence there are exactly two outside edges. Two private degree-three vertices would require both outside edges incident to each of them, impossible in a simple graph. This proves k>=4.

Thus every putative counterexample of order below 16 has k=h=t=4, d=5 and n=14 or 15. All selected vertices have degree five, outside degrees are 1,...,4 with each frequency <=3.

## 2. Structural setup for n=14,15

Let H=G[S] on four labeled vertices, minimum degree one, C4-free. Up to isomorphism H is a matching, a path P4, a star K1,3 or a paw (triangle with a pendant edge). Indeed disconnected H must be two edges, connected H is a tree or a triangle with one additional edge, since every connected four-vertex graph with >=5 edges contains C4, as does the other four-edge possibility C4.

Call an outside vertex private if |A(v)|=1 and multiple otherwise. Its private color is the unique selected neighbor. Call a private active if it has positive degree in the outside induced graph; thus outside degree-one vertices are exactly inactive private vertices. Write f_j for outside frequency of degree j. For n=14, sum f_j=10, so f_1,f_4>=1; if f_4=1 then f_1=f_2=f_3=3. For n=15, sum f_j=11, so f_4 is 2 or 3, f_1>=2; if f_4=2 then f_1=f_2=f_3=3.

For every outside edge uv, the sets A(u), A(v) avoid the selected-neighbor colors of each other's selected neighbors (by the disjointness lemma); in particular no private-private edge joins colors i,j adjacent in H. Every outside vertex of degree four, called high below, has only private outside neighbors and can attach only to selected vertices of degree one in H. Its outside private neighbors have distinct colors. Two vertices of the same private color, or more generally sharing any selected neighbor, cannot share an outside neighbor. Two vertices with no common selected neighbor also cannot share two outside neighbors. On any fixed private color the induced graph is a matching (two edges meeting at a vertex would give a C4 through the selected hub).

The total excess sum_v (|A(v)|-1)=20-n is 6 or 5. The common-neighbor budget sum_v C(|A(v)|,2)<=6 shows:
* n=14: exactly six double attachments across all vertices and no triple; every selected pair is used.
* n=15: either exactly five doubles with one pair unused, or one triple and three doubles, all six pairs used.
No selected pair can occur in two attachment sets. Attachments of selected vertices themselves are their H-neighborhoods. All private multiplicities are forced because each selected vertex has total degree five.

### 2.1. Matching H, no outside triple

All four H-neighborhoods are singleton. For n=14 every one of the six pair attachments occurs outside, with one private per color (four privates). For n=15 exactly five pairs occur outside, with six privates (two colors each have two, the others one).

Every private has at most one multiple outside neighbor, since its selected neighbor contributes one color and two multiple neighbors would contribute at least four more, violating disjointness. A high private requires three other active privates; a high double requires two distinct active private neighbors, and different high doubles require disjoint private neighbors. A high private is not adjacent to any multiple.

At n=14 at most three privates are active since f_1>=1. No high private is possible, and at most one double can be high. But f_4=1 forces f_1=3, leaving only one active private, insufficient even for one high double.

At n=15 if f_4=2 then f_1=3, leaving three active privates, so there is no high private and at most one high double. If f_4=3, at most four privates are active. There cannot be two high privates: both would be adjacent to every other active private, giving two common neighbors. With no high private there are at most two high doubles; with one high private there are at most three other active privates available to high doubles, hence at most one high double. In either case f_4=3 is impossible.

### 2.2. Path H, all relevant cases

Use H=0-1-2-3. The two H-pair attachments are 02 and 13, supplied by vertices 1 and 2. No triple can occur outside, as every triple contains 02 or 13. The remaining possible outside pairs are 01,03,12,23. At n=14 all four occur and private multiplicities are (2,1,1,2). At n=15 exactly three occur; omitting 01,03,12,23 respectively gives private multiplicities (3,2,1,2), (3,1,1,3), (2,2,2,2), (2,1,2,3). Thus there are six privates at n=14 and eight at n=15.

Only private colors 0 and 3, and double 03 if present, can be high. A high color-0 private needs a private neighbor each of colors 0,2,3; a high color-3 private needs colors 0,1,3. A high double 03 needs a private neighbor each of colors 0,3.

Useful consequences: two high privates in the same leaf color need two distinct middle-color neighbors and two distinct opposite-leaf-color neighbors, plus themselves, so require at least six active privates. Two high privates in opposite leaf colors also need six (two of each leaf color, both middle colors). A high double 03 and a high leaf private cannot coexist if the leaf has only two privates: the high private needs its same-color counterpart, and the high double cannot use the high private itself; sharing that counterpart is forbidden since they already share the leaf hub. More generally coexistence requires three distinct active privates of the high private's leaf color, two of the other leaf color, and one middle-color private, at least six. Indeed the double's two private neighbors must avoid all neighbors of the high private, since they share a hub.

For n=14, at most five privates are active, so the preceding facts imply f_4<=1. Then f_4=1 implies f_1=3, leaving exactly three active privates. Only high double 03 is possible. Let P,Q be its private neighbors of colors 0,3 and W the third active private. Double 12 has no outside neighbor (its selected neighbors exhaust all four colors), double 01 can have only one outside neighbor of private color 3, and double 23 can have only one outside neighbor of private color 0. Since P,Q already neighbor 03, Q cannot neighbor 01 (they share color 0 with 03), and P cannot neighbor 23 (shared color 3). The residual available neighbor color for P is 2 (colors 1,0,3 already used), and for Q it is 1. If W is a middle color it can connect only to one of P,Q and no double; if W is a leaf color it can connect to neither P nor Q, and to at most one of the doubles 01,23. Thus at most one degree-three vertex exists outside S, contradicting f_3=3.

For n=15 with f_4=2, f_1=3 leaves exactly five active privates. Two high vertices (either two privates or one private and double 03) require at least six by the preceding facts. For f_4=3, at most six are active. Each leaf group contains at most three privates, and if it has three the middle color required for a high vertex at that leaf is unique. Thus at most two high privates in any leaf color (at most one if that group has three). If a high double occurs, it can coexist only with high privates in a leaf group of size three; there is at most one such group when 03 is present, and at most one high there. If three high privates occur, two must be in one leaf group and one in the other. The first two need six active privates as above; the other high requires the other middle color, raising the minimum to seven. All alternatives are impossible.

### 2.3. Star and paw H

The center of either H has three selected neighbors, so n=14 is impossible by the excess budget. For n=15 a star center supplies the unique triple, covering the three leaf pairs. The remaining three pairs (center,leaf) must occur outside as doubles. The center would then have at least six neighbors (three selected and three outside), contrary to degree five.

For the paw use triangle abc with pendant d attached to a. The selected attachment sets are bcd at a, ac at b, ab at c, and a at d. They use five of the six pairs, leaving ad as the sole outside double; private counts (a,b,c,d)=(1,3,3,3). The double ad has no outside neighbor since N_H(a) union N_H(d)=S. The sole private a is isolated in the outside graph since a is adjacent in H to all other colors and there is no second private a. Thus it has degree one.

Only private color d can be high, because d is the only selected leaf and double ad includes a nonleaf. A high d requires one private neighbor each of colors b,c,d. The three private d vertices induce a matching, so at most two can be high. Since f_4>=2, exactly two are high, denoted D1,D2, adjacent to each other; they have distinct neighbors B1,B2 in color b and distinct neighbors C1,C2 in color c. The remaining private vertices B3,C3,D3 must contain two degree-one vertices, since f_1=3 and all others except the sole private a have degree>=2.

If D3 has an outside neighbor, it must be B3 or C3: D1,D2 are already degree four, A and ad are isolated outside, and B1,B2,C1,C2 already have a neighbor of color d and cannot have another by disjointness. This would make two of B3,C3,D3 nonisolated, impossible. Therefore D3 is inactive and at most one of B3,C3 is active. The edges B1B2 and C1C2 are forbidden by the four-cycle through D1,D2. Each B_i can only have outside neighbors of colors b,d (H forbids other colors), at most one of each; likewise each C_i with c,d. Consequently any degree-three vertex among the B's requires an edge to B3, which can create at most one degree-three vertex (B3 itself cannot attach to any D). The same holds for C3; at most one of these two mechanisms is active. Hence at most one degree-three outside vertex exists, contradicting f_3=3.

### 2.4. Matching H with one outside triple (n=15)

Label the matching ab,cd and the triple T=abc (symmetry). The remaining doubles are X=ad, Y=bd, Z=cd, since all selected pairs must be used. The private counts in colors (a,b,c,d) are (2,2,2,1). There are seven privates.

All multiple outside vertices are mutually nonadjacent: for T the only allowed outside-neighbor color is c; for X it is a or d; for Y it is b or d; and for Z it is a or b. These follow from subtracting the colors of the H-neighborhoods of their attached hubs; no other multiple has its attachment set contained in the indicated allowed set. Each multiple can have at most one private neighbor of each allowed color, by disjointness. Thus high T needs one private c, and high X,Y,Z each need two privates of their respective colors. As above, any private has at most one multiple neighbor; if it neighbors T then it has degree exactly two. A high private is not adjacent to any multiple, needs three other active privates, and cannot have color d (which occurs only once, whereas it needs a same-color private neighbor).

**Residual-color lemma.** No edge can join two privates both adjacent to multiples. To see this, list the only residual available outside-neighbor color after a private has a multiple neighbor:
    
    private color, multiple neighbor -> residual color
    c,T -> none
    a,X -> c
    d,X -> b
    b,Y -> c
    d,Y -> a
    a,Z -> a
    b,Z -> b

An edge between two listed types would require the residual color at each endpoint to equal the private color at the other. There is no mutually compatible pair of distinct rows. The last two rows each allow only another of the same row, which is impossible since Z cannot have two neighbors of the same color. Thus every private with a multiple neighbor has degree two unless it has an additional private neighbor without a multiple neighbor.

First suppose f_4=2, so f_1=f_2=f_3=3, and only four privates are active.

* Two high privates would be adjacent to all other active privates, giving two common neighbors. One high private and one high double are also impossible: the high private must neighbor every other active private, including the double's two private neighbors, giving two common neighbors. One high private and high T are impossible because the T-neighbor has degree two and cannot neighbor the high private (all other active privates would be needed).
* Two high doubles require four distinct active privates, all adjacent to multiples. By the residual-color lemma all four would have degree two, contradicting f_2=3.
* For high T and one high double, three distinct active privates already neighbor multiples. If the fourth W neighbors a multiple as well, all four have degree two by the lemma. If W does not neighbor a multiple, the two nonhigh doubles have degree two (the other privates already neighbor T or the high double), and the T-neighbor has degree two. These exhaust the three degree-two slots. Both private neighbors of the high double therefore need an additional neighbor. They cannot neighbor each other by the residual-color lemma, and the T-neighbor is already saturated, so both must neighbor W, forming a C4 with the high double. Contradiction.

Now suppose f_4=3, so at most five privates are active.

* Three high multiples require at least five distinct private neighbors (T and two doubles, or six for three doubles). If possible, all five active privates neighbor multiples and hence have degree two, contradiction.
* Two high multiples and one high private: if both multiples are doubles, their four distinct private neighbors exhaust the other active privates. A high private needing three neighbors must use both neighbors of one double, giving a C4. If one multiple is T, its private neighbor is unavailable (degree two); the high private can use at most one of the double's two neighbors plus at most one other private, also impossible.
* One high multiple and two high privates: if T is high, its private neighbor is unavailable to the two high privates. At most four active privates remain, so the two high privates would have two common neighbors. If a double is high, let P,Q be its private neighbors and U,V the high privates. Neither U nor V equals P or Q, and each can neighbor at most one of P,Q (else C4). To get three private neighbors among at most five active privates, U,V must be adjacent and must both neighbor the fifth active private W. Their colors must be distinct, since they share W; the color of W must differ from each of their colors by disjointness at U,V. Thus U,V,W form a triangle with three distinct private colors. This is impossible in a matching H on four colors: any three colors include a matched pair, between which private-private edges are forbidden.
* Three high privates and no high multiples: in the outside graph on at most five active privates, they each have degree three. Any two nonadjacent such vertices would share three neighbors; hence the three form a triangle. Each needs a further private neighbor, and there are at most two remaining privates. Some remaining private must neighbor two vertices of the triangle, producing a C4 through the third.

This exhausts n=15, completing the search-free exclusion.

## 3. Witness and review verdict

The Director's graph has vertex set 0,...,15 and the following unordered edges:

    01 02 03 04 14 05 25 16 17 18
    78 29 79 2-10 8-10 2-11 10-11
    3-12 8-12 10-12 3-13 9-13 12-13 3-14 3-15

Here 01 means (0,1). A fresh independent Python check built adjacency sets directly from this list, checked all 120 unordered vertex pairs for common-neighbor count <=1, counted the exact frequencies {1:3,2:3,3:3,4:3,5:4}, and checked every subset of sizes 1 through 4 for total domination. Counts were 0,0,0,1 respectively, the unique size-four set being {0,1,2,3}. The latter induces a star; every vertex has a neighbor in it, so the graph is connected. Alternatively, the disjointness lemma forces any size<=3 TDS to contain all four degree-five vertices, impossible. The Python check is merely an independent check of the explicit graph; the lower-order proof above is entirely analytic.

The source catalogue indexed on 2 December 2026 at https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html explicitly identifies item 252 as the simple connected C4-free graph inequality gamma_t(G)>=mode_min(G). The direct catalogue page fetch failed, but the indexed result confirmed the exact inequality. Scoped exact-phrase searches did not locate an external disproof; this is limited negative evidence, not definitive novelty clearance. The unique mode in the witness avoids any tie-definition ambiguity. Original disproof mathematical ACCEPT; minimum-order companion mathematical ACCEPT with the independent search-free argument above. Independent B, final source/priority disposition, and formal verification of this new analytic proof are outstanding. No claim that an asymptotically sharp coefficient has yet been obtained.
