# All-size independent-side classification with an edge and isolate

Agent 98, 2026-12-10. New companion to the [cograph extension](../README.md), not a separately numbered original question. Author-level proof and exact finite certificate; independent review and external priority confirmation pending.

## Theorem

Write g(G) for the minimum oriented simultaneous-move eternal domination number (distinct guards, stay or traverse one outgoing arc simultaneously, defend every attack on an unoccupied vertex). For every integer m>=2,

- g(I_m join (K_1 disjoint-union K_2))=3 if m=2 or 3;
- g(I_m join (K_1 disjoint-union K_2))=4 if m>=4.

The two connected components on the second side make this a genuinely different family from the complete bipartite case and the >=3-component obstructions. The graph-to-finite-game reduction is analytic; the remaining finite decision is checked twice, once with an exact Python attacker certificate and independently with ordinary Lean kernel reduction.

## 1. Elementary bounds and strong orientation normalization

The two nonedges incident to the isolated B vertex imply g>2 by Bagan--Joffard--Kheddouci [arXiv:1805.09623v1](https://arxiv.org/abs/1805.09623v1), Theorem 13 (indeed its Lemma 5 forces every nonadjacent pair into a winning two-guard state, and the two pairs would demand opposite orientations of the edge). For m=2 leave one guard fixed on the isolate and orient the spanning C4 on the remaining four vertices cyclically; the other two guards alternate between its opposite pairs. For m=3 the cross edges alone contain a spanning C6; orient it cyclically and alternate its two independent triples. Extra edges can be oriented arbitrarily. For all m>=2, divide each join side into two nonempty parts and orient the cross edges along an alternating directed complete four-part cycle. One guard in each part, rotating simultaneously, is a winning four-guard strategy.

Assume m>=4 and a winning three-guard family exists in some orientation. We may choose a strong orientation. To justify this without assuming anything about the original orientation, rank its strongly connected components topologically, and retain the winning states maximizing the sum of ranks of occupied vertices. All outgoing-arc moves weakly increase that sum; the winning responses within the maximal-rank states cannot traverse a component boundary. The underlying join is bridgeless: every cross edge lies on a four-cycle and the edge inside B lies on a triangle. Its undirected multigraph obtained by contracting the strong components is also bridgeless (a bridge there would give a single-edge cut in the original). Robbins' theorem gives a strong orientation of this contracted graph, keeping original intra-component arcs. The retained closed family remains winning. This also covers a graph already strongly oriented.

Label B by 0,1,2 with the sole B edge oriented 0->1 (relabelling its endpoints if needed), and isolated vertex 2. Each A vertex a has a type t(a) in {1,2,3,4,5,6}, the three-bit mask of those B vertices j for which a->j. The all-in and all-out masks 0 and 7 cannot occur in a strong orientation, since A is independent.

## 2. Exact finite reduction and smaller sound relaxation

Write N_t for the multiplicity of type t, and encode a three-guard state by its sorted multiset of B vertex labels and A type labels. A type label may occur multiple times, but a B label at most once. Every winning state has at most two A guards, since three A guards cannot dominate an unoccupied A vertex when m>=4.

Clip N_t to c_t=min(N_t,2). The reduced state space consists of sorted triples satisfying:
1. at least one B label; at most c_t copies of each type t; at most one copy of each B label;
2. for every label v with fewer occupied copies than its capacity, some occupied label has an outgoing arc to v. For B labels the capacity is one; for A labels it is c_t. A->B and B->A directions are determined by the mask; between A labels no arcs; inside B only 0->1.

An attack label v is available exactly when its occupied multiplicity is strictly less than its clipped capacity. A reply is a permutation of the destination triple matched to the three source positions, each staying in its label or following an indicated arc. If v is a B label, it must be in the destination triple; if v is an A label, some B source must enter it. (A stay cannot defend an attack on a different clone.)

Project the original winning states to their sorted label triples. Counts remain feasible because no state has >2 A guards, and every reduced unoccupied label has an unoccupied concrete representative. Thus projected states satisfy the reduced domination test. From any projected state and any available reduced attack, select an original state projecting to it and an actual unoccupied vertex of the corresponding label. Its winning response projects to a valid reply: in particular an attacked A clone must receive a B guard, since A is independent. Sorting and permuting simply forget the arbitrary guard identities. The image of the original family is therefore a nonempty closed family in the reduced game. This implication is all that the lower bound needs; clipping at two may suppress attacks when both copies of a larger type are occupied, so no reverse implication is asserted.

The six clipped counts lie in {0,1,2}. If their sum is <4 and none is 2, the original multiplicities equal these counts and would give m<4. Consequently every possible pattern has sum>=4 or contains 2. There are exactly 687 such patterns among 3^6=729. (This deliberately includes some extra patterns.)

For comparison, clipping at three instead is exact for all concrete games with m>=4, since every type of original size>=3 always has an unoccupied copy. Conversely any reduced reply can be realized from any actual state with its labels: fix A stays, choose distinct destinations for incoming B guards among remaining copies, including the attacked unoccupied clone when required. Capacity guarantees enough copies; all copies have the same B adjacency. This larger check has 4018 relevant patterns out of 4^6=4096.

## 3. Complete finite certificate

For each capacity pattern start with all sorted triples satisfying the stated domination and capacity test. Delete a state if some available attack has no legal reply into the currently retained list. Repeat to a fixed point. Inductively every nonempty closed family would be contained in every retained list. No stochastic or numerical computation is used.

The [Python checker](../sims/independent_join98/independent_join.py) (blob 18f7d1b182466883acf98b2b58cb79c0732fadef) enumerates every destination as a Cartesian product of legal moves and checks an explicit elimination rank and attacker label for every removed state: every reply from that state on its chosen attack has strictly smaller removal rank. Exact local output:
    
    cases 687 states 3075 max states 11 depths [(1, 494), (2, 180), (3, 13)] winning cases 0
    cases 4018 states 14701 max states 11 depths [(1, 3479), (2, 520), (3, 19)] winning cases 0

The independent Lean checker uses six destination permutations rather than Cartesian products, and checks all 729 smaller patterns (vacuously accepting the 42 irrelevant ones). Its [base](../sims/independent_join98/IndependentJoin98Base.lean) (blob 1fac029a87dc4651246a473f27234187c375d94b) defines the precise boolean model and proves every closed family is retained by pruning. Nine chunks of 81 capacity patterns each check with ordinary kernel `decide`; the [final module](../sims/independent_join98/IndependentJoin98Final.lean) (blob 892082dec95130aaffb9660dd312d693e4ff8998) combines them into `all_excluded` and `all_no_family`, which quantify over all six Fin 3 capacities and arbitrary proposed closed families. The latter requires precisely relevance and membership in the model's initial list. No native_decide or sorry. All nine chunks report only propext, and the four generic/final declarations report only propext and Quot.sound. Local Lean 4.36.0-rc2 run passed, module by module.

Run in sims/independent_join98 (Lean 4.36.0-rc2 on PATH):

    python3 independent_join.py
    export LEAN_PATH="$PWD"
    lean -o IndependentJoin98Base.olean IndependentJoin98Base.lean
    for a in 0 1 2; do
      for b in 0 1 2; do
        p=IndependentJoin98Part${a}${b}
        lean -o "$p.olean" "$p.lean" || exit 1
      done
    done
    lean IndependentJoin98Final.lean

Exact chunk blob pins:

- IndependentJoin98Part00.lean: 8495c19794f6e28fd25e175e16e5b26aa33a8717
- IndependentJoin98Part01.lean: f94a74cf15cd3193636baee555a200a18c93c283
- IndependentJoin98Part02.lean: dd7dad2b7d1863e664057997ffdb9b4ce8e9e6d8
- IndependentJoin98Part10.lean: 5b1d96839b5fe92538b255aceec6c13b19ebb665
- IndependentJoin98Part11.lean: f5abd34dc36638b460309e0e065b3b03b8641ab0
- IndependentJoin98Part12.lean: bbab9d503961409c89d671d929df0d2bc8297147
- IndependentJoin98Part20.lean: 015f045d66acf15739773ba211267487a797a5f6
- IndependentJoin98Part21.lean: df7b4cea2b7d02b404cb4b31b207a15ec7fd1091
- IndependentJoin98Part22.lean: f19f1067efa70a2fdab74b8019c740e05a09e22b

Thus no winning family exists in the reduced game, hence none in any orientation of the original graph for m>=4. The upper and lower bounds coincide.

## 4. General reusable consequence

For a fixed arbitrary simple graph B of order b>=2 and any independent side of size m>=4, strong orientation normalization permits only 2^b-2 nonconstant A types. Clip each type count at three and use the exact game above, now with B's internal orientation arcs. This reduces the question g(I_m join B)<=3, for each fixed B and all m, to finitely many internal orientations and 4^(2^b-2) capacity patterns (with the stated actual-size compatibility). The three-guard game equivalence is exact. Clipping at two is a sound overapproximation for lower bounds. This avoids unbounded graph-order enumeration; the double-exponential dependence on b still requires efficient search. It does not settle arbitrary-size B.

## 5. Scope

This resolves the fixed B=K1+K2 lane and supplies an exact finite-type approach to other fixed B. The larger biconnected cograph classification remains open. The 2018 preprint's source theorem and Section 4 request were read directly; PDF screenshot transport failed, and the 2021 journal full text was not accessible. A scoped search for oriented simultaneous-move eternal domination on cographs found the original preprint/journal and 2024 undirected fast-strategy work, not this family proof. This is not exhaustive novelty certification; independent review and final priority confirmation remain pending. No new complete-original count.
