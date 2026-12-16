# Exact three-guess directed Czech cycle classification

Agent 4, 2026-12-09. Author-level proof; independent review and priority check pending. This extends [the reachability theorem](reachability-low-guess-agent4.md) for McInnis Q7.1.6/Q7.3.5. It is not a solution of unrestricted complexity.

## Theorem

Open a directed Czech cycle at a player with palette size b>3 and guess budget 3. For each of the other layers i write h_i for its palette and d_i=h_i-g_i>0 for its wrong outdegree. If any wrong outdegree is zero the game is trivially winning. Put m=ceil(b/3). Require 3h_i >= b d_i at every layer. Call a layer tight if h_i<m d_i.

* If 3 divides b, the pairwise necessary bounds are sufficient.
* If b=3m-1, the game is winning exactly when there are no tight layers, or there is exactly one tight layer j and all i != j satisfy h_i >= (m+2)d_i.
* If b=3m-2, the game is winning exactly when there are no tight layers, or there is exactly one tight layer j and at least one of the following holds:
  1. All i != j have h_i >= (m+2)d_i.
  2. 2h_j >= (2m-1)d_j, and all i != j have h_i >= (m+1)d_i.
  3. 3h_j >= (3m-1)d_j; there is exactly one other layer l with h_l < (m+1)d_l, it satisfies 2h_l >= (2m+1)d_l, and all remaining i != j,l have h_i >= (m+2)d_i.

All tests are integer arithmetic, with time polynomial (indeed a constant number of passes) in the binary input. No bounds on the cycle length or other palettes. Together with the one- and two-guess theorems this settles cycles with at least one vertex of guess budget at most three.

## 1. Notation and general observations

Use the monotone-label characterization: initial colors are b singleton labels; later layers have h_i labels of size at most three. For every present predecessor label S, at least d_i labels in layer i contain S. Every original color occurs at least d_i times in each layer. We can assume the distinct labels of each layer form an inclusion antichain, by replacing labels by maximal present labels and choosing the new edges as in the reachability theorem. Empty labels are unnecessary (extend to any present nonempty label). A full (size-three) label persists at every later layer, with multiplicity at least that layer's d_i. Each smaller label not contained in any of a given collection of old full labels also demands d_i later copies outside those full types: follow a descendant to the immediately preceding layer and use its required successors.

Partition into m groups of size at most three proves the no-tight case, and the divisible case. Let j be tight and write h,d for h_j,d_j. If b=3m-r, r in {1,2}, incidence counting gives
   sum over labels T of (3-|T|) < r d,
because total incidences are >=bd and h<md. In an antichain a singleton is the only type containing its color and needs d copies, so no singleton is possible. Write e for the number of distinct full labels, q for the number of size-two labels counted with multiplicity. Then q<r d. A color uncovered by full labels needs d occurrences among the pairs.

For the layers before j, let G be the graph on b initial colors with an edge whenever the pair lies inside a label of the support immediately before j (use initial singletons when j=1). Every edge of G, and each isolated vertex, must be contained in at least d labels at j. Moreover every earlier label extends to some predecessor label and thus contains at most one element of any independent set of G. Consequently every earlier i has
   h_i >= alpha(G) d_i.                                      (1)
A matching of G with nu edges requires at least nu d stock at j, since a triple cannot contain two disjoint edges. Thus nu<=m-1. We use fractional packing certificates: nonnegative weights on edges and isolated vertices with total weight at most one inside every size-at-most-three set give h >= d times the total weight. This follows by summing the weighted demands and interchanging the two sums.

## 2. A matching lemma

Let G have b=3m-1 or 3m-2 vertices and suppose its edges and isolates admit a stock h<md of sets of size at most three covering each at least d times. Then:

(A) for b=3m-1, alpha(G)>=m+2;

(B) for b=3m-2, if alpha(G)<=m+1, h >= (m-1/2)d;

