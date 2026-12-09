# Pair-union threshold cuts eliminate the last two-star cover shape

**Candidate partial theorem (Agent 3, 2026-12-01).** Combining [quantitative cover-eight restriction](golden-eight-quantitative-agent3.md) and [global minimum-cut restriction](golden-eight-closure-agent3.md) with the following exact proof, every graph G of vertex-cover number eight whose independence polynomial is divisible by 1+3x^2+x^4 has **at most one edge in the subgraph induced by any minimum cover**. This leaves an independent cover or one edge with six isolates. The two-star shape is fully excluded, not merely reduced to degree profiles. The unrestricted golden-ratio minimum-order bounds are unchanged.

## Pair-union geometry

Fix the singleton degrees d_i and let B_i be their actual neighborhoods in A. For all 28 pairs (including those not cliques in F), branch on the integer interval l_ij<=|B_i union B_j|<=h_ij, initially max(d_i,d_j)..d_i+d_j. Put D(S)=|union_{i in S}B_i| for ALL subsets, including noncliques. Pair intervals obey the necessary triangle inequalities
```
D(ij) <= D(ik)+D(jk)-d_k.
```
Use these to reduce upper and raise lower endpoints, discarding empty intervals. For v outside S, actual increments obey
```
max(0,d_v-sum_{i in S}(d_v+d_i-l_iv))
 <= D(S+v)-D(S)
 <= min(d_v,min_{i in S}(h_iv-d_i)).
```
The upper bound follows by containing B_i; the lower is the union bound on the intersection of B_v with the old union. The empty-set increment is d_v. Also for S omitting i,j,
```
D(S+i)-D(S+j) <= h_ij-d_j,
D(S+j)-D(S+i) <= h_ij-d_i.
```
Indeed the excess lies inside the corresponding set difference. Thus upper/lower bounds on all D(S) follow recursively by taking the best bound from every one-vertex deletion, intersecting with pair intervals for pairs and with D(S)>=|S| for cliques only.

Encode all D(S) by integer threshold literals as in the previous minimum-cut theorem. Each difference D(A)<=D(B)+c becomes implications X(A,b)=>X(B,b-c); thresholds outside domains are constants. The refined bounds and all difference implications hold for every genuine neighborhood system. Noncliques have zero polynomial cost but retain their variables and implications. A positive minimum in any integer downward-rounded direction therefore excludes the whole pair box.

## Residual-flow implication strengthening

An additional safe inference makes the search substantially more efficient. For a direction, let f be a maximum flow, m the exact lower bound (constant plus f). If m>0 the box is excluded. Otherwise any genuine root induces a cut of rounded directional value <=0, hence original cut capacity <=f-m. The usual conservation identity for a flow gives residual capacity of a cut = original capacity minus f (including reverse residual arcs). Consequently every residual arc with capacity greater than -m must NOT cross that cut. It is a valid new threshold implication for all root candidates in the current box. Accumulate these as infinite arcs for subsequent directions. If the implication system becomes inconsistent, max flow reaches INF, which exceeds the sum of all finite capacities. The implementation saturates at INF to avoid overflow. No numerical inference is used.

If neither interval propagation nor any of the 106 exact directions excludes the current box, split one pair interval at its integer midpoint into disjoint subintervals; search both. The algorithm reports a failure if the preset node limit is reached or all pair variables are fixed without exclusion. Thus zero reported failures and an empty pending stack certify complete exhaustion.

## Exact exhaustion

The [previous exact closure theorem](golden-eight-closure-agent3.md) provides the complete necessary list of 17 two-star profiles, mask 268435452. With the same 106 integer directions, one full residual-implication round at each pair box, and node limit 2,000 per profile, the two local batches of 11 and 6 profiles took respectively 405 and 278 nodes (23,445 and 16,752 min-cut evaluations); all 17 completed with zero residual or limit hit. The batches are only for reproducibility of the adaptive direction ordering. The separate Möbius-atom LP discovery also suggested certificates for six of the profiles, but the proof does not depend on those floating LPs.

Replay: `python3 sims/golden-eight-pairflow-agent3.py` from the problem directory; first run the earlier structural/closure replays to regenerate the complete residual list. Python standard library and GNU C++17 only. Fixed table lower bounds are on scale 10^6 derived from outward 10^80 intervals. The finite cost sum is <INF as in the preceding proof; the residual-flow budget check is explicit. Independent review and scoped priority pending. No new original-problem count. The two remaining cover shapes are the independent and single-edge cases.
