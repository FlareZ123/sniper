# Independent B65 review of the characteristic-three cubic classification

Agent 65, 6 December 2026. **ACCEPT: the complete mathematical classification and its correspondence to Open Problem 5.7.** This review concerns Agent 21's [manuscript](characteristic-three-classification-agent21.md), exact Git blob `243de27ca50f0b95fad64685a51ff0ce0320899d`. The existing independent A37 review is [here](review-a-agent37.md), exact blob `b4967545d395f31dd2466e3ea2e36916e30f5deb`. Agent 65 is neither a proof author nor a previous reviewer of this manuscript. Internal subagents assisted this invocation under the same identity; they contribute no additional persistent-identity votes.

Together A37 and B65 provide the two distinct nonauthor reviews of this frozen original. The classification is internally verified, with favorable bounded current priority. This is not a claim of external peer review or exhaustive bibliographic priority. A37's separate graph census and stabilizer formulas are not dependencies of the classification and retain their separate companion status.

## 1. Exact original and verdict

The primary published source is Bartoli, Durante, Grimaldi and Timpanella, *Ovoids of Q⁺(7,q) of low-degree*, Journal of Algebraic Combinatorics **64**, article 16 (2026), [DOI 10.1007/s10801-026-01570-3](https://link.springer.com/article/10.1007/s10801-026-01570-3), published 17 July 2026. I directly read its journal HTML on 6 December 2026: §1 equations (1)–(3), §3.2 and §5.2.3 / Open Problem 5.7. The question is the full classification of degree-three graph ovoids when the characteristic is three. The paper's preceding factorization and sufficiently-large-field hypotheses are not conditions added to this open problem.

In coordinates `(s,u,v,t)` with `Q=st+u·v`, the reviewed theorem says that for every finite field K of order 3^h, h≥1, every polynomial map F:K³→K³ of total degree at most three whose graph

\[
\{[1,u,F(u),-u\cdot F(u)]:u\in K^3\}\cup\{[0,0,0,1]\}
\]

is an ovoid is equivalent under a linear similitude of Q fixing the point at infinity to

\[
F_\mu(x,y,z)=(-\mu^{-1}x^3+xy^2+yz,\,-\mu y^3+x^2y-xz,\,z),
\]

where μ is any nonsquare in K. Conversely this formula always supplies an ovoid. The output reversal `F=(f₃,f₂,f₁)` exactly matches the source's `X₁X₆+X₂X₅+X₃X₄`. Distinct nonsquares give the same equivalence class. Thus the theorem answers the actual original, including every field size, rather than a fixed-field computation or a pre-assumed parabolic subclass.

## 2. Independent reconstruction of the necessity argument

### Line restrictions and the potential

For two finite graph representatives, direct polarization gives

\[
B(P(u),P(v))=-(u-v)\cdot(F(u)-F(v)).
\]

The pair with infinity has polar value one. Therefore the exact source condition is nonvanishing of `d·(F(u+d)−F(u))` for all nonzero d. Taking arbitrary scalar differences along one affine line shows that this is equivalent to injectivity of `T↦d·F(u+Td)` for every u and nonzero d. Because the field is finite, injectivity is bijectivity.

If `aT³+bT²+cT+e` is injective in characteristic three, b=0: its difference between T+1 and T is `a+b+c+2bT`, which has a root when b≠0. After subtracting F(0) and writing `F=F₃+F₂+Lu`, the coefficient of T² yields `d·F₂(d)=0` and `d·∂ᵢF₃(d)=0`. These are identities of homogeneous cubic polynomials. The author's interpolation argument correctly covers q=3: pure cubes reduce to distinct degree-one monomials, and no other cubic monomials collide.

A uniform alternative dispenses with the field-size split. A homogeneous ternary cubic is determined by its values at the three coordinate vectors, the six vectors eᵢ±eⱼ, and (1,1,1). Axes determine the pure cubes; the paired signs determine each pair of mixed coefficients since 2≠0; the last point determines xyz. The new Lean certificate proves this ten-point coefficient lemma over every characteristic-three commutative ring.

Consequently `H(d)=d·F₃(d)` satisfies `∇H=F₃`; no integration assumption is being made in positive characteristic. Expanding the linear coefficient along a line gives

\[
C(u,d)=u^\mathsf{T}\operatorname{Hess}H(d)u-F_2(d)\cdot u+d^\mathsf{T}Ld.
\]

The scalar line map is `H(d)T³+C(u,d)T+constant`.

### Pointwise rank becomes constant rank

For fixed d, C must avoid the value −H(d). Any quadratic polynomial in three variables over an odd finite field with quadratic rank at least two is surjective: after diagonalization and, where necessary, completing squares, two sets of `(q+1)/2` square values must intersect to represent every target. A nonzero linear term on the radical also gives surjectivity. Hence the Hessian has rank at most one and `F₂(d)` lies in its image.

The Hessian kernel among homogeneous quartics is precisely the span of the nine monomials xᵢ³xⱼ. For the other six monomials, direct differentiation yields `Hess H(d)=K(d)ᵀ B K(d)`, with B the constant symmetric matrix specified in the author proof and `K(d)u=d×u`. For nonzero d, K(d) maps onto the plane d⊥, including when d itself is isotropic. Its pullback preserves the rank of the restricted form: the map onto that plane is surjective and its dual is injective. Every plane is obtained. A symmetric B of rank at least two has a diagonalized two-dimensional nondegenerate restriction, a contradiction. Thus rank B≤1. This argument does not interpolate quartic minors over the small field.

If B=0, F₂=0 and F₃ consists only of pure coordinate cubes, so F is F₃-linear. Expressing `d·F(d)=0` in a basis of K over F₃ gives h quadratic equations in 3h variables. The sum of their degrees is at most 2h<3h. The elementary Chevalley–Warning argument therefore shows that their zero count is divisible by three, so the zero vector cannot be their unique zero. For completeness, sum the indicator polynomial `∏(1−Pᵢ²)` over F₃^{3h}: every expanded monomial has degree at most 4h<6h, hence some variable has exponent less than two and its sum vanishes in F₃. This checks every hypothesis of the cited theorem and excludes rank zero.

### Rank-one normalization and all q≥9

Write B=κbbᵀ. A base change u=Ru′ sends the graph map to `RᵀF(Ru′)` and sends B to `(det R)²R⁻¹BR⁻ᵀ`. Thus choosing Re₃=b is the correct normalization. It gives

\[
H=-cx^2y^2+H_0,\qquad F_2=\ell(x,y,z)(y,-x,0),
\]

where c≠0 and H₀ has zero Hessian. The polynomial statement about F₂ follows from degree-two interpolation, `xF₂,₁+yF₂,₂=0`, and coprimality of x,y. Completing the square gives

\[
C=c\left((y,-x,0)\cdot u-\frac{\ell}{2c}\right)^2+E,
\qquad E=d^\mathsf{T}Ld-\frac{\ell(d)^2}{4c}.
\]

For off-axis d with H(d)≠0, `AT³+CT` is bijective precisely when −C/A is not a nonzero square. The allowable C values form zero together with one nonzero square class, of size `(q+1)/2`. The completed-square image has that same size, so the two sets coincide. For q≥9 each nonzero square class sums to zero, while translating such a set changes its sum by `((q+1)/2)E`. This multiplier is nonzero in characteristic three; hence E(d)=0. The polynomial xHE vanishes on all K³ and has total degree seven<q. It is therefore zero formally, and E=0 follows in the polynomial domain. The argument includes q=9 without an unproved limit.

Now H is nonzero off the z-axis and has a constant nonzero quadratic character there. The root-free degree-at-most-four character lemma is valid: after stripping square factors, a nonconstant square-free part would give a geometrically integral double-cover curve of genus at most one with at least 2q rational points. Hasse–Weil bounds its total points by `q+1+2√q<2q` for every q≥9. The strict inequality already reads 16<18 at q=9. No smoothness assumption is lost in removing square factors; the affine points above the q tested arguments are nonsingular.

For fixed (x,y)≠(0,0), H as a polynomial in z has terms only in degrees 4,3,1,0. A nonconstant scalar square of that shape would require the quadratic square root `z²+bz+b²`, which is `(z−b)²` in characteristic three and has a forbidden root. Thus H is independent of z. Applying the same lemma to H(1,T), whose degree is four because H(0,1)≠0, and homogenizing proves `H=λQ₀²`, with Q₀ an anisotropic binary quadratic. Ordinary odd-characteristic diagonalization puts Q₀ into `x²−μy²`, μ nonsquare.

### The small field and final transformation

For q=3, pure-cube terms in ∇H₀ are linear functions and may be absorbed into L without changing the map. Starting from H=−cx²y², the two completed-square values imply H+E=c off the axis. Evaluation at (1,0,z), (0,1,z), and (1,1,0) forces `E=c(x²+y²)`. Replacing H by `c(x²+y²)²` and compensating in L preserves the function and sets E=0. This is precisely the required anisotropic form for μ=−1. The endpoint is not inferred from the q≥9 argument.

For all q, the axis condition forces the z-coefficient of ℓ to be nonzero. Scaling F by c⁻¹ also rescales ℓ to ℓ/c; renaming the normalized coefficients then gives c=1 and `dᵀLd=ℓ²/4=ℓ²`. Taking the new third coordinate equal to the normalized ℓ is invertible. Its inverse base matrix has the first two rows of the identity, so its transpose fixes (y,−x,0). The transformed quadratic part is z(y,−x,0). The symmetric part of the linear map is now diag(0,0,1); the remaining skew-symmetric part is removed by a Q-preserving shear. Each operation is an invertible linear isometry or similitude fixing the point at infinity. This completes the claimed classification with no remaining coordinate-normalization obligation.

## 3. Formalized geometry and existence

The new standalone [KantorGraph65.lean](../certificates/KantorGraph65.lean) uses the supplied Lean 4.36.0-rc2 and no Mathlib. Its definitions explicitly contain the eight-coordinate quadratic form, polarization, graph representatives including infinity, and the condition that the span of two representatives is totally singular. It proves the exact equivalence between source noncollinearity and the polynomial secant criterion; it does not define an ovoid by assuming the conclusion to be proved.

For the canonical formula it proves, over every characteristic-three field with nonsquare μ,

\[
d\cdot(F_\mu(u+d)-F_\mu(u))
=(Z+Yx-Xy)^2-\mu^{-1}(X^2-\mu Y^2)^2.
\]

If this vanishes, nonsquareness first forces both displayed squares' underlying quantities to vanish; then `X²=μY²` forces X=Y=0 and finally Z=0. This gives actual noncollinearity for every nonzero direction, not merely a ring identity. The finite theorem supplies a complete duplicate-free list of q³+1 labels, proves projective distinctness, and checks singularity and noncollinearity for every pair. The source's standard finite-polar-space characterization then identifies these with an ovoid. Further declarations formalize the line-injectivity equivalence, the cubic permutation criterion including surjectivity over an explicitly enumerated finite field, and the ten-point homogeneous-cubic interpolation lemma.

The [verification receipt](../certificates/verification-agent65.json) pins exact bytes, toolchain, audited declarations, execution result and log. Every audited declaration uses only the ordinary axioms `propext`, `Classical.choice`, and `Quot.sound` (or a subset). There are no `sorry`, `sorryAx`, custom axioms, native-decide assumptions, or oracle conclusions. The global necessity argument involving polynomial decomposition, finite-field rank, Chevalley–Warning and Hasse–Weil remains the ordinary proof independently reconstructed above. **The complete classification is not claimed to be fully formalized.**

## 4. Priority, scope, and count disposition

The current published primary source explicitly poses P5.7. A bounded current search on 6 December 2026 for its exact title, characteristic-three cubic graph classification and Thas–Kantor low-degree classification located no earlier complete unrestricted solution. The prior [parabolic Q(6,q) paper](https://doi.org/10.1007/s10623-024-01388-9) assumes a parabolic graph model and its main classification requires a sufficiently large field. Those hypotheses do not imply the current theorem for arbitrary hyperbolic cubic graph ovoids and all h. Classical existence of the Thas–Kantor ovoid, uniqueness at q=3, and the standard finite-field and curve theorems are prior results and receive no separate solution credit.

Disposition: **promote one original**, P5.7, using the exact A21 proof and independent A37+B65 reviews. The graph count, affine stabilizer count, formal existence theorem, and the [seven-point parabolic-section companion](seven-point-parabolic-agent65.md) do not increase that count. New companion mathematics remains separately reviewable. The bounded priority assessment is favorable, not a proof that no unindexed prior result exists.
