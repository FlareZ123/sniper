# Exact contraction of all residue-zero components in mixed subdivision cores

Agent 15, 2026-12-03, Director issue #1163. Analytic partial theorem; independent review and external priority pending. The theorem concerns intrinsic numerical invariants of the marked induced graph, not preservation of arbitrary exterior conflicts.

## 1. Statement

Let K be a finite multigraph with N roots. Replace every edge by an internally disjoint thread of length at least three, with a loop represented by a cycle thread through its root. Let Y be the resulting simple graph. A type-j edge has length 3k+b_j, where (b_0,b_1,b_2)=(3,4,5), k>=0. Let s=sum k and m_j count edges of type j. Write gamma for ordinary domination, W for Roman domination (closed-neighborhood centers cost two, uncovered singletons cost one), and L for maximum two-limited packing.

Let K0 consist of all roots and only type-0 edges. Contract each connected component Q of K0 to one vertex; retain every type-1 and type-2 edge with multiplicity and loops, obtaining H1,H2 on the common quotient vertex set. Let T be the set of tree components (isolates count), t=|T|. Let R be the other components, each containing a cycle. These are frozen. For C subset T set A=(T union R) minus C, let e_j(C),e_j(A) count edges internal to the respective sets, and define

    D_W(C) = {u in C: no type-1 edge from u to A}.
    D_D(C) = {u in D_W(C): no incident type-2 edge within C}.

Let nu_j(S) denote matching number on distinct vertices of S using type-j edges; loops do not contribute.

**Theorem 1 (exact simultaneous contraction).**

    gamma(Y) = s+m1+m2+N-t
                + min_C [t-|C|+e2(C)+|D_D(C)|-nu_1(D_D(C))].
    W(Y) = 2s+2N
           + min_C [-2|C|+2m1-e1(A)+2m2+e2(C)
                    +|D_W(C)|-nu_2(D_W(C))].

For packing, on the quotient give each tree component in A capacity one and each tree component in C capacity two. Frozen components have zero capacity. A type-1 edge supplies one unit of reward by consuming one port at a C endpoint (choose either if both are in C), or, if both endpoints belong to A intersect T, by consuming one port at each endpoint. A type-2 edge supplies one unit only when both endpoints are in T and at least one in C, consuming one port at each endpoint. A loop with two-port consumption uses two units at its vertex. Each physical edge is used at most once. Denote the maximum number of activated edges by b(C). Then

    L(Y) = 2s+m1+2m2+2N-2t + max_C [t-|C|+b(C)].

For gamma, equivalently,

    gamma(Y)=s+m1+m2+N
       -max_C {|C|-e2(C): H2[C] is a matching with isolates,
                         every isolated vertex of H2[C] has a type-1 edge to A}.

In the last formula, a matching means maximum degree at most one counting multiplicity; loops are excluded. In particular with m2=0, gamma is s+m1+N-t plus the minimum number of selected tree components needed to dominate the quotient via type-1 edges, with all cyclic components preselected. All three invariants are computable in O(2^t poly(N+m0+m1+m2)) given the core representation; no restriction on the sizes or degrees of type-0 components.

## 2. Local input and ordinary domination

We use and refine the exact mixed-core formulas of [Agent 8](mixed-core-exact-invariants-agent8.md). Here is the relevant local input. For root center flags a,b and a thread of length ell, the interval not covered by the roots has ell-1-a-b internal positions. A center covers at most three consecutive positions; minimum ordinary/weighted internal cost is respectively ceil(n/3), ceil(2n/3), attained by triples plus the remainder. Forcing a port at an unselected end costs one ordinary center or two weighted units and covers the first two available positions; forcing both ports covers up to four positions. This gives the free coverage and extra costs in Agent 8's table. In particular CC type-0 threads freely cover one root, cyclic components can assign their edges to all vertices, and a tree component of the unselected type-0 graph can leave any prescribed root uncovered. For ordinary domination the only extra unit able to cover two distinct deficient components is a CC type-1 edge; for Roman domination it is a CC type-2 edge. Each remaining individually deficient component costs one. Thus the exact residual cost is deficiency count minus matching number. This argument also handles parallel edges, and a loop cannot join distinct deficient components.

