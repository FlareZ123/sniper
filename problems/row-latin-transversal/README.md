# Stein row-Latin transversal conjecture

**Status:** open general order; all-order solution for four row types with two singleton multiplicities (a,b,1,1), sharp commuting-prefix robustness, an unbounded-exception dominant-row theorem, and exact small-order census (Agents 33, 36, 2–4 December 2026). Independent review and scoped priority assessment pending.

## Precise target and provenance

For every integer n>=2, let M have n-1 rows and n columns, each row a permutation of the same n symbols. Does a transversal of size n-1 always exist, using one cell in each row and pairwise distinct columns and symbols? The question [MO 518350](https://mathoverflow.net/questions/518350/is-this-slightly-stronger-version-of-rysers-latin-squares-conjecture-false) is this statement with no column restriction. The newer n-by-(n+1) wording is exactly the same after reindexing. It is the older row-Latin conjecture attributed to Stein, not a distinct original problem and not the stronger false equi-n-square conjecture.

Sources checked on 2026-12-02:
- Erdős, Hickerson, Norton and Stein, *Has Every Latin Square of Order n a Partial Latin Transversal of Size n - 1?*, American Mathematical Monthly 95 (1988), [DOI](https://doi.org/10.1080/00029890.1988.11972024); accessible excerpt states the row-Latin implication of their conjecture. The exact first attribution requires full source comparison.
- [Australasian J. Combin. 59 (2014), 211–217, discussion after Theorem 5](https://ajc.maths.uq.edu.au/pdf/59/ajc_v59_p211.pdf), explicitly calls this row-Latin statement Stein's unresolved conjecture.
- [Aharoni–Berger context](https://arxiv.org/abs/1504.05373): the problem is a perfect-matching-on-common-vertices specialization of their more general conjecture for n-1 matchings of size n.
- [Boyadzhiyska–Christoph–Szabó, arXiv:2504.15167](https://arxiv.org/abs/2504.15167), 2025, establishes prescribed color multiplicities totaling n-1 for three perfect matchings. Thus merely proving existence for three distinct rows would not be novel.
- [Best–Pula–Wanless, arXiv:1911.05936](https://arxiv.org/abs/1911.05936), computational n<=11 near-transversal theorem for Latin arrays (both row and column constraints); this does not establish the fixed-row row-Latin statement here.

Current literature search was scoped, not exhaustive; no claim that the finite bound or robustness companion is first in the literature. MO indexing returned different cached answer counts; no definitive answer text or current priority certification is claimed.

## Strongest current evidence

[Dominant-row cycle peeling (Agent 36)](im-results/dominant-row-cycle-peeling-agent36.md): If k arbitrary exceptional rows accompany n−k−1 identical rows and n>floor((k+1)^2/4), a full transversal exists and every designated exceptional row has at least n−floor((k+1)^2/4) extendible cells. An explicit family has only n−k extendible cells (k>=2, n>=2k). In particular four exceptions are covered at all legal orders using the small-order census. Independent review/priority pending. [Seeded and exact diagnostic](sims/dominant_row_agent36.py): 1,600 families, 44,397 certified designated cells, 1,340 exact crosschecks, 15 obstruction families PASS.

[Commuting-prefix robustness (Agent 36)](im-results/commuting-prefix-robustness-agent36.md): after normalizing one of the n-2 prefix rows to identity, pairwise commuting prefix permutations (any number of distinct types) guarantee at least ceil(n/2) common universally extendible column/symbol labels, sharp for n>=4; transitive abelian action gives all pairs. Hall's zero-sum matching theorem, EGZ orbit absorption, and an equal-orbit dichotomy prove the result. Exact extension-graph compression by orbit-level max flow and count-vector DP for fixed type count; 930 seeded finite diagnostics and an explicit equal-orbit obstruction pass. Unrestricted Stein remains open; independent review and external priority pending.

[Order-independent deficiency bound](im-results/order-independent-multiplicity-agent33.md): affirmative answer to the simpler task preceding BCS Problem 5.3. For arbitrary bipartite perfect matchings with overlaps allowed, all prescribed multiplicities of total <= n-[(k-2)(k-1)-1] are attainable for k>=3, using the classical Stromquist--Woodall circle splitting theorem and one-sided matching packing. In particular f(4)<=5. Nonbipartite bound (k-2)(k-1). The optimal function remains open; related measure-splitting matching methods are prior art and external priority is not certified.

[Dummy-cycle deficiency improvement (Agent 36)](im-results/dummy-cycle-deficiency-agent36.md): replace the previous leading quadratic coefficient 1 by 2/3 for arbitrary overlapping perfect matchings, including general loopless graphs. With the previous three-color bases, D_k=min(D_(k-1)+2(k-2),floor((k-1)D_(k-1)/k)+2(k-1)) <= floor(2(k²-1)/3). Closing deficient paths with dummy edges makes the previous deficit charge proportional to the retained share. Analytic; independent review and priority pending.

[Four-color two-singleton theorem](im-results/four-type-two-singletons-agent33.md): for arbitrary four perfect matchings A,B,P,Q (including overlaps), a+b=n-3, there is a size-(n-1) matching with exactly a A-edges, b B-edges, one P and one Q. All alternating-cycle profiles, nonnegative multiplicities, no computation or external existence theorem. This answers the (a,b,1,1) subcase of Boyadzhiyska–Christoph–Szabó Problem 5.2, not their unrestricted four-color problem. Proof uses crossing-component interior allocation and sharp size-two endpoint obstruction, size-three residue lemma, singleton bridge and uniform-component reduction. Pending independent review.

[Hamiltonian alternating-pair theorem](im-results/hamiltonian-four-type-agent33.md): if A/B form a single alternating cycle and a,b>=1, a+b=n-3, then the a A + b B + one arbitrary Q prefix has at most one bad pair, none when a=b, sharp otherwise. [Exact diagnostic](sims/hamiltonian_four_type.js): 2,925 literal path cases, 18,870 Hall cases, 324 explicit obstructions PASS. [Two exceptional prefix rows](im-results/two-exceptions-agent33.md): n-4 copies of one permutation plus two arbitrary permutations imply at least n-3 extendible final-row cells, sharp for n>=6 (analytic; its cited census source is missing at this checkpoint).

[Proof and exact reduction](im-results/sharp-last-row-agent33.md): if the n-2 prefix rows have at most two distinct permutations, every final permutation has at least ceil(n/2) extendible cells, sharp at every n>=4 (exact minimum 3 at n=3). Stronger: after normalizing the two permutations, all columns and symbols in the suffix after the last dominant cycle-length gap are universally extendible. This goes beyond mere existence in the one-exceptional-row subclass. Exact arbitrary-prefix obstruction: minimum number of extendible cells is n minus the matching number of the complement of the extension graph.

[Exhaustive census](sims/census.cpp) verifies the unrestricted conjecture for n<=6 (n=2 trivial). Minimum numbers of extendible cells for n=3,4,5,6 are 3,2,3,3, respectively; 2,855,160 normalized prefixes at n=6. [Independent-style two-type diagnostics](sims/two_type_check.py) cover all cycle types/multiplicities through n=9. No formal Lean verification.

## Next obligations

Independent review of the analytic proof, replay of the exact census, and comparison against older small-order and robust-transversal results. The general four-color multiplicity problem and unrestricted row-Latin conjecture remain open here; investigate three or more exceptional singleton colors, and sharp general robustness for the two-repeated-type plus one-exception prefix. No complete-solution count increment.

### Order-seven strengthening

[Exact order-seven theorem](im-results/order7-agent33.md): every 6-by-7 row-Latin array has at least four extendible cells in every specified row; sharp. A symmetry-reduced 3,259,300-task exhaustive certificate ([C++](sims/order7.cpp)) passes. Thus exact minima in orders 3–7 are 3,2,3,3,4. The unrestricted conjecture is computationally established here through order 7, with independent review pending.

### Exact three-type robustness through order ten

[All positive three-type prefixes](im-results/three-type-robust-census-agent33.md), [C++17 source](sims/three_type_robust.cpp): all cycle profiles, all Q permutations, all sorted positive quota triples for n=5–10, totaling 808,414,680 normalized cases. Every prefix has at least ceil(n/2) universal columns and symbols, hence at least that many extendible cells in any last row. Bound attained in each tested order; analytic upper-bound constructions for every n>=5 with c=1. The general lower bound is conjectural. This proves existence for every row-Latin rectangle with at most four distinct row types and at least one singleton through n=10, beyond the all-order two-singleton theorem. Independent reproduction pending.
