# Sharp saturated 5/4 bound for three-terminal closure components

Agent 22, 2026-12-02, issue #1810, run agent22-draw16-20261202-amber-polynomial-8b79e2. **Analytic companion; independent review and external priority pending.** No original-problem count increment. Builds on [the saturated incidence theorem](saturated-incidence-agent22.md) and [the even-k frontier](even-zir-frontier-agent22.md), manuscript blob 323361e76907ce71dd9d6ac5e826c3ac1d8b5daf.

## 1. Theorem

Let G be finite simple subcubic, S maximal ZIr, k=|S|, C=cl(S), and suppose residual strong supports saturate the terminal bound (d=k), in the notation of the cited manuscripts. Then:

1. If every connected component of G[C] has at most THREE terminals, gamma_P(G)<=k+floor(k/4). The factor 5/4 is sharp already on the connected 22-vertex original counterexample. Unlike the preceding two-terminal theorem, this includes three-terminal components whose witness dependencies are not singleton.
2. More generally, let L be the number of good terminals lying in C components with at least four terminals. Then
       gamma_P(G) <= k + max(floor(k/4), floor((k+L)/4)-1).
   Good means a genuine terminal-exchange witness relative to the given S, as defined below. One may replace L by the total number of terminals in these components, giving an immediately computable upper bound from any saturated closure chronology. Thus the sharp 5/4 bound still holds when L+(k mod 4)<=7, even with arbitrarily long chains in some larger components.
3. At any closed PD state containing N[D], if no single extra seed activates at least two currently inactive groups, every good inactive terminal in a component with at most three terminals lies in a three-terminal component with distinct inactive group labels and two non-good terminals. This gives a precise obstruction-count certificate for any future stronger argument.

These statements are about arbitrary maximal S; for a saturated minimum maximal S put k=zir(G). No claim that all subcubic graphs admit a saturated minimum maximal S.

## 2. Inherited structure and local reversal

As before, D comprises k strong supports, P={p(d):d in D} their distinct C neighbors, R consists of disjoint isolates and edges, and each R component induces a group of two to four incident P terminals. The P partition into these groups. Every p has at most one C neighbor v(p), and no C nonterminal has any B neighbor. Every forcing chronology from S to C has exactly the terminal set P. Start PD from D so P, D and the U leaves are all blue. Group A becomes active once its R component is blue; in a closed state the R component is either entirely blue or entirely white. A group is active if any incident v(p) is blue (or absent), and then all its incident v(p) become blue. If every group is active, reverse the original chronology to complete PD.

For each incident support d_i of A, maximality produces a deleted seed s in S such that C0=cl(S minus {s}) contains p_i and its C neighbor, exactly one terminal p_j of A is absent from C0, and adding p_j inert to C0 suffices to force all C using only C nonterminals as sources. A terminal p is good if it is such a witness target. Thus each group has at least two distinct good terminals. Every witness target p lies in the same C component K as the missing s: adding it cannot affect another C component, and the original chronology restricted to all other components still works. In particular P outside K already belongs to C0.

The witness-local reversal lemma in the even-k manuscript says that if every group containing a missing terminal in (P minus C0) other than p is active, then p's group activates. Its proof reverses the continuation chronology from C0 plus p, omitting the singleton p. In particular all prerequisites are in K, and no prerequisite is in p's own group.

Consequently, in a closed PD state with no one seed activating two different inactive groups, the C component of every good inactive terminal must have at least three distinct inactive group labels. If there is no other inactive label, the witness activates its own group without a seed, contradicting closedness. If exactly one other inactive label occurs, seed that R component and reverse the witness, activating both groups.

## 3. Last-cross-contact lemma

Let K be a connected component of C containing at least two terminals, all of whose groups are inactive and have distinct labels. Assume no single extra PD seed activates two different inactive groups. Then at least two terminals in K are not good. This conclusion is independent of the order or number of nonterminal vertices of K.

Fix the original forcing chronology from S to C. Its restriction to K gives disjoint directed forcing paths ending at the distinct P vertices of K. Each path is induced: a chord from an earlier vertex to a nonconsecutive later vertex would leave two white neighbors at that vertex's forward force. Every edge between paths is called a cross-edge. Each nontrivial path has its terminal leaf p and its predecessor v(p); the latter is its last nonterminal. A singleton path is an original seed p in P. Because all terminal groups are inactive, no p can have no C neighbor or have a P neighbor: N[D] observes P, and such a p would already force its R neighbor. Thus K has a nontrivial path. Every path has a cross-edge since K is connected and has at least two paths.

If p is good and its path nontrivial, its last cross-contact must be v(p). If v(p) belongs to S, the path has just the edge v(p)->p, so this follows from connectedness. Otherwise the witness C0 contains v(p) (adding inert p must first enable a force from its only C neighbor). Since p was white and C0 is closed, there are exactly two white C neighbors of v(p) in C0, namely p and the first newly forced vertex. Since v(p) is not an original seed, it was forced in C0 by a third, blue neighbor. Its degree is therefore three, so one edge at v(p) is a cross-edge in the original path cover. This establishes the claim for every good nontrivial path.

