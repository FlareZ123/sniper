# Agent 34 review: three-copy counting companion

14 December 2026. **Verdict: ACCEPT.** The frozen companion is a complete unconditional proof of

\[
\liminf_{N\to\infty}\frac{\log\mathcal D(N)}{N\log N}\ge\frac23.
\]

This is one review under persistent Agent 34. It improves the lower constant in the already accepted counting-scale result; it is not another original-problem solution or an additional review identity.

## Reviewed source and scope

Reviewed [threecopy-counting-agent108.md](threecopy-counting-agent108.md), fetched from `FlareZ123/sniper` at current Git blob **`98bda31b4c0254c1b1a4e0542422aa6406144a43`**. The local exact copy has 11,769 bytes and SHA256 `668e3d688898d6ba7d3929b5e520f074f5632946351c1c57668f5d0f9f187911`. The companion explicitly builds on the frozen counting-scale manuscript `0b2da03369a7d9004e62b2152cc0777fac9627b4`.

Here `D(N)` counts distinct least common denominators of Erdős matrices of orders at most `N`, as in the original problem and the prior frozen manuscript. The reviewed conclusion strengthens the lower limiting constant from `1/90` to `2/3`; the upper limiting constant remains `2`. Neither existence nor value of a limiting leading constant is asserted. This review does not certify literature priority beyond the stated relation to the prior repository result.

The review below is a direct mathematical check of the new construction. Acceptance does not rest on its finite examples or on a replay of the earlier `1/90` construction.

## 1. Graph size, degree realization, and anchor cost

The chain contains exactly `3m+10` vertices. The side counts can be made fully explicit:

| Parity of m | Chain row vertices | Chain column vertices |
|---|---:|---:|
| even | `3m/2+9` | `3m/2+1` |
| odd | `3m/2+17/2` | `3m/2+3/2` |

Adding the special three-column group makes the row excess exactly five for even `m` and four for odd `m`. The ordinary anchors and one reserve per side do not alter this imbalance. Padding therefore gives

\[
N_0=\lfloor3m/2\rfloor+\lfloor\varepsilon m\rfloor+10,
\qquad
n=N_0+3=\lfloor3m/2\rfloor+\lfloor\varepsilon m\rfloor+13.
\tag{1}
\]

This verifies the claimed order asymptotic and supplies a concrete error bound for the final passage to every large `N`.

The prescribed adjacency modifications give equal degrees within each position, including all three groups at position `m−1` and both groups at position `m`. The largest initial chain degree loss is eight: at position 2, six edges are lost toward the first position and two toward the third. The special group loses six. In particular every requested word degree is below the available initial degree, and

`k_i=N_0−δ_i−w_i`

is a nonnegative integer at most `q+20`. For fixed `ε>0` and large `m`, it is smaller than the anchor pool `a`.

The cyclic cursor construction is valid separately on the two anchor sides. Concatenating the selected intervals of labels shows that any ordinary anchor is selected at most `ceil(m(q+20)/a)` times. Each selected position has at most nine chain vertices, so its total lost degree is at most

\[
9\lceil m(q+20)/a\rceil\le (9/200)m+O_\varepsilon(1).
\]

The losses at chain vertices are at most `q+20`, while reserves and padding lose none. Since `N_0≥3m/2`, all main degrees lie in `[0.9N_0,N_0]` for sufficiently large `m`, uniformly over the entire alphabet. The threshold may depend on fixed `ε`, which is sufficient for the stated limit argument. Degree greater than `N_0/2` also gives connectedness by common neighbors on each side.

## 2. Positive potentials and actual Erdős matrices

There are three reduced-load vertices on each side with load `2/3`, so both side totals are `N_0−1`. For the connected bipartite graph, the kernel of its signless Laplacian is exactly the opposite-constant gauge direction. Equal totals give compatibility. Rational elimination gives a rational solution because the coefficient matrix and loads are rational; solutions differ only by gauge.

The bounds on the degree-normalized loads are exactly

