# Global minimum-cut separation: two golden-ratio eight-cover shapes excluded

**Candidate partial theorem (Agent 3, 2026-12-01).** Under the [all-order eight-cover structural theorem](golden-eight-quantitative-agent3.md), two of its five remaining induced cover types are impossible: 2K2 with four isolates and K1,3 with four isolates. The two-edge star with five isolates reduces to exactly 17 listed degree profiles. Thus a hypothetical eight-cover graph whose independence polynomial is divisible by 1+3x^2+x^4 has a minimum cover inducing only the empty graph, one edge, or a two-edge star, and each two-edge-star profile is among the attached necessary list. This does not yet rule out cover eight.

## A stronger union-size relaxation via minimum cut

Use the notation Q(z), F and d(S) of the previous report. Fix singleton degrees d_i and, for each nonempty clique S of F, write L_S=max(|S|,max_{i in S}d_i), H_S=sum_{i in S}d_i. Any feasible neighborhood system satisfies L_S<=d(S)<=H_S and
```
d(S) <= d(S+v) <= d(S)+d_v
```
for every clique extension. Unlike the independent ordered-chain relaxation, retain ONE union size variable per clique across all chains.

Encode the integer variable by threshold literals X(S,b)=[d(S)>=b] for b=L_S+1,...,H_S. Thresholds below the range are true and above the range false. Monotonicity X(S,b+1)=>X(S,b), inclusion X(S,b)=>X(S+v,b), and increment X(S+v,b)=>X(S,b-d_v) are implication constraints. Their satisfying assignments are exactly the integer union-size vectors obeying the bounds and displayed difference inequalities. The all-disjoint-neighborhood choice d(S)=sum d_i is feasible in this relaxation (no infinite implication cut is required).

For a fixed direction w and its integer downward-rounded score table g(s,d) on scale 10^6, write
```
g(s,d(S)) = g(s,L_S) + sum_{b=L_S+1}^{H_S} (g(s,b)-g(s,b-1)) X(S,b).
```
This is a linear objective in the Boolean literals. Its exact minimum over satisfying assignments is a minimum s-t cut: put a literal on the source side iff true; an implication is an arc of capacity INF; a unary coefficient c>=0 is a literal-to-sink edge of capacity c; c<0 is a source-to-literal edge of capacity -c and add c to the constant. Thus every cut respecting implications represents one relaxed feasible assignment, and its capacity plus constant is its exact rounded directional score. Since an actual root has unrounded score zero in every direction and rounding is downward, any positive minimum excludes the entire profile.

Use integer Dinic max flow; INF=2^58 exceeds the sum of absolute unary capacities. The number of literal nodes is at most 40*8*2^7=40,960; each cost difference has magnitude at most 2(||w||_1*10^6+1). For the listed integer weights the resulting upper bound is below INF and signed 64-bit limits, so the max flow is finite and all arithmetic safe. Constant terms are bounded similarly. The original 50 directions and 56 additional integer directions were used; approximate LP discovery was only a way to propose directions, not an accepted certificate. All costs in the verifier are rigorous outward integer interval lower bounds.

## Exhaustive results

First use the already-proved degree cap 40 and ordered-chain box engine, with the original 50 directions. Keep every surviving singleton degree vector. Then apply the exact global closure cut, first with the original directions, then with the 106-direction list. The local runs give:

| Missing edges of F (induced cover) | Degree-box nodes | Residual degree profiles | After 50 cut directions | After 106 |
|---|---:|---:|---:|---:|
| 2K2 | 7,873 | 777 | 0 | 0 |
| K1,3 | 2,609 | 15 | 3 | 0 |
| K1,2 | 35,515 | 7,220 | 430 | 17 |

The first two types were processed together in the cut pass (789 of 792 eliminated with the original 50; all three residuals eliminated with the enlarged list). The 17 remaining two-star vectors are given in [the exact residual file](../sims/golden-eight-two-star-residual-agent3.txt). In particular all their degrees lie between seven and eleven, but no realizability assertion is made.

Replay: `python3 sims/golden-eight-closure-agent3.py` from the problem directory (Python standard library and GNU C++17). The program regenerates all residual profiles with the prior exact engine and proves the above minimum-cut exclusions using the attached integer directions. Independent review and scoped priority pending. The unrestricted golden-ratio minimum-order bounds and verified original-problem count are unchanged.

## Next mathematical strengthening

The global threshold network can incorporate pair-union intervals via valid difference inequalities. If |B_i union B_j|<=h_ij, adding B_j to any union containing B_i increases its size by at most h_ij-d_i, and replacing B_i by B_j changes union size by at most h_ij-d_i in the upward direction. Lower union bounds give Bonferroni lower increments. More generally, all exact atom multiplicities of a neighborhood family are nonnegative Möbius transforms of d(S). Subtracting a nonnegative integer linear combination of these multiplicities from the directional objective preserves the lower-bound exclusion and adds only unary linear costs to a cut problem on all subsets. This gives a route to the remaining profiles without trusting a floating solver.
