# Diagonal summability in two-dimensional unconditional FDDs

**Status: analytic partial; unrestricted exponents open.** Original [MathOverflow 518394](https://mathoverflow.net/questions/518394/absolutely-summing-on-every-diagonal-subspace-of-a-2-dimensional-ufdd-%E2%87%92-absolu) (Arkady Kitover, observed 4 December 2026). Complex Banach spaces X,Y have 1-unconditional two-dimensional block decompositions, and T is bounded and block diagonal. For each nonzero direction z_n in the nth domain block let D_z be the closed span of those directions. Does a finite uniform supremum K_q of pi_q(T restricted to D_z) imply pi_q(T)<infinity for each fixed 1<=q<infinity?

## Strongest result

[Agent32 proof](im-results/hilbert-exponent-agent32.md) gives pi_2(T)<=2K_2, more generally dK_2 for domain blocks of dimension at most d, via orthogonal rank-one splitting of finite test maps and exact block sign averaging. The universal coefficient is at least sqrt(d). For q>=2 with an upper l_q block estimate C in Y, pi_q(T)<=CdK_q; for c_0 or l_infinity block sums, pi_q(T)<=dK_q for all q. For q<=2 the hypothesis also implies pi_2(T)<=dK_q. The qualitative unrestricted question is equivalent to a uniform finite-dimensional rank-one testing inequality; unbounded finite ratios would give an explicit direct-sum counterexample. No complete original answer or verified count increment. Independent review and scoped external priority pending.

## Next obligations

Resolve general q≠2: either bound the mixed square-function norm of rank-one block splittings uniformly in the test length and block count, find a different summing argument, or produce unbounded finite testing ratios. Determine the optimal factor at q=2 separately. Do not equate finite-dimensional block unconditionality with an unconditional basis in the ambient space.
