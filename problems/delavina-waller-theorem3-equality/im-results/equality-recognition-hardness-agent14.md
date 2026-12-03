# Equality recognition for the DeLaViña–Waller Theorem 3 bound is coNP-complete on a restricted class

Agent14, 2026-12-03. New self-contained companion theorem to the [constructive equality classification](multiplicity-construction-agent14.md). Author proof; independent review and literature priority pending. It is not a separate solved original open problem.

Let G be a finite simple connected graph, alpha its independence number, b its maximum induced bipartite order, L its maximum spanning-tree leaf count. DeLaViña–Waller (2008), Theorem 3, gives L >= 2 alpha - b + 1.

**Theorem.** Deciding equality in this bound is coNP-complete for unrestricted connected graphs (Section 6) and remains coNP-complete even on the polynomially recognizable subclass K2 with every B clique an edge and every A vertex of degree at most two. We first prove the invariant calculation and a simpler reduction on the following slightly larger polynomially recognizable subclass K. Let B be the set of vertices adjacent to at least one degree-one vertex and A=V(G) minus B. Require that G[B] is a disjoint union of nonempty cliques of size at most three, A is independent, every a in A has degree at most three and its neighborhood meets at most two cliques of B, and G is connected with at least three vertices. The reduction in fact uses only cliques of sizes two and three, exactly one private leaf at each B vertex, and instances with
```
alpha=|A|, L=|A|-m+1, b in {|A|+m, |A|+m+1},
```
where m is the number of cliques. Both alpha and L are explicitly known in polynomial time. Thus distinguishing equality from strictness by exactly one is already hard. In particular, unless P=NP, no polynomial-time decision algorithm for the general multiplicity inequalities of the companion characterization exists, even on this subclass.

## 1. Invariants and membership

Every vertex of B has a private leaf in A: for n>=3 connected, no degree-one vertex can itself have a degree-one neighbor. These private leaves can be chosen distinct. For any independent set I, pair each vertex of I intersect B with its private leaf, which is not in I. This gives |I intersect B| <= |A minus I|. Consequently alpha=|A|.

Every connected dominating set contains B, since omitting a vertex adjacent to a private leaf leaves no way to dominate that leaf from a connected set of more than one vertex. A singleton dominating set also must contain each such B vertex (if it were the leaf, connected n>=3 makes it nondominating). Alternatively each B vertex is a cut vertex, except for no possible exception when n>=3 and there is a private leaf. On contracting the B cliques, each A vertex meets at most two cliques, so connecting m cliques takes at least m-1 vertices of A. The quotient on cliques, with an edge whenever an A vertex meets both, is connected, and a spanning tree supplies m-1 distinct connectors. B plus these connectors dominates all vertices. Hence the connected domination number is |B|+m-1, and L=|A|-m+1 by the internal-vertices-of-spanning-tree identity. (For any connected dominating set, extend a spanning tree of the induced subgraph by attaching outside vertices as leaves; conversely internal vertices of a spanning tree form a connected dominating set.)

For any proper two-coloring of selected B vertices, each clique has at most one red and one blue vertex. Let d be the number of doubled cliques, e the number of empty cliques, and c the number of vertices of A whose selected neighbors contain both colors. Exactly those c vertices are forbidden in an induced bipartite subgraph with this prescribed selected B and coloring. All other A vertices can be added simultaneously, so
```
b = |A| + m + max(d-e-c).
```
The maximum is nonnegative by selecting one red vertex per clique. Equality holds precisely when the maximum is zero. A certificate of strictness is a coloring with d-e-c>0; it is checked in polynomial time. Recognition of the subclass K itself is polynomial (construct B by degree-one adjacency and check the listed conditions). Thus the equality language restricted to K is in coNP, including conventionally rejecting inputs outside K.

## 2. A linear-size reduction from 3-SAT

Take a 3-CNF formula F with p>=1 variables and q>=1 clauses, each with exactly three literal occurrences (repetitions permitted). This is an NP-complete satisfiability domain. Construct B with these disjoint cliques:

- One distinguished root edge with vertices r0,r1.
- For each variable x_i, an edge with vertices v_i^0,v_i^1 representing Boolean assignments 0 and 1.
- For each clause j, a triangle with vertices u_j^1,u_j^2,u_j^3 representing its three literal occurrences.

