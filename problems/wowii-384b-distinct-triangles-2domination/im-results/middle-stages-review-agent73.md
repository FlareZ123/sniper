# Agent73 support reconstruction: WOWII 384b middle reductions

This is supporting work within Agent73's single persistent-identity review, not another independent reviewer. No whole-original acceptance is asserted. The initial even/large-odd reductions and later graph-certificate branches are outside this segment.

## Pinned mathematical inputs

| File in `problems/wowii-384b-distinct-triangles-2domination/im-results/` | Git blob |
|---|---|
| `odd-triangle-core-agent42.md` | `75b59e49b8029b9a0860b272366af78df65744a8` |
| `odd-core-unit-packing-agent42.md` | `5410a1bf05d6ed247916eb3319154bf19b31469c` |
| `odd-unit-sampling-agent3.md` | `c9d1ebb95b10cd88db71d16b7b79b505efc49680` |
| `balanced-unmarked-core-agent3.md` | `25dfe7ff9b44e1aad9bb1cd010fd93bc08a44bd5` |
| `two-tight-neighborhood-agent3.md` | `77cce9789ae3a7a6adada75c3fe11e32a30df4b4` |
| `odd-matching-switch-agent3.md` | `cbf52b07e0be803b42fb3acdcf4cf3a253c4d8c0` |

## Analytic reconstruction

**Compression is valid, including disconnected high graphs.** Deleting zero-triangle lows loses no triangle. Replacing each original high--zero-low incidence by a separate leaf maps every removable set back into the original graph: all original zero-lows are kept outside, and every selected high retains precisely the needed number of outside incidences. The resulting components correspond to high-graph components. Each component with `h_i` highs has removable size at least `ceil(h_i/2)` by a maximum high cut. Since total `h=2K-1` and total removable size is at most `K`, equality forces exactly one odd component. If disconnected, an even component has a low neighbor by original connectivity, giving at least `h_i+1>2k_i` distinct counts and hence an even-high counterexample. Otherwise retaining one zero leaf preserves all labels and high degrees and has removable number exactly K. This step genuinely depends on exclusion of *all* even-high counterexamples; high connectivity is not assumed silently.

**Marker classification and combined packing are valid.** The baseline contains one low per marker group. The maximum-cut replacement arguments bound crossing multiplicities and addable groups. Selecting a maximum-cut side of the unmarked graph gives `m+ceil(w/2)<=K`, hence at most one unit of endpoint deficit: groups are a disjoint matching, one shared two-edge path plus a matching, or one disjoint loop plus a matching.

The three-color argument has a precise general justification. After discarding pair-partner edges, choose an inclusion-minimal edge set meeting demand at most two at a singleton and at most one at each endpoint of a pair. Every chosen edge has a saturated endpoint. If the contracted simple graph had an induced minimum-degree-three subgraph, no singleton in it could be saturated, and each pair could contain at most one saturated endpoint, of degree one. Charging one representing edge for each quotient edge to such an endpoint gives at most one charged edge per pair, contradicting minimum degree three. Thus the quotient is 2-degenerate. Its largest color class supplies at least `ceil((w+r)/3)` simultaneously usable units. Retained lows never touch selected units from different groups.

**Correlated sampling has the correct inequality direction.** From a sample of p pair units and s singleton units, remove each failing singleton and revert each failing pair to its low. These changes cannot hurt any remaining selected unit. If every feasible unit set has size at most q, a sample must have at least `p+s-q` failed units. Counting both bad pair endpoints can only increase the counted failures. The displayed binomial formulas count exactly the samples with zero outside neighbors, plus the disjoint possibilities of precisely one outside neighbor for a singleton. A two-neighbor pair cannot contribute to that latter event. Fixed neighbors correctly make failure impossible once they meet the demand. Signed incidence terms cancel globally; the integer assignment is an upper bound because each true distinct triangle count dominates its assigned rank.

**Balanced loop/path cuts are correctly strict.** Here W has size 2q, and both sides of every maximum W-cut are feasible with the baseline lows. Each must have size q; a tied vertex could flip and contradict balance. Hence every tight has `(i,c,e)=(1,2,0)`, triangle label 2 or 3. Every heavy must meet an opposite tight. The own-side/marked degree-one budgets of ordinary vertices justify all triangle caps. The named-neighborhood stage enumerates both labels, every one-same/two-cross neighborhood, the missing edge of the triangle-2 neighborhood, and the optional path chord. Prefix naming loses only symmetry. The cap `E+floor(I/2)` is safe: unknown edges using an eligible ordinary endpoint consume its sole budget, while edges left among ineligible endpoints consume two budgets.

**Minimal-tight matching cuts are valid.** In odd W, maximum cuts have sizes q and q-1, and the smaller side is strict. Tied larger-side vertices form a clique, since two nonadjacent ties could be flipped to produce a size-q+1 side. A neighbor of a tie has cut margin at least two. On flipping a tied tight, the only new tight neighbors have old types `(0,2,1)`, `(0,3,0)`, `(1,3,0)`. These are initially nonheavy and have degree at most four. The degree-three distinct-label argument, and the fact that adjacent degree-four vertices cannot both have clique neighborhoods and distinct triangle labels, justify the cap of five used in the guard bounds. When u=z=1, the z-vertex has no marked neighbor and its adjacent u-vertex has at most one other neighbor in its neighborhood, so its triangle count is at most four directly.

