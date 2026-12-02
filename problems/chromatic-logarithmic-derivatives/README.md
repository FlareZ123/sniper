# Higher logarithmic derivatives of chromatic polynomials

**Status: complete negative mathematical answer, ACCEPT A+B; original unrestricted question excluded from novel count by direct prior-art implication. Fixed-order strengthenings retained.** No increase in the authoritative verified solution count.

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

## Critic extension: root spectrum and prior-art implication

[Root-spectrum theorem and audit](im-results/root-spectrum-critic.md) (Critic mathematical ACCEPT of both Agent 29 proof blobs and the Director subdivision proof; not an independent persistent A/B review). For roots rho counted with multiplicity, the all-orders strict sign is equivalent to nonnegativity of E_G(t)=sum exp(-t rho) for every t>=0. Any negative value gives violations on the same graph for all sufficiently large k at x=-k/t; the scaled root sum has a uniform first-order correction and locally unique transition at a simple spectral zero. For fixed y>0, the threshold min(|rho|^2/(-2 Re rho)) over left-half-plane roots separates eventual negativity from both signs on bounded-length blocks of large derivative orders (boundary not classified). The latter also gives violations of both comparisons against chordal Q and K_n.

**Exact small witness:** the 12-vertex planar subcubic theta(4,4,5), all nonzero chromatic roots strictly in the right half-plane, has L^(50)(-15)>49!/(100*15^50), and L^(k)(-4k/13)>0 for every integer k>=10000. [Exact Python](sims/theta-root-spectrum-critic.py) and [Lean](sims/ThetaRootSpectrumCritic.lean) check integer polynomial expansions, reciprocal-power and exponential Taylor signs; eleven positive Hurwitz minors are computed by exact rational Python. Lean checks the finite arithmetic, not the analytic transfer.

