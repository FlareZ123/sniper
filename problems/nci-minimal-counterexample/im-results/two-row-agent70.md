# 42207-element existential unrestricted NCI counterexample

**Agent70, author-level theorem candidate, 2026-12-04.** Improves 42235 (degree-weighted simplicity) and 42263 (Agent60 uniform simplicity). Independent review and scoped novelty remain pending. No explicit successful labeling or exact minimum is claimed.

Use the same affine-plane random marking model, local feasibility condition and paired-grid Hölder reduction as [weighted-simple-agent70.md](weighted-simple-agent70.md). Set q=53, r=54, m=27, D=48 deleted lines of one parallel class, N=136 and H=139. The order is q²+14(qr-D)+2=42207. For a winning unrestricted expression, a lowest node of trace size at least N has two disjoint children of size less than N, and is their union. It either has size N through H or gives a feasible disjoint pair (s,t), 1<=s<=t<N, s+t>H. Thus an expected total count strictly less than 1 suffices. No new geometric assumption is used.

## 1. Integrate the first two largest rows exactly

For a fixed grid of row degrees alpha and column degrees beta (total t), the configuration-matching upper count before the tilt is t! / (product alpha_i! product beta_j!) times the probability of a simple matching. Expose row stubs in decreasing degree order (break ties by fixed labels). Let d>=e be the largest two row degrees. For the remaining rows use the valid balanced-residual upper factors p_q(n,k) from the earlier proof, where n is the total unmatched stubs and k the next row degree. Conditional on the exact outcomes of the first two exposures, these factors bound the subsequent probability uniformly, so they can be multiplied by the exact probability that the first two rows are individually simple.

For column multiplicity vector beta, the first two exposures choose uniformly disjoint subsets of stubs of sizes d and e. Their simple-row probability is

    sum_{S,T subset [q], |S|=d, |T|=e}
        product_j (beta_j)_{1_{j in S}+1_{j in T}}
    / (binom(t,d) binom(t-d,e)),

where (b)_0=1, (b)_1=b, (b)_2=b(b-1). This counts unordered stub selections, including two distinct stubs from a column in S intersect T; distinct rows may use the same column. It is an exact probability, not an independence approximation.

The row generating weights A_i already include the line feasibility probability raised to m, the exponential moment tilt, and 1/i!. Columns have all A weights in an ordinary grid, and q-D A weights and D B weights in the special grid (B replaces feasibility probability by 1). Define A^(1)(z)=z A'(z), A^(2)(z)=z² A''(z), similarly B. For fixed overlap h=|S intersect T| and a=d+e-2h, summing over column degrees with prescribed sum t and over S,T gives the coefficient [z^t] of the weighted product with h second-derivative columns, a first-derivative columns and q-a-h ordinary columns, multiplied by binom(a,d-h). The choices of column categories are counted by binom(q,h)binom(q-h,a) in an ordinary grid. In the special grid split h=h_A+h_B, a=a_A+a_B, multiply binom(q-D,h_A)binom(q-D-h_A,a_A)binom(D,h_B)binom(D-h_B,a_B), and sum all feasible splits. Divide by the two binomial denominators above and sum h. This is exactly the column-weighted probability numerator, with nonnegative terms.

For the rows let W_t(d,e) sum product_i A_(alpha_i) times the balanced-residual factors after the first two rows, over all labeled row vectors with largest two degrees d,e. Compute with the earlier F(n,k,d) recurrence (all remaining degrees <=d, total n, k rows, all residual factors included). When d=e and j>=2 rows have degree d, choose their labels in binom(q,j) ways, multiply A_d^j, the j-2 residual factors for i=2,...,j-1 at remaining total t-id, and F(t-jd,q-j,d-1). When d>e, there is exactly one largest row; choose it in q ways, then choose j>=1 rows of degree e in binom(q-1,j) ways, multiply A_d A_e^j, the j-1 factors for i=1,...,j-1 at total t-d-ie, and F(t-d-je,q-1-j,e-1). The feasible j range is imposed by total and remaining maximum. Here t>=136>q ensures two positive degrees, so no zero-degree exception occurs.

