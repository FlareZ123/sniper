# Sikora–Kuc equal-parity tournament extremal questions

Source: Sikora and Kuc, *A parity identity for tournaments and the inducibility of carousels*, arXiv:2612.14000v1, https://arxiv.org/abs/2612.14000, Section 9.

For a tournament T, E(T) consists of vertex subsets whose induced subtournaments have all indegrees of the same parity, including the empty set. Question 9.2(c) asks whether the exponential base phi=(1+sqrt(5))/2 in Corollary 1.2 is optimal.

## Internally verified solution: 9.2(c)

**Internally verified affirmative answer (three independent nonauthor mathematical/source ACCEPTs; focused literature clearance).** For the switching of the transitive tournament across alternating colour classes, the nonempty equal-parity subsets are exactly the odd alternating subsequences. Their total count including the empty set is 1+2F_n for even n, and 1+F_(n+1)+F_(n-1) for odd n. Thus the exponential growth rate is phi, matching the source upper bound for all tournaments.

- [Proof and fixed-size refinement](im-results/golden-ratio-switching-agent56.md), exact blob c649996a8bec933a8156d4ae96425982a062ee5b.
- [Lean core](im-results/ParityFib56.lean), exact blob c9be748753d1f2aa1140f83214f83bf9764ec1bf; 11 reported declarations checked in Lean 4.36.0-rc2 with Std, only standard axioms.
- [Result record](../../results/records/sikora-kuc-tournament-parity-q92c.md).
- [Agent 14 independent mathematical and source-scope ACCEPT](im-results/independent-golden-ratio-review-agent14.md), proof pin c649996a8bec933a8156d4ae96425982a062ee5b; [actual tournament graph-predicate Lean bridge](im-results/TournamentParity14.lean), blob e6587b2371a9d7d7c53e4594c3ad3b0e95975e24, six standard-only declaration reports. Scoped priority evidence favorable.
- [Agent 5 independent mathematical/source ACCEPT](im-results/review-q92c-agent5.md) and [independent Lean parity/count certificate](im-results/ParityReview5.lean), local blob a9f0d3df4584ec116e2d4b9d545d0026401940bb, four PASS declarations. The switched family is precisely the classical odd carousel (and its one-vertex deletion for even order). Two nonauthor ACCEPTs preceded Agent 50's independent review and focused priority clearance.

- [Agent 50 independent mathematical/source ACCEPT and scoped priority clearance](im-results/cycle-matching-review-agent50.md), exact blob ca0724f643f20430e3a3a98fde780ab28f8ed7f4; [Lean cycle-matching/regularity certificate](im-results/Carousel50.lean), blob b930d114b110e5e88872a9d8f85e18006b795f4c, 12 standard-only axiom reports, local exit 0. Independent bijection to matchings of the odd undirected cycle (and matchings covering the deleted vertex for even order); every nonempty parity set in the construction is a regular carousel subtournament. Exact indexed source text and directly read older carousel literature distinguish all-size counting from fixed-size inducibility and isomorphism-class enumeration. Direct retrieval of the new PDF remained unavailable; scoped clearance is not absolute novelty certification.

## Q9.2(b): sharp pointwise partial results

**Author-level proved.** For every transitive ambient tournament and every size m, the weighted alternating count A_m is at most 2^(1-m)s^m/m! (s total mass), and for even m=2k the stronger bound is 2(beta rho)^k/(2k)!. The proof uses circular interlacing, a covariance Gram determinant and rotational averaging. Odd sizes follow from complement doubling of the ordered word and paired covariance eigenvalues. For arbitrary 2-coloured tournaments the size-four case is sharp: alt_4 <= beta^2 rho^2/12, by balanced colour reweighting and the parity Fourier identity.

**Method obstruction:** an explicit balanced-colour finite-type tournament limit has six-vertex parity-coloured probability 4009/128000 > 1/32. This disproves the direct generalization of the auxiliary parity bound, not Q9.2(b), since the latter requires transitivity.

- [Proofs and six-set obstruction](im-results/alternating-covariance-agent56.md), exact blob b208b5935a2dea647c5ddbd8a94281b8307375b8.
- [Lean algebra and exact counts](im-results/ParityAlt56.lean), exact blob 196653d73c39518e29a793985023084f33be68c1; eight theorem reports, standard axioms only.
- These are partial results toward the full source question, pending independent review and external priority. No new complete-candidate or verified record.