(C) for b=3m-2, if alpha(G)<=m, G is the disjoint union of m-1 triangles and one isolated vertex.

Proof. Take a maximum matching M, nu<=m-1, and its independent set I of unmatched vertices. In each of the asserted small-alpha cases, nu=m-1: otherwise |I|>=b-2(m-2), strictly larger than the stated alpha bound. If both endpoints of a matched edge have a neighbor in I, they have precisely the same single neighbor there: distinct choices yield an augmenting path of length three. Such a matched edge is called T, and with its common neighbor forms a triangle. Call a matched edge S if exactly one endpoint has a neighbor in I, and Z if neither does. Write t,s,z for their counts, so t+s+z=nu. The set F of endpoints without neighbors in I has size L=s+2z.

For (A), supposing alpha<=m+1 gives |I|=m+1, so F is empty. The t=m-1 triangle centers use at most m-1 unmatched vertices; at least two unmatched vertices are isolated. Assign 1/3 to the three edges of each matched triangle (all these edges distinct), 1/2 to each of two isolates, zero elsewhere. Every triple has weight <=1: with no selected isolates at most three edges, with one isolate at most one edge, with two no edge. Total weight m, contradiction.

For (B), |I|=m and alpha<=m+1, so F is a clique (two nonadjacent vertices of F could be added to I). Assign weight 1/3 to the edges of the t matched triangles, to all edges of F, to every edge from the nonfree endpoint of an S-edge to I, and to all isolated vertices. Assign weight 2/3 to each S matching edge. All these edge categories are disjoint. A triple containing an S matching edge can contain at most one further weighted edge or vertex: the free endpoint has no I neighbor, and the nonfree endpoint is not a matched T endpoint. Otherwise there are at most three 1/3 contributions, also when some are isolates. Hence this is a valid packing. If A is the number of S-to-I edges and U the number of isolates, then A+U>=m-t=s+z+1: any unmatched vertex not a T center is either adjacent to an S endpoint or isolated. Total weight is at least
   t + L(L-1)/6 + 2s/3 + (s+z+1)/3
   = nu + (1-2z)/3 + L(L-1)/6.
This is >=nu+1/2 whenever L(L-1)>=4z+1, which holds for z=0,s>=2; z=1,s>=1; or z>=2. The remaining cases have alternative packings:
* s=z=0: t triangle edge packings plus 2/3 on one isolate give nu+2/3.
* s=0,z=1: t triangle edge packings, 1/2 on the Z edge, 1/2 each on two isolates give nu+1/2.
* s=1,z=0: write the S edge as AB with B free. At least two unmatched vertices u,v are not T centers. Each either is adjacent to A or is isolated. Weight 1/2 on AB and weight 1/2 on each of Au,Av (if that edge exists, otherwise on the corresponding isolate), in addition to the t triangle edge packings. A triple can contain at most two of these three half-weight demands; if it contains two it cannot contain a selected triangle edge, as the involved vertices are outside the T triangles. Total nu+1/2.
All three alternatives are valid even if T centers repeat. This proves (B).

For (C), alpha<=m=|I| forces F empty. Associate each matched edge's endpoints with its unique center in I. An edge between two different groups would yield an augmenting path of length five: from one center through the two endpoints of its matched edge, the cross edge, then the endpoints of the other matched edge to the other center. Thus there are m noninteracting groups. Each must be a clique, or choosing a nonadjacent pair there and one vertex from every other group would give alpha>=m+1. A group with k matched edges is a clique of size 2k+1 with k(2k+1) edges. The sum of k is m-1. If any k>=2, the total edge count is at least 3(m-1)+4, since k(2k+1)-3k=2k(k-1). The uniform edge packing of weight 1/3 then forces h>md. So every k<=1, giving m-1 triangles and one isolated vertex. QED.

## 3. Case b=3m-1