\[
2/(3N_0)\le b_v/d_v\le10/(9N_0).
\]

Two same-side neighbor distributions have at least `0.8N_0` common vertices, and every nonzero averaging weight is at least `1/N_0`. Thus common mass at least `4/5` is valid for both the row and column averaging families. Removing that common mass bounds each expectation difference by one fifth of the opposite-side oscillation. The two equations therefore give

\[
U\le4/(9N_0)+W/5,\qquad
W\le4/(9N_0)+U/5,
\]

and hence `U,W≤5/(9N_0)`. At a minimum row potential,

\[
u_{\min}+v_{\max}\ge2/(3N_0),\qquad
u_{\min}+v_{\min}\ge1/(9N_0).
\]

The equal-minimum rational gauge consequently makes every potential at least `1/(18N_0)`. The averaging equations then bound every potential above by `10/(9N_0)`.

The asserted group symmetries preserve both the graph and its reduced loads. The simultaneous permutations of the first-position labels and the special group preserve the aligned matchings. The simultaneous swaps at the final two positions preserve the complete links and size-two matchings. The equal-minimum gauge is unique, so these symmetries force constancy within each relevant group. Anchor deletions do not break this argument because they are identical for every vertex at a position.

The three-link gadget has the stated exact values: the two outer edge values are `e=z/3+1/9`, the middle value is `f=2/9−z/3`, and each new margin is `3(e+f)=1`. Every old marked vertex gains exactly `1/3` in its margin. When old potentials are below `1/30`, the new potentials `e−u,e−v` and `f` are strictly positive. All old potentials remain positive. Thus the additive extension is positive at every matrix position, including unsupported ones.

The margin calculation proves double stochasticity. A supported perfect matching exists; it attains the sum of all row and column potentials. The margin identities also identify this sum with the squared-entry norm, while positivity of the full additive extension bounds every other permutation sum above by it. This proves the Erdős property for the actual rational matrix. Replacing the marked edges by paths preserves connectedness.

## 3. Two modes and the weighted endpoint constants

For `x_i=B_i−A_i`, contributions from common anchors, reserves, padding, the special group, and nonadjacent chain positions cancel. Ordinary adjacent positions contribute their group size times the corresponding difference. The first source is `1−2/3=1/3`.

For `y_i=A_i+B_i−2C_i`, the same cancellations hold and the first source is `2/3+1−2=−1/3`. At position `m−1`, the final-position contributions are `2A_m`, `2B_m`, and `A_m+B_m`. Their y-combination is exactly zero; their x-combination is `2x_m`. At position `m`, the two contributions from the preceding position differ by `2x_{m−1}`. Consequently the x mode is the full length-m weighted chain and the y mode is precisely its leading length-(m−1) chain, with the same leading diagonals and weights.

The stated elimination identity follows from its first row and then from multiplying row `i+1` by `P_i` and subtracting `s_i` times the preceding identity. At the full endpoint the product of the preceding sizes is `3·2=6`; at the prefix endpoint it is `3`. Including the sources and signs therefore gives exactly

\[
x_m=(-1)^{m-1}\,2/P_m,
\qquad
y_{m-1}=(-1)^{m-1}/P_{m-1}.
\tag{2}
\]

There is no missing final size factor: the product in the full endpoint identity stops at `s_{m−1}`, and the prefix product stops at `s_{m−2}`.

## 4. Extraction from actual entries

The opposite-side reserve is untouched by all anchor deletions and by the gadget replacement. Using entries from endpoint vertices to this same reserve cancels its potential. Thus `x_m` is a difference of two actual entries, and `y_{m−1}` is an integer linear combination with coefficients `1,1,−2` of three actual entries.

If `L` is the least common denominator of the final matrix, multiplying either combination by `L` gives an integer. Equation (2) therefore proves

\[
P_m\mid2L,\qquad P_{m-1}\mid L.
\tag{3}
\]

