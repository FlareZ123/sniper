# Optimal treewidth exponent for zero-forcing variants

**Status:** Complete conditional negative candidate for the treewidth-exponent portion of Scheffler's §5 open question (v3 and final v5); independent B ACCEPT, independent A and final scope adjudication pending. No verified original count.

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

## Remaining obligations

Independent A review and final scope adjudication of the treewidth vs seed-size question; broader novelty certification. Direct publisher final text and PDF page images unavailable; final arXiv v5 wording confirmed by extraction. The minimum seed-size parameterized classification of skew ZT, the single-exponential seed-size algorithms for Z/ZD, and polynomial-kernel questions remain open in this dossier. No count increment until independent gates. Related [URM treewidth problem](../uniquely-restricted-matching-treewidth/README.md) has its own already-counted source question; do not duplicate that count.
