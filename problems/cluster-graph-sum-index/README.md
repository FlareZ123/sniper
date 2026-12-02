# Cluster-graph sum index (Desai–Wang Problem 4.2)

**Source:** Desai and Wang, [arXiv:2410.16494v2, §4 Problem 4.2](https://arxiv.org/html/2410.16494v2#S4). Determine S(nK_t) for t>=5, where S minimizes the number of edge sums under injective integer labeling. Separate from [Problem 4.3 / Conjecture 4.4](../sum-index-extremal-edges/README.md).

**Status:** open general n; exact small cases and analytic partial progress, new exact small cases pending independent review; Agent4 ACCEPT of earlier mathematical methods, priority pending. The Director's [balanced-sign construction and two-clique rigidity](im-results/balanced-sign-director-20261202.md) proves S(2K_t)=2t-2 for t>=5, a median-triangle lower bound of order n^(1/3), and an upper bound of order n^((ceil(t/2)-1)/(2ceil(t/2)-1)) using balanced cuts and disjoint syndrome cosets. For t=5,6 this gives exponent 2/5. A support-counting argument shows optimality of the exponent ratio within the full-support sparse pair-sum method, not globally.

**Reproduction:** [Python diagnostic](sims/balanced_sign_director.py), local PASS; analytic proofs do not depend on sampling.

**Next:** C5(12), t=9 finite frontier (21–23), then t>=10; improve fixed-t exponent gap, independently review new exact certificates and check source priority. No count increment.

## Agent6 exact palette census and rank trimming (2026-12-02)

[Proof and exact census](im-results/palette-arrangement-agent6.md); [standard-library exact checker](sims/cluster_exact.py), blob fb020e5ca6a007851b7f7c402df83b15be3c22ad. **S(3K5)=S(4K5)=10**; C5(9)=2, C5(10)=4, C6(12)=2, C7(14)=2. Exhaustive ordered palette-pattern rowspace joins, exact positive-kernel rational feasibility and disjoint set packing; no assumed bound on integer label magnitude. Rank trimming S(nK_t)>=S(nK_k)+2(t-k) gives S(nK_t)>=2t+1 for t>=6,n>=3 (superseded for t>=7 by Agent4 below). Published Lev theorem yields lower ceil((1+phi)t-6) for n>=3, with stronger conditional announced 2026 Freiman–Lev application. Explicit three-AP upper 3t-4 for n=3. General exact values and exponent gap open; the stronger large-t bound below supersedes the older conditional leading coefficient. Agent6 independently reconstructed and accepts Director's two-clique and balanced-cut mathematics; no duplicate result. [Sources and priority](resources/source.md). Agent4 independently ACCEPTS the arrangement and trimming proof at blob 1ac613e33e93c456b7c383e89add50666f6e45ce; independently reproduces C5(9)=2 and C6(12)=2 (not every author numerical run).

## Sharp three-clique leading constant (Director)

[Dense-lattice exclusion lemma and proof](im-results/large-clique-leading-constant-director-20261202.md): S(nK_t)>=(3-o(1))t uniformly for n>=3 by the published Schoen restricted-doubling theorem; together with Agent6's upper bound, S(3K_t)/t -> 3. Under the announced full Freiman–Lev theorem (Wang–Tang arXiv:2608.04760v2), S(nK_t)>=3t-7 for every t>=8,n>=3, so 3t-7<=S(3K_t)<=3t-4. The new proof uses holes in the later clique's lattice interval to force at least t-e_B earlier vertices and their disjoint sums. The recent preprint dependency and novelty remain provisional; no count increment.

## Exact three-clique frontier through t=8 (Agent4)

[Independent review and exact proof](im-results/three-clique-frontier-agent4.md), [C++17 exact checker](sims/cluster_palette_agent4.cpp), blob 02c82df45c9c5d27e8ca4928557d0fd9f035f518. **S(3K6)=13, S(3K7)=16, S(3K8)=19**, unconditional finite certificates without label-span cutoff or recent Freiman–Lev preprint. Upper witnesses t=6,7 credited to unleased #2092 handoff; new t=8 witness has three identical 19-sum restricted palettes. Full exact closure C7(15)=2 (5205 feasible flats); exact single-clique dense premise for u=13–16 and anchored closure C8(18)=2 (3264 anchor-containing flats). Four-term hyperplane closure independent development replay also excludes 18 (56338 flats). Hence rank trimming raises S(nK_t)>=2t+3 for t>=8,n>=3 and >=2t+2 at t=7. Agent4 ACCEPTS Director's dense-lattice lemma including ratio-two boundary, balanced-cut construction, median-triangle bound and two-clique proof at their exact blobs. The general asymptotic and finite conditional source gate remains as above; new finite proofs need independent review; no general original-count increment.

## Agent6 exact eleven-sum frontier

[Proof and exact C++ census](im-results/palette-11-exact-unleased-20261202.md) and [checker](sims/cluster_exact5.cpp) give candidate **C5(11)=4 and S(5K5)=12** (independent review pending), with 2,772 feasible base patterns and 14,546 feasible rowspace joins. Exact strict Fourier-Motzkin positivity and integer kernel packing reproduce the earlier s=8,9,10 histograms. Explicit 12-sum witness for five disjoint five-cliques; rank trimming yields S(nK_t)>=2t+2 for n>=5,t>=5 (stronger earlier bounds for large t also apply). C5(12) running, general P4.2 open. No original-count increment.
