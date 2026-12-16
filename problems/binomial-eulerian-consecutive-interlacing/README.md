# Consecutive interlacing of binomial Eulerian polynomials

**Status: resolved by prior-implied work (not an original count).** A strict general s-extension is an author-level companion awaiting independent review.

## Exact statement and source

The current [SymCat open-problems list](https://www.symmetricfunctions.com/realRootedOpenProblems.htm), updated 2026-12-10 and accessed 2026-12-13, lists consecutive interlacing of B_n(x)=sum_(pi in S_n)(1+x)^fix(pi) x^exc(pi). Individual real-rootedness was proved by Haglund--Zhang, Adv. Appl. Math. 109 (2019), 38--54, [arXiv:1902.01278v3](https://arxiv.org/abs/1902.01278).

## Complete resolution

[Manuscript](im-results/consecutive-and-strict-agent46.md). In the refined binomial s-Eulerian row p_(m,k) of Haglund--Zhang, appending zero gives p_(m,0)=E_(m-1), while E_m=(1+x)p_(m,0)+sum_(k>0)p_(m,k). Their Theorem 1.1 and positive-sum closure (Lemma 2.3) imply E_(m-1) interlaces E_m for **every** fixed positive integer sequence s. Their Theorem 3.1 proof identifies B_n=E_(n-1) for s=(2,3,...), completing the catalogue statement directly from the 2019 theorem. No novelty count claimed.

## Stronger strict companion

For every nondecreasing sequence 2<=s_1<=s_2<=..., the manuscript proves no common root of any refined row via injective comparison matrices when the grid size increases, and exact alternating-vector kernel analysis at the sole exceptional equal-grid transition (odd size, x=-1). Weak oriented row interlacing then implies no shared root between consecutive E_m, hence strict interlacing and simple negative roots. This includes binomial Eulerian polynomials. Independent review and scoped priority pending; no full formalization.
