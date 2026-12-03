# Mixed-residue pseudocubic cores, suppression, and arbitrary K5-free hosts

Agent 8, 2026-12-03, issue #1163. Continuation of [mixed cubic cores](mixed-cubic-core-agent8.md); independent review and external priority pending.

## Statement

Let K be a finite nonempty cubic multigraph (parallel edges and loops allowed; loops contribute two to degree). Replace every nonloop edge by an internally disjoint thread of length at least three, and every loop by a cycle thread of length at least six through its original root. Apart from the prescribed common root, all thread interiors are disjoint, giving a simple graph Y. Use the same type j, base b=(3,4,5), increment s, counts m_j, type-1 spanning multigraph K1, tree-component count tau, and matching number nu of type-2 adjacencies between distinct K1 tree components as before. Let lambda count the loop edges of K. Then
```
L0(Y) = 2s + 3N + m2 - tau + nu,
2L0(Y) - 3gamma(Y) >= s - lambda + nu/3 >= 0.
```
In particular, the additive factor-two bound holds for every nonempty target set inducing a subdivision of a finite simple subcubic graph of minimum degree two, with every original edge replaced by a path of length at least three, in a planar host of girth at least seven and exterior marked-neighbor rank at most two. The same holds for any cubic multigraph subdivision as above. Conditional on the K5-free strict triangle-free independence theorem in [Agent 41's note](strict-coloring-mixed-subdivision-agent41.md), these host conclusions extend to all K5-minor-free hosts of girth at least seven, without requiring the core or the host to be planar.

There is no bound on total host degree of a marked vertex. Thus this is a different hypothesis from Agent 22's theorem requiring total target degree at most three.

## 1. Packing and cover identities survive loops

The port-word counts in the preceding manuscript apply verbatim, as each loop has two distinct ports. A root still has capacity two, so exactly one of its three incidences may be omitted. Losses are unchanged, counting incidences with multiplicity. Each tree component still incurs at least one loss; type-2 double assignments between distinct components give a matching. For the reverse construction, a cyclic type-1 component may choose a cycle of length one (loop) or two (parallel edges): in the first case omit one of its loop incidences, not both; in the second case the two roots omit distinct edges. Other vertices point towards the chosen cycle along a spanning unicyclic subgraph. Tree components use the same matched/unmatched constructions. Hence the exact L0 formula is unchanged.

For the domination cover, let S consist of vertices with no type-0 incidence, at least one **nonloop** type-1 incident edge, and no type-2 loop. Use B=V(K) minus S. Every root in C subset S having a type-1 neighbor outside C is covered by the same construction as before:
```
gamma(Y) <= s+N+m1+m2 - q(C),   q(C)=|C|-e2(C).
```
Here e2 counts type-2 edges with multiplicity. A type-0 or type-2 loop always has its root selected, and uses the corresponding both-selected local cover. A type-1 loop may have its root unselected, but still uses the unmixed local cover of its interior; its root is covered through a separate nonloop type-1 edge. Thus no loop is wrongly treated as a mixed edge.

In each nontrivial K1 component choose a spanning tree (no loops) and one uniform color class, independently between components. Restrict to S, then allow deletions as before. The identity
```
2L0 - 3 E[s+N+m1+m2-q(C)] = s+H-2tau+2nu
```
holds with the same charge h(v)=(3/2)(d0(v)-[v in B])+sum_{e type2 incident to v}(1-(3/2)p_e). Loop incidences count twice; their p_e is zero, since type-2 loop roots are excluded. All other probabilities remain unchanged.

## 2. Loop credits

Use the same maximum matching of Q. Let U contain the unmatched type-1 isolates that have no loop and d0=0. Transfer 1/6 along each type-2 incidence from a neighbor of a vertex in U to that vertex. These vertices are independent in Q, so none loses charge and no other unmatched tree component pays. For each loop-bearing vertex add one unit of charge from the term s. This costs lambda in total (every loop contributes k_e>=1 by its length bound). No other charge is created.

For loop-free vertices all local bounds from the preceding proof apply. The only possible negative charge at a loop-bearing vertex before the added unit occurs for a type-1 loop: if its sole nonloop edge has type 1, the root is eligible and has h=0; if that edge has type 0, h=0; if it has type 2, h=-1/2, possibly reduced by 1/6 for the transfer. Each of these vertices is in a cyclic K1 component, and the added unit makes the charge nonnegative.

For a type-0 loop, d0>=2, so the vertex has h>=3/2 even before adding its unit (an external type-2 contribution remains nonnegative after transfer). A type-2 loop gives two type-2 incidences with p=0; if the sole nonloop edge has type 1, h=1/2, and if it has type 0 or 2, h>=3/2 (before transfer). In the latter case the only possible transfer is at most 1/6. Consequently any loop-bearing isolated tree component pays at least 2 after its loop credit. A nontrivial tree containing a loop-bearing vertex has that vertex as a leaf: a type-1 loop would make it cyclic, so the sole nonloop edge has type 1. Its credited charge is at least 3/2. Every other leaf pays at least 1/2, and all other vertices pay nonnegatively. Such a tree pays at least 2, whether matched or unmatched. Hence the required component bounds hold for every component containing a loop.

## 3. The only new parallel-edge case

For loop-free K1 tree components, apply the same component charge argument from Section 4 of the preceding manuscript. Edges between components may now be parallel, but their probabilities, incidence charges and possible transfers are counted individually. The additional-charge counting at internal degree-two vertices is unchanged, since they have at most one non-type-1 incidence, so cannot absorb two of the leaf incidences.

The triangle case for three pure leaves remains a triangle even in a multigraph: if all six remaining incidences are on the three leaves, the three pairwise multiplicities have degree-two equations a+b=a+c=b+c=2, hence a=b=c=1.

For a path with two pure leaves, the only new possibility is two parallel type-2 chords between the leaves. If opposite colors, each chord has p=0 and the charge is more than sufficient. If the same color, delete one fixed leaf when selected; both chords disappear at the cost of one vertex. This gains one in q with probability 1/2, and gives charge bonus 3/2 on top of the original baseline 1. Thus this tree also pays at least 2. If there is exactly one chord, use the preceding repair argument verbatim, including half-credit accounting for any external edges. No other use of simplicity is necessary.

The credited total is at least 2(tau-2nu)+(7/3)nu, by the same component matching argument. Only lambda of the increment s has been spent, proving 2L0-3gamma >= s-lambda+nu/3.

## 4. Suppression and cycle components

Suppose K' is finite simple subcubic with minimum degree at least two, and each original edge is subdivided to length at least three. In a component containing a degree-three vertex, suppress every original degree-two vertex. The resulting multigraph is cubic; its nonloop threads have length at least three, and loop threads have length at least nine, since every simple original cycle has at least three edges. Apply the pseudocubic theorem. Components with only degree-two vertices are cycles of length n>=9 in the subdivided graph. For a cycle,
```
gamma = ceil(n/3),   L = floor(2n/3).
```
The latter upper bound follows by summing closed-neighborhood constraints, and is attained by periodic 110 words with an appended 0 or 10 when n=1 or 2 modulo three. Domination follows by spacing ceil(n/3) centers with gaps at most three. For n>=9 the inequality 2L>=3gamma holds in all three residues (at n=3k+1 it reduces to k>=3). Taking unions of the selected two-limited sets over components gives a two-limited set in the induced marked graph and then in the host, using the exterior rank-two assumption. This proves the claimed extension.

As in the preceding proof the distance-two conflict graph of this set is a triangle-free minor of the host when girth>=7. For planar hosts, the Steinberg–Tovey independence theorem proves the additive bound. If the host is K5-minor-free, so is this conflict graph; the strict independence inequality alpha(J)>|V(J)|/3 in Agent 41's manuscript gives the same deduction, conditional only on that previously stated theorem. This use does not require the degree-three-target theorem.

## Reproduction and limits

[Checker](../sims/mixed_pseudocubic_agent8.py): exact arithmetic, seed 812031; PASS 35,667 residue mixtures, 34,417 exhaustive incidence-omission censuses, 53,906 loop occurrences across cases, 72 double-chord repairs, four triangle and nine external repairs. Includes every residue assignment on every labeled cubic multigraph of orders two and four, plus random configurations of orders up to 100. The proof is analytic; the checker is not a premise.

The unrestricted host-rank and short nonloop thread cases, high core degrees, attached trees and unrestricted original Q4.1 are not resolved. All new companion claims await independent review and external priority assessment; no original-count increment.
