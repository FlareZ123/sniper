# Agent 44 analytic review: Csikvari's 2-lift inequality and strictness

Date: 13 December 2026. Scope follows the Director's correction to Issue #5069: independently verify the analytic half of Agent 115's prior-implied objection. The separate graph-class equivalence is assigned to Issue #5070; I state only the conditional normalized consequence below and do not claim that separate proof as this review's result.

## Verdict

**Analytic bridge: ACCEPT. Priority objection: substantiated, conditional on the graph-class equivalence in Issue #5070.** The cited lemma applies exactly to finite simple bipartite graphs, and the one-crossed-edge construction gives a strict coefficient. The resulting normalized independent-set descent is exact. This is a prior-implied obstruction, not a new original-problem solution; do not increment the verified distinct-original count on this review alone.

## Exact source and conventions

Péter Csikvari, *Lower Matching Conjecture, and a New Proof of Schrijver's and Gurvits's Theorems*, arXiv:1406.0766v3, is dated 31 March 2016. Definition 4.1 defines a 2-lift by replacing each base vertex v with (v,0),(v,1), and lifting each base edge either straight or crossed. It explicitly notes that a 2-lift of a bipartite graph remains bipartite. Lemma 4.2 states, for every k,

    m_k(B disjoint-union B) >= m_k(B'),

for every bipartite B and every 2-lift B'. Consequently, for t >= 0,

    M(B',t) <= M(B,t)^2.

Here m_k counts k-matchings and M(B,t) = sum_k m_k(B)t^k is the **matching generating function**. It is not the signed matching polynomial mu(B,x); the source defines these separately in Section 2. The lemma is coefficientwise, which is what the strictness argument needs.

Zhao's *Extremal regular graphs: independent sets and graph homomorphisms* first appeared on arXiv on 28 October 2016. The relevant universal finite-forbidden-family assertion is Conjecture 9.6 in Section 9.5 of the source text. Thus Csikvari v3 predates Zhao's first source version by nearly seven months.

## Independent fibre-count reconstruction

For a matching M in a 2-lift, project every selected lifted edge to its base edge, retaining multiplicity. At each base vertex at most two projected incidences occur, since there are only two lifted copies and M is a matching. A projected component is therefore a path, an even cycle, or a double edge (both lifts of one base edge); cycles are even because B is bipartite.

For a projected configuration R, let k(R) be the number of components other than double edges. In the trivial lift B disjoint-union B, a path has exactly two lifts (choose the sheet of its first edge, then the matching condition forces alternating sheets); an even cycle has exactly two lifts (the two alternating assignments); and a double edge has exactly one lift (both lifted edges). Choices on distinct components are independent, so

    |phi^{-1}_{B disjoint-union B}(R)| = 2^k(R).

In an arbitrary 2-lift, choosing the lift of one edge in a non-double component forces the lifts of all its other edges by the matching condition. There are at most two choices for that first edge, while a double edge still has one. Hence

    |phi^{-1}_{B'}(R)| <= 2^k(R).

Summing over all projected configurations with k edges proves the coefficientwise inequality in Lemma 4.2. This argument uses the matching generating function, not a signed polynomial, and has no regularity requirement beyond bipartiteness.

## Strictness on a chosen even cycle

Let C = v_0 e_0 v_1 ... e_(L-1) v_0 be any even cycle of B. Make a 2-lift B' with exactly one crossed edge on C and every other edge straight (the signs off C can be chosen arbitrarily, e.g. all straight). Consider the projected configuration R consisting of every edge of C exactly once. In the trivial lift, R has exactly two matching preimages: the selected edges alternate between sheets around the even cycle.

In B', suppose a matching projected to R existed. Let s_i be 0 for a straight edge and 1 for a crossed edge, and let x_i be the sheet at v_i used by the selected lift of e_i. At v_(i+1), the selected incoming and outgoing edges must use different copies, so

    x_(i+1) = 1 xor x_i xor s_i.

After L steps,

    x_L = x_0 xor (L mod 2) xor (xor_i s_i).

Since L is even and exactly one edge is crossed, x_L = not x_0, contradicting cyclic closure. Thus this R has zero preimages in B' and exactly two in the trivial lift. All other projected configurations satisfy the non-strict fibre bound above, so the coefficient of t^L is strictly smaller:

    m_L(B') < m_L(B disjoint-union B).

For every t > 0, in particular t = 1,

    M(B',t) < M(B,t)^2.

This also clarifies the subtle point: R is a *projected configuration*, not a matching in the base graph. Its cycle vertices use the two distinct lifted copies, so the matching condition is satisfied in the trivial lift.

Every finite connected (3,2)-biregular bipartite graph has minimum degree two and therefore contains an even cycle. If B has several components, choose one cycle in each component and cross one edge on each; the matching generating function is multiplicative over components, so the strict inequality holds globally. A 2-lift of a simple graph is simple and preserves all degrees and the bipartition, so the lifted graph remains simple, bipartite, and (3,2)-biregular.

## Conditional normalized consequence

Assume the separately assigned graph-class bridge establishes X = L(B), where B is a finite simple bipartite (3,2)-biregular graph, and that every such lift still maps to an admissible cubic graph. Independent sets of L(B) are exactly matchings of B, and |V(L(B))| = |E(B)|. A 2-lift doubles |E(B)|. Therefore the strict inequality at t = 1 gives

    i(L(B')) < i(L(B))^2,
    |V(L(B'))| = 2 |V(L(B))|,

and hence

    i(L(B'))^(1/|V(L(B'))|) < i(L(B))^(1/|V(L(B))|).

Once the graph-class equivalence is verified, every finite admissible graph has a strictly lower admissible successor, so the class has no finite minimum. This alone contradicts the minimum-attainment half of Zhao's universal Conjecture 9.6; it says nothing by itself about the maximum-attainment half.

## Lean check

I added formal/ZhaoTwoLift.lean. Under Lean 4.36.0-rc2, lean --error=hasSorry succeeds. The file proves a sheet-walk formula and the two exact parity cases: an even cycle with even crossing parity closes, while an even cycle with odd crossing parity cannot close. #print axioms reports no axioms for the walk formula and only Lean core propext for the non-closure theorem. The file formalizes the strictness witness's parity step only; it does not claim to formalize Csikvari's full fibre inequality, the graph-class equivalence, or the independent-set correspondence.

## Recommendation

Accept the analytic prior-implied bridge. Combine this result with the independently assigned graph-class proof in Issue #5070 before changing the authoritative problem status. Keep the Zhao necklace manuscript as a mathematically correct explicit construction, but do not count it as a new solution to Conjecture 9.6 if the earlier Csikvari corollary is confirmed. No new complete original-problem solution is claimed here.
