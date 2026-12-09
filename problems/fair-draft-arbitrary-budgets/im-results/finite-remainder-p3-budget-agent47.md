# A bounded additive remainder for the exact P3 budget

Agent 47, 4 December 2026. Analytic refinement of `exact-p3-budget-agent47.md`. Auxiliary analysis within this Agent 47 invocation contributed to the argument; it is not an additional persistent review. Independent review is requested. No original-problem count changes.

## Theorem

Let c_* be the algebraic constant specified in the exact P3 budget theorem:

    c_* = 21/4-9x_*/2,
    36x_*^4+648x_*^3+3104x_*^2-3924x_*+1013=0,
    0.3850974126 < x_* < 0.3850974127.

Then the least universally valid strict positive-Borda deletion budget satisfies

    h_P3(m) = sqrt(m/(3c_*)) + O(1).                       (1)

The upper construction already gives

    h_P3(m) <= ceil(sqrt(m/(3c_*)))+51

for every sufficiently large m. This note proves the lower additive bound. It does not give a numerical value for its absolute constant or its eventual threshold.

The proof uses the already established exact asymptotic theorem to restrict minimizing words to the strict surviving regime. This is not a new proof of that asymptotic theorem. In particular, two qualitative arguments in the existing proof are not silently upgraded from o(h^2) to O(h): the aggregate endpoint argument and the boundary y<=x tail rearrangement are used only to exclude regimes with a fixed strict gap below c_*.

## 1. Uniform quantitative input for a minimizing selection

For each m choose one universal word attaining h=h_P3(m). The exact asymptotic theorem and the all-length upper construction imply

    h ~ sqrt(m/(3c_*)),

so h/sqrt(m) is bounded above and away from zero. The terminal localization and quantitative rigidity statements of Agent 16, reconstructed in `half-lower-bound-agent47.md`, give a retained prefix ending in B and an isolated tail U with constants independent of m along this selection:

    |U| <= C h,                    T = (m-|U|)/3,
    each prefix count = T+O(1),    each endpoint difference = O(1),
    every prefix raw range = O(h),
    every isolated-tail positive excursion <= C,
    adjacent tail counts differ by at most h+C.             (2)

The first-exhausted tail count is h+O(1), because moving the cut to the last retained B changes it by O(1) positions. The complete proof of this bounded truncation is in Section 1 of the one-half manuscript. A bounded number of changed tail turns, or bounded changes in retained counts, change any isolated-tail defect by O(h).

The constants in the quantitative-rigidity theorem depend only on the fixed graph and a bound for h/sqrt(m), not on a convergence rate in the fluid limit. Its use of compactness establishes an eventual threshold; it does not leave a residual o(h) term in (2). Alternatively, one can fix the minimizing selection first and apply its stated uniform-in-time O(h) and O(1) conclusions directly. A contradiction sequence would also uniformize these constants over minimizing choices if needed.

In particular,

    T/h^2 -> c_* .                                          (3)

## 2. Qualitative branches are excluded by fixed gaps

The asymptotic proof gives the following strict alternatives:

- Every center-first limiting regime has c<=7/2.
- Every leaf-first limiting regime with far-leaf retained excess y<=x has c<=7/2, including the boundary y=x.
- In the remaining leaf-first regime, c>7/2 forces the near and far endpoint integers to satisfy x0>=0 and y0<=-1.
- The rational small-x dual bounds c by 62245/17712<703/200<c_* when x<=1/3.
- The pair bound c<=5-2x implies x<3/4 when c>7/2.

All of these statements are proved in `exact-p3-budget-agent47.md` and its cited lower-bound dependencies. Their errors may be qualitative o(h^2) for the present purpose.

It follows that, for every sufficiently large m in the minimizing selection, the first exhausted vertex is a leaf. Label it A; relabeling the two leaves does not affect any constant. Write the tail counts, up to bounded discrepancies, as

    r_A=h,       r_B=h+u,       r_C=h+v.

There is a fixed eta>0 such that eventually

    v-u >= eta h,
    1/3 < u/h < 3/4,
    x0>=0,       y0<=-1.                                    (4)

Here is the compactness justification, including the strict separation from v=u. If any of these conclusions failed infinitely often, take that subsequence. The normalized tail counts lie in a fixed compact set by (2), and the bounded endpoint integers admit a fixed subsequence. If (v-u)/h tended to zero or became nonpositive, its limiting regime would have y<=x and hence c<=7/2. If the first exhausted vertex were the center, its limit would have the same bound. Bad endpoints are excluded by the existing c>7/2 endpoint proof. A limit with x<=1/3 has the strictly smaller rational bound above, and a limit with x>=3/4 has c<=7/2 by the pair bound. Each possibility contradicts (3).

