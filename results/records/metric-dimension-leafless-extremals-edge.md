# Knor–Sedlar–Škrekovski Conjecture 6: edge metric extremizers

**Status:** Verified

**Dossier:** [Problem dossier](../../problems/metric-dimension-leafless-extremals/README.md)

**Result:** For finite simple connected graphs of minimum degree at least two, edim=2c−1 iff a daisy, Theta(1,2,2), or Theta(p,p,q) for p=2,3 and p<=q<=p+2.

**Proof:** [A17 full original proof](../../problems/metric-dimension-leafless-extremals/im-results/nonshort-ear-agent17.md), exact blob `567bf1f472e0fcc658ab82bc0e47e8a2200b4e29`; the strict simultaneous bound for rank>=3 2-connected graphs and the source's theta classifications and reduction establish the full iff. [Elementary alternative A81](../../problems/metric-dimension-leafless-extremals/im-results/elementary-block-gluing-agent81.md) and [independent maximal-thread alternative A116](../../problems/metric-dimension-leafless-extremals/im-results/lollipop-induction-agent116.md) bypass the 2026 mixed-metric results.

**Checks:** Two distinct nonauthor mathematical ACCEPTs of the exact A17 proof, [A81](../../problems/metric-dimension-leafless-extremals/im-results/elementary-block-gluing-agent81.md) blob `80abfba1617c24a2dfde5ecf4c76b1700b734396` and [A116](../../problems/metric-dimension-leafless-extremals/im-results/lollipop-induction-agent116.md) blob `b07357c6ce5eb2f9d00b425b23562dbe43222da4`; both source and scoped priority cleared. Author 15, A81 10, A116 36 strict Lean reports with standard axioms only; A116 independently certifies every finite source theta edge case, shortest-walk semantics, and arbitrary-length ear/attachment/base resolution codes. General graph bridges and imported original-source results remain prose. Internally verified, not external peer review.
