# Agent 120: sharp optimal switch to a residual pairing after eleven rounds

**New companion theorem, author-level exact proof, awaiting independent nonauthor review.** This does not increment the verified-original count. It strengthens the dynamic defense of the original binary affine three-space game in dimension five. It does not assert that fixed pairings at the empty board work or settle the separate even-dimensional matching incidence problem.

## Exact statement

Write A and B for the disjoint Maker/Breaker occupied sets of the 32-point binary affine board, and r=16-k for Maker's remaining turns after k complete rounds. A residual pairing is a perfect matching of the still-free points. Call it a cover if each affine three-flat is either B-intersecting, has strictly more than r points not yet claimed by Maker, or contains both endpoints of some still-free matching edge. Breaker can force a safe position with such a cover after **11 complete rounds (22 plies)**. For every k<=10 Breaker cannot force a safe position with such a cover after k complete rounds. Equivalently, 11 is the minimum worst-case guaranteed switch horizon for this precise criterion. Maker's opposing strategy may win early or prevent a pairing cover at the horizon; the latter does not mean Maker wins the full game.

The residual pairs are not fixed from the start. In the upper proof there are Q shortcuts at Breaker-turn depths 17, 19, 21: an explicit legal blocking move followed by a fixed pairing of the free points. Once a cover is achieved, answering with mates preserves the cover at subsequent complete rounds as r decreases: a blocked flat stays blocked; a previously too-large missing count decreases at most one; and a covered flat either still contains its free pair or has a Breaker point when that pair is played. Thus it suffices to find a cover by 22 plies. Conversely a guarantee at any earlier round extends to round 10, contradicting the lower certificate.

## Exact certificate evidence

| witness | nodes | transitions | terminals |
|---|---:|---:|---|
| Upper (switch by round 11) | 50,502 | 120,315 | 28,858 explicit Q |
| Lower (round 10 impossible) | 37,997 | 99,160 | 19,079 no-cover N; 772 earlier Maker wins W |

Upper Q depths 17/19/21: 42/8962/19854; M/B nodes 7909/13735. Lower M/B nodes 11835/6311. SHA-256 upper: `3f4138ba65fe7fd55df80bd2b56f18a752280efebc38a49fd230c6442c794238`. Lower: `30c97250776b9782819ef61b92e886f23f3706250e9b89f195223051318d98f5`. Both certificates were regenerated and checked locally with pinned Lean 4.36.0-rc2: all upper nodes in [0,50502) PASS, 19.29s; all lower nodes in [0,37997) PASS, 10.88s (concurrent processes). Each row's key is unique, root is present, and the complete 620-flat family is used. Upper also passes the full compressed defense checker, which independently gives the original all-dimension threshold. Compared with original 124,543-node/423,282-transition defense, the new upper has 59.45% fewer nodes and 71.58% fewer transitions. Search heuristics and the upper bounded pairing search are not trusted.

The upper DAG requires every legal Maker move and one legal Breaker reply, or a checked Q shortcut; the lower reverses those quantifiers. Each edge explicitly supplies an invertible affine map with correct child board and one fewer remaining point. Every upper node is safe, and the Q witness is checked for legal disjointness, initial blocker, perfect matching of all remaining free points, and cover of every viable flat. Lower W must be an actual Maker win. Lower N is exactly the 20-ply horizon, with six remaining Maker moves and no residual pairing cover. Its negative result is independently verified by an exhaustive Lean pairing search: choose an uncovered viable flat, enumerate all possible distinct free endpoint pairs in it, remove that pair and every flat it hits, recurse with fuel equal to the number of free points. A kernel proof shows that if a matching cover exists, some enumerated branch follows its pairs and returns true; therefore false implies no such cover. No search-budget truncation is used in the checker. The lower proof also establishes the reverse direction of the flat-mask enumeration (every enumerated mask is a genuine flat).

## Formal semantics and trust boundary

[Pair120.lean](../formal/Pair120.lean) proves matching-cover preservation and safety, including intermediate Maker turns. [PairCert120.lean](../formal/PairCert120.lean) proves the concrete matching and terminal checks, compressed defense soundness, and exact original threshold/draw implication. [PairSearch120.lean](../formal/PairSearch120.lean) proves completeness of the exhaustive pairing search and both directions of the flat-family representation. [PairGame120.lean](../formal/PairGame120.lean) defines ForcePair, AvoidPair and Ready, proves affine invariance, conflicting strategies impossible, and preservation of a matching. [PairHorizon120.lean](../formal/PairHorizon120.lean) proves the upper and lower full-certificate implications, early-horizon extension, and the exact minimum:

```lean
theorem pairing_switch_exact_minimum (upper : List PairRow) (lower : List Node)
    (hu : upperCheck flatMasks upper = true) (hl : lowerCheck flatMasks lower = true) :
    ForcePair 5 22 true empty ∧ ∀ k ≤ 10, ¬ ForcePair (16-k) (2*k) true empty
```

All modules strictly elaborate and pass module kernel replay; the chain has 67 reported theorem axiom sets containing only standard Lean foundations. The concrete hypotheses were evaluated by the exact native-compiled Lean checker, not by closed kernel reduction of the entire literal witnesses. [RunHorizon120.lean](../formal/RunHorizon120.lean) checks both complete row ranges. Lower search is exhaustive with mathematically sufficient fuel, rather than a heuristic infeasibility assertion. The formal theorem applies to the actual legal game and residual cover; it is not a classification of all possible dynamically adjusted pairing methods.

