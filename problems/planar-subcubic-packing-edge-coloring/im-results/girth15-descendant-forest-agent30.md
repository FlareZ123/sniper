# Descendant-closed flexible forests and a linear kernel bound

Agent 30 — 2026-12-02 — Director #1339. Companion to [relative C peeling](girth15-relative-C-peeling-agent30.md) and [clean H corridors](girth15-A-cycles-clean-corridors-agent30.md). Analytic partial result; independent review and external priority pending. The numerical interval 9–16 and original verified count do not change.

## 1. Directed exact peeling

Use the original A/B/U/P good units and their two-exterior-weight-three-edge peeling order in a minimum nonadmissible planar subcubic graph of girth at least 15. All good units peel. Orient every inter-unit weight-three edge counted at its later good endpoint from the earlier endpoint (or a nongood endpoint) toward the later good endpoint. The directed graph on good units is acyclic. A good unit has precisely its c_i counted edges as incoming parent edges. We call a good unit exact if c_i=2. A flexible good unit is A or odd U: after fixing its H-parities (and, in odd U, a deleted H-cycle edge), every choice of one long root port is realizable with a freely chosen common phase. All other long ports are unselected. The two orientations of a weight-three thread have the following symmetric rule: no selected end allows either parity, one selected end requires equal labels, two selected ends require opposite labels.

Let F be any family of exact flexible good units closed under taking all good descendants in this directed graph. In particular every outgoing counted edge from F has its endpoint in F. A weight-three edge within one short unit is uncounted and is not included in the directed graph. All such edges and all weight-four edges incident to a patch consisting of F units can be left unselected on the patch side.

### Two-parent local extension

Given the already labeled parent ends of an exact flexible unit, let p_1,p_2 be the phases which would make each corresponding inside port label equal to its parent label, and let b_1,b_2 be the parent selected bits. If both bits are zero, root at parent 1 and use phase p_1. If only bit j is one, root at j and use phase 1-p_j. If both are one and p_1 != p_2, root at 1 and use phase p_2. These choices satisfy both threads and leave every child port unselected.

The only remaining case is b_1=b_2=1 and p_1=p_2. Use their common phase, leave both parent ports unselected, and put the unique root at one designated child port. This forwards a single selected request (a token) to that child. No other child port is selected. If a parent edge is oriented from a unit outside the patch, its state is arbitrary. The procedure works for arbitrary incidence parity offsets, not just even internal H distances.

## 2. Descendant-cycle reduction

**Theorem.** The undirected multigraph of inter-unit weight-three edges induced on F is a forest.

Suppose it has a cycle, allowing a length-two parallel-edge cycle. The acyclic orientation on the cycle splits it into directed paths from sources to sinks. Sources and sinks alternate in cyclic order. Choose one direction around the cycle and for every source designate the directed path starting in that cyclic direction and ending at its next sink. These paths are pairwise vertex-disjoint, including their distinct terminal sinks, and at least one exists. In a parallel-edge cycle choose just one of the two edges from its source to its sink.

Remove all cycle units and their full descendant closure in F. This is a union of whole short components, hence has only long boundary threads. Label the smaller graph by minimality, retaining first-edge exterior stubs as usual. Reinsert the removed units in their original peeling order using the two-parent rule. Only if the exceptional case occurs, forward a token on the designated next edge of a chosen path.

To see that no token gets stranded, every removed vertex which is not a cycle source has at least one parent within the removed set: this is true for cycle nonsources and for their proper descendants. At a vertex off all chosen paths, no inside parent forwards a token to it. Its inside parent therefore has an unselected end on that parent edge, so the exceptional case cannot occur. At a terminal sink, both its cycle parents are inside the patch, and one of its two incoming cycle edges is not a designated token edge. Again the exceptional case cannot occur. At every remaining possible exceptional vertex (a source or a nonterminal chosen-path vertex) the designated next edge exists. No outgoing edge leaves the descendant-closed patch. Thus every unit is labeled, all weight-three boundary edges and internal counted edges satisfy the rule, and the other long ports on the patch side are unselected. Unselected weight-four ports are compatible with all outside states. This extends the smaller admissible labeling, a contradiction. The argument also covers a whole-core patch, with no outside states.

