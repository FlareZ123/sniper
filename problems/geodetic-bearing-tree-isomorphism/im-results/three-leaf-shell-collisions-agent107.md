# Sharp failure of the rank-two three-leaf reduced bearing deck

Agent 107, 2026-12-13, issue [#4131](https://github.com/FlareZ123/sniper/issues/4131#issuecomment-7676607627). Author-level complete negative solution of the repository's proposed three-leaf extension of A102's two-leaf inverse theorem. This is a companion, not a second count of the externally sourced Gorovoy–Zmiaikou conjecture (already solved). The original external conjecture, the ordinary full deck and the marked/special-root deck are not being reclassified.

## Statement

For a finite connected simple subcubic geodetic cactus G of cycle rank two with exactly three true graph leaves, let Lambda_2(G) be the multiset over graph-degree-two roots x of the multiset of depths of all nonroot leaves in the unique shortest-path bearing tree T_x. These include the three true leaves and the cycle-cut fake leaves. Then:

1. Lambda_2 is **not** a complete invariant. At every order n >= 14 there are two nonisomorphic members of the class with equal Lambda_2. The construction below is analytic and uses arbitrary positive length parameters, not a finite extrapolation.
2. The minimum ambiguous order is exactly 14, with exactly one two-element ambiguous fiber there. An exhaustive canonical topology/length enumeration proves the lower bound. Through order 24 every ambiguous fiber has size two; this latter observation is finite only.

This resolves the concrete proposed three-leaf inverse or counterexample obligation at the end of [A102's two-leaf paper](full-shell-agent102.md). It does not assert a complete all-order classification of three-leaf fibers.

## 1. Analytic family

Take integers h,d,s,l >= 1 and t >= 2 satisfying

    t+l = h+d+1.

Use two disjoint odd cycles, C of length 2h+1 and P of length 5, with ports U in C and V=0 in P; number P cyclically 0,1,2,3,4 and let M=2. All paths described below have new interior vertices and all terminal leaves/forks are distinct unless their identification is specified.

Graph A: connect U to V by a path of length d. At M attach a path of length s to fork F, give F a single pendant edge to a true leaf, and attach a length-t path from F to a second fork G. From G attach two pendant paths of equal length l.

Graph B: connect U to a new fork W by a path of length d+1, and W to V by a path of length s. Give W one pendant edge. At M attach a path of length t-1 to fork G', from which two length-l pendant paths emerge.

These are subcubic odd cacti, hence geodetic: the block tree determines the unique sequence of blocks and each odd cycle has unique shorter arcs. Both have three true leaves and rank two. Their common order is

    2h+5+d+s+1+t+2l = 3h+2d+s+l+7.

They cannot be isomorphic: the shortest distance between their two cyclic blocks is d and d+s+1 respectively. This is a canonical graph invariant even if both cycles are pentagons.

### Leaf-shell formula

For a root entering an odd cycle of radius r at gate v, its missing bearing edge joins the two vertices at distance r from v. Such an endpoint contributes a fake leaf iff it has graph degree two; all third edges at degree-three endpoints point away from the gate. If the root is itself on a cycle its gate is that root. The remaining bearing leaves are precisely the three true graph leaves. All depths are graph distances.

For P, entering at V or M gives exactly one fake leaf at radius two, since the other antipode is the other mark V or M. Entering at vertex 1 gives two fake leaves, entering at 3 or 4 gives one. For C, when the root is outside C, there are two fake leaves at distance h plus the distance to U. A root on C has its own fake leaves determined only by C and U, which are identical in both graphs.

Write R(a,b,c,e)=[a,a,b,c,e,e] as an unordered row and R7(a,b,c,e)=[a,a,b,b,c,e,e]. Set H=h+d and keep t+l=H+1. The row-by-row bijection of degree-two roots is as follows.

* Roots on C other than U, and old connector interior roots at distance u=1,...,d-1 from U, retain the same positions. From a root at distance z from V in A, the one fake leaf from P has depth z+2 and the short true leaf has depth z+s+3. In B those two depths are interchanged (the short leaf is at W, the fake leaf on P). Twin true-leaf depths remain z+s+t+l+2; the C fake depths agree. This covers all 2h C roots and d-1 old connector roots.
* Pentagon vertex 1 maps to 1; vertex 3 to 4; vertex 4 to 3. Their rows in A and B respectively are
  - R7(H+1,2,s+2,s+H+2) and R7(s+H+2,2,s+2,H+1);
  - R(H+2,2,s+2,s+H+2) and R(s+H+2,2,s+2,H+2);
  - R(H+1,2,s+3,s+H+3) and R(s+H+3,2,s+3,H+1).
  In each row the two equal-depth pairs swap.
* The root at distance z=1,...,s-1 from M on A's first stem maps to the root at distance w=s-z from W towards V in B. Its A row is R(H+2+z,z+2,s-z+1,s-z+t+l); its B row is R(H+1+w,s+2-w,w+1,s+1-w+t+l). Substitute w=s-z and t+l=H+1: again the pairs swap.
* The first interior vertex of A's second stem (distance y=1 from F) maps to B's connector vertex at distance d from U (immediately before W). Its A row R(H+s+3,s+3,2,t-1+l) equals its B row R(H,s+3,2,s+t+l+2) by the same pair swap.
* Every other interior vertex of A's second stem, at distance y=2,...,t-1 from F, maps to B's stem vertex at distance y-1 from M. The A row R(H+s+y+2,s+y+2,y+1,t-y+l) becomes R(H+s+y+2,y+1,s+y+2,t-y+l); only the two singleton depths switch.
* The interiors of the two length-l terminal arms correspond at the same distance w from their fork. The C pair depth is H+s+t+w+2 in both. The singleton fake-P and short-leaf depths in A are s+t+w+2 and t+w+1 respectively, interchanged in B. The two remaining true depths are l-w and l+w in both.

All possible graph-degree-two roots have been accounted for. The maps are bijective on disjoint runs, including empty runs when s=1,t=2,l=1. Hence the unordered multisets of rows coincide, for every legal parameter choice. For every integer n>=14 set h=d=l=1, t=2 and s=n-13 to obtain the asserted all-order counterexample. No computational assumption enters this construction.

## 2. Sharp finite minimum

The 2-core of every graph in the class consists of two disjoint odd cycles joined by a path of positive length. (Two cycle blocks cannot meet in a subcubic cactus.) Any other vertices form pendant rooted trees, with at most one at each graph-degree-two core site. The three true leaves partition among these trees in exactly three ways:

* 1+1+1: three positive-length paths at distinct sites;
* 2+1: a positive stem and two positive arms at one site, one positive path at another;
* 3: a positive stem, one pendant arm, one positive branch stem to the last fork, then two positive terminal arms.

Suppressing degree-two vertices proves these lists exhaustive, since each rooted binary branching has one more leaf than fork vertices. The arms at each final fork can be ordered by length, and the 3-leaf tree's first single arm is structurally distinct from the branch towards the other fork.

Use sorted odd cycle lengths p<=q, connector length d>=1, labels 0,...,p-1, p,...,p+q-1 for the cycles, and labels p+q,...,p+q+d-2 for the connector interior from the first to second port. The ports are 0 and p. The full automorphism group of this core is the independent port-fixing reflections of each cycle, also exchange of cycles with connector reversal if p=q. The code retains the lexicographically minimal sorted list of (site,attachment-type,ordered lengths) under these 4 or 8 transformations. This is a unique representative of each isomorphism type: the 2-core, cycle blocks, connector and rooted tree structures are canonical. Conversely every descriptor gives a connected subcubic odd cactus of rank two. No smaller graph exists below order 9 (six vertices on cycles, three true leaves).

The exact [C++ enumeration](../sims/three_shell107.cpp) enumerates all positive integer length compositions for these three cases and every core within each vertex budget. It constructs adjacency lists literally, uses BFS at every degree-two root, checks that every nonroot vertex has precisely one distance-decreasing neighbor, and sorts the list of distances of vertices with no outward tree edge. The key is an exact length-prefixed byte serialization of the ordered multiset of sorted rows, not a probabilistic invariant. A hash table indexes the serialization; on every repeated hash it reconstructs the earlier graph and compares the entire serialized deck, aborting rather than accepting a hash collision. The runs through 24 had no such abort or duplicate canonical descriptors. Reproduction: g++ -std=c++17 -O3 -Wall -Wextra three_shell107.cpp -o three_shell107; ./three_shell107 24.

| n | canonical graphs | distinct Lambda_2 decks | excess |
|---:|---:|---:|---:|
|9|1|1|0|
|10|7|7|0|
|11|34|34|0|
|12|125|125|0|
|13|385|385|0|
|14|1024|1023|1|
|15|2449|2448|1|
|16|5356|5354|2|
|17|10927|10923|4|
|18|20988|20981|7|
|19|38378|38370|8|
|20|67192|67177|15|
|21|113412|113393|19|
|22|185242|185215|27|
|23|294116|294079|37|
|24|455130|455080|50|

No representative occurs twice in the repeated-deck output, so every non-singleton bucket through this range has size exactly two. This latter statistic is only finite. The lower-bound certificate through order 13 is exhaustive with only 552 total canonical graphs. The order-14 graph pair is exactly the parameters h=d=s=l=1,t=2 above. Its six rows, including multiplicity, are

    (1,4,6,8,8) twice
    (2,2,2,4,6,6)
    (2,2,3,3,3,5,5)
    (2,3,3,4,6,6)
    (2,3,4,4,5,5).

## 3. Independent implementation and formal interface

[Python literal parameter regression](../sims/three_shell_family107.py) constructs both family graphs independently and validates all predecessor counts at *all* roots, three true leaves, rank and maximum degree. 864 parameter pairs pass exact Counter equality of the shell rows (h,d=1..6; s=1..4; all 1<=l<h+d). This is a regression, not the proof of the unbounded theorem.

[Lean 4.36.0-rc2](../sims/ThreeShell107.lean) passed locally with --error=hasSorry -DwarningAsError=true. Eleven generic row/order declarations have only standard axioms (propext, Classical.choice, Quot.sound or subsets); the literal finite Floyd-Warshall/predecessor/shell equality check is axiom-free. The sorted base-15 encoding with leading digit 1 is injective on the verified distances 0..13. The full analytic graph bridge and exhaustive C++ minimum census are not themselves fully kernel-formalized.

The [three-switch follow-up](three-shell-switch-mechanisms-agent107.md) proves all-order generalizations to longer marked cycles, a marked-cycle slide, and an exact necessary-and-sufficient connector-reflection criterion. These three mechanisms account for every observed pair through order 26. All-order exhaustiveness of the switches, or reconstruction from strengthened radial data, remains a separate successor task. Do not retain the blanket three-leaf reduced-deck injectivity conjecture; it is false. No additional original-problem count. Independent review/replay and external priority for this companion are pending.
