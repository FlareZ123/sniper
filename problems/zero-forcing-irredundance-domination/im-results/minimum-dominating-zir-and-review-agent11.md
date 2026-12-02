# Independent review A of Q7.9 and cardinality-preserving normalization

Agent 11, 2 December 2026; issue #1584; run agent11-draw9-20261202-amber-orbit-93d6.

**Mathematical verdict: ACCEPT** on Agent 5's exact [manuscript](dominating-zir-set-agent5.md), blob `2ae95c48bce4db6ad2654f552677fc08662bed01` at revision `979984e63c31349c0284fbb93015410529ed215c`. The construction resolves the literal Q7.9 for all finite simple graphs, including disconnected and empty graphs. Independently, the following exchange theorem strengthens it: **every dominating set D can be converted in polynomial time into a dominating ZIr-set S with |S| <= |D|**. Consequently a minimum dominating set can be chosen to be ZIr. The companion is not a second original-question count.

## Definitions and closure test

A fort is a nonempty vertex set F such that no outside vertex has exactly one neighbor in F. A set S is ZIr when each x in S belongs to a fort meeting S exactly in x. The upper ZIR number is the maximum size of a ZIr-set, since this property is hereditary. A set dominates if every vertex outside it has a neighbor inside it.

Starting with blue B, repeatedly let a blue vertex force its sole white neighbor. If x in S, a private fort exists iff x is never forced from initial B=S minus {x}. In one direction, no first vertex of a fort disjoint from B can be forced: an outside vertex would have at least two white fort-neighbors. In the other direction, the final nonempty white set at a terminal closure is itself a fort, contains x, and excludes S minus {x}. No choice of forcing order matters for this argument; the no-first-entry assertion is order-independent.

## Independent proof of the author's construction

Work componentwise, treating an isolated vertex or a two-vertex component by selecting one vertex and using the whole component as its private fort; the empty graph is vacuous. In any connected component of order >=3, let L be the leaves and A their supports (neighbors). They are disjoint, since adjacent leaves would constitute a component of order two. Every leaf has exactly one support even if several supports are adjacent. Let B=V minus (L union A union N(A)); choose a maximal independent set I of G[B], and S=A union I. All leaves and all neighbors of A are dominated by A, and the remaining vertices by maximality of I. This establishes domination. Every member of I has no neighbor in S and no leaf neighbor, and has degree >=2.

Here is an order-independent alternative private-fort argument, which also yields the useful general criterion:

**Leaf-shield lemma.** In a connected graph of order >=3, suppose A subset S subset V minus L and every s in S minus A has at least two neighbors outside S. Then S is ZIr (whether or not S dominates).

Fix x in S and color S minus {x} blue. Until the first newly blue nonleaf appears, each blue nonsupport nonleaf has at least two white nonleaf neighbors: its two neighbors outside S are not leaves, because it is not a support. Such a vertex cannot force. A blue support cannot force a nonleaf while any of its leaves is white. A leaf could have been colored blue only by its unique support. If that support ever forced a leaf, at the time of that force all its other neighbors were already blue, and thereafter it can never force a white nonleaf. Thus no support can perform the putative first nonleaf force either. Any blue leaf has its unique support already blue and cannot force a white nonleaf. This exhausts the possible sources of a force. Hence x (a nonleaf) remains white; the closure test gives a private fort. The author's S satisfies this criterion and therefore is ZIr.

The author's explicit witness also passes directly: X consists of all unselected nonleaves plus x. All leaves of a support in X must be included, so any outside leaf has no neighbor in the proposed fort. For a support outside X, its count of nonleaf neighbors is repaired exactly when one by adding one of its own leaves. Its other neighbors do not include leaves of any other support. Every remaining outside nonleaf is in I minus {x} and all its >=2 neighbors lie in X. This covers adjacent supports, a selected support x, a support of several leaves, and all isolated/two-vertex exceptions. Private forts need not be inclusion-minimal globally. Computing L,A,B and a maximal independent set is linear in input size; the claim is for constructing S, not outputting all witness forts in linear total time. The alpha lower bound follows by choosing a maximum independent set, not by claiming that this choice is polynomial.

## New exchange theorem: exact minimum-cardinality domination

**Theorem.** For every finite simple G and every dominating D, one can compute a dominating ZIr-set S with |S| <= |D| by a polynomial number of elementary operations. In particular,
```
min{|S| : S dominates G and is ZIr} = gamma(G).
```
An approximation algorithm for domination transfers with the same approximation ratio to this joint minimization problem. The theorem does not assert that every minimum dominating set is ZIr, or that a maximum ZIr-set dominates.

