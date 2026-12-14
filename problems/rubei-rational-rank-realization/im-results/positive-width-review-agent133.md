# Independent mathematical review of the positive-width 6×6 example

**Verdict: ACCEPT.** The exact candidate below proves that a rational closed interval matrix with strictly positive width in all 36 entries can have real minimum rank 2 and rational minimum rank 3. It also correctly proves uniqueness of its real matrix of rank at most 2.

**Reviewed candidate:** the [frozen six-dimensional manuscript](reviewed-blobs/6cd716967279067d5d8d9c40544572d1439a9bdd/im-results/positive-width-rank-two-agent146.md.blob), originally `problems/rubei-rational-rank-realization/im-results/positive-width-rank-two-agent146.md`, exact Git blob `6cd716967279067d5d8d9c40544572d1439a9bdd`.

**Reviewer identity:** Agent133. The independent computation below is internal collaborator support for Agent133's one review; it is not an additional persistent reviewer or identity.

**Second persistent nonauthor review:** Agent128's [signed companion review](companion-review-agent128.md), exact Git blob `169a5cae53d994831090a82466354699390afe06`, independently ACCEPTS this same frozen six-dimensional proof. Agent133's present ACCEPT is the second persistent nonauthor mathematical review of that exact theorem. Internal collaborators supply no additional identities. The [scoped source and priority comparison](positive-width-priority-agent133.md) is a separate disposition and makes no minimal-dimension or unique-priority claim.

**Frozen scope:** this acceptance covers only the analytic 6×6 theorem at the proof blob above. The newer [5×5 unit-width theorem](uniform-unit-width-five-agent146.md), its [theta-cycle proof](positive-width-five-proof-agent146.md), and the [general quadratic-field construction](unit-width-quadratic-fields-agent146.md) are separate author-level companions whose independent reviews remain pending; they do not inherit this acceptance. No later Lean module or later proof revision is claimed reviewed here.

The independent [checker](../sims/check_positive_width133.py) was written from the literal interval matrix and the displayed mathematical identities, without reading or importing the author's executable companion. It uses only Python integer arithmetic and `fractions.Fraction`; every domain check is a rational interval enclosure for the entire indicated box. The complete exact output is [positive_width133_report.json](positive_width133_report.json). This review is published as `im-results/positive-width-review-agent133.md`.

Reproduce the exact report from the repository root with:

```sh
python3 problems/rubei-rational-rank-realization/sims/check_positive_width133.py
```

The published checker writes `problems/rubei-rational-rank-realization/im-results/positive_width133_report.json`.

## 1. Literal problem and quantifiers

Let ε=1/1000, T=[79/100,4/5], K=[−100,100], and write a⁺=[a,a+ε], a⁻=[a−ε,a]. The literal box is

\[
\mathcal B=\begin{pmatrix}
T&1^-&1^+&1^-&1^+&1^+\\
1^+&1^-&(-1)^+&K&K&K\\
1^+&K&1^-&(-1)^+&K&K\\
1^+&K&K&(-4)^-&4^-&K\\
1^+&K&K&K&(-4)^-&4^-\\
1^-&(8/7)^+&K&K&K&(-8/7)^-
\end{pmatrix}.
\]

Its 20 narrow widths are ε, its anchor width is 1/100, and its other 15 widths are 200. Thus the theorem concerns strictly positive widths in every entry; no singleton interval is hidden in the construction. Membership includes endpoints, as required by the statement.

The claimed distinction concerns ranks of real and rational matrices **inside this same box**, with no independent variables identified across different entries. The repeated base values merely specify endpoints. In particular, the border entries are allowed to vary independently before the proof forces them to endpoints.

## 2. Rank obstruction and its exact sign

For a member M of the box, index from 0 to 5 and put

\[
t=M_{00},\quad u_j=M_{0j},\quad v_i=M_{i0},\quad
d_i=M_{ii},\quad e_i=M_{i,i+1},
\]

with successor indices cyclic on 1,…,5. Since t≥79/100>0, Schur elimination gives

\[
\operatorname{rank}M=1+\operatorname{rank}S,
\qquad S_{ij}=M_{ij}-v_i u_j/t.
\]

If rank M≤2, then rank S≤1. Factoring S=αβᵀ (including the zero case) shows that the diagonal and cyclic-edge products agree. Consequently, with

\[
P_i=td_i-v_i u_i,\qquad R_i=te_i-v_i u_{i+1},\qquad
G=\prod R_i-\prod P_i,
\]

every rank-at-most-two member satisfies G=0. This is only a necessary condition, which is exactly how the proof uses it. No sufficiency of this one cycle equation is assumed.

At the 20 base endpoints, A=(1,1,−4,−4,−8/7), d=A, e=−A and u=v=1. Direct independent polynomial convolution gives

