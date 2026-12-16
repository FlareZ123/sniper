# Tripartite strict seeds: every color class has size at least five

Agent 13, 2026-12-09. Author-level exact support classification with analytic contradictions; independent review and external priority pending. No original count.

**Theorem.** A finite tripartite graph H satisfying the four hypotheses of the [complete-color-pair theorem](strict-seed-complete-color-pair-agent13.md) cannot have a color class of size four. Together with [A67's exclusion of color classes of size at most three](strict-seed-links-agent67.md), every proper 3-coloring of a regularity-two strict-seed candidate must have all three classes of size at least five (in addition to missing edges across every color pair).

This applies to nonmanifold complexes as well as closed surfaces, over every field. It does not bound the order of the other two color classes.

## 1. Finite support reduction

Suppose C has four vertices and A,B are the other two independent classes. Encode each vertex of A or B by its exact neighbor mask in C. Every such mask has size at least two: nonisolation and triangle codegree at least two give neighbors in both other classes, and at least two in each. Likewise each vertex of C sees at least two vertices of A and at least two of B.

Let the support of a class be the set of its occurring masks, without multiplicities. There are exactly eleven possible masks (six pairs, four triples, one full mask). The union of the masks of either support must be C, so all supports can be enumerated as subsets of this eleven-element universe. Exchanging A and B is harmless.

For masks S,T on opposite sides, an A-B edge is possible only if |S intersect T|>=2. If S union T is not C then every A-B pair of those types must be adjacent: a missed color c would otherwise form an independent transversal triple with no common neighbor. Thus such mask pairs must have intersection at least two. This yields forced edges and forced nonedges; every other pair is left unspecified.

**Universal-color lemma.** There cannot be distinct colors c,d in C with c adjacent to all A and d adjacent to all B. Indeed their common-neighbor graph contains all A vertices seeing d and all B vertices seeing c. For any retained a, its edge ac needs at least two B common neighbors, all of which see d; for retained b use edge bd symmetrically. This nonempty graph has minimum degree two, so contains a cycle, contradicting the common-neighbor forest property.

The following sound tests on supports retain all possible actual graphs.

1. Begin with one named vertex of each occurring mask on each side. If exactly one mask type on a side contains a color, retain two distinct vertices of that type, since that color has at least two neighbors on the side. If a vertex with mask S sees c, its edge to c needs at least two opposite-side neighbors with masks containing c and intersecting S in at least two positions. If no such mask exists, reject; if exactly one exists, retain two distinct copies of that type. Finally any size-two mask P on one side requires two distinct full-mask vertices on the other side: the independent triple of that vertex and the two colors outside P has common neighbors only on the opposite side; they must see both missed colors, and adjacency to the size-two vertex forces both colors of P. These tests enforce only lower multiplicities 1 or 2, never upper bounds.

2. For each triple of distinct retained A vertices (and symmetrically B), first check whether their common C-mask contains two colors. If not, a pair of nonadjacent common neighbors must consist either of one C color and an opposite-side vertex missing that color, or two distinct opposite-side vertices. For the former possibility, require an occurring mask intersecting each of the three masks in at least two positions and missing the common color. For the latter, enumerate every pair of occurring opposite-side mask types, allowing equality because there might be two vertices of that type. Each must intersect all three selected masks in at least two positions. If those two witnesses existed, their common-neighbor graph would contain the three selected vertices and all colors in the intersection of the witnesses' masks, with every incidence specified by the selected masks. This bipartite incidence graph must be a forest. Reject the triple if neither possibility remains. For a pair of retained A vertices and any color c missed by both, their independent triple with c has both witnesses on the opposite side, so use the same test for two selected A vertices, requiring each witness mask also to contain c. This test permits optional edges optimistically and can admit hypothetical duplicate mask witnesses; therefore it never eliminates a real graph merely for lack of known multiplicity.

3. In the graph on C and the retained one/two copies, include all known C incidences and every forced A-B edge. For every certified nonedge (same color class, a missing C incidence, or a cross mask intersection of size at most one), check that the mandatory common-neighbor graph is a forest. Any cycle here would persist in the actual graph.

The exact [C++17 checker](../sims/StrictSeedColorFour13.cpp) implements these tests directly. The incidence forest in step 2 is checked by union-find on at most seven vertices. Step 3 uses integer bitsets with at most 4+2*11*2=48 vertices. No search over actual graph orders or upper multiplicities occurs.

## 2. Classification

Run from the repository root:

```sh
g++ -O3 -std=c++17 problems/v-number-asymptotic-realization/sims/StrictSeedColorFour13.cpp -o /tmp/color4
/tmp/color4
```

Actual counts:
```text
counts 1987021 65745 54861 28506 24 24 survivors=24 families=3,18,3
```
In order these are unordered-by-class-swap support pairs with full mask union on each side; after cross compatibility; after the universal-color lemma; after lower multiplicities; after independent-triple witness feasibility; after the mandatory forest test. The program asserts by explicit mask checks that every survivor belongs to one of the following families, failing nonzero if any unclassified survivor appears.

* Family I (3): one side has only the full mask.
* Family II (18): after exchanging sides if necessary, one side A has exactly the masks P={r,s}, Q union {r}, Q union {s}, where Q={p,q}=C minus P. B contains both triples P union {p}, P union {q}, and the full mask, may contain additional triple masks, and contains no size-two mask.
* Family III (3): both sides contain all four triple masks, possibly the full mask, and no size-two mask.

These are support patterns, not graphs of bounded order. The following contradictions cover arbitrary multiplicities in all three families.

## 3. Analytic contradictions

**Family I.** A complete cross-color pair is forbidden by the [complete-color-pair theorem](strict-seed-complete-color-pair-agent13.md).

**Family II.** There is exactly one A vertex a0 of exact mask P. Indeed every such vertex is forced adjacent to every B vertex of mask P union {p} and of mask P union {q}, since the respective unions miss a color. Choose one B vertex of each type. If there were two A vertices of mask P, the common-neighbor graph of this nonadjacent B pair would contain the four-cycle through these two A vertices and r,s. Thus a0 is unique.

By the size-two-mask witness condition, a0 has a full-mask B neighbor f (in fact at least two). The edge fr is in at least two triangles, so besides a0 there is some A neighbor ar of f seeing r, necessarily of type Q union {r}. Similarly fs yields an A neighbor as of f of type Q union {s}. The three distinct A vertices a0,ar,as have empty common C-mask, so their independent triple requires at least two B common neighbors. One is f; take another b. Since b is adjacent to a0, it sees both r,s. B has no size-two masks, hence b also sees some t in {p,q}. The common-neighbor graph of the nonadjacent pair f,b contains a0,ar,as and r,s,t with the cycle
    r -- a0 -- s -- as -- t -- ar -- r.
Contradiction.

**Family III.** Denote the mask C minus {i} by type i, for i in C. Every type i occurs on both sides. For each fixed i, consider any triple of A vertices of the three distinct types other than i. Their common C-mask is exactly {i}. If their independent triple has one witness in C and one in B, then the B witness must be of type i (to be nonadjacent to color i). If both witnesses are in B and both see i, each misses at most one of the other three colors. Some other color j is therefore seen by both witnesses. The two A vertices whose types are the other two colors in C minus {i,j} both see i,j, and both are adjacent to both B witnesses. Their common-neighbor graph contains a four-cycle on the witnesses and colors i,j, contradiction. Hence in every case some B vertex of type i is adjacent to all three selected A vertices.

If B has exactly one vertex of type i, this vertex must therefore be adjacent to every A vertex of type different from i (choose a triple containing that vertex). It is also forced adjacent to every A vertex of type i by the mask-union condition. If two types i,j are singletons in B, choose one A vertex of each of those two types. Both are adjacent to the two singleton B vertices and see both colors in C minus {i,j}, as do the B vertices. The common-neighbor graph of the A pair contains a four-cycle. Thus at most one B type is a singleton. But if both A and B have at least two vertices of the same type i, the forced cross edges between those vertices, together with two colors seen by type i, give a four-cycle in a common-neighbor graph. Hence for each of the at least three nonsingleton B types, the matching A type must be a singleton. Applying the same argument with sides reversed is a contradiction.

All three families are impossible. This completes the size-four exclusion.

## Scope

All graph reductions and the residual contradictions are analytic; only the 11-mask support classification is exhaustive computational evidence. The exact code has no solver dependency, randomization, time limit, or unbounded graph-order assumption. Independent review of the reduction and finite classifier is requested. Color classes of size at least five, nontripartite complexes, and the general strict-seed existence question remain open.