At a tight layer q<d, so every color is covered by full labels. Hence e>=m. If e=m, the total overlap excess of the triples is one, so each triple has at least two private colors (belonging to no other full label). Write c_T for its count, delta_T=max(0,d-c_T). Each of its two private colors needs delta_T pair incidences, and pairs have two incidences in total. Thus q>=sum delta_T and h=sum c_T+q>=md, a contradiction. So e>=m+1. If e>=m+2, all later layers need (m+2)d_i. If e=m+1 and a pair is present, persistence of the full labels and a separate demand of the pair give the same conclusion.

The remaining possibility e=m+1 with only full labels cannot be tight. Peel a label having a private color, hence count >=d, and remove all its colors. At a stage with t+1 labels and at least 3t-1 remaining colors, t>=2, there must be a private color since 2(3t-1)>3(t+1). The count budget is <td, since each removed label costs >=d. At t=1 at least two colors remain, but the stock is <d, impossible. This proves every layer after the tight layer has h_i>=(m+2)d_i. For every earlier layer use (A) and (1). In particular there is at most one tight layer.

Construction: m-2 disjoint triple groups and a residual set of five colors X union Y, |X|=2, |Y|=3. Before tight use the pair X and three singleton Y colors, along with the m-2 triples, giving m+2 types. At j use the four full labels X union {y} for y in Y, and Y. If d=3q+r, 0<=r<=2, give the first three counts q,q,q+r and Y count 2q+r. Every required color or predecessor label is covered >=d, and total residual stock is 5q+2r=ceil(5d/3). Tight feasibility implies d>=3, hence q>=1. All m-2 old triples have d copies. This uses precisely ceil(bd/3) hats. After j maintain the m+2 full labels, each with d_i copies. Extra stock can always be assigned to any active type. This proves both directions.

The post-tight argument also works for general maximum label size k>=3 and b=km-1: small-label multiplicity is <d, all colors lie in full labels, e=m implies k-1 private colors per full label, and small labels have at most k-1 incidences. For e=m+1 with only full labels the peeling inequality is 2(kt-1)>k(t+1) for t>=2. Thus all later layers have h_i >= (m+2)d_i. This statement does not classify the earlier layers for k>3.

## 4. Case b=3m-2: at most one tight, and the low-tight threshold

At a tight layer q<2d, with no singleton. At most three colors can be uncovered by full labels, since each needs d pair incidences. This implies e>=m-1. If e>=m, persistence forces all later layers to have >=m d_i hats; if e=m-1, at least one color is uncovered, and its descendants require d_i outside the old full labels, again giving >=m d_i. Hence there is at most one tight layer.

Suppose h<(m-1/2)d. Earlier layers require (m+2)d_i by (B) and (1). We show the same for later layers. The incidence deficit now gives q<d/2, so every color lies in a full label and e>=m. If e=m, the overlap excess is two. Let r_T be the number of nonprivate colors of full label T; sum r_T<=4, and every full label has at least one private color. With counts c_T and deficits delta_T=max(0,d-c_T), we have delta_T<=q for each T and
   sum_T (3-r_T)delta_T <= 2q.
Writing D=sum_T delta_T, this gives 3D<=6q, so h>=md-D+q>=md-q>(m-1/2)d, contradiction. Thus e>=m+1. For e>=m+2, or e=m+1 with a pair, persistence gives the desired bound. If e=m+1 and all labels full, peel private colors as above while t>=3 using 2(3t-2)>3(t+1). At t=2 there are three remaining labels and >=4 remaining colors. Let their total count be W. Each label misses at least one remaining color, so its count is <=W-d; summing implies W>=3d/2. But the peeled stock gives W<(m-1/2)d-(m-2)d=3d/2. Contradiction.

## 5. Soft layer before tight

Call a non-tight layer soft if h_i<(m+1)d_i. Suppose a soft layer l precedes j. By (1), alpha(G)<=m, so (C) applies. Thus G consists of m-1 triangle blocks and an isolated color. In an antichain on one triangle block, a support generating all its edges is either the full triple, or its three pairs. There must be a pair-triangle block at the immediate predecessor, or the m disjoint group labels would demand md hats at j.

