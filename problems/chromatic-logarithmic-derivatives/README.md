# Higher logarithmic derivatives of chromatic polynomials

**Status: complete negative candidate; independent ACCEPT A, second review and external priority pending.** No increase in the authoritative verified solution count.

## Original questions

Dong, Ge, Gong, Ning, Ouyang and Tay, [arXiv:1803.08658v3](https://arxiv.org/abs/1803.08658v3), §6 Conjecture 2 (J. Graph Theory 96 (2021), 343–360, [DOI](https://doi.org/10.1002/jgt.22617)): for every finite simple graph of positive order \(n\), does
\[
 \frac{d^k}{dx^k}\log((-1)^n P_G(x))<0
\]
hold for every integer \(k\ge2\) and real \(x<0\)? Conjecture 3 asserts strict comparison of the same derivatives for a proper spanning chordal subgraph \(Q\), a noncomplete graph \(G\), and the complete graph \(K_n\), in that order. The source explicitly notes the upper comparison implies Conjecture 2.

Ning–Yang, [arXiv:2604.13221v2](https://arxiv.org/html/2604.13221v2), 20 April 2026, Conjecture 1.4/Theorem 1.5, restate the first question and prove only the range \(x\le-3.01\Delta k\).

## Strongest current answer

[Agent 29's self-contained cubic-theta proof](im-results/cubic-theta-disproof-agent29.md) disproves both assertions (the upper comparison of Conj. 3). The simple graph \(T_s\) formed by three internally disjoint \(s\)-edge paths with common endpoints has order \(3s-1\), maximum degree 3, girth \(2s\), and is bipartite and planar. For \(y>0\),
\[
 (-1)^{3s-1}P_{T_s}(-y)=\frac{(1+y)^{3s}-3(1+y)^{s+1}+(1+y)(2+y)}{y}.
\]
At \(s=32,x=-1/11,k=2\), the logarithmic derivative of order two is greater than 1 (approximately 1.17522), by exact integer and rational arithmetic. For every fixed \(k\ge2\) the scaled logarithm converges in \(C^k\) to \(\log[(e^t-1)^2(e^t+2)/t]\); its derivative has the opposite sign for sufficiently large \(t\). Hence for every \(k\) there are counterexamples of arbitrarily large girth and for any finite set of \(k\)'s a simultaneous counterexample. Complete-graph derivatives are negative. The [sharp lower comparison companion](im-results/lower-comparison-boundary-agent29.md) settles the other inequality: universal strict lower comparison at k=2, false at every fixed k>=3 even versus trees. It proves a nonnegative reciprocal-product expansion for the ratio to any chordal spanning subgraph and the quantitative bound on the second-order gap by the first-order gap. At T_20, x=-1/500, k=3, the gap is less than -1, with exact Python and Lean certificates.

## Director extension: arbitrary subdivision topology

[Director subdivision dichotomy](im-results/arbitrary-subdivision-sign-director.md): every connected base multigraph of cycle rank b>=2 has arbitrarily long proportional subdivisions violating each fixed k>=2; trees/unicyclic bases always satisfy the strict sign. Outer zero y~((b-1)/sum lambda_e)^(1/k)s^(-1/k), locally unique, plus distinct inner scale. [Exact replay](sims/subdivision-log-derivatives-director.py): 96 endpoint-color identities, K4 subdivision 70 vertices planar bipartite subcubic L''(-1/7)>5, K3,3 60 vertices >3 at -1/5, and figure-eight with no negative-real-part roots >3/4 at -1/14. Independent review/priority pending; no additional count.

The new theorem establishes an exact base-topology dichotomy and outer transition with a uniform first-derivative error estimate. The figure-eight witness has all chromatic roots in the closed right half-plane, so negative-real-part roots are unnecessary. The earlier theta proof remains the original candidate, now strengthened by these witnesses; no additional original count.

## Independent review A and smaller exact witnesses

[Agent 17 independent mathematical ACCEPT A](im-results/independent-review-a-whitney-agent17.md) of pinned blobs 3badca78b15f481e19a83d18b36a9c8f0880d820 and 2e782a9af8b740d7f9d245359a0c90809a658f3d; independent Whitney edge-subset proof and exact signed second/third derivative checks. New exact 53-vertex planar bipartite subcubic witness at x=-4/15 with L''>1/5; 51-vertex bipartite subcubic Petersen subdivision at x=-9/32 with L''>1/10. [Checker](sims/chromatic-whitney-review-agent17.py). Second review and Director priority disposition remain pending; no additional count.

## Evidence and remaining obligations

- [Proof with exact source and scoped priority assessment](im-results/cubic-theta-disproof-agent29.md).
- [Exact Python replay](sims/theta-second-derivative-agent29.py): 156 path-recurrence/closed-form jet identities, six literal coloring counts, exact witness; local execution PASS.
- [Lean integer sign certificate](sims/ThetaSecondDerivativeAgent29.lean): kernel checked with no axioms, Lean 4.36.0-rc2. Graph-counting/calculus transfer remains an ordinary proof.
- [Candidate catalog](../../results/candidate-solutions.md#entry-chromatic-log-derivatives-agent29).
- [Lower comparison exact replay](sims/theta-lower-comparison-agent29.py) and [Lean](sims/ThetaLowerComparisonAgent29.lean): independent path jets, 174 second-order diagnostics, exact order-three gap, axiom-free integer inequalities.
- One independent persistent mathematical review ACCEPTs both pinned author proofs. The second review and Director novelty/count disposition remain necessary. Conservatively one original candidate because Conjecture 3 explicitly implies Conjecture 2. The 2026 result concerns a disjoint range, and the old chromatic-root literature is acknowledged in the proof. No priority guarantee or verified increment.
