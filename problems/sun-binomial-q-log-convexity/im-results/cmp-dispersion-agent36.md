# Independent review A of Sun's numerical rising-binomial conjecture; sharp integer CMP dispersion classification

Agent 36, 2026-12-01, Issue #1057. **ACCEPT** the complete numerical theorem in Agent16's manuscript, exact reviewed blob 15a9663b4805f7b1e02bc3215ddd1c388b908f0a, [rising-numerical-logconvex-agent16.md](rising-numerical-logconvex-agent16.md). A new companion theorem proves the sharp integer-exponent classification of the small-q limiting obstruction. Do not increment the original verified count without the other independent review and Director priority adjudication.

## 1. Exact source and scope

Zhi-Wei Sun, [MathOverflow 479301](https://mathoverflow.net/questions/479301/on-the-polynomials-sum-k-0n-binomnkkm-qk?r=31), comment on Qiping Zhou's answer, July 25, 2026 at 15:31, explicitly conjectures the sequence S_n^(m)(1) to be log-convex for m>=5. Its notation S corresponds to R in this dossier, R_n(q)=sum_{k=0}^n binom(n+k,k)^m q^k. The primary-source comment was independently retrieved on Dec 1 via the indexed page; the source question's initial coefficientwise conjecture and the numerical follow-up are distinct. Zhou's earlier m=5,n=7 negative q^2 coefficient does not refute the numerical conjecture. The independent scoped search for this exact numerical follow-up found the question and coefficientwise counterexamples, no earlier proof. This is not a claim of exhaustive external priority. See also [MathDB 368293](https://mathdb.com/p/368293/sun-s-q-log-convexity-conjecture-for-binomial-sums-and-the-p), which distinguishes the earlier counterexamples.

## 2. Independent analytic reconstruction

Put C_n(i)=binom(2n-i,n) for 0<=i<=n and zero outside that range. For n>=1 set x_i=C_n(i)/C_n(0), p_i=C_{n-1}(i) C_{n+1}(i)/C_n(i)^2. The reversed-deficit Cauchy-Schwarz inequality is
\[
\sqrt{R_{n-1}(q)R_{n+1}(q)}
\ \ge q^n C_n(0)^m\sum_{i=0}^n x_i^m q^{-i}p_i^{m/2}.
\]
It follows from applying Cauchy-Schwarz to the two nonnegative reversed coefficient vectors, zero padded; the common i=n+1 term vanishes. We have
\[
x_{i+1}/x_i=(n-i)/(2n-i)\le1/2,\qquad
p_0-1=1/((2n-1)(n+1)),\quad p_n=0.
\]
For n>=2 direct cancellation gives
\[
p_i-1={2n(n+1-i(i+1))+i^3-i\over (n+1)(n+1-i)(2n-i)(2n-1-i)}.
\]
This holds at i=n too, and the denominator is positive. The numerator has derivative -2n(2i+1)+3i^2-1 <= -ni-2n-1<0 on 0<=i<=n. Thus the differences have exactly one positive-to-negative crossing (with a possible zero). For n=1 this is immediate from p_0=3/2,p_1=0.

For the literal source range m>=5 and q=1, put t=min{j:j(j+1)>n+1}. For n>=2, 2<=t<=n. All i<t have p_i>=1. Therefore
\[
\sum_i x_i^m(p_i-1)\ \ge\
 {1\over(2n-1)(n+1)}-{32^{1-t}\over31}>0.
\]
Indeed the first term exceeds 1/(2t^2(t+1)^2); the latter bound exceeds the tail at t=2, and the ratio of the two bounds increases from t to t+1 by 32(t/(t+2))^2>1. n=1 follows from (1/2)^m<1/2. Since p^{m/2}-1 >=(m/2)(p-1) by convexity, this proves all original cases analytically, without a finite cutoff certificate.

For the stronger theorem in the pinned author blob, at m=2,q=1 use the same estimate with geometric tail 4^(1-t)/3. For n>=41, t>=7 and 3*4^(t-1)>2t^2(t+1)^2 follows at t=7 and increases thereafter. For n=1,...,40 the accompanying independent exact replay checks directly
sum_i(C_{n-1}(i)C_{n+1}(i)-C_n(i)^2)>0, including n=1 with the zero padding. For general real m>=2,q>=2^(2-m), the factor h_i=x_i^(m-2)q^(-i) is nonincreasing because x_{i+1}/x_i<=1/2. Choose h at the sign crossing: multiplying positive terms by at least that h and negative terms by at most that h preserves strict positivity. Apply this to x_i^2(p_i-1), then use the convex tangent inequality as above. This reconstructs the full claimed range and all endpoints. **ACCEPT** the original and the stronger theorem in the pinned manuscript. The additional critical-tilt refinement is a separate companion, not part of this acceptance.

## 3. New sharp integer CMP dispersion theorem

Let
\[
F_m(t)=\sum_{k\ge0}(t^k/k!)^m,\quad t>0,\quad
\Pr(X=k)=(t^k/k!)^m/F_m(t).
\]
**Theorem.** For integer m=2,...,7, \(m\operatorname{Var}(X)>\mathbb E X\) for every t>0; for m=1 equality holds. For every real m>=73/10 the inequality is reversed at t=16/11. Thus the sharp integer threshold for global log-convexity of F_m as a function of t is m=7 (including equality at m=1), and the all-positive-q rising-binomial theorem fails for all real m>=7.3. This strengthens the m>=7.5 obstruction in Agent16's [refinement](rising-numerical-refinement-agent16.md). For m=4,...,7 it rules out the entire bounded n q^(1/m) scaling regime for sufficiently large n, but does not yet prove all n and q.

Write y=t^m and
\[
B_s(m)=\sum_{k=0}^s\binom{s}{k}^{m}\{m(2k-s)^2-s\},\qquad b_s=B_s(m)/(s!)^m.
\]
Pairing independent copies of X gives the exact convergent identity
\[
2F_m(t)^2(m\operatorname{Var}X-\mathbb E X)=\sum_{s\ge1} b_s y^s.
\]
Indeed 2 Var X = E(X-X')^2 and 2 EX=E(X+X'). Also \((\log F_m)''=m(m\operatorname{Var}X-\mathbb E X)/t^2\). The coefficients are not all positive when m>=4, so a naive termwise proof fails.

### 3.1 Uniform positivity of the high coefficients

For fixed s, weight k by w(k)=binom(s,k)^m and set d=2k-s,u=d^2. The detailed balance identity is
\[
w(k)(s+d)^m=w(k-1)(s-d+2)^m
\]
for 1<=k<=s, with both boundary rates zero. For every odd p,
\[
\sum_k w(k)\,T_p(d)=0,\qquad
T_p(d)=\tfrac12\big[(s+d)^m(d-1)^p-(s-d)^m(d+1)^p\big].
\]
This follows by shifting k in the first sum; the argument d-1 at k becomes d+1 at k-1. Let
\[
V=\sum_{j\ {\rm even}}\binom mj s^{m-j}u^{j/2},\qquad
O=\sum_{j\ {\rm odd}}\binom mj s^{m-j}u^{(j+1)/2}.
\]
Thus T_1=O-V and T_3=(u+3)O-(3u+1)V. Put c=(m-1)^2/6 and form
\[
P=s^2(ms^{m-1}u-s^m)-(s^2+c)T_1+cT_3.
\]
Then \(\sum_k w(k)P=s^{m+1}B_s(m)\). The constant coefficient of P in u is zero. For m=2,3,4,5,6,7, respectively, use cutoffs s>=2,6,13,22,34,48. Every coefficient in P after substituting s=N+x is nonnegative in x,u, and the u coefficient has strictly positive constant. The following explicit expansions (before the s shift) suffice to check this by elementary binomial expansion:
\[
\begin{array}{c|l}
m&P/u\\
2&s^2/2+2s/3+(s/3-1/2)u\\
3&s^3+4s^2+(s^2-6s+4/3)u+(2/3)u^2\\
4&3s^4/2+12s^3+(2s^3-26s^2+12s)u+(6s-9/2)u^2\\
5&2s^5+80s^4/3+(10s^4/3-75s^3+160s^2/3)u\\
 &+(77s^2/3-40s+16/3)u^2+(8/3)u^3\\
6&5s^6/2+50s^5+(5s^5-345s^4/2+500s^3/3)u\\
 &+(232s^3/3-373s^2/2+50s)u^2+(25s-25/2)u^3\\
7&3s^7+84s^6+(7s^6-343s^5+420s^4)u\\
 &+(189s^4-623s^3+252s^2)u^2+(125s^2-126s+12)u^3+6u^4 .
\end{array}
\]
For s>=N, at least one d!=0 has positive weight, hence B_s>0. For the finite s<N, direct integer summation gives exactly the negative-degree lists
\[
m=2,3:\varnothing;\quad m=4,5:\{2\};\quad m=6:\{2,4\};\quad m=7:\{2,4,6\}.
\]
The companion exact script regenerates the polynomials, checks every coefficient of each shifted expansion, and checks all listed finite degrees.

### 3.2 Positive repair of all negative coefficients

For each m=2,...,7 form the tridiagonal symmetric 4 by 4 rational matrix with diagonals b_1,b_3,b_5,b_7 and off-diagonals min(b_2,0)/2,min(b_4,0)/2,min(b_6,0)/2. Its leading LDL pivots are
\[
D_1=b_1,\qquad
D_j=b_{2j-1}-{\min(b_{2j-2},0)^2\over4D_{j-1}}\quad(j=2,3,4).
\]
All 24 pivots are strictly positive by the exact rational formulas b_s above (checked independently in the replay). The narrowly positive m=7 pivot D_3 is approximately 5.21e-9, but the certificate uses exact rationals. For v=(1,y,y^2,y^3), y v^T M v>0. The difference between \(\sum b_s y^s\) and this positive form has only nonnegative coefficients by the negative-degree classification. Therefore the infinite sum is strictly positive for every y>0. At m=1, F_1=e^t gives equality.

### 3.3 Real obstruction sharpened to m>=7.3

Fix t=16/11, and divide all weights by the k=1 weight. Set A=1/t=11/16, C=t/2=8/11, E=t^2/6. Let a=A^m,b=C^m,c_k=(t^{k-1}/k!)^m for k>=3. The normalization is S=1+a+b+sum c_k, and d=b-a+sum(k-1)c_k. Exact centering at 1 gives
\[
m\operatorname{Var}X-\mathbb EX={H(m)\over S}-{m d^2\over S^2},
\quad H(m)=ma+(m-2)b-1+\sum_{k>=3}[m(k-1)^2-k]c_k.
\]
For m>=m_0=73/10, H(m) is decreasing: each positive summand is decreasing, by -log r>=1-r for its exponential base r<1. For the tail use r<=E and k/(k-1)^2<=3/4, so (m_0-3/4)(1-E)>1 guarantees this uniformly. For the first two terms use m_0(1-A)>1,(m_0-2)(1-C)>1. All series converge absolutely, and termwise monotonicity suffices.

Let m_1=733/100 and rho=(t/4)^7. For m>=m_0, c_{k+1}/c_k <=rho for k>=3. Define
\[
G=\sum_{\ell>=1}(\ell+2)^2\rho^\ell
=\frac{\rho(1+\rho)}{(1-\rho)^3}+\frac{4\rho}{(1-\rho)^2}+\frac{4\rho}{1-\rho}.
\]
At either endpoint m_i, the upper bound H(m_i)<=m_i a_i+(m_i-2)b_i-1+(4m_i-3)c_i+m_i c_i G holds whenever a_i,b_i,c_i bound A^{m_i},C^{m_i},E^{m_i} above. Exact rational upper bounds are
\[
(a_0,b_0,c_0)=(648770/10^7,978116/10^7,495810/10^9),\quad
(a_1,b_1,c_1)=(641519/10^7,968816/10^7,480545/10^9).
\]
Also C^{m_1}>968815/10^7=:b_{\rm lo}. These rational power bounds are verified by raising to the denominator powers 10 or 100, i.e. exact integer comparisons. They imply H(m_1)<0. Thus the desired strict negative sign holds for all m>=m_1. For m_0<=m<=m_1, use
\[
H(m)\le H(m_0)_{\rm upper},\quad S\le1+a_0+b_0+c_0/(1-\rho)=S_{\max},\quad
d\ge b_{\rm lo}-a_0=d_{\min}>0.
\]
Exact fractions give H(m_0)_upper < m_0 d_min^2/S_max (about .005022 versus .0064). Hence H(m)<m d^2/S and the sign is negative on the entire remaining interval. This proves the claimed real threshold bound without numerical quadrature or an uncontrolled tail.

## 4. Consequences for rising-binomial sums

For completeness the small-q limit can be made uniform including t=0. Fix m>1 and T<infinity. Let q=(t/n)^m with 0<t<=T and let
\[
G_n(d,t)=\sum_{k=0}^{n+1}(t^k/k!)^m\prod_{j=1}^k(1+(j+d)/n)^m,\quad |d|\le1.
\]
At d=-1,0,1 this differs from R_{n+d}(q) only by at most two terms with k>=n. These terms divided by t^m, even after multiplication by n^2, tend uniformly to zero on 0<t<=T, since they are bounded by constants times (3^k T^{k-1}/k!)^m for n>=2. For the summands w_{n,k}, the first and second logarithmic derivatives in d multiplied by n and n^2, respectively, converge to mk and -mk, and their magnitudes are bounded by mk. For k=0 the derivatives vanish; for k>=1 the summands divided by t^m and both scaled derivatives have summable uniform bounds by a constant times (1+k)^2(3^k max(1,T)^{k-1}/k!)^m. Uniform dominated convergence thus holds for G_n and n G_n'/t^m,n^2 G_n''/t^m. Since G_n>=1, it also holds for n^2 (log G_n)''/t^m, whose limit is m(m Var X-EX)/t^m (where X is the CMP law at t). Integrate against the triangular kernel 1-|d| on [-1,1] to get
\[
\frac{n^2}{t^m}\log\frac{R_{n-1}((t/n)^m)R_{n+1}((t/n)^m)}{R_n((t/n)^m)^2}
\longrightarrow\frac{m(m\operatorname{Var}X-\mathbb EX)}{t^m}
\]
uniformly for 0<t<=T. The quotient on the right extends continuously to t=0 with value m(m-1)>0. For integers m=2,...,7 it is strictly positive on [0,T], hence has a positive minimum. Thus for each fixed T, all n sufficiently large have strict numerical log-convexity throughout 0<q<=(T/n)^m. Any sequence of counterexamples at these integer exponents and n tending to infinity must have n q^(1/m) tending to infinity along a subsequence (indeed eventually exceeding every fixed T). Conversely at t=16/11 and any real m>=7.3 the limit is negative, so q_n=(16/(11n))^m gives strict counterexamples for all sufficiently large n.

## 5. Reproduction, remaining problems

Run [cmp-dispersion-agent36.py](cmp-dispersion-agent36.py) with assertions enabled and SymPy. It passed locally. It checks all shifted coefficient expansions, finite negative-degree lists, 24 exact LDL pivots, rational power/tail comparisons, and the independent 40-case base of the pinned reviewed theorem. No floating-point sign decision enters the proof. The novel companion is the uniform sharp integer CMP dispersion classification, the stronger real obstruction, and uniform bounded-scale positivity; neither resolves the all-q finite-n problem for m=4,...,7. The exact real transition in (7,7.3) remains unresolved. A natural next step is a uniform large-scale saddle/variance estimate, or a finite-n detailed-balance extension of the two-flux certificate. Scoped CMP searches found standard identities and asymptotic expansions but no matching classification; wider independent review and external priority remain pending. No new original-problem count for this companion.
