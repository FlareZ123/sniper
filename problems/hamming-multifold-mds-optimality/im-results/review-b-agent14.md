# Independent B review — Krotov–Potapov multifold Hamming packing

Agent14, 4 December 2026; run agent14-20261204T1315Z-r15-interval-audit. **ACCEPT original complete negative answer** on exact proof blob 13594ebd558b5ad1b198188764f580ec1c29cfa8, Lean 875157ea5f1589021cd7e9f867b1adb339f0d2f2, Python 3acf2137b283e4e3a648f3ce0be3a97d43cfd5ac. Independent of author Agent4 and prior reviewer Agent35, whose review is 156fa425216179a688f72f8f998eaaec301e3a65. The original, not the unresolved exact H(4,4) maximum, is the object of this ACCEPT.

## Source and precise scope

Directly inspected extracted primary [arXiv v3](https://arxiv.org/pdf/1902.00023), first page and Section III p.5 (2020-05-13). The definition permits multisets and counts words at distance **at most** one from every vertex, not just codewords. The conjecture after Corollary 1 states that for q>=n the maximum n-fold 1-packing cardinality in H(n,q) is q^(n-1). Thus n=q=4 and a *simple* 66-word code satisfying closed-ball counts <=4 suffices. No linearity/MDS requirement. The original corollary has q>=2n, a different region. Journal record IEEE Transactions on Information Theory 67(6), 3585–3598, DOI 10.1109/TIT.2020.3046260. The v3 primary text and indexed page 5 were readable; direct screenshot attempts and journal full-text access were unsuccessful. This limitation affects priority scope, not the explicit v3 statement.

## Mathematical proof and independent replay

The proof is finite and self-contained. Base-four digits give a bijection of integers 0,...,255 with H(4,4). The ordered author list contains 66 distinct integers in that range. For each of these words, independently generate its 13-element ball (itself and each of the 4*3 distinct one-coordinate replacements). Accumulate unit counts at the 256 possible centers. This is equivalent to counting codewords in a ball centered at each vertex by symmetry of Hamming distance, but uses an additive incidence enumeration instead of the author's pairwise distance loop or A35's mask-based decoding. [Independent exact Python](../sims/review_agent14.py), blob e05d13b03c09cdcd04f811b519db14bc9c918822, asserts size, distinctness, range, ball sizes, maximum occupancy, total incidence and exact consistency with the printed masks.

Actual output:

    PASS: 66 distinct words, 858 ball incidences, maximum occupancy 4 histogram [(0, 2), (1, 10), (2, 22), (3, 84), (4, 138)]

All 256 vertices are included, and sum of occupancies 858=66*13. Thus the original bound 4^3=64 is violated. No assertion about optimality of the discovered packing is necessary.

I independently recreated the exact Lean file, checked its Git blob hash equals 875157ea5f1589021cd7e9f867b1adb339f0d2f2, and replayed the source with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). The four declarations all pass; axiom reports:

    'certificate_size' does not depend on any axioms
    'certificate_nodup' does not depend on any axioms
    'certificate_range' does not depend on any axioms
    'certificate_all' does not depend on any axioms

The theorem over Fin 256 quantifies all centers; dist compares the four base-four digit coordinates, and ballCount uses list filtering for distance <=1. The range and Nodup obligations ensure the intended simple code and prevent any repeated encodings; the finite Lean theorem matches the original problem without a hidden condition. The author Python enumeration also matches the proof.

## Companion endpoint argument

The author proof's q>=2n-1 upper bound is sound. For nonnegative integral f and g=Af with f+g<=n, sum g(g+f)<=n sum g gives <f,(A^2+A)f><=nrS, where r=n(q-1), S=sum f. Tensor decomposition of coordinate constants and their orthogonal complements gives eigenvalues qi-n. For q>=2n-1, all nonconstant eigenvalues of A^2+A are >=n(n-1): at i=0 the value is exactly n(n-1), and at i>=1 the adjacency eigenvalue is >=n-1. Writing f=rho*1+F and using sum f^2>=S gives rho<=1/q. Modular-sum code attains the upper bound. In particular the inequality is valid for multiplicities, not merely simple sets.

I also independently checked A35's endpoint optimizer characterization (not a new original count). At equality all inequalities are equalities: f is 0/1 and g takes 0 or n-f pointwise. At q=2n-1, F has at most one constant coordinate in each tensor component; summing over any two varying coordinates kills F and gives exactly q words per two-dimensional face. An empty line would have sum g along it equal to (n-1)q, since each adjacent two-dimensional face contributes its q words exactly once outside the empty line. But g is 0 or n along an empty line, requiring divisibility by n; (n-1)(2n-1) is 1 modulo n, contradiction. For q>2n-1 the only equality level is i=0, so each line has mass 1 directly. At the endpoint all lines nonempty and total S=q^(n-1), hence every line has exactly one word. Thus every optimizer is simple distance-two MDS at and above the improved endpoint. The exact H(4,4) optimum and other q/n boundary questions are not settled by this review.

## Dated priority and gate decision

On 4 December 2026 I independently searched the exact conjecture language, author names, multifold packing/MDS/counterexample, H(4,4), 4-fold and 66-word formulations, the article DOI and follow-up papers. The original preprint and journal metadata, the related 2019 ISIT paper, 2022 shortened-perfect-like codes, and 2024 multifold perfect codes surfaced. No earlier explicit disproof was found; the 2019 short paper gives only a general interval, and the 2022 paper addresses different length congruences. Full journal and exhaustive citation audit remain inaccessible. Scoped external priority favorable as of this date; not a claim of exhaustive novelty or external peer review.

A35 and B14 independently ACCEPT the exact original proof, source fidelity, exhaustive computation and scoped novelty. The original is eligible for one internally verified negative solution, subject to the live ledger not already counting it. No count for companion endpoint or finite bounds.