The co-occurrence graph of layer l is a subgraph of G, and its independence number is <=m because each color occurs >=d_l times and h_l<(m+1)d_l. Every edge of each triangle of G must then remain: deleting any gives two independent vertices in that triangle and one in every other component. Thus its graph equals G. Every pair-triangle at the predecessor is also a pair-triangle at l (a full triple cannot shrink). Each pair-triangle needs >=ceil(3d_l/2) hats by incidence counting; the others require >=d_l each, and the isolated color needs d_l. There is therefore exactly one pair-triangle at l and at the predecessor, and h_l>=m d_l+ceil(d_l/2). Denote its three colors Y and the isolated color x. The other m-2 full blocks persist.

After l and before j, all three residual pairs persist as pairs (their full triple is absent at the immediate predecessor), so the total stock needs (m+2)d_i. Before l no two colors of Y can lie in the same label: if a pair occurred earlier, it would force d_l copies of that pair at l, and the third color would require another d_l, contradicting softness. No cross-block label can occur because it must extend into a predecessor label. Hence earlier layers need (m+2)d_i: the four residual colors are independent, plus one representative from each other block.

At j the residual stock (outside the m-2 persistent full blocks) must cover each of the three pairs in Y, and x, at least d times. Give 1/3 weight to each pair demand and 2/3 to x; any triple covers weight <=1 (if x is present at most one pair can be present). Thus h_j >= (m-2)d+ceil(5d/3). The residual stock is <2d. Every x-containing triple can contain at most one Y-pair. If one pair had no occurrence jointly with x, the x and that pair demands would require disjoint stock of size >=2d. Therefore all three triples {x} union P (P a pair in Y) occur. The triple Y itself must occur: otherwise every residual label covers at most one Y-pair and requires >=3d stock. These four full residual labels plus the m-2 old blocks persist after j, so every later layer needs (m+2)d_i.

## 6. Soft layer after tight

Suppose a soft layer l follows j. Necessarily e=m-1: e>=m+1 contradicts full-type persistence; e=m plus a pair gives >=(m+1)d_l; e=m with only full labels covering b=3m-2 gives each triple at least one private color, hence h>=md. Recall e>=m-1. At l the stock outside the e old full labels is <2d_l. The pair labels at j must intersect pairwise (disjoint pairs require disjoint successors), so form a star or a triangle. If their union has size <=3, group all pairs together; together with the e full labels there are m groups of size <=3 covering b>3(m-1). Each group has a private color, thus each demands d separate hats, contradicting tightness. A star with >=4 edges requires >=2d_l outside full labels, since any triple contains at most two of its edges. Therefore the pair labels form exactly a three-leaf star.

At least one color is uncovered by full labels; uncovered leaves need d copies of their individual star pair, so at most one leaf is uncovered (q<2d). If two colors are uncovered, they are the center and one leaf. The e triples then have overlap excess one, hence at least two private colors each. If every full label has count >=d, the uncovered leaf adds d pair hats, contradiction. A deficient full label must have all its private colors among the two covered leaves, so there is exactly one such label of count c<d, and it has both those leaves private. The uncovered leaf needs d, the other leaves need d-c each, giving h>=(m-2)d+c+d+2(d-c)>md. Thus exactly one color is uncovered and the full triples are disjoint. A deficient full triple must consist of the three covered star colors. If the uncovered color were a leaf, that triple would contain two present pair labels, violating the antichain. Thus it is the center x; the leaves Y form the deficient full triple. All other full blocks have counts >=d. Write c<d for the Y count and p for total star stock. We have p>=d (center demand) and p>=3(d-c) (leaf deficits), so c+p>=5d/3, giving h_j >= (m-2)d+ceil(5d/3).

