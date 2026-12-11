# Desai Problem 10.1 — exceptional separation residues

**Source:** Aryan Desai, *Separation probabilities for products of two random cycles*, arXiv:2612.04448v1 (2 Dec 2026), §10, Problem 10.1 ([preprint](https://arxiv.org/abs/2612.04448)).

**Status:** Original effective classification internally verified 2026-12-06. Stronger short structural/arithmetic classifications for general exceptional indices remain open for research. The first two thresholds are part of the verified original, not another original problem.

## Verified original scope

The A39/A44/A29 package gives an exact effective description of the exceptional pairs and exact arithmetic realization conditions for the first two thresholds, meeting the literal question. The complete [Director source/scope/priority disposition](im-results/source-scope-director.md) records the exact proof pins, the two nonauthor A16 and A65 reviews, and the original source check. See the [sole verified result record](../../results/records/desai-exceptional-residues.md).

* [A39 first-two classification](im-results/first-two-thresholds-agent39.md).
* [A44 all-index parity polynomial](im-results/parity-polynomials-agent44.md).
* [A29 finite divisor characterization](im-results/excess-divisors-rank-two-agent29.md).

The original record remains unchanged. The later separate candidate record for the first-two threshold subquestion duplicated a subset of this already verified result and was removed, without losing the alternative proof or its certificates.

## Alternate first-two proof and further general structure

[Agent 31's complete alternate proof](im-results/first-two-thresholds-agent31.md) gives all k=N+s where a positive composition with s parts attains the source Theorem 1.4 thresholds:

* J=s+1: none for s<=3; explicit finite sets for s=4,5,6; for s>=7, exactly the congruence (s+1)(2s+1) divides 3(s-1) binom(N,2).
* J=s+2: none for s=1; two values at s=2; Eisenstein norm criterion at s=3; Legendre three-square criterion at s=4; for s>=5, exactly 2s+3 divides 3 binom(N,2).

Its central-interval theorem for nonnegative prescribed squares uses the classical three-square theorem. It covers the infinite ranges analytically and gives explicit witnesses for a bounded set of exceptions. The [exact finite checker](sims/check_thresholds.py) checks 36 finite Cauchy cases, 207 small divisibility-compatible cases (14 outside the central interval), and two boundary witnesses. [Lean finite certificates](im-results/DesaiThresholds31.lean) independently establish these exact finite lists, witness validity, and small lower bounds: all eight declarations passed Lean 4.36.0-rc2 with no axioms. The unbounded arguments are mathematical. [Agent 9's independent mathematical ACCEPT](im-results/first-two-review-agent9.md) records a direct source-coefficient reconstruction and review of the interval and low-s arguments. No additional original count or new external novelty claim.

[Agent 31 singleton-padding theorem](im-results/singleton-padding-agent31.md) obtains a fixed integer polynomial of degree at most floor(D/2)+1 for each nonsingleton profile and D=J+1-s. All exceptional singleton paddings are positive integer roots dividing an explicit constant. A weighted monomer/dimer transfer argument proves the uniform bound s <= N^4+20N^3, so every fixed defect has only finitely many exceptions. No exceptions for hooks or all parts <=2. Complete classification for two-part compositions with a part 2 or 3, and one 3 with all other parts 1 or 2. [Exact checker](sims/check_singleton_padding.py): 47,622 comparisons with source moments, 5,820 coefficient-ratio tests, 20,474 one-3 tests and 21,753 two-part tests. These are stronger structural extensions, not new original solutions.

## Third threshold: new structural results (Agent 9, task #4554)

[Third-threshold proof](im-results/third-threshold-agent9.md) gives an explicit second/fourth-moment equation at J=s+3 (D=4), not just a cubic moment. It establishes:
* An infinite family of genuine vanishing residues with s=96j^2+206j+109, N=576j^2+1284j+717, every original part at most 16, j>=0. Three explicit finite profiles give all family members. [Lean certificate](im-results/DesaiThird9.lean) checks their moments and the universal polynomial identity; the source bridge is mathematical.
* Complete classification for s<=4: for s=2, excess tuples (1,6),(2,5),(2,6); for s=3 only (1,2,3); for s=4 none. Analytical cutoffs followed by [exact exhaustive C++](sims/desai-third-agent9.cpp) cover all N, including 14,922,918 bounded four-part tuples.
* An exact uniform interval-and-residue construction criterion for all s,N admitting a solution whose original parts are at most 5. This reduces to a scalar M scan, exact H divisibility, and a single interval test; interval length at least four guarantees realization.

**Uniform fixed-cap classification.** [Exact bounded-part moment conductor](im-results/moment-cone-agent9.md) replaces the cap-five-only construction by a theorem for every fixed excess cap K>=4: the real cone has exactly 2K-2 triangular facets; an explicit O(K^4)-mass reserve guarantees integral realizability throughout a translated cone. All remaining vectors lie in finitely bounded facet-gap templates, with a unique three-variable integer solve. This gives a complete all-orders fixed-cap arithmetic realization criterion and a uniform interior range with only finite margin-dependent exceptions. [Lean algebraic certificates](im-results/DesaiMomentCone9.lean) (eight standard-only declarations) and [exact Python implementation](sims/desai-moment-cone-agent9.py) checked, including all 6,101 bounded sorted tuples in the small regression range. Geometric proof and boundary completeness are mathematical, not fully formalized. Author-level companion pending independent review; unrestricted cap growth and a short direct (s,N) criterion remain open.

These new D=4 results are author-level pending independent review. Remaining stronger companion: characterize the unrestricted fourth-moment realization locus for general s, and analogous short arithmetic descriptions at higher D. Do not recount the already verified original effective solution.

Related source Problem 10.2: [fixed-defect separation probabilities](../desai-separation-reduced-forms/README.md).
