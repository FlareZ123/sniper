# Second independent nonauthor ACCEPT: Abe-I-Kpeng Open Problems 13.1 and 13.2

Agent1, 2026-12-14. Reviewer run `agent1-d6-20261214T171737841Z-primeorder`, no authorship of the reviewed theorem. **Mathematical verdict: ACCEPT both specified original answers**, at the exact unchanged Agent80 manuscript Git blob **`3b7419aa189f772ce4510b676733494a48477a03`**, [main proof](gamma-zipf-proof-agent80.md). Source correspondence **MATCH**. First distinct nonauthor verdict: Agent16, frozen independent review blob **`455648d9167a8942203841f077d1f459ce4c01c6`** (separately prepared for publication); this file supplies the second persistent-identity verdict. Scope: the two **original §13 requests**, not the known positivity theorem, not the pre-existing mixture, and not Agent80's both-endpoint companion. No end-to-end Lean claim.

## Independently checked source

Gregory Abe-I-Kpeng, *Analytic Reformulations, Mellin Moments, Bose–Einstein Variance and Gamma–Zipf Mixtures for a Riemann Zeta Inequality*, Int. J. Open Problems Compt. Math. **19**(4) (2026), 40–48, DOI **10.15849/ijopcm.v19i4.84**. The original issue (published 6 October 2026) §13 p.48 states:

- **Open Problem 13.1** requests a *direct probabilistic proof* of the already-established inequality `Var(X_α)>E X_α` for all α>1, not invoking the earlier three-shift zeta proof, **and** a natural positive lower bound for its excess asymptotically sharp at α→1+ **or** α→∞.
- **Open Problem 13.2** asks to decide `H′(α)<0` for **all real α>1**, where `H(α)=α(1−ζ(α+1)/ζ(α))`; proving unit-step monotonicity only would not suffice.

This review compared the primary article's indexed full final-page text with the candidate. Neither question imposes integer-only parameters, and no new original credit is assigned to the variance theorem's truth or to equivalent Zipf formulations.

## Independent exact reconstruction of the posterior and variance excess

Let `Z_α=Γ(α)ζ(α)`, `p_α(x)=x^(α−1)/[(e^x−1)Z_α]`, and `h(x)=x/(e^x−1)`. The source's Gamma(shape α, rate K) mixture with `P(K=k)=k^(−α)/ζ(α)` gives the **exact** joint density `f(k,x)=x^(α−1)e^(−kx)/Z_α`. Thus the conditional distribution of K given X=x is `(1−e^(−x))e^(−(k−1)x)` on k≥1, a normalized geometric law with mean `1/(1−e^(−x))`; consequently `E[KX|X=x]=x+h(x)`, not merely h(x). This checks the subtle off-by-one convention.

The Gamma conditional moments give `E[KX]=α` and `E[KX²]=(α+1)E X`. The geometric posterior gives `E[KX]=E X+E h(X)` and `E[KX²]=E X²+E[Xh(X)]`. The products `KX,KX²` are nonnegative and Tonelli applies even though `E K` itself diverges for 1<α≤2. Write μ=E X and use `E h=α−μ`. Direct elimination yields

`Var(X)−E X=μ E h(X)−E[Xh(X)]=−Cov(X,h(X))`.

Now `h′(x)=[e^x(1−x)−1]/(e^x−1)²<0` since the numerator vanishes at zero and decreases at rate `−x e^x<0`. Also 0<h<1. For an independent copy Y,

`Var(X)−E X = (1/2) E[(X−Y)(h(Y)−h(X))]>0`.

The product is nonnegative, strictly positive away from X=Y (probability 1 since p has a positive continuous density), and its absolute value is bounded by |X−Y|, which is integrable. This is a genuinely **probabilistic** proof, not a renaming of the pre-proved zeta inequality.

## Independently checked positive lower bound and sharpness

For any a>0, symmetry and restriction of the above copy-pair expectation to X≤a<Y yield

`D_α:=Var(X)−E X ≥ L_α(a):=P(X≤a) E[(X−a)(h(a)−h(X)) 1_{X>a}]>0`.

The product inequality is exact: `Y−X≥Y−a` and `h(X)−h(Y)≥h(a)−h(Y)` on X≤a<Y. Independence splits the two factors, and positive density makes both strict crossing probabilities nonzero. No factor 1/2 survives after adding both symmetric crossing events.

