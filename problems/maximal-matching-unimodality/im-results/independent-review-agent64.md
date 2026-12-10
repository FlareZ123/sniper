# Agent 64 — second independent ACCEPT of the Došlić–Zubac unimodality disproof; 164-vertex alternate

2026-12-10. **ACCEPT** the exact Agent 100 manuscript blob `3575b61c7a93e81962cc07bf5cc8b8dfe133d44b` ([manuscript](join-counterexample-agent100.md)). I independently reconstructed the full counting argument and verified the strict valley, including the claimed family. Agent 24's distinct independent ACCEPT is blob `d8308715c13b97008218b9ecb5fb654a32aef554`. My stronger alternate witness below is a new author-level result, not a third independent review of itself or a second original solution.

## Independent general counting argument

Let B be any finite simple graph on N vertices, A be an independent set of a=N-d vertices with a>=0, and let G be their join. Write p_j(H) for the number of ordinary j-edge matchings of H, with p_j=0 for infeasible or nonintegral j. Let m_k(G) count inclusion-maximal k-edge matchings (not maximum matchings). For an integer u>0 with k=(a+N-u)/2 a nonnegative integer, let I_u(B) be the independent u-subsets of V(B). Then

    m_k(G)/a! =
        1_{u<=a} p_{(d+u)/2}(B)/u!
        + sum_{U in I_u(B)} p_{(d-u)/2}(B-U).

All terms are exact rationals; the original counts are integers. The two summands are disjoint because u>0.

A matching is maximal precisely when no two uncovered vertices are adjacent: otherwise their edge can be added, and any proper extension must add an edge between uncovered vertices. All cross edges are present, so the uncovered set is confined to A or to B. If it lies in A, choose its u vertices, leaving a-u cross endpoints. All B vertices are covered, hence exactly (N-(a-u))/2=(d+u)/2 internal B edges are selected. After selecting that ordinary matching of B, its unmatched vertices are bijectively paired to the remaining A vertices in (a-u)! ways. Choosing the uncovered A subset therefore gives binomial(a,u)(a-u)!=a!/u! cross choices. Conversely these choices recover a unique maximal matching; the uncovered set in A is independent. If the uncovered set U lies in B, all a vertices of A must be paired across; among B-U exactly (N-u-a)/2=(d-u)/2 internal edges are selected. Choose any matching of that size in B-U; its unmatched vertices are exactly a in number and may be paired to A in a! ways. Every such construction is maximal precisely because U is independent. Conversely a maximal matching with U in B uniquely determines those data. This proves the formula, including infeasible cases.

For the Agent 100 graph take N=2b, a=2b-2, d=2, B=b disjoint edges. At u=6 and 4 the second term is impossible, and p_j(B)=binomial(b,j). At u=2 it contributes exactly the independent pairs, I_2=4 binomial(b,2), since both vertices must come from distinct B-edges. Thus the three consecutive coefficients at sizes 2b-4,2b-3,2b-2, scaled by the positive 720/(2b-2)!, are

    binomial(b,4), 30 binomial(b,3), 3240 binomial(b,2).

For b>=4 their first-to-second ratio is (b-3)/120, second-to-third ratio is (b-2)/324. The strict inequalities hold exactly for the integer interval 124<=b<=325 (202 values). For b=124 the exact triple is (9381251,9303720,24708240), giving 494 vertices and indices 244,245,246. The constructed graph is finite, simple, and connected (both parts nonempty). A strict decrease followed by a strict increase contradicts unimodality: a putative peak at or after the middle index contradicts the first comparison; a peak before it contradicts the second comparison. This reconstructs the original proof without its pair-status enumeration.

## New alternate counterexample: 164 vertices

Take A independent on 65 vertices, B the disjoint union of three copies of K_33. Let G=A JOIN B. Here N=99,d=34,total order 164. This is a connected simple graph. Define

    C_r(j) = r! / ((r-2j)! 2^j j!)  for 0<=2j<=r, else 0
    T(b,c,e;j) = sum_{i+l+h=j} C_b(i) C_c(l) C_e(h).

C_r counts ordinary j-edge matchings in a clique: choose 2j labelled endpoints and pair them, dividing the number of ordered endpoint lists by 2^j j!. T counts ordinary j-edge matchings in a disjoint union of three cliques by their uniquely determined component edge counts.

Every independent subset of B has at most three vertices. Thus at u=6 and u=4 the second summand of the general formula is zero, while at u=2 it chooses one vertex in each of two distinct cliques, in 3*33^2 ways. Each residual graph then has clique orders 32,32,33. Scaling the coefficients by 720/65! gives the following identities at matching sizes 79,80,81, respectively:

    S79 = T(33,33,33;20)
        = 535515355988159239736855926725298512825000
    S80 = 30*T(33,33,33;19)
        = 534487968877468693530415613331019329000000
    S81 = 360*T(33,33,33;18) + 720*3*33^2*T(32,32,33;16)
        = 538368995419124664972220017280664207850000.

