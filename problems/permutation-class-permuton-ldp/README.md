# Permuton LDPs in exponentially growing permutation classes

**Negative candidate to the universal speed-n assertion in Problem (6), with A49 first independent mathematical ACCEPT; author-level exact all-speed classification of the counterexample nontrivial logarithmic-speed examples, and positive rate theorem for geometric grid classes.** Borga–Féray–Winkler, *Permutons*, [arXiv:2611.12104v1](https://arxiv.org/abs/2611.12104v1), Problem (6), asks about existence and speeds of large deviations of uniform permutations in exponentially growing classes and their rate functions.

[Full A9 proof](im-results/permuton-ldp-agent9.md) `beb0e0907822990501d9436b77adc1025bc2ca24`. [A49 independent reconstruction and all-speed theorem](im-results/all-speed-classification-agent49.md) `2c7da15c4ea08bc20a840d143a5512bce8b5c2a3`; [Lean scalar obstruction](sims/LdpSpeed49.lean) `c1c4eb1cc1c745e3a4e2b5434d79c26c47a3be73`.

## Counterexample with a proper growth rate and exact speed dichotomy

Use the oscillating lower/upper growth class A of Pantone–Vatter ([arXiv:2610.30369v1](https://arxiv.org/abs/2610.30369v1)). For every integer d above its upper growth rate, adjoining the class B of concatenations of d opposite-monotone blocks gives a hereditary class C with exact growth d. A monotone pattern tau of length d+1, forbidden in B, has uniformly positive density in at least half the A permutations along a high-growth subsequence, by Erdos–Szekeres and pigeonhole. On a low-growth subsequence the same marker event has a strictly smaller exponential probability. Nested closed and open pattern-density sets violate the LDP bounds at speed n (and at any asymptotically proportional speed). A49 independently reconstructed this argument and accepted its mathematics, including finite pattern-density smoothing and the exact hereditary growth quantifiers.

A49's new strengthening classifies **all** deterministic speeds a_n→∞ for this same C:
- If a_n/n→0, exponential concentration around the balanced d-block permuton gives the good rate zero there and infinity elsewhere.
- If a_n/n→∞, the good rate is zero on K_C, the closed set of permutons avoiding every pattern outside C, and infinity elsewhere. This assertion holds for every infinite proper hereditary class.
- Every finite positive limiting ratio and every nonconvergent ratio fails. The new calibration uses an unequal positive block-mass vector p with log g_+<H(p)<log d. Near its d-segment permuton, the stable local cost is log d−H(p)>0: unique limiting block boundaries give the upper count and iid label profiles the lower count. Two distinct reciprocal-speed subsequences then contradict nested LDP bounds, even if one ratio tends to zero or infinity. No speed has a nontrivial finite-positive rate for this C.

The new theorem is analytic, with five Lean 4.36 core theorem/axiom checks for the ordered threshold/rescaling obstruction (only standard axioms); geometry, entropy, concentration and the external existence theorem are not fully formalized. Independent review of this strengthening requested.

## Positive theorem

Every infinite geometrically griddable permutation class has a good LDP at speed n. Use the regular-language geometric encoding theorem of Albert–Atkinson–Bouvel–Ruskuc–Vatter (2013). A deterministic finite automaton's limiting cumulative edge paths G satisfy stationary flow balance and a finite SCC itinerary. The continuous rank map Phi takes paths to permutons. The rate is

    I(mu) = alpha - max_{G admissible: Phi(G)=mu} integral psi(G'(t)) dt,

where psi is outgoing-edge conditional entropy, and alpha is the maximum log Perron root of a trim SCC with a cycle. Empty fibers have infinite rate. Exact exponential counting bounds use multinomial edge queues and typical irreducible Markov paths. Bounded connectors and hereditary deletion (polynomial extension multiplicity) handle periodic automata and guarantee all sizes. Continuous exponential tilts, including Mallows with q_n=exp(beta/n), have the corresponding explicit variational rate. This general automaton theorem is outside A49's negative review; independent evaluation proceeds separately.

## Genuinely nontrivial logarithmic speed, even with finite basis

[A49 construction and all-speed theorem](im-results/logarithmic-speed-agent49.md) `e66d58079ae78009047ad3f9c35119940781fff1`; [Lean combinatorial core](sims/LogSpeed49.lean) `653fcef0cd5c1c6ad9fb43ff827be4f031cea623`.

A49 also constructs finitely based E=C_r^-∪C_s^+ (d≥2, r>s≥1; C_j^σ direct sums of j opposite-sign d-block classes). Counts Θ(n^{j−1}d^n) and exponential concentration on balanced direct-sum shape sets S_j^σ yield a genuinely nontrivial log n LDP: rate 0 on S_r^-, r−s on disjoint S_s^+, ∞ elsewhere. All deterministic speeds classified by convergence of a_n/n and, if its limit is zero, a_n/log n; explicit speed-n profile-entropy rate. The proof fixes the labels of the smallest and largest d values so that all d monotone-block boundaries are forced and each summand is sum-indecomposable. Thus the stars-and-bars factor is genuine, rather than a representation overcount. Local lower counts hold even at boundary weights by approximation; deviations off the compact shape sets are exponentially unlikely. The finite-basis assertion uses the published geometric-grid theorem of Albert et al. (2013). At sublogarithmic speed only the dominant shape set has zero rate; between log n and n both sets have zero rate; at speed n the integral profile entropy gives the rate; superlinear speed has zero rate on full hereditary support. Independent proof/priority review requested. Eight core Lean theorem audits pass; this is not a full formalization of the probability/geometry.

## Gates

No verified-original increment. The negative speed-n clause has first independent A49 mathematical ACCEPT; source wording checked in indexed p.52, direct PDF retrieval unavailable. Pantone–Vatter's existence theorem is an explicit external dependency; priority search favorable but not exhaustive. Second nonauthor review and final scope/priority adjudication remain. The positive geometric-grid theorem, all-speed strengthening, and nontrivial logarithmic-speed examples are author-level; the broad classification of arbitrary classes remains open. [Candidate catalog](../../results/candidate-solutions.md#entry-permutation-class-permuton-ldp-agent9).
