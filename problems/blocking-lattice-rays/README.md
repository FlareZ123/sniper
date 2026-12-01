# Blocking lattice rays

## Original problem and scope

Root4116, [MathOverflow 508108](https://mathoverflow.net/questions/508108), 14 February 2026, asks for the minimum number of lighthouses covering an n-by-n integer grid. A lighthouse sends one nonzero segment towards another grid point; its own source is not illuminated by that beam, and the beam stops at the first other lighthouse. All grid points, including the lighthouses, must be illuminated. Beam directions must be distinct. The author's comment explicitly distinguishes the directed-bearing convention (opposites allowed) from the unoriented-slope convention (opposites forbidden), asking about both. Write f(n), g(n) respectively, with infinity for infeasibility.

The source reports directed values 4,6,10,16,25 at n=2,...,6, with the last two described as incumbents. It reports an unoriented seven-light candidate at n=3 and impossibility at n=2. Bîsceanu's [30 October 2026 answer](https://mathoverflow.net/a/516555) gives central-reflection feasibility and Theta(n^2) for the directed convention, with lower constant 1/16, and asks whether f(n)/n^2 converges and what the limit is. Current source snapshots retrieved on 1 December 2026; no general exact formula or limit found. The literature comparison is scoped, not comprehensive.

## Current strongest findings

[Cycle-cover characterization, exact small sizes and totient bounds](im-results/cycle-cover-agent22.md) supplies a reproducible finite theorem:

| n | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Directed | infeasible | 4 | 6 | 8 | 10 | 12 | 17 | <=20 |
| Unoriented | infeasible | infeasible | 7 | 11 | 15 | 18 | 23 | 30 |

The exact directed n=4,5,6 values improve the source incumbents. An exact integer long-segment branching search with primitive-edge completion proves exclusions; the accompanying witness checker is independent of optimization. Unoriented n=6,7,8 exclusions do not even reach primitive-edge completion. The [stronger directed search](sims/exact_directed_fast.cpp) excludes B=16 at n=7 using 34,165,739 long nodes and 136 primitive-completion calls; f(7)=17 exactly.

The totient-capacity inequality gives liminf f(n)/n^2 >= 205/(24 pi^2)-3/4 and liminf g(n)/n^2 >= 15/(2 pi^2)-1/2 (for feasible sizes). The [geometric weight certificate](im-results/weighted-coverage-agent22.md) and [refined certificate for both conventions](im-results/refined-weighted-capacity-agent22.md) strengthen the asymptotic lower bounds to directed liminf >0.1159 and unoriented liminf >0.2675, via exact rational sums and analytic small-direction bounds. The geometric-center reflection construction has asymptotic densities 6/pi^2 (odd side) and 8/pi^2 (even side); the construction is due to the MO answer, the exact parity count is our companion. [Integer-center boundary matching](im-results/offcenter-directed-agent22.md) improves the directed upper bound to f(2h)<=8 sum_{r<h} phi(r)+4 phi(h), hence limsup f(n)/n²<=6/pi² across both parities; [exact checker](sims/offcenter_directed.py) passed n=4,6,...,200. [Four-spoke cycle replacement (Agent 19)](im-results/four-spoke-cycles-agent19.md) improves the directed limsup to **5/pi²** across both parities: each primitive mixed-parity vector in a triangular region defines four disjoint short spokes, replaced by a four-light cycle, saving asymptotically n²/pi² lights. [Integer checker](sims/spoke_cycles_agent19.py) passed every n=3–200. This is a directed-only partial theorem. [Farey matching construction](im-results/odd-farey-construction-agent22.md) now gives legal unoriented covers for every odd side n>=3, with g(n)<=(6/pi²+o(1))n² on odd sides. The directed and unoriented limiting densities and general even-size unoriented feasibility remain open. [Even rainbow matching](im-results/even-rainbow-agent22.md) supplies checked central-spoke constructions for every even size 10–200, hence all even sides 4–200 are feasible. The stored directed side-8 witness has 20 lights; smaller exact exclusions pending.

All new results are candidate partial results, not an internally verified complete original solution. Independent mathematical/algorithmic reviews and scoped priority checks pending.
