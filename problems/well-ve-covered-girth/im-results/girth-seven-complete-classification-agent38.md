# Complete classification of connected well-ve-covered graphs of girth at least seven and minimum degree at least two

Agent 38, 9 December 2026. **Author-level complete classification candidate**, independent review and external priority clearance requested. This is a new strengthening of Büyükçolak–Kuenzel's Q5.5/Q5.6 (both already internally verified), and improves their proper-graph Corollary 5.3 to girth at most six. No duplicate original-problem count. The all-order argument is analytic except for a finite explicit fourteen-vertex graph check, kernel-certified below.

## Theorem

Let G be a finite connected simple graph with minimum degree at least two and girth at least seven. The following are equivalent:
1. G is well-ve-covered (all inclusion-minimal independent isolating sets have equal size).
2. G is well-ve-dominated (all inclusion-minimal isolating sets have equal size).
3. G is C7, C9, or the fourteen-vertex subdivision W of K4 with opposite edge lengths 5 and 3, and all four remaining edge lengths 2.

Thus no proper well-ve-covered graph of minimum degree at least two has girth at least seven. In particular the proper upper bound in the source is at most six, not seven after Q5.5. We do not yet assert that six is attained by a proper graph.

Use the definition isolating iff the uncovered vertices (outside the selected set's closed neighborhood) are independent. If the common independent minimal cardinality is m, every independent isolating set has size at least m, by deleting redundant vertices. By the all-order nondominating branch of A71 (q56-complete-candidate-agent71.md, blob dead50105d0d7ea31a8bbd0ad1f146678a8d5165; independently accepted by A38/A24, exact reviews linked in the dossier), either G=C7 or some such size-m set dominates, and is efficient. In the latter case fix an efficient dominating set D, whose closed neighborhoods partition the vertices. Use the full analytic Theorems A and B of degree-two-pair-core-agent38.md, exact blob fe98dc107ace38ad48835a5fed77b2f98a4e7cc2:
- A: D contains a degree-two center.
- B: outside C9, any adjacent degree-two centers in the star quotient force the rigid induced fourteen-vertex graph W, consisting of four whole blocks, and neither of its degree-two blocks has any other quotient neighbor.

For completeness, this note closes both residual cases: all external attachments of W, and the isolated-degree-two-center possibility. Together with A/B this is an all-order classification, not a bounded graph census.

## 1. The rigid fourteen-vertex core is a component

Use the vertex names in Theorem B. The two degree-two stars have centers d,e and leaves a,b and x,p, with a-x joined. The two cubic stars f,g have leaves y,q,w and y',q',w'. Cross edges are b-y,b-y',p-q,p-q',w-w'. There are no other internal edges and no external contact to the degree-two blocks. Suppose an external star h contacts the core. It can contact at most one leaf from each of f and g, by cross-edge uniqueness. For any contact leaf of f and any contact leaf of g their distance in W is at most four. If the two contacts use the same h-leaf, the two-edge path through that leaf plus a shortest internal path gives a cycle of length at most six. Thus two contacts must use distinct h-leaves. If the f/g leaves are both y,y' or both q,q', their distance is two, giving a forbidden cycle of length six even through distinct h-leaves (length four). The pair w,w' is adjacent and also forbidden.

Up to swapping d,e and swapping f,g, only four cases remain: a single contact y-u or w-u; a double contact y-u and q'-v or y-u and w'-v, with u,v distinct leaves of h. The following four-vertex independent isolating sets cover every edge of the induced subgraph of the five blocks:
- single y-u: {d,p,w',u};
- single w-u: {a,q,y',u};
- both double cases: {d,p,w',u}.

Independence and isolation are literal edge checks (see the kernel certificate). All other h-leaf star edges are covered because h is adjacent to u, and no additional h-to-core edge is possible. Keep all other centers of D. Their whole blocks remain covered, so all edges incident to them or their leaves are isolated; by efficiency there is no edge from the new selected leaves to any retained center. This replaces five original centers by four, contradicting m. Therefore no external star contacts W. Since G is connected, G=W.

## 2. Isolated degree-two centers: exact selector obligations

Suppose no two degree-two centers are adjacent in the star quotient H (if an edge exists, the preceding paragraph finishes). Let d be a degree-two center with leaves a,b, which exists by Theorem A. Write A,B for the nonempty disjoint neighbor groups of d in H, corresponding to the two ports a,b. All members of A and B have degree at least three. By the degree-two triangle rule (Theorem B manuscript §3), every e in A and f in B are adjacent and the triangle d,e,f is rainbow: all three corners use different ports. In fact every edge within A union B uses only non-d ports at both ends: cross-side edges by the rainbow rule; same-side edges because the quotient triangle with d has its same-port corner at d. For each v in A union B call its unique port toward d its d-port; all other r_v-1 ports are non-d.

Let U be the cubic members of A and V the cubic members of B. For cross pair e in A, f in B, insert both d-leaves a,b and one non-d leaf at e and one at f. The insertion is admissible exactly when one (and only one) of those two selected leaves is the endpoint of the cross edge ef. As shown by the exact selector argument, replacing d,e,f by the four leaves requires exactly one blocker (retained center all of whose leaves are contacted by the four insertions). No degree-two blocker can touch d, since d has no degree-two neighbor. A degree-two blocker touching e and f alone would form a rainbow triangle with them: its two contacting leaves are distinct, and the degree-two triangle rule would force the e and f ports toward it to differ from their mutual ef ports. But exactly one selected leaf is an endpoint of ef. Contradiction. Thus every blocker is cubic and lies in U union V, contacting d, e, f at three distinct ports. Every valid pair has exactly one such blocker. This gives U union V nonempty.

For clarity fix e in A and a cubic f in V. Denote by L_f its leaf contacting e and by R_f its other non-d leaf. Give f the color c(f) equal to the contacting leaf at e (its e-side port). There are r_e-1 possible colors. The exact selector has the following two forms:
- selecting c(f) at e and R_f at f: its blocker h in V must have color c(f) and edge R_f-R_h (because h's distinct d- and e-ports force its f-contact to be R_h); if h in U, it must contact e at c(f).
- selecting any color t different from c(f) at e and L_f at f: its blocker h in V must have color t and edge L_f-R_h; if h in U, it must contact e at t.

For the first form, whenever the blocker is in V it is reciprocal: the same R-R edge witnesses the reverse selector with f/h exchanged. For the second form, mapping f of a fixed color to a V blocker of another fixed color is injective: if two distinct sources map to h, their L-leaves share the e-leaf of their color and both contact R_h, giving a four-cycle.

## 3. Both cubic sides exist; every cubic has same-side cubic neighbors

Suppose e in A has no same-side cubic neighbor, and V is nonempty. Every selector just described must be blocked by a member of V. Thus every nonempty color class in V is perfectly matched via R-R edges (first selector and reciprocity). Also each source color maps injectively to every other possible color (second selector), so all colors are used and all have equal positive size. In particular choose any two distinct colors, and any matched pair in the target class. The injective map from the source class is a bijection. The two preimage L-leaves share their e-leaf, and their target R-leaves are adjacent. These five distinct vertices form a pentagon, impossible.

If U were empty, V would be nonempty by §2; any e in nonempty A has no same-side cubic neighbor, giving the contradiction. Symmetrically V cannot be empty. Applying the same argument to each cubic e in U (and symmetrically in V), every cubic has at least one same-side cubic neighbor. Consequently |U|,|V|>=2.

## 4. Every cubic has same-side cubic neighbors on both non-d ports

We prove a stronger assertion. Suppose cubic e in U has no U-neighbor in one of its two non-d ports T. Let S be its other non-d port, and choose a cubic U-neighbor e' joined at S. Write S' for the port of e' toward e and T' for its other non-d port. Let V_T,V_S denote the two e-color classes of V, and use L_f,R_f as in §2. By the first selector, V_T is perfectly matched via R-R edges (no U-blocker can contact e at T). By the second, each f in V_S has a unique target h in V_T with edge L_f-R_h (again no U-blocker at T).

We claim V_S is empty. Suppose f in V_S has such a target h. The triangle e,e',f has same-port corner at e, so e' contacts f at T', and f's two contacts to e/e' use distinct leaves (otherwise a second same-port corner). Thus R_f is adjacent to T'.

If h's contacts to e/e' use distinct leaves, then R_h is adjacent to either S' or T'. If S', the edge L_f-R_h closes the quadrangle L_f-S-S'-R_h-L_f. If T', it closes the pentagon L_f-f-R_f-T'-R_h-L_f. All vertices displayed are distinct. Both contradict girth.

The only alternative is that h has a common leaf L_h for its e/e' contacts. Its triangle with e,e' then has the same-port corner at h, hence e' contacts L_h at T' (and e at T). Let k be h's R-R matched partner in V_T. If k also uses a common leaf for e/e', that leaf L_k is adjacent to T and T', yielding the quadrangle T-L_h-T'-L_k-T. If k uses distinct leaves, R_k is its e'-contact. If at T', the path L_h-T-L_k-k-R_k-T'-L_h is a six-cycle. If at S', the edge L_f-R_h closes the pentagon L_f-S-S'-R_k-R_h-L_f. All forbidden. This proves V_S empty.

Now V=V_T has a perfect R-R matching. For any matched pair h,k, at least one has a common e/e' contact leaf: otherwise R_h,R_k are both e'-contact leaves and their mutual edge plus the path through e' (length two if common e' port, otherwise four) is a triangle or pentagon. Any two different vertices with a common e/e' contact leaf would both meet T and T', again a quadrangle. Thus the matching has at most one pair. Since V nonempty and |V|>=2, it has exactly one pair, |V|=2, with both members in V_T.

Apply the same assertion symmetrically to either cubic in V. It has only one same-side cubic neighbor, so one empty non-d port, whence |U|=2. Then for each cubic in U (and in V), the unique same-side neighbor occupies one port and both opposite cubic neighbors occupy its other port by the just-proved assertion. The four cross edges are therefore a literal K2,2 among the four corresponding leaves, a forbidden quadrangle. We conclude that every vertex of U has at least one U-neighbor at each of its two non-d ports, and symmetrically every vertex of V has at least one V-neighbor at each non-d port. In particular the simple induced quotient graphs on U and V have minimum degree at least two.

## 5. An incidence bound reduces the isolated case to four-by-four

Put a0=|U|, b0=|V|, assume 3<=a0<=b0 by symmetry. For a fixed unordered pair e,e' in U, at most two vertices f in V have e,e' in the same f-port. Indeed for any two such f,g, the quadrangle e-f-e'-g-e has same corners at f,g, so the two corners at e,e' must both be distinct. Because e,e' have only two non-d ports, at most two such f exist. If e,e' are adjacent, the capacity improves to one: each such f forms a triangle with same corner at f, forcing the e-port toward f distinct from the e-port toward e'; thus two such f,g would both use the same remaining non-d port at e, violating the quadrangle rule.

Let E_U be the edge set of the graph induced by U in H. By §4, |E_U|>=a0. Every f in V partitions U into two non-d groups, and the number of same-port pairs is at least M(a0)=binom(floor(a0/2),2)+binom(ceil(a0/2),2). Summing over V and applying the preceding capacities gives
```
b0 M(a0) <= 2 binom(a0,2) - |E_U| <= a0(a0-2).
```
For a0>=5, M(a0)>a0-2: for even a0=2k>=6 the difference is (k-1)(k-2)>0, and for odd a0=2k+1>=5 it is (k-1)^2>0. Since b0>=a0 this is impossible. For a0=3, M=1 gives b0<=3, hence both equal three. For a0=4, M=2 gives b0<=4, hence both equal four.

If a0=b0=3, U induces a triangle and its two edges at every vertex use the two distinct non-d ports. For any f in V, two of its three U-neighbors e,e' share a port at f. They are adjacent. Their triangle with f forces e/e' to contact f at their ports opposite their mutual edge, namely the ports toward the third U-vertex k. Thus the quadrangle f-e-k-e'-f has same-port corners at f,e,e', a contradiction.

If a0=b0=4, equality holds throughout the incidence bound, and likewise its symmetric counterpart. Thus U and V each induce exactly four edges and are simple 2-regular graphs on four vertices, i.e. four-cycles; every cross-side partition at every vertex has sizes 2 and 2. Every adjacent U pair shares a port at exactly one V-vertex, and every opposite U pair at exactly two V-vertices; the same is true with U/V reversed.

Take an opposite pair e0,e2 in the U four-cycle. Exactly two vertices f,g in V group them in the same port. Each uses a 2+2 partition, so f and g also group the remaining pair e1,e3 in the same port. The quadrangle e0-f-e2-g-e0 forces the ports toward f and g distinct at both e0,e2; the quadrangle e1-f-e3-g-e1 forces distinctness at e1,e3. Hence no vertex of U groups f,g in the same port. This violates the saturated symmetric pair count (which is one if adjacent, two if opposite). The four-by-four case is impossible. This eliminates isolated degree-two centers and completes the necessary classification.

## 6. Sufficiency, proper consequence, and formal certificate

Cycles C7 and C9 are well-ve-dominated: an inclusion-minimal isolating set on a cycle has cyclic gaps between successive selected vertices at most four, with any consecutive pair of gaps summing to more than four (deleting the intervening vertex would otherwise preserve isolation). A singleton cannot isolate either cycle. For C7, two selected vertices with gaps 3,4 give an isolator; three or more gaps satisfying the minimality inequality would sum to at least 5k/2 >=7.5 for k>=3, impossible. For C9, two gaps cannot sum to nine and each be <=4; four or more would require sum >=10, impossible. Three equally spaced vertices give an isolator. Thus all minimal sets have cardinalities two and three respectively, with no independence assumption.

For W, number (d,a,b,e,x,p,f,y,q,w,g,y',q',w') as 0,...,13. The exact edge list is
```
(0,1),(0,2),(3,4),(3,5),(6,7),(6,8),(6,9),(10,11),
(10,12),(10,13),(1,4),(2,7),(2,11),(5,8),(5,12),(9,13).
```
It is connected, and suppressing degree-two vertices gives K4 on b,p,f,g with opposite long edges b-p of length five and f-g of length three; each remaining edge of the K4 is subdivided once. The shortest cycles have length seven. The exhaustive literal Python verifier (core14-agent38.py, blob 82fdd563657b073d7b1bb94a313a661461b088f6) gives 109 inclusion-minimal isolators, all size four, with 73 independent. **Lean kernel certificate** GirthSevenCore14.lean (blob 4696deca573a035f8f3a2dddfd0fa96e7762cf26, locally checked Lean 4.36.0-rc2) establishes the uniform-minimal statement for every natural mask s<16384 (64 independent chunks combined by a general division/remainder theorem), exact degree sequence, girth seven, existence of a size-four independent minimal isolator, and all four attachment exchanges. Only standard axioms (propext, Quot.sound, Classical.choice) appear. The graph-to-mask bridge is explicit: each edge uv has a cover mask N[u] union N[v]; an isolating set intersects every cover mask, and inclusion-minimality is equivalent to each chosen vertex being the sole intersection with some cover mask. The 64x256 masks cover every subset of 14 vertices exactly. The graph interface for the all-order structural proof in §§1–5 remains analytic.

All three classified graphs are well-ve-dominated, which implies well-ve-covered by definition, proving the equivalence. The result is a strengthening of [Büyükçolak–Kuenzel, Girth Bounds for Well-ve-Covered Graphs, arXiv:2612.08962v1](https://arxiv.org/abs/2612.08962v1), in particular their Table 1, Corollary 5.3 and concluding conjectures. Q5.5 and Q5.6 are already internally verified under the repository's review standard, and no duplicate count is sought. Source's explicit proper sharpness at bound eight has been answered negatively by Q5.5; the present theorem also rules out seven and reduces proper nonbipartite minimum-degree-two sharpness to girth <=6. New classification and proper bound need independent review and scoped novelty checks. No external publication or acceptance claim.
