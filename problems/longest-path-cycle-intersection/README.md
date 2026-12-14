# Zhan — intersection of a longest path and a longest cycle

**Status: proposed / open.** No complete proof or disproof is known in the evidence reviewed here. The general conjecture is open; an author-level exact proof for k=8 is now available below.

## Exact original statement

Xingzhi Zhan, *Intersection of a longest path and a longest cycle in a k-connected graph*, arXiv:2612.14683v1 (submitted 8 December 2026), Conjecture 1:

> Let k >= 2 be an integer. A detour and a cummerbund in a k-connected graph always have at least k common vertices.

Here a detour is a longest simple path in the finite simple graph, and a cummerbund is a globally longest simple cycle. Equivalently, for every finite simple k-vertex-connected graph G, every globally longest path P and globally longest cycle C satisfy |V(P) intersect V(C)| >= k.

The bound is sharp for every k >= 2. Zhan's Section 3 gives bipartite examples K_{k,2k+1} (and a one-edge nonbipartite variant) with a longest path and longest cycle whose intersection has exactly k vertices.

## Source and dated open-status evidence

- Original source: https://arxiv.org/abs/2612.14683, v1, submitted 2026-12-08; PDF https://arxiv.org/pdf/2612.14683.
- The source explicitly labels the assertion Conjecture 1 and states Theorem 1 only for 2 <= k <= 7. It says that the same ideas yield a more involved proof for k=8 and that k=9 admits a computer-assisted proof, but those cases are not included in the stated Theorem 1.
- The source states that the author is unaware of an earlier statement of this mixed detour/cummerbund conjecture. Earlier related problems are the Scott Smith conjecture for two longest cycles and Hippchen's conjecture for two detours; Zhan notes that the former implies the latter.
- Public follow-up evidence dated 2026-12-12: the AFTD formalization project reports a Lean-verified theorem for the stronger fixed-endpoint-path setting giving
  r^2 <= (t+1)(5r+4t(t-1)),
  where t=|V(P) intersect V(C)| and r=max(k-t,0). This yields t=Omega(k^(2/3)), but is sublinear and does not settle Zhan's linear conjecture. The AFTD page identifies the theorem as `op3440_fixed_path_cycle_two_thirds`; the project reports standard Lean axioms only. This is external partial work, not an independent review performed in this dossier.
- Earlier AFTD work also reports a cubic 3/5-power bound for the same fixed-endpoint setting. It is superseded as the strongest exponent by the 2/3 result and should not be treated as a separate original problem.

## Known results and precise frontier

1. **Sharpness:** examples attain intersection exactly k, so no stronger universal lower bound is possible.
2. **Small connectivity:** Zhan proves 2 <= k <= 7; the new chain-connector proof covers k=8, pending independent review.
3. **Author-reported additional cases:** the paper describes a more involved argument for k=8 and a computer-assisted proof for k=9, without including these in Theorem 1. Verify the exact claims and certificates before treating them as established.
4. **General quantitative lower bound:** the AFTD follow-up gives an Omega(k^(2/3)) lower bound even when the path is only longest between its prescribed endpoints and has at least k vertices. This stronger hypothesis direction is useful: a globally longest path is a special case.
5. **Open target:** prove the exact linear bound t >= k for all k, or find a counterexample. Since sharp constructions are known, any affirmative proof must attain the bound without increasing it.

## Research objective and proof obligations

- Reconstruct the original weighted-cycle exchange argument: add an edge between the endpoints of the detour, duplicate common edges, assign the closing edge weight c-p, and show every cycle in the resulting multigraph has weight at most c.
- Understand the site/track multigraph and the tour-complement exchanges. The published proof reduces to finitely many cyclic orders because t <= 6 follows from assuming t < k <= 7. The principal obstruction for general k is replacing this finite cyclic-order classification by a uniform structural argument.
- Determine whether the AFTD 2/3-power inequality can be sharpened to linear order by exploiting global path maximality (rather than only fixed-endpoint maximality), or whether a family of near-extremal examples blocks such an improvement.
- Independently check the k=8 and k=9 statements mentioned in the source and determine what exact hypotheses and evidence support them.
- Search for a reduction to the two-detour / two-cummerbund conjectures, but preserve the distinction between the three intersection problems.
- Formalize finite exchange configurations and their exhaustive combinatorics in Lean where useful; do not confuse a finite configuration certificate with the graph-theoretic Menger and maximality bridges.

## Seven-site exclusion: all 360 orders covered (author-level)

[Complete seven-site chain-connector proof](im-results/seven-site-chain-agent25.md). For seven common sites and k>=8, G-S is connected and c>=9. A new uniform separation theorem shows that after deleting all single-track interiors of either color, no connected component can meet opposite copies of a doubled track. This implies chain-connector path-pair inequalities through arbitrarily many doubled tracks, a simultaneous two-terminal boundary disjunction for each weight>=2 double group, and a connected singleton adjacency graph containing both colors. The artificial closing track is handled even when it has negative weight or disconnected real tails.

