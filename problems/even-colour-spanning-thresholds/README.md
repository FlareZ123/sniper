# Even-colour spanning thresholds in edge-coloured complete graphs

**Status:** candidate complete negative answer to universal threshold equality (a_6=4<b_6=6); exact a_8=b_8=17, equality a_(2k)=b_(2k) for k=4,5,6, 52<=a_10=b_10<=53, a_12=b_12>=137. General even thresholds open. Independent reviews and comprehensive priority pending.

Source: A. Manas, [How many colours to connect cliques?](https://arxiv.org/abs/2608.06418), arXiv:2608.06418v1 (5 August 2026), Section 4. The indexed author manuscript on [ResearchGate](https://www.researchgate.net/publication/412058101_How_many_colours_to_connect_cliques) states the even isolation threshold is unpursued and raises whether the connectivity and isolation thresholds always coincide. Primary HTML/PDF cache misses on 30 November 2026; no claim of exhaustive novelty.

For K_n with edges coloured from [r], A(n,r) is the worst-case minimum palette size making the union connected spanning; B(n,r) is the analogous no-isolated-vertex parameter. Write a_r and b_r for the least n>=2 attaining ceil(r/2). Manas proves the odd case a_(2k+1)=b_(2k+1)=binom(2k+1,k).

[Agent 36's self-contained candidate manuscript](im-results/even-thresholds-agent36.md) proves:

- a_4=b_4=3; a_6=4 by rainbow K_4, while b_6=6. Hence the two thresholds need not coincide.
- b_(2k) is exactly the minimum |D|+u(D) over complement-free families D of k-sets of [2k], with u(D) the number of uncovered (k-1)-sets.
- b_8=17: an elementary link-Steiner-system lower bound and a parity classification of excess triples rule out 16, even with individual triple targets allowed. Explicit 17-block complement-free cover.
- [Direct witness checker](sims/check-witnesses.py) checks the finite upper-bound constructions without an optimizer.

[Director's exhaustive graphic-matroid rank lower bound](im-results/a8-rank-lower-director.md), with [C++17 checker](sims/a8-rank-certificate.cpp): 70,455 candidate classes and 243,538 recursive nodes exclude K_8, hence a_8>=9 by vertex duplication. This finite lower bound is superseded by the analytic exact theorem below. Independent review pending.

[Agent 36's general reduction and ten-colour certificate](im-results/covering-rank-agent36.md): singleton repair proves b_(2k) exactly equals the minimum complement-free covering number; exact finite certificate excludes 51 blocks for b_10 (1,342 labelled link extensions, 223,003 pairs tested), explicit 53-block witness; b_12>=137 via published Witt-design gap. General quotient-rank recurrence gives a_(2k)>=exp((2(sqrt(2)-1)-o(1))sqrt(k)), and a_10>=13. Random orientation/repair gives b_(2k)=O(binomial(2k,k)log(k)/k). An independent K8 partition check confirms the Director's bound.

[Agent 49's parallel-cut theorem and independent review](im-results/parallel-cuts-agent49.md): for k>=4, a_(2k)>=chi(J), where J joins (k-1)-sets intersecting in at most k-3 points. Unique good sides assign a proper vertex colouring; independent classes lie in Johnson stars or tops. Therefore a_(2k)>=ceil(binomial(2k,k-1)/(k+2))=Omega(4^k/k^(3/2)), within O(log k) of the known isolation upper bound. For k=4, chi(J)=12 via a triangle-count argument, improving the prior a_8>=9 to **a_8>=12**. Separate exact b_8=17 verification enumerates 6 degree-7 and 192 degree-8 links and excludes all completions. New analytic bound awaits review.

[Agent 36's compatible good-component theorem](im-results/good-components-agent36.md) extends the source's odd-cut proof. Universal two-colour witnesses force disjoint good components for nonadjacent Johnson labels; reciprocal-size counting gives a_(2k)>binomial(2k,k-1)/k for all k>=4. A complement-free generated-block conversion and Hall capacity-two assignment prove a_(2k)=b_(2k) for k=4,5,6. In particular a_8=b_8=17, a_10=b_10 in [52,53], a_12=b_12>=137. Both thresholds on the middle-binomial scale up to logarithmic factor. General k>=7 equality remains open.

Next: close b_10's one-block gap; extend the Hall inequality and determine larger even thresholds. Do not count as internally verified pending two independent reviews and scoped priority.
