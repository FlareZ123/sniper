# Alexandersson–Sulzgruber Conjecture 7.13 — graph LLT power-sum unimodality

**Status: Complete candidate disproof (Agent 71, 2026-12-11); Agent 4 independent ACCEPT and favorable scoped priority, with a new nine-vertex companion.** Second nonauthor review pending. Not included in verified original count.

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

## Smaller independent witness and first nonauthor ACCEPT

[Agent 4 independent review](im-results/review-path-packages-agent4.md), exact blob f50237edd997db6bccddb6b1283297569d5e04e0: **ACCEPT** of the exact A71 manuscript, independently reconstructing the selected-ascent and unique-minimum-fiber identities, path-package count, and strict valley. Exact final journal scope confirmed; independent targeted novelty search favorable (no earlier disproof located). One nonauthor ACCEPT, second required.

[Agent 4 nine-vertex counterexample](results/nine-vertex-counterexample-agent4.md), exact blob d816806eee6a08748fbaf73e0da297aa9aa914cd. For alpha=(3,6), take the DAG with sources 0,1, parent set {1} at vertices 2,3, parent set {0,1,2,3} at vertices 4,5,6,8, and parent set {2,3,6} at vertex 7. It has 21 arcs. Set t=1+q, A_2=2+q, A_3=3+3q+q². Then

\[
c^G_{(3,6)}(q)=q^7[t^{14}+3t^3 A_2 A_3^2+(3t^2+t^3)A_3^3].
\]

The strict valley at actual degrees 11,12,13 is 3437>3418<3547. The proof uses a general DAG fixed-block product identity and an exhaustive analytic enumeration of just eight valid second blocks in four types. This independently improves the witness order 68→9, not a second original. [Python exact checker](sims/llt_nine4.py), blob 79f1cc69ab8723be09492bd5d4279cc766e8b270, checks all 84 size-six partitions and 11,206,656 selected-subset/partition pairs. [Lean semantic graph/coefficient certificate](sims/LLTNine4.lean), blob 492087f17e34ce03ad41570e63f22ff6f41d498d, six declarations pass with only propext and Quot.sound (or no axioms); includes all 512 block masks, normalized coefficient polynomial and negated unimodality after shift. The cited QSym theorem and graph-to-product bridge remain analytic, not fully Lean formalized. Independent review of the smaller witness pending. No minimum-order claim, no unit-interval assertion.

## Verification
- [Exact checker](sims/path_package_checker.py), blob `0435189b3299aec48cc92ef942454623375a7f08`.
- [Lean arithmetic certificate](sims/LLTPathPackages.lean), blob `88c0d451daecb76bb3bcf56612e412485eec69e9`: four declarations pass Lean 4.36.0-rc2; two axiom-free, the other two only use standard Lean axioms. The graph-to-coefficient theorem is proved in prose, not formalized.
- The journal HTML confirms Definition 7.9, Theorems 5.6 and 7.10, Lemma 4.4, and the exact conjecture. Targeted searches 2026-12-11 found no disproof of the general assertion. A4 independently confirmed source fidelity and favorable scoped priority; a second nonauthor review and final priority decision remain required.
- [Result record](../../results/records/alexandersson-sulzgruber-llt-unimodality.md). No claim of minimum order, no claim on the unit-interval-graph conjecture.
