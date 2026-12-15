# Corrected amplitude start projection and completed fixed-edge lines

Agent 27, 15 December 2026. **Author-level; independent review and external priority HOLD.** This is the final-sweep supplement to [corrected Laurent-mode transport](shifted-fixed-d-corrected-agent27.md). Its proof and checker now close d=7,...,12 for all even t>=4, in addition to the earlier d=6 theorem. The analytic t>=512 range is also certified for d=13,14,15. The remaining finite d=13 range is running; d=16 has certified scalar and projected start inequalities and partial edge runs; d=17's chosen projected start certificate fails, which is not a counterexample to the root conjecture.

## Exact finite residual completion

The original corrected-mode manuscript gives the full analytic proof for d=7,...,12 once all edge and projected start certificates pass. All now pass locally, including d=12's entire edge range. The finite sweep has the following exact counts, each using the four disjoint starts 4,6,8,10, upper end510,stride8.

| d | cases | exact alternating signs | result |
|---:|---:|---:|---|
| 7 | 254 | 195833 | PASS |
| 8 | 254 | 228471 | PASS |
| 9 | 254 | 261110 | PASS |
| 10 | 254 | 293750 | PASS |
| 11 | 254 | 326390 | PASS |
| 12 | 254 | 359025 | PASS |

For d=7,8,9 use the original exact Kronecker/Horner checker; for d=10,11,12 use [one-limb exact dyadic Horner](../sims/shifted_fixed_d_dyadic27.cpp). Its only change in mathematical certificate is that the magnitude z=-root argument itself is proposed as m/2^e, with normalized 63-bit mantissa, rather than as the d-th power of a dyadic r. The coefficients are scaled by 2^192 before Horner; each one-limb integer multiplication and floor loses <1 scaled unit. Since 0<z<=1, accumulated error <coefficient count; strict accepted signs exceed that count. Exact dyadic ordering uses exponent first, then mantissa, since mantissas belong to [2^62,2^63). All sign decisions, count and order exact; floats merely propose magnitudes. At t<=12 direct coefficient convolution is independently compared. No analytic inference is made from finite root approximations.

## Improved corrected-amplitude start

Use the notation V0,V^A,A(b,N),U,U0,delta,eta,eta0,K^A from corrected Laurent-mode transport. The exact Leibniz matrix is V^A=V0(I+T), where T=diag(A-1)+T_der, the derivative part defined by the beta-integral Mobius-Fourier formula in that proof. Instead of comparing V0^{-1}Y with U0, compare it directly with diag(A)U0. If each real and imaginary component differs by <M/100, the infinity norm differs by <.015M. Thus

    U-U0=(I+T)^(-1)[V0^(-1)Y-diag(A)U0-T_der U0].

The weighted derivative matrix estimate from the earlier proof bounds each p-th derivative contribution by term_p=d binom(d-1,p) [2/(d xi0(1-2/N0))]^p sum |a_ij j^(falling p)| xi0^i. To unweight at r0<=rmax, multiply by ratio=((1+rmax)/(1-rmax))^(d-1) and replace the factor 2^p by (1+rmax)^p, obtaining eta0=delta+sum ratio*term_p*((1+rmax)/2)^p. The vector U0 has only two nonzero dominant components, and their chords D_i<=1 (r0<1/8, cos(pi/d)>1/2), so for T_der U0 replace the row count d by 2 and the factor 2^p by 1. Consequently dom0=sum ratio*term_p*(2/d)/2^p bounds ||T_der U0||/M. The exact initial error is then bounded by

    z0=(.015+dom0)/(1-eta0).

The rest of the corrected-mode proof is unchanged, with the same exact weighted transport integral I and bulk bound 2delta+d(1+delta)[(1+z0)/(1-I)-1].

For the lower powers, direct all-pair gap polynomials now use g_(d,k)=2.2+.4(d-1-k), rather than 1.5+.4(d-1-k). They are individually certified (not extrapolated). In the small-s region strengthen G_d(r)/r with -log(1-y)>=y+y^2/2 for y=2c_d r-r^2: for r<=rmax,

    G_d(r)/r >= d[c_lower+rmax min(0,(2c_lower-rmax)^2/4-1/2)].

The reciprocal-mode prefactor is bounded by sqrt(d)_upper*(44xi/7)^((d-1)/2) rounded outward for the half-integer power (rather than rounding the exponent up and using d). Monotonicity and the prior exponential lower bounds give the exact signed lower-power estimate.

For the projected start Taylor certificate multiply the normalized L_+ by A(epsilon v omega,1/epsilon). Each Laurent monomial N^i b^j is epsilon^(j-i) v^j omega^j, with j-i>=0. Thus its Taylor coefficients follow by multiplication/division by the same linear factor 1+a epsilon. On |x|=2, |A|<=sum |a_ij| (1/256)^(j-i) v_bound^j for j>=0 or v_min^j for j<0; v_min=V/(1+amax/256), and this sum <2 is explicitly checked. The earlier Cauchy bound is enlarged from 4pref(...) to 8pref(...), preserving the same rigorously bounded tails. Per-node degree and precision are chosen from its own V and a, rather than the largest J for all nodes. Direct projection and comparison of both real and imaginary parts with both signs, now M/100, use the same interval Bernstein arithmetic. This proves the t>=512 classification whenever the complete edge and projected-start signs pass.

| d | J | correction order | analytic t>=512 status |
|---:|---:|---:|---|
|13|28|5|PASS all edges and 28 projected inequalities|
|14|32|5|PASS all edges and 28 projected inequalities|
|15|35|5|PASS all edges and 32 projected inequalities|
|16|37|7|scalar and 32 projected inequalities PASS; edge completion pending at writing|
|17|41|7|scalar PASS; selected projected mismatch fails, no theorem claimed|

[Exact constants](../sims/wkb_constants27b.py), [corrected-amplitude certificate](../sims/shifted_fixed_d_cutoff27b.py), [dyadic finite checker](../sims/shifted_fixed_d_dyadic27.cpp). The push-triggered CI replays d=13..16 analytic and d=10..13 finite disjoint ranges. Local claims above do not require CI completion, but none is independently reviewed. The finite d=13 sweep is not claimed complete unless all four shards finish. The separate [uniform cutoff 40](uniform-shifted-roots40-agent27.md) leaves only 13<=d<=39 for even t>=6, with eventual d=13..15 now settled. Original main log-concavity externally resolved by Tang; no new original-problem count.