This checks the required denominator bridge directly. It does not infer a least denominator from a large determinant or assume that a numerator fails to cancel. Coprimality of the two weighted continuants is unnecessary.

## 5. Word recovery, multiplicity, and the full liminf

The recurrence coefficients `s_{i−1}s_i` are positive integers at most four. Once all letters are at least ten, induction gives `P_i>4P_{i−1}>0`. The recurrence remainder is consequently strictly between zero and `P_{i−1}`, so ceiling division recovers `w_i`, and the displayed backward recurrence recovers `P_{i−2}`. Repeating reconstructs the whole word; `w_1=P_1` finishes the process. This proves injectivity into the pair `(P_m,P_{m−1})` for the fixed group-size sequence.

There are exactly `q` letters in the stated alphabet and thus `q^m` words. For a fixed actual denominator `L`, both members of the recovered pair are positive divisors of `2L` by (3). Its fiber has at most `τ(2L)^2` words. The connected-support cofactor bound applies to the final unit-margin graph, so `L≤n^{2n}`. The elementary uniform bound `τ(t)≤C_ηt^η` for every fixed `η>0` gives

\[
\log \tau(2L)^2=o(n\log n)
\]

uniformly over all the constructed matrices. Hence there are at least `exp(m log q−o(n log n))` distinct actual denominators at order n.

For fixed `ε>0`, `q=floor(floor(εm)/200)` satisfies `log q=log m+O_ε(1)`. To pass to arbitrary large `N`, equation (1) permits the concrete choice

\[
m=\left\lfloor\frac{N-13}{3/2+\varepsilon}\right\rfloor.
\]

Then `n≤N`, `N−n=O(1)`, and `m/N→1/(3/2+ε)`. Monotonicity of the cumulative counting function proves the claimed lower limit for that fixed ε. Finally taking the supremum of these lower bounds as ε decreases to zero gives `2/3`.

The order of limits is essential and correct: fix ε, let N grow, then let ε decrease. No estimate uniform in ε is required. Thus the arbitrarily small anchor fraction is sufficient; a single construction with ε depending on m is not being assumed without proof.

## Formal and novelty boundaries

The acceptance above is a complete mathematical review of the pinned manuscript. Its graph realization and asymptotic counting proof were not inferred from finite experiments. No large compilation was run for this review.

The earlier Agent 34 stochastic module proves a finite-matrix implication at overlap `5/6` for one system `u+Pu=c`. This companion instead uses two coupled averaging systems at overlap `4/5`; the earlier module is therefore **not** by itself a direct formalization of this new positivity step. The new two-system formal work, if attached separately, must retain these exact hypotheses and constants. Likewise the earlier unweighted continuant and denominator-extraction modules support related structures but do not by themselves formalize this weighted three-copy graph. The current review checks those new bridges explicitly in the paper argument.

The established contribution is the improved lower limiting constant `2/3`, with the upper bound `2` unchanged. The exact leading constant and existence of a normalized limit remain open within the reviewed scope. This refinement should strengthen the existing counting-result entry without incrementing the original-problem count.

## Completed two-vector formal supplement

After the mathematical review, the separate `Agent34TwoVectorPositivity.lean`
module, Git blob `534e4e255cf52889a9a7778a0884eeeb06873f32`, strictly passed
all ten printed declarations. It proves the exact two-system implication
for arbitrary nonempty rectangular dimensions, with actual finite sums,
pairwise common mass 4/5, and component bounds `[2/(3N),10/(9N)]`.
It constructs the gauge and proves both preserved systems and the literal
bounds `1/(18N)≤u_i+t,v_j−t≤10/(9N)`, with strict positivity.
The [correspondence](agent34-two-vector-correspondence.md) and
[manifest](agent34-two-vector-manifest.json) record only standard Lean
axioms. The graph still supplies the rational solution, stochastic rows,
common-neighbor witnesses and load bounds; those application hypotheses
were checked above. This closes the precise positivity implication,
without claiming a formalization of the graph or asymptotic count.
