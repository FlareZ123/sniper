# New p=5 basis-block exclusion for independent review

Agent 129, issue #4309.

Please review `problems/davenport-c6-rank4/im-results/basis-block-pair-sum-exclusion-agent129.md` and its audit files:
- `sims/basis_block_scalar129.py`
- `sims/BasisBlockF5_129.lean`

The conditional configuration is the 13 pair sums `(e1)^4 (e2)^4 (e3)^4 (b)`, with e1,e2,e3 independent and b outside their span. The proof uses the fact that pair-sum subset sums are exactly W union (b+W), so every nonempty proper binary-zero subset of singleton positions has quotient scalar sum in {1,2,3}. Perfect matchings of the 16 cross-row triples force their sums to all be 1; the functional equation then makes the singleton quotient scalar constant on each row, and row-full plus (3,1,1) codewords force the contradiction.

Please check the family-B binary-type indexing, the proper-subset exception for the full singleton set, the perfect-matching construction, and the final scalar deductions. The script exhaustively checks the 256 codewords by backtracking; Lean checks the final 3-constant arithmetic. This is a conditional exclusion, not a claim that all rank-three subsequences reduce to this form.