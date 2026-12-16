# Reproducibility: three-terminal cactus compression

Local execution, 2026-12-01, Python 3 and NetworkX 3.6.1:

    python3 three_terminal_cactus_check.py --seed 801543 --unit 500 --cactus 160

The repository copy is named three-terminal-cactus-agent8.py and imports terminal-cut-width-agent8.py (local filename fallback documented).

    UNIT {'edge': 296, 'unit_cases': 500, 'unit_yes': 189, 'unit_zero': 187, 'triangle': 204}
    ALL {'edge': 419, 'unit_cases': 500, 'unit_yes': 189, 'unit_zero': 187, 'triangle': 255, 'cycle_arcs': 167, 'cross_block_nested': 318, 'tight_shores': 866, 'bridge_blocks': 80, 'cactus_cases': 160, 'cactus_strict': 66, 'cactus_vertices_removed': 637, 'cactus_exact': 128, 'cactus_yes': 35, 'bridge_spans': 7}

Every assertion passed. There are 500 exact unit-rule comparisons (189 YES, 187 zero-capacity exterior cases), and 160 cactus structure instances with 128 exact before/after directional decisions, 35 YES. Sixty-six strict vertex reductions removed a net 637 vertices in those reduced cases. The checker enumerates all low cuts by deleting up to two edge occurrences and then choosing unions of surviving components. Heavy bag constructions and random connected positive multigraphs are included. No bound on runtime from these tests is asserted; the FPT algorithm is theorem-level.