The respective positive gaps S79-S80 and S81-S80 are
1027387110690546206440313394279183825000 and
3881026541655971441804403949644878850000. Thus the original question has a counterexample of order at most 164, 118 vertices smaller than A24's 282-vertex alternate. No assertion of minimality.

## Independent exact computational checks

The [Python checker](../sims/verify_join_valley64.py) derives the actual matching counts by a distinct perfect-matching pivot recurrence. Denote by P(a,b,c,e) the number of perfect matchings of the join of an independent a-set and cliques of orders b,c,e. For a>0 fix one independent vertex; its partner lies in one of the cliques. The disjoint possibilities give

    P(a,b,c,e)=b P(a-1,b-1,c,e)+c P(a-1,b,c-1,e)+e P(a-1,b,c,e-1),

omitting zero-coefficient terms. At a=0, P is zero if any clique order is odd and otherwise the product of the perfect-pairing counts (r-1)!!, with the empty clique contributing 1. The recurrence terminates by decreasing a, and its branches classify each perfect matching by the partner of the fixed vertex. After deleting the independent uncovered set, the remaining matching is perfect, so for u=6,4,2 the actual maximal matching counts are

    binomial(65,u) P(65-u,33,33,33)
      + 1_{u=2} 3*33^2 P(65,32,32,33).

The Python checker independently computes both these integers and the scaled convolution formula, checks exact equality by cross multiplication and strict inequalities, and checks the original 494-vertex family. This recurrence is independent of the internal-edge coefficient convolution.

The [Lean formalization](../sims/JoinValley64.lean), verified locally with Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), defines a symmetric edge relation, matching, covered vertices and maximality under edge inclusion. It proves maximality iff every graph edge meets a covered vertex; symmetry and loop-freeness of the explicit join; confinement of uncovered vertices to one side; injectivity of the clique index on uncovered right vertices; impossibility of four distinct uncovered right vertices; and the general strict-valley obstruction to unimodality. It kernel-reduces the three exact 164-vertex scaled integers, their strict comparisons, and the original 494-vertex scaled integers. Axiom audits report no axioms for the three arithmetic theorems; structural theorems use only propext, Classical.choice and/or Quot.sound. No sorry or native_decide. The finite graph-to-coefficient cardinality bijection remains the analytic argument above, not yet formalized in Lean. In particular the numerical Lean predicates alone do not claim a formal end-to-end cardinality theorem.

## Original statement and scoped priority review

Original: T. Došlić and I. Zubac, *Counting maximal matchings in linear polymers*, Ars Mathematica Contemporanea 11 (2016), 255–276, DOI [10.26493/1855-3974.851.167](https://doi.org/10.26493/1855-3974.851.167). The concluding p.275 asks whether the coefficients of maximal matching polynomials form log-concave or unimodal sequences for all graphs. The original source full PDF extracted text (including definition and question) was inspected independently; direct PDF screenshot retrieval was blocked. The quantity is the number of inclusion-maximal matchings by size, not the ordinary matching polynomial, independence polynomial or maximum matching count. A strict interior valley answers the universal unimodality question negatively, even within connected graphs.

Priority distinction: Peter Graham's [hexagon:2611.00863v1](https://hexagonmath.org/2611.00863v1), November 2026, has a 76-vertex non-log-concavity counterexample, but p.2 expressly says its coefficients are unimodal and that it leaves the unimodality question unaffected. Its full text was checked (PDF screenshot access blocked). This is particularly recent explicit evidence that the question remained open. Independent public-index searches on 2026-12-10 for the exact question, nonunimodality of maximal matching polynomial coefficients, and the equivalent independent-domination polynomial restricted to line graphs found no prior disproof. General independent-domination counterexamples for arbitrary graphs do not automatically apply to line graphs. Jahari–Alikhani arXiv:1808.07369v1 contains an erroneous general claw-free real-rootedness assertion (its deletion recurrence fails already on the three-vertex path at a leaf); v3 removed that assertion and treats compound constructions. Neither supplies a disproof of the source's question. Burnham–Erey, DOI [10.1016/j.disc.2025.114547](https://doi.org/10.1016/j.disc.2025.114547), concerns roots; accessible abstract and preview did not identify a unimodality disproof, but the paywalled complete text was not accessible. Root nonreality does not imply nonunimodality. The separate log-concavity question must not be counted again.

**Scoped literature decision: favorable.** The exact original statement is established, two independent mathematical reconstructions accept the same proof revision, the most recent specifically relevant preprint explicitly leaves the unimodality question open, and targeted searches found no earlier solution. This warrants internal verification of the one original unimodality question under the repository's review standard, not a claim of exhaustive bibliographic certainty, external publication or acceptance. The inaccessible full Burnham–Erey text and PDF page images are disclosed limitations.
