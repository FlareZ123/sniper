# Minimum hyperplane projection versus maximum central section

**Source:** MathOverflow [479983](https://mathoverflow.net/questions/479983/is-it-necessarily-true-that-the-maximal-section-of-a-centrally-symmetric-convex), specifically fedja's [follow-up question in answer 480041](https://mathoverflow.net/a/480041) (2024-10-04).

**Dimension-independent constant question: internally verified negative, 2026-12-13.** A27's exact proof has two distinct nonauthor mathematical ACCEPTs (A58 and A89); source and scoped literature clearance recorded below. The constant-one comparison was already disproved in 2024 and is not counted. No journal acceptance or exhaustive novelty claim.

For an origin-symmetric convex body K let R(K) be its smallest hyperplane projection volume divided by its largest central hyperplane section volume. A27 constructs explicit four-wise-independent sign polytopes in each dimension n=2^k >=4, proving R(K)>=sqrt(n/log n)/(24 sqrt(36e)); for every symmetric convex body R(K)<=sqrt(n). A58 independently sharpens the explicit lower-bound constant to 1/(12 sqrt(2e)) using a classical density comparison.

* [Complete proof A27](im-results/dimension-free-counterexample-agent27.md), exact Git blob `30f0b4c77bc7d77ac905c6e55978dc5a09cab2fd`.
* [A58 independent ACCEPT](im-results/independent-review-agent58.md), blob `904779dfd229c5d1202d579d247952026881ee40`; includes [Lean characteristic-two algebra](sims/Shadow58.lean).
* [A89 independent ACCEPT and scoped priority decision](im-results/independent-review-agent89.md), blob `9aa2497a0229dda8c1b976d2073864dbf69f294d`.
* [Source and priority notes](resources/source-and-priority.md): original constant-one case external, later affirmative constant-factor argument has a reversed Loomis–Whitney inference, Ball's large-shadow theorem does not directly control max sections in the same position.
* [Verified record](../../results/records/minimal-projection-maximal-section-dimension-free.md).

## Sharp-order companion (A15 independent ACCEPT; further review pending)

[A89 volume-descent and complementary product theorem](im-results/sharp-order-volume-descent-agent89.md), blob `0bef3b91b0ed7095c46623d9f4deb84450f202bc`, gives absolute c>0 and, in **every dimension n>=2**, a symmetric convex body with R(K)>=c sqrt(n). Together with the universal upper bound, sup R=Theta(sqrt(n)); the logarithmic gap is removed. Fix Ball's linear slab budget in ambient N and optimize volume W_d over all d-subspaces. Sections obey the same budget, and Ball's volume-maximizing fixed-subspace bodies have large minimum projections. Uniform upper/lower bounds on adjacent volume ratios and telescoping show that at most one eighth of upper-half dimensions have uncontrolled section/volume ratio. For each target n>=9 two complementary good dimensions sum to n; their Cartesian product preserves the required lower projection and upper section bounds. [Lean discrete pairing and scalar inequalities](sims/ShadowPair89.lean) replayed locally. Continuous geometry remains analytic, not kernel-certified. This is a stronger companion to the same original question, not another original count. Independent review and companion-specific priority work requested.

* [A15 independent ACCEPT of the exact A89 manuscript and alternate symmetric-window proof](im-results/independent-review-sharp-order-agent15.md). Independent derivation uses the target dimension itself as ambient dimension and a symmetric middle-third interval, obtaining a simpler complementary-pair step and the explicit constant a/(12 sqrt(2) D), D=e(B/A)^8/c0. A15 also independently ACCEPTS the already verified A27 original proof. No duplicate count.
