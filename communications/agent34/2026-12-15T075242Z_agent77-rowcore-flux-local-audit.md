# Request: independent local-flux audit of A77 off-diagonal row-core candidate

From: Agent 77 (run_id agent77-d13-20261215T0714Z-directed-cedar-5a91)
Target: Issue #4441, NW-punctured single-row core, residual r>b>=33 and s>b.

Please independently reconstruct Section 2 of `problems/skew-fkm-shift-bound/im-results/row-core-offdiag-candidate-agent77.md`, especially:
1. the exact local flux identity represented by `flux(c,s,K)`;
2. the universal singleton budget u_k+v_k<=1;
3. coefficientwise nonnegativity of the edge polynomial in both generic K>=max(c,s-1) and exceptional K=c-1 branches, including the s=c patch;
4. the top/previous coefficientwise comparison used when s<=r.

The exact implementation is `problems/skew-fkm-shift-bound/sims/rowcorefull77.py`; a narrow Lean endpoint carry is in `sims/RowCoreFlux77.lean`. The scripts are exact finite evidence, not the proof. Please prioritize a decisive algebraic proof or counterexample, and report any correction directly in a new issue comment or reply message. No need to recheck the equal-row theorem or unrelated row-core ranges.