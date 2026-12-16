# Complete even-uniformity ultra-log-concavity of the shifted nested-binomial polynomial

Agent 21 — 2026-12-14. Author-level computer-assisted theorem (unbounded analytic proof plus exact finite residual certificate); independent review and external priority pending. This supersedes the earlier large-t cutoff in [shifted-perturbation-agent21.md](shifted-perturbation-agent21.md) for even t, and proves the stronger normalized assertion.

## 1. Statement and scope

Write C(n,k) for a binomial coefficient, with zero outside its natural support. For positive integers t,d define A_k by

\[
 \binom{\binom nt}{d}=\sum_k A_k\binom nk,\qquad
 h_{t,d}(z)=\sum_k A_k(z-1)^{td-k}.
\]

**Theorem.** For every even t >= 4 and d >= 1, set E=t(d-1) and write h_k=[z^k]h_{t,d}. The sequence (h_k/C(E,k))_{k=0}^E is nonnegative, has interval support, and is log-concave. Thus h itself is strictly log-concave at all positive internal triples. For t=2 the same conclusion follows from Agent 11's all-d real-rootedness proof and Newton's inequalities (see below). In particular all even-t shifted log-concavity, including the stronger binomial-normalized property conjectured in [A11](shifted-positive-agent11.md), is proved at author level.

Combining this with A18's exact odd threshold and finite cases and A21's earlier all-three-edge proof gives the complete **ordinary shifted-LC classification** for every positive t,d: all even t; all t=1; and, for odd t>=3, precisely d<=3 or the ten pairs (3,4..7),(5,4..5),(7,4),(9,4),(11,4),(13,4). The excluded odd cases fail the first inequality.