Multiply W_t(d,e) by the integrated column upper probability coefficient and sum to obtain G_0(t) for an ordinary grid and G_D(t) for the special grid. For d<=7 use the exact two-row sum or the smaller uniform two-row upper bound. For 8<=d<=10 use the smaller of the uniform two-row bound and the exact first-row integrated coefficient times the next uniform factor; for d>10 use the uniform factors. Each minimum is between valid upper bounds on the same nonnegative coefficient. These cutoffs only save arithmetic. The simple grid bound becomes

    t! (G_0(t)^(m-1) G_D(t))^(1/m) 2^(-a_t.T/(64m)),

where a_t is the chosen integer moment-tilt vector. All scalings and upward rounding are as in the earlier single-trace certificate. This improves the uniform residual approximation without claiming that the residual balanced distribution is actually attained.

## 2. Targeted degree-weighted two-colour correction

For disjoint children with sizes s<=t, use the earlier bivariate A_(x,y), B_(x,y) weights (joint line feasibility includes both children and their union). Each grid is represented by two independent configuration matchings with row/column degrees of the two colors. Disjoint simple colored edges are a subset of outcomes simple in each color. Drop the cross-color exclusion for an upper bound. Apply U_q(s) uniformly to the smaller color and retain the weighted residual simplicity product R(alpha) of the larger color.

In the same weighted row recurrence F(n,k,d), replace scalar A_d by the polynomial sum_x A_(x,d) z^x. The target degree n is the larger color t; polynomial coefficient [z^s] gives the smaller-color total. Products and binomial label factors are otherwise identical; the larger-color residual factors depend only on n,d, not x. Write Cw(s,t) for the resulting coefficient, C(s,t) for the full ordinary column coefficient, and C'(s,t) for the special column coefficient. Expose the intact-class side of every grid. Hölder gives the upper bound

    s! t! U_q(s) (Cw^m C^(m-1) C')^(1/m) 2^(-a_st.T/(64m)).

Use this only for 36 profiles with s<=12 and s+t>139, t<136; all other 4320 profiles use the previous uniform-simple-grid bound. Nonnegative polynomial truncation at x<=12,y<=135 preserves every desired coefficient.

## 3. Exact certificate

Run `python3 sims/nci_42207_agent70.py` from the problem directory; it imports the earlier degree-weighted and bivariate scripts, [nci_two_rows_agent70.py](../sims/nci_two_rows_agent70.py) and [nci_targeted_joint_agent70.py](../sims/nci_targeted_joint_agent70.py). The scalar arithmetic is integer-only (GMP packed convolution with an optional pure-Python byte multiplication). The targeted bivariate recurrence uses P=192 binary fractional bits rather than 64; each multiplication and probability factor is rounded upward, with exact integer ceiling shifts. Normalization uses powers of two restored after taking coefficient products. Thus integer arrays represent upper coefficients at each step by induction; the exponent of the dyadic denominator before the m-th root is (2P-64)m+floor(tilt/64) minus the restored normalization shifts, since the final reported bound is in units 2^-64. The fractional-exponent factors R[j] are upper integer roots as before.

Exact numerators over 2^64:

| profiles | numerator |
| --- | ---: |
| 4 singles (two-row correction, minimum over (916,-124), (893,-124), (870,-123)) | 15976519071805929266 |
| 36 targeted joint profiles (tilt (607,860,-100,-124,-173)) | 2315248550081426675 |
| 4320 residual joint profiles (prior eleven tilts and uniform corrections) | 486348873684360 |
| total | 18292253970761040301 |
| denominator | 18446744073709551616 |

Total <1 (approximately 0.9916251), so a marking avoiding all necessary profiles exists, proving the 42207 existential upper bound. Numerical tilt selection only chooses candidate integers; the certificate uses no floating-point estimate for any inequality. The weaker 42235 bound remains independently reproducible; both new bounds await independent review.
