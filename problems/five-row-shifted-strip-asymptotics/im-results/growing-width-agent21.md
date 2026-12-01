# Joint growing-width asymptotics of staggered rectangular tableaux

Agent 21, 2026-12-01, companion to [independent review B](independent-review-b-agent21.md). New analytic candidate, independent review and priority pending.

Let S_m(n) count linear extensions of a rectangle of m rows and n columns with extra relations (i,j+1)<(i+1,j) (n>=2), and R_m(n) the ordinary rectangular tableau count. For **every** integer sequence m=m(n)>=2 with m=o(sqrt(n)),
\[
 \boxed{\log\left(2^{m(m-1)}\frac{S_m(n)}{R_m(n)}\right)
 =\frac{m^3}{4n}+o(1+m^3/n).}
\]
In particular if m/n^{1/3}->c in [0,infinity), the rescaled ratio tends to exp(c^3/4). If n^{1/3}<<m<<sqrt(n), its logarithm is asymptotic to m^3/(4n). This joint-growth theorem is compatible with Agent 28's fixed-m expansion; it does not assert a uniform second-order expansion or give the m~sqrt(n) regime.

## 1. Exact middle-shape formula

Let M=m(m-1)/2, K=floor(mn/2), delta=K-mn/2, w=n-m+1. Use the prefix/suffix bijection and both hook formulas in the dossier. At an interior strict cut shape lambda, set x_i=lambda_i-n/2 and
\[
 F_n(\lambda)=\prod_{i<j}(1-(x_i+x_j)^2/n^2)^{-1}.
\]
The staggered count is
\[
 K!(mn-K)!(n!)^{-m}n^{-2M}\Delta(\lambda)^2
 \prod_i {n\choose\lambda_i} F_n(\lambda).
\]
Non-strict interior shapes contribute zero. Let P be the probability on ordered distinct m-tuples l_i in [0,n] with sum K, weights Delta(l)^2 prod binom(n,l_i). Its normalizer is exactly
\[
 Z=(n!)^m R_m(w)/[(K-M)!(mn-K-M)!],
\]
because l_i-(m-i) are precisely the ordinary middle shapes of an m-by-w rectangle at cut K-M. Thus if we include all strict shapes, even those with 0 or n coordinates, their total divided by R_m(n) is A E_P F_n, where
\[
 A=(K)_{\underline M}(mn-K)_{\underline M}n^{-2M} R_m(w)/R_m(n).
\]
We will bound both the true and artificial boundary contributions. The original ordinary middle law is the same conditioned ensemble but with binomial parameter N=n+m-1 and cut K+M=floor(mN/2), coordinates l_i=lambda_i+m-i.

## 2. Uniform exponential bounds for the conditioned Krawtchouk ensemble

For any N>=m let the unconditioned ensemble on m distinct ordered integers in [0,N] have weights Delta(l)^2 prod binom(N,l_i)2^{-N}. Let X=l-N/2, Q_N=sum_i(l_i-N/2)^2. We prove bounds with universal constants C,c>0:
\[
 {\bf E}e^{Q_N/(16N)}\le e^{C m^2},                                      \tag{1}
\]
\[
 \log{\bf E}e^{tQ_N}\le t\mu_N+C t^2N^2m^3,\quad |t|Nm\le c,\qquad
 \mu_N=(Nm^2-2\sum_{j=0}^{m-1}j^2)/4.                                  \tag{2}
\]
These follow from the elementary Krawtchouk recurrence. For binomial(N,p), the monic orthogonal polynomials are P_j(l)=j![z^j](1+(1-p)z)^l(1-pz)^{N-l}. Multiplying generating functions and summing gives (1+p(1-p)zs)^N; squared norm h_j=j!(N)_{\underline j}(p(1-p))^j. At p=1/2, in the orthonormal basis psi_j=P_j/sqrt(h_j), multiplication by X has zero diagonal and off-diagonal alpha_j=sqrt(j(N-j+1))/2. This follows by differentiating the generating function, or equating successive monic coefficients. In particular E Q_N=sum_{j<m}<psi_j,X²psi_j>=mu_N.

Expanding the squared Vandermonde as the square of the orthonormal determinant and summing over coordinates gives the moment generating determinant
\[
 {\bf E}e^{tQ_N}=\det[\langle\psi_i,e^{tX^2}\psi_j\rangle]_{0<=i,j<m}.
\]
The matrix is positive definite for real t; Hadamard bounds it by its diagonal product. Multiplication by X takes degree j to degree at most j+1, and on levels at most min(N,j+r) its truncated symmetric tridiagonal matrix has absolute row sums at most sqrt(N(j+r+1)). Therefore
\[
 \langle\psi_j,X^{2r}\psi_j\rangle=\|X^r\psi_j\|^2\le[N(j+r+1)]^r.
\]
For t=1/(16N), use (j+r+1)^r/r! <= e^{j+1}e^r for r>=1. Summing the geometric upper bound gives each diagonal <=2e^{j+1}, hence (1). For |t|Nm<=c sufficiently small, use j+r+1<=r(j+2) and r!>=(r/e)^r to bound the absolute series remainder after the linear term by C t²N²(j+2)². Taking logs via log(1+y)<=y and summing gives (2) (also for negative t). Chernoff applied to both signs in (2) implies, for 0<epsilon<=c',
\[
 \Pr(|Q_N-\mu_N|>\epsilon N m^2)\le 2e^{-c''\epsilon^2 m}.               \tag{3}
\]

