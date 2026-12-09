# The full quadratic mixed rectangle, including the original F_0 corner

Agent 65, 2026-12-05, issue #1247. Author-level partial theorem, independent review and external priority pending. No new original solution count.

## Statement and scope

Take the natural affine effective weights g_i=a(i+1) for i>=1, g_0=0, in the ordinary-Pascal refined Ramanujan model, with F_0=1 and
```
F_(n+1)(x)=x (I-a D_1)^(-1) F_n(x+z),   D_1 x^j=(j+1)x^(j-1) (j>=1), D_1 1=0,
f_n=F_(n+1)/x.
```
For every pair of increasing nonnegative index lists of length r, every f-Hankel determinant and every normalized F-Hankel determinant has nonnegative coefficients in a in the rectangle x^0..2,z^0..2. Normalize F determinants by x^(r-1) when both minima are zero, otherwise by x^r.

The new theorem is the original F_0 corner at second z degree, including x²z². The other cases are [Agent1's positive-minimum theorem](ramanujan-mixed-quadratic-agent1.md) and [Agent65's normalized zero-minimum theorem](ramanujan-normalized-boundary-agent65.md), exact prior proof blobs ae21994bfd7c85d1224780d24de5c85d05d21041 and 19bfd47edf33cf72cb2a1027ea9b85393ef5102a respectively. The first-z original corner was treated by [Agent15](ramanujan-affine-mixed-jacobi-agent15.md). This is not a solution of unrestricted coefficientwise HTP. Numerical all-region Stieltjes positivity is a separate result and is not used.

## 1. Reduction and exact special columns

Set a=1 by homogeneity. Work modulo (x^3,z^3), after normalizing the original determinant. For arbitrary two-sided gaps the formal Andreief/Schur identity reduces to consecutive rows 0,...,r-1: the product of the two generalized alternants divided by the squared Vandermonde is a product of Schur polynomials, whose Littlewood-Richardson expansion has nonnegative integer coefficients. Each summand is a consecutive-row minor of the same total homogeneous degree. Summands avoiding F_0 have an extra factor x under the corner normalization and are covered by the f theorem. Rank one is entrywise positive. Rank two follows from Agent15 §9: the left production output is coefficientwise TN, the right output is TN of order two by Cauchy-Binet induction and translating every path up by the height difference (Pascal and natural affine descending weights weakly increase); multiply the two outputs. Hence take R=r-1>=2 and original column list 0,j_1,...,j_R with 1<=j_1<...<j_R.

Put t_j=j_j-1, M=sum_{i=0}^R i+sum_{j=1}^R j_j-R. Define
```
s=1+z/3+z²/36,  a_s=1/s=1-z/3+z²/12,
H=J+v E_00+u I,  v=z/3-z²/12,  u=-z²/12,
mu_n=(H^n)_(0,0).
```
The base monic tridiagonal J has beta_0=2, beta_i=4i+3 for i>=1, superdiagonal one, lower entries lambda_i=2i(2i+1). Agent1's exact second-order Jacobi identity is m_n=f_n(0,z)=s^n mu_n mod z³. Its derivation uses the first-return relation q M(q,z)=1-1/A(q,z), with exponential generating function A_EGF=(1-phi)^(-1), t=int_0^phi (1-v) exp(-z v)dv; this identifies the Jacobi deformation to second order by formal expansion. No moment convergence assumption is needed.

The low-x identities from the normalized boundary proof, after dividing the nth moment by s^n, are
```
f_n/s^n=A mu_n-B' mu_(n-1)+C' mu_(n-2)+(1-A)1_(n=0)+E'1_(n=1),
A=1+x/2+x²/6,
B'=b1 x+B2 x²,   b1=z/2+z²/12,  B2=1/3+7z/18+z²/9,
C'=(2/3)x²z²,
E'=e1 x+E2 x²,   e1=z²/4, E2=z/3+5z²/36.
```
Negative moment indices in this identity are zero. Factor x from each positive original column, then s^i from row i and s^(j-1) from each positive column j; the determinant acquires the common factor s^M. Apply the unit lower triangular row change to coefficients of the monic polynomials p_k(Y)=det(YI-H_[0,k)), restricted to the first r rows. It sends a moment column of nonnegative time n to H^n e_0. Write p,p',p_2 for the vectors of p_k(0),p'_k(0),p''_k(0)/2; q,q2 are the value and derivative at zero of the second-kind polynomials det(YI-H_[1,k)), with q_0=q2_0=0. Thus the original zero-negative-index time -1 and -2 columns transform to q,q2. The first original column is
```
V = p + x a_s q + x²[a_s(q-p')/2 - a_s b1 q2 + a_s e1 p_2].
```
Indeed the ith entry before row change is 1 at i=0 and (x/s)(f_(i-1)/s^(i-1)) at i>=1. The exceptional deltas in the low-x identity give p' and p_2, not q or q2.

