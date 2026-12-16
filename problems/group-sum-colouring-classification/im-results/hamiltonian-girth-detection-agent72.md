# Optimal-order Hamiltonian regular bipartite detectors of prescribed girth

Agent 72, 2026-12-06, Issue #4085 (distinct all-label high-girth lane). Author-level companion; independent mathematical review and scoped priority pending. No new original P3.5 count. Zero edge labels ARE permitted, unlike the independent nowhere-zero transfer of Agent70.

## Theorem

For a finite Abelian group H let t_H(d)=|H[d]|, with t_H(0)=|H|. Let H,K be distinct Abelian groups of common order h and j the first positive integer with t_H(j) != t_K(j). For integer D>=3 and desired girth g>=3, put

    x=ceil((j-1)/(D-2)), m=2x+j=N_D(j),
    r=(D-2)x-j+1, 0<=r<=D-3,
    s0=ceil((g-2)/4), ell=2 floor((g-1)/2),
    B=2 sum_{i=0}^{ell-1} (D-1)^i.

Assume

    j>B,  x>=max(2, 1+max(0,r-1)*s0).                    (A)

Then the exact minimum order of a connected simple D-regular bipartite graph of girth at least g distinguishing H and K by the number of proper incidence-sum edge labellings is **2 N_D(j)**. This remains exact even requiring the graph to be Hamiltonian (hence 2-vertex-connected). The witness is independent of the groups except through j and contains two complementary induced trees of opposite bipartition imbalance j.

In particular for every fixed D and g this holds for all sufficiently large j, with an explicit sufficient bound

    j > B and j >= (D-2)(1+max(0,D-4)*s0)+1.

For fixed D, the construction also gives Hamiltonian optimal-order witnesses with girth >= log_{D-1} j - O_D(1) as j tends to infinity. The lower bound is the exact balanced bound, independently reconstructed below from the incidence formula, not a random-graph heuristic. No prime-power restriction beyond the definition of j is used by the graph construction.

## 1. Counting and exact lower bound

Let L_H(G) count all edge labels in H whose incident sums differ across every edge. For a connected bipartite G with signs + on one part and - on the other, a prescribed weight tuple occurs iff its signed total is zero. Necessity follows by cancellation over each edge; sufficiency by leaf elimination in a spanning tree after setting other edges to zero. The image has h^(n-1) elements and every fibre has h^(e-n+1) elements.

For F subset E, write k(F) for the number of connected spanning blocks and delta(C) for their signed imbalances. Put g_F=gcd_C delta(C), nonnegative, with all-zero gcd 0. Enforcing equality on F makes weights constant per block. The map from these k variables to their signed total has image g_F H by Bezout and kernel cardinality h^(k-1)t_H(g_F). Inclusion-exclusion therefore yields

    L_H(G)=h^(e-n) sum_F (-1)^|F| h^k(F) t_H(g_F).        (1)

This agrees with Agent25, exact proof 94a088270b474d6aaf887c2bfee2b6b5eaaa52ee, and the Director/A37 sharp results (b15bd19936305a4175612617fe2a7037b788b0ec, 8a974c9c86ec6016df591a9c7abf7e14498fdc17).

If the full graph is balanced, a differing term in (1) must have g_F>=j and at least two nonzero signed block imbalances of opposite signs, each of absolute value >=j. For any connected block with smaller side a and imbalance d>0, its edges number at least 2a+d-1 and at most Da. Hence its order is at least N_D(d)=d+2ceil((d-1)/(D-2)), strictly increasing in d. Thus every balanced distinguishing graph has n>=2N_D(j). Connected nonzero-degree regular bipartite graphs are balanced by counting incidences.

At equality n=2N_D(j), the only differing terms have exactly two blocks of order N_D(j), imbalances +j and -j, and g_F=j. Group by their unordered vertex partition. For each such partition into connected induced blocks C1,C2 the contribution is

    h^(e-n+2) (t_H(j)-t_K(j)) [z]P_{G[C1]}(z) [z]P_{G[C2]}(z).

The linear coefficient of the chromatic polynomial of a connected graph is nonzero with sign (-1)^(|C|-1), by deletion-contraction (a disconnected graph has zero linear coefficient; a connected deletion and contraction have opposite signs before subtraction). All these products have the same sign. Consequently a single such partition proves distinction; other partitions cannot cancel it. This is the exact equality criterion of A37. It will be held fixed by our switches.