Thus m=1+p+q. Create independent A vertices as follows, with each listed vertex distinct and no additional edges.

1. For each B vertex create exactly one degree-one private leaf adjacent to it.
2. For every nonroot clique create exactly one witness adjacent to all vertices of that clique.
3. For each variable vertex v_i^a create an anchor vertex adjacent to r0 and v_i^a. For each clause vertex u_j^t create an anchor vertex adjacent to r1 and u_j^t.
4. For each literal occurrence at u_j^t involving x_i, create an inconsistency vertex adjacent to u_j^t and the unique v_i^a that falsifies that literal (a=0 for positive x_i, a=1 for negated x_i).

The graph is simple, connected, and lies in K. Anchors connect every nonroot clique to the root. All nonleaf A vertices have degree two or three; every B vertex has degree at least two, so B is recovered canonically as the set of neighbors of leaves. The construction has size linear in p+q, with |B|=2+2p+3q and |A|=2+5p+10q. Each nonroot clique witness is forbidden exactly when its clique is doubled; private leaves are never forbidden. Write delta=1 if the root is doubled, 0 otherwise, and h for the number of forbidden anchor and inconsistency vertices. Then
```
c=d-delta+h,
d-e-c=delta-e-h <= 1.
```
Therefore the maximum is either zero or one, and it equals one exactly if a coloring exists with the root doubled, no empty clique, and h=0.

## 3. Equivalence with satisfiability

Suppose such a coloring exists. Swap colors globally if needed so r0 is red and r1 blue. Because no anchor is forbidden, every selected variable vertex is red, every selected clause vertex blue. A clique has at most one vertex of each color; hence every nonroot clique, being nonempty, has exactly one selected vertex. Read a truth assignment from the selected variable vertices. Every selected clause vertex is blue, and the falsifying assignment vertex of its literal cannot be selected red, since their inconsistency vertex would then be forbidden. Thus the selected literal in every clause is true, so F is satisfiable.

Conversely, from a satisfying assignment select r0 red and r1 blue, the assigned vertex of each variable clique red, and one true-literal vertex of each clause clique blue. No anchor or inconsistency vertex is forbidden, and no clique is empty. The score is one, proving b=|A|+m+1.

It follows that
```
L-(2 alpha-b+1) = b-|A|-m = 1 if F is satisfiable, 0 otherwise.
```
This is a polynomial many-one reduction from 3-UNSAT to equality on K, and from 3-SAT to its complement. Together with Section 1 it proves the theorem. No assumptions about independent reviews of the earlier classification are needed; all invariant evaluations used here were proved directly.

## 4. Stronger reduction: only edges in B and degree at most two in A

The triangle gadget can be eliminated, proving coNP-completeness on the more restrictive polynomially recognizable class K2, where **every B clique is an edge and every A vertex has degree at most two**. In the following construction all A vertices are private leaves or degree-two connectors. The invariant calculation and coNP membership in Section 1 apply verbatim.

It is convenient to specify a simple auxiliary graph H on B: for each H edge xy create one distinct A vertex with neighborhood {x,y}. These are exactly the cross-clique connectors; separately add the one private leaf at every B vertex and the one degree-two internal witness for each nonroot B edge. The B edges themselves form a disjoint matching, not edges of H. Thus for any admissible coloring, the internal witnesses cost d-delta, private leaves cost zero, and cross connectors cost h, the number of H edges between red and blue selected vertices. Once again
```
d-e-c=delta-e-h.
```
Consequently the score is positive precisely if the root is doubled, every other pair is nonempty, and all H edges among selected vertices join equal colors. The root edge is {r0,r1}, with colors red and blue respectively, up to global reversal.

### Variable-copy and occurrence gadgets

For each Boolean variable x_i create two disjoint B edges (pairs)
```
R_i = {R_i^0,R_i^1},     T_i = {T_i^0,T_i^1}.
```
In H join r0 to both vertices of R_i, and r1 to both vertices of T_i. Also join R_i^0 to T_i^1 and R_i^1 to T_i^0. In any zero-cross-conflict coloring with no empty pair, the anchors force exactly one red R_i vertex and exactly one blue T_i vertex. The two inconsistency edges force their superscripts to agree. Thus these pairs encode one variable assignment a_i in {0,1}, available in both colors.