Fixing the red order leaves 360 normalized blue orders in 39 dihedral orbits. Exact integer Farkas certificates exclude 38 orbits for each of the seven possible artificial closing-edge placements; the remaining orbit 0132465 is excluded by an all-incident switch partition (A55). The standard-library checker regenerates all inequalities and verifies 200 certificates across 14,200 branch uses: [replay source](sims/replay-seven-site-chain-agent25.py), [certificate data](sims/seven-site-chain-agent25.json.gz). Run from the dossier directory: `python3 sims/replay-seven-site-chain-agent25.py`. No floating-point LP verdict is used in the replay. Independent mathematical review requested; not end-to-end Lean checked.

Earlier partial results: [extreme-orbit classification and switch proofs](results/seven-site-extreme-orbit-reduction.md), [weighted connector, B1 repair and fractional exchange](im-results/weighted-fractional-exchange-agent84.md), [refined switch orbit](im-results/refined-switch-orbit-agent82.md). Their combined 290/360 coverage is superseded by the full seven-site proof; their independent exchange techniques remain useful.

## Residual-connectivity separators and disjoint connectors (Agent 95)

Assume a counterexample with `t=|V(P)∩V(C)|<k`, and use the weighted red/blue track model above. Put `r=k-t` and `S=V(P)∩V(C)`. Since `G` is `k`-vertex-connected, `H=G-S` is `r`-vertex-connected: deleting any further set of fewer than `r` vertices disjoint from `S` would delete fewer than `k` vertices in total.

Suppose a double group `d` has weight `w_d≥2`. Both copies are occupied. Choose one interior vertex `x` on its red copy and one `y` on its blue copy. The unbounded parallel-copy separation lemma above implies that every `x-y` path in `H` meets `X_R`, the union of red-single-track interiors, and also meets `X_B`, the union of blue-single-track interiors. Thus both `X_R` and `X_B` are `x-y` vertex separators in the `r`-connected graph `H`, so

\[
|X_R|\ge r=k-t,\qquad |X_B|\ge r=k-t.
\]

By vertex-Menger, there are `r` internally vertex-disjoint `x-y` paths. Each path visits both color-specific singleton-interior sets. Along each path, take two consecutive visits to singleton-track interiors whose colors differ. The intervening subpath `Q_i` has endpoints in opposite-color singleton tracks and has no singleton interior internally. It cannot meet both copies of any double group: the subpath between those copies would avoid `X_R`, contradicting the parallel-copy separation lemma. Hence every `Q_i` is a valid chain connector for inequality (1) in the seven-site proof. Because `Q_i` lies strictly inside its Menger path (the Menger endpoints `x,y` are in double-track interiors), the `r` connectors are pairwise vertex-disjoint. This is a new unbounded supply of opposite-color chain connectors, not merely a count of vertices.

There is also a weighted necessary condition. Let `s_R,s_B` be the numbers of red and blue singleton groups, and let `D=Σ_d w_d` over double groups. Equality of the weights in each double group and equality of the tour weights give total red-singleton and blue-singleton weights both equal to `c-D`. Every ordinary singleton track of weight `w` contributes exactly `w-1` interior vertices. The only exception is a red singleton containing the artificial closing edge `F`: if its two real tails contain `ℓ_F` edges in total (equivalently, `ℓ_F` interior vertices), its contribution differs from `w_F-1` by `1+ℓ_F-w_F=1+p-c≥0`, since the full F-track weight is `w_F=ℓ_F+c-p` and the longest path has `p≥c-1` edges. Therefore

\[
|X_R|\ge(c-D)-s_R,\qquad |X_B|=(c-D)-s_B.
\]

Combining with the separator bounds yields

\[
\boxed{c-D\ge k-t+\max(s_R,s_B).}
\]

The Lean companion `sims/ResidualConnectivity95.lean` kernel-checks the residual-connectivity and separator-cardinality implication from its abstract deletion definition (standard Lean axioms only). It does not formalize the parallel-copy separation lemma or Menger's theorem; those applications are proved graph-theoretically above.

**Scope and next obligation.** This is conditional on an occupied double group; the all-unit-double branch remains open. In the occupied branch, exploit the `r` pairwise disjoint chain connectors jointly with the connector inequalities, rather than only their cardinality. A promising first step is to compress the connectors by their endpoint singleton groups and compare multiplicities with the available track-interior capacities `w_e-1`.

## Current assessment

The complete seven-site exclusion together with Zhan's Theorem 1 proves k=8 at author level; the source already reports an unpublished k=8 argument, so this is not counted as a new original solution. The full linear conjecture remains open. New unbounded consequence in the occupied-double branch: the two color-specific singleton-interior sets separate the copies of any double group of weight at least 2 in G-S, which is (k-t)-connected. Menger therefore supplies k-t internally vertex-disjoint paths; trimming each to consecutive opposite-color singleton visits yields k-t pairwise vertex-disjoint chain connectors. The exact weighted consequence is c-D >= k-t+max(s_R,s_B), with the artificial closing-track correction. The all-unit-double branch and use of the connector family remain open.
