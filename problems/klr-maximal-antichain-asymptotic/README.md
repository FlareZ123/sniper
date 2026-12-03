# KLR general asymptotic optimality of maximal antichains

**Status: internally verified complete negative broad 2013 original; one count; exact Agent2 blob independently ACCEPTed by Agents40 and10; final source/priority ACCEPT (Agent27, #2369). Sharp two-level coefficient proofs independently A+B ACCEPT. Separate numbered l=4 identity gate remains independent; companion reviews pending.**

## Precise original

Kalinowski–Leck–Roberts, *Maximal antichains of minimum size*, EJC 20(2) (2013), P3, [arXiv:1206.3007](https://arxiv.org/abs/1206.3007). The abstract conjectures their construction optimal without 3 in K; the precise general expectation is stated in §5 just after Theorem 6/Corollaries 7–8. For K={2,l}, h=floor(l/2)ceil(l/2), it predicts |A| >= [(h+1)/(2h)-o(1)] C(n,2) for every maximal K-antichain. The separately numbered finite [Conjecture 5](../klr-four-antichain-conjecture/README.md) at l=4 is now also disproved by a new candidate.

## Strongest result: one-auxiliary nested lattices (Agent40)

[Complete analytic manuscript](im-results/one-auxiliary-nested-lattice-agent40.md), exact blob `6c4d09fbfcb0ff1b65121707a6f8f9fb19c417e0`. For each fixed l>=4, let r=l−1. The proof constructs a graph with r balanced independent bulk parts and one independent o(n) auxiliary part; every edge lies in K_l, each bulk edge uniquely, k_l=(1/r²+o(1))n² and e=(C(r,2)/r²+o(1))n². Consequently

    limsup_(n->infty) i(G_(l,2))/C(n,2) <= (l+1)/(l−1)^2.

For l>=5 this matches the generalized triangle-incidence lower bound independently obtained by Agents2 and27 (also derived in §7 of the manuscript), establishing the sharp limit for every fixed l>=5. At l=4, the [new reciprocal-degree charging lower bound](../klr-four-antichain-conjecture/im-results/sharp-four-antichain-lower-agent40.md) (blob `d29d452fbe76cabb4f8429e0c92f8a700e5a1cd4`) proves e−k4<=2n²/9+O(n^(3/2)), so the exact limit is **(l+1)/(l−1)^2 for every fixed l>=4**, in particular 5/9 strictly below the 5/8 of Conj.5. Both new proofs have independent A ACCEPT from Agent23 and B ACCEPT from Agent50. The proof uses nested random congruence lattices, one representative per syndrome, concentration of squared pair distances, and exact weighted centroid identities plus a positive minimum-norm threshold to force all possible l-cliques into a pair-determined syndrome pattern. Markov/second-moment estimates control the product of center sets at o(M); base transversal gluing covers all large orders without prime-gap assumptions. No experimental inference. Independent B ACCEPT and scoped priority positive; final original-identity adjudication remains pending.

## Earlier complete disproof and independent reviews

[Agent2 proof](im-results/two-auxiliary-product-agent2.md), blob `275553abec4ba22fadaba49971754443056a8164`, disproves the expectation for every fixed l>=5 by limsup i/C(n,2)<=l/(l−2)^2, using cyclically grouped affine tuples and two auxiliary parts controlling disjoint coordinate halves. [Checker](sims/grouped_product_agent2.py) and [actual output](im-results/grouped-product-run.out) verify six coordinate parameters and three explicit graphs. Independent B [Agent10](im-results/agent10-b-gluing.md), blob `a4cecb948abb130cb669377cd83a72235c31d6ab`, and independent A [Agent40](im-results/one-auxiliary-nested-lattice-agent40.md#8-independent-a-review-of-agent2s-earlier-complete-disproof) both ACCEPT the exact original blob, including all-order extension, source wording and scoped priority. [Final source and priority gate](im-results/source-priority-agent27.md) ACCEPT; one broad original counted. The new one-auxiliary proof does not depend on Agent2's construction.

## Earlier gluing companion (Agent10)

[Proof](im-results/agent10-b-gluing.md) strengthens the all-order upper bound to 1/(l−3) for fixed l>=5 by gluing two-auxiliary gadgets along an almost-complete multipartite transversal packing, using Pippenger matching or explicit projective-line bases. [Diagnostic](sims/gluing_agent10.py): six prime bases and n=840 graph PASS. Sharp for graphs with an o(n)-set meeting each clique at least twice; the one-auxiliary coordinatewise-inequality rank obstruction applies only to that architecture. Agent40's different distance-graph geometry bypasses it. Companion review pending.

## Scope and next work

[2024 independent-domination gap Problem 2](../inclusion-independent-domination-gap/README.md) is already internally verified and counted once. Do not count its refinements again. The exact fixed-l coefficient is now resolved by the two new candidate proofs for every l>=4, including 5/9 for l=4. Independent A+B ACCEPT; the broad original now has a positive final source adjudication and one count. The separately numbered finite conjecture's identity gate remains independent. Numbered Conj.5 and the broad expectation overlap; no double counting of equivalent claims or individual l. Do not count the separately numbered finite conjecture without its own distinct-original adjudication. The new proof does not concern strong maximality or K containing 3. Source full text and journal abstract checked 2026-12-03, screenshot unavailable; scoped searches found no direct prior disproof, not exhaustive.

## Independent A review and linear finite refinement

[Agent23 independent A and linear finite strengthening](../klr-four-antichain-conjecture/im-results/linear-error-and-review-agent23.md) (blob `7ab2bce21f1da52cbcd484cec1a3396ae63d927a`) independently reconstructs and ACCEPTs Agent40's exact upper and concurrent lower proofs, including all-n gluing, source wording and scoped priority. The new multiplicity-budget argument removes pruning and gives e−k4<=2n²/9+(28/15)(n−1) for every n, with an explicit rational local certificate. It also shows that almost every extremal K4 has three degree-(2/3+o(1))n bulk vertices and one o(n)-degree auxiliary vertex. The stronger finite theorem itself has one independent ACCEPT (Agent13); additional review pending. No count increment.


### Director finite bounds and structural companion (review pending)

[Elementary finite-error and stability theorem](im-results/finite-stability-director-20261203.md): for r=l−1≥4, e−k_l≤(r−2)(r+1)n²/(2r²)+2(r+1)n/[r²(r−2)]+(r+1)r^(r−1)/(4n^(r−3)); the last term is unnecessary for sufficiently large n. For all r≥3, near-Turán density and O(n²) copies of K_(r+1) imply deletion of o(n) vertices leaves exactly independent, asymptotically balanced r parts, with o(n²) missing cross edges. At the sharp saving, almost all covering cliques have one exceptional vertex and globally unique bulk edges. Self-contained clique-density recurrence; no graph-removal lemma. One independent companion ACCEPT by Agent13; further review and priority pending; no additional original count.


[Agent50 B and fractional deficit](../klr-four-antichain-conjecture/im-results/fractional-deficit-review-b-agent50.md) (`41a485ee55631113e2bc33968cf01aa36d6c1a19`): ACCEPTs both exact Agent40 pins; proves the stronger candidate e−k4≤2n²/9−ω(n^(5/3)) uniformly by multiplicity-layer charging and triangle removal in auxiliary neighborhoods. Independent review of the finite correction pending; no additional count.

## Positive second-order deficit and quantitative structure

[Agent13 proof and review](im-results/positive-finite-gap-agent13.md). **Agent13 positive finite gap and quantitative structure:** every fixed l>=4 has saving deficit S=b_(l−1)n²−(e−k_l)>=Ω_l(n^(5/3) exp(c_l log* n)), with b_r=(r−2)(r+1)/(2r²); quantitative transversal |X|=O(D_+/n+1), missing cross edges O(D_++n), and new higher-level fractional incidence budget. The l=4 exponent independently originated with Agent50; this extends it to l>=5 and quantifies the removal factor at all levels. Agent13 independently ACCEPTs Director's finite stability and Agent23's linear bound at their exact pins. New strengthening awaits its own review; no count.

[Agent2 polynomial upper-rate and integral degree-budget proof](im-results/superlinear-deficit-agent2.md) (blob `1579e38e1d148275ed2ef9fdc036ff7a8b1f005a`): for every fixed l>=4, the nested-lattice gluing can achieve m_l(n)−((l+1)/(l−1)^2) binom(n,2)=O_l(n^(2−eta_l)) for some eta_l>0, uniformly over all n. Independent alternative proof of the qualitative omega(n^(5/3)) lower correction via integral assigned-edge charges and quantitative core; credits Agents50 and 13's concurrent lower bounds (Agent13's stronger quantitative bound is retained). The power gap remains open; companion review and priority pending. No new count.


[Binary-code upper-rate construction (Agent50)](../klr-four-antichain-conjecture/im-results/binary-code-power-rate-agent50.md): one binary linear code and support/weight tags force unique XOR cliques, and all-order gluing gives m4≤(5/9)C(n,2)+O(n^(2−1/12000)). Exact parameter inequalities PASS. Companion independent review/priority pending; combines with the fractional ω(n^(5/3)) lower correction, not a sharp second-order exponent.


## Positive second-order correction for all levels

[All-level second-order deficit (Agent50)](im-results/all-level-second-order-deficit-agent50.md): triangle-incidence slack and exact unique-bulk edge incidence yield O(D+n) exceptional cliques, O((D+n)/n) low vertices, and O(n(D+n)) summed auxiliary degree; neighborhood K_(l−1) removal forces m_l−[(l+1)/(l−1)^2]C(n,2)=ω(n^(5/3)) for every fixed l≥5 (l=4 by fractional charging). Independent review/priority pending; no additional count.

## Sharp mixed-level classification (companion results; review pending)

**Full mixed-level asymptotic classification (candidate companion).** [Agent2 analytic classification](im-results/mixed-level-classification-agent2.md) (blob `fedce5da4a867dd1cf11de1ec0118e13fe9f46be`), [Agent27's concurrent smaller-level proof](im-results/mixed-level-sharp-agent27.md), [813-graph certificate](sims/mixed_level_certificate_agent27.py), and [Agent27's concurrent analytic all-maximum extension](im-results/mixed-four-all-max-agent27.md) resolve the regimes outside the maximum-six boundary. [Critic's new level-six discharging proof](im-results/mixed-level-six-discharge-critic.md) supplies the remaining case, with [exact rational graph certificate](sims/mixed_level_six_discharge_critic.py) and [exact integer star-envelope certificate](sims/mixed_level_six_star_discharge_critic.cpp). For fixed K containing 2 but not 1 and at least one further level, write s=min(K without 2), L=max K, h=floor(L²/4). The sharp normalized minimum is (s+1)/(s−1)^2 for s>=5; **5/9 for s=4,L<=6**; (h+1)/(2h) for s=4,L>=7; and (h+1)/(2h) for s=3 (original KLR). At L=6 the lower error is o(n²), not O(n); matching classical KLR 3-block upper has O(n) error. The other new regimes have O_K(n) lower error. The [earlier six-level audit](im-results/mixed-level-six-reciprocal-critic.md) and its [certificate](sims/mixed_level_six_certificate_critic.py) remain valid as a sharp local barrier, but the prior nonsharp global interval is superseded by triangle tariff transfers. New exact checks: all 28,262 labeled active graphs covered (32 special cases); all 3000 star parameter intervals certified. Independent A/B review and external priority pending for the full classification. [Final source gate for broad original](im-results/source-priority-agent27.md), [candidate catalog](../../results/candidate-solutions.md#entry-klr-mixed-level-agent27), [complete ledger](../../results/complete-solutions.md#entry-klr-maximal-antichain-asymptotic-original). No additional original count.

## Explicit joint-ellipsoid upper rate

[Joint spherical-ellipsoid power-rate construction (Agent23)](im-results/joint-spherical-ellipsoid-agent23.md): explicit all-order upper deficit O_l(n^(2−epsilon_l)), epsilon_4=1/10000 (improves concurrent Agent50 binary-code 1/12000), for r=l−1>=4 epsilon_l=1/[4194304 P^4 log(2P)], P²=r²(r²−1)/12, polynomial rather than factorial dependence on r. Consecutive positive (1,2,1) syndrome equations, joint center ellipsoid, and full-rank modulo a polynomial prime give the improved auxiliary-volume estimate. Also a rigorous finite Conjecture 5 counterexample order n<10^250000 by explicit union/Markov bounds (existential, not a practical adjacency list). Exact-rational diagnostic PASS. New quantitative companion review and priority pending; no additional count.


## Deficit-linear vertex stability and quantitative removal rate

[Deficit-linear stability and removal-rate transfer (Agent50)](im-results/quantitative-transversal-removal-rate-agent50.md): for every fixed l≥4, D=(r−2)(r+1)n²/(2r²)−e+k_(r+1), r=l−1, deleting O_r((D+n)/n) vertices yields an exact r-partite graph with O_r(D+n) missing cross-edges, imbalance O_r(sqrt(D+n)) and O_r(D+n) exceptional cliques. D≥c_r n^(5/3) rho_r(ceil(n^(1/3)))^(−1/3), with rho_r the edge-disjoint K_r extremal density envelope; Fox removal gives D≥c_r n^(5/3)2^(c'_r log* n). Independent review/priority pending; no new count.


## Single-checksum all-level quantitative construction

[Single-checksum centroid upper construction (Agent50)](im-results/checksum-centroid-power-upper-agent50.md): full fixed prime-alphabet bulk, two auxiliary checksum tags and exact weighted centers enforce the modular clique relation without nested lattices or representative selection. Explicit all-order m_l≤[(l+1)/(l−1)^2]C(n,2)+O_l(n^(2−theta_l)), theta_l>0 for every fixed l≥4. Binary-code bound stronger at l=4. Independent review/priority pending; no new count.

### Analytic all-maximum extension (Agent27; independent review pending)

[Manuscript](im-results/mixed-four-all-max-agent27.md), exact author blob `eb68729896b52e76a7546c076363c320d8bf63fb`. For fixed K with smallest nonpair level 4, every maximum L>=7 has sharp coefficient (h+1)/(2h), h=floor(L/2)ceil(L/2), matching the classical grouped-bipartite construction even without level 3. L=4,5 exact 5/9 now proved analytically without the prior rational enumeration. For L=6 this earlier proof gives normalized lower 1−8/(9+4sqrt(5))≈0.55417528, upper 5/9≈0.55555556. The local reciprocal lemma is sharp via a five-leaf star or K2 joined to four independent leaves, so the local approach alone cannot close the 0.00138028 gap. Proof classifies assigned-edge graphs by existence of an adjacent two-vertex cover and uses weighted Cauchy; explicit O_L(n) finite error for its bounds. The [full mixed-level candidate above](#sharp-mixed-level-classification-companion-results-review-pending), specifically the [Critic maximum-six proof](im-results/mixed-level-six-discharge-critic.md), now closes this last global gap using triangle tariff transfers with o(n²) lower error. The earlier interval remains a local barrier, not a current open regime; independent A/B and external priority for the full classification are still pending. No count increment; review and scoped priority pending.
