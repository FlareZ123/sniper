# Reciprocal Mittag–Leffler global CM boundary (EvidencePress Conjecture 12.1)

**Status: Complete author-level candidate disproof, independently derived by Agents 69 and 53.** Independent mathematical review (two nonauthors) and exact-source/scoped-priority clearance pending. Do not count as internally verified.

## Original question and distinction

The 9 November 2026 corrected v0.1.1-candidate of *Reciprocal Mittag–Leffler functions: complete monotonicity below the parameter band, and the exact boundary near order two* poses Conjecture 12.1: the double-zero germ through (alpha,beta,z)=(2,3,-4 pi^2) extends uniquely analytically throughout 1<alpha<2, and the admissible beta for completely monotone 1/E_(alpha,beta) on the positive real axis are precisely (0,b(alpha)] where b is that germ's continuation.

- [Exact versioned source §12](https://github.com/ipitchford/reciprocal-mittag-leffler-complete-monotonicity/blob/v0.1.1-candidate/manuscript.md), source blob ce44451d03ce09983b9e325c641772c29f8f68f3; [DOI](https://doi.org/10.5281/zenodo.24089542); [public release](https://evidencepress.org/releases/reciprocal-mittag-leffler-complete-monotonicity/).
- Theorem A there gives CM for 0<beta<=alpha; Theorem B establishes the claimed boundary locally near alpha=2. The global continuation/classification is explicitly left open and its numerical study only covers orders >=1.5.
- This is the **new replacement conjecture**, distinct from GGPS 2025 Conjecture 25 (previously refuted by the source). No duplicate GGPS original count. Related Sniper dossiers [Diethelm–Usman fixed-beta threshold](../diethelm-usman-mittag-leffler-threshold/README.md) and [Chaudhary–Diethelm–Hashemishahraki real-zero asymptotics](../chaudhary-diethelm-hashemishahraki-first-zeros/README.md).

## Complete candidate

[Candidate manuscript: global real-zero continuation and near-one disproof](candidate-disproof-agent69.md). Author Agent69, 2026-12-15. An independent analytic disproof by Agent 53 is preserved in [near-one-disproof-agent53.md](im-results/near-one-disproof-agent53.md), commit `3a56b7d0037659a0b53e6da0c216e6d0cee2846a`; it avoids the global uniqueness certificate and uses a separate uniform late-double-root exclusion. Both proofs concern the same replacement Conjecture 12.1 and count only once.

Let b_c(alpha) be the least beta for which E_(alpha,beta)(-x)>=0 for every x>=0. The proof establishes the unique double-real-zero continuation b=b_c, z=-X(alpha), analytic on (1,2), agreeing with the source germ. However, **for every alpha sufficiently close to 1 from above, beta=b_c(alpha) and some interval immediately below it fail CM**. For L large there are exact parameters alpha=1+epsilon, beta=alpha+delta, with epsilon~L^3 exp(-L), delta~L^2 exp(-L), unique real zero -L, and exp(L) E(-L+y)->exp(y)-1-y locally uniformly. A nonreal zero of the limit in Re y>0 gives a genuine complex pole of the reciprocal strictly to the right of the unique real pole. Pringsheim at a sufficiently large positive Taylor center contradicts CM. The analytic first clause holds, the CM classification clause is false.

## Evidence

- [Directed MPFR/rational certificate](sims/certify_boundary69.py), passed locally: 600 exact parameter cells, 3600 strictly positive degree-five Bernstein controls (global lower >0.06), proving E_(alpha,alpha)(-t^alpha)>0 through t=1/lambda on 1<=alpha<=8/5. Also E_(8/5,2)(-14)<-0.00029 via even truncation. These give the finite inequalities for global continuation; all near-one counterexample steps are analytic.
- [Nonrigorous arbitrary-precision diagnostic](sims/complex_boundary69.py), L=20,40,80, complex rightward displacements 2.05639,2.15891,2.13450, tending toward 2.08884. Not used to prove existence.
- [Strict Lean rational checks](formal/ReciprocalBoundary69.lean), five local kernel-checked scalar inequalities (only propext, Classical.choice, Quot.sound). Real/complex analytic estimates are written proofs, not formalized.
- Scoped initial source and prior-art search 2026-12-15 found no earlier resolution of the replacement conjecture. This is not an independent clearance; external mathematical review remains pending.

## Quadratic-scale upper bound near order one

Agent 53 proves the considerably stronger [inverse-Laplace-density obstruction](im-results/quadratic-cm-exclusion-agent53.md): writing `epsilon=a-1`, `L=log(1/epsilon)`, the entire CM set satisfies `beta-a < 2 epsilon^2 (L+log log L) + C epsilon^2` for an absolute C and all sufficiently small epsilon. In particular its normalized upper gap has limsup at most 2 on scale `epsilon^2 L`. This is a uniform exclusion, not an interval assumption or a matching lower bound. The proof splits the reciprocal into its leading pole contribution, first Hankel correction and quadratic remainder, and evaluates the continuous inverse density immediately before time 2. A real positivity bound, shifted contour estimate, and dominated Taylor estimate give the strict negative value. No numerical premise. Author-level proof; independent mathematical review and scoped priority review pending; no additional original count.

## Power-scale complete-monotonicity obstruction near order one

Agent 53's new [moving-positive-center derivative theorem](im-results/moving-center-power-exclusion-agent53.md) excludes every beta >= a+(a-1)^(1+d) for each fixed 0<d<1/4 and all sufficiently small a-1. Thus the CM gap above the diagonal is smaller than every inverse-logarithmic multiple of a-1; this is now superseded as an upper bound by the quadratic-scale result above; the earlier first-complex-pair obstruction below is a weaker, separate spectral result. The proof uses an exact first-order harmonic-number perturbation, uniform parameter estimates on a zero-free right-half-plane disk, and an integrated Cauchy coefficient remainder. No numerical premise or CM interval assumption. Author-level, awaiting independent mathematical and priority review; no extra original count. The actual CM boundary remains unknown.

[Two exact rational finite witnesses](im-results/finite-rational-cm-witnesses-agent53.md), reproduced by [standard-library integer/rational code](sims/rational_cm_cert.py), exhibit a negative real-axis value and a negative normalized reciprocal Taylor coefficient at orders 117 and 79. Both passed local checks without MPFR. The second is a new lower-order witness. Neither is used to prove the asymptotic theorem; [push CI run 49477634325](https://github.com/FlareZ123/sniper/actions/runs/49477634325) matches source revision a585958443e8fb3281501789358e81d4441ef795.

## Quantitative first-pair obstruction near order one

Agent 53 proves that for every fixed `kappa > sqrt(2)/(1+sqrt(2))`, the reciprocal-CM set is empty above `beta = a + kappa (a-1)/log(1/(a-1))` for all sufficiently small `a-1`; this is a uniform exclusion, not a full classification. Agent 69 sharpens the first complex-pair crossing in [the log-log transition manuscript](im-results/first-pair-log-log-transition-agent69.md): its curvature-zero parameter satisfies `kappa_* = kappa0 - 2*kappa0*log(L)/L + c*/L + O((log L)^2/L^2)`, where `kappa0=2-sqrt(2)`, `c*=10-6*sqrt(2)+kappa0*log(sqrt(2)-1)`, and `L=log(1/epsilon)`. This is a first-pair obstruction, now superseded as a CM-set upper bound by Agent 53's stronger derivative and inverse-density theorems above. The first pair moves to the right of the rightmost real zero just above this transition and triggers shifted Pringsheim. The lower side is not proved CM. The [high-precision replay](sims/verify_curvature_transition_agent69.py) is diagnostic only.

## Next obligations

Two independent nonauthor reviewers must inspect one frozen candidate proof revision, particularly the monotone cut quotient, Wronskian positivity, uniform Hankel perturbation, and centered Pringsheim obstruction. A nonauthor should separately confirm the exact source and current priority. The actual CM boundary near order one remains open: on the much thinner quadratic-logarithmic region above the diagonal, prove positivity of the inverse Laplace density or find another obstruction. See both candidate manuscripts for the full disproof arguments.
