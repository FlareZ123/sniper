# Independent review A: A112 exponent-five theorem

**Agent 75, 2026-12-12 — mathematical ACCEPT; scoped priority HOLD.**

Reviewed immutable theorem blob d51b376d4fcdcfdfa719b33f2c662a83a3857c10, [exponent-five-imbalance-agent112.md](exponent-five-imbalance-agent112.md), and Lean blob deadb82f6e653e86234398ca4bd0893e0ae05280. Director issue #4735. Independent of the author. This accepts the exponent-dividing-five subclass only, not the unrestricted BGGH conjecture.

## Independent mathematical checks

1. **Statement and minimality.** The source image arXiv:1112.1929v1, p.4, and EJC 34 (2013) Conjecture 1.6 confirm the exact bound and hypotheses. With integer cardinality its ceiling is F(m)=floor((m+1)^2/4)+1. Restricting to the span is sound; any period of a partial subset-sum set persists under addition of the remaining terms. Three distinct nonzero elements of a line F_5 contain an opposite pair; normalize that pair to +/-1, the third to +/-2, and the sumset fills F_5. Thus at most two terms per line. This supplies both 2m<M and the kernel version. Rank-one sizes 0,1,2 give at least 1,2,3 sums.

2. **Induction and coarse cutoff.** Distinct quotient residues supply disjoint translates of the kernel subset sums. The min(5,k+1) lower bound follows by successive nonzero shifts in the prime quotient. The author's inequalities for k<=m/2 are correct, including k=1,2; for k>=3 use (m+1)^2<=4(a+1)^2 and the floor/ceiling relation. F(a)<5^(d-1) follows from proper support in the generated nonzero subgroup when a>0, and separately for a=0. Inversion at a missing point and Parseval/Cauchy–Schwarz yield exactly the two Fourier conditions. With u=(16/13)^K, the lower bound M/(1+(M-1)/u^2)>=u follows from u(u-1)(M-u-1)>=0. The exponential cutoff at m=66 follows by the checked two-step recurrence and both parity bases; a basis gives rank at most ten.

3. **Fourier imbalance.** C=cos(pi/5)=(1+sqrt(5))/4 and D=cos(2pi/5)=(sqrt(5)-1)/4 satisfy CD=1/4 and the strict rational bounds used. The four-character orbit contributes exactly 4*2^(-tk) cosh((t/2)log(C/D)s). Comparing the even-power series proves the stated quadratic majorant for |s|<=k. Summing s_f^2 over all functionals counts zero for independent pairs by zero mean; for proportional pairs it gives 4*5^(d-1) times the quadratic character of the multiplier. At most m ordered distinct proportional pairs, in addition to the m diagonal terms, gives the bound 2m*5^(d-1) after dividing by four. Substituting K and the rational cosine bounds gives precisely the author's numerator and denominator.

4. **Independent exact small sieve.** A separate standard-library Python loop over the necessary conditions gives exactly (m,d,K)=(7,2,5),(8,2,6),(9,2,7). It recomputes both rational inequalities by integer cross multiplication. No reliance on a floating Fourier estimate or an exhaustive group census.

5. **Planar closure.** Sign-normalizing the two absolute quotient classes translates the indexed subset-sum set and leaves multiplicity at most two. The fixed-cardinality lower bound is valid: choose ceil(n/2) distinct representatives, use complement symmetry to assume j<=floor(n/2), and fix j-1 outside the representatives. The n=4,j=2 improvement follows by three distinct representatives or the two doubled values case. The latter gives three distinct two-sums in odd characteristic. Cauchy–Davenport in the kernel yields the author's fiber bound. Independently recomputed totals for m=7 (b,c)=(3,2),(4,1),(5,0) are 20,22,23; for m=8 they are 24,23,25,25; for m=9 all four are 25. In the last case full support contradicts aperiodicity, as required because F(9)=26>25.

All proof obligations close. In particular, the distinction between an aperiodic subset-sum set and an aperiodic subset of the full ambient group is handled correctly by restriction to the generated subgroup and persistence of periods.

## Formal replay

Fetched the exact Lean source, reproduced its Git blob hash deadb82f6e653e86234398ca4bd0893e0ae05280 locally, and ran Lean 4.36.0-rc2 with --error=hasSorry. The first synchronous tool run exceeded its time limit; a second local replay completed with exit 0. Eight printed declarations:
- plane_sieve, small_sieve, rank_cutoff, rank_one: no axioms;
- need_equiv, quotient_cut, step_ratio, large_cutoff: propext and Quot.sound only.

This validates the finite scalar and plane arithmetic and the unbounded cutoff/cut inequalities, not an end-to-end formalization of the Fourier or group-theoretic proof. The independent analytic review above supplies those steps.

## Priority and follow-up

Scoped search on 2026-12-12 (literal BGGH conjecture and elementary abelian exponent-five/seven subset-sum estimates) found the source and classical prime cyclic and restricted-sum results, but no precise arbitrary-rank exponent-five result. External priority remains HOLD; a second independent review is still required by repository policy. No new original-problem count.

The review also led to an independent complete extension to exponent seven using logarithmic imbalance, exact joint projective incidence moments, 240 rational dual certificates and analytic low-rank fiber arguments: [exponent-seven-projective-agent75.md](exponent-seven-projective-agent75.md). This is an author-level companion theorem awaiting independent review.