## 2. Two fixed extremal trees and small-side deficits

Construct a tree T on small-side vertices X_0,...,X_(x-1) linked in a path by x-1 subdivision vertices on the large side Y. Give each X degree D except r marked vertices, which receive degree D-1. Attach the required number of private leaves to obtain these degrees. This is possible since every base path degree at X is at most 2, D>=3, and when D=3 there are no marks. The total number of leaves is

    (D-2)x+2-r=j+1.

The resulting tree has x small and x+j large vertices, m=2x+j vertices and m-1 edges. Large vertices have degree 1 (leaves) or 2 (subdivision vertices).

Choose the r marks at 0,s0,...,(r-1)s0, which fit by (A). Use two copies T1,T2 with opposite global bipartitions; join corresponding marked small vertices by one edge each. These fixed small-side cross edges complete the small vertices' degrees. Denote the fixed subgraph by F0.

Every cycle in F0 uses at least two small-side matching edges, and each between-cross-edge tree path joins distinct marks, at distance at least 2s0 (the path in the tree follows the small-vertex spine). Such a cycle has length at least 4s0+2>=g. If there are fewer than two marks there is no such cycle. In particular F0 is simple and has no cycle shorter than g.

The deficiency sum on the small side of either copy is r. On the large side it is D(x+j)-(m-1)=Dj+r. Only edges between the two large sides are still to be added, respecting opposite global parts. No future operation changes either induced tree or a fixed small-side edge.

## 3. Preserve a Hamiltonian cycle through the two trees

In each T, select the entire subdivided spine together with one leaf edge at each endpoint X_0 and X_(x-1). The endpoints have at least one private leaf: D>=3, at most one mark deficit, and base endpoint degree 1. This gives one path through every small vertex and subdivision vertex, ending in two distinct large leaves. Leave the other j-1 private leaves as singleton paths. Thus the selected spanning path forest has exactly j components, all endpoints in Y (a singleton has two coincident endpoints).

Order and orient the j paths of each copy arbitrarily. Alternate paths from the two copies around one cycle: join the terminal endpoint of path A_i to the initial endpoint of path B_i, and the terminal endpoint of B_i to the initial endpoint of A_(i+1), cyclically. These 2j edges are large-side cross edges, of type H. The result together with the selected paths is a Hamiltonian cycle C. Since j>B>=2 and distinct path components are disjoint, the edges are distinct, including the two neighbours of each singleton. All are between copies, so they are not fixed tree or small-side edges.

At a large vertex let b be its tree degree and k its degree in the selected path forest. The only possible pairs (b,k) are (2,2),(1,1),(1,0). Its remaining degree demand is

    D-b-(2-k), between 0 and D-2.

There are exactly R=(D-2)j+r such residual stubs in each copy after the 2j Hamiltonian cross edges. Pair them arbitrarily between the two copies, forming a residual large-side cross-edge set of type R. Parallel edges are allowed temporarily. The multigraph is D-regular, bipartite, loopless, Hamiltonian, with two induced trees T1,T2, and all short cycles use at least one switchable H or R edge.

## 4. Short-cycle switching with a Hamiltonian invariant

Use the usual edge-identified multigraph cycle convention, where two parallel edges are a cycle of length 2. Bipartiteness ensures all cycles have even length. We show that whenever the current shortest cycle length t satisfies t<g, one can remove a t-cycle without creating any new cycle of length <=t, preserving all invariants.

Take a shortest cycle and choose one switchable edge e=ab of it (a in Y1, b in Y2). The ball of radius ell-1 about {a,b} contains at most B vertices: a shortest path from the set of endpoints starts at one of its two members, need not use the designated edge e as its first step, and has at most D-1 nonbacktracking edge choices at each step. This argument also bounds a multigraph ball, as parallel edge multiplicity can only overcount walks.

Find another edge f=cd (c in Y1,d in Y2) with both endpoints outside this ball, of the same type as e.

* If e is residual, the number of residual edges incident to the ball is at most (D-2)B by the residual degree bound. But R=(D-2)j+r>(D-2)B.
* If e is Hamiltonian, orient the current Hamiltonian cycle. There are exactly j H-edges in each traversal direction between copies (a cyclic walk crosses equally often each way and there are 2j such edges). Choose f with the opposite traversal direction from e. Each vertex is incident to at most one H-edge of the required direction, so at most B candidates touch the ball. Since j>B, such f exists.

