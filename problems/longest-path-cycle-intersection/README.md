# Zhan — intersection of a longest path and a longest cycle

**Status: proposed / open.** No complete proof or disproof is known in the evidence reviewed here. This dossier records a newly registered target, not a verified solution.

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
2. **Small connectivity:** Zhan proves the conjecture for 2 <= k <= 7.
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

## Seven-site exchange audit: three extreme obstruction orbits

Fix red order `0123456`. Exhaustive enumeration of the 360 unoriented blue cyclic orders finds 21 orders, each having at least one disjoint opposite-single pair, for which no such pair admits the second (two complementary Hamilton paths) exchange. They form three dihedral orbits, represented by `0125634`, `0126453`, and `0132465`. The reproducible classifier is `sims/classify_no_decomp_seven_site_agent55.py`; exact path checks are independently kernel-checked in `formal/SevenSitePathsAgent55.lean`.

All 21 extreme orders are handled:
- For `0126453`, split the singles into red `06,23` / blue `03,26`, and red `34,56` / blue `35,46`. Each part is an alternating 4-cycle; every opposite pair in a part shares an endpoint, and all four side choices yield Hamilton tours.
- For `0132465`, split the singles into red `06,45` / blue `05,46`, and red `12,34` / blue `13,24`. The same switchability and shared-endpoint properties hold.
- For `0125634`, the singles form one alternating 6-cycle and cannot be split into smaller independently switchable degree-preserving parts (kernel-checked over all 64 subsets in `formal/AlternatingSwitchAgent55.lean`). Each common endpoint pair is a part of two parallel tracks. Switching either way gives a tour, so maximality forces the two parallel tracks to have equal weight. If they are occupied, both sides are occupied and the shared-endpoint exchange applies. Otherwise all four parallel pairs are unoccupied, hence their tracks have unit weight; the six-single cycle then has weight `2(c-4)`, forcing `c<=8`. But a k-connected graph has a cycle of length at least k+1, so for k=8, `c>=9`, contradiction. The arithmetic bound is kernel-checked in `formal/SevenSitePathsAgent55.lean`, and the two refined partitions are kernel-checked in `formal/SevenSitePartitionsAgent55.lean`.

Thus the 21 orders for which no disjoint pair supports the second exchange are eliminated by refined partitions or the parallel-track weight argument. The 112 mixed orders (at least one disjoint pair admits the two-path exchange and at least one does not) remain unresolved: the shortest connector may select a failing pair. `sims/partition_search_seven_site_agent55.py` now exhaustively searches balanced switch partitions for these cases; its output is a research lead, not a proof unless each returned partition and exchange certificate is independently checked. This is a finite reduction, not a proof of k=8.
## Current assessment

The target remains open in this repository. The seven-site finite analysis has established a meaningful partial reduction: all 21 cyclic orders for which no disjoint opposite-single pair supports the two-path exchange are eliminated by refined partitions or a parallel-track weight argument. The exact finite classification and supporting Lean certificates are documented in `results/seven-site-extreme-orbit-reduction.md`. Another 112 mixed orders remain, so this does not prove the k=8 case. No complete solution or verified-solution increment is claimed.