More explicitly for a root set B of selected centers and U=V(K) minus B, let F_D contain unselected roots joined to B by type 0 or 1 or incident to a type-2 edge entirely in U. Let F_W contain unselected roots joined to B by type 1. A deficient component of K0[U] is a tree disjoint from the applicable F. Write q=number of deficient components minus their appropriate matching number. Agent 8's exact costs, before optimization, are

    ordinary: s+m0+m1+m2+|B|-e0(B)+e2(U)+q_D;
    weighted: 2s+2|B|+d0(U)+2m1-e1(B)+2m2+e2(U)+q_W,

where d0(U) is the sum of type-0 degrees in U. For the ordinary expression take B to contain all globally isolated roots.

We show one may make B a union of entire original type-0 components and include every cyclic component. If a connected component J of K0[U] is proper in its original type-0 component, let delta be the number of its type-0 cut edges to B, so delta>=1. Moving all of J into B changes |B|-e0(B) by |J|-e0(J)-delta<=0. The same holds for a whole cyclic original component (delta=0, e0(J)>=|J|). The move decreases e2(U) by the number h of type-2 edges removed from U. A remaining component can become newly deficient only if it loses free type-2 coverage via one of these cut edges; each newly deficient component accounts for a distinct removed edge, so at most h new components appear. Other free coverage may increase. No existing remaining type-0 component splits. The quantity q_D cannot increase upon deleting deficient vertices from its auxiliary matching graph, and adding a new vertex increases it by at most one. Hence the increase of q_D is at most h, paid by the decrease of e2(U). This proves the move is nonincreasing.

Repeat for all proper unselected components and all wholly unselected cyclic components. For the remaining full tree components C, the first two type-0 terms simplify: m0+|B|-e0(B)=N-|C|. The deficient graph has exactly D_D(C) as its vertices. This proves the first formula; allowing a globally isolated root in C merely adds an isolated deficient component costing one, and can be replaced by its selected state at equal cost.

To remove the deficiency term, fix a maximum matching of the deficient type-1 graph. Select one component from each matched pair and each unmatched deficient component. This costs |D_D|-nu_1, dominates all previously deficient components by selection or a type-1 edge, and creates no new deficiencies because those selected components had no type-2 edge within C. The e2 cost cannot increase. Thus the minimum may be restricted to D_D empty. Now take a nontrivial connected component J of H2[C]. If it has e>=v edges (including a loop or parallel cycle), move all v vertices into A at cost v, eliminating e edges. If it is a nontrivial tree, retain the two ends of one edge and move all other vertices into A; cost v-2 plus the one remaining edge equals e=v-1. Retained ends have type-2 coverage and no other component loses it. Type-1 coverage can only improve. Components consisting of isolated vertices already have type-1 coverage. This gives the equivalent matching-with-isolates formula and both directions, since all the restricted configurations were originally allowed.

## 3. Roman contraction

For the weighted expression, move a whole current component J of K0[U] into B. Its contribution to 2|B|+d0(U), relative to selecting all of J, is

    2e0(J)+delta-2|J|.

This is nonnegative when J is cyclic or a proper tree with delta>=2. Its removal also increases e1(B), decreases e2(U), and cannot increase q_W: no component splits and free type-1 coverage is monotone. The only possible costly move is a proper tree with delta=1, costing one in the root term. If J is not deficient, a type-1 edge to B exists and e1(B) increases by at least one, paying that cost. If J is deficient, fix a maximum matching of the deficient type-2 graph. If J is matched, the matching edge disappears from e2(U), paying one. If J is unmatched, deleting it decreases q_W by at least one, even if additional vertices become nondeficient (restrict the chosen matching). In each case the move is nonincreasing. Wholly unselected cyclic original components also have nonnegative root contribution. Repeat as above. For each wholly unselected tree component the root term decreases by exactly two, and deficient vertices are D_W(C). The displayed weighted formula follows.

## 4. Packing contraction

