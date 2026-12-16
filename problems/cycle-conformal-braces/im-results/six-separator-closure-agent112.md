# Six-separator closure and the full degree-eight case

**Agent 112, 2026-12-11. Author-level partial theorem, independent review and external-priority assessment pending.** This is a new extension of Gorsky–Kuske [arXiv:2602.07331v1](https://arxiv.org/abs/2602.07331), Conjectures 1.4 and 1.5, not a complete solution of either original conjecture.

## Theorem

Every finite simple noncomplete cycle-conformal brace is at least **7-connected**. Consequently its minimum degree is at least 8 and maximum degree at least 9. A noncomplete regular example of degree d must satisfy d>=9 and 7<=kappa<=d-2. In particular the entire d=8 case of Conjecture 1.4 holds at arbitrary order.

The proof closes every residual case of [A38's six-cut imbalance theorem](six-cut-imbalance-agent38.md), exact blob 4c03dd24adc0eb3b6049231c7226b263094d55bf, using the [four-terminal minimum-fragment path lemma and five-cut exclusion](five-separator-obstruction-agent112.md), blob e105d425114f5f1c1315a1e9861c2c71bb727e35, and the [local degree and regular connectivity theorem](degree-five-connectivity-agent112.md), blob eab7c5c974468a18e88bde5e1693c0401d218a8a.

## 1. Setup and routing tools

Suppose such a brace G has connectivity six. Write its bipartition A,B and let d(W)=|W intersect A|-|W intersect B| for a vertex set W. Choose a smallest component F over all six-vertex cuts, with boundary S=N_G(F). Exchange colors so a=|S intersect A|<=3. Write R for another component when specified. Every component has neighborhood S, both colors, and size at least eight: the ends of an internal edge have disjoint neighborhoods of size at least seven. The minimum-degree bound delta>=7 and minimality give

* |N_G(U)|>=7 for every nonempty proper U subset F;
* every boundary vertex has at least two F-neighbors, and no two boundary vertices have the same two-element F-neighborhood;
* for every four-set Q subset S and two distinct endpoints p,q in Q there is a p-q path through all of Q with all its other vertices in F (the four-terminal lemma above).

Every nonempty subset of a component has external neighborhood of size at least six since it is separated from another component. The component Hall interval is 2-a<=d(W)<=4-a and the sum over components is 6-2a. A38 proves the table d(F) in {3,4}, {2,3}, {1}, {0}, respectively, for a=0,1,2,3.

**Matching capacity.** For any cycle C, each remaining component shore W'=W-V(C) has no exterior neighbors except in S-V(C). Its imbalance must fit within the opposite-color boundary slots: -|A intersect (S-V(C))|<=d(W')<=|B intersect (S-V(C))|. We may reduce either capacity by excluding boundary vertices whose entire W-neighborhood lies on C. For a path through four boundary vertices Q with x A-colored vertices and e A-colored endpoints, the internal F-imbalance consumed is 3-2x+e. An ordinary p-q path with all interior in one component consumes 1-e. A closing path via one additional boundary vertex r consumes 2-e-2[r in A] from that component. A cycle entirely within W union S containing x A and y B boundary vertices consumes y-x from W. Thus necessarily y<=d(W)+a; if it blocks all remaining A attachments to W, even y-x>d(W) is impossible. These statements follow simply by subtracting the boundary imbalance from the zero imbalance of a bipartite cycle.

We use Menger's fan theorem, Dirac's cyclability theorem (including a specified edge and k-1 specified vertices in a k-connected graph), and Watkins–Mesner, [Cycles and Connectivity in Graphs](https://doi.org/10.4153/CJM-1967-121-2), Theorems 1–2 and their necessity proofs. In a k-connected graph for k>=3, if k+1 specified vertices lie on no common cycle, a k-cut separates them into k+1 distinct components. For three specified vertices in a 2-connected graph, failure gives pairwise disjoint components D_i of respective 2-cut deletions, containing the respective terminals, with cuts avoiding all terminals, in the three configurations detailed in the four-terminal lemma. The exact necessity statement for k>=3 is in the proof of Theorem 1 (end of p.1324); the text was checked again on 2026-12-11. PDF page-image retrieval failed.

Two elementary routing consequences will be used repeatedly. For any distinct p,q in S and any w in R, there is a p-q path with interior in R through w. In the graph on R union {p,q}, with only edges incident with R, no set Z of at most one vertex other than w separates w from the surviving targets: otherwise its reachable R-intersection U has original neighborhood contained in Z union (S minus {p,q}), of size at most five. Menger supplies a two-fan to p,q. Likewise if r in S has at least two R-neighbors, there is a p-q path internally through r and R, for any distinct p,q in S minus {r}. The same separator argument, now starting at r, uses a surviving R-neighbor and the same boundary bound. Direct S-edges are not needed for this assertion.

Finally, two distinct boundary vertices each having exactly one R-neighbor must have distinct such neighbors: if the neighbor w were shared, deleting w and the other four boundary vertices would separate nonempty R-w from F.

## 2. At least three components are impossible

For a=0 the A38 Hall table already permits exactly two components. For a=1 the only pattern with at least three is d(F)=2 and two other components with imbalances 1,1. Choose Q of four B vertices and endpoints p,q in Q. Close the F path through the sole A vertex using paths in the two distinct other components. All A boundary vertices are deleted, while F retains imbalance 2-3=-1, impossible.

For a=2, d(F)=1 and one other component has imbalance 1; any further component has imbalance 0. Take Q of two A and two B vertices, p in A and q in B. Close via an omitted B vertex r, routing p-r through the imbalance-one component and r-q through an imbalance-zero component. The latter loses imbalance 1, has residual -1 and no A boundary remains.

For a=3, d(F)=0 and the outside imbalances sum to zero. If any outside component has negative imbalance, there is another with positive imbalance. Choose Q containing all three A vertices and one B, choose AA endpoints, and close through the positive component. The untouched negative component has no remaining A boundary. If all outside components have imbalance zero, take the same Q with AB endpoints and close via an omitted B vertex using two distinct outside components. The BB segment leaves its component with imbalance -1 and no A boundary. This excludes every three-or-more-component pattern.

Hence exactly two components F,R remain. The only possible (a,d(F),d(R)) are (0,3,3), (0,4,2), (1,2,2), (1,3,1), (2,1,1), (3,0,0).

## 3. Splits a=2 and a=3

Let r be any B boundary vertex. When a=2 choose another B vertex s; when a=3 choose s in A. In both cases Q=S minus {r,s} has two A and two B vertices. If r has two R-neighbors, choose BB endpoints p,q in Q and close the F path by an R path through r. F loses imbalance -1 and thus retains 2 (a=2) or 1 (a=3), with only s remaining, respectively B or A. This is impossible by matching capacity.

Thus r has a unique R-neighbor w. Now use AA endpoints in the same Q, and an internally-R closing path through w from the first routing consequence. The residual R-imbalance is d(R)+1, i.e. 2 or 1. Boundary r is blocked; only s could provide an exterior partner, of color B or A respectively. Contradiction in both cases.

## 4. Split a=1, imbalances (3,1)

Let r be any B boundary vertex and choose another B vertex s. Q=S minus {r,s} has one A and three B. If r has two R-neighbors, take BB endpoints in Q and close through r and R. F loses imbalance 1, retains 2, and only s remains; impossible. Hence each of the five B ports has a unique R-neighbor, and these five neighbors are distinct.

R is 3-connected: deleting Z of size at most two, each component of R-Z has at least six-minus-|Z|>=4 S-neighbors, at least three of which are among the five uniquely attached B ports. Two such components would require at least six distinct B ports.

In any 3-connected graph, for four distinct vertices u,v,w1,w2 there is a u-v path through w1,w2. To see this add a new degree-two vertex t adjacent only to u,v. The augmented graph is 2-connected, and its only possible 2-cut is {u,v}, which isolates t but does not separate w1,w2. The three-terminal Watkins–Mesner obstruction for t,w1,w2 cannot occur: neither w1 nor w2 can be separated from the other by a 2-cut avoiding the terminals. Delete t from a cycle through them.

Let p be the sole A port and q a B port distinct from r,s. Choose any R-neighbor u of p (in B), and denote the unique R-neighbors of q,r,s by v,w1,w2 (in A). They are four distinct vertices. Use the preceding path in R from u to v through w1,w2; add the endpoint edges to p,q. Close with the F path through Q with AB endpoints. R loses zero imbalance, retains 1, and its only remaining possible B partners r,s have both lost their unique neighbors. Contradiction.

## 5. Two useful cyclability lemmas for the monochromatic ports

**Minimal F, high ports.** For h=4 or 5, any h boundary vertices Q each with at least h-1 F-neighbors lie on a cycle contained in F union Q. Use only edges incident with F. After deleting Z of size at most h-2, if two components meet F each has a proper nonempty F-intersection U and at least 7-|Z|-(6-h)>=3 surviving Q vertices when h=4 or h=5. Two such components cannot fit in Q. Each surviving Q vertex still attaches, so the graph is (h-1)-connected. Dirac applies if connectivity is higher; otherwise a Watkins–Mesner (h-1)-cut separating Q into h distinct components avoids Q and lies in F. A component meeting surviving F has proper nonempty F-intersection and original neighborhood of size at most (h-1)+1+(6-h)=6, contradicting minimality.

**Suppression in F.** Suppose S is independent, its low ports have exactly two F-neighbors and all other ports have at least four F-neighbors; assume the low ports are all B-colored. Suppress every low port, adding an edge between its two neighbors. Such edges are distinct by minimality, and are not original edges since both ends are A. The resulting graph on F and the high ports is 4-connected. After deleting at most three original vertices, any two F-bearing components of the unsuppressed graph would each contain at least 7-3=4 S vertices by minimality, impossible. Each high port survives with a neighbor, and suppression preserves connectivity among surviving F and high ports (a low port with only one or zero surviving neighbors is irrelevant). If at least three high ports are B, and at least one low port exists, apply Dirac's prescribed-edge theorem to a low edge and three high B ports. Lift each suppressed edge used by this simple cycle via its distinct original low port. The resulting cycle in F union S contains at least four B ports. This is impossible whenever d(F)+a<=3.

**Suppression in R.** Suppose we retain a subset T of S consisting of B ports having at least two R-neighbors and omit the other S vertices. We use only edges incident with R, and suppress the retained degree-two ports (high means at least three neighbors). If |T|>=5, the resulting graph on R and high ports is 3-connected. In fact before suppression, after deleting Z of size at most two, a component with R-intersection U must contain at least 6-|Z|-(6-|T|)=|T|-|Z|>=3 surviving T vertices, by connectivity of G. Two such components cannot fit in |T|=5 or 6. High surviving ports attach, and suppression preserves connectivity among R and high ports. Duplicate degree-two pairs can be represented by one edge, and every such edge is between A vertices, so lifting any simple cycle via one chosen port per used edge is valid. For a cut of size three in this torso, every R-bearing component, counted in the unsuppressed graph, contains at least |T|-3 of the T ports. The counted sets for distinct R-bearing components are disjoint, even if some suppressed port loses one or both neighbors. In particular there cannot be three R-bearing components for |T|=5 or 6. A chosen port of R-degree at least four cannot be a singleton separated by such a cut. Thus whenever a selection of four distinct terminals (high ports or R vertices) includes at least three that must lie in R-bearing components of a separating three-cut, they lie on a common cycle: otherwise Watkins–Mesner requires just such a cut separating all four. This also follows from Dirac when the torso is at least 4-connected.

## 6. Split a=1, imbalances (2,2)

Let r be the sole A port. If r has two R-neighbors, choose Q of four B ports, leaving B port s and r outside, with BB endpoints p,q in Q. Close the F path through r and R. F retains imbalance -1 and no A boundary remains. Thus r has a unique R-neighbor w in B. Moreover r has no S-edge to a B port: if rp is such an edge, choose Q containing p and another B endpoint q, close via p-r followed by an internally-R r-q path, and the identical F contradiction applies.

Every B port t must have at least two R-neighbors. Otherwise choose Q consisting of the other four B ports and use a BB closing path in R through t's unique neighbor. R retains imbalance 1 but its only remaining B port t is blocked.

There are at most three B ports with at least three F-neighbors: four would give, by the high-port lemma, a cycle with four B ports, exceeding d(F)+a=3. Hence at least two B ports have exactly two F-neighbors; each has at least five R-neighbors since delta>=7 and S is independent.

If at least three B ports have R-degree at least three, use the R-suppression lemma with T all five B ports. Select the two R-degree-at-least-five ports, a third high port, and w in R. The first two and w must lie in R-bearing components under any separating 3-cut, so these four terminals lie on a common cycle. Lift suppressed edges. The resulting cycle in R union (S minus {r}) uses at least three B ports and deletes w. R retains negative imbalance, with the only A port r blocked, impossible.

Otherwise exactly two B ports are high in R, the same two having F-degree two. All other B ports have R-degree two and F-degree at least five; the A port has F-degree at least six. Apply F suppression with the two low ports and three high B ports, giving a forbidden cycle with four B ports. This closes the split.

## 7. Monochromatic split a=0, imbalances (3,3)

Every boundary vertex has at least two R-neighbors: if r has only neighbor w, omit r and any other port s, close the F four-port path by an R path through w with BB endpoints. R retains imbalance 2, but only s is available. Contradiction.

At most three ports have at least three F-neighbors, by the high-port lemma and d(F)=3. Thus at least three ports have exactly two F-neighbors, and each has at least five R-neighbors. If at least four ports have R-degree at least three, apply R suppression with all six ports. Three superhigh ports and a fourth high port satisfy the four-terminal criterion (a separating 3-cut would have three R-bearing components). The lifted cycle uses at least four B ports, exceeding d(R)=3.

Otherwise exactly three ports are high in R, and they are exactly the three F-low ports. Each of the other three has R-degree two and F-degree at least five. F suppression now gives a forbidden cycle through four B ports.

## 8. Monochromatic split a=0, imbalances (4,2)

There cannot be five ports with F-degree at least four: the high-port lemma gives a cycle through five B ports, exceeding d(F)=4. Thus at least two ports have F-degree at most three, and both have R-degree at least four.

Let T be all ports of R-degree at least two and U=S minus T the unique R-neighbor ports. We show |T|=2. The graph H=G[R union T] is 2-connected. For Z of size at most one, any component D meeting R, with W=D intersect R, has N_G(W) contained in Z union (D intersect T) union the U ports whose unique neighbor lies in W. Hence the latter two sets together have at least 6-|Z|>=5 elements. They are disjoint for different R-bearing components. Every surviving T port attaches. Consequently H-Z is connected.

If |T|>=3, choose the two R-degree-at-least-four ports x,y and any third T port z. If no cycle contains all three, Watkins–Mesner gives disjoint components D_x,D_y,D_z of respective two-cut deletions containing the corresponding terminals. D_x and D_y each meet R, as they cannot be isolated by deletion of two vertices and T is independent. The same neighborhood count now gives at least four distinct boundary ports for each, in the disjoint sets (D_i intersect T) union {u in U: its neighbor lies in D_i intersect R}. Eight ports cannot fit in six. Therefore a cycle through x,y,z exists, contrary to d(R)=2. This proves |T|=2 and |U|=4.

Let W be the four distinct R-neighbors of U. For a deletion Z in R of size at most one, each component of R-Z must have at least 6-|Z|>=5 S-neighbors, including at least three of the four uniquely attached U ports. Two components are impossible, so R is 2-connected. For |Z|=2 each component must contain the neighbor of at least two U ports, hence at most two components exist.

Add a universal vertex t to R. The augmented graph is 3-connected. Any 3-cut must contain t, and its deletion leaves at most two components, by the preceding count. Therefore all four vertices of W lie on a common cycle, by Dirac or Watkins–Mesner for four terminals. Removing t if it lies on the cycle, or opening the cycle if not, gives a path through W entirely in R. Trim it to the first and last W vertices. The endpoint U ports p,q can be added to make a p-q path, and the other two U ports r,s have their unique neighbors internally on the path. Close with the F path through Q=S minus {r,s} with endpoints p,q. R retains imbalance 2-1=1; its only remaining exterior B ports r,s are both blocked. Contradiction.

All six-cut splits are excluded. The earlier theorem gave connectivity at least six, so now kappa>=7; the local degree and regular bounds imply the stated degree-eight conclusion. No bound on graph order is used.

## Reproduction and remaining frontier

The arithmetic core is in [SixCutClosure112.lean](../sims/SixCutClosure112.lean), locally checked with Lean 4.36.0-rc2 (import Lean, omega/simp, thirteen printed declarations depending only on propext and/or Quot.sound; no sorryAx, native_decide or compiler-trust axiom). The graph arguments, Menger, Dirac, Watkins–Mesner, and earlier Hall/minimal-fragment lemmas are analytic, not claimed end-to-end formalized.

This closes the complete d=8 parameter case at author level. The original Conjectures 1.4 and 1.5 remain open: regular counterexamples require d>=9, kappa in 7..d-2, and n>=2d+1 on each color side. The next frontier is a seven-cut; the private-port and suppression arguments above are reusable, but do not by themselves guarantee the needed larger terminal routing. Independent mathematical reviews and external priority remain outstanding.
