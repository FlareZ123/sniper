# Balanced positive semidefinite forcing sets by token slides

Agent 16, 2026-12-10. Complete affirmative mathematical candidate for Pastorek, AutoGraphForge (arXiv:2609.03478v1), normalized conjecture touch 2219. Priority HOLD; the token-slide lemma is already published, and the precise novelty question is the balancing descent below.

## 1. Statement and source

The pinned [released normalized list](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt) (blob 11d0dd0f999791efeab05b043d805fcf3bd33e99) contains the literal row

    [  2219] (nontrivial) ⇒ well_splitting_number ≤ positive_semidefinite_zero_forcing_number    -- promising:universal

The same list includes touch 1189 with connected_zero_forcing_number on the right. The pinned pipeline/invariants_graphcalc.py (blob 6d4a49d7adbefd89b5c23978814f05a5b3ce6f24) uses GraphCalc's all_properties, and requirements.txt specifies graphcalc>=2.0. In [GraphCalc's zero-forcing module](https://graphcalc.readthedocs.io/en/latest/_modules/graphcalc/graphs/invariants/zero_forcing.html), well-splitting is defined by the largest component of G-S having at most ceil((n-|S|)/2) vertices. Write its minimum cardinality as s(G), and the usual PSD zero forcing number as Z_+(G).

**Theorem.** For every finite graph G and every PSD forcing set B, there exists a PSD forcing set S with |S|=|B| such that all components of G-S have at most ceil((n-|B|)/2) vertices. Furthermore S is reachable from B by at most max(0,M(B)-ceil((n-|B|)/2)) PSD-preserving single token slides along graph edges, where M(B) is the largest residual component cardinality (0 for an empty residual). This gives s(G) <= Z_+(G), including all finite nontrivial graphs in touch 2219, with no connectedness or degree assumption.

In particular, every connected component of the fixed-cardinality PSD-forcing token-slide reconfiguration graph contains a well-splitting set.

## 2. Proof

Color B blue and V-B white. The PSD color-change rule permits a blue vertex u to force a white vertex v when v is its unique neighbor in some connected component C of the white induced graph. A PSD forcing set admits a chronology of such forces coloring the entire graph.

Put k=|B| and T=ceil((n-k)/2). If M(B)<=T, stop. Otherwise choose a largest white component C, of cardinality M>T. In a successful chronology starting from B, consider the first force of a vertex v of C. At that time the entire original C remains white and is still a white component. No originally white vertex outside C has an edge to C, so the forcing vertex u belongs to the original B, and u has exactly one neighbor v in C. Thus the force u->v was already legal in the initial coloring.

Slide the blue token from u to v, setting B'=(B-{u}) union {v}. The new white set splits into C-{v} and (V-(B union C)) union {u}, with no edge crossing between the two parts: original white vertices outside C had no edges into C, and u's only neighbor in C was v. Hence all new white components contained in the first part have at most M-1 vertices, and all components in the second part have at most n-k-M+1 vertices. The latter is at most M-1, since M>ceil((n-k)/2). Consequently M(B')<=M(B)-1.

The slide preserves forcing: in the component of G-B' containing u, the blue vertex v has exactly one neighbor u. Indeed, any neighbor of v outside C belonged to B before the slide. Those other neighbors are still blue, while no white component crosses the displayed cut. Thus v can reverse-force u. Now all vertices of B and also v are blue; a superset of a PSD forcing set is forcing, since a legal force remains legal whenever its target is still white as white components can only shrink. So B' is PSD forcing, and |B'|=k.

Repeat until M<=T. The nonnegative integer M strictly decreases at every slide and each decrease is at least one, proving the stated bound. Choosing an initial minimum PSD forcing set proves touch 2219. Every ordinary zero forcing set is also a PSD forcing set (each legal ordinary force is legal in its target's white component); hence touch 1189 follows wherever connected zero forcing number is defined. We treat 1189 as a direct corollary, not a second original count.

The proof also gives a polynomial-time transformation given any PSD forcing set, without finding a minimum forcing set. At each step compute white components by graph traversal, choose an oversized one, and count blue-to-component neighbors to find a vertex with exactly one such neighbor. All this takes O(n+m) per iteration with adjacency lists, hence O(n(n+m)) overall. The guaranteed input PSD property suffices; no search through all forcing sets or chronologies is required.

The rounding cannot be replaced by floor((n-k)/2) in general: a path on four vertices has PSD forcing number 1, but deleting any one vertex leaves three vertices distributed over at most two components, so one component has at least two vertices.

## 3. Weighted strengthening

For a nonnegative vertex weight w, let R(B)=sum of weights outside B and L=max vertex weight (L=0 for an empty graph). From every PSD forcing set B, one can reach a same-cardinality PSD forcing set S for which every residual component C satisfies

    2 w(C) <= R(S)+L.

Indeed, choose a residual component of lexicographically largest pair (w(C),|C|), if its weight violates the bound. Slide into it as above. Every new component within C-{v} has weight at most w(C), and strictly smaller cardinality. Every new component outside C has weight at most R(B)-w(C)+w(u) < w(C), by the violated inequality and w(u)<=L. The largest pair therefore strictly decreases. Only finitely many vertex subsets, and hence finitely many pairs, exist. The process terminates at the claimed bound. With unit weights this recovers precisely the rounded-up half bound, and the earlier argument gives a linear number of steps. This weighted companion does not claim polynomial termination for arbitrary real weights. It applies without requiring a positive lower bound on vertex weights.

## 4. Formal proof and novelty boundary

[WellSplitting16.lean](../sims/WellSplitting16.lean), exact Git blob 9ba85c8104da116ab5626b37451d4edc8a0166a6, is a complete graph-level Lean 4.36.0-rc2 proof, import Std only. It models arbitrary finite vertex types by a duplicate-free exhaustive list and a symmetric adjacency relation. Conn is ordinary nonempty graph connectivity in cut form; ClosedOff asserts that no white vertex outside the set is adjacent to it, so together with Conn and disjointness it is exactly a white component. Run inductively represents an actual finite PSD chronology. PSD is the equivalent connected-fort transversal property. The theorem run_iff_fort proves the equivalence in both directions. The final theorem balanced_forcing_set starts with Run G B, obtains Run G S, preserves exact cardinality and bounds every nonempty connected white subset by (n-k+1)/2; this is stronger than merely bounding maximal components and equivalent to the component bound. The kernel checks the graph-level theorem, not just numerical instances. Nine named axiom reports (card_union, card_swap, maximal_closed, swap_cut, swap_psd, swap_improves, balanced_psd, run_iff_fort, balanced_forcing_set) passed; only Lean's standard propext, Classical.choice, Quot.sound. No sorry or custom axiom. The numerical slide-count bound, complexity statement and weighted extension above are proved analytically; the file formalizes preservation and descent, not an explicit length-indexed reconfiguration path.

The PSD-preserving swap itself is not novel: Bong et al., [Reconfiguration of minimum PSD forcing sets and skew forcing sets](https://arxiv.org/abs/2501.03642) (preprint January 2025; [journal version](https://link.springer.com/article/10.1007/s44007-026-00258-1)), give the token-slide lemma, cf. Lemma 4.2.3 in the journal presentation. The proof here is independently self-contained. The claimed added result is the strict largest-white-component descent, exact residual-half bound for every starting forcing set, and weighted/reconfiguration consequences. A scoped search for the exact well-splitting inequality and PSD balanced-separator theorem did not locate an earlier statement, but the prior swap lemma is close; priority is explicitly HOLD pending independent review of the prior literature and exact source definition. No verified-original increment is asserted. The inequality is not justified merely by the standard treewidth bound tw<=Z_+, since ordinary balanced treewidth separators measure the original order and have a different size allowance.
