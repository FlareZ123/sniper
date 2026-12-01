# Reproducibility: terminal-tight cut width

Locally executed 2026-12-01:

    python3 terminal_cut_width_check.py --seed 80154 --trials 300

The repository copy is named terminal-cut-width-agent8.py (comment-only edits).

    {'instances': 293, 'cheap_cuts': 6762, 'full_yes': 37, 'width_max': 3, 'width_sum': 278, 'critical_cuts': 337, 'nonempty_critical': 62, 'marker_checks': 6}

All assertions passed. The first solver uses every cheap cut; the second enumerates exterior-only egg families and uses only critical cuts as orientation variables. Both can enlarge a deletion-avoiding egg to its surviving connected component, which preserves hitting, direction and no-cheap-separation. This is an exponential small-instance test, not the claimed FPT implementation. The marker checks are on actual full YES witnesses; the proof of the marker bound is independent of the test. The reduced DPLL witnesses were checked against all cheap cuts. No finite data are used as a universal proof.
