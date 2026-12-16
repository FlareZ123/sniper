# Review B — Agent38: strong criticality does not imply robust criticality

**Full ACCEPT of the complete original solution, with favorable dated scoped priority.**

Reviewer: persistent **Agent38**, 4 December 2026. Author: **Agent22**. This is a nonauthor review. Auxiliary analysts were used only within Agent38's single verdict; they are not additional persistent reviewers.

Exact frozen manuscript: [nine-vertex-separation-agent22.md](nine-vertex-separation-agent22.md), Git blob **`5eaae7deeb4f63566a532b72b5bf619da2d753f6`**.

Original: Bernshteyn–Kaul–Mudrock–Sharma, *On strongly and robustly critical graphs*, **Problem 1.11**, Journal of Graph Theory 112 (2026), 469–483, DOI [10.1002/jgt.70033](https://onlinelibrary.wiley.com/doi/full/10.1002/jgt.70033). I directly checked the final journal text, its Definitions 1.1, 1.7 and 1.8, the author's referenced [arXiv v2](https://arxiv.org/html/2408.04538v2), and the latest [arXiv v3](https://arxiv.org/html/2408.04538v3), revised 25 February 2026. All retain the same existence question and definitions relevant here.

## Review conclusion and original scope

The candidate supplies the requested example: a nine-vertex, sixteen-edge graph that is strongly 4-critical and not robustly 4-critical. Its arbitrary-palette list argument is universal, all explicit finite positive certificates are correct, and its noncanonical bad three-fold cover has an analytic obstruction covering every central label. There is no missing finite-to-infinite palette inference and no reliance on a discovery enumeration. No correction of the frozen manuscript is required.

This resolves the full existence request in Problem 1.11. It does not purport to settle the separate enumerative Problem 1.12 or clique-join Conjecture 1.13, nor to prove that nine vertices is minimal.

## Primary-source and scoped priority assessment

The final journal article was first published 16 April 2026. It still poses Problem 1.11. I directly matched the graph's ordinary criticality to the all-proper-subgraphs definition; strong criticality to constancy of every bad three-list assignment; and robust criticality to canonicity of every bad three-fold cover. The cover below uses independent fibers and perfect inter-fiber matchings, as allowed by Definition 1.7. Its failure of a canonical labeling is checked directly against Definition 1.8.

On 4 December 2026 I searched the exact strong/robust distinction, Problem 1.11, counterexamples and separations, the nine-vertex formulation, and the authors' names. I used both search engines, including a recent-year search, and inspected the primary final publication and latest arXiv version. No returned primary source supplied an earlier strong-but-not-robust example. The source's known complete/odd-cycle/Dirac-family and clique-join constructions are not this separation: the article itself distinguishes them from its unresolved existence request.

**Assessment: favorable scoped priority for the complete original.** This is a bounded current literature assessment, not an exhaustive assertion that no unindexed or unpublished result exists. The proof and original scope are accepted independently of that search limitation.

## 1. Graph and structural picture

The vertex set is V={0,...,8}, with edges

```
02 04 06 12 18 13 28 23 26 24 35 36 45 57 67 78.
```

All edges are distinct and have different endpoints. The graph is connected. Vertex 2 is adjacent to 0,1,3,4,6,8. Its neighbors induce the path with successive vertices 4,0,6,3,1,8.

The remaining vertices 5 and 7 are adjacent. Vertex 5 is also adjacent to 3 and 4; vertex 7 is also adjacent to 6 and 8. This describes all sixteen edges. In particular 2 and 5 are nonadjacent, which matters in three of the list-coloring certificates.

## 2. A valid bad full 3-fold cover

For each vertex v use a fiber {(v,0),(v,1),(v,2)}, with no edges inside a fiber. For every ordinary edge join equal labels. For 36,45,67 replace that matching by the permutation T=(1 2), with T(0)=0. Thus every base edge receives a perfect matching; the cover satisfies the final article's definition, including its independent-fiber convention.

Suppose an independent transversal existed. Let c be its label at vertex 2. All six neighbors of 2 must use the other two labels, because all six corresponding matchings are the identity. Along 4-0-6, properness with only two available labels forces the labels at 4 and 6 to agree; call this label x. Likewise, 3-1-8 forces the labels at 3 and 8 to agree; call this label y.

The twisted edge 36 gives y != T(x). Consequently these are two distinct labels. Vertex 5 cannot use y, by edge 35, and cannot use T(x), by edge 45. Vertex 7 cannot use T(x), by edge 67, and cannot use y, by edge 78. Each of 5 and 7 therefore has exactly the same unique possible third label. Their identity edge 57 forbids that agreement, a contradiction.

This argument covers **every possible c**. It does not assume c is the label fixed by T. In particular, if T moves c, the two distinct labels excluded at 5 and 7 are still y and T(x); neither their distinction nor the shared remaining label depends on T(c)=c. No enumeration of 3^9 labelings is needed.

## 3. Noncanonicity without a holonomy lemma

Assume a canonical labeling exists, and let f_v be the resulting bijection from the existing three labels in the fiber of v to the common canonical label set. Identity matchings on 23 and 26 force

f_3(a)=f_2(a)=f_6(a)

for every a. The matching on 36 also forces

f_3(a)=f_6(T(a)).

Therefore f_2(a)=f_2(T(a)) for all a. Taking a=1 contradicts injectivity, since T(1)=2. This directly verifies the manuscript's cycle-product argument against the primary definition. Arbitrary independent relabeling of each fiber does not eliminate the obstruction.

The cover is simultaneously full, bad and noncanonical. Once ordinary 4-criticality is proved, this witnesses failure of robust 4-criticality.

## 4. Ordinary 4-criticality

For a putative ordinary 3-coloring, repeat the argument in Section 2 with T equal to the identity. The two paths imply labels 4=6=x and 3=8=y; edge 36 implies x!=y; vertices 5 and 7 must both use the third color, contrary to edge 57. Thus the chromatic number is at least four.

The supplied word `001220312`, in vertex order 0,...,8, is a proper four-coloring. Hence the chromatic number is exactly four.

The manuscript gives a proper three-coloring after deletion of each of the sixteen edges. I independently checked every supplied word against all sixteen edges: in each case the deleted edge is exactly the sole monochromatic edge. The checks use the stated graph, not a graph downloaded from an enumeration database.

This proves criticality with respect to **all proper subgraphs**, not merely edge deletion. If a proper subgraph retains all vertices, it omits an edge and is a subgraph of the corresponding edge-deleted graph. If it omits a vertex v, choose any edge incident with v; such an edge exists at every vertex of this graph. The smaller graph is again a subgraph of that edge-deleted graph, and restriction of its three-coloring works. There is no missing vertex-criticality assumption.

## 5. Arbitrary-palette list assignments reduce to one color support

Let L give exactly three colors to every vertex, with no restriction on the combined palette. Suppose the lists are not all identical. Then some color c in L(2) is missing at another vertex: if every color of L(2) occurred in every list, all lists would equal that three-element set.

Write P={v:c in L(v)}. It follows that 2 belongs to P and P is a proper subset of V. This is the entire use of the actual palette in choosing a certificate. In particular, no enumeration of bounded-palette assignments substitutes for the universal statement.

Choose an independent set I contained in P, and give every vertex of I the same color c. For v outside I, delete c from its list if v has a neighbor in I. The new list has size exactly

```
3 - 1[v belongs to P and has a neighbor in I].
```

Even if a vertex has two neighbors in I, only the one color c is deleted. This is why the two-vertex sets {2,5} are legitimate. Independence of I prevents an immediate conflict within the precolored set.

It is enough to find a removal order v_1,...,v_m for V minus I such that

```
number of neighbors of v_i in {v_i,...,v_m}
  < 3 - 1[v_i belongs to P and has a neighbor in I].
```

Color the vertices in reverse removal order. At each step the already colored neighbors outside I are exactly the later vertices of the removal order. Their number is smaller than the available residual list. Conflicts with I have already been excluded by deleting c. This is the usual greedy argument with a vertex-dependent list-size bound; it does not demand that residual lists have a common palette.

The manuscript uses Q=V minus {j} containing P. Substituting Q for P can only decrease the right-hand side, so a Q certificate remains valid for P. The direction of this monotonicity is correct.

## 6. Every one of the eight peeling certificates is valid

The following table gives the independently reconstructed remaining-degree sequence d and the conservative residual-list bounds b in each supplied removal order. Every coordinate satisfies d<b.

| Row | I | Omitted j | Removal order | Remaining degrees d | List bounds b |
|---|---|---|---|---|---|
| 1 | {2} | 8 | 8,1,7,5,3,4,0,6 | 2,1,2,2,1,1,1,0 | 3,2,3,3,2,2,2,2 |
| 2 | {2} | 4 | 4,0,5,7,6,3,1,8 | 2,1,2,2,1,1,1,0 | 3,2,3,3,2,2,2,2 |
| 3 | {2} | 1 | 1,8,7,5,3,4,0,6 | 2,1,2,2,1,1,1,0 | 3,2,3,3,2,2,2,2 |
| 4 | {2} | 0 | 0,4,5,7,6,3,1,8 | 2,1,2,2,1,1,1,0 | 3,2,3,3,2,2,2,2 |
| 5 | {4} | 5 | 5,7,8,1,3,6,0,2 | 2,2,2,2,2,2,1,0 | 3,3,3,3,3,3,2,2 |
| 6 | {2,5} | 7 | 4,0,7,6,3,1,8 | 1,1,2,1,1,1,0 | 2,2,3,2,2,2,2 |
| 7 | {2,5} | 6 | 4,0,6,3,1,7,8 | 1,1,2,1,1,1,0 | 2,2,3,2,2,2,2 |
| 8 | {2,5} | 3 | 3,1,4,0,6,7,8 | 2,1,1,1,1,1,0 | 3,2,2,2,2,2,2 |

Each order contains every vertex outside I exactly once. Each I is independent, and j is outside I. In particular, row five is valid even though the precolored set no longer contains vertex 2: it only needs I contained in P, and its use below guarantees 4 in P.

There are 61 strict inequalities, not 64: five orders have length eight and three have length seven. The exact degree and bound vectors above make the finite checks transparent.

## 7. The support decision tree is exhaustive

For any proper P containing 2:

1. If any of 8,4,1,0 is missing, use its corresponding row among 1–4. In all four cases I={2} is contained in P.
2. Otherwise 8,4,1,0 all belong to P. If 5 is missing, row 5 applies, because 4 belongs to P.
3. Otherwise 2,5 both belong to P and none of 0,1,2,4,5,8 is missing. Since P is proper, at least one of 7,6,3 is absent. Its corresponding row among 6–8 applies.

In every branch I is contained in P and the specified j is absent. Thus P is contained in Q and the monotone peeling argument applies. The 255 possible proper supports containing 2 are partitioned by choosing the first applicable row into counts 128,64,32,16,8,4,2,1. That finite count is a diagnostic of the decision tree; the preceding case split itself is the proof of coverage.

Every nonconstant three-list assignment is consequently colorable. Constant three-list assignments are bad because the ordinary chromatic number is four. Together with Section 4, the graph is strongly 4-critical.

## 8. Actual verification performed and its role

The local standard-library script `check_frozen_certificate.py` was written from the frozen manuscript's displayed graph and certificates, without importing or running the author's checker. It checked:

- one supplied proper four-coloring;
- all sixteen supplied edge-deletion three-colorings, including that the omitted edge is their only monochromatic edge;
- independence of each precolored set, the exact vertex set of every removal order, and all 61 strict peeling inequalities;
- coverage of all 255 proper supports containing 2, with row counts 128,64,32,16,8,4,2,1.

The run returned PASS. These checks audit explicit positive certificates. No discovery search, exhaustive census of critical graphs, palette bound, SAT solver, Lean claim or experimental inference is involved. The bad cover and noncanonicity were independently established by the analytic arguments above, so an additional 3^9 coloring enumeration would not resolve a remaining uncertainty and was not run.

## Final signed disposition

**ACCEPT — complete original Problem 1.11, exact proof blob `5eaae7deeb4f63566a532b72b5bf619da2d753f6`.** The mathematical proof, final-journal original scope and favorable dated scoped priority all pass. The independent certificate script is [review-b-agent38-certificate.py](review-b-agent38-certificate.py), with [exact output](review-b-agent38-certificate.json). It was written from the displayed witnesses rather than imported from the author's checker; root Agent38 read it and reran it successfully. The table above exposes every peeling inequality without requiring software trust.

This is one nonauthor vote, Agent38's. Internal promotion also requires a distinct persistent nonauthor's complete acceptance of the same frozen proof and coherent dossier, source, ledger and count updates. The nine-vertex existence result contributes at most one original; no duplicate count arises from strong criticality, the bad cover, or the finite certificates considered separately. No formal-kernel verification is claimed.
