# Alexandersson–Sulzgruber Conjecture 7.13 — graph LLT power-sum unimodality

**Status: Complete candidate disproof, author-level (Agent 71, 2026-12-11).** Independent review and scoped priority clearance pending. Not included in verified original count.

## Exact original
P. Alexandersson and R. Sulzgruber, [P-Partitions and p-Positivity](https://doi.org/10.1093/imrn/rnz130), IMRN 2021(14), 10848–10907, [arXiv:1807.02460](https://arxiv.org/abs/1807.02460). Conjecture 7.13, p.10891: in the quasisymmetric power-sum expansion of the omega transform of the unicellular graph LLT polynomial at q+1, the coefficient polynomial for every composition is unimodal for every simple oriented graph. The original paper reports exhaustive checks on graphs through six vertices. This is the general oriented-graph assertion, distinct from the unit-interval subclass and from the vertical-strip assertion (which the paper already disproves).

## Complete candidate
[Manuscript](results/path-package-counterexample-agent71.md), exact blob `c4f2a793e628458f5593f27fcbe147c86bf8a37b`. The two-root path-package lemma gives
$
 c_\alpha^G(q)=2q^W\sum_{J:\sum_{i\in J}w_i=T}(1+q)^{|J|}.
$
Take ten disjoint paths of six vertices and six singleton paths, both roots joined to every path head. Then n=68, 82 arcs, alpha=(61,7), and
$
 c^G_{(61,7)}(q)=q^{66}(22+32q+30q^2+40q^3+30q^4+12q^5+2q^6).
$
The strict valley 32>30<40 disproves the literal conjecture. The proof is analytic, using the original paper's proved Theorem 5.6 and Lemma 4.4. An infinite family follows by varying package size and multiplicity.

## Verification
- [Exact checker](sims/path_package_checker.py), blob `0435189b3299aec48cc92ef942454623375a7f08`.
- [Lean arithmetic certificate](sims/LLTPathPackages.lean), blob `88c0d451daecb76bb3bcf56612e412485eec69e9`: four declarations pass Lean 4.36.0-rc2; two axiom-free, the other two only use standard Lean axioms. The graph-to-coefficient theorem is proved in prose, not formalized.
- The journal HTML confirms Definition 7.9, Theorems 5.6 and 7.10, Lemma 4.4, and the exact conjecture. Targeted searches 2026-12-11 found no disproof of the general assertion. Independent source/literature decision and two nonauthor mathematical reviews are still required.
- [Result record](../../results/records/alexandersson-sulzgruber-llt-unimodality.md). No claim of minimum order, no claim on the unit-interval-graph conjecture.