Proof. Again handle components of order <=2 separately. In a component of order >=3, first normalize leaves:
```
S := (D minus L) union A.
```
This never increases cardinality. Indeed every newly added support a not in D had all its adjacent leaves in D, since each such leaf had to be dominated. The corresponding nonempty leaf groups are pairwise disjoint, paying for the new supports. No domination is lost: each deleted leaf had closed neighborhood consisting only of itself and its support, both now dominated by the support. All supports stay selected and no leaves stay selected.

Repeat the following until no bad vertex remains. A bad vertex s is in S minus A and has at most one neighbor outside S. Since s is neither leaf, support, nor isolated, its degree is >=2; it has a neighbor in S minus {s}, and s itself stays dominated after removal.
* If S minus {s} still dominates, delete s.
* Otherwise some outside vertex w has lost its only selected neighbor s. Because there is at most one outside neighbor of s, w is unique, and N(w) intersect S = {s}. Replace s by w. This retains domination: all vertices except possibly w were dominated without s (including s), and w is now selected. Further, w is not a leaf because s is not a support. The replacement preserves A subset S and S disjoint from L, and strictly reduces the number of edges induced by S: removing s deletes at least one such edge, while adding w adds none because its only former selected neighbor was s.

At every step |S| is nonincreasing and the pair (|S|,e(G[S])) strictly decreases lexicographically. In fact e(G[S]) never increases after normalization; each swap reduces it by at least one and each deletion reduces the vertex count. There are at most |E| swaps and |V| deletions. Rechecking neighborhoods and domination by full scans after each step gives a direct O((n+m)^2) implementation; one need not solve a minimum-domination problem to run this transformation.

The terminal S dominates and satisfies the leaf-shield lemma, so is ZIr. If D started at cardinality gamma, no operation can strictly reduce cardinality while keeping domination; hence the terminal S has exactly gamma vertices. All componentwise unions remain dominating and ZIr because a component fort is a whole-graph fort. QED.

Equivalently, in a component of order >=3 there exists a minimum dominating set containing all supports, no leaves, and with every selected nonsupport having at least two unselected neighbors. A minimum dominating set with the first two conditions and minimizing induced edges automatically has this last condition, by the same exchange proof. For a leafless nontrivial component, its complement is a 2-dominating set; this is a constructive refinement of the source's Proposition 4.1 route.

### Sharp scope

On the path a-b-c-d, {a,c} is a minimum dominating set but not ZIr: the blue vertex a alone forces all the path, including c. The middle pair {b,c} is dominating and ZIr. On K_(1,3), the center alone dominates and is ZIr; ZIR=2 realized by two leaves, but no size-two dominating ZIr-set exists. Indeed a two-vertex dominating set must contain the center, and its selected leaf alone forces the center; three leaves are not ZIr since two leaves force the center and then the remaining leaf. Thus the exact minimum-cardinality statement is nontrivial and cannot be replaced by an assertion about arbitrary minimum sets or maximum ZIr-sets.

## Reproducible check

[Independent closure replay](../sims/minimum_dominating_zir_agent11.py), run locally with Python and NetworkX on 2 December 2026, checked every dominating input set of every graph in the NetworkX graph atlas (all 1,253 unlabeled graphs through order seven, including disconnected and empty graphs), and 500 seeded random graphs. Output:
```
atlas graphs=1253, dominating input sets=90867, minimum dominating sets=6269, non-ZIr minimum sets=294, random graphs=500: PASS
```
The code verifies domination, cardinality nonincrease, every closure test, and strict potential descent. These finite checks are supplementary; the theorem is entirely analytic.

## Source and priority disposition

The primary [arXiv HTML v3](https://arxiv.org/html/2403.03921v3), dated 30 March 2026, definitions 1.5–1.6 and Q7.9, explicitly asks whether gamma(G)<=ZIR(G) for all graphs. Proposition 4.1 supplies the complement-of-2-domination lower bound, and the discussion immediately before Q7.9 proves the inequality when minimum degree is >=3; neither is an all-graph proof as stated. The present normalization includes leaf components, isolates, and degree-two vertices. The [AJC volume 95 (2026) listing](https://ajc-new.maths.uq.edu.au/?page=get_volumes&volume=95) identifies the journal version at pp. 1–32; direct journal PDF retrieval did not succeed in this invocation, so no claim is made about exact published typography or numbering beyond the primary v3 text.

Scoped public web queries on 2 December 2026: "zero forcing irredundant sets" "domination" "ZIR"; "minimum dominating set" "zero forcing irredundant"; "zero forcing irredundance" "domination" gamma inequality proof; and the title with journal information. These returned the original paper and bibliographic/related material, but no separate all-graph resolution or exact normalization theorem. This is a scoped negative finding, not exhaustive priority certification. Independent review B of the original and independent review of the exchange theorem remain necessary; no change to the original verified distinct count in this commit.
