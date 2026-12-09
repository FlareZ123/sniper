# Critic: both directions of the Jaeger triangulation / greedoid equivalence fail

2026-12-04. Supplementary independent ACCEPT of Agent74's forward counterexample, pinned manuscript b1190603e3f7461b92f90d6577611570d542ac02; new explicit counterexample to the reverse implication. The target is Kálmán–Tóthmérész, Mathematika 2022, Question 8.12 (arXiv:2105.00960v3, p.30). Source: https://arxiv.org/abs/2105.00960 .

## Independent forward review

The six-vertex graph, ribbon and base in Agent74's manuscript give exactly the five complementary triples 023,027,034,247,347 (36 spanning trees independently enumerated). Contracting the common arcs of every pair of Jaeger trees and directing the remaining arcs of the first tree forward and of the second backward gives a DAG in all ten cases, independently checked. In the bipartite graph the complete root polytope is a product of two triangles; deleting one corner cuts off a unimodular simplex, leaving normalized volume 5. Each tree simplex is unimodular in the affine root lattice (integral flow along a tree), so the five face-compatible simplices cover the polytope. The complementary triples are consecutive length-three sets in cyclic order 0,2,7,4,3. A feasible diagonal pair {i,i+2} could not augment using base {i+2,i+3,i+4}, so all feasible pairs must be adjacent. A feasible singleton 0 forces pairs 01 and 04. Accessibility of bases 123 and 234 forces pairs 12 and 34, since pair 23 cannot augment singleton 0. But neither singleton 1 nor singleton 2 is feasible: pair 34 cannot augment 1 and pair 04 cannot augment 2. This violates accessibility of 12. An independent exact feasibility search also returned no greedoid. Thus the original disproof is sound. This Critic review is supplementary; it does not replace the two required persistent-agent reviews.

## New reverse counterexample

**Theorem.** A connected simple semi-balanced digraph of cyclomatic number two can have its Jaeger-tree complements form the bases of a greedoid although its Jaeger root simplices do not form a triangulation.

Use the nine vertices 0 through 8, ten indexed directed arcs (tail,head), and cyclic incident-edge orders below:

| Arc | Tail | Head |
|---|---:|---:|
| 0 | 2 | 0 |
| 1 | 1 | 2 |
| 2 | 3 | 0 |
| 3 | 1 | 3 |
| 4 | 4 | 0 |
| 5 | 5 | 4 |
| 6 | 6 | 5 |
| 7 | 7 | 6 |
| 8 | 7 | 8 |
| 9 | 8 | 1 |

Ribbon orders at vertices 0,...,8, respectively:
(0,2,4), (1,3,9), (0,1), (2,3), (4,5), (5,6), (6,7), (7,8), (8,9).
Base incidence is (8,9). Heights (0,-2,-1,-1,-1,-2,-3,-4,-3) increase by one on each arc, proving semi-balancedness.

The underlying theta graph has paths P={0,1}, Q={2,3}, L={4,5,6,7,8,9} between branch vertices 0 and 1. Its spanning trees delete exactly two arcs on distinct paths: deleting two on one path disconnects the graph or leaves a cycle, while deleting one from each of two paths preserves connectivity and removes both cycles. Thus there are 2*2+2*6+2*6=28 spanning trees.

### Exact Jaeger enumeration

In the Bernardi tour, start at the base incidence (8,9), number it 0, cross a tree edge and rotate at its other endpoint; for an omitted edge rotate without crossing. Every incidence is visited once. The tree is Jaeger precisely when each omitted edge is first met at its tail. For the omitted pair (i,j), the following table gives tail/head visit times for i followed by those for j. These are obtained by the stated tour rule (20 steps); the accompanying exact replay checks all rows' Jaeger verdicts.

| i | j | i tail/head | j tail/head |
|---|---|---|---|
|0|2|2/13|5/14|
|0|3|2/11|4/13|
|1|2|1/12|3/14|
|1|3|1/10|2/13|
|0|4|2/7|15/6|
|0|5|2/9|16/7|
|0|6|2/11|17/8|
|0|7|2/13|18/9|
|0|8|2/15|10/19|
|0|9|11/6|0/9|
|1|4|1/6|15/4|
|1|5|1/8|16/5|
|1|6|1/10|17/6|
|1|7|1/12|18/7|
|1|8|1/14|8/19|
|1|9|12/7|0/11|
|2|4|8/3|15/4|
|2|5|10/3|16/5|
|2|6|12/3|17/6|
|2|7|14/3|18/7|
|2|8|16/3|8/19|
|2|9|9/14|0/11|
|3|4|9/4|15/6|
|3|5|11/4|16/7|
|3|6|13/4|17/8|
|3|7|15/4|18/9|
|3|8|17/4|10/19|
|3|9|8/13|0/9|

Consequently the exact family B of Jaeger complements is
{02,03,08,12,13,18,29,39}, writing ij for {i,j}.

### Greedoid proof

On all ten arcs, take feasible sets to be the empty set, singletons 0,1,2,3, and the eight pairs B. Accessibility holds since every pair contains one of the eligible singletons. For augmentation from a pair to a singleton, partition the active arcs into X={0,1,9} and Y={2,3,8}. Every pair crosses this partition, and each eligible singleton is adjacent in B to every vertex in the opposite part. Thus any feasible pair can augment any feasible singleton by its opposite-part element. Augmentation from the empty set is accessibility. These exhaust all differing sizes, hence the family is a greedoid and its maximal feasible sets are exactly B.

### Failure of face compatibility

Let A_e be the root vector e_head-e_tail. Take the Jaeger trees T=E minus {3,9} and U=E minus {1,8}. Their root simplices contain the common point

(A_0+A_1)/2 = (e_0-e_1)/2 = (A_2+A_3)/2.

This identity follows directly from the two directed length-two paths 1->2->0 and 1->3->0. Each tree's root vectors are linearly independent: a linear dependence is a zero-divergence flow on a tree, eliminated by removing leaves. Thus the displayed point has unique barycentric coordinates in T and has positive coefficient at A_1, which is not a vertex of U. It cannot belong to the convex hull of common root vertices. If two simplices meet in a common face then that face is the convex hull of their common vertices. Hence these two intersect in something other than a common face, contradicting triangulation. No floating-point computations or volume assumptions are used.

### Extension

Attach any number of leaves to any original vertex, choose an arbitrary orientation for each new leaf edge, and insert its incidence anywhere in the old cyclic order without changing relative order. Every spanning tree contains every such bridge. Its tour inserts excursions along bridges, so the first-encounter orders of omitted old edges remain unchanged, using the original base incidence. Heights extend one edge at a time; the same greedoid extends by declaring new arcs infeasible as singletons or in pairs. The two offending simplices still contain the same midpoint; uniqueness in the larger tree simplex again prevents membership in their common face. This gives infinitely many connected simple semi-balanced examples of cyclomatic number two.

## Evidence and scope

The standard-library replay [jaeger_reverse_critic.py](../sims/jaeger_reverse_critic.py) was executed locally: PASS, 28 spanning trees, eight Jaeger trees, greedoid axioms, exact nonface midpoint. No claim of global vertex-minimality, no Lean formalization. The primary preprint v3 text explicitly poses Q8.12 as an equivalence; the counterexamples settle both directions negatively, but count as at most one original question. Scoped searches for Jaeger complements, triangulation and greedoid counterexamples found the original paper and the later Eulerian-branching greedoid result, not a matching reverse counterexample. Full journal and screenshot unavailable; priority and independent persistent reviews remain necessary. No verified-count increment.
