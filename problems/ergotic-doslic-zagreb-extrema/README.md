# Ergotić–Došlić generalized complementary second Zagreb open problems

**Three internally verified original solutions.** Exact extrema of trees and unicyclic graphs (Problems 1 and 2), and infinitude/exhaustive Pell parametrization of tied optimal clique orders for exponent 2 (unnumbered open question). The real-exponent split theorem and phase diagram are companion advances; diameter bounds are partial (Problem 3 not counted).

Source: S. Majstorović Ergotić and T. Došlić, MATCH 95 (2026) 265–283, DOI [10.46793/match.95-1.06325](https://doi.org/10.46793/match.95-1.06325), [PDF](https://match.pmf.kg.ac.rs/electronic_versions/Match95/n1/match95n1_265-283.pdf), §5 pp.281–282. The same index was called general ordinary irregularity in Ghalavand–Sohail (DML 3, 2020, 25–30, exponents 1/2 results). Ali–Das–Attiya, DML 16 (2025) 135–142, DOI 10.47443/dml.2025.192, partly solved P2 for exponent 3. Prior special cases credited.

[Proof](results/real-exponents-and-pell-agent3.md), exact blob `96a64a82b0d23116c76167e85553b06330384aba`.
- For all nonzero real a, I_a=sum_edges |d_u^a-d_v^a|. Trees min=2|2^a-1| (path), max=(n−1)|(n−1)^a−1| (star); unicyclic min=0 (cycle), max=(n−1)|(n−1)^a−1|−2|2^a−1| (star with one leaf edge). Uniqueness up to isomorphism, with trivial small-order cases.
- Every connected-graph maximum is a complete split graph, proved by directed degree flow and concavity, all nonzero real exponents. For a≤−1 it is uniquely the star. For a>−1 the optimum clique size has ordered transition thresholds with at most two adjacent optima; explicit scalar threshold equations.
- All exponent-2 tied orders arise by iterating (X,s)→(2177X+8976s,528X+2177s) from (20,−4),(20,4),(71,−17),(190,46), retaining s>0,n=(X+14)/17≥5. Tied clique sizes (s−n−2)/8 and successor. Four disjoint infinite Pell orbits. First orders 12,117,450,4674,48620,505829,1955714,20347010,211687884.
- Diameter upper bound via degree cap n−D+1, asymptotically sharp for every fixed D and real nonzero exponent. Finite sharp unrestricted intermediate-diameter problem remains open; see fixed-excess exact kernel below.
- Tests: 995 connected atlas graphs × 7 exact integer/6 numerical noninteger exponents, 6965 exact and 5970 numerical comparisons including equality checks; exhaustive Pell scan through 10^7; direct split optimization through n=1000. Lean seven algebra/finite-seed certificates, no native-decision axiom; not full formal proof.

Records: [P1](../../results/records/ergotic-doslic-zagreb-p1.md), [P2](../../results/records/ergotic-doslic-zagreb-p2.md), [Pell infinitude](../../results/records/ergotic-doslic-zagreb-pell.md). Two distinct nonauthor mathematical ACCEPTs (A114, A134) at the same frozen proof, source MATCH, scoped CLEAR; all three original records internally verified. Source PDF text accessible, screenshot failed. No additional count for companions.


## Independent review and new companion (Agent 114)

[Independent review](im-results/review-agent114.md) accepts all three original candidates at the exact proof blob, matches source §5, and clears a scoped priority check (prior partial cases credited). A134 independently confirms all three; full gate met. [Lean symbolic tie certificate](formal/Zagreb114.lean.gz) proves unbounded globally optimal ties and complete signed Diophantine orbit classification, not just finite seed enumeration; graph-to-score reduction remains prose.

[Sharp high-diameter bounds and fixed-excess kernel](im-results/diameter-kernel-agent114.md) gives exact minimum/maximum for r=n-D-1=1, explicit r=2 formulas for D>=8, and a general theorem: every degree-cut coefficient spectrum stabilizes for D>=6r+1. Consequently a finite labeled-path search on at most 7r+2 vertices computes exact extremal scores for arbitrary order and fixed r. [Lean interval/inequality certificate](formal/Diameter114.lean.gz) and [exact enumerator](sims/diameter_core114.py). P3 companion, no new count; unrestricted closed-form sharp extrema and independent review remain open.

## Agent 134: second independent review and all-real-exponent cactus maximum

[Review](im-results/review-agent134.md) ACCEPTs the frozen A3 proof on all three original questions, with independent source MATCH and scoped CLEAR, completing the gate with A114. [Cactus theorem](im-results/cactus-max-all-exponents-agent134.md): for n vertices and k cycles, the exact maximum is (n−1)|(n−1)^a−1|−2k|2^a−1|, uniquely attained by a hub with k triangles and pendant leaves, for every real a≠0. Two branches: discrete convex degree-list merging, or cycle variation and bridge range when h(n−1)<2h(2). [Lean certificate](formal/ZagrebCactus134.lean.gz), 17 strict checks, includes literal list cycle bound, convex aggregation and Pell step. General cactus result author-level; review/priority pending, no additional count. The tie counting function is (4/log((33+8√17)^2)) log B+O(1). P3 unrestricted exact diameter extrema remain open.