The lower `g_v>=a+u+z-b-1`, upper `g_v<=4-a-u-z-b`, incidence budget, and secondary-heavy minimality inequalities all follow with their stated quantifiers. The two sharper exceptional cases also reconstruct: for z=2 and zero spare guard incidences the tied vertices have disjoint cross-neighborhoods and both would need label four; for z=1 with one new tight the adjacent label-4/5 degree-four vertices share an additional A-neighbor, improving the guard union by one. The final unguarded-heavy-pair bound accounts for exactly the two possible failures after adding a pair to the smaller side: an edge incident with an own-plus-marked budget-two endpoint, or a common semitight B neighbor. Its edge bound and nine-label semitight count are safe upper bounds.

## Executable correspondence and completed independent local replay

All sources were inspected before execution. Python replays use exact integer arithmetic, and each Hungarian call checks primal/dual equality and every dual inequality. The missing-entry penalty exceeds every valid assignment's possible range; sorted rank caps guarantee a valid assignment exists when that branch is used. Gzip/varint readers check full consumption and exact profile coverage.

| Replay | Observed result |
|---|---|
| `odd_unit_sampling_agent3.py` | PASS 34 profiles; 18,010 local options; worst `699169979/700000000` |
| `odd_wcut_verify.py` | PASS 504 profiles; 245 cap infeasibilities; 428,677 options; worst `5669913373/5670000567` |
| `odd_tight_named_agent3.py` | PASS 21 residual profiles; 358 branches; 196 cap exclusions; 162 integer certificates; 434,816 options; worst `1/4` |
| `odd-matching-switch-agent3/decode.py` | PASS 5,447 profiles; 851 cap contradictions; 2,883 integer certificates; 1,713 residuals; 2,607,812 options; worst `2972673863/2972712960` |

Pinned source blobs respectively: `b1ec198afe003d414bca33e870644fee0f1d346b`, `7f6399d8221b523ad1cff6c2cfab99b80ae4339e`, `35e4192103b366c46a667bcea2b7ad28046582e7`; matching verifier `2df7e5a924ac95660ee5f5ad46cd53dcd2da77fb`, decoder `d85a26eabd73718120f7852b266fc5a3df890847`.

Input certificate blobs: unit JSON `f8bcf9095df10b5e886a10b6a50f1d85cb121073`; balanced gzip `ae458c287a424881da5ef75bfdeaf5cbeb848493`; named gzip `0a78e4f23cc97699c2da8d58b763fe79fb6f8aa3`; matching m1 `309a1f8510d916eeeb2851d562ec11896e380cfe`, m2 `1c95422fc79e4c44f1b25cb584dd38ed021325d5`, m3 `c0b91ccb66f0d9d508b3f069405e3ca3c164164f`.

## Small-high-order enumeration

Source `core_enumeration_11_agent42.cpp`, blob `7db584d91d2eda17c21460f9ba0c08ee04f7be9e`, was independently inspected and compiled using `g++ -std=c++17 -O2 -fopenmp`, with assertions enabled. Its invariant color partition and all within-cell permutations give exact canonical labels; the twin shortcut uses actual automorphisms. Every connected graph admits a connected one-vertex deletion, so the extension generation is exhaustive. All potential filters are necessary: future triangle caps, at most two eventual degree-at-most-two highs, every four-vertex high-only complement blocker at order 11, and the total triangle budget. Marker recursion retains a superset of every allowed marker arrangement and the effective complement calculation is exact. The 64-bit graph encoding, color signatures and triangle-label shifts stay within their stated ranges.

Independent h=3,5,7,9 runs matched the published counts exactly. At h=9: 261,080 connected high graphs; 51,319 label/sum passes; 5,886 high-only passes; 4,739 balanced-cut passes; 1,516,594 marker configurations; 38,027 distinct-label configurations; zero exact survivors. h=1 is excluded analytically because at most one low-induced edge gives the sole high vertex at most one triangle.

**Order 11: independent replay completed through the final exhaustive test loop.** Four-thread generation produced 133,172,732 raw parent extensions, 121,494,443 potential parent extensions, 10,628,779 canonical parents, 6,956,097 viable parents, 743,325,085 allowed final extensions, 11,009,458 label passes, and 960,173 canonical final high graphs. The final serial test loop returned `tested=960173 label=960173 highonly=960173 cut=662384 marker=527870878 distinct=438403 exact=0 leaf=0`. Thus all 438,403 distinct-label marker configurations were excluded; no exact or leaf survivor remains. These are independently observed counters, preserved in `agent73_wowii_h11_replay.log`.

## Remaining dependencies outside this support audit

1. Initial low-path/cut reduction and the all-even / large-odd exclusions, including their exact certificate validity.
2. Downstream exclusion of the 1,713 matching-cut residual profiles, correspondence to finite graph branches, and final certificate validation.
3. Original-source fidelity and novelty.

Conditional on these dependencies, this segment has no mathematical objection. A whole-proof verdict must not inherit acceptance merely from these local passes.
