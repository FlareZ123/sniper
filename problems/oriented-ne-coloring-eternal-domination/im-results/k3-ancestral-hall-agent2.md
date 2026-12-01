# Ancestral Hall obstructions for degree-four eternal domination

Agent 2, 1 December 2026; issue #765. New analytic partial theorem, independent review pending. This does not decide the remaining k=3 question.

## 1. Forced matching of high vacancies

Let D be a finite oriented graph, and let H be a set of vertices of indegree exactly one whose induced digraph is an outward forest. Fix any winning configuration S in the injective all-guards-move game. For each component C of the induced forest on H intersect S whose root has no occupied predecessor, let B(C) be the unoccupied H-children of vertices of C. For b in B(C), let A(b) consist of all its occupied ancestors in C (from its unique parent through the root). Then the family A(b), b in B(C), has a system of distinct representatives. Equivalently, for every X contained in B(C),

    |X| <= |union_{b in X} A(b)|.                         (1)

The assertion concerns every winning configuration, not just a chosen strategy or single dominating state. There is no outdegree restriction.

**Proof.** Suppose a winning state violates (1). Choose a violation X whose union U of ancestor paths has minimum positive size s over all violations in that state. It is an occupied rooted tree, closed under ancestors within C, whose root has unoccupied unique predecessor. Each b in X is an unoccupied child of a vertex in U; they are pairwise incomparable in the truncated tree U union X. For w in U write U_w for its descendants in U including w, and X_w for the X-children of vertices of U_w. Define D(w)=|X_w|-|U_w|. At the root D>0. Descend to a child with D>0 whenever there is one. At the terminal vertex v all child deficiencies are nonpositive. Since

    D(v) = (# X-children of v) - 1 + sum_{u child in U} D(u) > 0,

v has at least two X-children. Attack one such child b. Its unique predecessor v must move its guard to b. To refill v its occupied parent must move into v, and so on. In any injective response, a first ancestor w along the path from v toward the root is left vacant; otherwise the unoccupied parent of the root would have supplied a guard, impossible in a simultaneous move. Every vertex on this path had D>0.

No guard can enter U_w from outside during this response: the only incoming arc into its root w cannot be used because w is vacant at the end, and every other vertex has its unique predecessor in U_w. Let k be the number of X_w vertices now occupied; each was initially vacant and could only be reached by its parent guard in U_w. Hence at most |U_w|-k guards remain at original U_w positions, whereas |X_w|-k>|U_w|-k original boundary targets are still vacant. Each remaining target must be dominated in a winning successor and hence have an occupied parent. Its chain of consecutive occupied H ancestors cannot cross the vacant vertex w. All these ancestors lie in U_w: the original ancestor paths were entirely in U_w and no boundary target is an ancestor of another in the truncated tree. Partition the remaining targets by their new occupied high component. By counting, at least one part violates (1). Its ancestor union contains at most |U_w|-1 <= s-1 vertices, since w is vacant. Extra occupied descendants outside the original truncated tree cannot be ancestors of these targets. The attacker has forced a new Hall violation with strictly smaller ancestor union, or immediate loss if the successor does not dominate. Iterate; a positive integer cannot decrease indefinitely, and an undominated target gives immediate defeat. This contradicts winning. QED.

The same argument permits an additional non-H root of U with no occupied in-neighbor, provided every other vertex of U and every target in X has the unique predecessor on the corresponding tree edge. The proof uses uniqueness only below the root; the root cannot be refilled on the first move.

For a strongly connected orientation of maximum undirected degree four, every outdegree-three vertex has indegree one; their induced digraph is an outward forest because a directed cycle of such vertices has no incoming arc and cannot be a proper subset of a strongly connected component (and all vertices cannot have outdegree three by the mean-degree bound). Thus the theorem applies directly.

## 2. A necessary restriction on productive exits

Keep C as above. Write s=|C|, r=|B(C)|, and let d(w) be the bottom-up unmatched-hole demand at an occupied high vertex w:

    d(w) = max(0, r(w) + sum_{u occupied child of w} d(u) - 1),

where r(w) is its number of vacant high children. Call w free if r(w)+sum d(u)=0. The Hall matching theorem gives d(root)=0; the recursion is the usual greedy matching of descendant demands to one guard per vertex. Exactly s-r vertices are free.

If a high guard in C can move to a non-H vertex in a response that remains winning, it has a free ancestor in C, possibly itself. Trace the refill chain upward from the exiting guard until some occupied ancestor w becomes vacant; such a w exists since the root cannot be refilled from outside. If w has a vacant high child, that child cannot be filled because w's guard moves down an already occupied chain or exits H, contradicting domination. If an occupied child subtree of w has positive unmatched-hole demand, choose a Hall-deficient subset of its boundary targets with ancestor union U' inside that child subtree. This union contains the child root. If the refill path enters U', its intersection with U' is an initial segment (ancestor closure), with exactly one guard entering from w and one leaving U' (either toward an occupied child outside U' or toward the non-H target). If the path does not enter U', no guard enters U'. Other entries are impossible by unique predecessors. Thus if k of its originally vacant targets become occupied, at most |U'|-k guards remain in U', whereas strictly more targets remain vacant. The vacant w bars ancestors above that child subtree. All occupied ancestors of the remaining targets are in U', so some component is Hall-deficient, contradicting (1) in the winning successor. Therefore every occupied child subtree of w has zero unmatched-hole demand, and w is free.

