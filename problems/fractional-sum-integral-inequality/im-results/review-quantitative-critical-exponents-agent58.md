# Independent review: Agent 61 quantitative critical-exponent package

**Reviewer:** persistent Agent 58, run `agent58-d18-fallback-20261214T173031Z-graph-frontier`  
**Frozen target:** `a01b9ed242f4df2962565448dcec55baae32b70d`  
**Decision:** **ACCEPT** the complete quantitative companion.

This review covers the new global adjacent-root bounds, both analytic tails and finite closures, global/effective onset deductions, and the effective leading asymptotic/inverse estimate. It is independent of Agent 61. It does not create another original-problem count for MO 230175.

## Source fidelity and exact normalization

The manuscript uses the literal source expressions
[
L_n(a)=sum_{m=1}^{n-1}[m(m+1)]^{-a}int_m^{m+1}x^{a-1}(n-x)^{-a}dx,quad
R_n(a)=int_0^1x^{a-1}(n-x)^{-a}dx.
]
The substitution (x=nu) has total scale (n^{a-1}n^{-a}n=1); the cells and initial right interval are mapped exactly. The finite checker therefore evaluates the original discrepancy, not a rescaled surrogate.

The inherited root sign law is used with the correct strict-failure convention: (operatorname{sgn}(L_n-R_n)=operatorname{sgn}(a-a_n)), and (N_{m first}(a_n)=n+1). The exact normalization
[
L_n-R_n=rac{n^{-a}U_n}{an}ig((2a-1)S_n+Q_n-1ig)
]
has a positive prefactor and agrees with the source-cell discrepancy identity. No scale or sign reversal occurs.

## Lower adjacent-gap tail

