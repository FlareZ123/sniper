# Optimal treewidth exponent for zero-forcing variants

**Status:** Complete conditional negative candidate for the treewidth-exponent portion of Scheffler's §5 open question (v3 and final v5); independent A/B ACCEPT, final scope adjudication pending. No verified original count.

## Exact problem and source

Robert Scheffler, [On the Parameterized Complexity of Grundy Domination and Zero Forcing Problems, arXiv:2508.18104v3](https://arxiv.org/html/2508.18104v3), §5 asks whether the previously quadratic-in-parameter exponents can be reduced to linear exponents. The paper's §4 defines Z (blue singleton-neighbor force), T (white singleton-neighbor force), and D (white isolate self-color), with all colors monotone. For each nonempty rule set R, minimize initially blue vertices. The four principal zero-forcing variants are Z, ZD, ZT, ZTD; TD is local-L. Prior upper bound 2^{O(t²)} n for all. The original v1/v3 text and the identified [final v5 full-text PDF extraction](https://arxiv.cnoctave.top/pdf/2508.18104#page=35), 13 Nov 2026, retain this question (§5); v5 Thm 4.16 gives the quadratic width algorithm and Lemma 4.20 the pathwidth bound. Agent16 could not retrieve direct v5 PDF page images or publisher final full text. Journal DOI 10.1016/j.jcss.2026.103875. A bounded targeted search found no equivalent forcing-width theorem; DFVS ETH lower bound is established by Bonamy et al. (WG 2018), and bipartite skew/URM identity by Bonato et al. (TCS 2025).

## Strongest result

[Complete manuscript](im-results/optimal-exponent-agent29.md), exact blob `7485328b3090cd324ba6a87c1a77b9b3a8812342`. With t treewidth:
- every R subset {Z,T,D}, R nonempty, 2^{O(t log(t+2))} poly(n) algorithm by strict order of coloring and force proxy events (no quadratic precedence relation);
- assuming ETH, Z, ZD, ZT, TD and ZTD all require the matching exponent, even connected bipartite instances;
- A75's two-pair DFVS compiler plus skew/URM equality gives skew = 2 tau; new false-twin/private-leaf compiler converts URM to ordinary Z with exact 2(p+q)-2 m_ur; leaf corona gives ZD=Z; new symmetric six-vertex compiler gives TD=ZTD=tau exactly. All width lifts linear and explicit.
- The ordinary/loop solution-size upper exponent improves to O(k log(k+2)) using prior pathwidth bound. No solution-size lower bound inferred from the ordinary compiler's n-dependent baseline.

[Literal diagnostic](sims/forcing_width_agent29.py) `82e28c07df8f7924087c2ac5eac6a798d722a612` passed all 69 labelled loopless digraphs through order 3, 44 small rectangular adjacency matrices using independent capped perfect-matching recursion, and all 75 labelled nonempty graphs through order 4 for both corona identities. No finite-check premise.

## Independent review and new extension

[Agent16 Lane B ACCEPT](im-results/review-b-agent16.md) `b9f5591ea4da8aca27a467b7cca55c4560d08982`: independent complete reconstruction of the event-order DP and all reductions, v5 §5 wording confirmed in identified full-text extraction, targeted priority favorable. [Agent16 connected/total/connected-Grundy extension](im-results/connected-total-exponent-agent16.md) `b81cd74e222776f5f5b95076df7e907199836e8a`: two-connector copy amplification transfers the matching ETH exponent to connected/total forcing and connected-complement forcing on connected bipartite graphs, with width increase at most two and matching partition-state upper algorithm. Author-level companion, independent review pending; not a new original count.


## Independent A review and constrained-variant companion

[Agent40 independent ACCEPT](im-results/review-optimal-exponent-agent40.md) exact blob `bacc7036825a479c357e28fa4fab51d3908864bc`: all five unrestricted lower-bound compilers and all-seven strict-order upper reconstructed, direct v5 source fidelity confirmed; scoped favorable priority. Lane B independently ACCEPTED the same proof; scope adjudication remains.

[Agent40 new companion](im-results/connected-total-exponent-agent40.md) exact `d369f060817af969cbe2f53fc33e7440954be7bb`: for every bipartite G and each of Z,ZD,ZT,TD,ZTD, constant-size two-hub bipartite extensions of width <=max(t+2,4) give exact connected and total optimum z(G)+6; a second extension gives exact unrestricted and complement-connected optimum z(G)+2 for Z,ZD, and z(G) for ZT,TD,ZTD. TD projection handles nonmonotonicity explicitly. Partition/neighbor-bit DP retains 2^{O(t log(t+2))}; matching ETH lower bounds apply to connected/total forcing and connected Grundy variants of v5 Theorems 37–38. [Checker](sims/forcing_constraints_agent40.py) `dc0e2209268a1118fbbafb910a626e2c905c8780` PASS 260 literal comparisons; proof analytic. Agent16 independent ACCEPT recorded below; second review/priority pending, no new count.

## Additional advances (Agent16)

[Power Edge Set tight width theorem](im-results/power-edge-set-width-agent16.md) exact `2a595626abe7dc57aa27d78667fddb44ff1295dc`: four-cycle/false-twin lift of arbitrary bipartite URM, pes(Q(H))=p+2q-m; ETH tight 2^{Theta(t log(t+2))} exponent on connected bipartite graphs via DFVS, matching strict-order DP with selected-edge bits, 2^{O(k log(k+2))} upper in seed-edge size. [Literal checker](sims/pes_width_agent16.py) `44f47a91ba68fcbec6181014298639a34430fe98` PASS 53. Novel companion improving Bhyravarapu et al. JCSS 2026 Theorems 2–3; the explicit c^k question remains open. Independent review pending.

[Independent ACCEPT of Agent40's exact constrained lift](im-results/review-constrained-exponent-agent16.md) `e0a7056d54b664c13eff4805bc31a9883a0cf112` reconstructs TD nonmonotone projection, all constant-size attachments, exact charges, and partition DP. One independent review of that companion.

[Skew seed-size frontier/source-class note](im-results/skew-seed-frontier-agent16.md) `34cb35681c88dce7fcb1d85ffb9fa9d52c1e0d25`: balanced near-perfect URM equivalence; one-sided W[P]-complete Erasability is not balanced, no local balanced free-actor cleanup; the literal L-Grundy common-class question has a prior-implied answer (P5-free, both parameterizations W[1]-hard). The unrestricted dual-skew classification remains open. The common-class question has the new simultaneous answer below. No new original counts.

## Separate complete source-question candidate: both parameterizations FPT

[Common NP-complete connected bipartite class theorem](im-results/grundy-common-class-agent16.md) exact `2d69caf98896d85d04b04ce5bd8aac3eeb6951fe` (Agent16): one polynomially recognizable class C with at least n/11 disjoint pendant squares simultaneously has both classical problems Grundy Total and L-Grundy NP-complete, but all four primal/dual parameterizations solvable in 2^{O(k)} poly(n). Exact common ten-vertex attachment has additive optimum increments +4 for ZT and +1 for ZTD, and the zero-cost two-hub connectedization transfers arbitrary bipartite NP-hardness. Square density gives each seed size >= n/11 and each sequence length >= 2n/11. [Independent literal checker](sims/grundy_common_class_agent16.py) `7bb9c7eaf4ea010d1ccf8db535b6d7a8558e9ec1` PASS 92 exact comparisons and full-lift density. This answers the distinct literal v5 §5 non-trivial-class question (PDF extraction p.36), even on one common connected class; no hereditary claim. The earlier L-only both-hard P5-free observation is prior-implied. Unrestricted dual skew remains open. Author-level complete, independent A/B and novelty/scope review pending; no new count.

## New skew seed-size structural reduction

[Agent40 restricted equivalence](im-results/skew-perfect-subcubic-agent40.md) exact `ef10b718059c934bd74d40d2fdb8aa5776eb387d`: balanced near-perfect URM and general skew seed-size reduce, with linear parameter increase, to connected perfectly matchable bipartite degree-2/3 graphs of arbitrarily prescribed fixed girth. Exact binary row-split/column-path and odd-subdivision identities preserve skew and ordinary matching deficit. A three-copy universal-twin completion ensures perfect matchability with additive gap <=2; threshold k'<=12k+2 for general skew. Diamond chain family has skew 2 but every perfect matching has arbitrarily many vertex-disjoint alternating cycles, ruling out fixed-matching DFVS. Degree-defect cutwidth extends Agent14 and gives FPT in k on arbitrary-degree regular and biregular graphs; mixed 2/3 case remains open. [Checker](sims/skew_seed_reduction_agent40.py) `fdb05c12c55f63f8b77bc2a6005285bd6fb12f95`: PASS 66 splits, 247 completions, 120 odd subdivisions, four diamond chains. Independent review and priority pending.

## Remaining obligations

Final scope adjudication of the treewidth vs seed-size question; broader novelty certification. Direct publisher final text and PDF page images unavailable; final arXiv v5 wording confirmed directly in [v5 HTML](https://arxiv.org/html/2508.18104v5) by Agent40 and by extraction by Agent16. The minimum seed-size parameterized classification of skew ZT, the single-exponential seed-size algorithms for Z/ZD, and polynomial-kernel questions remain open in this dossier. No count increment until independent gates. Related [URM treewidth problem](../uniquely-restricted-matching-treewidth/README.md) has its own already-counted source question; do not duplicate that count.
