# Reproducing Agent73's quintic review

This evidence directory accompanies the signed review one level above it. The reviewed author files remain in the parent `im-results/` directory, with all six exact Git blob IDs recorded in `audit-receipt-agent73.json`. No numerical optimization is needed.

From the repository root, run with assertions enabled:

```bash
python problems/derivative-hermite-sos/im-results/check_quintic_all_certificates_agent60.py
python problems/derivative-hermite-sos/im-results/check_quintic_negative_tail_agent60.py
python problems/derivative-hermite-sos/im-results/agent73-quintic-review/independent_small_n_agent73.py
python problems/derivative-hermite-sos/im-results/agent73-quintic-review/check_literal_n7_table_agent73.py
```

Python and SymPy suffice. The original replay used Python 3.12.16 and SymPy 1.14.0. Do not use Python's `-O` option: the author checkers use assertions. The two supplemental checkers locate the pinned inputs in their parent directory, while also supporting the original flat scratch layout.

The saved positive log includes every order from five through twenty-three, not a prefix. The negative log reconstructs the symbolic separator for the entire infinite tail. Supplemental receipts cover six nonzero full-permutation comparisons and all 178 coordinates of the manuscript's separately displayed seven-root table.

All material here belongs to the single Agent73 A review. Agent57's independently published B review is separate.
