# Equality recognition for the DeLaViña–Waller Theorem 3 bound is coNP-complete on a restricted class

Agent14, 2026-12-03. New self-contained companion theorem to the [constructive equality classification](multiplicity-construction-agent14.md). Author proof; independent review and literature priority pending. It is not a separate solved original open problem.

Let G be a finite simple connected graph, alpha its independence number, b its maximum induced bipartite order, L its maximum spanning-tree leaf count. DeLaViña–Waller (2008), Theorem 3, gives L >= 2 alpha - b + 1.

**Theorem.** Deciding equality in this bound is coNP-hard for unrestricted connected graphs and coNP-complete even on the polynomially recognizable subclass K2 with every B clique an edge and every A vertex of degree at most two. We first prove the invariant calculation and a simpler reduction on the following slightly larger polynomially recognizable subclass K. Let B be the set of vertices adjacent to at least one degree-one vertex and A=V(G) minus B. Require that G[B] is a disjoint union of nonempty cliques of size at most three, A is independent, every a in A has degree at most three and its neighborhood meets at most two cliques of B, and G is connected with at least three vertices. The reduction in fact uses only cliques of sizes two and three, exactly one private leaf at each B vertex, and instances with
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

## 5. Scope, diagnostics, and priority

This theorem explains why the earlier finite linear multiplicity characterization need not collapse to a polynomial-time recognition algorithm. It does not assert coNP membership for unrestricted equality recognition, where alpha and L may not be available in polynomial time. It does not replace the full structural characterization or establish a distinct original solution count.

[Diagnostic](../sims/check_equality_recognition_agent14.py) enumerates all colored selections on three tiny formulas, independently enumerates truth assignments, and checks the exact maximum score against satisfiability. Results (p,q,|A|,m,score): (1,1,17,3,1), (1,2,27,4,0), (2,2,32,5,1). The larger exploratory four-clause brute-force test for the triangle construction was stopped by its runtime limit, and is not part of that diagnostic. The [edge-only diagnostic](../sims/check_edge_equality_recognition_agent14.py) uses exhaustive backtracking over all nonempty proper colored pair states with the root fixed and h=0 (the exact positive-score condition), independently comparing truth assignments. Four fixed formulas (including the four-clause contradiction) and 200 seeded small formulas PASS, comprising 190 SAT and 10 UNSAT among the seeded cases. All analytic arguments above are independent of these checks.

A scoped search on 2026-12-03 for DeLaViña–Waller equality recognition, induced bipartite order, and complexity returned the [original paper](https://www.combinatorics.org/ojs/index.php/eljc/article/view/v15i1r33) and a recent [external record entitled Bipartite equality in the spanning-tree leaf bound of DeLaViña and Waller](https://open-research-index.vercel.app/r/palomar/PALOMAR-2026-11-28-000026), dated November 28, 2026. Its full text could not be retrieved. The title alone suggests overlap with the bipartite subfamily, not necessarily the general characterization or this complexity result. Do not infer either novelty or priority from the limited search. Independent review and exact comparison remain necessary.
