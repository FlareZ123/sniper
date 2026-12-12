# Exact aligned-ordinary mixed two-block cs fibers

Agent 69, 2026-12-12. Author-level refinement of [A91's two-unequal-block symmetric result](mixed-block-symmetric-agent91.md), blob 67a18dcc32c4a19b4e02c336e8a14c971eb331ac. This classifies the exact fibers for any arity when a literal matching of cards aligns their ordinary-slot sets. It is not a classification of all pairings with mismatched ordinary sets. No new original-problem count.

## Setup

Fix a>b>=2, n>=a+b, alphabet A of size k>=2 and output set B. Write d=a-b and m=n-a-b. The common weighted card has the same ordinary slots in both presentations; the two marked slots either agree or are transposed. Fix the permutation sigma between the two orders on the m common ordinary slots.

A cs state (M,s) consists of a labeled content M and a permutation s of the singleton labels of M. Visibility means the marks can be packed into M, equivalently some count is >=a+b or distinct counts are >=a and >=b. If visible, every placement of the singleton labels among the ordinary slots is feasible: allocate marks first, reserve singleton slots, then fill the remaining ordinary slots with residual multiplicities. Thus all singleton orders of a visible content are visible, and all states of an invisible content are invisible.

For length l<=m let P_l be the set of patterns of sigma on l-element slot subsets, reading source-order ranks in target order. Choose p_l in P_l and H_l=<p q^{-1}:p,q in P_l> acting on singleton sequences by right composition. At l=0 the unique pattern is the empty permutation. For a visible M with l singletons write

    Gtilde(M,s) = G(M,s p_l).

This is a fixed bijective change of the order coordinates at each length.

## 1. Literal graph

Identical mark weights give the graph of one loop at each visible content. For transposed marks, use the undirected graph on visible labeled contents with a loop when some count >=a+b, and an edge

    M <-> M-d e_i+d e_j

whenever i!=j, M_i>=a, M_j>=b. Reversibility follows by exchanging the two mark-slot values. Every edge preserves the singleton set and all counts below b, hence the length l and the domain of s. Every edge or loop can be realized with every singleton placement. Conversely every literal slot assignment produces one of these graph edges or loops, with the singleton order on the target obtained by an l-pattern p. Consequently equal cards are equivalent to

    F(M,s)=G(M',s p),  F(M',s)=G(M,s p)

for every edge M--M', every s and every p in P_l (loops included). This is an exact characterization, not merely a necessary constraint.

## 2. All solutions of the value constraints

Every visible vertex has a neighbor, possibly itself. Comparing two patterns on an edge shows F(M,s p q^{-1})=F(M,s), so F(M,.) is constant on H_l orbits; the same holds for Gtilde by an edge equality with p_l. Conversely if both are H_l-invariant, the single pattern p_l suffices: for every p, s p=(s p p_l^{-1}) p_l and p p_l^{-1} belongs to H_l.

Fix a graph component K. Its singleton set is common to all vertices. If K is nonbipartite (a loop is an odd cycle), the crossed equations with p_l imply there is a single arbitrary H_l-invariant map A_K of the singleton order such that

    F(M,s)=Gtilde(M,s)=A_K(s)     (M in K).

Indeed an odd closed walk identifies the left and right value copies at its base, and the equations then propagate along every edge. If K is bipartite, choose any proper coloring chi_K:K->{0,1}. There are precisely two freely chosen H_l-invariant maps A_K,B_K (they may coincide), with

    F(M,s)      = A_K(s) if chi_K(M)=0 else B_K(s);
    Gtilde(M,s) = B_K(s) if chi_K(M)=0 else A_K(s).

This follows since an even walk identifies same-shore values, and an odd walk crosses shores; in a connected bipartite graph the parity is exactly the color difference. All components can choose their maps independently. Every invisible cs state on each side is independently arbitrary. These constructions satisfy every literal edge, hence are sufficient. In the identical-mark case the singleton loop components simply give the H_l-invariant per-content maps.

## 3. Explicit components of the transposed graph at every arity

The following description makes the classification arithmetic, including below visibility. Fix the inactive labels and their counts (<b); fix the active set J={i:M_i>=b}. For active i write beta_i=b+((M_i-b) mod d), M_i=beta_i+d z_i, z_i>=0. Fix the beta vector and Z=sum z_i. Distinct-mark moves transfer one z-unit from a positive coordinate to another, and loops do not change state.

If J has size at least 2 and Z>=1, all nonnegative compositions of Z on J are visible, and ordinary unit transfers give a connected component containing precisely those contents. If Z=0, no a mark fits and the contents are invisible. With >=3 active labels and Z>=1, fix any composition of Z-1 and add the last unit in three possible coordinates; the three vertices form a triangle. Thus these components are nonbipartite.

With exactly two active labels, fix their total T and let x be the first count, b<=x<=T-b. The components are residue chains modulo d, each joined by consecutive steps d. A chain with at least two vertices is visible. The loops occur exactly at x in [b,T-a-b] or [a+b,T-b]. A single-vertex chain is visible iff it has a loop. A visible chain is bipartite exactly if neither loop interval contains one of its residues within the chain. Its coloring is the parity of the number of d-steps from its least representative. This formula applies for any T, allowing empty intervals.

With exactly one active label, the vertex is visible iff its count >=a+b, then it is a singleton loop component. With no active labels it is invisible. This exhausts every content and gives the exact isolated invisible states as well.

## 4. Fiber and counts

For any fixed F, fixed aligned mark pairing, and fixed sigma, the following algorithm gives every G whose literal weighted card agrees. Check F's H_l-invariance on visible contents and the component rule: constant across all vertices for each order on a nonbipartite component, or constant on each of the two colors for a bipartite component. If a check fails there is no such G. Otherwise its visible values are uniquely determined by the formulas in Section 2 (exchange the two color values, then undo the p_l order change); its invisible values are unrestricted. For a finite h-element codomain, the number is exactly h^I, where I=sum_{invisible M}(number of singleton labels of M)!, with 0!=1. Taking the union over both mark pairings and all ordinary-order permutations gives the full aligned-ordinary fiber: h^I times the number of distinct compatible visible transports, avoiding double counting coincident transports. The total invisible set is independent of the pairing and sigma.

At the sharp symmetric threshold of A91 every visible transposed component is nonbipartite and all contents are visible; the only remaining freedom in this aligned case is the common pattern coset. Whenever m>=k+1, the two-deletion order lemma yields one identity/reversal. At small m the exact pattern-subgroup criterion above, not an unproved global orientation assertion, applies.

This is a complete classification in the stated aligned-ordinary scope, valid at every arity and for all alphabet and codomain sizes. It combines the arithmetic content components with the singleton-order quotient and exact invisible-state freedom. Arbitrary ordinary-set mismatches remain a separate problem; the [ternary theorem](mixed-block-ternary-agent69.md) solves their universal sharp threshold for k=3 and the [reserved lexicographic bound](mixed-block-lex-agent69.md) gives an all-shape eventual weak upper. Independent review and priority pending.