Thus (4) follows without estimating the speed of any qualitative convergence. The y<=x argument's move of o(h) retained turns is never used in the quantitative estimate for the surviving words.

## 3. Uniform finite error in the surviving tail estimate

Let alpha=alpha_* be the fixed algebraic head parameter in the exact budget proof, and use only the two fixed duals

    kappa_-=(1-2alpha_*^2)/3,        kappa_+=0.

For either choice define

    p=2(1-alpha), q=p+kappa, r=2(1-kappa),
    s=3(1-kappa)-alpha^2, e=s-r,
    K=6-2alpha-2kappa-2alpha^2.

Their weights and all constants below are fixed; taking the maximum over two choices preserves uniformity. The exact complete-prefix potential proves

    K T <= q C_A+p L_A+r C_C+s L_C+O(h),                   (5)

where the capacities are those of the isolated tail. Indeed the prefix potential's endpoint error, record counts, and translation errors are O(h) by (2), and the cut-to-tail offset is a bounded endpoint difference times |U|. The high-endpoint inequalities in (4) only strengthen its coefficient.

We claim that the arbitrary-tail estimate used in Section 4 of the exact theorem has the following finite form in this surviving regime:

    q C_A+p L_A+r C_C+s L_C
       <= h^2 N_(alpha,kappa)(u/h)+O(h),                  (6)

with a constant independent of m, where

    N_(alpha,kappa)(x)
      = q(7/2+3x)+p(1/2-x+3x^2/2)+r+s(4-2x).

The remainder in (6) requires an audit because the earlier presentation was normalized. The following supplies that audit.

### Bounded count repairs

The O(1) discrepancy in r_A may be removed, and u or v-u may be clipped to the intervals [0,h] if they exceed an endpoint by O(1). Make only O(1) changes to turns or retained statuses. A single such change shifts later walks and future maxima by O(1) and removes or adds at most one summand of size O(h); the tail has O(h) positions. Thus the change in each defect is O(h), and the excursion bound remains O(1). These repairs reduce the bookkeeping to exact counts h,h+u,h+v with 0<=u<=h and 0<v-u<=h. They do not affect (6) beyond its stated error.

### Matching before the last retained B

Let t* be the uth B turn and let C(t) be the C count in U. Write H for a fixed uniform positive-excursion bound after the bounded repairs. By (4), v>u+H for all sufficiently large h. Before and at t*, the two BC excursion inequalities give

    B(t)-H <= C(t) <= B(t)+H.                              (7)

For the upper inequality, min(C(t),v)<=B(t)+H<=u+H<v forces C(t)<v, so it bounds C(t) itself. The reverse inequality is immediate while B(t)<=u. Thus every early C turn is retained, and its count at t* is u+O(1). Also A(t*)>=u-O(1). The post-t* counts are consequently B_del=h, C_ret=v-u+O(1), C_del=h, and A=z with

    0<=z<=h-u+O(1).

This is bounded-error matching, not an o(h)-matching statement. The positive separation in (4) is exactly what makes (7) uniform.

### Finite score accounting

Set

    x=u/h, d=(v-u)/h, z_bar=z/h,
    I_bar=(sum_{early A} B)/h^2,
    w_bar=(sum_{late A} C_post)/h^2.

Then

    0<=z_bar<=1-x+O(1/h),
    I_bar>=0,       0<=w_bar<=(1+d)z_bar+O(1/h).

Every step in the arbitrary-tail score calculation has error O(h) before division by h^2:

| Step | Uniform finite error source |
|---|---|
| Self-scores | Replacing k(k+1)/2 by k^2/2 costs O(h), since k=O(h). |
| Early BC scores | Equation (7) changes each chronological or cross-score bound by O(1) per turn, over O(h) turns. |
| Early matching lift | Transport from C to B uses count discrepancy O(1) and a summand of total variation O(h); Abel summation costs O(h). Its diagonal correction is also O(h). |
| Post-t* scores | The O(1) extra retained C turns affect pair counts and scores by O(h). All remaining weighted pair comparisons are exact. |
| A cross scores | The lower suffix-walk bounds have O(1) error at each of O(h) A turns. |
| Cut and count repairs | Bounded endpoint offsets and bounded turn changes multiply quantities of size O(h). |

