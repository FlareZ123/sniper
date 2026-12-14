# Exact source interface for the conditional 73 companion

All links below are pinned to `rainwangphy/aftd-platform` commit `b0f6f3573d71904e035d07e8cc45397345807ee6`. The named definitions and theorem statements were retrieved through the GitHub connector. Their complete transitive dependency project has not been rebuilt here.

## The mixed graph setting

`simple_graph_is_k_connected` is the usual convention: the finite graph has more than `k` vertices, and the induced complement of every vertex set of size less than `k` is connected.

[SimpleGraphIsKConnected.lean](https://github.com/rainwangphy/aftd-platform/blob/b0f6f3573d71904e035d07e8cc45397345807ee6/lean/AFTD/Kb/Tcs/SimpleGraphIsKConnected.lean), blob `dd9d8466f22aed93dbc49f7b6bc00838b6fe4a08`.

The source's mixed theorem `op3440_detour_cummerbund_seventy_four` has the same intended graph hypotheses as this companion: `k>=2`, this connectivity definition, a simple path maximizing length over all endpoint pairs, and a simple cycle maximizing length over all basepoints. Its conclusion is `k<=74t`. No endpoint avoidance or disjointness hypothesis is imposed.

[Op3440DetourCummerbundSeventyFour.lean](https://github.com/rainwangphy/aftd-platform/blob/b0f6f3573d71904e035d07e8cc45397345807ee6/lean/AFTD/Kb/Tcs/Op3440DetourCummerbundSeventyFour.lean), blob `32f00f54564c1ef0d0136a2a0669413599b1b56e`.

## Opening the longest cycle

Write `p=|E(P)|`, `c=|E(C)|`, and `R=C.dropLast`, so `q=|E(R)|=c-1`.

- `OP3440.mem_dl` equates the vertex supports of `C.dropLast` and `C`.
- `OP3440.edge_max` applies to a path whose endpoints are adjacent and whose edge length plus one equals `c`, with `c>=3` and the global cycle maximality assumption. It says every simple path joining those same endpoints has at most that path's length. Hence `R` is longest for its own endpoints.
- `OP3440.not_empty` assumes `k>=2`, connectivity, support sizes at least `k`, a fixed-endpoint longest path, a globally longest cycle of length at least three, and an exact intersection set. It concludes the intersection set has positive cardinality. It does **not** require two common vertices in its hypotheses.

[Op3440FixedPathCycleSeparatorBound.lean](https://github.com/rainwangphy/aftd-platform/blob/b0f6f3573d71904e035d07e8cc45397345807ee6/lean/AFTD/Kb/Tcs/Op3440FixedPathCycleSeparatorBound.lean), blob `c412e12e87fbd097286eaa93736e519cc11d2bb3`.

`op3440_k_connected_longest_cycle_length_gt` gives `k+1<=c`. Thus `k<=q`, a stronger fact than the fixed-path lemmas' required support-size condition `k<=q+1`.

[Op3440KConnectedLongestCycleLengthGt.lean](https://github.com/rainwangphy/aftd-platform/blob/b0f6f3573d71904e035d07e8cc45397345807ee6/lean/AFTD/Kb/Tcs/Op3440KConnectedLongestCycleLengthGt.lean), blob `3297aa4b48374b8f20252572ae919e936ebf674a`.

`op3440_longest_cycle_length_le_longest_path_length_add_one` gives `c<=p+1` from global path maximality and the existence of the given simple cycle. Consequently `q<=p`, and both path supports have at least `k` vertices. The original path is also longest for its own endpoints.

[Op3440LongestCycleLengthLeLongestPathLengthAddOne.lean](https://github.com/rainwangphy/aftd-platform/blob/b0f6f3573d71904e035d07e8cc45397345807ee6/lean/AFTD/Kb/Tcs/Op3440LongestCycleLengthLeLongestPathLengthAddOne.lean), blob `06cdb6bfd36efd8c78cbe38d5166cc762c27e7f4`.

These observations check every opening, endpoint, and support-size obligation; no independent endpoint-disjointness assumption is used.

## The exact two-thirds input

`op3440_fixed_path_cycle_two_thirds` assumes the standard finite `k`-connected setting with `k>=2`, a simple path longest between its prescribed endpoints and containing at least `k` vertices, and a globally longest cycle. For natural `t` equal to their common-vertex count and natural `r=k-t`, its conclusion is

`r*r <= (t+1)*(5*r+4*t*(t-1))`.

Both natural subtractions are truncated. The companion uses this only when `t>=1` and `t<k`, where they agree with the signed subtractions in `SeventyThree147.lean`. There is no `t>=2` premise in this theorem.

[Op3440FixedPathCycleTwoThirds.lean](https://github.com/rainwangphy/aftd-platform/blob/b0f6f3573d71904e035d07e8cc45397345807ee6/lean/AFTD/Kb/Tcs/Op3440FixedPathCycleTwoThirds.lean), blob `902a745cf70a6c11c040fb81bb27ea346f7b73ee`.

## The exact large-case inputs

Use the common-vertex set `S=V(P) intersect V(R)`, with `|S|=t`. `Long P` and `Long R` here mean simple paths longest for their respective fixed endpoints.

| Source lemma | Additional hypotheses | Conclusion |
|---|---|---|
| `OP3440.Fans.Strong.fixed_circuit` | `k>=2`, `Long R`, `k<=q+1`, and an exterior circuit of size `L` | `(k-1)*(L+4)<=2q` |
| `OP3440.Linear.large_round` | `Long P`, `Long R`, exact `S`, `64*(t+1)<=k`, `k<=|V(R)|<=|V(P)|` | An exterior circuit of size `L>=floor(k/3)+2` |
| `OP3440.Linear.length_budget` | `Long P`, `Long R`, exact `S`, `k<=|V(R)|`, `2t+5<k`, and every exterior circuit having size at most `d` | `p+1<=(t+1)*(36d+10t+34)` |

Each lemma also assumes the standard `k`-connectivity hypothesis. None requires `t>=2` or an extra endpoint-disjointness assumption. These are the only three large-case graph lemmas used.

[Op3440TwoFixedPathsSeventyFour.lean](https://github.com/rainwangphy/aftd-platform/blob/b0f6f3573d71904e035d07e8cc45397345807ee6/lean/AFTD/Kb/Tcs/Op3440TwoFixedPathsSeventyFour.lean), blob `3e779ba3528049033179175656810388ab2e669e`.

Here a source `OP3440.Linear.Circuit` consists of a simple path whose endpoints are adjacent, supported in the specified vertex set; its size is its path edge length plus one. It deliberately includes a single edge as size two. It must not be silently replaced by the definition of a simple cycle of length at least three.

[Op3440OffPathCycleScale.lean](https://github.com/rainwangphy/aftd-platform/blob/b0f6f3573d71904e035d07e8cc45397345807ee6/lean/AFTD/Kb/Tcs/Op3440OffPathCycleScale.lean), blob `30f8c33d0a30a951758350192c5729c5c923e53e`.

`OP3440.Linear.Short G T d` says that every such circuit supported in `T` has size at most `d`.

[Op3440ShortCyclesTwoVertexCut.lean](https://github.com/rainwangphy/aftd-platform/blob/b0f6f3573d71904e035d07e8cc45397345807ee6/lean/AFTD/Kb/Tcs/Op3440ShortCyclesTwoVertexCut.lean), blob `3dcded1b2fc933e6e9d6647095d7ef1fe296105f`.

With `U=floor(2q/(k-1))`, the first two lemmas give `U>=floor(k/3)+6`. Thus `d=U-4` has exact subtraction, `d+4=U`, and `3d>=k+4`. The first lemma bounds all exterior circuit sizes by `d`, supplying the exact `Short` premise of the third. The floor inequality gives `(d+4)*(k-1)<=2q<=2p`. These are precisely the numerical premises supplied to the scalar theorem.

## Lean replay scope

`SeventyThree147.lean` proves the numerical implication, with all source inputs as explicit hypotheses. `SeventyThree147Graph.lean` additionally states the original graph problem using concrete finite graphs and global maximality, and proves its conditional wrapper from an explicit `ExternalGraphInputs` parameter. Neither file asserts an inhabitant of that external interface or imports the external graph project. The scalar replay therefore does not close the graph-dependency verification boundary.