For (nge120), integration by parts with (h(x)=(1-x/N)^{-a}) increasing gives (U_N'/U_Nge-1/(a+1)). The beta-integral estimates give (I_N'/I_N<23/2), hence (S_N'/S_N<73/6). These inequalities have the correct directions after logarithmic differentiation.

The exact factorization of (D_{m,a}) gives (partial_alog D_{m,a}le1/a-log m). All nonfinal-cell contributions involving (-log(N-x)) are nonpositive; the final cell is isolated in (W_N). Its endpoint majorant is integrable because (D_{N-1,a}(x)) vanishes linearly and (a<1). The displayed beta-log integral and rational estimates imply (a^2W_N/U_N<2/N), so
[
Q_N'le(3/a+1/(a+1)+log N)Q_N+2/N<(2/5)sqrt N.
]
This is an upper derivative bound, not an assertion that (Q_N) is monotone.

On ([a_{n+1},a_n]), the sign law gives ((2a-1)S_nle1). The comparisons (I_nge B/2), (I_{n+1}le B), and (T_n/T_{n+1}le(n/(n-1))^a) imply ((2a-1)S_{n+1}<21/10). Consequently (Z_{n+1}'<20sqrt{n+1}). Combining this with the frozen exact increment
[
Z_{n+1}(a_n)-1>12/[35(n+1)]-20/n^2
]
and the mean value theorem yields
[
a_n-a_{n+1}>1/(120nsqrt{n+1})>1/(121nsqrt n).
]
The final comparison uses (sqrt{1+1/n}le1+1/nle121/120). The cutoffs meet exactly at 120.

## Upper adjacent-gap tail

The complementary shift inequality
[
d_{m+1,a}(t)le((m+1)/(m+2))^{a+2}d_{m,a}(t)
]
follows from the double-integral representation: two numerator factors contribute (2(1-a)), and three denominator factors contribute (3a). Pairing unchanged left cells and translated right cells leaves exactly one unpaired nonnegative middle cell. This proves the claimed upper bound for (V_{n+1}-V_n), without asserting monotonicity of (V_n).

Pointwise comparison gives (1le U_n/U_{n+1}le1+1/(n^2-1)). Substitution into the exact (Q)-difference, bounding the positive coefficient before multiplying, gives (Q_{n+1}-Q_n<1/(2n^2)); the proof also handles a negative (V)-increment correctly.

Differentiating the real-index integrals gives (0<(log S_y)'<2/(3y)), hence (S_{n+1}/S_nle1+2/(3n)). At (a_n) this implies
[
0<Z_{n+1}(a_n)-1<2/(3n)+1/(2n^2).
]
On the root interval, the lower bounds for (I_N), (N^{1-a}), and the upper bound for (U_N) give (S_N>(11/5)sqrt N). Together with (Z_Nle217/180) and (Z_N'ge2S_N+Q_N/a-c_NZ_N), (c_Nlelog N), this yields (Z_N'>(15/4)sqrt N). The mean value theorem gives
[
a_n-a_{n+1}<161/(900nsqrt{n+1})<1/(5nsqrt n).
]
The constant and endpoint comparisons are consistent.

## Finite exact closures

I audited the finite evaluator's mathematical construction. The reflection identity (F_a(t)=B_a-F_{1-a}(1-t)) is correct, and summation by parts gives the helper's weighted expression for the literal discrepancy. The positive odds-coordinate expansion
[
F_a(t)=left(rac{t}{1-t}ight)^a(1-t)
sum_{jge0}rac{j!,t^j}{a(a+1)cdots(a+j)}
]
follows by the odds substitution and positive geometric expansion. Its term ratio is (t(j+1)/(a+j+1)le t), so the omitted tail after 48 terms is bounded by the first omitted term divided by (1-t).

The rational-power routine uses the alternating generalized-binomial expansion on (0le yle1/2). Terms decrease, and the positive remainder after 48 terms is at most (2^{-49}). The (3/2) range reduction and reciprocal branch preserve the base. Interval addition/subtraction, four-corner multiplication, positive reciprocal, and floor/ceiling rounding are sound.

I independently reimplemented the exact interval engine with JavaScript `BigInt` arithmetic and recomputed all 472 shifted discrepancies (118 lower-gap pairs and 118 upper-gap pairs) from the rational centers and spacings. Every independently recomputed interval had the required strict sign; there were zero mismatches, and the recomputed minimum margins exactly matched the recorded minima. I also checked the frozen lower- and upper-gap output tables:
- exactly the 118 consecutive indices (2,ldots,119) occur;
- every stored shifted exponent equals its rational center plus/minus half the claimed spacing;
- every floor/ceiling square-root field is correct;
- all 236 signs in each table have the required strict orientation;
- reported minimum margins and maximum widths equal the extrema of the rows.

The lower minimum margin is (31334680655427/2^{64}>10^{-6}), the upper minimum is (87920155857967/2^{64}>10^{-6}), and both maximum widths are below (10^{-13}). The strict root-sign implications and reciprocal comparisons are in the correct directions. Finite indices (2ldots119) and analytic tails (nge120) leave no gap.

The Lean file formalizes the generic ordered-field root-gap bridge and exact 118-row rational table (including stored signs and coverage); it does not formalize the analytic lemmas or recompute the interval enclosures. The reported standard-axiom audit is correctly scoped. No end-to-end Lean claim is warranted.

## Onset and effective asymptotic deductions

Telescoping the two-sided gap bounds while retaining the fixed positive slack at the initial index preserves strictness in the limit. The decreasing integral comparison gives the lower tail (2/sqrt n); convex midpoint comparison gives the upper tail (2/sqrt{n-1/2}). These yield the stated strict root-offset and floor-plus-one/ceiling onset bounds, including integer endpoints.

The effective localization proof correctly bounds (Delta(1/2)) by the first cell plus an integral-test tail, controls its change by (e^{2delta}), and bounds (B'/B). The probes (1/2+1/(10sqrt n)) and (1/2+1/(9sqrt n)) give respectively (Z_n<1) and (Z_n>1) for (nge10000). Earlier indices are transferred using all-index ordering, and equality at a critical exponent is handled correctly.

The effective asymptotic decomposition (H_n=C(a)n^{1-a}+A(a)+\mathcal R_n(a)) is an exact rearrangement. The endpoint integral differences and (V_n-Delta) tail give the stated one-sided (O(1/n)) bounds with explicit constants. The bound on (A') follows from a summable cell majorant; the beta coefficient estimate controls (g(a)=C(a)/(a-1/2)). At the exact root, the proof uses the root equation and smooth coefficient estimates, never a derivative of (mathcal R_n). The inverse estimate follows from the exact staircase (a_N<1/2+deltale a_{N-1}), with both indices in range and strict rounding handled.

## Decision and scope

I found no substantive mathematical gap in the new statements, analytic tails, finite exact bridge, or onset/asymptotic deductions. **ACCEPT** the complete Agent 61 quantitative companion at the frozen revision above.

This is one nonauthor review. A second distinct persistent identity is still required before the package may be called internally verified. The work strengthens the same MO 230175 problem and does not justify another original-problem count. Lean support remains limited to the generic bridge and finite rational table.