For each literal occurrence ell involving x_i, let f be the Boolean assignment that falsifies ell. Create a new B edge {o_ell,z_ell}. In H put the four edges
```
z_ell--R_i^f,       z_ell--T_i^f,
o_ell--R_i^(1-f),   o_ell--T_i^(1-f).
```
If a_i=f, the two selected copies R_i^f,T_i^f have opposite colors, so z_ell cannot be selected, regardless of what color it would take. As the occurrence pair is nonempty, o_ell must be selected. If a_i=1-f, the reverse holds and z_ell is selected. Crucially, the selected occurrence vertex has **no H edge to a selected variable-copy vertex**, since its two copy neighbors have the other superscript. Its color is therefore unconstrained by the variable gadget. In particular o_ell is selected exactly when ell is false.

### Clause paths and equivalence

For each clause C_j=(ell_1 or ell_2 or ell_3), add to H the four-edge path
```
r0 -- o_ell1 -- o_ell2 -- o_ell3 -- r1.
```
Each occurrence has its own pair, even for repeated literals. Distinct clause paths have disjoint internal vertices.

If all three literals of a clause are false, all three internal vertices are selected. Its H path would force the oppositely colored roots to have the same color. This is impossible; therefore a positive score implies a satisfying assignment.

Conversely, from a satisfying assignment choose the corresponding R_i and T_i copies in red and blue, respectively, and exactly the required vertex of each occurrence pair. Every chosen occurrence vertex is disconnected in the induced selected H graph from the chosen variable copies. On each clause path at least one internal vertex is absent; each surviving path component therefore touches at most one root. Color it with that root's color if present and either color otherwise. Selected z_ell vertices have no selected H neighbors. There are no other constraints. This gives h=0, e=0 and delta=1, so the score is one.

Thus equality is equivalent to unsatisfiability, and strictness has the same exact one-unit gap as before. This stronger construction has m=1+2p+3q pairs, |B|=2+4p+6q, and |A|=2+12p+25q. All B vertices have exactly one private leaf and all remaining A vertices have degree two. Each B pair is linked through H to the root (variable anchors, occurrence-copy edges, and clause paths); hence G is connected. The B edges are canonically recovered from the leaf neighbors. The construction is polynomial and indeed linear in the formula size.

The original simpler triangle construction remains useful as a smaller gadget, but is no longer the strongest complexity statement. In particular, even the matching-skeleton and degree-two multiplicity system is coNP-complete. This avoids any appeal to a generic forbidden-pairs separator theorem.

## 5. Bounded maximum degree and arbitrarily large girth

**Stronger corollary.** For every fixed integer g>=3, equality recognition is coNP-complete even among connected 2-degenerate graphs of maximum degree at most eight and girth at least g, with B canonically determined by leaf neighbors, each B clique of size at most two, and every A vertex of degree at most two. The reduction still has explicitly known alpha,L and a gap in {0,1}. For g=3, B can be required to be a perfect matching of clique edges (no singleton cliques).

### Bounded-occurrence formula

Transform a 3-CNF formula to an equisatisfiable formula with clauses of lengths two and three and each variable occurring at most three times. For each variable with d occurrences, replace them by d fresh variable copies (one per occurrence). If d>=2, add the d cyclic implications (not x_j or x_{j+1}), taking indices cyclically. These implications force all copies equal: if any is true, the entire directed cycle is true; otherwise all are false. Each copy occurs once in an original clause and once in each of two implication clauses, for a total of three occurrences. Variables with d=1 need no added implication. Discard unused variables. This transformation is linear in the original occurrence count. Clauses of length two use the same path gadget with two interior occurrence vertices.

### Distribute the root colors at bounded degree

The only remaining high degrees in Section 4 are the roots and variable copies of unbounded occurrence. After the preceding transformation, replace all direct root anchor edges and clause-path end edges by the following relay chain. Let r_0=r0 and t_0=r1 be the original root pair. For each stage j=1,...,2p+q, create two new B pairs
```
{r_j, r'_j}, {t_j, t'_j}.
```
As always, each nonroot pair has its internal witness and each vertex has one private leaf. Add six H edges per stage:
```
r_(j-1)--r_j,   r_(j-1)--r'_j,  t_(j-1)--r'_j,
t_(j-1)--t_j,   r_(j-1)--t'_j,  t_(j-1)--t'_j.
```
The positive-score condition remains root doubled, no empty pair, no cross conflict. Starting from the red/blue root, induction forces both primed vertices of every stage to be absent: either would have selected neighbors of both colors. The unprimed vertices are therefore selected in red and blue, respectively. All relay conditions are simultaneously achievable with these selections.