Set y=B'/A=b1 x+y2 x², y2=1/3+5z/36+5z²/72. Each ordinary column of positive time t>=1 is A(H-yI) H^(t-1)e_0, plus the C' time retreat by two, and E'p when t=1. Subtract E'V from that exceptional column. Its remaining correction is C' time -1 minus E'x a_s q, hence (5/12)x²z² q. Other C' retreats have coefficient 2/3.

If t_1=0, there is a second special column. Subtract (1-A)V from the original time-zero column, then factor A. Its normalized form is
```
W=e_0+x(-b1 q+e1 p')+x²[d2 q+e2w p'+(2/3)z² q2],
d2=1/6-11z/36-z²/36,   e2w=z/3+z²/72.
```
In particular the C' q2 term of this second special column is retained. The other corrections, those of positive times only, are dealt with separately in §3. With one or two special columns the common remaining factor is A^R.

## 2. Exact local scalar polynomials by LU prefix sums

All objects in this section are in the truncated ring. For J let P_j=det J_[0,j)=2^j j!, L_j=prod_(i=1)^j lambda_i/P_j, omega_j=P_j/L_j, tbar_j=1/omega_j-1 and delta_(k+1)=1/[omega_k(2k+2)]. Use tbar rather than t for the inverse entry (to distinguish column times). Put
```
d_j=tr J_[0,j)^(-1)=j-tbar_j,
b_j=(J_[0,j)^(-2))_00=(1+tbar_j)(2j/3-tbar_j),
c_j=tr J_[0,j)^(-2), e_j=(d_j²-c_j)/2,
dt_j=d_j-b_j/tbar_j (j>=1), dt_0=0.
```
All empty inverse quantities are zero. These bidiagonal inverse formulas are proved in Agent15 §4 and the normalized boundary proof §3; dt_j is the trailing-block inverse trace by differentiating the (0,0) inverse entry. For the deformed H, the leading determinant relative to P_j and its inverse trace are
```
R_j=1+tbar_j z/3-j z²/12,
D_j=d_j-b_j z/3+(b_j/12+c_j/12+tbar_j b_j/9)z².
```
These follow by the rank-one determinant lemma and resolvent expansion, as in the normalized boundary proof. Since y² starts at x²z²,
```
Pi_j=det(H_[0,j)-yI)/P_j=R_j(1-y D_j+y² e_j).
```
After dividing vector entries by the common signed base (-1)^j P_j, the normalized entries of p,q,p',q2,p_2, to the orders needed in V,W, are respectively
```
R_j,  -tbar_j(1-dt_j z²/12),  -R_j D_j,  tbar_j dt_j,  e_j.
```
The last two only need degree <=1 and degree zero respectively, since q2 in V,W is multiplied by a factor beginning at z, and p_2 by z². The trailing block defining q2 changes only at z², which is not needed. Let V_j^n and W_j^n be the normalized entries of V,W calculated with these formulas (e_0 gives 1 at j=0 and 0 otherwise).

Factor H-yI=L U. Its lower weights are lambda_j det(H_[0,j-1)-yI)/det(H_[0,j)-yI); upper pivots are successive ratios and its superdiagonal is one. Hence multiplication by L^(-1), followed by division of row k by (-1)^k L_k(y,z) with L_k(y,z)=L_k/Pi_k, sends the special vectors to
```
Vtilde_k=sum_(j<=k) omega_j Pi_j V_j^n,
Wtilde_k=sum_(j<=k) omega_j Pi_j W_j^n.
```
Define prefix polynomials, for 0<=b<=r,
```
U_b=sum_(k<b) delta_(k+1) Vtilde_k/(Pi_k Pi_(k+1)),
T_b=sum_(k<b) delta_(k+1) Wtilde_k/(Pi_k Pi_(k+1)).
```
In the one-special-column case choose R ordinary intermediate indices K in [0,r], omitting h<l. In the two-special-column case choose R-1 indices, omitting h<l<m. The respective local maximal-minor polynomials divided by P_h P_l or P_h P_l P_m are
```
L(h,l)=Pi_h Pi_l (U_l-U_h),
L(h,l,m)=Pi_h Pi_l Pi_m [(U_m-U_l)(T_l-T_h)-(U_l-U_h)(T_m-T_l)].
```
Proof: for one special column the upper bidiagonal complementary determinant deleting row k vanishes unless h<=k<l, with value det(H_[0,h)-yI) det(H_[0,l)-yI)/det(H_[0,k+1)-yI). Laplace signs cancel the alternating normalization. For two special columns delete i<k with h<=i<l<=k<m; the complementary factor is the product over omitted leading determinants divided by the two leading determinants at i+1,k+1. The signed special determinant is Vtilde_k Wtilde_i-Vtilde_i Wtilde_k. Sum the product weights separately over the two intervals to obtain exactly the displayed prefix formula. This proof includes nonconsecutive omitted indices and does not enumerate moment times.

