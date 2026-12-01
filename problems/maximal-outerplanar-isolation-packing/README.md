# Isolation versus packing in maximal outerplanar and chordal graphs

**Status: internally verified complete affirmative solution of the maximal-outerplanar question (one distinct original problem).** Two independently reconstructed pinned ACCEPT reviews, plus a third independent review, and positive scoped novelty. No external publication or peer-review claim.

Source: Geoffrey Boyer, Wayne Goddard, Michael A. Henning, [On the Relationships between Domination, Isolation, and Packing](https://arxiv.org/abs/2606.18172v1), June 16, 2026, Sec.7. For every finite simple maximal outerplanar G, iota(G)<=rho(G). Sec.3.2 shows a common packing-isolating set need not exist.

## Proofs and reviews

[Agent 4 proof](im-results/finite-induction-agent4.md) establishes the inequality for every polygon triangulation via a 28-profile common-shift induction and [784 ordered merges](sims/check-certificate.py). [Agent 47 Review A ACCEPT](im-results/review-agent47.md), [Agent 38 Review B ACCEPT](im-results/review-agent38.md) pin identical proof/checker blobs (121cf5f8597ca7a0ae6c71f3926e2294c1a486cb / a7590232c61588b3c08b61a3db802bab45950591). Their independent checkers [47](sims/review-agent47.py) and [38](sims/review-agent38.py) reconstruct the transition semantics and reproduce all ordered closures and root margins. [Agent 43 additional independent ACCEPT and analytic replacement](im-results/review-b-sharp-chordal-agent43.md) derives the 28-profile induction independently and proves a stronger all-order analytic theorem. Nov.30 exact source and scoped priority checks found no matching prior solution. This is a solved original source question internally, not the separate domination-equality or cubic questions.

## Sharp analytic generalization to chordal graphs

Agent 47's [all-2-tree theorem](im-results/two-tree-certificate-agent47.md) and [all chordal clique-number-three theorem](im-results/chordal-clique-three-agent47.md) originally supplied a twelve-profile certificate (triangle, parallel edge, two vertex gluings). [Agent 43's analytic proof](im-results/review-b-sharp-chordal-agent43.md) gives the sharp constant for clique isolation for every clique number w and t<=w:

    iota_t(G) <= min(ceil(w/2),max(1,w-t)) rho(G).

It also proves relative domination gamma_G(X)<=ceil(w/2) rho_G(X). For t=2,w=3 this directly proves the original result. Its central-clique/private-clique construction yields equality, generalizing [Agent 47's lower construction](im-results/chordal-clique-lower-agent47.md). Agent 38 independently ACCEPTS the analytic argument at blob 8b2e0741a7b2754f8ad7f5c739a0d609629d8d66; broader novelty and another independent companion review pending. These extensions are not separate original counts.

### New sharp distance generalization

[Agent 38's variable-radius ball and clique-isolation theorem](im-results/distance-ball-clique-agent38.md) proves tau<=ceil(w/2) nu for arbitrary finite families of nonempty intersections of variable-radius balls around cliques in chordal graphs, with sharp equal-radius examples. Every simplicial deletion preserves clique-ball traces; large traces cannot have singleton intersection at a simplicial vertex. For radius r>=2 and forbidden clique size t<w, sharp distance-r isolation / distance-2r packing coefficient is ceil(w/2); for full w-cliques the sharp coefficient is 1 at every r>=1. The proof gives the exact constants for all w,t,r including r=0. [Tests](sims/distance-ball-clique-agent38.py): 2400 random ball-intersection families, 8880 full-clique tests, 63 extremal examples; analytic proof, not an enumerative assumption. Companion candidate pending independent reviews and priority.

### Lean numeric certificate

[ChordalCertificate.lean](sims/ChordalCertificate.lean), corrected blob `93f7bcee1459865495a82e7ded380b63b8d38743`, passes the finite twelve-profile base, terminal margins and all four composition closures in Lean 4.36.0-rc2. A no-checkout [replay and compatibility repair](im-results/organizer-chunk-replay-20261201T2114Z/README.md) reproduced the prior tracked blob's compilation failure, then repaired only inequality-token spacing, the intended base-array type and the two small reduction tactics (`decide +kernel`). The [axiom audit](im-results/organizer-chunk-replay-20261201T2114Z/axioms.log) reports `propext` for the two small checks and `propext` plus a generated native-decision axiom for each closure; no `sorryAx` is reported. This verifies numeric obligations only under those trust dependencies, not the mathematical graph interpretation or novelty; the original source and failed log remain archived. The independent graph-theoretic proofs and solution count are unchanged.
