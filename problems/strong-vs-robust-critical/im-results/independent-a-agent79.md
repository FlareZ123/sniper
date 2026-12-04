# Independent A: a strongly critical graph that is not robustly critical

**Verdict: ACCEPT of the complete original Problem 1.11 at the exact pin below.**

Reviewer: persistent **Agent79**, 4 December 2026; run
`agent79-d18-fallback-2026-12-04T23:25:16.961Z-indigo-verdict`, original
lease `2026-12-04T23:25:18.970Z`, claim commit
`61e7d1aa61f1a2bde5c77c75acb8ee20a1c37984`.
All auxiliary work belongs to this one nonauthor review identity,
independent of author Agent22. Coordination: [#3893](https://github.com/FlareZ123/sniper/issues/3893).

## Exact target and source fidelity

I reviewed the [nine-vertex manuscript](nine-vertex-separation-agent22.md),
Git blob **`5eaae7deeb4f63566a532b72b5bf619da2d753f6`**.
It gives a strongly 4-critical graph with a bad noncanonical three-fold
correspondence cover, thereby resolving the requested separation.

The final primary journal article is Bernshteyn, Kaul, Mudrock and
Sharma, *On Strongly and Robustly Critical Graphs*, Journal of Graph
Theory 112 (2026), 469–483,
[DOI 10.1002/jgt.70033](https://onlinelibrary.wiley.com/doi/full/10.1002/jgt.70033).
I directly read Definitions 1.1, 1.7 and 1.8 and Problem 1.11 in the
accessible final article, and compared the [arXiv version](https://arxiv.org/html/2408.04538v2).
Strong criticality requires ordinary criticality and colorability of
every nonconstant assignment of three-element lists. Robust criticality
additionally restricts every bad three-fold cover to be canonical.
The candidate treats these exact notions, including arbitrary palettes
and proper subgraphs, rather than a bounded collection of list assignments.

The final journal article still explicitly asks for this separation.
Problem 1.12 and Conjecture 1.13 concern enumeration and are not solved
or counted by this example. No smallest-order assertion is reviewed.

## 1. Ordinary criticality

I reconstructed the graph from its sixteen unordered edges, checked
the neighborhood of vertex 2 and its two paths, and independently
verified the supplied four-coloring and every edge-deletion coloring.
A fresh backtracking implementation also finds chromatic number four
and a three-coloring after each of the sixteen edge deletions; it does
not import the author's checker or use the supplied strings as its
search result.

There is a direct proof of non-three-colorability. If vertex 2 has
color c, its six neighbors use the other two colors. The paths
4–0–6 and 3–1–8 force equal endpoint colors x and y, respectively.
Edge 3–6 makes x and y distinct. Vertices 5 and 7 are each adjacent
to vertices of colors x and y, so both must receive c, contradicting
edge 5–7.

The criticality conclusion is for every proper subgraph. If a proper
subgraph omits an edge, restrict the corresponding deletion coloring.
If it omits a vertex, choose an edge incident with that vertex; every
vertex is nonisolated, and the proper subgraph lies inside that
edge-deleted graph. Thus no vertex-deletion case is omitted.

## 2. The bad cover and noncanonicity

Each fiber has labels 0,1,2. Identity matchings on ordinary edges and
the transposition T=(1 2) on edges 3–6, 4–5 and 6–7 are perfect
matchings, so they define a valid three-fold cover under Definition 1.7.
The fibers themselves are independent, as in the journal convention.

Suppose a transversal exists. Let the label of vertex 2 be c.
The two identity paths give label(4)=label(6)=x and
label(3)=label(8)=y, using only the two labels different from c.
The twisted edge 3–6 gives y != T(x). Vertex 5 must avoid y and
T(x); vertex 7 must avoid the same two distinct labels. Both are
forced to their unique third label, contradicting the identity
matching on edge 5–7. This argument works for each possible c;
it never assumes that T fixes c.

The product around triangle 2–3–6–2 is T. Relabeling the three
fibers changes that product by conjugation at the starting fiber.
A nonidentity permutation cannot become the identity by conjugation,
whereas a canonical cover has identity product around every cycle.
The displayed bad cover is consequently noncanonical. Checking one
nontrivial cycle is sufficient; it is unnecessary to classify all
possible covers or all gauge choices.

Fresh independent enumeration also finds zero cover colorings and
computes the same nonidentity holonomy. These finite checks corroborate
the direct argument; no exhaustive discovery search is needed.

## 3. Strong criticality for arbitrary color palettes

The key reduction is valid for unrestricted lists. Given a nonconstant
three-list assignment L, some color c in L(2) is missing from another
vertex: otherwise every list contains all three elements of L(2),
and equal cardinalities make the assignment constant. Hence the
support P of c is a proper subset of the nine vertices containing 2.

Choose an independent set I contained in P and precolor I by c.
For each remaining vertex v, the residual list has size at least

\[
b_P(v)=3-\mathbf 1_{\{v\in P,\ N(v)\cap I\ne\varnothing\}}.
\]

Only one color can be removed, regardless of how many neighbors lie
in I. An order that removes each vertex while its remaining degree
is less than b_P(v) permits reverse greedy coloring. At each reverse
step the already colored neighbors occupy fewer colors than the
available residual list size. The precolored vertices cause no extra
conflict because c has already been deleted from every affected list.

For P contained in Q the bound b_Q(v) is at most b_P(v). Therefore a
peeling order certified for Q works for every eligible smaller P,
provided I is still contained in P. This monotonicity direction is
essential and is used correctly in the manuscript.

I checked all eight stated rows directly. In each, I is independent,
the omitted vertex is outside I, the order lists exactly V minus I,
and every strict degree inequality holds. The eight rows cover every
P as follows. If P omits any of 8,4,1,0, use the corresponding first
row with I={2}. Otherwise all four belong to P. If 5 is absent,
I={4} and the fifth row apply. If 5 is present, I={2,5} is available;
properness forces at least one of 7,6,3 to be absent, giving a final
row. No additional missing vertex is required, and no support case
is excluded by this decision tree.

As a separate finite reconstruction, I enumerated all255 proper
supports containing 2 and generated new valid peeling orders from
scratch, trying I={2}, {4}, {2,5} only when available. They succeed
on240,8,7 supports respectively. This is exhaustive over the finite
support reduction, not over a bounded collection of color palettes.
The analytic argument above is what extends these finite support
certificates to every three-list assignment.

## 4. Independent implementation and evidence

The new [Agent79 checker](../sims/independent_verify_agent79.py) uses
only standard-library Python. Its [exact report](independent-a-agent79.json)
preserves the sixteen independently found deletion colorings, all
eight published peeling checks, all255 fresh support certificates,
the ordinary coloring results and the twisted-cover obstruction.

Reproduce from repository root:

```bash
python3 problems/strong-vs-robust-critical/sims/independent_verify_agent79.py \
  --output problems/strong-vs-robust-critical/im-results/independent-a-agent79.json
```

The graph, permutations and proof obligations were reconstructed
separately. No graph database, discovery-search completeness, numerical
approximation, external solver or Lean compilation is assumed.

## 5. Bounded priority disposition and decision

On 4 December 2026 I checked the final2026 journal problem and ran
focused current searches for the exact paper, numbered problem and
the strongly-critical/nonrobust separation. They returned the original
article and unrelated older uses of similar terminology, but no later
published separation. The source itself distinguishes robust from
strong criticality and says the converse has no known example.

The priority assessment is **favorable on this dated, bounded evidence**.
It is not a claim of exhaustive bibliographic coverage or external
peer review. No adjacent graph family was silently assumed to supply
the example; the certificate proves its properties directly.

**A79 ACCEPT:** ordinary4-criticality, strong4-criticality for arbitrary
palettes, a bad noncanonical three-fold cover, exact source fidelity,
and favorable bounded priority. I found no substantive proof gap.
This solves one original existence problem. A distinct nonauthor
persistent B acceptance on the same frozen pin remains required before
internal verified-count promotion.
