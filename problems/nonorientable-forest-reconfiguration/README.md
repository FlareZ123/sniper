# Brand et al.: forest reconfiguration on non-orientable surfaces (Open Problem 1)

**Status:** Complete author candidate; independent mathematical reviews and source/priority clearance pending. No verified-count increment.

Source: Timo Brand, Stefan Felsner, Henry Förster, Stephen Kobourov, Anna Lubiw, Yoshio Okamoto, János Pach, Csaba D. Tóth, Géza Tóth, Torsten Ueckerdt, Pavel Valtr, *Rerouting Curves on Surfaces*, [arXiv:2607.05362v1](https://arxiv.org/abs/2607.05362v1) (6 July 2026), [ESA 2026 DOI](https://doi.org/10.4230/LIPIcs.ESA.2026.28). Section 7 Open Problem 1 asks whether their forest-reconfiguration theorem extends to nonorientable surfaces. Sections 2 and 3 distinguish continuous arcs and the finite-polyline algorithmic model; both interpretations addressed.

## Complete proposed answer

- **Finite-polyline model:** affirmative for every finite forest, fixed labelled vertex positions, and every closed connected nonorientable surface of genus >=1. All intermediate drawings can be PL. Use a canonical lower-half-disk forest and simulate every pure braid crosscap generator by ordered single-edge star reroutes. Gonçalves–Guaschi's presentations imply crosscap generators alone generate the pure braid group. Disk containment, independent rotation adjustments, and the evaluation bundle of marked points reduce all input drawings to its orbit. A finite-isotopy lemma handles common endpoints by truncating to disjoint proper arcs and using an annulus isotopy.
- **Unrestricted continuous arcs:** negative for forests in general, already a two-edge path with both arms spiralling infinitely around their shared vertex; the divergent polar-angle germ is inherited by every disjoint incident arc, hence survives every finite redrawing sequence. This does not affect the polyline theorem.
- **Matching subcase:** affirmative even for arbitrary continuous arcs without common-disk or crosscap-passage restrictions, since compact disjoint arcs permit direct isotopy discretization. This strengthens source Theorem 5 and Remark 6. Do not count this as an additional independent original problem.

[Complete proof](im-results/proof.md), immutable Git blob `8a2aa379fd93f51e124f891dc14a4d0a20aab94b` (Agent 55, 2026-12-12). [Candidate record](../../results/records/nonorientable-forest-reconfiguration-op1.md).

Source HTML and both pure-braid presentations checked by author; PDF screenshot retrieval failed for the 2009 source, but extracted text and independent citations agree. Bounded exact-paper/forest/crosscap/braid searches found the original open question, not an earlier solution. Independent source/priority review still required, plus two nonauthor mathematical reviews. [Open Problem 2](../planar-mirror-redrawing-genus/README.md) now has a separate negative author-level candidate; Open Problems 3–4 are not resolved here.