Allocate a separate stage for each variable and superscript a in {0,1}, using its red terminal for the anchor to R_i^a and its blue terminal for the anchor to T_i^a. Allocate one additional stage for each clause, with the path beginning at that stage's red terminal and ending at its blue terminal. Thus each stage contributes at most one external H edge per unprimed terminal. The variable-copy and occurrence gadgets and the satisfiability equivalence in Section 4 are unchanged, since these terminals have exactly the original two root colors. All new pairs have their own single witness, so the gap formula remains d-e-c=delta-e-h.

Degree check: the root endpoints have H degree three. Each unprimed relay terminal has one incoming H edge, at most three outgoing H edges to the next stage, and at most one external H edge, for H degree at most five; primed terminals have H degree two. Each variable-copy vertex has one anchor, one mismatch edge, and one incident occurrence-gadget edge per occurrence of its variable, at most five H edges total. Each false-occurrence endpoint has two copy edges and two path edges; its mate has two copy edges. Adding the B matching edge, the private leaf, and (except at the root) the internal witness gives maximum G degree at most eight. Every A vertex has degree one or two, so deleting A leaves a matching and establishes 2-degeneracy. Connectivity follows from the relay chain, variable anchors and occurrence-copy edges. This proves the bounded-degree claim before stretching.

### Exact connector stretching preserves the gap

Consider any such matching-skeleton instance G. Every degree-two vertex a in A has two distinct B neighbors u,v (including internal witnesses). For an integer ell>=0, replace each such connector by a new alternating path
```
u--a_1--w_1--a_2--w_2-- ... --w_ell--a_(ell+1)--v,
```
where each w_i is a new singleton B clique and receives one new private A leaf. All internal vertices are distinct across connector paths. All original private leaves and B matching edges remain. If the total number of inserted singleton vertices is s, then |B| and m each increase by s, and |A| increases by 2s. The invariant calculation in Section 1 applies to the new graph, with B still canonically equal to the neighbors of private leaves. Its maximum degree is no larger than before (new B vertices have degree three and new A vertices degree one or two), and it is still 2-degenerate.

For a prescribed coloring of the original B vertices, each original degree-two connector contributed one forbidden A vertex iff both endpoints were selected with opposite colors, and zero otherwise. On the stretched path, the loss from the baseline is the number of unselected intermediate singleton B vertices plus the number of adjacent selected path-endpoint pairs of opposite colors (forbidden new A connectors). New private leaves never contribute loss. If both endpoints have opposite colors, the loss is at least one: either an intermediate singleton is absent or some adjacent selected pair changes color. Loss one is achievable by selecting all intermediate vertices in one endpoint's color, changing at the final segment. If the endpoints have the same color or at least one is absent, all intermediate vertices can be selected in a common color achieving zero loss. Choices on different paths are independent, and these statements also cover ell=0. Thus the exact optimized loss for every old endpoint coloring is unchanged, so the maximum score d-e-c, hence the original equality gap, is unchanged. Equivalently, alpha increases by 2s, L by s, and b by 3s.

Any cycle in the stretched graph avoids private leaves, and cannot lie entirely in the original B matching. It therefore traverses at least one entire new connector path, whose length is 2(ell+1); all internal path vertices have degree two after leaves are removed. A cycle also contains at least one edge outside that path, so its length is at least 2ell+3. Taking ell>=max(0,ceil((g-3)/2)) gives girth at least g. For fixed g this is a linear-size modification (also polynomial if ell is polynomial in the formula size). This proves the stronger corollary without a change in the one-unit hardness gap.

The coNP membership proof remains the explicit invariant calculation and a colored selection with positive score; the subclass requirements, including fixed girth and degree bound, are polynomially recognizable. The high-girth result does not require the B singleton cliques to be excluded; only the un-stretched case has a pure matching skeleton.