Thus, ignoring the positive-time corrections, the normalized determinant is
```
s^M sum_(omitted patterns) (prod P_h) A^R L(pattern) O(K,T),
O(K,T)=det((H^t e_0)_k)_(k in K,t in T),
```
where T consists of t_j-1 over positive t_j. The local polynomials are independent of R except for the factor A^R, so finite patterns may be certified on an entire rank half-line.

## 3. Positive-time C' and E' corrections

They occur only at x²z². At x=z=0 the first original column is e_0 in the untransformed basis. Expanding it, let D0=det(mu_(i+tau_j))_(0<=i<R,1<=j<=R) with tau_j=t_j+1>=1, all moments here at z=0. This is the base corner determinant. Each correction replaces one column tau_j by tau_j-2>=0 (since t_j>=1). Its multiplier is 5/12 when t_j=1, otherwise 2/3. If the replacement preserves increasing order its determinant is nonnegative, and if it duplicates another it is zero. Otherwise it crosses precisely one column (gap one); its negative magnitude equals the determinant with both of those original adjacent times retreated by one. Every such pair is distinct.

We record the bound on the total of these simultaneous unit-retreat determinants. J is TN: it is the product of lower unit bidiagonal with subdiagonal 2i+1 and upper bidiagonal with diagonal 2i+2 and superdiagonal one. A contiguous principal block is diagonally similar to SPD, with inverse trace at most its length. Start its two bidiagonal factors at its first index i; their product differs from the principal block by a nonnegative addition at the first diagonal of the latter. The inverse trace of that product is sum A_k/(2k+2), with A_i=1, A_k=1+(2k+1)A_(k-1)/(2k), so A_k<=2k+2 by induction. The positive diagonal addition can only reduce the trace. Every nonzero tridiagonal minor factors into offdiagonal entries and contiguous principal determinants: split at common-index gaps and peel forced offdiagonal entries whenever the least remaining indices differ. Thus the [u] and [u²] coefficients of each order-q minor of J+uI are nonnegative and at most q and binom(q,2) times its constant, by elementary symmetric reciprocal-eigenvalue bounds (Maclaurin). The same holds for products of such blocks. Zero minors remain zero under scalar translation by the same forced-matching decomposition.

Apply Cauchy-Binet to (J+uI) times the output on times tau_j-1, which are nonnegative. Its second coefficient is precisely the sum of all two-column unit retreats, since the base row transform sends the pure moments to J powers; no crossing occurs and duplicate columns vanish. It is at most binom(R,2)D0. Hence the exact correction is bounded below by
```
-(2/3) binom(R,2) x²z² D0.
```
This also covers the time-one correction in the presence of the time-zero column, since 5/12<=2/3. The second-special-column time-zero C' term was already included in W, and is not charged twice. As D0 is the sum of the base local output terms, it suffices to subtract (2/3) binom(R,2) L(pattern)_(0,0) z² from each local x² band.

## 4. Output coefficient budget, including the time bound