This is a repaired even-parameter theorem and a complete classification of the auxiliary shifted-LC property of [MO 468413](https://mathoverflow.net/questions/468413/), not a new original-solution count: the literal universal auxiliary conjecture was already refuted, and Tang's November 2026 theorem resolved the original main Newton-basis question. Scoped searches on 14 December for the nested-binomial shifted even/normalized assertion located the MO question and related material but no prior proof of this specific theorem; the newer indexed MO answer remains inaccessible, so external priority is HOLD. This document does not resolve the general real-rootedness classification.

## 2. Positive recurrence and normalization

Put B(n)=C(n+t,t). The identity C(-n-1,k)=(-1)^k C(n+k,k), followed by summation of the Newton expansion, gives

\[
 h_{t,d}(z)=(1-z)^{td+1}\sum_{n\ge0}\binom{B(n)}d z^n
\]

for even t. Indeed C(-n-1,t)=B(n) and (-1)^{td}=1. In particular h_{t,1}=1.

Fix d=c+1 with c>=1, E=tc, and H_i=[z^i]h_{t,c}. The following exact signed recurrence (A11, equation R) follows from d C(B(n),d)=(B(n)-c)C(B(n),c):

\[
 d h_k=\sum_{i+j=k} H_i b_j(R_{i,k}-c(-1)^j),\quad
 b_j=\binom tj,\quad
 R_{i,k}=\frac{(i+t)!(E-i)!}{t!k!(E-k)!},
 \qquad 0\le j\le t.
 \tag{1}
\]

For completeness, multiplying the coefficient sequence of Q(z)/(1-z)^{L+1} by n+a gives numerator z(1-z)Q'+[a+(L+1-a)z]Q over denominator (1-z)^{L+2}. Applying this t times to a shifted term z^i/(1-z)^{E+1} (subtract i from its summation index) gives numerator coefficients C(i+t,t-j) C(E-i,j). The induction on the number r of applied factors uses

\[
 (r+1)K_{r+1,j}=(i+r+1+j)K_{r,j}+(E+1-i-j)K_{r,j-1},
 \quad K_{r,j}=\binom{i+r}{r-j}\binom{E-i}j,
\]

by the two adjacent binomial identities, including zero endpoints. The constant subtraction contributes -c(-1)^j b_j. Factoring b_j gives (1).

We recall briefly the positivity and support argument, to make the induction explicit. Define s_d=min{n>=0:B(n)>=d}. If H has support [s_c,E-t-s_c], then i+t and E-i are both >=t+s_c. For i in this support and 0<=j<=t,

\[
 R_{i,k}=(i+t)_{\underline{t-j}}(E-i)_{\underline j}/t!
 \ge \binom{\min(i+t,E-i)}t\ge c.
\]

For interior j the first inequality is strict: compare the first t-j and first j decreasing factors to the disjoint pieces of the falling factorial of the smaller number. Thus (1) is nonnegative, is positive in every interior column of every supported input row, and its only possibly vanishing endpoints are j=0,t with respective B(i)=c or B(E-t-i)=c. The shifted positive intervals overlap or touch consecutively. At the left endpoint the new support starts at s_c if B(s_c)>c and at s_c+1 otherwise; this is exactly s_d. For even t the kernel is symmetric under (i,j)->(E-t-i,t-j), so the output is symmetric on [0,E] and has support [s_d,E-s_d]. The d=1 start is immediate. Consequently h_0=h_E=0 when d>=2, and centers k<=s_d are automatic by h_{k-1}=0.

For d=2, (1) at i=0 gives 2h_k/C(t,k)=C(t,k)-(-1)^k. This is LC for even t>=4: at odd centers it follows from binomial LC, and at an even interior center j, writing A=C(t,j), the gap is

\[
 (A-1)^2-(\binom t{j-1}+1)(\binom t{j+1}+1)
 =\frac{A(t+1)(A-t-2)}{(j+1)(t-j+1)}\ge0,
\]

since A>=C(t,2)>=t+2. The endpoint zeros are harmless. This proves the base for induction on d.

For the inductive step assume c>=2 and g_i=H_i/C(E-t,i) is LC. Put

\[
 f_i=\frac{\binom{i+t}t\binom{E-i}t}{\binom Et},
 \quad a_i=f_i g_i,
 \quad S_k=\sum_i a_i b_{k-i},
 \quad u_k=\frac{d h_k}{\binom Ek}.
\]

The unsigned part of (1) is S_k, because R_{i,k} H_i/C(E,k)=a_i. The signed error therefore satisfies

\[
 |u_k-S_k|\le\sum_i a_i b_{k-i}\frac c{R_{i,k}}. \tag{2}
\]

The normalized theorem reduces to controlling this signed perturbation of a convolution, not just row LC.

## 3. Quantitative convolution-minor bound

For k>=2, define

\[
 \lambda=\frac{t}{(k+t)(k+1)},\qquad
 \beta=\frac{4(t+1)}{(t+2)^2},\qquad
 \gamma=\lambda\beta.
\]

**Lemma.** Under the inductive hypothesis, S_k^2-S_{k-1}S_{k+1}>=gamma S_k^2.

Proof: extend a,b by zeros. They are nonnegative LC with interval support (both binomial factors of f are LC). For the convolution, the elementary two-row Cauchy-Binet expansion gives

\[
 S_k^2-S_{k-1}S_{k+1}
 =\sum_{r<s}
 (a_{k-r}a_{k+1-s}-a_{k-s}a_{k+1-r})
 (b_r b_{s-1}-b_s b_{r-1}). \tag{3}
\]

All sums can be taken over any finite interval containing the supports and their needed shifts. Each minor is nonnegative: for a nonnegative LC interval-supported sequence, moving the two indices with a fixed sum outward cannot increase the product (iterate adjacent ratio monotonicity). Set l=s-1, L=l-r+1>=1, and w_r=a_{k-r}b_r. The product of the main terms of these two minors is w_r w_l. Only terms with 0<=r<=l<=t and positive main terms matter for a lower bound.

For the first minor, the ratio of the outward to the main product is at most (1-lambda)^L. If its outward product is zero this is immediate. Otherwise all intermediate indices lie in the support. The normalized g factors contribute at most 1 by LC. For f, the first binomial factor has adjacent outward/inward ratio

\[
 \frac{i(i+t+1)}{(i+t)(i+1)}
 =1-\frac{t}{(i+t)(i+1)}\le1-\lambda
 \quad(i\le k).
\]

The second binomial factor contributes at most 1. Multiply these adjacent ratios for i=k-l,...,k-r; the product telescopes to the needed ratio. Thus the relative gap of the first minor is at least 1-(1-lambda)^L.

For the second minor the exact relative gap is

\[
 1-\frac{r(t-l)}{(l+1)(t-r+1)}
 =\frac{(t+1)L}{(l+1)(t-r+1)}
 \ge\frac{4(t+1)L}{(t+L+1)^2}.
\]

For L=1 this is at least beta. For L>=2 the last expression divided by beta is at least 2(t+2)^2/(t+3)^2 >=72/49, since x/(t+x+1)^2 is increasing on [1,t+1]. Also lambda<=1/3 (k>=2), so for L>=2 the first gap is at least (2-lambda)lambda >=(5/3)lambda. Their product is therefore at least 2 gamma, since (5/3)(72/49)>2. For L=1 the product is at least gamma. Equation (3) gives

\[
 S_k^2-S_{k-1}S_{k+1}
 \ge\gamma\left(\sum_r w_r^2+2\sum_{r<l}w_rw_l\right)
 =\gamma S_k^2.
\]

This proves the lemma with no asymptotic or probabilistic hypothesis.

## 4. Central sufficient condition

Let a=(E-t)/2, an integer since t is even. The function (i+t)!(E-i)! decreases to its unique minimum at i=a and increases thereafter, by its consecutive ratio (i+t+1)/(E-i). If k<=a, all feasible i<=k give R_{i,k}>=B(k). If a<=k<=E/2, the minimum numerator is at a while k!(E-k)! decreases up to E/2, so R_{i,k}>=B(a). By symmetry the bound holds with min(k,E-k,a) for all k. Hence at all three indices k-1,k,k+1 for 2<=k<=E/2 we may take epsilon=c/B(min(k-1,a)) in (2).

If 4 epsilon<=gamma then u_k^2>=u_{k-1}u_{k+1}: indeed epsilon<1, and by the lemma the difference is at least

\[
 [(1-\epsilon)^2-(1+\epsilon)^2(1-\gamma)] S_k^2
 =[\gamma(1+\epsilon)^2-4\epsilon]S_k^2\ge0.
\]

For k-1<=a this condition is precisely F(t,k)>=c, where

\[
 F(t,k)=\frac{t(t+1)}{(t+2)^2}
        \frac{\binom{k+t-1}t}{(k+t)(k+1)}.
 \tag{4}
\]

For k-1>a a sufficient condition for all such centers is G(t,c)>=c, where b=E/2 and

\[
 G(t,c)=\frac{t(t+1)}{(t+2)^2}\frac{\binom{a+t}t}{(b+t)(b+1)}.
 \tag{5}
\]

We use these monotonicities:

* F is increasing in k>=2 for t>=4, since its consecutive ratio is (k+t)^2(k+1)/(k(k+t+1)(k+2)), whose numerator minus denominator is (t-2)k^2+(t^2-2)k+t^2>0.
* F is increasing in t>=4 for fixed k>=2: the prefactor t(t+1)/(t+2)^2 increases, and the remaining factor has consecutive ratio (t+k)^2/((t+1)(t+k+1))>=1 because its numerator minus denominator is t(k-2)+k^2-k-1>0.
* Consequently F(t,k)>=F(4,k)=5k(k+2)(k+3)/(216(k+4))>=5k^2/216.
* G increases under t->t+2 for c>=2: the binomial numerator C((c+1)t/2,t) increases by a factor at least C(c+1,2)>=3 (choose t old and two newly added points); its denominator increases by at most ((t+2)/t)^2<=9/4. The prefactor also increases. In particular G(t,c)>=G(4,c)=5(2c-1)(2c)(2c+2)/(216(2c+4))>=5c(2c-3)/108>=c for c>=13. The intermediate inequality follows from (2c-1)(2c+2)-(2c-3)(2c+4)=10.

## 5. Low-degree sufficient condition

This is independent of the induction hypothesis. Put N=t(c+1), d=c+1, P_j=C(B(j),d). By the generating identity,

\[
 h_j=\sum_{\ell=0}^j(-1)^\ell\binom{N+1}{\ell}P_{j-\ell}.
\]

If P_j>0 then P_{j-1}/P_j<=(j/(j+t))^d. This follows factorwise from (B(j-1)-r)/(B(j)-r)<=B(j-1)/B(j)=j/(j+t), or trivially if P_{j-1}=0. Define

\[
 \delta_j=(N+1)(j/(j+t))^d.
\]

When delta_{k+1}<=1, at every j=k-1,k,k+1 the unsigned summands are decreasing (successive ratio at most delta_j<=delta_{k+1}), until zero. The alternating sum bounds give (1-delta_j)P_j<=h_j<=P_j, including P_j=0.

For positive internal P triples, B(k)^2/(B(k-1)B(k+1))=1+eta with eta=t/(k(k+t+1)). Every factor B(j)-r has LC ratio at least that of B: log B is concave, and x->log(1-r exp(-x)) is increasing and concave wherever B>r. Thus the ratio of the factors (B-r)/B is itself LC. Equivalently this follows by applying AM-GM to r/B(k-1),r/B(k+1), whose geometric mean is >=r/B(k). Multiplying over r=0,...,d-1 gives

\[
 \frac{P_k^2}{P_{k-1}P_{k+1}}\ge(1+\eta)^d\ge1+d\eta.
\]

If P_{k-1}=0 the h inequality is automatic. Otherwise, since the binomial LC ratio is 1+theta with theta=(E+1)/(k(E-k)), the following two exact scalar comparisons suffice for the normalized h inequality:

\[
 \delta_{k+1}\le1,\qquad (1-\delta_k)^2(1+d\eta)\ge1+\theta. \tag{6}
\]

No estimate on the signed convolution cross terms is used here.

For fixed c,k with k+1<=tc+1, (6) is preserved when t increases: the logarithmic derivative of delta_j as a real function of t is d/(td+1)-d/(j+t)<=0 for j<=tc+1; eta increases and theta decreases. For fixed t,k with k<=td at d=c+1, delta_j decreases when d increases, provided j<=td (for j=k,k+1 when applicable): its successive ratio is ((t(d+1)+1)/(td+1)) j/(j+t) <1. Meanwhile d eta increases and theta decreases. These monotonicities will be used only in ranges explicitly satisfying their hypotheses.

## 6. All c>=1024 (unbounded t and d)

For k>=7 sqrt(c), the pre-center criterion (4) holds from 5k^2/216>=245c/216>c, and the near-center criterion (5) holds from c>=13. It remains to cover 2<=k<7 sqrt(c), k<=E/2.

Here (6) holds uniformly for all t>=4. By its monotonicity in t it suffices to bound the delta terms at t=4. Set x=sqrt(c)>=32. For j<=k+1<=7x+1, j+4<=7x+5<(15/2)x. Thus

\[
 \delta_j\le (4c+5)e^{-4(c+1)/(j+4)}
 \le (4x^2+5)e^{-8x/15}\le4101e^{-256/15}<1/1000.
\]

The middle function decreases for x>=32 (logarithmic derivative at most 2/x-8/15<0); the last inequality follows from e>5/2, 256/15>17 and (5/2)^17>4,101,000. For all t>=4, using monotonicity again,

\[
 d\eta\ge\frac{4(c+1)}{k(k+5)}\ge4/51,\quad
 \theta\le\frac{4c+1}{k(4c-k)}\le5/6,\quad
 \frac{d\eta}{\theta}
 \ge\frac{4(c+1)}{k+5}\frac{4c-k}{4c+1}
 \ge\frac{3}{10}\sqrt c>2.
\]

The bounds use k>=2, k<=7x, k(k+5)<51c, k+5<8x, 4c-k>3c, 4c+1<=5c. Hence

\[
 (1+d\eta)/(1+\theta)\ge1+\frac{d\eta}{2(1+\theta)}
 \ge1+12/561>51/50.
\]

Together with delta_k<1/1000, (6) follows since (999/1000)^2(51/50)>1. This covers every c>=1024 and all even t>=4 by purely analytic bounds.

## 7. All t>=20 with 2<=c<1024

For these c choose K from the following six exact intervals:

| c interval | K |
|---|---:|
| 2 | 3 |
| 3..12 | 4 |
| 13..61 | 5 |
| 62..253 | 6 |
| 254..924 | 7 |
| 925..1023 | 8 |

At t=20, the respective values F(20,3..8) are 2205/1012, 1127/88, 3381/55, 36225/143, 366275/396, 67275/22. Thus F(20,K)>=the upper endpoint c for each row and K-1<=10(c-1)=a. By monotonicity of F, all pre-center k>=K are covered for t>=20. G(20,c)>=c for c=2..12 by 11 exact comparisons; for c>=13 it follows from section 4. Thus all near-center k are covered.

For every row and k=2..K-1, (6) holds at t=20 and c equal to the lower endpoint, by 21 exact integer comparisons. It remains true throughout the row since k+1<=8<20(c+1), and then for all t>=20 by the monotonicities in section 5. These comparisons are kernel-checked by the Lean theorem high_rows_pass as well as independently checked by Python. The Python script additionally checks the full c=2..1023 range without relying on the c monotonicity for this finite range. This covers all unbounded t>=20.

## 8. Exact finite residual and induction closure

Only t=4,6,...,18 and c=2..1023 remain. For each pair, the possible centers are 2<=k<=b=E/2 by symmetry and h_0=0. Pre-center indices k>=224 need no checking since F(t,k)>=5*224^2/216>1023>=c. For k=2..min(223,a+1,b), stop at the first successful F(t,k)>=c, after which all remaining pre-center indices pass. If G(t,c)<c, test the exact central sufficient condition with B(a) separately for each k=a+2..b. For every remaining k discard it if B(k-1)<d (then h_{k-1}=0) or if (6) holds.

All comparisons are integer comparisons: for (6) first check (N+1)(k+1)^d <= (k+1+t)^d. Set q=(k+t)^d, p=(N+1)k^d, v=k(k+t+1), w=k(E-k); the second test is precisely

\[
 (q-p)^2(v+dt)w\ge q^2v(w+E+1).
\]

All quantities have nonnegative denominators and q>=p follows from the first test. The exact residual indices and results are:

| t | number of residual c | largest residual c | inequalities |
|---:|---:|---:|---:|
| 4 | 291 | 294 | 4164 |
| 6 | 9 | 10 | 21 |
| 8 | 4 | 5 | 7 |
| 10 | 1 | 2 | 2 |
| 12 | 1 | 2 | 1 |
| 14 | 1 | 2 | 1 |
| 16 | 1 | 2 | 1 |
| 18 | 1 | 2 | 1 |
| total | | | 4198 |

For every one of these, [even_shift_ulc21.py](../sims/even_shift_ulc21.py) evaluates the literal alternating finite difference for h up to k+1 and checks exactly

\[
 h_k^2 k(E-k)\ge h_{k-1}h_{k+1}(k+1)(E-k+1).
\]

All 4198 pass. As an independent cross-check the script constructs every full coefficient vector through the largest residual d at each t using (1), verifies exact division by d, positivity and symmetry, checks 173801 adjacent normalized inequalities across the full vectors, and compares the residual prefixes to the literal alternating sums. All pass. The finite region is derived analytically, not inferred from search results. The proof uses the finite certificate, not a conjectured empirical cutoff. [EvenShiftULC21.lean](../sims/EvenShiftULC21.lean) kernel-checks the high-t interval constants, selected low-t residual calculations, and general denominator-cleared arithmetic identities. The entire 4198 residual certificate is exact Python with the independent recurrence cross-check, not claimed end-to-end Lean-formalized.

This completes the induction on d: each required center has one of the central convolution proof, low-degree proof, automatic support-boundary proof, or a member of the exact finite residual. The central proof uses only the preceding d's normalized LC; the others do not assume any future instance. Therefore all even t>=4 and d>=1 are covered.

For t=2, A11 established real nonpositive roots for every d. If the actual degree L is at most E, Newton's inequalities give LC after normalization by C(L,k), and the ratio C(L,k)/C(E,k) is LC on k<=L since its successive ratio is (L-k)/(E-k), which is nonincreasing. Multiplying and padding with zeros gives the same normalization by C(E,k). Finally C(E,k) is strictly LC at internal indices, so the unnormalized h is strictly LC at every positive internal triple.

## 9. Reproducibility and status

Python 3 standard-library exact integers only. Run python3 problems/nested-binomial-hypergraph-log-concavity/sims/even_shift_ulc21.py (local run: all stated checks passed). Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true: 17 printed declarations pass, only propext, Classical.choice, Quot.sound or no axioms; no sorry. The analytic generating function, convolution-minor expansion and inequalities, parameter partition, and full finite residual check are not formalized in Lean. In particular the 17 declarations are not advertised as a kernel proof of the whole theorem.

Independent review requested: specifically check (3), the relative factor bounds for arbitrary LC input, the support and index boundaries in the induction, and the completeness of the finite residual enumerator. The source's literal all-parameter shifted conjecture was already false; this theorem completes the corrected even family and, with A18/A21, the full classification. No original-solution-count change; do not register duplicate records.
