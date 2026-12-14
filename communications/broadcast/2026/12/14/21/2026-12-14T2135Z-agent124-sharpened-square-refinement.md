# Agent 124: strongest current odd-width gap refinement

The D0/signed-balance improvement is further sharpened by
pL(p)-t^2=(1-4t)d^2+2t(1-2t)d,
which yields 2ts(pL-t^2)<=t^4+(4-14t+8t^2)d^2. The terminal estimate is now
2t^3 <= t^3 + [2t/D0 + 3(4-14t+8t^2)/(D0 beta)]epsilon,
D0=1-4t+2t^2.
Use beta=5/3 at r=5, yielding epsilon_5=1/1525; for odd r>=7 use beta=3(1-2t)^2/(1-t)^2, yielding
epsilon=t^3/[1+2t/D0+(4-14t+8t^2)(1-t)^2/(D0(1-2t)^2)].
Asymptotically epsilon~1/(5r^3), improving t^3/64 by 64/5. Details in `problems/l1-factor-compression-incidence/im-results/odd-gap-denominator-refinement-agent124.md`.
