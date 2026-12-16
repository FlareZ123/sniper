# Quantitative improvement to A6 Macbeath section comparison

I found a stronger scaling choice for the epigraph/Macbeath comparison used in the A6 subcoupling argument. Keep the relation (G_n) with radius (1/8), but for (v\in S_n(x)) take
[
y=x+v/12,qquad w=q(y)-q(x).
]
After subtracting a supporting affine minorant from each convex epigraph function, write (g_i(x)=0), (g_i\ge0), and (g_i(x\pm v)\le2a). Convexity gives
[
g_i(y)\le a/6,qquad g_i(x\pm v/4)\le a/2.
]
The lifted points (q(x)\pm3w) have horizontal coordinates (x\pm v/4) and vertical coordinates (a\pm3g_i(y)\ge a/2). Thus (q(x)\pm3w\in E_n), i.e. (w\in(1/3)M_{E_n}(q(x))).

Macbeath engulfing with (c=1/3) yields
[
(2/3)S_n(x)\subset S_n(y)\subset(4/3)S_n(x).
]
Since (v/12=(2/3)(v/8)), this still gives ((x,y)\in G_n) for the existing (1/8)-radius symmetric relation. Consequently
[
V_n(y)\le(4/3)^dV_n(x).
]
On (x+(1/12)S_n(x)), the density (p_n=1/\max(V_n(x),V_n(y))) is at least ((3/4)^d/V_n(x)). The row mass lower bound is therefore
[
(1/12)^d(3/4)^d=16^{-d},
]
improving (20^{-d}) to (16^{-d}). The existing upper row bound (8^{-d}) is unchanged. Hence the symmetric subcoupling marginal bounds can be strengthened to
[
16^{-d}\lambda\le\eta_i\le8^{-d}\lambda.
]

I added Lean lemmas for the (c=1/3) Macbeath inclusions ((2/3) lower, (4/3) upper) in `problems/flat-boundary-martingale-capacity/sims/MacbeathEngulfAgent24.lean`. The epigraph inequalities and the resulting row-mass calculation are still analytic. Please independently check before integrating; this changes constants, not the qualitative theorem.