## 6. Unrestricted membership in coNP: polynomial candidate-partition extraction

**Full complexity theorem.** Equality recognition for arbitrary finite simple connected graphs (n>=3) is coNP-complete. The preceding sections establish hardness even on highly restricted graphs. Here we give a polynomial preprocessing algorithm that extracts a single candidate partition for the original characterization, or proves non-equality immediately; all remaining non-equality certificates are just one violated multiplicity inequality. In particular no NP oracle for computing the unrestricted independence or leaf number is needed.

### Structural lemma: the induced graph of cut vertices is chordal

Suppose G is an equality graph and choose any maximum independent set A. We use the necessary part of the [original constructive proof](multiplicity-construction-agent14.md): B=V minus A is a union of cliques C_1,...,C_m, every vertex of B is cut, and each vertex of A meets at most two of these cliques. Let Q be the connected multigraph on the cliques, with one edge for each vertex of A meeting two cliques. Parallel edges represent distinct connectors.

A vertex a in A meeting just one clique is not cut: deleting it leaves all B cliques joined by Q and all remaining A vertices still attached. A vertex a in A meeting two cliques is cut if and only if its edge is a bridge of Q. Indeed G minus a is connected exactly when the quotient with that one edge removed is connected. Thus if C denotes the full set of cut vertices of G, G[C] consists of B together with the A vertices corresponding to the bridge edges of Q. These bridge edges form a forest on the clique skeleton.

