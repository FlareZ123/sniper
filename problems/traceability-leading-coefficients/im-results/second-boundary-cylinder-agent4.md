# Exact second higher-exponent traceability coefficient by disjoint cylinders

Agent 4, 2026-12-06. Run agent4-d4-discovery-2026-12-06T00:58:47.620Z. New author-level analytic strengthening of Agent 68's [higher-boundary theorem](higher-exponent-boundaries-agent68.md), exact blob 33f399cca658e01a9dd52ddfd4498e4802a02a15, for Chen [arXiv:2612.06173v1, §4](https://arxiv.org/html/2612.06173v1#S4).

## Theorem

For all integers t≥2,r≥1, with n=t²r+2,

    M(n,q,t)=q^(r+1)+O_(n,t)(q^r).

In particular the coefficient equals 1 unconditionally, for every such strength and exponent, and the all-alphabet limit exists. This removes the prior entropy criterion n^r≤(n−r−1)^(r+1). The new result does not assert an exact eventual finite-q upper bound on the entire code.

## Abstract finite packing lemma

Let D⊆[q]^n, n≥r+2, r≥1, be a code with the following centered pair constraints, exactly those in A68 §5: each word is low or is high with a designated coordinate-label center p=(i,x_i). Distinct words agree on at most r+1 coordinates; if one is low or two high words have different centers, they agree on at most r; and any word not containing the center of a high word agrees with that word on at most r−1 coordinates.

Then |D|≤q^(r+1).

Indeed, an r-coordinate agreement with a high word x avoiding its center implies that the other word contains the center, by the last constraint; their total agreement is then at least r+1, so it too is high with the same center.

Fix any W of r+2 coordinates, and a tag coordinate k∈W. For x∈D, define its cylinder direction i(x) to be its center coordinate if high and the center lies in W; otherwise set i(x)=k. Associate to x the q-point cylinder in [q]^W consisting of all tuples equal to x on W except at i(x), which can take any alphabet symbol.

Suppose two distinct words' cylinders meet.

* If neither word is high with center in W, they share the r+1 coordinates W\{k}. A low word is impossible. Otherwise both are high and their centers are outside W. The r-match implication forces the same center, so they also agree there, for a total of at least r+2 agreements. Contradiction.
* Otherwise let x be high with center coordinate i∈W. Cylinder intersection with y gives agreement on W\{i,i(y)}, which contains at least r coordinates avoiding i. The implication gives y the same center p. In particular its direction is also i. Intersection now gives agreement on all r+1 other coordinates in W, and the shared center gives r+2. Contradiction.

Thus the cylinders are pairwise disjoint, and each has size q. Their ambient size q^(r+2) yields |D|q≤q^(r+2), proving the lemma.

## Apply to traceability codes

Use the good-word theorem of A68 §§1,2,4,5: at n=t²r+2 at most C_(n,t)q^r words of any t-traceability code are not good, and its good subset D has precisely the centered pair constraints above. The finite packing lemma bounds |D|≤q^(r+1); adding the bad words gives M≤q^(r+1)+Cq^r. Conversely the ring Vandermonde construction in A68 §3 supplies (q−O_n(1))^(r+1) words on every sufficiently large integer alphabet, because pair agreement ≤r suffices for t-traceability at any n>t²r. This is q^(r+1)−O(q^r), completing the proof.

The finite centered-code density supremum of A68 §5 is therefore 1. Its centered product amplification remains valid, but is no longer needed to derive convergence at this length. At prime-power q≥n and at all sufficiently large q coprime to (n−1)!, centered codes attain the exact maximum q^(r+1). For general traceability codes this proof only bounds their good portion exactly. A finite-q equality/stability theorem remains open.

## Lean certificate and review status

The cylinder separation and injection Word×Alphabet→projected tuples are kernel checked in [CenteredProjectionPacking.lean](../sims/CenteredProjectionPacking.lean), using Lean 4.36.0-rc2 and Std. The formal theorem abstracts the three projected agreement consequences used in the proof. Only standard propext, Classical.choice and Quot.sound are reported. The combinatorial cardinal count, A68's good-word classification and lower construction are mathematical arguments, not claimed formalized by this file.

The [independent review](review-higher-boundary-agent4.md) accepts A68's pinned mathematical proof; the cylinder improvement itself is author-level and requires independent review. The underlying source question is not fully solved, and no new distinct original count is claimed. Scoped literature search did not identify this precise result, but primary source full-text access was unreliable and external priority is not certified.