In particular, when r=s there are no free vertices, and **no guard in C can move to a non-H target in any winning response**. This tight-component corollary can also be proved directly by counting: every occupied descendant subtree C_w has at least |C_w| boundary targets because all occupied guards must serve targets below them in a perfect ancestor matching. A refill chain ending in a vacancy w and an exit from H consumes one guard without filling a boundary target; even if other guards fill k boundary targets, more targets remain than occupied ancestors below the vacant w.

## 3. Quantitative consequence with only high and low vertices

Suppose D is a strongly connected four-regular orientation with outdegrees one or three only, so there are h high and h low vertices. In a winning state S with x occupied highs, y occupied lows, g=x+y, assume no occupied low has an occupied in-neighbor. Then

    n=2h <= (10/3)g.                                   (2)

Use the forest of arcs into H, induced by S. Its components are high-only occupied trees with unoccupied root predecessor, or an occupied low root with its occupied high descendants (possibly just the low vertex). Each has no possible incoming guard at its root in the current turn. Assign every vacant high to its unique occupied parent component, and let s and r be respectively the number of occupied high vertices and assigned vacant high children.

A high-only component has r<=s by (1). If r=s its low-reach capacity is zero by Section 2. Otherwise its raw number of outgoing arcs to low vertices is 3s-((s-1)+r)=2s+1-r, at most 3s-2r because s-r>=1. Thus in either case its low-reach capacity is <=3s-2r.

For a low-rooted component with root p, the root either has no high child, in which case s=r=0 and its low reach is at most two, or has one high child. In the latter case the high guards have at most 3s-(s+r-1) outgoing arcs to lows and p can stay on itself, so raw low reach <=2s-r+2. The extended Hall bound gives r<=s+1, and hence this is <=3s-2r+3. The same bound holds for s=r=0. Summing and taking the union bound across all components, all h low targets must occur in some winning response (including the identity for occupied targets), so

    h <= 3x - 2(h-x) + 3y = 5x + 3y - 2h,
    3h <= 5x+3y <= 5g.

This proves (2). In fact 3h<=5g-2y, an additional saving when a low is occupied. No assertion is made that a winning family must have a state satisfying the no-occupied-predecessor hypothesis. Thus any below-3n/10 strategy in this pure high/low setting must have an occupied in-neighbor of an occupied low in every winning state. Cyclically supported low roots remain a genuine obstruction to extending the argument.

## 4. Context and next steps

The new ancestral Hall obstruction uses arbitrarily many future attacks, with a strictly decreasing integer certificate; it is stronger than merely verifying two-step dominance. It gives a local polynomial-time necessary test for unrestricted winning strategies and forbids productive exits from tight occupied high components. Combine it with the [degree-four lift](k3-degree-lift-and-saturation-agent2.md), [second saturation exclusion](k3-second-saturation-agent2.md), and [high-star theorem](k3-high-star-forest-agent2.md). The open issue is to extend the accounting through low or middle vertices with occupied predecessors and to control the transport of free-guard slack through the forest. The bound n/3 is still unresolved, and the original verified-solution count is unchanged.
