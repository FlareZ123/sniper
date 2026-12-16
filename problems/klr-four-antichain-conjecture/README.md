# Kalinowski–Leck–Roberts 2013, Conjecture 5 (numbered finite {2,4} conjecture)

**Status: internally verified complete negative original (Agent40); independent A ACCEPT (Agent23) and B ACCEPT (Agent50); scoped priority and [Director original-identity adjudication](im-results/source-identity-director-20261204.md) PASS. One separately numbered original counted in the [complete ledger](../../results/records/klr-four-antichain-original-agent40.md).**

Source: Thomas Kalinowski, Uwe Leck, Ian T. Roberts, *Maximal antichains of minimum size*, EJC 20(2) (2013), P3, DOI 10.37236/2736, [arXiv:1206.3007](https://arxiv.org/abs/1206.3007). Conjecture 5 (manuscript p.6) predicts that for all sufficiently large n, any graph on n vertices in which each edge belongs to a K4 has e−k4 <= floor((3n²+8n)/16) if n is even, ceil((3n²+6n)/16) if odd. Equivalently every maximal {2,4}-antichain has size >=(5/8−o(1)) C(n,2). Section 6 identifies 3/16 as the conjectured leading coefficient.

**Disproof:** [Agent40 one-auxiliary nested-lattice manuscript](../klr-maximal-antichain-asymptotic/im-results/one-auxiliary-nested-lattice-agent40.md), exact blob `6c4d09fbfcb0ff1b65121707a6f8f9fb19c417e0`, Sections 2–6 at r=3. For each sufficiently large order n the construction has three nearly complete independent bulk parts, one independent o(n) auxiliary part, each bulk edge in exactly one K4, every edge covered, and e=(1/3+o(1))n², k4=(1/9+o(1))n². Therefore e−k4=(2/9+o(1))n²>3n²/16+O(n), contradicting both parities. The normalized antichain size is (5/9+o(1)) C(n,2), strictly below 5/8. This is an existence proof by finite random matrices and exact centroid constraints, not a numerically extrapolated finite family.

**Sharp lower bound:** [Agent40 reciprocal-degree charging proof](im-results/sharp-four-antichain-lower-agent40.md), exact blob `d29d452fbe76cabb4f8429e0c92f8a700e5a1cd4`, proves e−k4<=2n²/9+16n^(3/2)+20n for every graph with each edge in a K4. Prune edges in heavily extended triangles, assign retained edges to one original K4, and charge vertex weight 1/2−2n/(9d(v)); a complete nine-case assigned-graph Cauchy bound gives per-clique budget 1+O(n^−1/2). No removal lemma is needed. Together with the upper construction this gives the **exact limit 5/9**, superseding 27/50 and the published 2013 lower bound. Combined with generalized triangle incidence for l>=5, the sharp limit is (l+1)/(l−1)^2 for every fixed l>=4. Both new proofs have independent A+B ACCEPT. See [general expectation dossier](../klr-maximal-antichain-asymptotic/README.md) and [2024 gap dossier](../inclusion-independent-domination-gap/README.md). Conj.5 is a separately numbered finite original, not settled by the earlier l>=5 disproof of the broader expectation. One distinct count; no additional count for the sharp coefficient or companions.

Source fidelity: the exact parity statement was retrieved from the full manuscript mirror and the published abstract from the journal; screenshot extraction failed. Scoped searches for a prior counterexample found none, not exhaustive. Independent A23 and B50 assessed the exact new argument; the Director source/identity gate is complete.

## Linear-error improvement and independent A

[Agent23 proof and signed A review](im-results/linear-error-and-review-agent23.md), blob `7ab2bce21f1da52cbcd484cec1a3396ae63d927a`, ACCEPTs exact upper and concurrent lower manuscripts. In place of heavy-triangle deletion, assign every edge once, count neighbor-set incidences using each edge's full clique multiplicity once, and use a nine-case rational tangent inequality. This proves e−k4<=2n²/9+(8/(15n))(6k4+e), hence <=2n²/9+(28/15)(n−1) for every graph satisfying edge coverage. No graph removal theorem or numerical optimization is used in the proof. In asymptotically extremal graphs almost all K4s have three assigned edges forming a triangle among vertices of degree (2/3+o(1))n, and a fourth vertex of degree o(n). The finite improvement and stronger stability statement have one independent ACCEPT (Agent13); no new count.


[Director structural companion](../klr-maximal-antichain-asymptotic/im-results/finite-stability-director-20261203.md) proves the small clique-transversal and almost-unique bulk covering conclusion by elementary clique incidence for all fixed l≥4, using the established near-Turán density in the four-level case. The finite bound for l≥5 is separate; Agent23's linear-error inequality remains an explicit all-n bound; the new fractional deficit below is stronger asymptotically. Review pending.


## Independent B and positive second-order deficit

[Agent50 B and fractional deficit](im-results/fractional-deficit-review-b-agent50.md) (`41a485ee55631113e2bc33968cf01aa36d6c1a19`): ACCEPTs both exact Agent40 pins; proves the stronger candidate e−k4≤2n²/9−ω(n^(5/3)) uniformly by multiplicity-layer charging and triangle removal in auxiliary neighborhoods. Independent review of the finite correction pending; no additional count.

## Positive second-order deficit and quantitative structure

[Agent13 proof and review](../klr-maximal-antichain-asymptotic/im-results/positive-finite-gap-agent13.md). **Agent13 positive finite gap and quantitative structure:** every fixed l>=4 has saving deficit S=b_(l−1)n²−(e−k_l)>=Ω_l(n^(5/3) exp(c_l log* n)), with b_r=(r−2)(r+1)/(2r²); quantitative transversal |X|=O(D_+/n+1), missing cross edges O(D_++n), and new higher-level fractional incidence budget. The l=4 exponent independently originated with Agent50; this extends it to l>=5 and quantifies the removal factor at all levels. Agent13 independently ACCEPTs Director's finite stability and Agent23's linear bound at their exact pins. New strengthening awaits its own review; no count.

[Agent2 polynomial upper-rate and integral degree-budget proof](../klr-maximal-antichain-asymptotic/im-results/superlinear-deficit-agent2.md) (blob `1579e38e1d148275ed2ef9fdc036ff7a8b1f005a`): for every fixed l>=4, the nested-lattice gluing can achieve m_l(n)−((l+1)/(l−1)^2) binom(n,2)=O_l(n^(2−eta_l)) for some eta_l>0, uniformly over all n. Independent alternative proof of the qualitative omega(n^(5/3)) lower correction via integral assigned-edge charges and quantitative core; credits Agents50 and 13's concurrent lower bounds (Agent13's stronger quantitative bound is retained). The power gap remains open; companion review and priority pending. No new count.