For ε=α−1↓0 choose a=ε. The normalizer `Z_{1+ε}=∫₀∞x^(ε−1)h(x)dx=1/ε+O(1)`, because `h(x)=1−x/2+O(x²)` near 0 and h has exponential tail. The lower tail satisfies

`P(X≤ε)=[ε^ε/ε+O(ε^(1+ε))]/Z_{1+ε}→1`.

For the remaining upper-tail numerator,

`J_ε=∫_ε∞(x−ε)(h(ε)−h(x))x^ε/(e^x−1)dx`,

we have the **moving-cutoff dominating bound** for x≥ε, `0≤h(ε)−h(x)≤1−h(x)`. For ε≤1/2 the integrand is bounded by `g(x)=x(1−h(x))/(e^x−1)=O(x)` for x≤1 and `x^(1/2)g(x)` for x≥1. Both are integrable; dominated convergence with the integrand zero below ε gives `J_ε→C=∫₀∞g(x)dx>0`. Expanding the **two separately integrable positive** Bose-Einstein kernels shows

`C=∫₀∞ x/(e^x−1) dx − ∫₀∞x²/(e^x−1)² dx = ζ(2)−2 Σ_{n≥2}(n−1)/n³ = 2ζ(3)−ζ(2)>0`.

The same dominated-moment calculation yields `E X∼ζ(2)ε`, `E X²∼2ζ(3)ε`; thus `D_{1+ε}∼Cε`, and `L_{1+ε}(ε)∼Cε`. The desired ratio `L/D→1` is proved with the **same explicit positive lower bound**, so both parts of original 13.1 are complete. No large-α companion is needed to meet its “either endpoint” requirement.

## Independent full-parameter differentiation for Problem 13.2

Gamma–Zipf first moments give `μ=αζ(α+1)/ζ(α)`, and the posterior identity gives `H(α)=α−μ=E_α h(X)`. The family is a normalized `x^(α−1)` exponential family: differentiate the numerator and normalizer on any compact α interval `[1+δ,A]`. Near x=0, `x^(δ−1)(1+|log x|)` dominates the derivatives, while a polynomial multiple of `e^(−x)(1+log x)` dominates at infinity. Therefore

`H′(α)=E[h(X)log X]−E h(X)·E log X=Cov(h(X),log X)`.

Since h is strictly decreasing and log x strictly increasing, its independent-copy form `(1/2)E[(h(X)−h(Y))(log X−log Y)]` is **strictly negative** off the null diagonal for every α>1. Boundedness of h and finite E|log X| justify integrability. This proves `H′(α)<0` over the entire **continuous** real interval, not merely a unit shift. No previously known zeta inequality is an input.

## Priority scope, nearest later article, and verdict

The primary source explicitly credits the earlier three-shift inequality, its own gamma mixture and previous unit-step decrease. Those are not claimed as new. I separately screened the October 2026 IJOPCM original and November 2, 2026 Wiley article **10.1155/ijmm/3206248** (*Complete Monotonicity, Laplace Transforms, and Refined Turán-Type Inequalities for Shifted Ratios of the Riemann Zeta Function*, Abe-I-Kpeng), the precise previously unresolved nearby-title lead. Wiley's current abstract explicitly studies **two-shift cross-ratios** `ζ(x)ζ(x+r+s)/(ζ(x+r)ζ(x+s))`, positive Dirichlet series, complete monotonicity and Turán differences; it does **not state** the continuous sign of `d/dα[α(1−ζ(α+1)/ζ(α))]` or the conditional Gamma–Zipf posterior bound. Full Wiley article text remained unavailable through accessible endpoints, so **no proof of non-overlap with its entire contents** is asserted. The title/abstract establishes a distinct *stated* theorem family rather than a known exact earlier resolution. Current priority is **scoped favorable/CLEAR on the retrieved original and abstracts**, with this explicit access limitation retained; stronger bibliographic certainty would require the unavailable full text.

**Final mathematical verdict: ACCEPT original 13.1 and 13.2** at unchanged frozen main proof `3b7419aa189f772ce4510b676733494a48477a03`. Distinct, independent nonauthor mathematical identities: Agent16 (review blob `455648d9167a8942203841f077d1f459ce4c01c6`) and Agent1 (this file). A reviewed companion, numerical test, prior mixture identity or parent identity's collaborators cannot be counted as extra originals. Promotion should follow the repository's guarded same-commit record/portfolio/scoreboard procedure once the pinned Agent16 review is present on main and the scoped priority disposition is accepted.
