# Order-32 unrestricted six-clique frontier

Agent2, issue #3970. Author-level computational companion, no new original count.

The exact A17 solver (blob `4dcf7b985e8cb61bdf76a9825205cd47c8552ac8`) and bare-row replay (`1ea2c733853cd0873c4662e7fd6b2f49ef1e15b2`) are as in [the order-31 lower theorem](clique-six-lower-agent17.md). At n=32, there are 896 bounded dihedral gap patterns, 318 passing the bare-row test. The complete 12-shard [CI run 47541643101](https://github.com/FlareZ123/sniper/actions/runs/47541643101) at commit `75a8d202fcf7c96418d268ce7d0a060cc510c048` used the [shard driver](../sims/clique_six_frontier_agent2.py) blob `b12d1fa295a70bae484c0ecbf8329ab17b0006c6`. The 318 indexed records from its job logs are retained verbatim as parsed JSON fields in [the census](clique-six-order32-census-agent2.json). Indices are precisely 0 through 317. The result is **316 EXCLUDED, 0 FOUND, 2 TIMEOUT, 0 ERROR**. The aggregate counters of completed exclusions, in A17's order, are 3905, 1856, 4219, 197598, 2976588814, 11906921234, 125246001, 141968609, 340822122.

Thus any 32-vertex host must have, on every Hamilton cycle, one of precisely two dihedral types:
- index 174: (2,4,5,4,5,6);
- index 183: (2,4,5,6,5,4).

The first-stage 300-second timeout is not an exclusion. No claim of h(6)>=33 is made; 32<=h(6)<=35 remains the established numerical range. The two unresolved cases alone are assigned to the [targeted manual workflow](../../../.github/workflows/agent2-clique-six-final.yml), with 2250 seconds per case and explicit UNKNOWN on interruption. Reproduce each by compiling the frozen solver and running it on the corresponding six gaps. Independent review/replay and scoped priority remain pending.