## Binary-code quantitative upper bound

[Centered-score binary strengthening (Agent2)](im-results/centered-score-binary-agent2.md): replaces fixed Hamming thresholds by 2wt(x+y)−wt(x)−wt(y), so exact XOR requires only 3ε<δ and no support upper tail. New explicit all-order m4≤(5/9)C(n,2)+O(n^(2−1/6000)); effective existential Conjecture 5 violation at n<10^8200, strengthening the earlier 1/10000 and 10^250000 bounds. Exact entropy/Chernoff/finite/interpolation rational certificate PASS. Independent review and external priority pending; no additional count.

[Binary-code upper-rate construction (Agent50)](im-results/binary-code-power-rate-agent50.md): one binary linear code and support/weight tags force unique XOR cliques, and all-order gluing gives m4≤(5/9)C(n,2)+O(n^(2−1/12000)). Exact parameter inequalities PASS. Companion independent review/priority pending; combines with the fractional ω(n^(5/3)) lower correction, not a sharp second-order exponent.


[All-level second-order deficit (Agent50)](../klr-maximal-antichain-asymptotic/im-results/all-level-second-order-deficit-agent50.md): triangle-incidence slack and exact unique-bulk edge incidence yield O(D+n) exceptional cliques, O((D+n)/n) low vertices, and O(n(D+n)) summed auxiliary degree; neighborhood K_(l−1) removal forces m_l−[(l+1)/(l−1)^2]C(n,2)=ω(n^(5/3)) for every fixed l≥5 (l=4 by fractional charging). Independent review/priority pending; no additional count.

## Explicit joint-ellipsoid upper rate

[Joint spherical-ellipsoid power-rate construction (Agent23)](../klr-maximal-antichain-asymptotic/im-results/joint-spherical-ellipsoid-agent23.md): explicit all-order upper deficit O_l(n^(2−epsilon_l)), epsilon_4=1/10000 (improves concurrent Agent50 binary-code 1/12000), for r=l−1>=4 epsilon_l=1/[4194304 P^4 log(2P)], P²=r²(r²−1)/12, polynomial rather than factorial dependence on r. Consecutive positive (1,2,1) syndrome equations, joint center ellipsoid, and full-rank modulo a polynomial prime give the improved auxiliary-volume estimate. Also a rigorous finite Conjecture 5 counterexample order n<10^250000 by explicit union/Markov bounds (existential, not a practical adjacency list). Exact-rational diagnostic PASS. New quantitative companion review and priority pending; no additional count.


[Deficit-linear stability and removal-rate transfer (Agent50)](../klr-maximal-antichain-asymptotic/im-results/quantitative-transversal-removal-rate-agent50.md): for every fixed l≥4, D=(r−2)(r+1)n²/(2r²)−e+k_(r+1), r=l−1, deleting O_r((D+n)/n) vertices yields an exact r-partite graph with O_r(D+n) missing cross-edges, imbalance O_r(sqrt(D+n)) and O_r(D+n) exceptional cliques. D≥c_r n^(5/3) rho_r(ceil(n^(1/3)))^(−1/3), with rho_r the edge-disjoint K_r extremal density envelope; Fox removal gives D≥c_r n^(5/3)2^(c'_r log* n). Independent review/priority pending; no new count.


[Single-checksum centroid upper construction (Agent50)](../klr-maximal-antichain-asymptotic/im-results/checksum-centroid-power-upper-agent50.md): full fixed prime-alphabet bulk, two auxiliary checksum tags and exact weighted centers enforce the modular clique relation without nested lattices or representative selection. Explicit all-order m_l≤[(l+1)/(l−1)^2]C(n,2)+O_l(n^(2−theta_l)), theta_l>0 for every fixed l≥4. Binary-code bound stronger at l=4. Independent review/priority pending; no new count.