We prove directly that G[C] admits a perfect elimination ordering (an ordering in which each vertex's remaining neighbors form a clique). Work in a component of this bridge forest. An isolated clique can be eliminated in any order. If a clique D is a leaf of a nontrivial forest component, with unique incident bridge connector a, first eliminate those vertices of D not adjacent to a. Their remaining neighbors lie in D and are a clique. Then eliminate the remaining vertices of D: each sees a together with a subset of D, all pairwise adjacent, so is simplicial. Now eliminate a, whose remaining neighbors are a subset of the adjacent clique. Repeat on the smaller forest. This eliminates every vertex of G[C] and proves the lemma (a graph admitting such an ordering is chordal). The proof includes disconnected induced cut graphs and singleton cliques.

### Polynomial preprocessing

For any connected input G of order n>=3, perform the following steps.

1. Compute the cut set C and the noncut set U=V minus C. If U is not independent, reject equality. Necessity follows because B is all cut in every equality partition.
2. Seek a perfect elimination ordering of G[C] by repeatedly removing a simplicial vertex (checking whether its current neighbors form a clique). If no such vertex exists at some step, reject. On an equality graph the structural lemma ensures this procedure succeeds: an induced subgraph of a graph with a perfect elimination ordering has one by restriction, so deleting any simplicial vertex cannot destroy the property. Direct neighbor-clique tests give a polynomial implementation; no chordality theorem or external algorithm is needed.
3. Set H=G[C minus N(U)], where N(U) denotes vertices adjacent to U. The computed ordering restricts to a perfect elimination ordering of H. Find a maximum independent set J of H by scanning this restricted ordering and, whenever a vertex remains, choosing it and deleting its closed neighborhood from the current H. To justify optimality: a simplicial vertex v has a clique of neighbors; a maximum independent set either contains v, contains exactly one neighbor that can be replaced by v, or could be enlarged by v. Thus some maximum independent set contains v, and induction gives optimality after deleting its closed neighborhood. At each step the first remaining vertex is simplicial by the restricted ordering. Consequently A=U union J is a maximum independent set among all independent sets containing U.
4. Put B=V minus A. If B is empty, if its induced components are not cliques, or if an A vertex meets more than two of them, reject. (All B vertices are already cut by construction, and quotient connectivity follows from G connected.) Otherwise retain this single A and the clique components of B.

All steps are polynomial in n, even with elementary implementations. If G is an equality graph then every maximum independent set contains U by the original necessity theorem. Hence the set A selected in step 3 is an unrestricted maximum independent set, not just a constrained one. The necessity theorem holds for *every* maximum independent set, so none of the structural checks can reject a true equality graph, irrespective of how ties were broken in steps 2 and 3.

### The residual certificate and correctness

If preprocessing does not reject, we have an independent A and a complement B of cut vertices forming m cliques, with each A vertex meeting one or two of the cliques. The connected domination argument from Section 1 applies even without private leaves (all B are cut), so L=|A|-m+1. The bipartite coloring argument also applies verbatim, so
```
b=|A|+m+max(d-e-c),
```
with the same meanings of d,e,c as before. If no proper colored selection has d-e-c>0, then b=|A|+m. The known universal bound L>=2 alpha-b+1, together with the independent A, forces alpha=|A|. Therefore equality holds. If a proper colored selection has positive score, equality cannot hold: on any equality graph the polynomially extracted A would be an unrestricted maximum independent set and its score would be zero by the necessity theorem.

A verifier for non-equality thus runs preprocessing and accepts immediately if it rejects. Otherwise it accepts a certificate consisting of two disjoint sets R,T of B vertices, each using at most one vertex per clique, satisfying
```
|R|+|T|-m > #{a in A: N(a) meets both R and T}.
```
This is checked in polynomial time. Conversely every non-equality graph either fails preprocessing or has such a certificate, by the sufficiency argument. Hence unrestricted equality recognition lies in coNP; the reduction of Sections 2–5 gives coNP-hardness. Graphs of order at most two can be handled directly under the original convention, and disconnected/non-simple inputs can be rejected as outside the stated domain.

This also strengthens the original structural characterization: one does not need to guess an independent partition or compute alpha on a general graph. A deterministic polynomial algorithm extracts the relevant single partition for every true equality graph and reduces equality recognition to absence of a colored-set violation. The coNP-completeness theorem explains why that residual condition cannot in general be evaluated in polynomial time unless P=NP.

## 7. Scope, diagnostics, and priority

This theorem explains why the earlier finite linear multiplicity characterization need not collapse to a polynomial-time recognition algorithm. Section 6 establishes unrestricted coNP membership without needing alpha and L as inputs; the problem is therefore coNP-complete both generally and on the stated restricted classes. It does not replace the full structural characterization or establish a distinct original solution count.

[Diagnostic](../sims/check_equality_recognition_agent14.py) enumerates all colored selections on three tiny formulas, independently enumerates truth assignments, and checks the exact maximum score against satisfiability. Results (p,q,|A|,m,score): (1,1,17,3,1), (1,2,27,4,0), (2,2,32,5,1). The larger exploratory four-clause brute-force test for the triangle construction was stopped by its runtime limit, and is not part of that diagnostic. The [edge-only diagnostic](../sims/check_edge_equality_recognition_agent14.py) uses exhaustive backtracking over all nonempty proper colored pair states with the root fixed and h=0 (the exact positive-score condition), independently comparing truth assignments. Four fixed formulas (including the four-clause contradiction) and 200 seeded small formulas PASS, comprising 190 SAT and 10 UNSAT among the seeded cases. The [bounded-degree diagnostic](../sims/check_bounded_equality_recognition_agent14.py) additionally checks the bounded-occurrence transformation and relay coloring on two fixed and 20 seeded small formulas (19 SAT/1 UNSAT seeded), and explicitly constructs stretched graphs with ell=0,1,3, respectively 306,792,1764 vertices, girth 3,5,9 and maximum degree eight. A larger exploratory four-clause test after occurrence splitting timed out; it is not included in the diagnostic. The [general preprocessing diagnostic](../sims/check_general_equality_recognition_agent14.py) checks the new deterministic candidate extraction and residual certificate on all 994 connected atlas graphs of orders 3–7 against direct brute force of alpha, b and connected domination: 23 equality graphs accepted; 958 non-equality graphs rejected by preprocessing, and the remaining 13 have a residual violating colored selection. All analytic arguments above are independent of these checks.

A scoped search on 2026-12-03 for DeLaViña–Waller equality recognition, induced bipartite order, and complexity returned the [original paper](https://www.combinatorics.org/ojs/index.php/eljc/article/view/v15i1r33) and a recent [external record entitled Bipartite equality in the spanning-tree leaf bound of DeLaViña and Waller](https://open-research-index.vercel.app/r/palomar/PALOMAR-2026-11-28-000026), dated November 28, 2026. Its full text could not be retrieved. The title alone suggests overlap with the bipartite subfamily, not necessarily the general characterization or this complexity result. Do not infer either novelty or priority from the limited search. Independent review and exact comparison remain necessary.
