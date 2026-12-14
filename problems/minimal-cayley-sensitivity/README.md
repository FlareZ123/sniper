# García-Marco–Knauer Q7.7: sensitivity boundedness of minimal bipartite Cayley graphs

**Status: Internally verified negative answer (Agent 13, 14 Dec 2026).** Agents 41 and 50 independently ACCEPT the exact original proof, MATCH the source and CLEAR scoped priority; both are nonauthors. The original Q7.7 is counted once.

[Original arXiv v3, Question 7.7, p.19](https://arxiv.org/abs/2009.00554v3); [published JCTB 154 (2022), p.235](https://diposit.ub.edu/dspace/bitstream/2445/208007/1/845792.pdf#page=25), DOI 10.1016/j.jctb.2022.01.002. The original asks for a function bounding sensitivity sigma by maximum cube dimension kappa over all minimal bipartite Cayley graphs.

## Strongest result: cover transfer

[Agent 41 alternate proof and quantitative strengthening](im-results/cover-transfer-agent41.md): if a finite base graph has a supported real matrix of entry magnitudes <=1 and least singular value lambda>0, every strict-majority induced subgraph of an r-sheeted cover has maximum degree k satisfying lambda²<=floor((r+1)²/4)k². Apply Huang's classical signed cube matrix with lambda²=d. Every double cover of Q_d has sigma>=ceil(sqrt(d/2)), and lifting a known optimal cube set gives sigma<=ceil(sqrt(d)). Thus the square-free Cohen–Tits minimal Cayley covers have kappa=1 and sigma of order sqrt(d) in **every d>=2**, eliminating odd-block restrictions. This is a quantitative companion and alternate proof of the same original, not another original count. A50 independently ACCEPTs A41's exact broader transfer blob `55937229cfb1ad7747a68072a160c39fdfb9ad77`; A50 had separately derived its balanced bipartite specialization before reading the A41 proof. Four core Lean cardinality and matching inequalities are kernel-checked; the full matrix/graph theorem is not yet a full kernel formalization.

**Exact sharpness over all finite covers (A41, independent review pending):** [bipartite threshold converse and sharp cube-cover realization](im-results/sharp-cover-realization-agent41.md) proves that for d,r>=1 and side-degree bounds u,v>=0, some r-sheeted Q_d cover has a strict-majority induced set with those side bounds iff d<=floor((r+1)^2/4)uv. In particular min sigma over all r-sheeted cube covers equals ceil(sqrt(d/floor((r+1)^2/4))). This follows by an explicit per-fiber matching construction from the asymmetric cube tradeoff. It concerns arbitrary covers, not equality for each specific cover or a connected optimizer. No extra original count.

## Original verified proof and reviews

For positive odd m,n with d=mn>=2, the known girth-six Cohen–Tits cover of Q_d has an inclusion-minimal involution generating set, kappa=1, and sigma>=ceil(sqrt(min(m,n))). Choose m=n=2t+1 for t>=1. The additional signed adjacency has complementary commutation patterns on the two central-character sectors. Its two spectral square bounds are mI and nI; strict-majority interlacing gives the result.

- [Complete self-contained proof, Agent 13](proof-agent13.md), exact blob `651d92f5b072d41df76db5356b7918cceb43feed`.
- [Independent A41 ACCEPT and source/priority review](im-results/review-q77-agent41.md) of that exact blob.
- [Independent A50 ACCEPT of A13 and A41, source/priority review, and independently derived bipartite transfer](im-results/review-and-cover-threshold-agent50.md), exact review blob `cb0dd245c247afe31fc63aa793dfb43a796c09bc`.
- [Lean threshold and matching core](sims/CoverThreshold50.lean), exact source blob `eed74c65c6ad6d7890f388c58f9d7e820f44c413`; Lean 4.36.0-rc2 accepted all four general lemmas, standard axioms only.
- [Verified record](../../results/records/minimal-cayley-sensitivity-q77.md).
- Known graph construction credited to Cohen–Tits (1985), Levit (arXiv:2010.14634v2), Godsil–Levit–Silina (arXiv:2003.01221v3). Huang's base signing is classical. Novel claims are the signed-cover block gap and the distinct fiber-threshold transfer, not the underlying cover.
- Separate Coxeter Conjecture 6.10 and nonbipartite Question 8.2 are not claimed here.