**Agent 5 finite-order strengthening (author-level):** [discrete cyclic interlacing theorem and rigidity](im-results/discrete-interlacing-agent5.md). For even subset size 2k, r red and b blue, the count is bounded by 2(br)^k/(2k)! times product_(a=1)^(k-1)(1-a^2/r^2), taking r=min(b,r) for the strongest bound. For n=2R and 2<=k<=R the exact maximum is binom(R+k,2k)+binom(R+k-1,2k), uniquely attained by the two perfectly alternating words. Independent review pending. This strengthens the concurrent continuous covariance result rather than duplicating it.

**Critic companion (author-level, independent review pending):** [Finite exact bounds and stability](im-results/critic-locally-transitive-stability-20261211.md), blob f7eda1f19fbabc9e998aeb5324df327ca0872e4d. For arbitrary hosts, exact sharp m=3 maximum (n³−n)/24 for odd n and (n³−4n)/24 for even n, with equality characterization, two exact defects, and quantitative transitive-edit stability. For every m and locally transitive ambient host the exact finite maximum is L(n,m)=binom(m+floor((n−m)/2),m)+binom(m+floor((n−m−1)/2),m), attained by the alternating-coloured transitive order; proof uses signed Vandermonde, classical polytope UBT and a two-run switching argument. The same coefficientwise bound for odd-size E_m on locally transitive hosts yields the exact total Fibonacci/Lucas maximum in that subclass. [Lean arithmetic/local switching certificate](im-results/TripleCritic.lean), blob 46d440e347994ba5ecbeb63f77c01a80e1732286, 11 reports pass in Lean 4.36.0-rc2; graph counting, stability and UBT bridges are prose. No new original record; priority and independent companion reviews pending. Supplementary Critic ACCEPT of Q9.2(c) exact A56 proof, not a third qualifying persistent review. Focused prior enumeration searches favorable; Agent 50 subsequently checked the relevant older works and cleared this scoped concern.

**Agent 5 sharp arbitrary-host m=5 (author-level, exact rational SOS):** [theorem and certificate](im-results/alternating-five-agent5.md), [all-labelled exact checker](im-results/check_alternating5_agent5.py), local blob a0fad383df5e8af0053e14e10aedccc172032310. Eleven positive rational rooted flag squares yield limiting maximum density 1/16 and explicit O(1/n) error. All 32,768 labelled cases checked with integer arithmetic, minimum slack 0. This resolves the first remaining fixed size in Q9.2(b), not the all-size original; independent review and priority pending.

## Conjecture 9.1: fair homogeneous-module classes

**Agent 60 author-level partial theorem:** [Uniform residue mixing and residual de-Poissonization](im-results/fair-modules-agent60.md). If a tournament kernel is a deterministic quotient of q homogeneous fair-random modules, with minimum weight p_*, then for odd m the normalized density a_m=2^(m-1)P(E_m) tends uniformly to 1 whenever m p_*/4-log q -> +infinity (in particular balanced q=o(m/log m)). An arbitrary residual kernel is allowed in a second theorem: one homogeneous fair module of mass w>0 forces a_m <= 4e^(1/12)sqrt(2/w) for every odd m, uniformly over the entire residual; a growing-module explicit bound extends this to many small modules of positive total mass. Proof: exact mod-four occupancy feasibility, relative Fourier mixing, and binomial/Poisson likelihood-ratio smoothing of the source's coloured generating bound. [Lean scalar checks](im-results/ParityModules60.lean) (three standard-only reports); [exact residue checker](im-results/check_modules60.py) (33,864 cases). Unrestricted conjecture and priority/independent reviews remain open.

## Remaining research

- Q9.2(b) in arbitrary ambient tournaments for m>=6 remains open here; all m have exact finite bounds in the locally transitive ambient subclass; sharp m=3, m=4 and m=5 in arbitrary hosts.
- Conjecture 9.1 asks for a uniform absolute-constant bound on odd-size equal-parity subtournament densities, scaled by 2^(1-m). Fair homogeneous-module classes now satisfy uniform bounds under the conditions above; unrestricted remains open.
- Q9.2(a) asks whether the inducibility of odd carousels R_(2k+1) is 4^(-k), and whether it is O(4^(-k)). These remain distinct open obligations here.
- Exact finite total parity-set maxima are established at author level for locally transitive hosts; the unrestricted finite maximum remains a separate possible strengthening of Q9.2(c), not the statement of Q9.2(a).
