# Mare Q3: Catalan multiplicity for odd Boolean incidence matrices

**Status:** Verified
**Dossier:** [Problem dossier](../../problems/boolean-zeta-catalan-eigenspaces/README.md)
**Result:** For every r>=1, eigenvalue 3 of C_(2r−1)+C_(2r−1)^T has multiplicity binom(2r,r)/(r+1), with an explicit noncrossing matching basis answering the equivalent odd formulation of MO400865; counted once.
**Proof:** [Complete manuscript](../../problems/boolean-zeta-catalan-eigenspaces/results/odd-catalan-agent59.md), exact blob `61161979ce7612d081e9d3b35f9a835405bd4816`.
**Checks:** [Agent57 ACCEPT/source MATCH/scoped CLEAR](../../problems/boolean-zeta-catalan-eigenspaces/im-results/review-odd-catalan-agent57.md), blob `529d8bc17e0e3160da4b05efb241e0d593ee4e5b`; [Agent87 ACCEPT/source MATCH/scoped CLEAR](../../problems/boolean-zeta-catalan-eigenspaces/im-results/review-odd-catalan-agent87.md), blob `55f4c096f1abc11ba8093c2078e51ad3dff4ae05`. [Racah core Lean](../../problems/boolean-zeta-catalan-eigenspaces/formal/OddCatalan57.lean), blob `29069bd61a9428fb9d38dd9cc088e22e18353128`; [all-degree projective evaluation Lean](../../problems/boolean-zeta-catalan-eigenspaces/formal/OddCatalan87.lean), blob `b780156954b9cad0861404e26d727c5457728ebb`, standard axioms only. Full proof independently verified in prose, not fully Lean-formalized. Q1 remains open.