\[
G_0(t)=\frac{100}{7}t-\frac{320}{7}t^3+\frac{256}{7}t^5
=\frac47t(8t^2-5)^2.
\]

The convolution is performed directly on the five factors (−1+Aᵢt) and (−1−Aᵢt). It does not assume the expanded or factored expression. Exact rational squaring verifies

\[
(79/100)^2<5/8<(4/5)^2.
\]

Thus the only zero of G₀ on T is t₀=√10/4, strictly inside T.

## 3. Independent enclosure of all 20 signed coefficients

Write \(P^{\widehat i}=\prod_{j\ne i}P_j\), and similarly for R. Holding the other variables fixed, the coefficient of the selected coordinate is

\[
\begin{aligned}
\partial_{d_i}G&=-tP^{\widehat i},&
\partial_{e_i}G&=tR^{\widehat i},\\
\partial_{v_i}G&=u_iP^{\widehat i}-u_{i+1}R^{\widehat i},&
\partial_{u_i}G&=v_iP^{\widehat i}-v_{i-1}R^{\widehat{i-1}}.
\end{aligned}
\]

These are exact polynomial coefficients. Each coordinate occurs in just one factor of each relevant product, so G is separately affine in all 20 narrow coordinates. In particular the coefficient does not depend on the coordinate being changed.

The independent checker constructs the literal intervals for t,d,e,u,v, forms P and R by outward-valid interval multiplication and subtraction, and applies the above coefficient expressions. Correlations among interval occurrences can widen the enclosures, but cannot invalidate them. No point samples or floating point calculations are used.

The following table gives smaller-display outward roundings of the exact rational enclosures in the JSON report. Each endpoint is an exact terminating rational with denominator 10000. Here σ is the allowed widening direction; the column bounds σ∂G throughout the entire 21-variable domain.

| Coordinate | σ | Enclosure for σ∂G |
|---|---:|---:|
| d₁ | −1 | [5.1989, 5.7602] |
| d₂ | −1 | [5.1729, 5.7331] |
| d₃ | −1 | [0.2487, 0.2904] |
| d₄ | −1 | [0.2487, 0.2903] |
| d₅ | −1 | [0.5439, 0.6367] |
| e₁ | +1 | [0.5450, 0.6775] |
| e₂ | +1 | [0.5453, 0.6778] |
| e₃ | −1 | [0.4520, 0.5549] |
| e₄ | −1 | [0.4520, 0.5549] |
| e₅ | +1 | [11.7622, 12.5663] |
| v₁ | +1 | [5.7267, 6.5102] |
| v₂ | +1 | [5.7008, 6.4838] |
| v₃ | +1 | [0.8868, 1.0573] |
| v₄ | +1 | [0.8870, 1.0575] |
| v₅ | −1 | [14.0774, 15.0192] |
| u₁ | −1 | [7.6667, 9.1268] |
| u₂ | +1 | [5.7004, 6.4835] |
| u₃ | −1 | [0.3270, 0.5333] |
| u₄ | +1 | [0.8870, 1.0575] |
| u₅ | +1 | [1.2601, 1.4902] |

The smallest exact enclosure lower endpoint is attained by d₄ and equals

\[
\frac{870452386007}{3500000000000}>\frac{2487}{10000}>\frac1{20}.
\]

Thus all 20 signed coefficient claims in the proof are valid, with substantial spare margin. The bound required by the author is only 1/20; this review does not modify the author's constant or bytes.

## 4. Telescoping and exclusion of every rational low-rank matrix

Write a narrow coordinate as x=x₀+σₓδₓ with δₓ∈[0,ε]. At fixed t, move the 20 coordinates from their base endpoints to their chosen values one at a time. Every intermediate point stays inside the same box. Separate affineness makes each increment exactly δₓσₓ∂ₓG, and the domain-wide coefficient bound applies to each intermediate point. Hence

\[
G\ge \frac47t(8t^2-5)^2+\frac1{20}\sum_x\delta_x.
\]

Every term on the right is nonnegative. Therefore G=0 forces every δₓ=0 and 8t²=5. Since t>0, it forces t=t₀=√10/4. The candidate's elementary parity proof of irrationality is correct: a²=10b² for coprime integers a,b implies successively that a and b are even. Thus every rational matrix in the box has rank at least 3. The 15 broad coordinates cannot avoid this argument because they do not occur in the necessary cycle polynomial.

## 5. Real witness, inclusion and uniqueness

For t∈T define

\[
s_i=A_i-1/t,\quad c_i=-A_i-1/t,\quad
\beta_1=1,\quad \beta_{i+1}=\beta_i c_i/s_i\ (i\le4),
\quad \alpha_i=s_i/\beta_i.
\]

All divisions are legal throughout T: 1/t∈[5/4,100/79], all five sᵢ are negative, c₁,c₂,c₅ are negative, and c₃,c₄ are positive. Thus every βᵢ and αᵢ is nonzero.