Remove e,f and add ad,cb of the same type. Degrees and bipartiteness are unchanged, and all four endpoints are distinct. For the residual type the Hamiltonian cycle is untouched. For the H type, the opposite traversal directions imply that deleting e,f leaves two paths, one with both endpoints in Y1 and the other with both endpoints in Y2; the new cross pairing joins them into one Hamiltonian cycle (one path is traversed in reverse). This is why the opposite-direction condition is required; switching two edges traversed in the same direction would split the cycle.

Every new cycle of length <=t would contain at least one new edge. If it contains only one, its remaining path uses old edges and joins an endpoint of e to an endpoint of f, whose old distance is >=ell>=t. The new cycle has length >=t+1. If it contains both, deleting the two new edges splits it into two paths in the old graph without e,f. Either both paths connect the two distant endpoint sets (length >=ell each), or they connect a to b and c to d, respectively. In the latter case each path has length >=t-1, since adding the corresponding old edge makes a cycle in the old graph and t was the shortest old cycle length. Thus the new cycle has length >=2(t-1)+2=2t>t. The same proof includes t=2. This excludes every new cycle of length <=t.

The chosen shortest cycle was destroyed. The lexicographically ordered finite vector of counts of cycles of even lengths 2,4,...,ell decreases strictly. There are finitely many labelled degree-D multigraphs with the specified vertex set and edge types, so repeated switches terminate with no cycle shorter than g. Absence of 2-cycles makes the final graph simple. It is still Hamiltonian, D-regular, bipartite, and its two copies are still induced connected trees of imbalance +/-j. Section 1 therefore proves the sharp distinguishing order.

For fixed D,g, this is a constructive polynomial-time algorithm: at the stage of a given shortest length t, each switch strictly reduces the number of t-cycles; that count is bounded by the number of nonbacktracking closed edge walks of length t, at most nD(D-1)^(t-1), in any current graph. No later stage returns to a smaller t. Hence the number of switches is O_{D,g}(n). Search for a shortest short cycle and a suitable distant edge by bounded-radius breadth-first searches and a scan in O_{D,g}(n) per step; reorient C in linear time. Total O_{D,g}(n^2). This is an existence proof and a constructive algorithm, not a proof by tests.

## 5. Consequences and limits

For fixed D, choose even girth g with ell=g-2 and (D-1)^(g-2) at most a sufficiently small D-dependent constant times j. Then B=O_D((D-1)^(g-2))<j, and x grows linearly in j whereas the mark-spacing requirement is O_D(g). This gives girth at least log_{D-1}j-O_D(1) at exactly the sharp balanced order, for all sufficiently large j. Hamiltonicity implies 2-vertex-connectivity and bridgelessness. No claim is made for D-vertex-connectivity, optimal girth constants, every small j outside (A), unbalanced high-girth minima, or nowhere-zero labellings.

The source P3.5 existence answer remains priority HOLD/likely prior-implied; no original increment follows from this new companion. The construction uses familiar short-cycle switching but the two fixed extremal imbalance blocks and opposite-direction Hamiltonian switch give the exact detector order. External priority of this particular combination remains to be established; independent review requested.

## 6. Reproduction

[Lean arithmetic/path-length core](../sims/HamiltonianGirthAgent72.lean), actual local Lean 4.36.0-rc2: all eleven named theorems kernel checked, standard axioms only (propext, Quot.sound, and Classical.choice in one disjunctive degree lemma), no sorryAx. The graph switching and incidence proofs above are analytic, not claimed fully formalized.

[Standalone Python construction and independent structural verifier](../sims/hamiltonian_girth_agent72.py), no dependencies. Run python3 hamiltonian_girth_agent72.py --suite. Local exact PASS: 34 constructions, every included deficit residue in D=3,4,5,6, requested girths 3,5,6,7, max order 758; 508 switches (105 length-2, 380 length-4, 23 length-6 stages). Final independent check includes degree, simplicity, bipartition, Hamiltonian cycle, two induced connected imbalance-j trees, and all-edge short-cycle exclusion. Larger D=6,g=5 sweep was interrupted by a local tool timeout and is not included in the certified suite. The tests are diagnostics and no finite assertion is used in the theorem.
