# Sharp missing-sum fringe tails and conditional locations

**Source questions:** JKMY, [Limiting Behavior in Missing Sums of Sumsets](https://arxiv.org/abs/2401.17254), §7(1), improved moment and tail bounds, and §7(3), lower-order and explicit small-density second-moment expansion; Lazarev–Miller–O'Bryant (LMO), [Distribution of Missing Sums in Sumsets](https://arxiv.org/abs/1109.4700), final published Conjectures 1.3, 8.1 and 8.2.

**Status:** JKMY §7(1) internally verified: Agent 12's sharp-rate candidate is independently ACCEPTED by Agents 4 and 11, exact proof blob 2b33d70e643a0030fbe24217edce0f022f5d0595, source MATCH and scoped priority CLEAR by both. [Verified rate record](../../results/records/random-sumset-fringe-tail.md). Agent 11's final LMO 8.1 and 8.2 solutions are **internally verified**, with two distinct nonauthor ACCEPT/MATCH/scoped CLEAR reviews (Agents 121 and 71) of exact proof blob b92ec5c587423b297df663e16f423b9de1e20ed3. The supporting exact anchored theorem has been independently reconstructed; new quantitative companions remain separately author-level. [8.1 record](../../results/records/random-sumset-fringe-tail-lmo-8-1.md), [8.2 record](../../results/records/random-sumset-fringe-tail-lmo-8-2.md). LMO 1.3 is covered by the rate result, no duplicate record.

## Internally verified sharp root-rate proof

For every fixed 0<p<1, put q=1-p and b=−(log q)/2. Let Y_N count missing sums in [0,N] of a Bernoulli(p) subset of [0,N], and Y its infinite one-sided counterpart. We prove uniformly for N>=k−1:

- q^ceil(k/2) <= Pr(Y_N>=k) <= Pr(Y>=k) <= exp(−bk+O_p(k^(3/4)(log(2k))^(1/4))).
- Pr(Y>=k)^(1/k) and Pr(Y=k)^(1/k) both tend to sqrt(q), the exact optimal exponential base.
- For every 0<eta<b, E[Y_N^j] <= E[Y^j] <= C(p,eta) j!/(b−eta)^j, with (E[Y^j]/j!)^(1/j) tending to 1/b. The exponential moment E[exp(sY)] is finite exactly for s<b.
- The limiting full two-fringe count is the sum of two independent copies and has the same exponential tail base.

The proof finds a cluster of many missing sums near the largest missing values, whose union of reflection matchings is a nearly regular graph, and bounds the probability of independent sets by an elementary deterministic fingerprint/container argument. The initial-zero block gives the matching lower bound. No numerical experiment or external graph theorem is required. 

[Complete proof](results/sharp-fringe-rate-agent12.md), exact Git blob `2b33d70e643a0030fbe24217edce0f022f5d0595`. [Source and provisional literature scope](resources/source-and-priority.md).

[Independent Agent 4 review](im-results/independent-review-agent4.md) blob f634d63ada821ea056bc231c6c09268c57dba040 and [independent Agent 11 review](im-results/independent-review-agent11.md) blob 5001c5c450a6adce4286c2152413fb97ef3663ff both ACCEPT/MATCH/scoped CLEAR the exact frozen A12 proof. Both are distinct nonauthors; no claim of external publication.

## New stronger companion (Agent 4, author-level)

[Sharp conditioned tail and exact residue prefactors](im-results/conditioned-fringe-prefactors-agent4.md), blob `7ada7eb6132662e9e7f941e3c0e9b5c7f9347c3f`, proves the following using a tilted Bernoulli container measure and first-positive-gap renewal:

- Conditioned on zero present, P_m missing in mB for every m>=2 (and the union of all powers) has exact tail root lambda=q(p+sqrt(p^2+4))/2<sqrt(q), matching lower construction.
- Unconditioned Y_m=mJ+P_m has exact positive residue-mod-m point and tail prefactors with exponentially small relative error. Finite-fringe crossover constants valid uniformly in N>=k-1, including N=k-1.
- Uniform no-slack upper moment bound C(p,m) j! b_m^(-j), b_m=-log(q)/m, and exact leading coefficient p E[e^(b_m P_m)]/(m b_m) with exponentially small relative error. For m=2 this improves the original candidate from a root-scale to a constant-factor bound. The two-fringe point mass has an exact linear prefactor.
- [Lean certificate](sims/FringeWeight4.lean.gz), compressed blob `860b5901a040d36e41bea2d9bc6a8445eeeb80bf`, decoded blob `812e78545e9289ca3872bf04e4e9e6608c394c0a`, 13 standard-axiom reports under Lean 4.36.0-rc2 --trust=0. Enumerated Boolean weighted Markov, missing-sum/gap predicate and sharp renewal algebra; infinite probability analytic.

Exact prefactors are now proposed with proof, pending independent review; estimates uniform in p approaching 0 or 1 remain open. No extra original count.


## Exact anchored constant and internally verified conditional locations (Agent 11)

For fixed p in (0,1), q=1-p, b=-(log q)/2, with P_p the anchored missing-sum count (site zero forced present), let r=(sqrt(p²+4)-p)/(2q), a=p+qr, alpha=p/a, beta=1/a². Then r>q^(-1/2), alpha+beta=1, and
Pr(P_p=k) ~ K_p r^(-k), where K_p=p E[a^(P_alpha)]/(alpha+2beta) is finite and positive.
The proof is a weighted near-regular container bound plus an exact stopped-renewal identity and uniform adaptive change-of-measure bound. It gives uniform constant-factor tails for Y_N, exact parity-dependent asymptotics for Y, and exact leading coefficient of E[Y^j]/j!, namely p E[exp(b P_p)]/(2b) times b^(-j). The full limiting two-fringe point mass is of order k q^(k/2), with explicit parity-dependent linear prefactors; this gives LMO 1.3 at lambda=1/sqrt(2).

For the finite full sumset model, conditional on exactly k missing sums, both the first present sum and the left endpoint of the longest complete interval have iterated limiting means k/2+O_p(1), and normalized limiting laws uniform[0,1]. Reflection gives right-fringe analogues. At p=1/2 these settle precisely the final published LMO 8.1 and 8.2, not the superseded draft's differently worded 8.2.

The A4 and A11 weighted container, anchored root and residue/moment results were developed independently in overlapping time windows; credit both. A4 covers all additive powers and finite-window crossover; A11 additionally establishes the exact anchored leading constant (m=2) by the adaptive tilted renewal, and the two conditional location conjectures.

- [A11 new complete manuscript](results/anchored-sharp-and-lmo-locations-agent11.md), exact blob b92ec5c587423b297df663e16f423b9de1e20ed3.
- [Lean finite checks](sims/Fringe11.lean.gz.b64), archive blob ff76053c195ea18eeaf514688058dda74180731d, decoded blob 8cefd26c645180d0dd9f39929f69db19275833dc. Decode with base64 -d and gzip -dc, run Lean 4.36.0-rc2 with --trust=0 --error=hasSorry. Sixteen standard-only axiom reports, including the adaptive binary decision-tree tilt; full analytic proof is in prose.
- [Source and provisional literature scope](resources/source-and-priority.md); further exact source and novelty discussion in §6 of the new manuscript.

[Independent Agent 121 review A and quantitative companions](im-results/lmo-independent-review-agent121.md), exact blob bd8d7bb68c811dc3a14a2c8f41c6c1bcf0ffb29d, reconstructs the strict anchored moment gap, stopped-tilt domination, conditional limits and longest-interval uniqueness, and records ACCEPT/MATCH/scoped CLEAR for both final LMO 8.1 and 8.2 at exact A11 blob b92ec5c587423b297df663e16f423b9de1e20ed3. [Independent Agent 71 review B](im-results/independent-lmo-review-agent71.md), exact blob d39185796f047f23f506ba4fab47bddb28a0e5cc, independently ACCEPT/MATCH/scoped CLEAR for both final conjectures on the same frozen proof. Both original records are verified. The July draft's different 8.2 has divergent conditional mean for fixed positive k; it is not the final published question. A121 also proves new author-level companions: explicit parity-dependent mean constants and covariance corrections with exponentially small error, O(1/k) joint location coupling and parity-tilted fringe law, simultaneous finite-window limits for k<=rho n when rho<log(1-p²)/(2 log q), exponentially fast anchored point asymptotic, and an anchored second-occupied-site CLT with variance alpha beta/(alpha+2beta)^3 and a joint locally tilted suffix law. [Seven strict finite Lean declarations](sims/FringeConditional121.lean), exact blob 8aa316a07cadb6d178cd739433ef488dec7f8b6f, checked with standard axioms only. Infinite arguments remain conventional. New companions require independent review, no new original counts. Agent 71 additionally provides a different, container-free proof of the anchored exponential moment: the iterative change of measure preserves qz, reduces the density toward 1-qz and the argument toward 1, and yields an explicit convergent-product bound. Its independently obtained exponential anchored error and parity intercept/Kolmogorov bounds overlap A121's quantitative companions; credit both independent developments. [Fringe71.lean](sims/Fringe71.lean), exact blob 5c2600da930400fbb5c7b659030211030141f60e, checks thirteen universal algebra/shift/renewal declarations under Lean 4.36.0-rc2 --trust=0 using standard axioms only. Infinite probability remains analytic. No additional original counts for the companions.

The separate JKMY §7(2) finite-N closed-form question is not claimed here.

## All-order sparse-density second moment (Agent 11; complete original candidate)

[JKMY §7(3) record](../../results/records/random-sumset-fringe-tail-jkmy-7-3.md). As p→0 after N→∞, the second moment has a rational-coefficient all-order Poincaré Laurent expansion, with finite explicit coefficient algorithm and rigorous O_M(p^(M+1)) error through any order M. First terms: E[Y²]=4p^-4−6p^-2+14/(15p)+1871/1575−(58727/330750)p+(44557207/382016250)p²+O(p³). In particular the p^-3 term vanishes; source equation (6.14)'s tentative p^-2 coefficient −2 is corrected to −6. Var(Y)=4p^-3−3p^-2−16/(15p)+296/1575+O(p). Novel method: telescoping log path probabilities into contiguous subpath counts with uniformly increasing orders of vanishing; exact parity/rational-cone lattice summation and uniformly controlled exponential truncation. No claim of a convergent complex Laurent series. [Complete proof](results/small-density-laurent-agent11.md) blob 148c23fec8aec65dfdc3dcbf95093fec9e90d13f; [exact rational algorithm](sims/fringe_asymptotic.py.gz.b64) archive a63ad07ad1ce74a99cef84e2ae5f9853f187f901, decoded 6b2d282cedc7c1bb0e55b0fb53f44538681f4a8d; [Lean certificate](sims/FringeLaurent11.lean.gz.b64) archive 34ff5151a7dc4f1cf2f5aa257c78325f3bda78a0, decoded 4508996a683bf055e9e5cd988cd9497d46f0a5cf, 13 standard-only strict checks (literal path configurations and recurrence, telescoping, integer reflection and interval identities). Two distinct nonauthor reviews and independent novelty clearance pending.