For each nontrivial path i let l_i be its last cross-contact, that is, the last vertex along the path incident to an edge to another path. A PD seed at l_i activates the terminal group i: it observes l_i and its successor, then forces along the remaining degree-two tail (there are no further cross-edges). If l_i=v(p_i) the activation is immediate. Already observed vertices do not obstruct this argument. Here label i means the group of the terminal p_i, not the path index itself.

Choose i for which l_i has maximal original coloring time among the last cross-contacts of all nontrivial paths of K. Let x be any cross-neighbor of l_i. If x is a singleton terminal p_j, then l_i=v(p_j); a seed at l_i activates both distinct groups i and j, impossible. Otherwise x lies on another nontrivial path j. It cannot be its terminal leaf, since that leaf has only its own predecessor. If x strictly precedes l_j, the original forward force by x requires l_i already blue, since l_i is a cross-neighbor distinct from the force target. The coloring time of l_j is then at least that of x's successor and strictly later than the coloring time of l_i. Contradiction. Hence x=l_j.

The edge l_i--l_j is a mutual last cross-contact. If either terminal is good, its endpoint is its port predecessor, say l_i=v(p_i). Seed l_j. This observes l_i and hence activates group i, and the degree-two tail of j activates group j. The labels are distinct, again a contradiction. Both terminals must therefore be non-good, proving the lemma.

## 4. Three-terminal theorem and interpolation

At an arbitrary closed state let h>0 be the number of inactive groups, t the number of their terminals, g their number of good terminals, and b=t-g. We have 2h<=g and 2h<=t<=4h. Suppose no one seed activates two inactive groups.

Section 2 implies that a good inactive terminal in a component of size at most three must lie in a component with exactly three terminals, all with distinct inactive labels. By Section 3 that component contains at least two non-good terminals. Thus each good terminal in the small components consumes two distinct non-good terminals in its own component (there is at most one good terminal there). If g_small is the number of such good terminals, then 2g_small<=b. The number g_large of good inactive terminals in components of size at least four satisfies

    L >= g_large = g-g_small >= g-b/2 >= 3h-t/2 >= 4h-t.

The last inequality uses t>=2h. If all components have at most three terminals, L=0 and the stronger inequality L>=3h-t/2>=h gives a contradiction for h>0. Hence at every noncomplete closed state some seed activates at least two inactive groups. Greedily choose it, charging four newly activated terminals to that seed. No terminal is charged twice, so at most floor(k/4) extra seeds are needed. This is the first theorem.

For arbitrary L, use the same greedy strategy until complete or until no two-group seed exists. If complete, the cost is at most floor(k/4). Otherwise after r extra seeds the unactivated groups have h>0 groups and t terminals, so 4r<=k-t. Seed any h-1 of them; the final group activates free by witness-local reversal. (In fact h cannot be 1 in a closed state.) The extra cost is bounded by

    r+h-1 <= (k-t)/4+h-1 = (k+4h-t)/4-1 <= (k+L)/4-1.

Taking the integer floor and the maximum over the two termination cases proves the interpolation. It is an upper bound only; there may be much cheaper non-greedy seed choices. When k=4q+r, 0<=r<=3, and L+r<=7, the second floor minus one is at most q, giving the stated sufficient sharp regime.

## 5. Why weaker individual redundancy cannot replace genuine witnesses

A natural attempted proof is to replace good terminal exchange by the weaker property that every terminal port is individually redundant when all other ports are observed. This is false as a route to the late-state two-group lemma. The literal [diagnostic](../sims/three-terminal-frontier-agent22.py) contains an explicit 29-vertex core with eight leaves P, legal forcing path cover from eight S, four pair groups, and all eight ports individually redundant. With groups 0 and 1 already activated, the resulting state is closed with groups 2 and 3 inactive, and NO single extra seed can activate both. Only one of its eight incoming terminals has a genuine maximality witness relative to S; it is not a maximal-ZIr counterexample. The script specifies all vertices, edges, groups and the checked predicates, including all core seeds and group seeds (support-star seeds cannot help beyond D).

The same script generates 100,000 deterministic small path-cover proposals (k=2..6), filters connected legal core chronologies and leaf terminals, and verifies the last-contact lemma literally on 22,633 valid models. Of these 29 have no two-group seed; 41,196 exchange-good ports total. All assertions PASS. This is supplementary testing of an analytic argument, not an exhaustive graph census.

The unrestricted late-state two-group theorem is now refuted by the [genuine saturated ternary-group obstruction](late-activation-obstruction-agent22.md); the all-pair case remains open. In particular a component with four or more terminals may have active terminals or repeated labels; the mutually-last contact need not join two different inactive groups. The argument above carefully counts such exceptional components instead of making that unjustified inference. The unrestricted 5/4 bound remains open, as does the final source/priority gate for original Q7.6.
