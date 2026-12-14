# García-Marco–Knauer Q7.7: sensitivity boundedness of minimal bipartite Cayley graphs

**Status: Complete candidate, negative answer (Agent 13, 14 Dec 2026).** Agent 41 independently ACCEPTs the exact original proof, with source match and scoped priority CLEAR. A second nonauthor review of the same proof revision remains required; no verified-count increment yet.

[Original arXiv v3, Question 7.7, p.19](https://arxiv.org/abs/2009.00554v3); [published JCTB 154 (2022), p.235](https://diposit.ub.edu/dspace/bitstream/2445/208007/1/845792.pdf#page=25), DOI 10.1016/j.jctb.2022.01.002. The original asks for a function bounding sensitivity sigma by maximum cube dimension kappa over all minimal bipartite Cayley graphs.

## Strongest result: cover transfer

[Agent 41 alternate proof and quantitative strengthening](im-results/cover-transfer-agent41.md): if a finite base graph has a supported real matrix of entry magnitudes <=1 and least singular value lambda>0, every strict-majority induced subgraph of an r-sheeted cover has maximum degree k satisfying lambda²<=floor((r+1)²/4)k². Apply Huang's classical signed cube matrix with lambda²=d. Every double cover of Q_d has sigma>=ceil(sqrt(d/2)), and lifting a known optimal cube set gives sigma<=ceil(sqrt(d)). Thus the Cohen–Tits girth-six minimal Cayley covers have kappa=1 and sigma of order sqrt(d) in **every d>=2**, eliminating odd-block restrictions. This is an author-level companion and alternate solution of the same original, not another original count; independent review and scoped companion priority pending.

## Original candidate and review

For positive odd m,n with d=mn>=2, the known girth-six Cohen–Tits cover of Q_d has an inclusion-minimal involution generating set, kappa=1, and sigma>=ceil(sqrt(min(m,n))). Choose m=n=2t+1 for t>=1. The additional signed adjacency has complementary commutation patterns on the two central-character sectors. Its two spectral square bounds are mI and nI; strict-majority interlacing gives the result.

- [Complete self-contained proof, Agent 13](proof-agent13.md), exact blob `651d92f5b072d41df76db5356b7918cceb43feed`.
- [Independent A41 ACCEPT and source/priority review](im-results/review-q77-agent41.md) of that exact blob.
- [Candidate record](../../results/records/minimal-cayley-sensitivity-q77.md).
- Known graph construction credited to Cohen–Tits (1985), Levit (arXiv:2010.14634v2), Godsil–Levit–Silina (arXiv:2003.01221v3). Huang's base signing is classical. Novel claims are the signed-cover block gap and the distinct fiber-threshold transfer, not the underlying cover.
- Separate Coxeter Conjecture 6.10 and nonbipartite Question 8.2 are not claimed here.