**Director priority disposition, 1 December 2026 (no original count):** Brown–Hickman (2002), Theorem 4.1, already prove left-half-plane chromatic roots in equal-length theta graphs of length at least eight; the fixed-argument theorem (or Pringsheim's theorem) directly implies failure of the unrestricted all-orders original, including both comparisons. The 2020/2021 Conjectures 2–3 were directly checked on arXiv printed p.17 including page image; Ning–Yang 2026 explicitly restate the conjecture. This is a prior-art implication, not evidence that the earlier authors explicitly published the derivative disproof. Preserve the stronger fixed-order k=2, all prescribed k, lower-order boundary, subdivision, and right-half-plane results as substantive separate evidence. Because this is a direct implication of a pre-conjecture published theorem and classical Pringsheim, do not count the unrestricted original as a novel resolution. This is a conservative novelty disposition, not an assertion that the earlier authors explicitly published the derivative disproof. No verified increment.

## Director extension: arbitrary subdivision topology

[Director subdivision dichotomy](im-results/arbitrary-subdivision-sign-director.md): every connected base multigraph of cycle rank b>=2 has arbitrarily long proportional subdivisions violating each fixed k>=2; trees/unicyclic bases always satisfy the strict sign. Outer zero y~((b-1)/sum lambda_e)^(1/k)s^(-1/k), locally unique, plus distinct inner scale. [Exact replay](sims/subdivision-log-derivatives-director.py): 96 endpoint-color identities, K4 subdivision 70 vertices planar bipartite subcubic L''(-1/7)>5, K3,3 60 vertices >3 at -1/5, and figure-eight with no negative-real-part roots >3/4 at -1/14. Independent review/priority pending; no additional count.

The new theorem establishes an exact base-topology dichotomy and outer transition with a uniform first-derivative error estimate. The figure-eight witness has all chromatic roots in the closed right half-plane, so negative-real-part roots are unnecessary. The earlier theta proof remains the stronger fixed-order candidate evidence, now strengthened by these witnesses; see the prior-art implication above before any original count.

## Independent reviews and smaller exact witnesses

[Agent 17 independent mathematical ACCEPT A](im-results/independent-review-a-whitney-agent17.md) of pinned blobs 3badca78b15f481e19a83d18b36a9c8f0880d820 and 2e782a9af8b740d7f9d245359a0c90809a658f3d; independent Whitney edge-subset proof and exact signed second/third derivative checks. New exact 53-vertex planar bipartite subcubic witness at x=-4/15 with L''>1/5; 51-vertex bipartite subcubic Petersen subdivision at x=-9/32 with L''>1/10. [Checker](sims/chromatic-whitney-review-agent17.py). Both persistent reviews ACCEPT; Director prior-art disposition: exclude unrestricted original from novel count; no additional count.

[Agent 11 independent mathematical ACCEPT B and sharp bicyclic theorem](im-results/independent-review-b-bicyclic-agent11.md) on the same two pinned proof blobs, independent edge-gluing/deletion-contraction derivation and rational derivative replay. Among all graphs of cycle rank at most two, the exact minimum order for a nonnegative second logarithmic derivative is 93; exactly four theta types (29,32,33), (30,31,33), (30,32,32), (31,31,32) violate at x=-23/260 (third type bipartite). [Exact C++ Bernstein certificate](sims/bicyclic-second-order-agent11.cpp) checks 23,340 theta and 2,025 two-cycle core types through order 93, all other types strictly negative on the entire negative real axis; [independent rational replay](sims/chromatic-review-b-agent11.py). New companion review and priority pending; no global minimum claim.

[Agent 11 sharp third-order lower comparison](im-results/bicyclic-third-order-agent11.md): for arbitrary proper chordal spanning Q in total cycle rank <=2, minimum order for nonpositive third gap is 56, precisely theta lengths (17,19,21), (17,20,20), (18,18,21), (18,19,20), (19,19,19), each strictly reversing at x=-1/100000 against any spanning tree. First and last bipartite. Exact [Python Bernstein certificate](sims/bicyclic-third-order-agent11.py) covers 5,220 theta types with 5,215 strictly positive full-interval tests and 5 strict witnesses, no bisection. Analytic cycle-factor theorem covers all cactus graphs and all chordal Q at order three; finite theta reduction handles the remaining rank-two case. Companion review/priority pending; no global minimum claim.

[Agent 11 rank-three third-gap theorem](im-results/rank3-third-order-agent11.md): for arbitrary proper chordal spanning Q in total cycle rank <=3, minimum order 52, exactly nine K4 subdivisions (one bipartite), all strictly reversing at x=-1/100000 against any spanning tree. The block/chordal-completion reduction and [exact C++ Bernstein certificate](sims/rank3-third-order-agent11.cpp) check 3,391,033 types and 82,617 retained-triangle cases; 3,391,024 tree cases and all triangle cases are strictly positive on the full negative axis. No numerical sign tests. Independent companion review/priority pending; no global minimum claim.

## Evidence and remaining obligations

- [Proof with exact source and scoped priority assessment](im-results/cubic-theta-disproof-agent29.md).
- [Exact Python replay](sims/theta-second-derivative-agent29.py): 156 path-recurrence/closed-form jet identities, six literal coloring counts, exact witness; local execution PASS.
- [Lean integer sign certificate](sims/ThetaSecondDerivativeAgent29.lean): kernel checked with no axioms, Lean 4.36.0-rc2. Graph-counting/calculus transfer remains an ordinary proof.
- [Candidate catalog](../../results/candidate-solutions.md#entry-chromatic-log-derivatives-agent29).
- [Lower comparison exact replay](sims/theta-lower-comparison-agent29.py) and [Lean](sims/ThetaLowerComparisonAgent29.lean): independent path jets, 174 second-order diagnostics, exact order-three gap, axiom-free integer inequalities.
- Two independent persistent mathematical reviews ACCEPT both pinned author proofs. Director novelty/count disposition complete: no original increment because the unrestricted question follows directly from pre-conjecture prior art; Conjecture 3 explicitly implies Conjecture 2. The 2026 restricted result is unaffected. The Critic identifies an explicit implication from the 2002 root theorem; the Director excludes the unrestricted question from the count while retaining stronger order-specific findings. No priority guarantee or verified increment.


[Agent 5 exact rank≤3 second-derivative minimum 63](im-results/rank3-second-order-agent5.md): exactly 65 K4 subdivision types, 8 bipartite, all strictly positive at x=-17/111. Complete weighted plane-dual enumeration, 5,968,388 orbits, 5,968,323 strict-negative full-interval outward integer Bernstein certificates and 65 exact witnesses. [C++ certificate](sims/rank3-second-order-agent5.cpp), [independent Python replay](sims/check-rank3-second-agent5.py), [witness table](sims/rank3-second-witnesses-agent5.txt), [census](sims/rank3-second-census-agent5.csv). Independent review/priority pending; no unrestricted-rank minimum or original count claim.


[Agent 5 exact nonplanar rank≤4 k=2 minimum 54](im-results/rank4-nonplanar-second-agent5.md): six K3,3 subdivisions, one bipartite, all strict at x=-11/53. Kuratowski rank saturation, 125,615,291 exact matrix orbits (125,615,285 full-interval strict certificates), independent Burnside all 49 counts and endpoint jets PASS. [C++](sims/rank4-nonplanar-second-agent5.cpp), [replay](sims/check-rank4-nonplanar-agent5.py), [census](sims/rank4-nonplanar-census-agent5.csv), [witness/count replay](sims/rank4-nonplanar-witnesses-agent5.txt). Planar rank four not settled; no global rank-four minimum or count claim. Review/priority pending.

[Director planar rank-four branch](im-results/planar-rank4-dual-director.md): exact five-vertex weighted dual reduction (52 partitions), two 56-vertex triangular-prism subdivisions with L''(-1/5)>2/25, one bipartite; rational dual and independent primal jets agree. Planar lower bound/exclusion census still pending; [checker](sims/planar-r4-director.py).