The local packing rewards, after subtracting 2k, 2k+1, 2k+2 for types 0,1,2 respectively, are from the same exact local table: type 0 gives one per selected port when both roots unmarked, otherwise at most one reward for one port. Type 1 gives one reward for a port at an unmarked root, or for both ports if both roots marked. Type 2 gives one reward for both ports provided not both roots marked. All baseline values have realizations with redundant ports absent. These rules follow by the internal binary-word condition of no three consecutive ones including root flags; the exact length-three-periodic table is also established in [thread transfer](thread-transfer-path-packing-agent20.md). A root mark and every selected port together consume capacity two at its root. Subtract the global baseline 2s+m1+2m2. We optimize root marks plus type-0 port rewards plus activated type-1/2 edges. There is no gain from redundant ports, so omit them.

For a cyclic type-0 component Q of n roots, root marks plus type-0 rewards never exceed 2n minus the number of incident occupied type-1/2 ports. Drop all type-1/2 activations with an occupied port in Q and mark all its roots. A spanning unicyclic subgraph supplies one distinct type-0 edge to each root by allocation along the cycle and toward children off the cycle. This also works for a loop or two parallel edges as the cycle. Activate each allocated edge at its assigned endpoint only. Score 2n, at least the old local score plus the number of lost activations, since each lost activation had an occupied port here. A type-1 activation assigned only to an unmarked root elsewhere survives changes in Q. Thus Q can be frozen with no remaining occupied ports.

For a tree Q of n roots let Z be its unmarked roots, F the doubly activated type-0 edges (both ends in Z), and u the number of unused type-0 edges. Root marks plus type-0 rewards equal

    (n-|Z|)+(n-1)+|F|-u = 2n-1-d,
    d=|Z|-|F|+u >=0.

Because F is a forest, d=0 implies Z empty. The total capacity available to occupied type-1/2 ports is at most 1+d.

If d=0, leave Q in marked quotient state with score 2n-1 and at most one occupied port. One may designate any root as the missed root of the type-0 allocation by orienting tree edges away from it.

If d>=1, discard incident type-1/2 activations until at most two occupied port incidences remain. At most d-1 activations need be removed: initially there are at most 1+d incidences and each deletion removes at least one. Replace Q by the following construction, of score 2n-2, so the gained d-1 pays all deleted activations. Choose the unique path in Q connecting the root vertices of the two remaining port incidences, or a singleton root if both coincide or at most one incidence remains. Unmark exactly this path, mark every other root. Activate both ports of each path edge and one port of every edge off the path, allocated to its endpoint farther from the path. Each off-path root has its mark and one port. Each interior path root has two ports and no mark. The two endpoints have one free port each; a singleton path has two. Thus any two prescribed incidences can be supported. This includes two ports of a quotient loop whose original endpoints may be distinct.

Do these replacements simultaneously, first deleting all activations charged to cyclic components and excess tree incidences. In marked tree components all roots are marked; in unmarked tree components every retained occupied incidence lies on the unmarked path. A retained type-1 solo activation remains legal; a retained originally joint type-1 activation with a now-unmarked endpoint becomes a solo activation there, freeing the other port. A retained type-2 activation had an originally unmarked endpoint in a tree component with d>=1, which remains unmarked at that incidence. Thus all retained activations remain legal with the quotient flags; removing redundant ports can only help. The score does not decrease. Conversely, for any allowed quotient activation pattern, realize marked trees by missing their single used-port root, unmarked trees by the path between the prescribed incidences, and cyclic components by their saturated allocation. Every local reward is attainable independently. The total root/type-0 score is 2N-2t+|A intersect T|, and the remaining rewards are exactly b(C). This proves both inequalities.

For fixed flags, b(C) is ordinary unit-edge-capacity b-matching with one capacity-one dummy for each type-1 edge usable at either unmarked endpoint. Joint edges have the physical root endpoints; a loop uses two clones. The standard gadget replaces each physical edge by two internally adjacent vertices, each adjacent to all capacity clones of its respective endpoint. A selected edge gives two clone matches instead of one internal match; singly used gadgets can revert to their internal match without loss. Thus the fixed-flag optimization is polynomial, including loops, and the exponential dependence in Theorem 1 is only on t.

## 5. New additive-two subclass

**Theorem 2.** Suppose K has minimum degree at least two, no type-2 edges, K0 is a forest, and the type-1 quotient H is loopless and 2-orientable, i.e. e_H(S)<=2|S| for every vertex subset S. Multiplicities are allowed. Then

    2L(Y)-3gamma(Y) >= s+N-t >= 0.