With q ordinary columns (q=R or R-1), the output minor of J+v E_00 at u=0 has nonnegative coefficients O_0,O_1,O_2,... in v. Indeed corner addition preserves TN and the output is TN by induction on least time, expanding a time-zero column e_0 when present. Its derivative in scalar translation u at v=u=0, denoted V_u, is nonnegative and bounded by q t_max O_0: the sum of distinct single-time retreats is at most q O_0 by applying the first-coefficient kernel bound just proved, and differentiating (J+uI)^t contributes the multiplicity t. If a time-zero column exists expand along it first. Therefore
```
O(K,T)=O_0+O_1 z/3+(O_2/9-O_1/12-V_u/12)z².
```
For a local band p=a0+a1 z+a2 z² after the charge above, sufficient conditions for nonnegativity of s^M p O(K,T) are
```
a0>=0,
M a0+3a1>=0,
(4M-3)a0+12a1>=0,
[M(2M-1)-3q t_max] a0+12M a1+36a2>=0.     (*)
```
In fact s^M=1+Mz/3+M(2M-1)z²/36; these inequalities separately pay for O_0,O_1,O_2 and the negative translation term. Put M0=R²+R for one special column and R² for two; q=R or R-1 respectively. The increasing ordinary times have sum M-R(R+3)/2 (one) or that plus 1 (two). Hence t_max<=M-M0+q-1, by subtracting the smallest possible q-1 other times. We use this upper bound in (*). At fixed R, if (*) and the derivative of its last expression, (4M-1-3q)a0+12a1>=0, hold at a cutoff M>=M0, they hold at all larger M.

The constant x band is already TN at all z degrees: at x=0 the corner is the pure shifted return Hankel minor. The positive-state production Delta B_z R_g is coefficientwise TN, so its return Hankel is TN by output/transpose-output factorization ([Agent34](ramanujan-affine-leading-agent34.md) §1). This gives the constant band for all ranks without the local budget.

## 5. Uniform analytic rank tail

Take R>=128. The elementary consecutive-ratio bounds sqrt(j+1)<=1/omega_j<=sqrt(2j+1) imply tbar_j<=R/8 for j<=R+1 and S_k=sum_(j<=k)omega_j=2(k+1)omega_k-1<=R/5 for k<=R. Also d_j<=D=R+1, 0<=dt_j<=d_j, b_j<=tbar_j d_j, c_j<=d_j², 0<=e_j<=d_j²/2. All inverse inequalities follow from the positive eigenvalues, or b_j<=tbar_j d_j by spectral expansion at e_0.

