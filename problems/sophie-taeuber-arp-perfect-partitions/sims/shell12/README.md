# B12 common-scale certificate

Run from this directory using Python >=3.10, assertions enabled:

    python3 verify.py

No external packages or solver needed. The script reuses the unchanged sibling shell11 directed-map primitives and independent DPLL certificate replay. It generates every directed map, adds parent closure, enumerates the full ternary models with exact blocking clauses, and independently checks a final UNSAT tree. The positive-limit length-order certificates are checked by integer row arithmetic. See [the theorem and coverage proof](../../im-results/branching-twelve-two-level-agent4.md).

Expected result:

    maps 4508
    models 22
    order_excluded 20
    residual 2
    s 28829
    u 1174758
    c 33337
    sha256 05c836890325dbadb9be9341eb72b2b0ab339c08c063ccbfec893b41d960e831

The two residuals have exactly two opposite short parent sides and exactly one short side in each hexagon child, at the common max/inverse scale; no two consecutive large good producers can have these patterns. No geometric realization of a residual is claimed. The replay certifies the finite directed constraints, not the written geometry or topology coverage itself.
