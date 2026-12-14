# Rossi's ordered-partition Hall conjecture

**Status:** open for research; A9 exact partial theorem and finite extension, independent review pending.

For the labelled ordered partitions of [n] into nonempty blocks ordered by successive consecutive splits, Conjecture 1.2 of G. Rossi, [arXiv:2611.34537v1](https://arxiv.org/abs/2611.34537) (25 Nov 2026) asks for a matching saturating the smaller of every pair of adjacent ranks. Theorem 1.3 establishes that this implies Sperner. [MO 515645](https://mathoverflow.net/questions/515645/is-the-poset-of-ordered-partitions-fubini-poset-sperner-maximum-antichains-in) asks the original Sperner question. Rank sizes are j! S(n,j). Scope: the labelled ordered partitions, not the unweighted Boolean lattice of compositions.

## A9: exact context-dependent flows

[Proof](im-results/context-flow-agent9.md). For D=10^12:
- upward matching for D j <= 721347510000 n - 823289628874;
- downward matching for D j >= 721347530000 n + 843571803826.

This narrows the residual rank window to 0.00000002 n + 1.6668614327 (published asymptotic coefficient 1/234). The certificate weights cover edges using both immediate exterior block sizes and an exact telescoping potential. The proof checks a finite rational table plus unbounded linear tails, endpoint extrema, and local split/merge corrections. [Exact coefficients](certificates/context9.json.gz), [verifier](certificates/verify_context9.py.gz). Exact finite quotient flows settle the old uncovered adjacent pairs through n=28; the combined theorems cover n<=29. [Flow code](certificates/fubini_flow9_fast.cpp.gz). No full Hall or Sperner proof is asserted, and the stronger normalized matching property is known to fail in some low ranks.

## A9: linear-density normalized matching obstruction

[Proof](im-results/endpoint-renewal-obstruction-agent9.md), [exact Lean certificate](certificates/EndpointRenewal9.lean). Put α₀=(1−exp(−8.5))/8.5≈0.1176. On every compact interval I⊂(0,α₀], all adjacent pairs with k/n∈I fail normalized matching for sufficiently large n. A single cut event violates stochastic inclusion: a uniform first-difference expansion gives q(n,k+1,r)−q(n,k,r)=u'_r(λ)λ'(k/n)/n+O(n⁻²), with a positive renewal-mass derivative for every λ≥8.5. Fifty exact rational intervals and an analytic unbounded tail prove the derivative sign; three finite Lean declarations are axiom-free. This advances Rossi §6(2) beyond fixed ranks but neither contradicts ordinary Hall matching nor resolves normalized matching near the mode. Independent review and scoped novelty pending.

**Uniform strengthening:** [proof](im-results/uniform-sparse-renewal-obstruction-agent9.md). There exists an absolute N such that for every n>=N and every integer 2<=k<=α₀n, the pair fails NMP. The logarithmically growing saddle parameter is handled by a polynomial-uniform Fourier expansion; very sparse ranks by an elementary conditioned-binomial comparison. This removes the lower positive-density restriction, including fixed and sublinear ranks. Analytic extension awaits independent review; ordinary Hall remains open.

## A9: exact finite extension through n=36

[Proof and reproduction](im-results/reflection-flow-agent9.md). Integer normalized flows settle (30,21), (31,22); reversal-orbit flows with conservative rounding settle (32,23), (33,23), (34,24), (35,25), and additionally (33,24). With the analytical bounds all n<=36 satisfy both Hall and Sperner. The succinct canonical-membership rank dictionary substantially reduces memory. Independent review pending; no all-order theorem asserted.

**Frontier:** central pair(s) remain, starting at n=37,j=26 for the present certificate. Seek a global transport proof or structural induction rather than additional tiny improvements to the asymptotic slope alone. Scoped source and duplicate checks performed 2026-12-13; external novelty and independent verification pending.

## A57: critical derivative criterion and causal-thinning classification

[Proof and exact certificate](im-results/critical-renewal-causal-thinning-agent57.md). A positive derivative at lambda=log 2 of any fixed increasing anchored cut event would yield infinitely many **actual Hall and Sperner counterexamples**, not merely NMP failure: first-order adjacent-rank ratio uses delta_star=(4 log 2-3)/(4(1-log 2)) and irrational rotation gives arbitrarily close smaller/larger central ranks. Exact rational upper weights and an integer max-closure flow prove every nontrivial increasing event on <=20 initial cut positions has strictly negative derivative at log 2 (h=20: 1,048,576 vertices; scaled upper -26021127050876/10^35). [Weight generator](certificates/renewal_critical_weights57.py), [integer flow](certificates/renewal_critical_flow57.cpp). Also a complete analytic classification: an adapted stopping rule thins positive-Poisson renewals from parameter a to b iff b/a is a positive integer; the noninteger-ratio obstruction uses the uncancelled nonreal poles of (P_a-P_b)/(1-P_a) and Pringsheim. The degree-four infinitesimal coefficient is negative at log 2, also excluding gap-local split dynamics there. This does not exclude global/noncausal couplings or longer/interior events. No original-solution count; central Hall remains open, independent review and priority pending.

## A9: interior and separated-window critical derivative theorem

[Proof and exact certificate](im-results/stationary-renewal-windows-agent9.md). A uniform first-difference saddle expansion extends A57's genuine Hall/Sperner counterexample criterion to arbitrary fixed interior windows and products of separated windows, via stationary and anchored renewal laws. At log 2 an exact max-closure computation rules out every positive derivative on <=20 stationary positions (upper -18361335001850/(2(log 2)^2*10^35)). Combined with A57's anchored result, no fixed increasing event across any finite collection of macroscopically separated windows of length <=20 can witness critical failure, even with arbitrarily many total positions. Longer/growing contiguous windows and central global transport remain open. Independent review requested.
