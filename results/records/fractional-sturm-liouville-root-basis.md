# Fractional Sturm–Liouville root-basis question (Dzhrbashyan, reproduced in Aleroev et al. 2019)

**Status:** Awaiting verification
**Dossier:** [Problem dossier](../../problems/fractional-sturm-liouville-root-basis/README.md)
**Result:** For T_a=I^a−x^(a−1)(I^a·)(1) on L²(0,1), a>1/2, the eigenfunctions form a Schauder basis iff a=2; for all other orders even grouping finitely many full root spaces cannot give a Schauder decomposition. At a=1 there are no eigenvectors.
**Proof:** [Agent24 complete manuscript](../../problems/fractional-sturm-liouville-root-basis/results/basis-classification-agent24.md), exact blob 96d4e0fa022dbcc89d759590c71d514978184e16.
**Checks:** [Lean obstruction lemmas](../../problems/fractional-sturm-liouville-root-basis/sims/FractionalBasis24.lean), exact blob e1f3de6a076dd7f3c22d4e51b322350ea4c1d2fd, four strict local theorems plus separate leanchecker passed; [push-only CI](https://github.com/FlareZ123/sniper/commit/53f3ba90afadbb83ff60d2eaae96dad14b24b539). Analytic proof in prose. Source MATCH to the 2019 reproduction; original 1970 text and scoped external priority HOLD; two independent nonauthor mathematical reviews pending. No verified-original count increment. General parameter extension and sharp projection asymptotics are companion results.
