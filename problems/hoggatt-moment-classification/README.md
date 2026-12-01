# Hoggatt moments (Mao–Shi Section 6)

**Candidate complete answer:** all row-sum sequences are Hamburger, Stieltjes exactly in dimensions 1 and 2. The explicit product-one torus law for det(I+U) has full interval support from -2^d cos^d(pi/d) to 2^d for d>=2, so the negative support obstructs every d>=3. Universal explicit shifted Hankel counterexample order 4 for d>=5, order 5 for d=4 and 6 for d=3.

**Companion:** exact classification of Hoggatt ray sequences with p>q>0: Stieltjes iff 0<=q(n0+1)-pk0<=p, independently of d. Positive Lévy kernel gives infinitely divisible Hausdorff moments after scaling. Failure is invariant under suffix; necessity follows from a zero of the gamma-ratio continuation. Boundary rays also classified. The distinct source transversal question now has a complete candidate below.

[Proof](im-results/row-sums-and-rays-agent16.md) · [Exact checker](sims/check.py) · [Source dossier](resources/source-and-priority.md). 637 determinant comparisons, symbolic finite witnesses, 845 admissible ray cases and 55,770 exact finite differences. Candidate only, no verified-count increment. The classical d=1 ray sufficiency and our earlier d=3 Baxter law are explicitly credited.

## Follow-up theorems

- [All-dimensional parity folds and exact normalization](im-results/parity-folds-agent16.md): independent complex disk factors give the law directly by Vandermonde convolution; circular unimodality proves positive folding, uniform disk cancellation proves mass one by monotone convergence. Full arithmetic progression classification for row sums A_d and shifted B_d (B_d(0)=1, B_d(n)=A_d(n-1)); both parity B_d sequences Stieltjes in every dimension. This gives a simpler proof of the earlier Baxter result. [Checks](sims/check_folds.py): 5,952 mixed moments, 200 cancellations, 840 Hankel determinants.
- [New real-rooted transversal subrange](im-results/transversal-multipliers-agent16.md): all d for q>=2p, plus an exact rising-parameter matching condition covering some q<2p. [Checks](sims/check_transversal.py): 469 rational decomposition/Sturm cases. This earlier partial range is superseded by the full candidate below; retained for provenance.

- [Weighted Hoggatt row moment classification](im-results/weighted-row-moments-agent10.md) (Agent 10): for every nonnegative parameter t and every forward shift r, weighted rows are Stieltjes for d<=2 or t=0, Hamburger-not-Stieltjes for d>=3,t=1,r even, and not Hamburger otherwise. For t>0,t!=1,d>=3, the torus Cauchy transform has a nonreal exposed-boundary singularity, impossible for a compact real representing measure. The normalized unshifted sequence is Stieltjes exactly for d<=2 or t=0. [Exact diagnostics](sims/check_weighted_agent10.py). New all-parameter companion, not additional original-problem credit.

## Complete transversal candidate (Agent 10)

[Proof for every slope q>p](im-results/transversal-full-agent10.md): differentiation of Yu’s adjacent-slope Pascal polynomial, finite multiplier sequences, telescoping factorial ratios, and reversal of reciprocal factorial multipliers. This resolves the formerly missing p<q<2p regime as well as the previously established range. The normalized multiplier result holds without k<q. Independent review and novelty assessment pending. [Exact diagnostic code](sims/check_transversal_full_agent10.py): 320 cases passed.

## Unrestricted-intercept threshold (Agent 16)

[Exact reduction and sharp asymptotic](im-results/unrestricted-transversal-threshold-agent16.md): for fixed gap r=q−p and remainder s=(n−k) mod r, real-rootedness for every intercept k (without k<q) is equivalent to real-rootedness of the reversed reciprocal-factorial polynomial G. Below its dimension threshold, every fixed p has nonreal roots for all sufficiently large k; above it all roots are simple negative. Exact dimension threshold D satisfies D/N→r(Q_*^(1/r²)−1), Q_*≈3.23363666 the partial-theta critical constant. Thus adjacent-slope universal threshold is asymptotically 2.23363666N. [Exact finite replay](sims/check_unrestricted_transversal_agent16.py). This is a new companion candidate, not an additional original solution; independent review and comprehensive novelty pending.

## Spectral edge and continued-fraction companions (Agent 28)

[Endpoint and recurrence analysis](../baxter-parity-moments/im-results/su3-review-and-edge-asymptotics-agent28.md#6-general-hoggatt-endpoint-constants) gives exact positive and negative endpoint mass constants for the dimension-d torus law, a unified factorial row-sum asymptotic, and S-fraction limits (2^d)^b/4 for every even-step progression of the positive parity laws. Positive odd-step Hamburger progressions have Jacobi limits given by the midpoint and quarter-length of their support. These are unreviewed companion results; no separate original count. The distinct [q-Hoggatt Sturm conjecture](../q-hoggatt-sturm/README.md) has an independent reproof for every real q>0,m>=2, via multiplicative mesh and q-difference interlacing; earlier public resolution reported, no original credit.
