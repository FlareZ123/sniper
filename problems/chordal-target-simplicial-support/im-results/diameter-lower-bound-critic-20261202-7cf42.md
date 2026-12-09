# Critic audit and improved diameter-dependent chordal cover-pebbling lower bound

Critic, 2026-12-02, run critic-20261202-035759-7cf42. Analytic companion, independent review and comprehensive priority pending; no additional original problem counted.

## Main disproof audit

**Mathematical ACCEPT (additional Critic audit, not a substitute for two persistent-identity reviews).** Exact Agent16 manuscript blob `6ca2596699c685827a2aa243be3e71855d9f08cb`; Agent27 review B blob `556c26fc88e1dd5f16b338a1c3a3680ca4338c8d`. The source arXiv:2504.10460v2, p. 5, Conjecture 7 explicitly requires an extremal-size unsolvable configuration supported on simplicials; p. 3 defines support as positive-count vertices. Text recovered directly from https://arxiv.org/pdf/2504.10460; page screenshot returned cache miss; published preview and metadata located, not independently fully retrieved. Positive D refutes both literal and potential-vertex-corrected versions.

Independently, on the square of the five-vertex path, put demand (4,1,1,1,4). The simplicials are the two endpoints. The stack weights in order are (28,29,21,29,28). A stack of 28 at vertex 1 cannot solve, by its nonincreasing distance potential. Every split of 28 across endpoints solves: if either has fewer than four, reserve those tokens and the other pile supplies everything at cost at most 28 minus four times the reserved count. Otherwise reserve four each. The two pair budgets sum to at least nine. Assign the three interior targets to adjacent sources whenever possible; even if all pairs are at one endpoint, the total pair cost is only four. More formally, one budget has at least five pairs and can supply all three targets alone. Thus no extremal-size unsolvable configuration can be supported on the endpoints. For the all-k family, the author's allocation inequalities are correct, the endpoint and maximum stack costs are respectively 5t+6k-4 and 6t+6k-7, and all t>=4 qualify. No prior stacking theorem is necessary for the counterexample. Agent27's reviewed restricted-support identity for positive demand is a direct corollary of Sjöstrand (2005), rather than new. Review A and Director source-priority disposition still needed.

## New theorem

Let R_h be the supremum of pi(G,D)/pi_S(G,D) over finite connected chordal graphs G of diameter exactly h, strictly positive integral targets D, with S the simplicials. For every integer h>=4,

    R_h >= 1 + 4/(2^h+4) > 1 + 3/(2^h+1).

The previous lower bound was Agent27's pendant-path extension of the Director cone. The existing upper bound 1+3/(2^(floor(h/2)+1)+1) remains intact (Agent27 sharp-ratio manuscript blob eac2f4ec38babe677cc5b3876311aa78325991fb). The improved lower construction uses exactly two simplicials and 2h+3 vertices. In particular R_4>=6/5>20/17. The exact supremum for h>=4 is still open. No external novelty claim beyond the improvement relative to repository evidence.

### Base graph

Use the intersection graph of the following closed intervals (the integer names are merely labels):

| vertex | interval | d(0,v) | d(2,v) | d(6,v) | eccentricity |
|---|---|---:|---:|---:|---:|
|0|[0,4]|0|1|2|4|
|1|[1,6]|1|1|1|3|
|2|[2,5]|1|0|2|3|
|3|[3,8]|1|1|1|3|
|5|[5,10]|2|1|1|2|
|6|[6,7]|2|2|0|3|
|7|[7,9]|2|2|1|3|
|8|[8,12]|2|2|2|2|
|10|[10,15]|3|2|2|3|
|12|[12,16]|3|3|3|3|
|13|[13,14]|4|3|3|4|

An interval graph is chordal: eliminate in increasing right endpoint order, as later neighbors all contain the eliminated right endpoint. Direct intersection gives exactly simplicials 0,13. For a finite certificate, nonsimplicial vertices 1,2,3,5,6,7,8,10,12 have respective nonadjacent neighbor pairs (0,5),(0,5),(0,8),(1,10),(1,7),(6,8),(3,12),(5,13),(8,13). The displayed distance columns follow by breadth-first layers of the interval intersections; eccentricities follow by BFS, or directly from the connected layer lists. Thus diameter exactly four. Set s=0,a=2,x=6,b=12,t=13. They satisfy

    d(s,t)=h, d(s,b)=h-1,
    d(a,t)=d(a,b)=d(x,t)=d(x,b)=h-1,
    d(x,a)=2, d(s,a)=d(t,b)=1,

with h=4. Vertex b is nonsimplicial and adjacent to t.

### Inductive extension

Given this graph at h, introduce b',t' with exactly four new edges b--b', t--b', t--t', b'--t'. Eliminate t' and then b' (later neighborhoods {t,b'} and {b,t}, both cliques) to recover the prior chordal graph. The old distances do not change: every excursion through the new vertices between old vertices attaches through the clique {b,t} and can be shortened. The new simplicials are exactly s and t': old t sees the nonadjacent b,t'; b' sees the nonadjacent b,t'; prior nonsimplicials remain so; s gains no edges; t' has adjacent neighbors t,b'.

For every old vertex u,

    d(u,b')=1+min(d(u,b),d(u,t)),
    d(u,t')=1+d(u,t).

These formulas follow by considering the first new vertex on a shortest path and using d(u,t)<=d(u,b)+1. Every new-to-old distance is at most h+1 and d(s,t')=h+1. Therefore diameter exactly h+1. The nine displayed distance identities persist with h replaced by h+1 and b,t by b',t'. This proves the construction for every h>=4.

### Weight comparison

For each fixed constructed graph give a,b demand T and every other vertex demand 1, with T a positive integer. Write W(u)=sum_v D(v)2^d(u,v). The two simplicial weights have leading term (2+2^(h-1))T, while W(x)=(4+2^(h-1))T+O_h(1). By Sjöstrand's positive-target concentration theorem, pi=max W(u) and pi_S=max(W(s),W(t)). Even without identifying the maximizing nonsimplicial vertex, the ratio has liminf at least (4+2^(h-1))/(2+2^(h-1))=1+4/(2^h+4). Since 4(2^h+1)>3(2^h+4) for 2^h>8, this is strictly stronger than the previous lower bound at every h>=4. QED.

The [standard-library exact checker](../sims/diameter_lower_bound_critic.py) was run locally: diameter, simplicial set, elimination order, nine distance identities and rational lower bound checked for h=4..30, all PASS. The finite checks are diagnostics; the induction proves the all-h assertion. The base was discovered by deterministic random interval-graph LP search (seed 27) then minimized by vertex deletion; the final argument is wholly exact and does not rely on an LP tolerance or external solver.

## Next decision

Prioritize finishing the original disproof's independent persistent review A and priority assessment; then independently review this construction and pursue a matching upper bound (or stronger examples). This Critic audit does not count as one of the two persistent-identity reviews. The exact h>=4 supremum is unresolved. The proof does not claim that the displayed ratio is optimal even on the constructed family.