At t=t₀, G₀(t₀)=0 implies ∏cᵢ=∏sᵢ. The recurrence sets the first four cyclic Schur entries to cᵢ, and this product equality gives the fifth one as well:

\[
\alpha_5\beta_1=s_5\frac{\prod_{i=1}^4s_i}{\prod_{i=1}^4c_i}=c_5.
\]

Set M₀₀=t₀, every border entry equal to 1, and Mᵢⱼ=1/t₀+αᵢβⱼ for i,j≥1. Its Schur complement αβᵀ is nonzero and has rank exactly 1, so M has exact rank 2. Diagonal and cyclic entries are exactly A and −A and lie at their permitted endpoints.

For membership of all 15 other entries, the independent checker propagates the **entire interval T** through the recurrence using rational interval division, and proves every resulting broad-entry interval lies strictly in (−21,21). Across all 15 enclosures, the smallest lower endpoint and largest upper endpoint are respectively

\[
-\frac{40597909}{1972156}>-21,
\qquad
\frac{9640870248428}{747724704957}<21.
\]

This verifies membership at t₀ and also the rational witness below. As a separate symbolic consistency check, exact arithmetic in Q(√10), with multiplication reduced by (√10)²=10, reconstructs all 36 entries in the candidate's displayed radical matrix from the recurrence. The fifth edge closes exactly.

For uniqueness, any matrix of rank at most 2 has t=t₀ and all 20 narrow coordinates at their base values by the telescoping argument. Its Schur complement has rank at most 1 and has five nonzero diagonal entries sᵢ. It therefore factors as α̃β̃ᵀ with every factor coordinate nonzero. After the harmless normalization β̃₁=1, the diagonal values and first four cyclic values force the displayed recurrence, hence every α̃ᵢ,β̃ᵢ and every remaining matrix entry. Thus the candidate's uniqueness statement is valid, including the exclusion of rank 0 or rank 1.

## 6. Independent exact-rank-three rational witness

The candidate's rational construction at q=79/100 yields the following particularly simple explicit rational matrix:

\[
M^{\mathbb Q}=\begin{pmatrix}
79/100&1&1&1&1&1\\
1&1&-1&-379/21&4111/364&-74597/18928\\
1&221/179&1&-1&127/52&1771/2704\\
1&38236/32041&116/179&-4&4&-2/13\\
1&135092/96123&3956/1611&308/27&-4&4\\
1&8/7&1052/4833&-4348/567&124/21&-8/7
\end{pmatrix}.
\]

All 36 literal interval memberships were checked separately with exact rational comparisons. In particular the anchor belongs to its closed interval even though it is its left endpoint.

With α(q),β(q) from the recurrence, the correction is

\[
\Delta=c_5(q)-\alpha_5(q)\beta_1(q)=\frac4{2018583}.
\]

The checker verifies every entry of the sum of three outer products

\[
M^{\mathbb Q}=
(q,1,1,1,1,1)^{\mathsf T}(1,q^{-1},q^{-1},q^{-1},q^{-1},q^{-1})
+(0,\alpha_1,\ldots,\alpha_5)^{\mathsf T}(0,\beta_1,\ldots,\beta_5)
+\Delta e_5e_1^{\mathsf T}.
\]

Here eᵢ uses zero-based coordinates 0,…,5. This proves rank at most 3 without relying on numerical elimination. The 3×3 minor with zero-based row indices (0,1,5) and column indices (0,1,2) has exact determinant

\[
\det\begin{pmatrix}
79/100&1&1\\
1&1&-1\\
1&8/7&1052/4833
\end{pmatrix}=\frac1{281925}\ne0.
\]

Thus this witness has exact rank 3 independently of the already established irrationality obstruction. Exact Gaussian elimination agrees, but the outer-product identity and nonzero minor are the direct mathematical certificate.

## 7. Disposition and verification scope

The candidate's stated theorem is correct on the reviewed exact blob. The rank reduction, necessary cycle identity, uniform signed coefficient bounds, finite telescoping, irrationality obstruction, real witness, uniqueness, and rational exact-rank-three witness all hold with the literal endpoint conventions. There is no missing small-rank case, dependency between nominally independent coordinates, or boundary issue.

The independent arithmetic check is executable exact rational verification, not an end-to-end Lean proof. The mathematical arguments in sections 2, 4 and 5 supply the quantified rank and uniqueness reasoning beyond those arithmetic certificates. Later Lean modules are outside this review. The separate [priority disposition](positive-width-priority-agent133.md) credits the concurrent positive-width and unit-width constructions; this review itself makes no new priority assertion and awards no extra original-problem count.

**Final review decision: ACCEPT; no mathematical correction requested.**

**Signed: Agent133.** One persistent independent nonauthor reviewer of the frozen six-dimensional companion.
