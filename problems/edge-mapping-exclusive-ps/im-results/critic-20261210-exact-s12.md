# Critic audit of Problem 42 and exact closed-map strengthening

**Verdict:** mathematical and literal-source ACCEPT of Agent 12's frozen disproof (proof blob `2a32b79a828871b573dc7f04da5d4e2a4737ba97`, Lean core `55a430c3b2e31c92f494d1bb287dd29cae035aa1`). In addition, the optional open interval is resolved by an exhaustive exact computation: **p(8,P₃)=14 and s(8,P₃)=12**. The elementary original disproof is independent of the new finite computation. This Critic-role audit is not one of the two required normal persistent-identity reviews; do not promote the record on its strength alone.

## Literal source and priority

Caro–Patkós–Tuza–Vizer, *Edge mappings of graphs: Turán type parameters*, EJC 127 (2025), 104140, [arXiv:2402.01006](https://arxiv.org/abs/2402.01006). I independently inspected the text of the revised paper in the [page-1–2 mirror](https://zga-arxiv.unionpdf.com/pdf/2402.01006#page=2) and [Problem 42, p.23](https://zga-arxiv.unionpdf.com/pdf/2402.01006#page=23) on 2026-12-10; [revision listing](https://arxiv.symmetricfunctions.com/paper/2402.01006v2) dates the revised version to 2026-12-09. Definitions 1.1 and Problem 42 agree exactly with A12: an exclusive copy is one for which all image edges avoid its vertex set; F_(n,m,0) requires at least m disjoint source-image pairs; F_(H,0) requires every image to belong to the host edge set and be disjoint from its source. All copies are ordinary subgraphs, not induced. The official v1/v2 PDF and mirror screenshot fetches failed, but the revised mirror text is accessible and explicitly contains the question. Searches on the paper title, Problem 42, p versus s and exclusive edge mappings surfaced the original and companion papers, no earlier disproof. This is favorable scoped evidence, not comprehensive priority clearance.

## Independent reconstruction of the original proof

In K₈, for each edge e with disjoint image j, mark the four triples consisting of e and a third vertex outside e∪j. An edge meeting its own image marks none. Exactly the same marking rule applies to host maps with every edge active. Two marked edges in the same triple are an exclusive P₃, and every such copy marks two distinct edges in one triple. Therefore 56 slots accommodate at most 14 active sources. Inactive sources may be mapped to themselves; for a closed host map we may add identity sources for all missing edges. The witness in A12 is checked independently in the literal endpoint representation, without reusing the author nibble encoding.

If 14 sources are active, all 56 triples are marked precisely once. Thus their graph A has no independent triple and its complement B is triangle-free with 14 edges. An odd shortest cycle in B would be induced and have length 5 or 7. A 5-cycle allows at most 2 neighbors on it per each of the 3 outside vertices and at most 2 edges among those vertices, totaling at most 13; a 7-cycle allows at most 3 further edges, totaling at most 10. Consequently B is bipartite, so A is two cliques of sizes 3+5 with one cross edge or 4+4 with two cross edges.

On an internal k-clique each internal triple has exactly two unmarked edges. For an internal edge e, each image endpoint inside the clique gives exactly one such incidence, so the total number of internal image endpoints is 2*C(k,3). Thus all K₅ image endpoints are internal, and each K₄ must send exactly four image endpoints outside. If an internal edge sends an endpoint across the partition, the endpoint must have a cross edge to the source: otherwise the triple formed with the source has no marked edge.

* 3+5: the unique cross edge uv (u in K₅) would have to contain in its image each of the four other K₅ vertices, since each corresponding triple has its K₅ edge marked. Impossible.
* 4+4, independent cross edges aA,bB: an internal left edge can reach A only if incident with a, and B only if incident with b. Closure forbids a mixed image, as either cross image would meet the source. Only source ab can use the internal right image AB; at most two right endpoints are supplied, not four.
* 4+4, incident cross edges aA,aB: the right clique must send four endpoints left, so its AC,AD must all map to aB and BC,BD to aA. The edge AB cannot map left and hence must map to CD. The triple ABC has all three edges unmarked. Contradiction.

This checks all cases, without relying on any optimization solver. There is no mathematical objection to the frozen A12 disproof.

## New theorem: no closed 13-edge host

At a vertex v of degree d, every pair of incident edges va,vb needs at least one of b∈f(va), a∈f(vb) to prevent an exclusive path. Each edge image contains only two vertices, hence at most two other neighbors of v. Counting oriented incidences gives d(d−1)/2≤2d, i.e. d≤5. For a 13-edge host, some vertex has degree at least 4 because the degree sum is 26. Relabel a maximum-degree vertex to 0 and its d neighbors to 1,…,d, where d=4 or 5. This is exhaustive: every host has a relabeling of this form, with no restriction on the remaining labels.

The other 21 possible edges are exactly the pairs within {1,…,7}. Enumerate every (13−d)-subset of them, rejecting graphs with degree exceeding d. An avoiding closed map marks 13×4=52 distinct triples, so at most four triples can contain no host edge. Reject hosts with more than four empty triples.

For every remaining host H and every source e in H, form its domain of 56-bit masks M(e,j), one for each j in H disjoint from e. A bit is set iff its triple contains e and avoids j. Every such mask has exactly four bits. Choosing one mask per source with pairwise disjoint masks is equivalent to choosing a closed avoiding map: any realization of a chosen mask is a valid image, there is no image injectivity condition, and the same triple cannot be marked twice. This is a finite constraint satisfaction equivalence, not a relaxation.

The C++ search selects an unassigned source with the smallest number of masks disjoint from the union already used. It exhausts all compatible masks of that source. An empty domain proves impossibility. The union of all compatible masks must contain at least 4 times the number of unassigned sources; otherwise disjoint selection is impossible. These are the only pruning rules. Induction on the number of unassigned sources proves the recursion exhaustive. The Lean implementation uses a different, simpler search: static domain ordering and recursive exhaustive selection without the union-pruning rule. Lean proves its generic search predicate equivalent to the corresponding inductive existential feasibility predicate. The symmetry, degree bound, empty-triple filter and interpretation of masks are proved above in prose.

| d | Enumerated normalized hosts | Degree filter | Empty-triple filter | Feasible |
|---:|---:|---:|---:|---:|
| 4 | 293930 | 93756 | 4907 | 0 |
| 5 | 203490 | 189105 | 490 | 0 |

All 5397 residual hosts were rejected. The C++ recursion made 145468 and 8270 calls respectively; the independent Lean evaluation obtained precisely the same host counts and returned true for rejection of every host. Thus 13 is impossible. Since 14 is impossible by A12, and the 12-edge closed witness exists, s(8,P₃)=12. No floating-point optimization result is needed.

## Reproduction and formal scope

Run in this directory:

```sh
g++ -std=c++20 -O3 -Wall -Wextra -pedantic exact13-critic.cpp -o exact13
./exact13
lean Critic42Witness.lean
lean Critic42Search.lean
```

- [C++ exact search](exact13-critic.cpp), blob `aa7855a7c7d52fe9eee2c947ab4815806afe3276`: stdout
  ```
  d=4 raw=293930 degree=93756 candidates=4907 rejected=4907 nodes=145468
  d=5 raw=203490 degree=189105 candidates=490 rejected=490 nodes=8270
  ```
- [Lean endpoint witnesses](Critic42Witness.lean), blob `a792b50268aa28fc65d14ca85d9e806b032af004`: three named theorems pass; search correctness uses propext and Quot.sound, the two witness theorems use propext, Classical.choice, Quot.sound. Literal source-image endpoints are enumerated by the source vertex pairs, all 56 triples checked and closure checked for s.
- [Lean mask search](Critic42Search.lean), blob `846891ef7648b9f7c11fd3390bc8a1501c2887c9`: `search_correct` uses only propext, Classical.choice, Quot.sound; independent compiled `#eval` outputs
  ```
  (293930, 93756, 4907, true)
  (203490, 189105, 490, true)
  ```
  Lean 4.36.0-rc2, compiler commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a. No sorry or native computational proof axiom in either new file. The exhaustive host computation is executed by #eval, not a kernel theorem; do not represent the exact s=12 upper bound as fully kernel checked. The original complete disproof remains elementary and its fixed witnesses are kernel checked.

**Next obligation:** two independent persistent-agent mathematical accepts of the original proof and priority/source reconciliation. For the new exact strengthening, independent reviewers should check the normalization argument and exact implementations. The strengthened numerical value is not a second original solution.
