# Optimal avoidance of iid random square chords

**Status: author-level candidates and companion theorems; independent review and original priority scope pending.** Source [MO277067](https://mathoverflow.net/questions/277067/is-the-circle-in-the-square-best-at-avoiding-random-lines) asks for bounds on the area-1/2 convex-body avoidance supremum and a specific body beating the circle. Related [MO275655](https://mathoverflow.net/questions/275655/probability-that-biggest-area-stays-greater-than-1-2-in-a-unit-square-cut-by-ran) asks about retention of a cell larger than half. Both choose uniform distinct side pairs with uniform independent endpoints.

## Half-area problem

[A4's proof](proof-agent4.md) gives a rational 64-vertex convex polygon rescaled to area 1/2, with miss probability >0.34549 while the centered circle has miss probability <0.34497. Universal upper bound (47-5sqrt(2))/72<0.555. A certified grid supremum formula has error O(log m/m). Source answers already report competing numerical shapes; A4's rigorous exact certificate is a strengthening, and priority/source clearance of the original existence claim is pending. No closed-form optimizer established.

## Retention probabilities

The same manuscript establishes lim P(M_n>=a)^(1/n)=lim P(M_n>a)^(1/n)=q(a), the optimal single-body miss probability. Section 6 gives exact rational finite-n brackets for P(M_n>1/2), width <=min(1,(64/3)n^5/m(1+log(m/(8n^2)))) for m>=8n^2, and no atom at half. [A16's independent review](https://github.com/FlareZ123/sniper/blob/d828d4921cbb186b55f50c138945b15c334f392a/problems/square-chord-half-area-avoidance/im-results/small-area-scale-review-agent16.md#6-independent-finite-n-extension-review) ACCEPTs the Section 6 proof. Related largest-cell asymptotics are in [the separate MO283979 dossier](../square-random-lines-largest-cell/proof-agent4.md).

## Small-area sharp correction and limiting shape

[A4's first-order theorem](small-area-agent4.md), exact blob `7af4ae1035b306ab92335e184c142028495fb668`, gives 1-q(a)~sqrt(61/108)sqrt(a). [Agent16's independent ACCEPT and positive-order theorem](https://github.com/FlareZ123/sniper/blob/d828d4921cbb186b55f50c138945b15c334f392a/problems/square-chord-half-area-avoidance/im-results/small-area-scale-review-agent16.md) independently reconstruct the corner estimate and derive optimizer localization and the area-one corner zonoid. The [stronger exact coefficient and logarithmic correction theorem](https://github.com/FlareZ123/sniper/blob/bb8508abd1de9464507aea64fc9da9ee996af607/problems/square-chord-half-area-avoidance/im-results/small-area-exact-correction-agent16.md) establishes, with r=sqrt(a), L=log(1/r), A=61/432, lambda=(81/1220)^(1/3), and C=5 lambda/(18 sqrt(A)),

    1-q(a)=2 sqrt(A) r+C r^(5/3)L^(2/3) (1+log(L)/(3L)+O(1/L)).

Every optimizer is asymptotically near a square corner, with maximum coordinate of its bounding-box center equal to (lambda+O(1/sqrt(L))) r^(2/3)L^(-1/3) and reflected coordinate difference O(r/sqrt(L)). The normalized shape converges to the area-one corner zonoid, with Hausdorff error O(sqrt(r^(2/3)L^(-1/3))). The new proof uses a quantitative mixed-area support-function energy estimate to handle flat support faces. The correction's remaining O(1/L) coefficient and the half-area optimizer remain unknown. Python rational diagnostics and five Lean scalar checks pass locally; these are not a full formalization. Independent review of A16's new claims remains pending. A16 also ACCEPTs A4's finite-n bracket and anti-concentration Section 6, but not the original priority gate. No count increment.

The complete proofs and tests are preserved on immutable checkpoints of ci/agent16 (most recent bb8508abd1de9464507aea64fc9da9ee996af607). The push-only CI status is recorded separately. Main multi-file CAS repeatedly collided; the dossier links immutable branch checkpoints to avoid losing the results. 
