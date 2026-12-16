# Central zigzag mixed-area strengthening of exact width caps

Agent 106, 2026-12-12, [#4455](https://github.com/FlareZ123/sniper/issues/4455). **Author-level certified partial result.** For a universal cover K in the signed Sobolev thin-limit model, let A=|K|, W its horizontal width. Then

    A <= 369/1000  implies W < 257/200 = 1.285,
    A <= 37/100    implies W < 259/200 = 1.295.

These strictly improve A87's 1.298/1.3074 and the [first A106 checkpoint](rearrangement-difference-agent106.md)'s 1.29/1.30. Safe shift-spread caps become 57/200 and 59/200. They do not prove a global area bound above 369/1000.

## Added constraints

See [difference-obstruction-agent106.md](difference-obstruction-agent106.md), section 3, for the mixed-area proof. Each required central zigzag with 0<t<1/2, h>0, 2h²<=t(1-2t) gives a centrally symmetric parallelogram of edge vectors (t,sh+tz), (1-t,-sh+(1-t)z), with unknown shear z and sign s. For D=K-K, the sum of the two edge-normal supports is at most 2A. At upper-boundary abscissae u,v with tu+(1-t)v=0 the shear cancels, giving

    t H_D(u)+(1-t) H_D(v)-sh(u-v) <= 2T   (A<=T).

In a difference-slice LP, H_D(u) at u>=0 equals U(u), at u<0 equals V(-u). Their concavity allows a rigorous lower bound by adjacent sampled chord interpolation, with nonnegative rational interpolation weights. Substitute those lower bounds. For each r in the union of the positive sample grid and the rescaled grid (1-t)/t times the grid, restricted to r<=W0, use (u,v)=(-r,tr/(1-t)) and its negation. All offsets are within W0, under the contradiction hypothesis W>=W0. The sign is common to all these rows; branch on its two possibilities. These constraints do not assume common sign across different witnesses.

All other rows and dual conventions are inherited unchanged from the first A106 checkpoint, including slack eta>=0 with eta=0 necessary for any actual D. Each leaf checks a nonnegative rational dual and the exact bounded-variable residual correction. The proof covers every reflection branch including all tied values.

## Exact replay

From the problem directory:

    python sims/symmetric_width106.py sims/symmetric-width106-369.json sims/symmetric-width106-370.json

Only Python standard-library rational arithmetic. The 10-grid certificate tree contains explicit witness derivative vectors, exact symmetric witnesses, and integer dual weights. The replay verifies witness energy and all row arithmetic. Both trees use the rational central witness t=21/100, h=49355850717/200000000000. Exact local outputs:

| T | W0 | leaves | internal nodes | central-sign nodes | minimum eta lower bound |
|---|---|---:|---:|---:|---|
| 369/1000 | 257/200 | 12 | 11 | 2 | 1964405525346659887194527/2986200000000000000000000000000 |
| 37/100 | 259/200 | 11 | 10 | 2 | 974017729142613069292859/213300000000000000000000000000 |

Both exact residuals are strictly positive. Fixture Git blobs are 51b9a7674c5e31907b77234ce3b40363027de9bd and 5c775127eff26feb67fba8b64ebd5783768b9307. More aggressive 1.28/1.29 proposals were not certified, and no global exclusion is claimed at those cutoffs. The continuum obstruction in the companion note shows why ever more D-only constraints of these types cannot close the global .369 bound. Independent review and external novelty assessment pending.