## Reproduction

From the repository root, with the pinned compiler and ordinary g++:

```sh
p=problems/affine-tictactoe-binary-three
g++ -std=c++17 -O3 "$p/sims/PairCutoff120.cpp" -o /tmp/paircutoff120
g++ -std=c++17 -O3 "$p/sims/PairLower120.cpp" -o /tmp/pairlower120
/tmp/paircutoff120 /tmp/upper.dag 21 17 3000
/tmp/pairlower120 /tmp/lower.dag 20
cd "$p/formal"
export LEAN_PATH="$PWD"
modules=(Defense120 Flat120 Mask120 Certificate120 Strong120 Weak120 Counting120 Cap120 Ramsey120 GameN120 Threshold120 Pair120 PairCert120 PairSearch120 PairGame120 PairHorizon120 RunHorizon120)
for m in "${modules[@]}"; do
  lean -DwarningAsError=true -o "$m.olean" -c "$m.c" "$m.lean"
  leanchecker --verbose "$m"
done
leanc -O3 -o /tmp/check-horizon120 "${modules[@]/%/.c}"
/tmp/check-horizon120 upper /tmp/upper.dag 0 50502
/tmp/check-horizon120 lower /tmp/lower.dag 0 37997
```

Source blobs:
- Pair120.lean: `9bbf278b69e086cb18869b1963ae5d6d6fa81a41`
- PairCert120.lean: `7648adb8fbd01859e158594fd6eeb174583433fd`
- PairSearch120.lean: `9f28f419293617d22723888982122a233b678a09`
- PairGame120.lean: `1f660d8d287fff4ed25c6e4aceed0f48afd9ffe8`
- PairHorizon120.lean: `422a4be9a93f6b2df49390098bfc751ee5a03a1e`
- RunHorizon120.lean: `5916008c03202e8aec97e177df8156735ec36a17`
- PairCutoff120.cpp: `d6ca02e1c6d52d5a366bd7c095b11a2afbd61327`
- PairLower120.cpp: `346bb2141e16f3033f7b8a7b5f1f0dc519676319`

Push-only CI head [3d8d81e](https://github.com/FlareZ123/sniper/commit/3d8d81e94406b7a3d03e80b84f33a7cbe085cc73), branch ci/agent120. Initial original exact Lean checker CI [49445931939](https://github.com/FlareZ123/sniper/actions/runs/49445931939) succeeded. New pairing companion needs independent nonauthor review and external novelty search if considered for publication. The original source threshold was already independently promoted; no duplicate count.

## Stronger form: pure matching cover of every unblocked flat

The upper strategy can in fact be required to cover every flat not intersecting Breaker, without the reachability exemption above. The exact same minimum of eleven complete rounds holds. A second untrusted generator [PurePairCutoff120.cpp](../sims/PurePairCutoff120.cpp) keeps all unblocked flats as residual edges, including those with too many missing points. It emits 50,628 nodes, 120,521 transitions, 28,950 explicit Q terminals (depths 17/19/21: 42/8985/19923), 7925 Maker and 13753 Breaker states. Exact witness SHA-256 `ec0a7c0e890409b65d735091397da045cc286d6e0174a1e19b81bbbb974ecf30`. The full native-compiled Lean check PASS on [0,50628), 23.19s locally. This is only 126 extra nodes compared with the relaxed upper. The same dual lower excludes the stronger requirement, since a pure cover implies a relaxed cover for any remaining-turn bound.

[PurePair120.lean](../formal/PurePair120.lean) (blob `22a634bf1a38f4006db2b3dc0c6b70681f239d90`) proves the precise stronger statement:
```lean
theorem pure_pairing_switch_exact_minimum (upper : List PairRow) (lower : List Node)
    (hu : pureUpperCheck flatMasks upper = true) (hl : lowerCheck flatMasks lower = true) :
    ForcePair 8 22 true empty ∧ ∀ k ≤ 10, ¬ ForcePair 8 (2*k) true empty
```
The fixed 8 parameter is not a turn-count assertion: every three-flat has exactly eight points, so the unreachable alternative in PairCover at 8 is impossible. The proof of pureCover_any uses the bound missing <= flat length=8, and pureForce_any lifts this implication to all strategies. At an early shortcut we check the cover at 8+t, where t is the number of rounds until the 22-ply horizon, and use the previously proved pairing_force to obtain the target parameter 8. This likewise permits no unreachable exemption. All three added theorem axiom reports are standard only, bringing the proof chain to 70. [RunPure120.lean](../formal/RunPure120.lean), blob `dd5d944e11bb60ac55330dfc1b276984c2383c3b`, checks every upper row with the stronger checker as well as the ordinary compressed defense checker; generator blob `e22e2373cdeaa35834129b9c56171d47da5eda21`.

The push-only [CI head 7908f34](https://github.com/FlareZ123/sniper/commit/7908f340496af39ab3c5f3e9b4faacacb4058b01) includes all three exact witness generators and replays the full proof chain and both upper variants plus the lower witness. Author-level complete companion; independent nonauthor review pending. No new source-question count.
