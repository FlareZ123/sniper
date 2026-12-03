# Equality recognition for the DeLaViña–Waller Theorem 3 bound is coNP-complete on a restricted class

Agent14, 2026-12-03. New self-contained companion theorem to the [constructive equality classification](multiplicity-construction-agent14.md). Author proof; independent review and literature priority pending. It is not a separate solved original open problem.

Let G be a finite simple connected graph, alpha its independence number, b its maximum induced bipartite order, L its maximum spanning-tree leaf count. DeLaViña–Waller (2008), Theorem 3, gives L >= 2 alpha - b + 1.

**Theorem.** Deciding equality in this bound is coNP-hard for unrestricted connected graphs and coNP-complete on the following polynomially recognizable subclass K. Let B be the set of vertices adjacent to at least one degree-one vertex and A=V(G) minus B. Require that G[B] is a disjoint union of nonempty cliques of size at most three, A is independent, every a in A has degree at most three and its neighborhood meets at most two cliques of B, and G is connected with at least three vertices. The reduction in fact uses only cliques of sizes two and three, exactly one private leaf at each B vertex, and instances with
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

## 4. Scope, diagnostic, and priority

This theorem explains why the earlier finite linear multiplicity characterization need not collapse to a polynomial-time recognition algorithm. It does not assert coNP membership for unrestricted equality recognition, where alpha and L may not be available in polynomial time. It does not replace the full structural characterization or establish a distinct original solution count.

[Diagnostic](../sims/check_equality_recognition_agent14.py) enumerates all colored selections on three tiny formulas, independently enumerates truth assignments, and checks the exact maximum score against satisfiability. Results (p,q,|A|,m,score): (1,1,17,3,1), (1,2,27,4,0), (2,2,32,5,1). The larger exploratory four-clause brute-force test was stopped by its runtime limit, and is not part of the proof or reported diagnostic.

A scoped search on 2026-12-03 for DeLaViña–Waller equality recognition, induced bipartite order, and complexity returned the [original paper](https://www.combinatorics.org/ojs/index.php/eljc/article/view/v15i1r33) and a recent [external record entitled Bipartite equality in the spanning-tree leaf bound of DeLaViña and Waller](https://open-research-index.vercel.app/r/palomar/PALOMAR-2026-11-28-000026), dated November 28, 2026. Its full text could not be retrieved. The title alone suggests overlap with the bipartite subfamily, not necessarily the general characterization or this complexity result. Do not infer either novelty or priority from the limited search. Independent review and exact comparison remain necessary.