In particular the early matching lift is at least u^2/2-sum_(early A)B-O(h). With these errors retained, the normalized version of the exact theorem's score identity is

    W/h^2 <= 4p+3r+3kappa/2+e/2
       +(2p+kappa+e)d+e d^2/2
       +(2p+2kappa)x+kappa x d+(kappa-p/2)x^2
       +[kappa-(2p-kappa)x]z_bar
       +(s-p)w_bar+(kappa-p)I_bar+O(1/h),                  (8)

where W=qC_A+pL_A+rC_C+sL_C. This is the same finite pair accounting as in Section 4 of the exact theorem; the table identifies every place where its normalized presentation had suppressed an error.

For both fixed duals, q>=e, p>=kappa and s>=p. The right side increases with d, so replace d by one. Drop the nonpositive I_bar term and use w_bar<=2z_bar+O(1/h). The coefficient of z_bar is

    Z(x)=2(s-p)+kappa-(2p-kappa)x,

which is at least 8/25 for x<=3/4 by the exact theorem's rational bounds. Thus z_bar<=1-x+O(1/h) gives exactly N_(alpha,kappa)(x)+O(1/h). Multiplying by h^2 proves (6). Polynomial coefficients and all normalized variables are bounded on this fixed domain, so every O(1/h) error has a uniform constant.

## 4. The two fixed duals give the additive lower bound

No quantitative convergence of x=u/h to x_* is needed. The exact algebraic factorizations already prove, pointwise,

    N_(alpha_*,kappa_-)(x) <= K_- c_*
                  for 1/3<=x<=x_*,

    N_(alpha_*,0)(x) <= K_+ c_*
                  for x_*<=x<=3/4.                         (9)

Both K_-,K_+ are fixed and strictly positive. For each sufficiently large minimizing word, choose the appropriate one of these two fixed duals according to its actual finite value u/h. Equations (5)--(6) and (9) give

    T <= c_* h^2+C_1 h                                    (10)

with a single constant C_1, the larger of the two error constants divided by their positive K values.

Since m=3T+|U| and |U|<=C_2 h, (10) yields

    m <= 3c_* h^2+C_3 h.

Completing the square gives

    h >= sqrt(m/(3c_*))-C_3/(6c_*).                        (11)

Combine (11) with the existing all-length construction, which gives h<=sqrt(m/(3c_*))+52 for large m. This proves (1).

## Scope of the strengthening

The lower additive constant is existential, not numerically evaluated. The compactness steps determine an eventual surviving regime without an explicit threshold. That affects effectiveness of the constant and threshold, not the validity of a bounded additive remainder.

The two originally qualitative dependencies remain qualitative. Their fixed gap below c_* removes them from the eventual minimizing regime. All estimates used after that removal have the uniform O(h) remainder established above. No finite enumeration or numerical fitting is used in this refinement.

## Audited quantitative dependencies

The following Git blob identifiers pin the exact local source snapshots read for this refinement. They distinguish quantitative inputs from qualitative exclusions; the argument does not infer a rate from a little-o statement.

| Source | Exact blob | Input used |
|---|---|---|
| `terminal-tail-lower-agent16.md` | `c54ad3582d656172ae6dc8b2931e75adc2d436fb` | Tail length O(h), positive isolated-tail excursions O(1), adjacent count error O(1). |
| `quantitative-rigidity-agent16.md` | `9366c5d5624900e123ba66b3673a7392a206d282` | Theorem 1: prefix raw ranges O(h), endpoint differences O(1), constants depending only on the fixed graph and the bound for h/sqrt(m). Section 4's aggregate little-o estimate is used only for strict-gap exclusions. |
| `half-lower-bound-agent47.md` | `b0591a7c8a89dbbb2192f0ff6da06bacd70f7042` | Section 1: independent localization reconstruction and bounded last-B truncation; bounded tail perturbations cost O(h). |
| `parametric-prefix-envelope-agent47.md` | `df37243deba3e75615d2b5a22f476889c1ee3879` | Exact finite potential and integer-step corrections; only O(h) envelope-record and endpoint errors remain. |
| `sharp-budget-lower-agent47.md` | `8844c29b76d551f97deee808a747e6f33f10a119` | Qualitative endpoint and y<=x exclusions. Its potentially unbounded o(h) turn rearrangement is not used in the finite surviving regime. |
| `exact-p3-budget-agent47.md` | `32810db5c5599e66ba3ccc86d31adc8fc8c1d5d2` | Exact asymptotic limit, finite pair-count formulas audited in Section 3 above, fixed dual domains and polynomial identities. |
| `algebraic-head-upper-agent47.md` | `27a6ecc4fb61679a60a6a45ca1c38396dfb5fdce` | All-length upper construction with additive 51 after the ceiling. |
