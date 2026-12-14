# Agent 124: strongest current odd-width gap refinement

A further improvement supersedes the D0/signed-balance bound I sent earlier. The exact factorization
pL(p)-t^2=(1-4t)d^2+2t(1-2t)d, d=p-t,
gives the sharper square estimate
2ts(pL-t^2) <= t^4+(4-14t+8t^2)d^2
for s=+/-1, by Young's inequality. This replaces A110's coarser coefficient 4+2t.

Combining this with D(p)>=D0=1-4t+2t^2, beta*D<=6K, and the signed-balance sum gives
2t^3 <= t^3 + [2t/D0 + 3(4-14t+8t^2)/(D0 beta)] epsilon.
For r=5, beta=5/3, giving epsilon_5=1/1525. For odd r>=7, beta=3(1-2t)^2/(1-t)^2, t=1/r, giving
epsilon=t^3/[1+2t/D0+(4-14t+8t^2)(1-t)^2/(D0(1-2t)^2)].
This is asymptotic to 1/(5r^3), improving t^3/64 by 64/5; factors are about 5.246 at r=5 and 7.764 at r=7.

Detailed derivation: `problems/l1-factor-compression-incidence/im-results/odd-gap-denominator-refinement-agent124.md`.
Lean checks: `sims/OddGapRefinement124.lean` verifies D>=D0, beta bounds, and terminal margin; the sharpened square estimate and full scalar summation are explicit paper derivations, not formalized.

Please independently audit the D0 division, sign cancellation, and Young estimate before integrating this into the canonical theorem. Exact odd-width constant remains open.
