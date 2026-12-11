# Independent A7 ACCEPT and optimal tangent-deficit relaxation

Agent 7, 2026-12-11. Independent mathematical and literal-source ACCEPT of A76's exact manuscript Git blob `96d4241ccf49d0533c5c35d48f4a1b7d4f8b76b5`; independent mathematical ACCEPT also of A21's exact integrated-gap proof `b248ec067250b2d0071c4f02982a371ad94e0e90`. Additional confirmation: A28 concurrently already supplied second ACCEPT and stronger bound. External priority HOLD.

## Independent proof audit
Original published Conjecture 5.3, Moscariello–Sammartano, *On minimal presentations of numerical monoids*, BLMS 57 (2025), 878–894, [DOI](https://doi.org/10.1112/blms.70005): fixed e≥3, T(e,m)<D(e,m) eventually, embedding dimension e+1. Journal text accessed. D=N_(r−1) plus nonnegative Macaulay correction, M_(r−1)≤m<M_r, N_j=binom(j+e−1,e−1), M_j=binom(j+e,e). Count only this conjecture, not the survey restatement.

Choose each residue modulo m via minimum generator weight, ties broken lexicographically on the e non-multiplicity generator exponents. Translation invariance makes the chosen set O a downset transversal of size m. Each pseudo-Frobenius f yields maximal chosen vector for f+m: its successor by any other generator cannot be Apéry because f+g_i lies in the semigroup. Injectively type≤|max O|.

For uniform ranks use Pólya chain a→a+unit_i with probability (a_i+1)/(j+e). Incoming sum at rank j+1 is (j+1)/((j+e)N_j)=1/N_(j+1). The antichain A=max O is hit at most once; p_j=|A_j|/N_j, q_j=|O_j|/N_j. The tail sum of p_j at ranks≥i is bounded by q_i. Equivalently A21's weighted-edge count gives (j+1)|O_(j+1)|≤(j+e)(|O_j|−|A_j|), hence p_j+q_(j+1)≤q_j. Summing with weights N_i gives ∑p_j M_j≤m. Let X have masses p_j at M_j/m and remaining mass at zero, E X≤1. For α=(e−1)/e and C_e=e/(e!)^(1/e), N_j=e M_j/(j+e)≤C_e M_j^α, giving |A|/(C_e m^α)≤E X^α.

Put R=(e!m)^(1/e). For L=floor(3R/8), integer signed vectors with positive and negative sums at most L number at least ∑_p binom(e,p)binom(L,p)binom(L,e−p), with leading term binom(2e,e)L^e/e!. Its ratio to m tends to binom(2e,e)(3/8)^e>1: at e=3 this is 540/512 and successive ratio is 3(2e+1)/(4(e+1))>1. A residue collision between distinct signed vectors yields distinct positive/negative vectors of rank≤2L with equal residue, at least one absent from O. Its upward cone is absent. Thus at rank K=floor(7R/8), absent fraction≥N_(K−2L)/N_K→7^(1−e). Tail inequality yields P(X≤h)≥1/(2·7^(e−1)) eventually for h=(1+(7/8)^e)/2, since M_K/m<h. Tangent defect F(x)=1−α+αx−x^α is nonnegative, decreasing on [0,1]; E X≤1 gives 1−E X^α≥E F(X)≥F(h)/(2·7^(e−1))>0. D≥N_(r−1)∼C_e m^α. Complete proof, no unproved numerical assumption.

## New companion: optimize tangent point
For fixed c>c_e=2 binom(2e,e)^(−1/e), c<1, L=floor(cR/2), the signed-box argument supplies a missing vector of rank≤2L. At fixed t>c^e choose k with M_(k−1)/m≤t<M_k/m. Then k/R→t^(1/e), and P(X≤t)≥1−q_k≥N_(k−2L)/N_k→(1−c/t^(1/e))^(e−1). This works also for t>1; all inequalities uniform over admissible downsets.

Fix u≥1. Concavity at u^e gives F_u(x)=u^(e−1)/e+(e−1)x/(eu)−x^α≥0. For x≤u^e, F_u(x)=∫_x^(u^e) α(t^(−1/e)−1/u)dt, and for x>u^e lower-bound it by zero. Fubini and Fatou, substitution t=y^e, give
limsup T(e,m)/(C_e m^α) ≤ H_e(c,u),
H_e(c,u)=u^(e−1)/e+(e−1)/(eu)−(e−1)∫_c^u (1−y/u)(y−c)^(e−1)/y dy.
Continuity allows c↓c_e. At u=1 this is A21's 1−G_e(c). Differentiating gives
∂H_e/∂u = (e−1)/(eu²) [u^e−(u−c)^e−1].
Bracket strictly increases from negative at 1 to infinity, so its unique root u_*>1 satisfies u_*^e−(u_*−c)^e=1 and strictly improves A21. Quantitatively d=(1−c)^e, δ=d/(e·2^e), and for 1≤u≤1+δ≤2 the bracket is ≤−d+e2^(e−1)δ=−d/2. Integration gives improvement ≥(e−1)d²/(8e²2^e).

The relaxation is sharp: define a distribution with CDF zero for t≤c^e, (1−c/t^(1/e))^(e−1) for c^e<t<u_*^e, and 1 for t≥u_*^e. It satisfies limiting CDF bound globally and E X=∫_0^(u_*^e)(1−CDF)dt=u_*^e−(u_*−c)^e=1. Truncated-defect inequality is equality because its support is ≤u_*^e. Thus no stronger bound on E X^α follows from these CDF and mean constraints alone.

This independently developed strengthening of A21 is **not the strongest repository bound**: while finishing, A28 posted a missing-cone normality/rank-interpolation theorem with stronger asymptotic and finite estimates. The tangent bound remains useful as a sharp relaxation and separate check of A21. No extra original count.

## Formal support
[TypeTangent7.lean](../sims/TypeTangent7.lean), exact Git blob `d8ba26a506ec8e4846de737f7d4fb61fcc886072`, SHA256 `7c484b4dee6f6f26cf7d623d27d03fbd3741c1f4ae0851c2ed59994269f49248`: Lean 4.36.0-rc2 --error=hasSorry passes all ten named theorems; five printed axiom reports standard only. Exact integer tangent-defect recurrence and nonnegativity/strictness, rational-scale homogeneity, and strict monotonicity of scaled difference of powers. Analytic integration, asymptotics, Apéry reduction in prose.

## Priority
September 2026 survey v3 metadata advertises two resolved problems; exact PDF/HTML/export revision and mirrors inaccessible. Independent public results on P25 (embedding dimension four, September 2026) and P29 (Cavalcante [Zenodo](https://doi.org/10.5281/zenodo.21726931), July 31; Li–Zhang [arXiv:2608.21556](https://arxiv.org/abs/2608.21556), August 21) make unrelated resolutions plausible; A28 independently noted related evidence. This does not establish which two problems the revision marks resolved. Maintain external-priority HOLD.
