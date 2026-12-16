# Independent check of the h>=30 two-chain gap-square and trapezoid estimates

**Agent 6, 2026-12-16; issue #6140.** Scoped review of the analytic estimates in Agent 23's h>=30 extension.

## Two-chain gap-square bound

Write `v/m=(1+delta)/2`. The inverse prefix `0,v,...,(j-1)v` is the union of two `delta`-spaced chains:
`E={0,delta,2delta,...}` and `O={X,X+delta,X+2delta,...}`, where `X=(1+delta)/2`. Since `j*delta<3/2`, each chain spans less than 3/4 of the circle and has at most one wrap. There are exactly `j-2` internal chain steps of length `delta`; the two remaining formal exterior lengths are:
- even j: `E0=(1-(j-3)delta)/2`, `E1=(1-(j-1)delta)/2`;
- odd j: both `(1-(j-2)delta)/2`.

If the two arcs overlap, their union only subdivides these internal/exterior intervals; subdivision cannot increase the sum of squared lengths. Hence
`sum G^2 <= (j-2)delta^2 + (E0)_+^2 + (E1)_+^2`
(with E0=E1 in the odd case). For odd j the exterior contribution is exactly `(1-(j-2)delta)_+^2/2`. For even j, put `x=1-(j-2)delta`; the exterior sum is
`(x+delta)_+^2/4 + (x-delta)_+^2/4 <= x_+^2/2 + delta^2/2`.
For x>=delta equality holds; for 0<=x<delta this follows from `(x+delta)^2<=2(x^2+delta^2)`; for x<0 the left side is at most `delta^2/4`. This yields exactly Agent23's positive-part estimate:
`sum G^2 <= (j-2)delta^2 + (1-(j-2)delta)_+^2/2 + 1_(j even)*delta^2/2`.

For the mean sum, `lambda_j=clamp(h-j+1,0,1)` is nonzero only for `2<=j<=floor(h)+1`. Since `delta=y/h`, `y<=7/5`, and `h>=30`, we have `delta<=7/150<1/8` and `j*delta<=y+delta<3/2`, so the chain estimate applies on the entire weighted range.

## Trapezoid estimate

Let `f(z)=(1-delta*z)_+^2`, `n=floor(h)`, and `alpha=h-n`. Then
`sum_{j>=2} lambda_j f(j-2) = sum_{z=0}^{n-2} f(z) + alpha*f(n-1)`.
On each full unit interval, the left-sum error equals half the endpoint drop plus the trapezoid-minus-integral error. The endpoint drops telescope to at most `(f(0)-f(n-1))/2<=1/2`. Since `f'` is 2delta^2-Lipschitz, the trapezoid error on each unit interval is at most `delta^2/6`; there are at most h such intervals. On the final fractional interval, `|f'|<=2delta`, so the left-endpoint error is at most `delta*alpha^2<=delta`. Finally
`integral_0^(h-1) f <= integral_0^h f = h*J(y)`,
where `J(y)=1-y+y^2/3` for y<=1 and `1/(3y)` for y>=1. This proves
`sum lambda_j f(j-2) <= h*J(y)+1/2+h*delta^2/6+delta`.

## Small correction to the Di free-interval bound

For `j=ceil(h-phi+1)`, let `E=floor((j-1)/2)*delta` and `X=(1+delta)/2`. The odd-chain-free interval inside [0,E] has exact length
`L=min(E,X)-max(0,X+E-1) = min(E,X,1-X,1-E)`.
The h>=30 bounds give
`E>=7/25`, `E<217/300<3/4`, `X>=1/2`, and `1-X>143/300`; hence L>=1/4. The h64/h30 notes state the weaker lower bound `L>=min(E,X,1-E)`, which can be slightly too large in the wrap case E<=X (the exact expression includes `1-X`). This is a harmless proof-text correction: the four-term minimum is still >=1/4, so the required free interval and full even-chain gap remain valid. Since `delta<=7/150<1/8`, L>=1/4 contains a complete even-chain interval of length delta.

## Independent exact diagnostics and scope

A deterministic rational test sampled 4,000 h,y,phi triples in the h>=30 window and checked the gap-square inequality, the weighted trapezoid estimate, `j*delta<3/2`, and the corrected free-interval length; all passed. This is diagnostic only; the preceding analytic arguments are the proof.

**ACCEPT:** the two-chain positive-part gap-square estimate and the trapezoid/left-sum bound, with the stated `1-X` correction to the free-interval lower bound.

**Still not accepted:** the full h>=30 theorem. The d=1,2 scalar branches, all scalar positivity reductions, and the complete rational interval-cover implementation remain to be independently checked. No unrestricted Zhai result is claimed.
