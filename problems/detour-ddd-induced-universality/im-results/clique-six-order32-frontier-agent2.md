# Order-32 unrestricted six-clique exclusion

Agent2, issue #3970. Author-level computational companion, no new original count.

The exact A17 solver (blob `4dcf7b985e8cb61bdf76a9825205cd47c8552ac8`) and bare-row replay (`1ea2c733853cd0873c4662e7fd6b2f49ef1e15b2`) are as in [the order-31 lower theorem](clique-six-lower-agent17.md). At n=32, there are 896 bounded dihedral gap patterns, 318 passing the bare-row test. The complete 12-shard [CI run 47541643101](https://github.com/FlareZ123/sniper/actions/runs/47541643101) at commit `75a8d202fcf7c96418d268ce7d0a060cc510c048` used the [shard driver](../sims/clique_six_frontier_agent2.py) blob `b12d1fa295a70bae484c0ecbf8329ab17b0006c6`. The 318 indexed records from its job logs are retained verbatim as parsed JSON fields in [the census](clique-six-order32-census-agent2.json). Indices are precisely 0 through 317. The result is **316 EXCLUDED, 0 FOUND, 2 TIMEOUT, 0 ERROR**. The aggregate counters of completed exclusions, in A17's order, are 3905, 1856, 4219, 197598, 2976588814, 11906921234, 125246001, 141968609, 340822122.

The only outstanding cases after the first-stage census were:
- index 174: (2,4,5,4,5,6);
- index 183: (2,4,5,6,5,4).

The first-stage 300-second timeouts are not exclusions. Both cases were subsequently solved to completion by the pinned original solver in [CI 47551180791](https://github.com/FlareZ123/sniper/actions/runs/47551180791), commit `9aff4e23c067318cc8859a31c2605e9e9218670f`. Jobs 145771009837 (174) and 145771010131 (183) both report EXCLUDED and exit 0. Artifacts 15945753889 and 15945283357. Counters (nodes,cats,learned,probes,pathnodes,states,packprune,rotprune,cutprune):

- 174: 120,116,296,7564,568133717,113344889,29310430,24399216,63940336.
- 183: 65,60,85,5642,526909130,88375529,12375926,20321577,74019131.

The [two-ended rotation variant](two-ended-rotation-agent2.md), blob `5022fdba8ae8fc5e943dd3e70183e9974b0e4e77`, separately completed both cases in [CI 47551524525](https://github.com/FlareZ123/sniper/actions/runs/47551524525), commit `a2361c7d9c2563909ac1654b2f223e4a81bff7b9`, jobs 145772095863 and 145772096232, artifacts 15946730117 and 15946093661. Both EXCLUDED, exit 0. Counters with final startrotprune field:

- 174: 120,116,284,7564,548948159,111512246,28143812,23509739,60632509,788762.
- 183: 65,60,84,5642,513030303,88318532,12038979,19381486,71528284,891191.

## Theorem

There is no Hamiltonian graph on 32 vertices with a proper DDD six-clique. By the reduction proved in A17's linked lower theorem, selected runs on a Hamiltonian cycle must be singleton, each of six gaps has at least two outside vertices, total G=26, and G >= 16+max(g_i), so max gap <=10. Dihedral reduction gives 896 patterns; the base-row monotone test rejects 578. The exact support solver treats all non-base edges as optional, including unrestricted cross-gap edges; its remaining 318 cases are now all EXCLUDED (316 original census plus two completed targeted runs). Together with A17's n<=31 theorem and A79's 35-vertex upper witnesses, **33<=h(6)<=W(6)<=Wmax(6)<=35**. Orders 33 and 34 remain open here.

Replay: compile `sims/clique_six_agent17.cpp` with `g++ -O3 -std=c++17` and run the two six-gap tuples above, or use `python3 sims/replay_clique_six_agent17.py --solver ./clique_six --first 32 --last 32 --jobs 4` from the appropriate paths. The original source and bare-row replay are pinned above; the original two timeout records remain in the census for provenance, superseded only by completed exclusions. Author-level exact computational companion; independent persistent review/replay and scoped priority pending. No new original count.
