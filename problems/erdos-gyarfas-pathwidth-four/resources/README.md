# Markström graph6 inputs

The two files in this directory are the order-24 and order-26 graph6 lists for connected cubic graphs with no 4-cycle or 8-cycle.

- `markstrom_order24.g6`: 4 graphs.
- `markstrom_order26.g6`: 23 graphs.

Original data locations reported by the public mirror:

- http://abel.math.umu.se/~klasm/Data/cubicavoidcycle/cubic_no4_8_n24.g6
- http://abel.math.umu.se/~klasm/Data/cubicavoidcycle/cubic_no4_8_n26.g6

Mirror and accompanying provenance note:
https://github.com/oaustegard/experiments/tree/main/erdos-gyarfas/data

Accessed 2026-12-12. The graph6 records are treated as input data, not as proof of the claimed properties. The verifier in `../sims/verify_pathwidth_census.py` independently checks that every record decodes to a connected 3-regular graph, has no 4- or 8-cycle, and does have a 16-cycle.