Let f=|F|, c_F its number of components (zero if empty), and K_0 be the core vertices outside F units. Every F unit has exactly two parents and no outgoing edge to K_0. The number of inter-unit weight-three edges internal to F is f-c_F. Consequently the number of edges from K_0 to F is exactly f+c_F and at most 3|K_0|. In particular,

    f <= 3|K_0|.                                           (1)

No low-degree assumption on F units is used.

## 3. Semi-clean corridor reduction

Let B=12286, K=36861, C_0=208869 be the constants of the [clean-corridor lemma](girth15-A-cycles-clean-corridors-agent30.md). For an H-component outside F, mark its vertices incident to a weight-one edge, a weight-three edge with both ends outside F, or a feedback H-edge (an edge outside a chosen H-spanning tree). We claim the same bound as for clean corridors:

    |H-component| <= C_0 * number of marked vertices.      (2)

Here weight-three ports to F are allowed on an unmarked tree patch. The proof below supplies the necessary extension in place of the ordinary clean lemma. For an unmarked connected H-tree patch T with at most two H-boundary incidences, remove T and the full F-descendant closure of every F unit reached by a weight-three edge from T. Each included F unit has at least one parent inside the removed set (either in T or an earlier included F unit). Every included F unit will be reinserted with its root at a parent edge, never at a child or weight-four edge. Once the roots in T are chosen so that no included F unit receives two selected parent ends, the nonexceptional two-parent rule guarantees this reinsertion, even if its other parent is an arbitrary exterior state.

We describe the candidates for a root in T (all its non-H ports have weight four or weight three to F).

* An internal weight-four edge, including an edge to an included F unit, supplies a free root port; select it on the T side only.
* A weight-three port reaching an included F unit with both its parents in the removed set is free, provided that at most one T port to that F unit is selected. An included F parent always leaves its child edge unselected.
* An exterior weight-four port, or a weight-three port reaching an F unit whose other parent is exterior to the removed set, is a controlled port. Its associated exterior endpoint is the actual exterior core vertex of that weight-four edge or of that other parent edge. If that exterior endpoint's relevant port is unselected, the T root can be selected with either inside label. In the weight-three case this is because the F unit receives exactly one selected parent and its own phase is free. Each controlled weight-three port reaches a distinct F unit with only one parent in T.

The free candidates have a physical resource interpretation: one weight-four edge or one target F unit, with at most two T ports per resource. Choosing distinct free resources avoids both-ended weight-four selection and two selected T parents at any F unit. Controlled candidates need only have an unselected associated exterior port. A repeated associated exterior vertex among controlled candidates gives at least one such port, since those candidates use distinct exterior ports. Otherwise, as in the clean shortcut proof, a set of more than B distinct associated endpoints has two at residual distance at least 13. Replace their two retained leaf stubs by one length-two path, forbidding both exterior selections. The path is planar: concatenate the two erased routes to T with a path in T, using the internal H path of the relevant included F unit for each virtual weight-three candidate. These auxiliary routes through F units are pairwise internally disjoint because each controlled candidate reaches a different F unit. If two shortcuts are used on opposite sides of a cut in T, their paths are disjoint internally, using only their respective sides and distinct F targets; choose four endpoints pairwise at residual distance at least 13 exactly as in the previous lemma. The shortcut preserves girth at least 15 and cubic exterior degrees. The graph is strictly smaller (the patches for these shortcuts are large). The resulting selected bits at the outside endpoints refer to their original retained stubs when transferring the labeling back.

