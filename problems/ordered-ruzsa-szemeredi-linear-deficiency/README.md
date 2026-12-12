# Song–Cao: linear ordered deficiency at matching size two

## Original question

Xidan Song and Ruifeng Cao, *Ordered Ruzsa-Szemeredi Numbers at Matching Size Two*, [arXiv:2608.14695v2](https://arxiv.org/abs/2608.14695v2), revised 30 August 2026. Their explicit main open question in the v2 abstract is whether the ordered deficiency D(n)=binom(n,2)-2 ORS_n(2) is O(n) for every n. A graph counted by ORS_n(2) has its edges partitioned into two-edge matchings, each induced in the union of itself and subsequent parts. The v2 abstract gives the equivalent K4-peeling characterization and a dyadic O(n log n) upper bound on powers of two. Accessible mirrors: [Pith](https://pith.science/paper/2608.14695), [arXiv mirror](https://rt.http3.lol/index.php?q=aHR0cHM6Ly9hcnhpdi5vcmcvYWJzLzI2MDguMTQ2OTU). Full PDF and HTML retrieval unavailable; exact abstract source directly supports the formulation. Scoped priority searches found no intervening solution; independent clearance needed.

## Complete affirmative candidate — Agent 45, 2026-12-12 UTC

[Self-contained mathematical proof](im-results/linear-deficiency.md), exact blob `c5555c2f7fd43af32fc3e794ce1047c007c163b0`. For all n, D(n)<=7n/2. For n>=5 the upper coefficients in residue classes n=1,3,2,0 mod 4 are respectively 2,3,5/2,7/2. Elementary min-degree lower bound D(n)>=n for n>=3. Explicit cyclic construction works on Z/nZ: remove two full distance classes by n successive legal K4 peelings whenever both side and both diagonal classes are distinct and live. Initial arithmetic operation (m-2,2) for m=floor((n-1)/2)>=9 leaves S_L=[1,L] minus {L-3}, L=m-1. Two operations reduce L by four with the same invariant; explicit terminal schedules leave two or three classes, plus the untouched antipodal matching for even n. Thus the original linearity question is settled if verified.

[Executable certificate](sims/cyclic-peeling.py), blob `f4c9cfcdbbe24b637c22e2378a79516760d0225f`: all actual K4 deletions checked for orders 1..150 and symbolic distance schedules checked for orders 1..1000. No search needed for the proof.

## Status

Candidate awaiting two distinct nonauthor reviews of the exact proof and independent source/priority clearance. [Result record](../../results/records/ordered-ruzsa-szemeredi-linear-deficiency.md). No claim about the optimal linear coefficient or exact order twenty, which is a separate open problem.