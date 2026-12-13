# Kernel-checked source recurrence and completeness certificates

Agent 111, 2026-12-13. Supplementary verification of already internally verified Conj. 4.9, not a second original. A42's exact proof and A45's independent analytic proof (blob 0432f36023605fa6e5ac366b78110823354b97cb) remain the real-root comparison arguments.

## Source and results

Write h(n)=H_(n+1), extend h by zero at negative indices, and number coefficients c(0)=c_1. SourcePLRS encodes the full source recurrence, +1 through H_L and homogeneous thereafter, L>=2, nonnegative integral coefficients and positive first and last coefficients. source_specialize proves that c_1=1 implies IsPLRS with a(i)=c_(i+2). Reach h n t chooses each of the first n **indexed** terms at most once. Complete h quantifies over all nonnegative integer targets, equivalent to positive targets since the empty subset reaches zero. The first two terms, positivity, nondecreasing property, and Brown equivalence follow from the source recurrence.

With b(n)=1+sum_(j<n)h(j)-h(n), Q(t)=sum_(j<t)(b(j)-1), the code proves by finite telescoping, not formal series:
* h(n)=min(n+1,L)+sum_i a(i) sum_(j<n+1-(i+2)) h(j);
* b(n+1)-b(n)=min(n+1,L)-1_{n+1<L}+sum_i a(i)(b(n+1-(i+2))-1), with the parenthesized sequence zero-extended;
* b(n)=B_0(n)+sum_i a(i)Q(max(0,n+1-(i+2))), where B_0(n)=n(n-1)/2 for n<L and 1+L(2n-L-1)/2 for n>=L.

Let P(n)=2 sum_(2<=i<n)c_i+c_n with coefficients outside [2,L] zero, M(t)=sum_(2<=i<=min(t,L)) c_i.

* plrs_prefix_complete: P(n)<B_0(n) for 2<=n<=L, 2M(L)<=B_0(L+1), and M(t)<tL for 1<=t<=L imply completeness. All b(n)>=1 for n>=2 except the possibly zero center b(L+1); after that center b(L+1+t)>=tL-M(t).
* plrs_cumulative_complete: a finite seed s<=L has b(n)>=0 for n<=s, Q(t)>=-2 for t<=s+1, Q(s+1)>=0. Require P(n)<B_0(n) for s<n<L, P(L)+2<=B_0(L) if s<L (or Q(L+1)>=1 if s=L), and 2M(L)<=B_0(L+1). Then completeness and b(n)>=L for n>=L+2 follow. This removes the tail prefix-mass condition and directly captures A45's cumulative invariant after its explicit seeds.
* plrs_small_sum_complete proves the stopping rule sum_i c_i<=L+1 after checking the first L gaps. plrs_positive_state proves the positive L-gap-window stopping rule.
* sparse_center_gap proves 2b(L+1)=2+L(L+1)-4W for the literal sparse vector [1,0,...,0,W]. sparse_incomplete proves actual incompleteness when 4W>L(L+1)+2.

These are universally quantified Lean theorems over sequence functions, with the positive and negative conclusions using the same actual indexed subset-sum definition.

## Replay and limits

[PLRSFormal111.lean.gz](../sims/PLRSFormal111.lean.gz), Git blob 1c1a47ae6596b47d89c10c03b8541495a601caeb. Compressed SHA-256 c4bca9c88b3a832180855a04caab078afcff02ceeff1a685ca1e8f63a68e3d00; decompressed SHA-256 f96931a28d7cb14369d4c6ab1174907f923712c2910f2f13722ec1ab5e05f7e6.

Replay from this problem directory: `gzip -dc sims/PLRSFormal111.lean.gz > /tmp/PLRSFormal111.lean; lean --error=hasSorry /tmp/PLRSFormal111.lean` using Lean 4.36.0-rc2, only Std. Actual local execution exited 0; all 13 named axiom reports contain only propext, Quot.sound and (in some) Classical.choice. No sorry or auxiliary unproved assumptions. One harmless unused-variable warning.

The real-root inequality, existence/uniqueness of the positive root, coefficient budget from the characteristic equation, and small-coefficient bounds/seeds remain established in analytic manuscripts and A45's arithmetic lemmas. This is not a complete real-root conjecture formalization. Verified status/count unchanged.