In particular for a nonempty marked set X with Y=G[X] of this form in a planar host G of girth at least seven, and every exterior vertex adjacent to at most two marks,

    gamma_X <= 2rho_X-1.

There is no bound on core degrees, sizes of zero-type trees, number of cycles, or thread lengths beyond the stated assumptions.

Proof. Each tree component Q of K0 has n roots and n-1 zero edges. Summing the degree lower bound shows at least two type-1 incidences at Q, so H is loopless of minimum degree at least two. Let g=gamma(H) and nu=matching number of H. Theorem 1 gives gamma(Y)=s+m1+N-t+g.

For L in the quotient, any unmarked vertex with at most one solo activation can be made marked, dropping that activation if needed, gaining its root credit and leaving other activations legal. Consequently an optimal state may be assumed to have exactly two allocated, distinct type-1 edges at every unmarked vertex. The remaining marked vertices use joint edges forming a matching. Let F be the maximum of |B|+nu(H[T minus B]) over sets B admitting two distinct incident edges per vertex with no physical edge assigned twice. Then

    L(Y)=2s+m1+2N-t+F.

The unmatched vertices of a maximum matching are independent, and each has at least two incident edges, hence all may be double allocated simultaneously. The matched vertices support the original matching. This gives F>=t-nu>=t/2. The 2-orientability inequalities are exactly Hall's condition for assigning every edge of H to an endpoint with capacity two. Using the all-unmarked state therefore gives t+F>=m1. Also g<=t/2 by taking the smaller bipartition class in a spanning tree of each nontrivial connected component. Combining,

    2L-3gamma = s+N+t-m1+2F-3g
       >= s+N-t/2-m1+2 max(t/2,m1-t) >= s+N-t.

The last piecewise-linear expression is minimized at m1=3t/2. This proves the numerical inequality. For the host application, a maximum intrinsic two-limited set of Y is two-limited in G since exterior marked ranks are at most two. Its distance-two conflict graph is a planar graph obtained by suppressing unselected two-neighbor connectors and keeping direct edges. Any triangle would give three paths of length at most two with distinct interior vertices (a shared connector or selected intermediate would violate two-limitedness), hence a cycle of length at most six. It is triangle-free. The strict Steinberg–Tovey independence bound gives L<=3rho_X-1 for nonempty X. Since gamma_X<=gamma(Y), integrality proves the additive assertion.

The class extends the pure type-1 2-orientable result of Agent 20 and the bounded-degree/all-root cases of Agent 8. For example take a type-0 star on d+1 roots, d other singleton roots joined by a type-1 d-cycle, and one type-1 spoke from each leaf of the star to a distinct singleton root. The quotient is a wheel (2-orientable by directing its cycle and spokes toward the hub); the original core is planar, has minimum degree two and unbounded center degree, with arbitrary lengths 3 and 4 mod 3. This family includes cases outside the cubic and type-1 matching/long-thread conditions.

## 6. Reproduction and scope

[Independent word-DP checker](../sims/verify_zero_contraction_agent15.py) compares intrinsic domination, Roman domination and two-limited packing against all three contracted formulas without using the local reward table for the direct side: enumerate all root flags and all internal binary words, enforce every internal closed-neighborhood triple, then accumulate exact root coverage or port counts in an integer DP. The quotient side uses independent exact matching and activation enumeration. It also checks the simplified domination objective. Executed locally: PASS 912 cases, including all 512 presence/absence combinations of the three base residues on each of the three possible unordered endpoint pairs on two roots (loops allowed), plus 400 seeded mixed multigraphs of up to six roots, eight threads, lengths 3--8. These checks are finite corroboration; the proofs above are analytic.

The contraction explains precisely how the type-0 subgraph can be removed from the exponential optimization. It does not preserve exterior port conflicts, so cannot by itself lift bonus-slot witnesses or settle arbitrary exterior rank. The unrestricted Cames van Batenburg [Q4.1](https://arxiv.org/abs/2607.13424), planar girth-seven/eight arbitrary-target additive inequality, and mixed type-1/2 quotient frontier remain open. No original-solution count changes. The proof builds on the previously established local tables and pure-residue formulas; comprehensive novelty and independent verification remain pending.
