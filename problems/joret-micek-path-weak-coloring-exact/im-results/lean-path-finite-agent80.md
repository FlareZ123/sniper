# Agent 80 — complete finite-path weak coloring number classification

**Strict local Lean compile PASS and separate leanchecker replay PASS on all twelve exact modules.** Push-triggered CI [49578516126](https://github.com/FlareZ123/sniper/actions/runs/49578516126), head `fad55a1fb1755cccafcbb2de8131a6ab62745aa0`, queued as of 15:40 UTC. No remote pass claimed. The original source gap and both independent mathematical ACCEPTs are documented in [review](independent-path-cycle-review-agent80.md). Director eligibility decision remains pending.

## Statement

For a path with vertices 0,...,n and positive integer radius r, set k=ceil(log₂ r), d=ceil(log₂(n+2)). When r>2^h, define T(r,h) by the following executable greedy process. Start with C(i)=0, the count of older spine endpoints within distance r from offset i. A positive gap L is feasible exactly when L≤2^h, C(L)≤h, and the sum over i=1,...,L−1 of 2^C(i) is strictly less than 2^h. Select the largest feasible L (or zero if none), update C(i) to 1_{L+i≤r}+C(L+i), and repeat. T sums the positive gaps; fuel 2^h*r suffices. Then

- Width ≤h+2 is feasible iff n≤2T(r,h), for r>2^h.
- The exact minimum width is min(d,k+1) if k>0 and n≤2T(r,k−1), and min(d,k+2) otherwise.
- If 2^h<r≤2^(h+1), the first **number of vertices** attaining h+3 is 2T(r,h)+2.

The code's `n` is the highest vertex label, not the vertex count. All bounds count the vertex itself and the targets that are minimum on the unique interval of length ≤r. `PathExact80` establishes equivalence of the literal Reach/Width definitions and executable finite weak-reach cardinalities, as well as the ceiling log definition. The final theorem `PathAllWidths80.pathValue_exact` produces an injective natural rank order attaining the computed value, and for **every** injective order produces a vertex with at least that many weakly reachable vertices.

## Proof architecture

- `WeightedCaps80`: for nonincreasing natural exponents a_i, an inorder binary tree of length N with depth_i+a_i≤h exists iff sum 2^a_i<2^h. Sufficiency uses a weighted median, and holds even without monotonicity. Necessity uses induction: the left subtree sum and half-capacity are multiples of the root weight, so strict left capacity leaves at least the root weight of slack; the right subtree sum is strictly below half. This avoids an unformalized embedding.
- `GreedyStates80`: exact executable feasibility and largest feasible gap, count-state dominance implies greedy dominates arbitrary rival sequences step by step, with nonincreasing gaps; zero padding and a finite fuel sum.
- `SpineGreedyLower80`: the actual older endpoint witness list is precisely the count state; all real bounded-width spine gaps obey the exact capacity and endpoint conditions, and the number of gaps is at most 2^h*r. Reflection yields the two-sided necessary span bound.
- `SpineGreedyUpper80`: constructs the actual injective rank on a path from any feasible sequence, putting endpoints before gap interiors and assigning each Cartesian tree a disjoint rank range; classifies every weak target and proves the width. 
- `PathThreshold80`: joins reflected sides with distinct parity ranks and one common minimum, excludes cross-side witnesses, proves the threshold and its attainment, proves greedy terminates by the finite spine bound, and transfers to executable weak-reach cardinalities.
- `PathAllWidths80`: a contiguous block of 2^h vertices adjacent to a global minimum forces width h+2 whenever r≥2^h and the path has at least 2^(h+1) vertices; the converse follows from a balanced Cartesian tree. Combine with the exact threshold and periodic-separator upper bound to obtain the exact minimum for every finite path, including singleton and r=1 cases.

## Reproduction and evidence

Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). All listed exact Git blobs match the locally checked files. Compile in this order; then replay each module with leanchecker:

| Module | Git blob SHA | Strict compile / replay |
|---|---|---|
| PathWeakCapacity42 | 36141a97f298de78bcd84b951b2fb2eba1479e18 | PASS / PASS |
| PathGap121 | 47980b58eb4089f583eb06bada84d9f9407c9923 | PASS / PASS |
| GapUpper121 | e73355471655f19df2e515ab979cee7944d93dc6 | PASS / PASS |
| TreeRank121 | 240256e69a4259851701d55cedd2a7eb924aea1e | PASS / PASS |
| PathSpine80 | cecdba2eba0885a0bf5006fdc840383e40d58d08 | PASS / PASS |
| PathExact80 | 85f55267ab1e447acf891c30169034813a485b66 | PASS / PASS |
| WeightedCaps80 | 5cdf427a163a986c0830442926e8101566153ec8 | PASS / PASS |
| GreedyStates80 | 3dbd0cd85913ce64dea9b7d222ef8ac1e1e1662d | PASS / PASS |
| SpineGreedyLower80 | 84744c9254a8049ce8f4d70825962998127bf000 | PASS / PASS |
| SpineGreedyUpper80 | 9ef120832a299c732f8dd9cbfedcb5acb1d287e4 | PASS / PASS |
| PathThreshold80 | 2deaca8646521f61a95f844f4d4e1522b859814f | PASS / PASS |
| PathAllWidths80 | 043b7812af2e6edaba77091655789773fba9c1d0 | PASS / PASS |

```sh
export LEAN_PATH="$PWD"
for m in PathWeakCapacity42 PathGap121 GapUpper121 TreeRank121 PathSpine80 PathExact80 WeightedCaps80 GreedyStates80 SpineGreedyLower80 SpineGreedyUpper80 PathThreshold80 PathAllWidths80; do
  git hash-object "$m.lean"
  lean --trust=0 --error=hasSorry -DwarningAsError=true -o "$m.olean" "$m.lean" || exit 1
  leanchecker "$m" || exit 1
done
```

All 22 new printed axiom reports have only standard axioms (propext, Classical.choice, Quot.sound); no sorryAx, native_decide trust assumption, or extra axioms. Earlier exact maximum report is [here](lean-path-exact-agent80.md). The proofs are universally quantified and constructive on rank orders; finite experiments are not used in the theorem. The near-dyadic asymptotic and A121 closed form are separate analytic results, not claimed kernel-verified here. No additional problem-count change.