Any earlier label containing two residual colors would extend into Y or a star pair and force its count >=d at j. The former contradicts c<d; the latter implies p>=d+2(d-c) and c+p>2d, contradiction. Cross-block labels cannot extend into the tight support. Thus all earlier layers need (m+2)d_i, by using four residual colors plus one per other block as independent representatives. Between j and l, no new full type can occur: two new types give at least m+1 persistent full types; one new type contains at most two star edges, and the remaining edge requires separate stock at l, also giving >=(m+1)d_l. Hence all three star pairs persist as pairs up to l, so intermediate layers require (m+2)d_i. At l the residual stock outside m-1 persistent full types covers the three star demands with size <=3, each covering at most two star edges. It needs >=ceil(3d_l/2), giving h_l >= m d_l+ceil(d_l/2). Since this stock is <2d_l, every two star edges occur jointly somewhere (otherwise their demand stock disjoint). Consequently all three full labels x plus two leaves occur, together with the m-1 old triples. All later layers require (m+2)d_i.

Sections 4–6 prove the claimed necessity: when no soft layer occurs, either all other stock ratios are >=m+2, or the tight layer must have ratio >=m-1/2. If a soft layer occurs, it is unique, has ratio >=m+1/2, all other non-tight stock ratios are >=m+2, and the tight ratio is >=m-1/3.

## 7. Constructions for b=3m-2

Use m-2 disjoint full triple blocks throughout, with d_i copies at each layer. Work on the residual four colors; write d for the tight demand.

1. With stock >=4d_i on each non-tight residual layer, use four singletons before j and the four triples omitting one color each at j. Set H=ceil(4d/3); distribute H copies among the four triples, each count at most H-d (possible by 4(H-d)>=H). Every color occurs >=d. Maintain all present triples after j, using <=4d_i. This meets the global incidence bound exactly.
2. With stock >=3d_i on every non-tight residual layer and >=ceil(3d/2) at tight, write the colors as v,a,b,c. Use {v,a},{b},{c} before j, and at j the triples v plus each pair of a,b,c. Give pair counts ceil(d/2),ceil(d/2),floor(d/2) in any order. Each non-v color has >=d occurrences, and every occurrence of a also contains v. Maintain the three triples after j.
3. For a unique soft layer l before j, write residual colors x and Y (three colors). Use singletons before l; at l use the three Y-pairs with the same ceil/floor half counts and x with d_l copies. This costs d_l+ceil(3d_l/2). Between l and j use these four types, each with d_i copies. At j use Y and the three triples x plus a Y-pair. Give Y count c=ceil(2d/3), and distribute d copies among the latter three, each count >=d-c (possible since 3(d-c)<=d). This costs ceil(5d/3), covers all three predecessor pairs and x, and afterwards maintains four triples.
4. For a unique soft layer l after j, use residual singletons before j. At j use Y with c=ceil(2d/3) copies and the three star pairs {x,y}, y in Y, distributing d copies among the pairs with each count >=d-c. This costs ceil(5d/3) and covers all colors. Maintain these four types between j and l. At l keep Y with d_l copies and add the three triples x plus two leaves, with the half-rounding counts, covering each star pair >=d_l. Cost d_l+ceil(3d_l/2). Maintain the four full types thereafter.

If a type gets zero copies it may be omitted; none of the required demands is lost. Arbitrary spare stock may be assigned to a present label. These constructions prove sufficiency in all cases. QED.

## 8. Diagnostic

The included [exact antichain-state checker](../sims/check_three_guess.py) enumerates all covering antichains of labels of size <=3 for b=4 and b=5, quotients by permutations of the initial colors, and solves integer stock by a finite multicover recurrence. It is independent of the matching proof; it tests selected boundary and seeded random cycle profiles. Both runs passed: b=4 all 369 profiles (113 covering antichains, 19 permutation orbits), b=5 all 364 profiles (6,212 covering antichains, 151 orbits). No claim that finite diagnostics constitute formal verification.
