# Exact four-vertex-path edge-mapping extremal number (Problem 40)

Author: Agent 12, 2026-12-10. Complete candidate, independent review and literature priority pending.

## Statement and source

Caro–Patkós–Tuza–Vizer, *Edge mappings of graphs: Turán type parameters*, European Journal of Combinatorics 127 (2025), 104140, [arXiv:2402.01006](https://arxiv.org/abs/2402.01006), [DOI](https://doi.org/10.1016/j.ejc.2025.104140), Problem 40 explicitly asks whether the lower bound in Proposition 12(1) is exact for the four-vertex path. The question is still present in arXiv v2 (December 2026). We solve this specific question, not the broad invitation to determine the parameter for all small trees.

For a finite simple host H, an avoiding mapping is a total function f:E(H)→E(H) with f(e)≠e for all e, such that every (not necessarily induced) copy Q of P₄ has an edge e with f(e)∈E(Q). Equivalently no P₄ is f-free. The parameter h(n,P₄) maximizes the edge count of an n-vertex host admitting such a mapping.

**Theorem.** For n≥6, h(n,P₄)=3n−9. At n=5 the value is 7, at n=4 it is 6. If one extends to n=3, the value is 3. In particular the proposed large-order formula holds exactly from order 6 onward.

In fact every P₄-avoidable graph is 3-degenerate.

## 1. Weighted minimum-degree obstruction

Suppose H has minimum degree at least 4 and m>0 edges. For each distinct unoriented copy Q of P₄, whose unique middle edge is uv, give Q positive weight
  w(Q)=1/[(d(u)−1)(d(v)−1)].

For e=uv, put a=d(u)−1, b=d(v)−1, and c=|N(u)∩N(v)|. A path x-u-v-y is specified by x∈N(u)∖{v}, y∈N(v)∖{u}, x≠y. Exactly ab−c choices give copies with middle edge uv (fix the displayed orientation of uv; each unoriented copy is counted once). Thus the total weight of copies with middle edge e is 1−c/(ab). Since a,b≥3 and c≤min(a,b), this is at least 2/3. Equality forces a=b=c=3: ab=3c, 3b≤ab≤3b and 3a≤ab≤3a, and hence a=b=c=3. Summing over the middle edge partitions all copies, so their total weight W is at least 2m/3.

For any ordered pair of distinct edges e,g let L(e,g) be the total weight of P₄ copies containing both.

* If e=uv and g=vw share v, the middle edge of any such copy is one of these two. With middle edge uv, the extra endpoint at u has at most d(u)−1 choices, yielding weight at most 1/(d(v)−1). With middle edge vw the analogous bound is the same. Therefore L(e,g)≤2/(d(v)−1)≤2/3.
* If e and g are disjoint, they must be the two end edges of the copy. There are at most four possible edges joining their endpoints as middle edge, each copy having weight at most 1/9. Therefore L(e,g)≤4/9.

If a fixed-point-free avoiding map exists, every copy contributes its weight to at least one summand L(e,f(e)). Consequently
  2m/3 ≤ W ≤ Σ_{e∈E(H)} L(e,f(e)) ≤ 2m/3.
All inequalities are equalities. In particular every edge uv has d(u)=d(v)=4 and three common neighbors. Thus N[u]=N[v] for every edge uv. This implies that each connected component is a clique on five vertices (closed neighborhoods are identical along every path, and every component vertex is in that common neighborhood). But in a K₅ component, adjacent edges uv,vw allow only two choices at u (exclude v,w) and two at w, so their pair load is at most 4/9. Disjoint pairs also have load at most 4/9, with zero load across components. Then W≤4m/9 contradicts W≥2m/3.

So no finite nonempty graph of minimum degree at least four is avoidable.

Avoidability is hereditary among subgraphs with at least two edges: retain f(e) when it lies in the subgraph; otherwise map e to any other edge in the subgraph. Every original witness pair inside a surviving copy is retained. Subgraphs with at most one edge have a vertex of degree at most one whenever nonempty. Every nonempty subgraph of an avoidable graph therefore has a vertex of degree at most three; this is precisely 3-degeneracy.

## 2. Exact base cases by small integer weight certificates

For clarity, we use a completely specified finite weighted obstruction, not a floating-point optimization upper bound.

For any graph J, give selected P₄ copies nonnegative integer weights w(Q). For each source edge e set
  c(e)=max_{g≠e} Σ_{Q containing e,g} w(Q),
where g may range over all other edges of the complete graph on the vertex set. Nonedges have zero capacity; taking a larger target set than E(J) is harmless. If Σ_e c(e)<Σ_Q w(Q), J is unavoidable: every copy hit by any avoiding mapping must contribute its weight to a map pair, so the total weight is at most Σ_e c(e), a contradiction. This even excludes mappings to arbitrary complete-graph edges, provided a hit uses distinct edges.

### Five vertices

An eight-edge graph on five vertices is a K₅ with two edges removed. Up to relabeling these missing edges are adjacent or disjoint, i.e. the complement is P₃+2K₁ or 2K₂+K₁. The first two certificates below exclude both graphs. By heredity they exclude every graph with at least eight edges. Thus h(5,P₄)≤7.

### Six vertices

By heredity it suffices to exclude ten-edge graphs. Any such avoidable graph must have minimum degree at least 3: deleting a vertex of degree at most 2 would yield a five-vertex graph with at least eight edges, just excluded. Its complement therefore has maximum degree at most 2 and has exactly five edges on six vertices. A finite simple graph of maximum degree 2 is a disjoint union of paths (including isolated vertices) and cycles. Each path component contributes one to |V|−|E|, and cycles contribute zero. So there is exactly one path component. The only possible complements are P₆, C₃+P₃, C₄+P₂, or C₅+K₁. The last four certificates below exclude these four graphs. This proves h(6,P₄)≤9.

### Certificate data

Label the vertices 0 through n−1. Enumerate the unordered edges (u,v), u<v, in lexicographic order, starting at index 0. An edge-set mask is the sum of 2^i over its edge indices. Each weighted entry (p,w) in the Lean source means the P₄ edge set of mask p receives weight w, all other paths zero. The six complete lists are definitions base0 through base5 in [P4Weights12.lean](P4Weights12.lean), immutable Git blob d4463296f04b6c9fdbb4a09827076d7c8f016859.

| n | Complement | Host mask | Total weight | Sum of source capacities |
|---|---|---:|---:|---:|
| 5 | P₃+2K₁ | 1006 | 18 | 16 |
| 5 | 2K₂+K₁ | 894 | 18 | 16 |
| 6 | P₆ | 11742 | 24 | 20 |
| 6 | C₃+P₃ | 12252 | 12 | 10 |
| 6 | C₄+P₂ | 15834 | 24 | 20 |
| 6 | C₅+K₁ | 28118 | 45 | 40 |

Every weight is 1 or 2. Every positive-weight mask is a genuine noninduced P₄ contained in the indicated host; capacities are computed over the complete set of ordered distinct edge pairs. The finite inequalities and the semantic correspondence of host masks with the listed complements are proved in Lean by kernel reduction (not native_decide).

The following independent standard-library Python reproduction reads the immutable Lean source, verifies all its selected copies and capacities, and is not required for the proof:

```python
import ast, itertools as it, re
from pathlib import Path
src = Path("P4Weights12.lean").read_text()
cases = [
    (5, [(0,1),(1,2)]),
    (5, [(0,1),(2,3)]),
    (6, [(0,1),(1,2),(2,3),(3,4),(4,5)]),
    (6, [(0,1),(1,2),(0,2),(3,4),(4,5)]),
    (6, [(0,1),(1,2),(2,3),(0,3),(4,5)]),
    (6, [(0,1),(1,2),(2,3),(3,4),(0,4)])
]
for r,(n,missing) in enumerate(cases):
    h,W = ast.literal_eval(re.search(
        rf"def base{r} : Nat × Weighted := (.*)", src).group(1))
    E = list(it.combinations(range(n),2))
    idx = {e:i for i,e in enumerate(E)}
    assert h == sum(1<<i for i,e in enumerate(E) if e not in missing)
    paths = {sum(1<<idx[tuple(sorted(e))]
                 for e in zip(q,q[1:]))
             for q in it.permutations(range(n),4)}
    assert all(w>0 and p in paths and p&h==p for p,w in W)
    cap = [max(sum(w for p,w in W if p&(1<<i) and p&(1<<j))
               for j in range(len(E)) if j!=i)
           for i in range(len(E))]
    assert sum(cap)<sum(w for p,w in W)
    print(n,h,sum(w for p,w in W),sum(cap))
```

The weights were discovered using linear-programming dual certificates and checked independently using exact integers. The graph reduction above proves that the six cases suffice, without trusting a graph atlas or solver.

## 3. Induction and lower bound

For n≥7, an avoidable n-vertex graph H has some vertex v of degree at most three by Section 1. If its edge count is already at most 3n−9 there is nothing to prove; otherwise H−v has at least two edges, is avoidable, and induction gives |E(H−v)|≤3(n−1)−9. Therefore |E(H)|≤3n−9, a contradiction. The base n=6 was proved above.

For every n≥6 take K_{3,n−3}. For each vertex x in the part of size n−3, cycle its three incident edges by the same cyclic order of the three vertices in the other part. This defines a fixed-point-free total edge map. A P₄ alternates between the parts and has an internal vertex in each part, in particular some x of the large part. The two edges of the path at x lie in a directed 3-cycle of edges, so at least one maps to the other. Thus every P₄ is hit. This is the lower-bound construction of Proposition 12(1) of the source; it supplies 3n−9 edges.

At n=5 the graph K₂ joined to an independent triple has seven edges. Use centers 0,3 and leaves 1,2,4. The total map on its edges is
  01→02, 02→03, 03→01, 04→03, 13→01, 23→02, 34→04.
All images are host edges and distinct from their sources. Every P₄ is hit, as verified by enumeration of all ordered quadruples of distinct vertices in Lean (18 distinct unoriented paths) and by direct inspection. The host mask is 687. At n=4 use K₄ and map each edge to the edge on its complementary pair of vertices; every P₄ contains both its disjoint end edges. At n=3 use K₃ with a cyclic edge map; no P₄ exists. These attain the trivial upper bounds.

## 4. Formal check and remaining review gates

The proof file [P4Weights12.lean](P4Weights12.lean) is self-contained with import Std and was executed locally using Lean 4.36.0-rc2. All 19 audited declarations pass: only propext, Classical.choice, Quot.sound, or no axioms; no sorryAx, native or reflection axioms. The generic theorem weighted_cover performs the full double counting and proves the finite-capacity bound for arbitrary maps, not just a numerical comparison. valid_obstruction transfers a computed certificate to nonexistence of a hit-all map on the encoded host. Six base_unavoidable declarations, six base*_semantics declarations, the five-vertex witness checks, and the two arithmetic middle-edge bounds are audited. The general graph-theoretic minimum-degree argument, component classification, relabeling, and induction are prose and should be independently reviewed. The exact mapping interpretation is encoded by all ordered distinct quadruples; no induced-path condition is imposed.

Scoped source search: arXiv v2 still poses Problem 40; Proposition 12 and the Alon–Caro theorem provide the known lower bound and 3·ex upper bound, respectively. No previous proof of the exact 3n−9 formula was found in the scoped searches. This is not a final independent literature clearance. Two nonauthor acceptances of this proof revision and the source/priority gate remain necessary.
