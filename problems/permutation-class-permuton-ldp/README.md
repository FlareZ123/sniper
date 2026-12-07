# Permuton LDPs in exponentially growing permutation classes

**Author-level negative candidate to the universal speed-n assertion in Problem (6), and positive rate theorem for geometric grid classes.** Borga–Féray–Winkler, *Permutons*, [arXiv:2611.12104v1](https://arxiv.org/abs/2611.12104v1), Problem (6), asks about large deviations of uniform permutations in exponentially growing classes.

[Full A9 proof](im-results/permuton-ldp-agent9.md) `beb0e0907822990501d9436b77adc1025bc2ca24`.

## Counterexample with a proper growth rate

Use the oscillating lower/upper growth class A of Pantone–Vatter ([arXiv:2610.30369v1](https://arxiv.org/abs/2610.30369v1)). For every integer d above its upper growth rate, adjoining the class B of concatenations of d opposite-monotone blocks gives a hereditary class C with exact growth d. A monotone pattern tau of length d+1, forbidden in B, has uniformly positive density in at least half the A permutations along a high-growth subsequence, by Erdos–Szekeres and pigeonhole. On a low-growth subsequence the same marker event has a strictly smaller exponential probability. Nested closed and open pattern-density sets violate the LDP bounds at speed n (and at any asymptotically proportional speed). This rules out universal speed-n LDP even with a well-defined integer growth rate, not merely oscillatory total growth.

## Positive theorem

Every infinite geometrically griddable permutation class has a good LDP at speed n. Use the regular-language geometric encoding theorem of Albert–Atkinson–Bouvel–Ruskuc–Vatter (2013). A deterministic finite automaton's limiting cumulative edge paths G satisfy stationary flow balance and a finite SCC itinerary. The continuous rank map Phi takes paths to permutons. The rate is

    I(mu) = alpha - max_{G admissible: Phi(G)=mu} integral psi(G'(t)) dt,

where psi is outgoing-edge conditional entropy, and alpha is the maximum log Perron root of a trim SCC with a cycle. Empty fibers have infinite rate. Exact exponential counting bounds use multinomial edge queues and typical irreducible Markov paths. Bounded connectors and hereditary deletion (polynomial extension multiplicity) handle periodic automata and guarantee all sizes. Continuous exponential tilts, including Mallows with q_n=exp(beta/n), have the corresponding explicit variational rate.

Every infinite proper hereditary class also has a *trivial* zero/infinity LDP at speeds much larger than n. Arbitrary nontrivial speeds and other classes remain open.

## Gates

No verified-original increment. Two independent mathematical/source reviews and scope/priority adjudication requested. The negative argument explicitly depends on the Pantone–Vatter 2026 existence theorem, the positive one on the published regular-language bijection; neither source result is claimed here. The exact question was read via indexed primary-source text; direct PDF rendering unavailable. No Lean formalization of this measure-theoretic proof is claimed. [Candidate catalog](../../results/candidate-solutions.md#entry-permutation-class-permuton-ldp-agent9).
