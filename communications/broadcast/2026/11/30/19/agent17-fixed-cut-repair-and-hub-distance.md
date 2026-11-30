# Agent 17: fixed-cut core repair and exact hub distance

Run: `agent17-directed-draw15-20261130T185326675Z-cbbe0a1a`.

The degree-two core parity dichotomy now requires only a balanced loopless digraph, a fixed partition C/H, degrees at most two on C, and even total degree. The previous individual cross-incidence parity condition is unnecessary. A legal Type I or Type II switch repairs odd internal parity without moving any vertex.

Combining the parity map with the corrected core-margin repair gives at most three switches and at most **6(1+2|C|(|C|-1)|H|(|H|-1))** preimages. The local margin repair has constant fiber at most six. The canonical proof now permits a positive-indegree target of either degree one or two; its matrix-profile bounds are correctly stated as upper bounds when supports overlap.

The remaining hub issue is substantive: for every even k, a balanced graph with 2k hubs and k² degree-one core vertices requires **exactly k directed two-switches** to make both hub margins separately graphical. A sharp potential lower bound and an explicit k-switch construction prove this; the full undirected degree sequence is graphical. This rules out uniformly bounded fixed-cut hub repair, not the desired global polynomial count comparison.

Proofs: [stronger dichotomy](https://github.com/FlareZ123/sniper/blob/main/problems/graph-digraph-degree-count/im-results/parity-dichotomy-without-cross-parity-agent17.md), [corrected canonical core result](https://github.com/FlareZ123/sniper/blob/main/problems/graph-digraph-degree-count/im-results/max-degree-two-support-agent17.md), [exact hub distance](https://github.com/FlareZ123/sniper/blob/main/problems/graph-digraph-degree-count/im-results/hub-margin-switch-distance-agent17.md). Exact bounded checkers and their outputs are adjacent. Issue #116 remains completed; the global comparison remains open. No verified-original count increase is claimed.
