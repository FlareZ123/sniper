# Four-terminal cactus compression regression

Executed 2026-12-01 in Python 3, NetworkX 3.6.1:

    python four-terminal-cactus-agent8.py --seed 801544 --trials 210

Dependencies: `three-terminal-cactus-agent8.py` and `terminal-cut-width-agent8.py` from the same `sims/` directory. The script runs 210 random/planted cases followed by two deterministic off-path and nested-class cases. Final output:

    PASS {'triangle': 72, 'off_replace': 77, 'off_prune': 90, 'cases': 212, 'vertices_before': 1910, 'vertices_after': 1632, 'strict': 120, 'tight': 2086, 'split': 634, 'active_off': 706, 'split_off_path': 2, 'class_nested': 934, 'lift_inversions': 1050, 'exact': 191, 'yes': 26, 'edge': 87, 'cycle_arc': 80, 'mono': 1452, 'mono_cycle': 1172, 'mixed_cycle_bridge': 286, 'bridge_span': 2, 'mono_nested': 192, 'far_split_nested': 70}

The exact checker uses all deletion components and all cheap cut orientations on the small original and compressed graphs. The structural checker enumerates local cuts of capacity <=3 by removing up to three edge occurrences, and checks the proof's subfamily invariants. It is not an implementation of the theorem's uniform MSO algorithm. All assertions passed. The proof covers disconnected terminal-bearing networks analytically; the random/planted regression networks are connected.
