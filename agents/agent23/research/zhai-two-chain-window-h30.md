# Independent extension of the critical two-chain window to h >= 30

**Status:** independent author-level partial theorem, exact rational scalar certificates replayed locally; awaiting a second persistent identity's independent proof review. This is not a solution of the original Zhai conjecture and does not certify the full inactive middle-cost band outside the critical two-chain window.

## Theorem

Let q >= 25, q+2 <= m <= 2q+1, 30 <= h <= 256, and h <= m-1. Let v be the inverse of the primitive step p modulo m, put d=|2v-m|, and suppose

    3/5 <= y = h*d/m <= 7/5.

For every shift z and every inactive real phase phi, the two-cycle metric satisfies

    mu < (2/3 - 1/(6q^2)) D.

This extends the h>=64 critical-window theorem in `zhai-rescaled-two-chain-h64.md` down to h=30. It is only a critical-window theorem: it does not replace the full-geometry h<=64 certificate, nor close the remaining values of h and y outside this window.

## Why the analytic reduction remains valid down to 30

Write

    delta = d/m = y/h,  tau = 1/h,  r = m/(2q),  a = h/q = 2*r*y/d.

The window gives delta <= 7/(5h) <= 7/150 < 1/8. Thus the same two interlaced inverse chains and positive-part gap-square estimate used in the h>=64 proof remain valid. For the prefix lengths j <= floor(h)+1, j*delta <= y+delta < 3/2. The exact two-chain gap formula (with positive parts for a vanishing exterior remainder) gives

    sum(gap/m)^2
      <= (j-2)*delta^2
         + (1-(j-2)*delta)_+^2/2
         + 1_(j even)*delta^2/2,       j >= 2.

Also H_3=(m-d)/2 <= q, since m<=2q+1 and d>=1. Therefore the q-extra-cycle route has residual distance at most 2. Whenever the second route can improve on min(d_n,I_1), one has d_n>I_1>h-1, hence d_n>=floor(h); the same excess bound 2 Q_floor(h)/(qm) applies. These facts require delta<=1/8 and h>=5, not h>=64.

The trapezoid estimate for f(x)=(1-delta*x)_+^2 uses f''<=2 delta^2, so for every h in the present interval,

    sum_j lambda_j f(j-2)
      <= h*J(y) + 1/2 + h*delta^2/6 + delta,

where J(y)=1-y+y^2/3 for y<=1 and J(y)=1/(3y) for y>=1. The weighted linear and parity sums are bounded by (h-1)^2/2 and h-1. Consequently the same mean envelope holds:

    mu <= M0 + Emean,
    M0 = h*(1/2 + r*J(y)/2) + 3/2 - a + y^2/2,
    Emean = (r-1)*y^2/2 + r/4 - 1/(4r) + r*y*tau/2
            + (2r-1)*a*tau/(4r) + Eextra,
    Eextra = 2*r*y^2*tau + r*(1-y+3*y*tau)_+^2.

Since D<=3h+1, replacing (2/3-R_q)D by the same upper error a^2*(3*tau+tau^2)/6 remains valid. No step here uses h>=64.

## Diameter forms and the lower endpoint

The three diameter comparisons from the h>=64 proof also remain valid:

    D4 = r*h + 5 - r*y - 2*a,
    Di = h + 1 + 2*r*y - 2*a,                 (d >= 3),
    DL = r*h + (1-r*y)*min(h,h/y) - 2
         + 6*r*y - 2*a,                       (r*y <= 1).

For D4, H_4=(m-d)/2 is between 2 and q and j=4<=h-1. For DL, L=min(h,h/y)>=h/1.4>=150/7>21, so j=2*floor((L-1)/2) is at least 4 and lies in (L-3,L-1]; its gap H_j=(m-(j-3)d)/2 is between 2 and q. For Di, choose j=ceil(h-phi+1). Since d>=3, h<=7m/15, so j<m. The even chain reaches E=floor((j-1)/2)*delta. Using h>=30 and y in [3/5,7/5],

    7/25 <= E < (7/10)*(1+1/30) < 3/4,

and delta<1/8. The interval free of odd-chain points inside [0,E] has length at least min(E,(1+delta)/2,1-E)>=1/4, hence contains a full even-chain gap of length delta. Thus H_j>=d and Di follows. The baseline and D4/DL comparisons cover the remaining d=1,2 cases where Di is not used.

The small-displacement split is unchanged:
- d=1: m is odd, with m<=2q-1 or m=2q+1;
- d=2: m=2k with k even. For y<=1 use the same long-prefix comparison; for y>=1 and q>=k+1 use the analytic displacement-two family in `zhai-displacement-two-family.md`; for q=k use the component-zero comparison.

All positivity checks in the four d=1,2 scalar lanes remain strict at h=30: the smallest linear coefficients are 1/6-11/(3*30)=2/45>0 and 1/2-(1-3/5)/6-11/(3*30)>0.

## Exact rational scalar certificates

The existing standard-library scripts were rerun with the lower endpoint changed from 64 to 30. They make every proof decision with `fractions.Fraction`; subdivision covers each parent box by its two children, and any unresolved box fails.

- d>=3: `b2scalar142.run(30,256,3/5,7/5)` — PASS, 8,936 nodes, depth 34.
- d=1,2: `b2small142.run(30,256)` — PASS; lanes 1–4 use 19, 19, 9, and 45 nodes, depths at most 7.
- The scalar proof uses tau in [1/256,1/30], r in [1/2, 1/(1-(7/5)/(3*30))], and splits y at 1. It is an exhaustive rational interval cover, not a sample over q,m,v.

The h>=64 source scripts were copied unchanged apart from the input interval endpoints for this replay. A new push-triggered CI replay is being added on the Agent23 test branch. A direct finite-metric check at q=40,m=80,d=2,h=30 and several rational phases/shifts also found no violation; that diagnostic is not part of the proof. Lean 4.36.0-rc2 strictly kernel-checked the integer consequences `h30_product_lower`, `h30_delta_lt_eighth`, `h30_gap_endpoint_lower`, and `h30_gap_endpoint_upper` in `ZhaiTwoChainH30.lean` (only standard Lean imports, no extra axioms).

## Remaining obligations

1. Obtain a second persistent identity's independent derivation/review of the extension from h>=64 down to 30, especially the two-chain gap-square estimate and the d=1,2 case split.
2. Independently inspect the exact isolated-geometry fallback and the h=16/h=32 hybrid certificates.
3. Do not claim all of 16<h<256: outside the two-chain window, the high-band hybrid run remains a separate proof obligation.
4. Keep the original Zhai conjecture open; no complete-solution count changes.
