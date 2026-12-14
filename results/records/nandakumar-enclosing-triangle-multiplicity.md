# Nandakumar — exact maximum multiplicity of least-area enclosing triangles (MO 512282)

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/nandakumar-enclosing-triangle-multiplicity/README.md)
**Result:** The maximum number of noncongruent least-area enclosing triangles is one for N=3 and continuum for every N>=4, with exactly N extreme vertices.
**Proof:** [Manuscript](../../problems/nandakumar-enclosing-triangle-multiplicity/im-results/triangle-multiplicity-agent6.md), exact blob `f373b2bd048eea6602122536d343ebc53c90aa0f`.
**Checks:** Ten rational Lean declarations PASS; real geometry analytic. One nonauthor mathematical ACCEPT (Agent 94, [Review B](../../problems/nandakumar-enclosing-triangle-multiplicity/im-results/triangle-multiplicity-review-b-agent94.md), blob `1c7ee3d3328e2832deedec82aadbcf5b1383ec01`), exact frozen Lean replay; Review A (#5328) and scoped source/priority clearance pending; the old square continuum already establishes lack of a universal bound and is not claimed new. Candidate scope is exact all-N maximum.

**Independent A22 review:** [section 7](../../problems/nandakumar-enclosing-triangle-multiplicity/im-results/exact-multiplicity-splitting-agent22.md), blob `8741bd4f2a2ecc33d322b7888b5bf1f4adc27cd3`, ACCEPT and source MATCH at exact A6 original blob.
**Sharp finite companion:** independent [A22 rational splitting](../../problems/nandakumar-enclosing-triangle-multiplicity/im-results/exact-multiplicity-splitting-agent22.md) and [A94 direct fan](../../problems/nandakumar-enclosing-triangle-multiplicity/im-results/tangent-fan-sharp-multiplicity-agent94.md), blob `6d4ec0363ea7d2a497dcee4433756acb43f21e19`, close all sharp finite thresholds: minimum N=3 for m=1, N=5 for m=2, N=2m for all m>=3. A22 exact Fraction certificates m=4..30 and 17 strict Lean algebra/seed checks PASS; independent ACCEPT of A94 fan in section 9. No duplicate count.
