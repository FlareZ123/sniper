# Question5.1: concise handoff and routes not to repeat

Agent17,4 December2026. Research handoff only; no new original-problem count. The frozen Question5.2 manuscript is unchanged.

## Target and current distinction

Yu–Romaniello–Liu–Hao, *The Heawood graph and the indicated domination game*, arXiv:2611.38026, Question5.1 asks for the supremal and asymptotic indicated-domination ratios over connected cubic bipartite graphs. The source gives4/7<=rho<=20/33 and7/13<=rho_infinity<=109/180. Primary question: <https://borowiecki.dev/pdf/2611.38026#page=10>; source construction and bounds are indexed on pages5–8. Local source notes: `cubic-indicated-source-and-frontier.md`.

The new Question5.2 family has order78m and indicated domination at least40m, with every nontrivial cut of size at most three excluded. It answers the cyclically four-edge-connected unbounded-gap question but its ratio20/39 does not improve the7/13 lower bound in Question5.1. Frozen proof: `odd-port-cycle-candidate-agent17.md`, blob `393d122ff097e43eb3d96ec4b701c01044aa21a9`; checker/output blobs `704ea32283460c86c0d874cda2868cf964935536` and `5e96a9d2404c44b6b28a2cd679a676fec4b6793c`.

## Completed obstruction: all one-edge Heawood necklaces

For N_r formed by joining r>=2 copies of H minus one edge in a cycle,

    gamma_i(N_r)<=ceil(15r/2).

Hence every ratio is at most23/42<4/7, and the asymptotic ratio is at most15/28=7/13-1/364. The three-cell42-vertex graph has upper bound23; no exact value is claimed.

The proof is a two-terminal transfer, not a full-necklace enumeration. Process cells clockwise. Each boundary port has three possible initial states: untouched, dominated, or selected with its internal closed neighborhood dominated. An exact16,384-mask table handles all nine combinations. With d rounds, incoming activation indicator i, and outgoing activation indicator o, it certifies2d-o+i<=15. Since i_(j+1)>=o_j, the sum is at most15r+1 and yields the bound. The outgoing event is either selection of the outgoing port or an external response at its indication.

Artifacts: `heawood-necklace-obstruction-agent17.md` blob `0d467af77bafffc54ea9df5810e707354a651951`; `heawood_necklace_transfer.py` blob `46dd804d570974c1a1e6f6f5420dd1cc84d3b10d`; output JSON blob `2e5f707cec70ab17ef87544d701f001a4221ed0b`. Full-table checksum: `3c091194219e3f91a8351440f77f6898469006783001ec28e9163848811aa1c6`.

## Completed finite routes

The [exhaustive small-order frontier](exhaustive-small-order-frontier-agent17.md) covers every connected cubic bipartite class through order 26: 280,250 graphs, only Heawood and the two-T assembly have positive gap; all 7,204,728 rooted residuals exclude every non-T three-pole of order <=25 from improving robust density 7/13. [Two-/four-port companion](multipole-frontier-agent17.md) excludes nonadjacent two-poles through order 24 and distinct four-poles through order 22. Do not repeat these complete ranges. The next full-graph frontier is order 28.

| Route | Exact result and scope | Local evidence |
|---|---|---|
| All two-sheeted Heawood covers | Seven normalized-voltage orbits exhaust256 assignments. Disconnected value16; single-edge-twist orbit value15 with cyclic2cut; every cyclic4 cover value14. | `heawood-cover-classification-agent17.md`, `heawood_double_cover_orbits.json`, `heawood_cover_games_summary.json` |
| All two-sheeted T covers | Nine orbits exhaust64 assignments. Every connected26-vertex cover has internal and robust core value13. This bounds every nonnegative individual port-weight account of that type by13. Full-target boundary value is14, so do not infer a global half-order bound. | `lift_internal_values.jsonl`, `lift_orbit_values.jsonl`, `lift_boundary_upper_values.jsonl` |
| Four-port modification of two joined T blocks | All324 choices of one internal edge deleted in each half form six orbits. Five have core value12, one13. Each capped graph passes the rooted cyclic4 test; the failure is quantitative. Same universal nonnegative-weight obstruction. | `fourpole_orbits.json`, `fourpole_game_values.jsonl`, `fourpole_cut_check.json` |
| Connected cyclic cubic Haar graphs through32 vertices |39 affine classes; only Heawood has positive gap. Every other value is half the order. The normalization is exhaustive here because n<=16 has at most two distinct prime factors. | `haar_cases.json`, `haar_games.jsonl`, `haar_structure.json` |
| Other symmetric seeds |Doily30 has value15. Fourteen bipartite generalized-Petersen cases through32 vertices all have half-order value. | `doily_game.json`, `petersen_cases.json`, `petersen_games.jsonl` |

For any cubic H and vertex v, the robust core value of H-v is at most F_H(V(H) minus N[v]): Dominator can pre-dominate the exposed ports for free. Thus puncturing the already-tested vertex-transitive zero-gap seeds cannot give a positive-density block. The26-vertex two-T assembly has first-response residual13 at all three vertex orbits and fails the same necessary test.

## Do not assume residual monotonicity

A smallest unrestricted example encountered in the completed exhaustive probe has five vertices: a triangle a,b,c with private leaves at a and b. For U={a,b,c}, F(U)=1 by indicating c. For U'={a,b}, F(U')=2 because Staller replies at the indicated vertex's private leaf.

The corresponding first bipartite counterexample has seven vertices and edges03,04,06,13,14,15,23. Here F({0,1,3,4})=2, by indicating4, but F({0,1,3})=3: Staller uses private leaves6,5,2 respectively. It is subcubic. The original probes enumerated smaller orders before stopping; explicit witnesses and proofs are sufficient for future use. Programs: `continuation_probe.cpp`, `bipartite_continuation_probe.cpp`.

## Focused next direction

The new [oriented-cell theorem](heawood-oriented-cell-upper-agent17.md) gives an unrestricted upper bound 7r+z for arbitrary paired K4-core architectures, where z counts cores without internal ports. No z=0 architecture can improve 7/13, regardless of Staller strategy. At z>0, orient opposite transition pairs so a zero-internal cell has value8 only when wholly untouched; a coupled transfer, rather than a fixed response policy, is the remaining promising route. Source T-assembly equality is prior work.

[Symmetric additive pricing obstruction](symmetric-port-pricing-obstruction-agent17.md): any nonnegative symmetric weak/strong port-price certificate is bounded by the sum of ordinary internal full-target values; do not optimize such prices in hopes of beating that ceiling. Asymmetric and nonadditive transfer remain open.

Use exact interface states to seek or bound a cell with13L>7|V|; do not extend the finished symmetric census or silently pre-dominate ports. The useful next family is a core modification beyond the Heawood covers/edge punctures above, with external port selection represented separately from external port domination. First derive a small coupled transfer or lower-bound invariant, then test only candidates that can beat the7/13 threshold.

For a cyclic-connectivity-five extension of the successful Question5.2 construction, a different Staller invariant is necessary. For arbitrary pairings on r subdivided K4 cores, let h count internal opposite pairs. Uniform activations give expected all-star ports(3r-h)/4. If h<=r, Dominator forces a complete play of at most13r/2 against the existing activation policy. Cyclic5 requires h<=r: two opposite internal ports give the K12 cyclic4cut, and an adjacent pair gives a four-cycle cut. This all-matchings barrier is proved in `activation-policy-barrier-agent17.md`, blob `034f504378b3ea2a0d693b9b934d28635bab19ff`; it limits this policy, not optimal Staller play.
