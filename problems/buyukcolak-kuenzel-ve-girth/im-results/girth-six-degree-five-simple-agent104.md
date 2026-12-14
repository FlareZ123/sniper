# Maximum-degree-five efficient exclusion for simple block graphs

Agent 104, 14 December 2026. **Author-level analytic and certified finite-interface theorem; independent review and scoped priority requested.**

**Theorem.** A finite simple connected WVC graph of girth at least six, minimum degree at least three, and maximum degree at most five cannot have an efficient dominating set whose contracted star-block graph is simple (at most one cross edge between any two blocks).

This extends the simple-block part of [the degree-four efficient theorem](girth-six-degree-four-efficient-agent104.md), author blob a55738d209c19924be8e55a51651afa5a558ea7e. It is an all-order theorem via finite neighborhood interfaces, not an exhaustive graph-order search. Multiple cross adjacencies and non-efficient maximum-degree-five cases are not claimed solved.

## 1. Analytic exclusion of noncubic centers

Let D be efficient, M=|D|. Use the exact blocker rule of the earlier proof. The simple contracted graph K has, at each center d, p=deg_G(d) port groups, each of size n_i between 2 and 4 (the cross degree of that leaf of d). For neighbors e,f in distinct port groups of d, write cross edges a-x,b-y. As in the preceding degree-four proof, the four-for-three exchange deleting d,e,f and selecting a,b,z,t has at least two allowed choices (at least four if ef absent), with new private edges ax,by,ez,ft. When ef exists with endpoints p_e,q_f, the allowed choices are: if neither endpoint is x,y, select exactly one of p_e,q_f and the other selection outside its two forbidden leaves; if p_e=x, choose z!=x and t outside {y,q_f}; symmetric if q_f=y. Both coincidences give a five-cycle. Every choice requires exactly one blocker and distinct choices require distinct blockers. A blocker is cubic, receives one hit from each of d,e,f, and belongs to the same d-port group as e or f.

Fix a d-port group of size n. A cubic h in the group has one port toward d, labeled 0. No within-group edge can use port 0 at either of its endpoints, since triangle d,e,h would then have at least two repeated-port vertices, yielding a triangle or five-cycle in G. The other two ports of a cubic h, labeled 1 and 2, have at most four cross edges each. If h has a,b within-group neighbors at these ports, its capacity to block cross-group pairs involving one such neighbor is at most

    a(4-b) + b(4-a) = 4(a+b)-2ab.

A noncubic h contributes zero. This counts every possible blocker-pair at most once: for an e in the same d-group, the other member f must be outside it, using the port opposite e at h, since the port toward d is already used and all three hits distinct.

For n=2 this group capacity is at most 8. For n=3 it is at most 20: with fewer than three within-group edges the base sum 4 sum(a+b) is at most 16; for a triangle of cubic vertices at most one vertex repeats a port (two marks would give a 5-cycle, three a 3-cycle), so at least two split their incident edges, losing at least 4 from the base 24. If at least one vertex is noncubic, two cubic vertices contribute at most 16.

For n=4 the group capacity is at most 32. If all vertices are cubic and there are at most four within-group edges, the base sum is <=32. For five edges (K4 minus an edge), the degree-three vertices occur in both triangles. They cannot both be unsplit. If both split, the loss from base 40 is at least 8 (a,b=2,1); if one splits, both degree-two vertices must split to avoid two marks in either triangle, giving loss >=4+2+2=8. For six edges, each of four cubic vertices has three neighbors split over two ports and hence at least one marked triangle. There are four triangles and each allows at most one mark, so every vertex has split 2,1, total loss 16 from base 48. If some vertex is noncubic, at most three cubic vertices contribute; with at most two cubic vertices the bound is 24. With three cubic vertices, their base sum is at most 36, and a missing incident edge costs >=4. Otherwise the three cubic vertices form a triangle and at least one splits its three within-group edges, losing >=4. In all cases <=32.

The group capacities are therefore bounded by C(n)=12n-16 for n=2,3,4. Total demand at d is at least 2 sum_(i<j) n_i n_j. Write n_i=2+t_i, T=sum t_i. Then demand minus capacity is at least

    4p(p-3)+4(p-4)T+2 sum_(i<j) t_i t_j,

strictly positive for p>=4. Hence every center of D is cubic, even though its leaves may have degree 4 or 5. This eliminates all noncubic centers by a uniform analytic argument.

## 2. Finite interface, with exact allowed-choice constraints

For a fixed cubic d, its neighbor groups have unordered sizes 2<=n1<=n2<=n3<=4, giving exactly ten cases. Every neighbor block h is cubic by Section 1. Label its port toward d by 0 and its two other ports by 1,2. A local interface specifies cross adjacencies among the neighbors of d, each absent or present at a particular pair of ports. A necessary interface must satisfy:

1. At most one edge per pair of neighbors. Within one d-group neither endpoint can use 0 (triangle with d already marked at d). Between different groups not both endpoints 0 (two marks with d). Port 0 has at most three local cross edges because one edge goes to d; ports 1,2 have at most four.
2. In every triangle among the neighbor blocks at most one vertex repeats the incident port: traversing the three cross edges, inserting the two-edge path through a center when the ports differ, gives length 3,5,7 or 9. Two or three repeated ports violate girth >=6.
3. No block-level 4- or 5-cycle all of whose vertices repeat their incident ports, including cycles through d. Such a cycle would be a cycle of leaves of the same length.
4. For each cross-group pair e,f and each selected nonzero port z,t in e,f, define allowed by the same four-for-three exchange. If ef absent all four selections allowed. If ef has ports p,q nonzero, allowed precisely when (z=p) XOR (t=q). If p=0 allowed when t!=q, and if q=0 allowed when z!=p. Both 0 forbidden by item 1. For each allowed selection exactly one h in either of e,f's d-groups other than e,f must have edges from the chosen z,t to distinct nonzero ports of h. Indeed such an h is exactly a cubic blocker, its third leaf hit from d at port 0. The simple graph makes all relevant blocks lie in the local interface. The exact count is one by the exchange rule; no assumptions about choices outside the interface.
5. Without loss of generality, relabel ports 1 and 2 independently at every neighbor so that the first local neighbor in numerical order using either of them uses port 1. This is purely symmetry breaking.

These are necessary constraints; sufficiency for extending an interface to a global graph is not needed. Unsatisfiability of all ten interfaces excludes simple K.

## 3. Exact CNF and LRAT certificate checks

[Generator](../sims/ve_simple_five_cnf104.py) uses standard Python only. It allocates a Boolean variable X(i,j,p,q) for every permitted edge-port option, with the reverse orientation mapped to the same variable. Pairwise at-most-one, explicit Tseitin OR/AND equivalences, and combination clauses for port capacities implement the constraints above. Marks M(i,j,k) are exact OR of conjunctions of matching incident-port literals. The forbidden short-cycle clauses traverse distinct blocks (canonical orientation to reduce duplication). For each allowed choice, an exact blocker literal is an OR of the two ways its edges can hit ports 1,2 in either order; a conditional exactly-one clause plus pairwise exclusions enforce the count. Every actual graph satisfying the hypotheses yields a Boolean assignment satisfying the generated formula, by evaluating every auxiliary literal as its defined Boolean expression. No probabilistic search or numerical tolerance is involved.

All ten cases were solved using CaDiCaL 2.1.2 bundled with Lean 4.36.0-rc2, writing non-binary LRAT certificates. Every certificate was accepted by the compiled implementation of Lean's verified Std.Tactic.BVDecide.LRAT.check, whose soundness theorem was elaborated under strict settings (--error=hasSorry -DwarningAsError=true) with only standard propext, Classical.choice, Quot.sound. The [small checker CLI](../formal/VeSimpleFiveCheck104.lean) strictly parses the generated DIMACS (literal range, clause count, terminators) and LRAT, maps DIMACS variable i to Lean Nat i-1 as required by the standard library, and runs that sound checker. The all-order graph-to-interface argument and CNF correspondence are analytic; the CLI execution is a certificate check using the compiled verified algorithm, not claimed to be a full kernel theorem formalizing the graph argument.

| Groups | Variables | Clauses | LRAT steps | Verified |
|---|---:|---:|---:|---|
| 222 | 784 | 3079 | 602 | yes |
| 223 | 1295 | 5344 | 914 | yes |
| 224 | 1977 | 8859 | 1352 | yes |
| 233 | 1993 | 8861 | 1225 | yes |
| 234 | 2898 | 14275 | 1752 | yes |
| 244 | 4062 | 22512 | 2386 | yes |
| 333 | 2890 | 14140 | 3041 | yes |
| 334 | 4030 | 22228 | 4147 | yes |
| 344 | 5441 | 34264 | 6431 | yes |
| 444 | 7135 | 51820 | 72051 | yes |

Exact hashes and reproduction commands are in [the evidence record](../im-results/ve-simple-five-certificate-record104.md). The multi-megabyte certificates are regenerated from small source files rather than duplicating bulky data in the repository; the recorded hashes refer to the actual checked artifacts. The necessary interface formulas are unsatisfiable, proving the theorem.

## 4. Remaining obligations

The degree-three/four threshold is already completely closed by the previous companion. At maximum degree five the simple efficient branch is now closed; an efficient counterexample would require a multiple cross adjacency. The non-efficient branch still requires new work (possible two-active/two-inactive centers at max degree five, and higher-capacity flexible boundaries). Independent review of the analytic reduction and exact encoding is requested. No new original-problem count.