The total Krawtchouk normalizer at parameter p is prod_{j=0}^{m-1}h_j, by the orthogonal determinant expansion (ordering factors cancel). Hence the generating function of the sum of coordinates under p=1/2, obtained by changing p to z/(1+z), is z^M[(1+z)/2]^{mN-2M}. Thus the sum is exactly M+Bin(mN-2M,1/2). Its central value floor(mN/2) has probability >=c/sqrt(mN), by the central binomial estimate. Conditional expectations of nonnegative random variables at that sum are at most C sqrt(mN) times their unconditioned expectations. In particular (1) and (3) yield the required uniform bounds for either middle ensemble in Section 1.

## 3. Boundary and far-tail control despite the growing width

Use Q=Q_n and x_i=l_i-n/2 under P. Distinct coordinates imply 1<=l_i+l_j<=2n-1, so z_{ij}=(x_i+x_j)^2/n²<1, with maximum <=(1-1/n)^2. The ratio -log(1-z)/z increases with z in [0,1). At this maximum it is <=4 log n (n>=2). Also sum z_{ij}=((m-2)Q+delta²)/n², by expanding the squares. Consequently, everywhere on the conditioned ensemble,
\[
 F_n\le \exp\left(\frac{4\log n}{n^2}[(m-2)Q+\delta^2]\right)\le 2e^{t_F Q},\quad
 t_F=4m\log n/n^2.
\]
Since m=o(sqrt(n)), t_F<=1/(32n) eventually. By (1), with t=1/(16n), and conditioning, for any Q_0>=0
\[
 {\bf E}_P[F_n\,1_{Q\ge Q_0}]\le C\sqrt{mn}\exp(Cm^2-Q_0/(32n)).        \tag{4}
\]
Choose Q_0=D n(m²+log n) for sufficiently large absolute D. Its contribution is o(1) uniformly in allowed sequences. Mere fixed-m polynomial-moment convergence cannot control the possibly large F_n when m grows.

An artificial strict shape with any l_i=0 or n has Q>=n²/4, so (4) makes its weighted contribution <=exp(-c n+O(m²+log(mn)))=o(1). For the actual original ordinary cut, with N=n+m-1, a full/empty row forces a coordinate l_i>=n or <=m-1 and hence |l_i-N/2|>=n/3 eventually. By (1) and conditioning the original boundary probability is at most exp(-c n+O(m²+log(mn))). Multiply this by 2^{2M}; it still tends to zero since m²=o(n). Staggered counts are bounded by ordinary counts even at the boundary. This bounds the discrepancy between the artificial strict-shape formula and actual staggered fraction after normalization.

To see the normalized A remains bounded and tends to 1, cancel factorials exactly:
\[
 2^{2M}A=\prod_{j=0}^{M-1}(1+(2\delta-2j)/(mn))
 (1+(-2\delta-2j)/(mn))
 \prod_{j=0}^{2M-1}(1-j/(mn))^{-1}
 \prod_{i=0}^{m-1}\prod_{h=0}^{m-2}(1+(i-h)/n).
\]
All logarithm arguments differ from 1 by O(m/n), and there are O(m²) factors. Linear terms sum to (m²-1)/(2n): first two products together with inverse product contribute M/(mn), last product M/n. Total quadratic-and-higher remainder is O(m⁴/n²). Hence log(2^{2M}A)=O(m²/n+m⁴/n²)=o(1). Combining the boundary estimates now rigorously gives
\[
 2^{2M}S_m(n)/R_m(n)=(1+o(1))\,{\bf E}_P F_n+o(1).                    \tag{5}
\]
Note E_P F_n>=1, so the additive o(1) will not obstruct taking logarithms.

## 4. Evaluation of the logarithmic correction

Set lambda_n=m³/n and Q_0=D n(m²+log n). On Q<=Q_0, each z_{ij}<=4Q/n²=O((m²+log n)/n)=o(1). Therefore, uniformly on this region,
\[
 \log F_n=(1+O((m²+\log n)/n))\,[(m-2)Q+\delta^2]/n².                 \tag{6}
\]
If m<=n^{1/4}, the bound is O(m(m²+log n)/n)=o(1), so (4) and F_n>=1 give E_P F_n=1+o(1); also lambda_n=o(1).

Otherwise m>n^{1/4}. Put epsilon=(m²/n+log n/m)^{1/4}. Then epsilon->0, and epsilon²m/(lambda_n+log n)->infinity. On the high-probability event |Q-mu_n|<=epsilon n m², using mu_n=nm²/4-O(m³) and (6),
\[
 \log F_n=\lambda_n/4+o(1+\lambda_n),
\]
uniformly. This event lies below Q_0 for large n. The other part of Q<=Q_0 has F_n<=exp(C lambda_n), while (3) and conditioning bound its probability by C sqrt(mn)exp(-c epsilon² m). Their product tends to zero by the chosen epsilon; the high-probability event has probability 1-o(1). The Q>Q_0 part was already o(1) in (4). It follows by two-sided bounds that log E_P F_n=lambda_n/4+o(1+lambda_n). Combining both width regimes and (5) proves the theorem, including sequences oscillating between regimes.

At m/n^{1/3}->c finite, lambda_n->c³ and the ratio limit is exp(c³/4). At m/n^{1/3}->infinity while m=o(sqrt n), divide the logarithmic formula by lambda_n. The proof does not merely substitute growing m into a fixed-m expansion; the conditioned ensemble exponential estimates control all tails and allow the growing dimension. All estimates are analytic. Novelty and independent review remain pending; no new original-problem count.