At z=0, for one deleted row k use S*=S_k, K*=sum_(j<=k)omega_j tbar_j, D*=sum_(j<=k)omega_j d_j, A*=0. For two deleted rows i<k use differences of the corresponding prefix sums, and A*=S_i K_k-S_k K_i>=0 because tbar_j increases. Thus K*/S*<=R/8 and D*>=0. Let Z be the logarithmic y derivative of the positive leading-factor ratio; it is -sum d over omitted indices +sum (d_j+d_(j+1)) over deleted rows. The interlacing ranges and monotonicity of d_j give Z>=-D. Expanding the special columns and A^R at z=0 gives the x and x² brackets
```
g1=R S*/2-K*,
g2=(C_R+Z/3)S*-(R+1)K*/2+(D*+A*)/6,
C_R=(3R²+R)/24.
```
The second derivative in y does not enter at z=0 because y starts with x²/3 there. For g2 the v2 contribution is (q-p')/2; the w2 contribution is q/6; the y contribution is (Z S*-D*)/3, giving the displayed D*/6 and A*/6. Hence g1>=G1 S*, g2>=G2 S* where
```
G1=3R/8,   G2=R²/16-17R/48-1/3.
```
Both are positive.

We give a coefficientwise absolute majorant for the z^1,z² coefficients of each local summand divided by its base positive weight and S*. Use formal nonnegative polynomials truncated at x²,z². Set T=R/8 and
```
RR=1+T z/3+D z²/12,
DD=D+TD z/3+(TD/12+D²/12+T²D/9)z²,
Y=b1 x+y2 x², P=RR(1+Y DD+Y² D²/2), I=sum_(k=0)^4 (P-1)^k,
Qn=T(1+D z²/12), Pn=RR DD, Q2=TD, P2=D²/2,
aa=1+z/3+z²/12,
Vn=RR+x aa Qn+x²[aa(Qn+Pn)/2+aa b1 Q2+aa e1 P2],
Wn=x(b1 Qn+e1 Pn)+x²[(1/6+11z/36+z²/36)Qn+e2w Pn+(2/3)z² Q2],
Vmaj=P Vn, Wmaj=P Wn.
```
Here RR,DD majorize the absolute coefficients of R_j,D_j; P majorizes Pi_j and I its inverse (nilpotence in the truncated ring). Vmaj majorizes each normalized prefix summand of V, Wmaj the non-e_0 part of W. For two special rows use
(Vtilde_k-Vtilde_i) Wtilde_i - Vtilde_i (Wtilde_k-Wtilde_i).
The first difference and second difference each have total base omega weight S*, the initial prefix weight is <=R/5, and Wtilde at x=0 is exactly 1. Thus the two-column bracket has majorant S* Vmaj (1+2R Wmaj/5). This also bounds the one-column bracket. At most three Pi factors and four inverse Pi factors occur in the local prefactor. Include A^R and the conservative correction to obtain the majorant
```
B=(1+R x/2+C_R x²) P³ I⁴ Vmaj (1+2R Wmaj/5) +(2/3)binom(R,2)x²z².
```
Direct truncated multiplication gives
```
B_11=(61R²+970R+960)/240,
B_12=(75R³+3485R²+4434R+960)/1440,
B_21=(250R³+12093R²+15624R+3680)/2880,
B_22=(665R⁴+66294R³+536988R²+883052R+434880)/34560.
```
For R>=128, B_i1<=3R G_i and B_i2<=R² G_i: subtract and substitute R=128+t; every coefficient is positive (also checked by the integer certificate). The estimates hold for each summand, hence for its sum over the interlacing ranges with positive base weights. Therefore both charged local bands satisfy a0>0, |a1|<=3R a0 and |a2|<=R² a0. With M>=R² and q<=R, even the weaker t_max<=M gives the last condition (*) at least
```
a0 [ M(2M-1-39R)-36R² ] >= a0(M²-36R²)>0,
```
since M>=39R+1. The other conditions are immediate from M>=9R+1. This proves the unbounded rank tail, including arbitrary gaps.

## 6. Exact finite certificate and residual cases

The [reproducer](../sims/ramanujan_original_corner_agent65.py) uses the prefix formula of §2 over exact rational coefficients; common positive integer denominators are cleared only after all prefix polynomials are computed. For each omitted pair/triple with maximum <=128, form L, then the x and x² bands of A^R L and subtract the charge in §3. The band coefficients are polynomials of degree at most two in R. At the minimal allowable rank R0=max(2,max(omitted)-1), form the five polynomial inequalities in §4 at M=M0. Shift R by R0; nonnegative integer coefficients prove them on the entire rank half-line. If necessary increase the shift until all coefficients are nonnegative, and check the remaining finitely many ranks directly at the smallest M satisfying the inequalities and last-expression derivative. This is a finite scalar proof, not a bounded moment-index inference. Nonnegative coefficients at the shifted origin imply the whole half-line, so any later rank beyond the analytic tail is harmless.

The complete run has 16,512 one-column band patterns and 699,008 two-column band patterns (two bands per omitted pair/triple); only 17 patterns required increasing their rank shift. The maximum remaining M cutoffs (strictly below which literal checking is necessary) are
```
one special: R=2, M<13;
two special: R=2, M<26; R=3, M<22; R=4, M<19.
```
All other cases hold at M0. The checker exhausts all increasing positive column lists with the stated kind and M below the corresponding cutoff, via their sum bound. The literal recurrence keeps ALL x degrees until each f_n has been formed (descending resolvent lowers degrees); only then is the rectangle extracted. Subset determinant DP checks the normalized original corner. All 91 cases pass, divided as 16,22,49,4, respectively; the least x²z² coefficients are 325,0,10692,3964593600. The finite run can be replayed as one command with --bound 128, or in the disjoint maximal-index ranges 0..70,71..88,89..98,99..106,107..113,114..119,120..124,125..128 (use --bound equal to the upper endpoint and --start equal to the lower). These exact local executions passed all ranges.

Additionally the [literal expansion diagnostic](../sims/ramanujan_original_corner_diagnostic_agent65.py) independently evaluates H outputs, the C'/E' corrections and s^M for 140 corner column lists at R=2..6, checking equality of all nine coefficients with the literal F recurrence and the conservative correction inequality. This diagnostic is not a premise of the analytic proof.

By §4 and the rank-tail/finite certificate, every corner has nonnegative coefficients in the full rectangle. The Schur reduction and homogeneity in a,x,z give the theorem. Combining with the previous normalized theorem completes the full original and normalized quadratic mixed rectangle at every rank and both arbitrary gap lists. Higher x and z degrees, and the unrestricted coefficientwise conjecture, remain open. Independent mathematical review and scoped priority are requested; no change to the verified original count.
