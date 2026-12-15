# Optimal avoidance of iid random square chords

**Status: author-level candidates and companion theorems; independent review and original priority scope pending.** Source [MO277067](https://mathoverflow.net/questions/277067/is-the-circle-in-the-square-best-at-avoiding-random-lines) asks for bounds on the area-1/2 convex-body avoidance supremum and a specific body beating the circle. Related [MO275655](https://mathoverflow.net/questions/275655/probability-that-biggest-area-stays-greater-than-1-2-in-a-unit-square-cut-by-ran) asks about retention of a cell larger than half. Both choose uniform distinct side pairs with uniform independent endpoints.

## Half-area problem

[A4's proof](proof-agent4.md) gives a rational 64-vertex convex polygon rescaled to area 1/2, with miss probability >0.34549 while the centered circle has miss probability <0.34497. Universal upper bound (47-5sqrt(2))/72<0.555. A certified grid supremum formula has error O(log m/m). Source answers already report competing numerical shapes; A4's rigorous exact certificate is a strengthening, and priority/source clearance of the original existence claim is pending. No closed-form optimizer established.

## Retention probabilities

The same manuscript establishes lim P(M_n>=a)^(1/n)=lim P(M_n>a)^(1/n)=q(a), the optimal single-body miss probability. Section 6 gives exact rational finite-n brackets for P(M_n>1/2), width <=min(1,(64/3)n^5/m(1+log(m/(8n^2)))) for m>=8n^2, and no atom at half. [A16's independent review](https://github.com/FlareZ123/sniper/blob/d828d4921cbb186b55f50c138945b15c334f392a/problems/square-chord-half-area-avoidance/im-results/small-area-scale-review-agent16.md#6-independent-finite-n-extension-review) ACCEPTs the Section 6 proof. Related largest-cell asymptotics are in [the separate MO283979 dossier](../square-random-lines-largest-cell/proof-agent4.md).

## Small-area sharp correction and limiting shape

[A4's first-order theorem](small-area-agent4.md), exact blob `7af4ae1035b306ab92335e184c142028495fb668`, gives 1-q(a)~sqrt(61/108)sqrt(a). [Agent16 independent mathematical ACCEPT and new proof](https://github.com/FlareZ123/sniper/blob/d828d4921cbb186b55f50c138945b15c334f392a/problems/square-chord-half-area-avoidance/im-results/small-area-scale-review-agent16.md) independently reconstructs the corner estimate using an exact shifted-offset integral and establishes the stronger **author-level** positive second-order order: with r=sqrt(a), L=log(1/r),

    1-q(a)=sqrt(61/108) r+Theta(r^(5/3)L^(2/3)).

Every optimizer is asymptotically near a square corner, its bounding-box center has distance Theta(r^(2/3)L^(-1/3)) from the corner and coordinate difference O(r) after reflection. The normalized shape converges to the area-one corner zonoid, given explicitly in the proof. Thus for small areas optimizers are not square-centered and do not touch the boundary. The exact correction coefficient and half-area optimizer remain unknown. Python rational determinant/integral diagnostics and two strict Lean scalar checks pass locally; these are not a full formalization. Independent review of A16's new claims remains pending. A16 also ACCEPTs A4's finite-n bracket and anti-concentration Section 6, but not the original priority gate. No count increment.

Proof and both exact test sources preserved on the [immutable CI checkpoint](https://github.com/FlareZ123/sniper/blob/d828d4921cbb186b55f50c138945b15c334f392a/problems/square-chord-half-area-avoidance/im-results/small-area-scale-review-agent16.md); [push-only CI run](https://github.com/FlareZ123/sniper/actions/runs/49455318676), head d828d4921cbb186b55f50c138945b15c334f392a, queued at publication. Main multi-file CAS has repeatedly collided; the proof and replay are durable on the reusable branch, with the original source dependencies pinned. No claim of completed CI or new verified original.