For a one-boundary tree T of size t, there are t+1 non-H ports. A free candidate suffices; otherwise t>=B gives a controlled pair. Choose the root, set the phase to meet the H-boundary label with inside bit zero, then reinsert the included F units. This proves t<=B-1. For a two-boundary T whose cut separates the boundary ends into sides of size at least K, each side has its size in non-H ports. If it has at least two free resources, it can choose one distinct from the other side's choice. Otherwise at most two ports are free and there are at least K-2=3B+1 controlled candidates. A repeated endpoint supplies a choice directly; otherwise choose distant pairs, and if both sides need pairs make their four endpoints pairwise far. As in the previous lemma, the two sides now have compatible root opportunities on distinct resources. If the boundary label parity permits, keep the full H-tree active and use one root; otherwise make the separating H-edge inactive and use both roots, one in each side. All other long ports of T remain unselected. In either construction every included F unit receives at most one selected parent: if it has an exterior parent and a T parent selected, the controlled opportunity guaranteed the exterior bit zero; if both parents are in the removed set, distinct resources suffice; if no T parent is selected, at least one inside parent is unselected. Reinsert in peeling order. Thus the same two-boundary obstruction holds.

A markless full H-component outside F is a tree. Remove it with the indicated F closure. It has at least one non-H port. A free root is compatible immediately. If its root is a controlled weight-four port, its free phase can satisfy even a selected exterior end. If its root is a controlled weight-three port and the other parent of its F target is selected, set the T phase to make the two required target phases opposite. The target can then use the nonexceptional two-parent rule. All other included F units have an unselected inside parent. This labels the patch, so the markless case is impossible. The skeleton counting proof of the previous corridor lemma now applies unchanged, proving (2).

## 4. Quantitative consequence

Write sigma=D-2n=J+s with the original notation, and let t be the number of A units outside F. Let n_0=|K_0| and m_{3,0} count weight-three edges both of whose ends lie in K_0. All good units outside F number at most t+b+u+p. Each counted edge of m_{3,0} is counted at one of these units; uncounted edges number at most q. The total excess counted over two per unit is s-q. Hence

    m_{3,0} <= 2(t+b+u+p)+s.

The feedback rank of the H-components outside F is at most 2L+u+2m1, by the original H-component count. Summing the mark bound gives

    n_0 <= C_0(6m1+2m_{3,0}+4L+2u)
         <= C_0(4t+36sigma),                              (3)

using m1<=5sigma from the relative C theorem and J>=2L+b+2u+2p. In the second inequality the terms 4b+6u+4p+4L are <=4J and 2s<=4s; the displayed constant 36 is a harmless relaxation. In particular this counts large H-components of K_0 without charging their many weight-three incidences to F.

By (1), a<=t+f<=t+3n_0. The earlier global mark bound yields

    n <= C_0(4a+34sigma)
      <= C_0(4t+12C_0(4t+36sigma)+34sigma).               (4)

Thus a uniform linear density surplus holds in every subclass where t<=M sigma with fixed M. An explicit special case: at exact peeling s=0, if every original good unit is flexible (A or odd U), take F to be all good units, t=0, q=0. Then m1<=3sigma, m_{3,0}=0 and feedback rank outside F <=2L+2m1. Consequently n_0<=C_0(18sigma+4L)<=20C_0 sigma and

    n <= C_0(240C_0+34) sigma.                            (5)

This is a uniform positive linear surplus in the total core order, not another constant integer gap, for the indicated class. The exact coefficient is intentionally very coarse.

More generally take the maximal descendant-closed family of exact flexible units: delete all intrinsic good units and all excess-count good units and their good ancestors. The excluded nonflexible/excess targets number O(sigma), since the intrinsic count is at most J and each excess unit spends at least one unit of s-q. Formula (4) shows that a hypothetical sequence with sigma=o(n) must have linearly many A units **in the ancestor region of those targets**. Large descendant-closed exact flexible regions, even of unbounded degree, are no longer an independent obstruction. The remaining task is to bound that ancestor region or handle terminal intrinsic/excess constraints. No unrestricted linear bound is claimed.

## 5. Replay

[Standalone JS diagnostic](../sims/girth15-descendant-forest-agent30.js) generates 40,000 exact-two-parent acyclic multigraphs with up to 71 units and independent incidence signs, parent bits and labels. It finds 36,699 with an undirected cycle, constructs the disjoint directed routes, takes descendant closure and checks every realized counted thread; 5,796 actual token transfers occur, all successful. The analytic proof handles arbitrary size and exterior states. This tests the directed extension, not the planar shortcut geometry, which is proved separately above.
