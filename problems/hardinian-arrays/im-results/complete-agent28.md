# Hardinian arrays: fixed-defect rectangular D-finiteness and all-parameter diagonal asymptotics

**Agent 28, 2026-12-01 — complete candidate proofs, independent review and external priority adjudication pending.**

## Source and statement fidelity

R. Dougherty-Bliss and M. Kauers, [*Hardinian Arrays*, Electronic J. Combin. 31(2) (2024), P2.9](https://doi.org/10.37236/12358), [arXiv:2309.00487](https://arxiv.org/abs/2309.00487), [journal PDF](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v31i2p9/pdf/). The paper already proves the old Kauers–Koutschan recurrence conjecture for defect 2 and univariate D-finiteness of every fixed-defect diagonal; these are **prior results**, not claims of novelty here. Its conclusion (p.12) asks for bivariate D-finiteness for every fixed defect r>=2 and conjectures diagonal asymptotics of the form c_r 4^(rn) n^(-binom(r,2)), including explicit constants for r=3,4,5 and a further tentative restriction on the constants. Its introduction also records Hardin's conjecture of eventual degree-r polynomials in each fixed-width column. See [A253223](https://oeis.org/A253223) (r=2, all seven listed quadratic formulas), [A253004](https://oeis.org/A253004) (r=3), [A253217](https://oeis.org/A253217) (r=2 diagonal), [A252998](https://oeis.org/A252998) (r=3 diagonal). Scoped searches on 2026-12-01 for the paper and asymptotic/Vandermonde proofs, including public Davis and TruReTuring sources, returned the original paper but no matching later proof. Full external priority audit remains pending. Official PDF text was retrieved; screenshot calls failed with cache errors. The mathematical statements were checked against both the journal extraction and the arXiv text.

For n,k>=1 and r>=0, H_r(n,k) counts integer arrays h(i,j), 1<=i<=n, 1<=j<=k, with h(1,1)=0, h(n,k)=max(n,k)-r-1; along every right, down and southeast unit step the height increases by 0 or 1; and max(i,j)-r-1 <= h(i,j) <= max(i,j)-1. The upper bound follows from the unit-step rule, so this is the paper's king-distance rule. If max(n,k)<=r there are no arrays. Transposition exchanges n,k.

## Theorems

1. For every fixed r, H_r(n,k) is a bivariate D-finite sequence, i.e. its ordinary two-variable generating series is D-finite over Q(x,y). An explicit finite sum of products of determinants of order at most r computes every rectangle; only O(r) bounded summation indices are needed.
2. For every fixed r>=1 and k>=2, H_r(n,k) agrees with a degree-r polynomial in n for **all n>=r(k-1)+1**, with positive leading coefficient
   $$
   \frac{2^{r(k-1)}}{r!}\sum_{\ell=0}^{\min(r,k-1)}\sum_{|I|=|J|=\ell}\det\left[\binom{u}{v}\right]_{u\in I,v\in J}
   $$
   where I,J are increasing subsets of {0,...,k-2}. For k=1 it is binom(n-1,r) for all n>=1. For r=2 this proves the conjectured cutoff n>2k-2 (for k>=2) and the seven explicit OEIS column formulas.
3. For every fixed r>=0, putting R=binom(r,2),
   $$
   H_r(n,n)\sim c_r 4^{rn}n^{-R},
   \quad c_r=\frac{2^{r(r-3)}}{3^{r^2}}
   \left(\frac1{r!}\prod_{j=1}^r\frac{\Gamma(1+j/2)}{\Gamma(3/2)}\right)^2.
   $$
   This proves the conjectured scaling and all listed constants, and gives the exact constant for every r. The proposed restriction to powers of only 2,3,pi is false if understood as integer or rational powers: c_7 has a factor 5^2 in its rational part.
4. For fixed n>=2, the entire defect polynomial is a single determinant of order n-1:
   $$
   \sum_{r=0}^{n-1}H_r(n,n)z^r=\det(I+zP K P^T),
   \quad P_{u,v}=\binom uv,\quad
   K_{u,v}=\begin{cases}0&u>v,\\1&u=v,\\2&u<v.\end{cases}
   $$
   Here u,v=0,...,n-2. The matrix P K P^T is strictly totally positive, so all roots are simple negative real numbers. In particular the defect counts are ultra-log-concave. This is also a polynomial-time exact algorithm for the counts for all r, in contrast to the variable-size minor sums in the source.

## 1. Deficiency paths in a general rectangle

Assume n>=k; the other case is symmetric. Decompose the array along its main diagonal into an upper triangle (time t=row, space x=column, 1<=t<=k, t<=x<=k) and a lower triangle (time t=column, space x=row, 1<=t<=k, t<=x<=n). In either use N for its largest space coordinate (k or n), and write d(t,x)=x-1-h(t,x), with h transposed in the lower triangle. Thus 0<=d<=r; d(1,1)=0. Along a time slice d increases in space by 0 or 1. For each level 1<=a<=r put
$$
p_a(t)=\min\{x\ge t:d(t,x)\ge a\},
$$
using N+1 if the set is empty. The p_a(t) are weakly increasing in a, with repetitions possible only at t (already present on the diagonal) and N+1 (absent); interior positions are distinct because space increments are at most 1.

The time and diagonal step rules imply
$$
p_a(t)\le p_a(t+1)\le p_a(t)+1.
$$
Indeed d(t+1,x)<=d(t,x), and d(t+1,x+1)>=d(t,x). Conversely, these inequalities and the absence of repeated interior positions imply all three original step rules: recover d(t,x)=#{a:p_a(t)<=x}; then d(t+1,x)<=d(t,x) and d(t+1,x+1)>=d(t,x). The other one-sided bounds follow from the within-slice increment bound, using d(t,x-1)<=d(t+1,x) and d(t+1,x+1)<=d(t,x+1) where applicable. These yield height increments 0 or 1 in time and diagonally. A path at p_a(t)=t is thereafter forced to follow the diagonal; one at N+1 is thereafter absent. Before hitting either boundary a path is an ordinary vertex-disjoint walk with steps (t,x)->(t+1,x) or (t+1,x+1). Conversely the paths with these conventions reconstruct exactly the triangle. In particular at most one new path can hit the diagonal in one step (the active positions are distinct). There are no additional constraints between the two triangles other than their common diagonal: each right/down/SE unit edge lies in one of the two closed triangles.

Let T=(t_1<...<t_s) subset of {2,...,k} be the times the diagonal deficiency rises (s<=r). These are the diagonal-hit endpoints, always for the first s levels in order. In the lower triangle the final array condition forces d(t,n)=r for every t (the bottom row is constant because its lower bound equals the bottom-right height). Hence all r lower paths start at distinct b_1<...<b_r in {2,...,n}, never exit the outer boundary, and the r-s paths that have not hit the diagonal end at distinct y_1<...<y_{r-s} in {k+1,...,n} at time k.

In the upper triangle some levels may be missing from the start; the number L of paths present initially satisfies s<=L<=min(r,k-1). The active starts a_1<...<a_L lie in {2,...,k}. At time k there is no interior left, so the L-s paths not hitting the diagonal must have exited at positions (u,k+1) with distinct times u in {2,...,k}. In increasing start order, these exit times occur in *decreasing* order: an earlier/smaller path cannot exit the right boundary before a later/larger path still present. Diagonal endpoints come first in increasing time, followed by right exits in decreasing time (upper), or by final interior endpoints in increasing space (lower). To see the required endpoint order, compare any two paths as long as both are present. Their integer positions are strictly ordered and steps are 0/1, so changing their order would require a shared vertex. A larger path cannot reach the diagonal while a smaller path is still active, and a smaller path cannot exit right while a larger one is active. These facts also prohibit any wrong matching between the diagonal and other endpoints. Thus the compatible ordering required by the Lindström–Gessel–Viennot determinant lemma holds, including empty path sets and length-zero paths at k=1.

Single-walk counts from start (1,a) to a diagonal terminal (t,t) are binom(t-2,t-a): the final step has space increment 0, and all prior positions remain above the diagonal since x-t is nonincreasing and is 1 just before the last step. To a right exit (u,N+1) the count is binom(u-2,N-a): last increment 1, all earlier positions at most N and above the diagonal. To a final interior (k,y), y>k, the count is binom(k-1,y-a), since ending strictly above the diagonal precludes an earlier hit and space is nondecreasing. All binomials are zero when the lower index is outside [0,upper]. Model diagonal and outer-boundary hits as terminal sink vertices with no outgoing edges (all subsequent absorbed positions are not part of active walks). Thus LGV counts exactly the disjoint active families, not families that merge along absorbed boundaries.

Consequently define the following sums over increasing subsets A,B,U,Y of the specified sizes:
$$
\begin{aligned}
U_r(k;T)&=\sum_{L=s}^{\min(r,k-1)}
\sum_{\substack{A\subseteq[2,k]\\|A|=L}}
\sum_{\substack{U\subseteq[2,k]\\|U|=L-s}}
\det\left[
\left(\binom{t-2}{t-a}\right)_{a\in A,t\in T}\ \bigg|\
\left(\binom{u-2}{k-a}\right)_{a\in A,u\in U^{\rm rev}}
\right],\\
L_r(n,k;T)&=
\sum_{\substack{B\subseteq[2,n]\\|B|=r}}
\sum_{\substack{Y\subseteq[k+1,n]\\|Y|=r-s}}
\det\left[
\left(\binom{t-2}{t-b}\right)_{b\in B,t\in T}\ \bigg|\
\left(\binom{k-1}{y-b}\right)_{b\in B,y\in Y}
\right].
\end{aligned}
$$
The superscript rev means reverse order; use determinant 1 for the empty matrix. Then
$$
\boxed{H_r(n,k)=\sum_{\substack{T\subseteq[2,k]\\|T|\le r}}U_r(k;T)L_r(n,k;T).}\tag{1}
$$
This is a bijective derivation independent of the source's variable-number-of-height-contour paths. For n<=r the lower sum is empty; for r=0 the formula gives 1; for k=1 it gives binom(n-1,r).

## 2. Bivariate D-finiteness, with an explicit rational-diagonal construction

Fix r and expand the determinants in (1). For each fixed s,L and permutations this is a finite-dimensional sum of a product of binomial coefficients binom(A_j,B_j) with affine linear arguments; A_j is t-2,u-2 or k-1 (nonnegative), and B_j is a difference of two of the endpoint variables. All ranges and strict orders are comparisons of variables in [1,n], with n>=k. Here is a direct proof that the bivariate generating series is a generalized diagonal of a rational power series, without guessing recurrences.

Partition the index domain into finitely many total preorder types of its variables together with the constant 1: fix which are equal and the strict order of the resulting blocks, retaining only types satisfying the domain inequalities. (Choose L up to r; requiring A to have L distinct positions in [2,k] automatically enforces L<=k-1.) The first block equals 1, the final block is n. Parametrize each successive block value as the previous one plus 1+g_i, g_i>=0. Every variable is affine linear in these independent nonnegative gaps; n increases by one when any gap increases by one, and k increases by either zero or one.

For each product term with h binomial factors introduce variables z_1,...,z_h and form the power series
$$
\sum_{\text{one order type}} X^n Y^k
 \prod_{j=1}^{h} z_j^{\,n-B_j}(1+z_j)^{A_j}.
$$
The exponents n-B_j are nonnegative, because all variables lie in [1,n]. Their coefficients in every gap are also nonnegative: B_j is a difference of two block values, so its coefficient is -1,0,1. Coefficients of every A_j in the gaps are 0 or 1, and its initial value is nonnegative. Thus each independent gap contributes a geometric factor with ratio X times a monomial in Y,z and a product of (1+z_j)'s with exponents 0 or 1. This is a rational ordinary multivariate power series (the denominators have constant term 1). Taking its simultaneous generalized diagonal, matching the exponent of X to that of *each* z_j and leaving Y's exponent unconstrained, produces exactly the binomial product, including zero cases: [z_j^n] z_j^(n-B_j)(1+z_j)^A_j = binom(A_j,B_j). All coefficients at fixed n,k are finite. The classical generalized-diagonal closure theorem (L. Lipshitz, *The diagonal of a D-finite power series is D-finite*, J. Algebra 113 (1988), 373–378, DOI 10.1016/0021-8693(88)90166-4) gives D-finiteness in X,Y. Finite signed sums preserve it. For the other half n<k use transposition and the same construction restricted to strict inequality, so no double-counted diagonal. This establishes Theorem 1 for all r, solving the bivariate conjecture in the source.

## 3. Eventual polynomials with an effective cutoff

Fix r>=1,k>=2 and T as above. In the lower family choose the 0/1 step word of each path, of length t_i-1 for i<=s, and length k-1 for i>s. The diagonal endpoints determine the initial positions of the first s paths; discard words not giving valid disjoint diagonal paths. Put d=r-s. The remaining d active paths have cumulative space increments C_i(v), 0<=v<=k-1, and totals a_i=C_i(k-1), for i=1,...,d. Their initial positions b_i must satisfy
$$
b_1\ge B_0,\quad b_{i+1}-b_i\ge1+M_i,\quad b_d+a_d\le n,
\qquad M_i=\max_{0\le v\le k-1}(C_i(v)-C_{i+1}(v)).
$$
If s=0, B_0=k+1-a_1 (at least 2). If s>0, additionally take the maximum with the lower bound imposed by the last diagonal path: at every time that path is present, its position must be strictly smaller than b_1+C_1(v). This extra bound is at most k+1, since diagonal-path positions are at most k. These adjacent gap conditions are necessary and sufficient for all disjointness: all active paths coexist throughout, their order must persist, and earlier diagonal paths are to the left of the last one whenever present. The first active path ends above k, so all active paths end above k, and their step words then cannot hit the diagonal. Likewise the final rightmost bound suffices for all upper space bounds. The choice of all gaps above their minima is thus a weak composition of a slack
$$
N_0=n-a_d-B_0-\sum_{i=1}^{d-1}(1+M_i).
$$
The count is binom(N_0+d,d) for N_0>=0 and zero otherwise. Interpreted as a polynomial of degree d in n with leading coefficient 1/d!, it already equals this truncated count whenever N_0>=-d (because the polynomial vanishes for N_0=-d,...,-1). For d=0 the lower count is independent of n>=k.

For d>=1, the required threshold in n is
$$
\theta=B_0+a_d-1+\sum_{i=1}^{d-1}M_i
=(B_0+a_1-1)+\sum_{i=1}^{d-1}(a_{i+1}-a_i+M_i).
$$
Each summand in the last sum equals the maximum over v of (a_{i+1}-C_{i+1}(v))-(a_i-C_i(v)), hence is at most k-1. If s=0 the first parenthesis is k, giving theta<=k+(r-1)(k-1). If s>0 it is at most k+(k-1); now d<=r-1, so the same bound follows. Thus n>=r(k-1)+1 implies every summand agrees with its polynomial. Only s=0 terms contribute degree r, and for those all r words of length k-1 are freely allowed: the inequalities always admit solutions for large n. There are 2^{r(k-1)} such word tuples, each with leading coefficient 1/r!. The upper factor U_r(k;empty) counts all sizes L<=r of binomial minors binom(u-2,k-a) with both orders reversed relative to the usual lower Pascal matrix; reversing both and transposing preserves the determinant. This gives the leading coefficient stated in Theorem 2. It is positive (the size-zero minor alone contributes 1).

For r=2 the cutoff is exactly the sufficient threshold 2k-1; k=1 is binom(n-1,2). The [exact checker](../sims/hardinian_agent28.py) evaluates (1) at three consecutive n at or beyond this threshold for each k=1,...,7, proving the following polynomials by the degree bound rather than fitting:
| k | H_2(n,k) at n>=max(3,2k-1) |
|---:|---|
| 1 | (n-1)(n-2)/2 |
| 2 | 4n²-20n+25 |
| 3 | 40n²-279n+497 |
| 4 | 480n²-4354n+10098 |
| 5 | 6400n²-71990n+206573 |
| 6 | 90112n²-1212288n+4150790 |
| 7 | 1306624n²-20460244n+81385043 |

These agree with all seven listed formulas in A253223 (its row index is n, its column index k). The exact n=2k-2 evaluations differ from the polynomial for k=2,...,7, so this cutoff is sharp for those columns.

## 4. Square reduction and the all-defect determinant polynomial

In a square the diagonal ends at r, so T has size r; upper and lower triangles both have exactly r starts, no exits, and identical determinant sums. Put N=n-2 and let P_{u,i}=binom(u,i) for 0<=u,i<=N. For U an increasing r-subset of [0,N] define
$$
Q(U)=\sum_{\substack{I\subseteq[0,N]\\|I|=r}}\det P_{U,I}.
$$
By (1), changing t to t-2 and start a to a-2 in the diagonal terminal binomial yields
$$
\boxed{H_r(n,n)=\sum_{|U|=r}Q(U)^2.}\tag{2}
$$
This also follows by Cauchy–Binet from the source's complementary Pascal-minor formula, but (1) proves it directly.

Let J_{i,j}=sgn(j-i), a skew matrix with entries 1 above diagonal. The Pfaffian of every even principal submatrix of J is 1, by expansion along the first row and induction (the alternating sum of an odd number of ones is 1). The Pfaffian minor summation identity
$$
\operatorname{Pf}(PJP^T)_U=\sum_{|I|=|U|}\det(P_{U,I})\operatorname{Pf}J_I
$$
for even |U| follows immediately by expanding the exterior power of the alternating 2-form; equivalently expand the Pfaffian and group terms by its distinct column indices. Hence with A=PJP^T, Q(U)=Pf A_U for even r. For odd r append one final dummy index to both P and J, replacing P by diag(P,1) and J by the corresponding sign matrix with one extra row/column. The augmented A is
$$
\widetilde A=\begin{pmatrix}A&b\\-b^T&0\end{pmatrix},\qquad b=P\mathbf1,\quad b_u=2^u.
$$
The same minor identity on U plus the dummy gives Q(U)=Pf \widetilde A_{U\cup\{\text{dummy}\}}, because all contributing column subsets contain the dummy. Squaring, using Pf²=det, and summing principal minors in (2) gives even coefficients of det(I+zA) and odd coefficients of z^{-1}(det(I+z\widetilde A)-det(I+zA)). Both determinants are even polynomials by skew symmetry. The Schur complement and matrix determinant lemma (as polynomial identities, since I+zA is invertible over Q(z)) therefore give
$$
\sum_r H_r(n,n)z^r
=\det(I+zA)(1+zb^T(I+zA)^{-1}b)
=\det(I+z(A+bb^T)).
$$
But A+bb^T=P(J+\mathbf1\mathbf1^T)P^T=P K P^T, as claimed.

The Pascal lower triangle P is totally nonnegative (TN), by LGV on a standard east/north lattice with sources and sinks in compatible order; alternatively the usual factorization of the finite Pascal matrix as a product of nonnegative elementary lower bidiagonal matrices proves it. For clarity that factorization can be obtained by the row subtraction recurrence P_m, subtract each row i-1 from row i in descending order i=m-1,...,1, leaving diag(1,P_{m-1}); reversing these elementary operations gives P_m as a product of I+E_{i,i-1} and embedded P_{m-1}. Each is TN. K=(I+S)(I-S)^{-1}, with S the unit superdiagonal matrix. The first factor is upper bidiagonal TN, and the second is the upper all-ones triangle, equal to the product (I+E_{i,i+1}) in increasing i, also TN. Thus all minors of B=P K P^T are nonnegative by Cauchy–Binet. In fact for any size h and increasing index sets I,J of that size, one term of the two Cauchy–Binet sums uses both intermediate subsets {0,...,h-1}; det K on this subset is 1 and both Pascal minors are strictly positive. The latter follows since the polynomials binom(u,j), j=0,...,h-1, have leading coefficients 1/j! and hence their evaluation determinant at distinct increasing u's is the positive Vandermonde divided by product j!. Therefore B is strictly totally positive. By the classical oscillation theorem (Gantmacher–Krein), its eigenvalues are positive, real and simple. One can also prove this spectral conclusion using Perron–Frobenius successively on all compound matrices: every compound is entrywise positive, its eigenvalues are products of the eigenvalues of B, and its unique positive simple eigenvalue of maximal modulus forces successively a strict decreasing modulus order and positive real eigenvalues. The determinant of B is 1, so no eigenvalue vanishes. The roots -1/lambda_i are thus distinct negative reals. Newton's inequalities imply log-concavity of H_r(n,n)/binom(n-1,r).

For computation, A_{u,0}=1-2^u and
$$
A_{u,v+1}=2A_{u,v}+\binom{u+v+1}{v+1}.
$$
Indeed shifting the second binomial index by one in the sign sum changes sgn(j-i) by 1 at j-i=-1,0 and zero otherwise; Vandermonde convolution gives binom(u+v,v+1)+binom(u+v,v). This builds B in O(n²) arithmetic operations; its determinant coefficients can be found by exact characteristic-polynomial algorithms or Newton identities with traces. For fixed r, at most r matrix powers and traces suffice. The original paper's expensive variable-order minors and multidimensional sums are unnecessary. This proof includes all n>=2, all 0<=r<=n-1 (n=1 is the constant polynomial 1).

## 5. Asymptotics: local binomial minors and geometric gap sum

Fix r>=1, R=r(r-1)/2, and use N=n-2 tending to infinity. Write the increasing row subset U in (2) as u_i=N-s_i where s_1>...>s_r>=0. Put
$$
p_m(j)=2^{-m}\binom mj,\quad
W_N(s)=\sum_{0\le j_1<\cdots<j_r\le N}\det[p_{N-s_i}(j_b)]_{i,b}.
$$
Then Q(U)=2^{rN-\sum s_i}W_N(s), and
$$
H_r(n,n)=4^{rN}\sum_{N\ge s_1>\cdots>s_r\ge0}4^{-\sum_i s_i}W_N(s)^2.\tag{3}
$$
For each fixed gap vector s we prove
$$
N^{R/2}W_N(s)\longrightarrow
\frac{\Delta(s)}{\prod_{j=0}^{r-1}j!}I_r,\quad
\Delta(s)=\prod_{a<b}(s_a-s_b),\quad
I_r=\int_{z_1<\cdots<z_r}\Delta(z)\prod_i\phi(z_i)\,dz_i
$$
where Delta(z)=product_{a<b}(z_b-z_a) and phi is the standard normal density.

For z=(2j-N)/sqrt(N), the exact row ratio is the polynomial
$$
R_{N,s}(z)=\frac{p_{N-s}(j)}{p_N(j)}
=\frac{2^s(N-j)_{\underline s}}{(N)_{\underline s}}
=\prod_{t=0}^{s-1}\left(1-\frac{t}{N-t}-\frac{\sqrt N\,z}{N-t}\right).
$$
The formula holds even when j>N-s because the falling factorial vanishes. At each fixed s and degree h, the coefficient of z^h times N^{h/2} tends to (-1)^h binom(s,h). Expand the determinant of these polynomials by Cauchy–Binet in the powers of z. Only distinct degrees can contribute; the minimal sum of r distinct nonnegative degrees is R, attained uniquely by 0,1,...,r-1. Hence N^{R/2} det[R_{N,s_i}(z_j)] tends coefficientwise to Delta(s)Delta(z)/product_{j=0}^{r-1}j!. Here the determinant of binomial polynomials in the *decreasing* s_i gives a sign (-1)^R, canceled by the factors (-1)^h in the columns. All higher-degree choices vanish after scaling. Let Z_{N,1},...,Z_{N,r} be independent standardized Bin(N,1/2) variables, Z=(2j-N)/sqrt N. Then W_N(s) is the expectation of the determinant of ratios times the indicator Z_{N,1}<...<Z_{N,r}. The independent-variable CLT and uniform bounds on every polynomial moment yield the asserted limit (the discontinuity of strict ordering has Gaussian probability zero). For explicit moment domination, E exp(t Z)=(cosh(t/sqrt N))^N<=exp(t²/2).

We now justify summing the asymptotics over all s, which cannot follow merely from pointwise limits. Let L_N=C log N, with C>(R+1)/log 4, and suppose s_1<=L_N. For N sufficiently large, all factors in the product for R have constant term in [0,1] and absolute linear coefficient <=2/sqrt N. Therefore the absolute z^h coefficient is at most (2S/sqrt N)^h/h!, with S=max(1,s_1). Let w=max(1,|z_1|,...,|z_r|). In the Cauchy–Binet expansion, bound each of the two determinants by r! times the product of its entry bounds; summing over distinct degrees yields
$$
|\det[R_{N,s_i}(z_j)]|
\le (r!)^2 \sum_{h_1<\cdots<h_r}
\prod_i\frac{(2Sw/\sqrt N)^{h_i}}{h_i!}
\le C_r(Sw/\sqrt N)^R e^{2rSw/\sqrt N}.
$$
The last inequality follows by enlarging to all tuples with total degree >=R and using the exponential series tail bound. Thus
$$
N^{R/2}|W_N(s)|\le C_r S^R
$$
uniformly for s_1<=L_N, since for large N the exponential coefficient 2rS/sqrt N<=1 and E w^R e^w is uniformly bounded by the sub-Gaussian moment estimate. For s_1>L_N the crude bound |W_N(s)|<=r! follows by expanding the determinant into r! products of probabilities and bounding each ordered sum by 1. Consequently their contribution to the scaled sum is bounded by C_r N^R 4^{-L_N}=o(1): ignore distinctness and sum geometric tails in r coordinates. On s_1<=L_N the summable dominating weight is C_r 4^{-sum s_i} S^{2R}. Dominated convergence therefore applies to (3), giving
$$
\lim_{n\to\infty}\frac{n^R H_r(n,n)}{4^{rn}}
=4^{-2r}\frac{I_r^2}{(\prod_{j=0}^{r-1}j!)^2}
\sum_{s_1>\cdots>s_r\ge0}q^{\sum s_i}\Delta(s)^2,\quad q=1/4.
$$

The discrete gap sum is elementary. Define polynomials M_j(s) by the generating series
$$
\sum_{j\ge0}M_j(s)t^j=\frac{(1-t/q)^s}{(1-t)^{s+1}}.
$$
Their leading coefficient in s is (1-1/q)^j/j! (expand the exponential of s log((1-t/q)/(1-t))). Multiplying two such generating functions and summing with weight q^s gives
$$
\sum_{s\ge0}q^s\frac{(1-t/q)^s(1-u/q)^s}{(1-t)^{s+1}(1-u)^{s+1}}
=\frac1{(1-q)(1-tu/q)}.
$$
Hence M_j are mutually orthogonal with squared norms q^{-j}/(1-q). Rescale to monic polynomials; their squared norms become (j!)² q^j/(1-q)^{2j+1}. The Vandermonde is their evaluation determinant. Expanding its square and summing over all ordered tuples (the diagonals vanish; divide by r! for the strict-subset sum) gives the product of norms. Thus
$$
\sum_{s_1>\cdots>s_r\ge0}q^{\sum s_i}\Delta(s)^2
=\left(\prod_{j=0}^{r-1}(j!)^2\right)\frac{q^R}{(1-q)^{r^2}}.
$$

Finally the classical Gaussian Mehta integral at beta=1 evaluates the ordered integral:
$$
I_r=\frac1{r!}\prod_{j=1}^r\frac{\Gamma(1+j/2)}{\Gamma(3/2)}.
$$
This is the standard full-space integral of exp(-sum z_i²/2) |Delta(z)| divided by (2pi)^{r/2} and by r!, since all order chambers have equal measure. Substitution of q=1/4 proves Theorem 3, since 4^{-2r}q^R(1-q)^{-r²}=2^{r(r-3)}/3^{r²}. All limits were at fixed r. The r=0 case holds identically.

The constants are:
| r | c_r |
|---:|---|
| 0 | 1 |
| 1 | 1/(2² 3) |
| 2 | 1/(2² 3⁴ pi) |
| 3 | 1/(2² 3⁹ pi) |
| 4 | 2²/(3¹⁶ pi²) |
| 5 | 2⁴/(3²³ pi²) |
| 6 | 2¹⁴/(3³⁴ pi³) |
| 7 | 2¹⁸ 5²/(3⁴⁵ pi³) |

The listed r<=5 agree exactly with the journal table p.12. At r=7 the coefficient contains 5², so it cannot be written as 2^a 3^b pi^c with rational exponents a,b,c. Indeed raise a hypothetical equality to a common denominator of exponents; transcendence of pi forces its exponent to be zero after cancellation, and unique factorization of integers then forbids the factor 5. The same applies to integer exponents. The source's informal restriction, if interpreted with unrestricted real exponents, has no content; the mathematically meaningful rational/integer-power version fails. The exact asymptotic scaling itself is confirmed for all fixed r, with the corrected constant formula.

## 6. Reproduction, checks and review

Run python3 sims/hardinian_agent28.py from the problem folder. It compares (1) with a wholly independent row-by-row enumeration for 134 cases n<=8, k<=n, r<=3; checks the diagonal Gram identity and the all-defect characteristic-polynomial identity for small n; and checks the seven source column polynomials at three consecutive points after the proven threshold. Numerical large-n diagnostics from the exact determinant polynomial (integer matrix powers) at n=20,50,100,200 and r=1,...,7 support the asymptotics; e.g. n=200 ratios to the leading asymptotic are 1.00000000, 1.00769689, 1.02931998, 1.07210763, 1.14547962, 1.26301251, 1.44586135 respectively. Slow convergence at larger r is expected from the fixed-r asymptotic, and the proof is not based on these checks.

The original 2024 paper already proves r=2 recurrence and fixed-r diagonal D-finiteness. Here the new claims are the rectangular bivariate D-finiteness theorem, all-r eventual-polynomial theorem (and r=2 listed polynomials), exact all-r diagonal asymptotics (with the corrected prime-factor restriction), and real-rooted determinant generating polynomial. Treat them as one conservative dossier until Director adjudication; no promotion or verified-count increment without independent nonauthor reviews and external priority clearance.
