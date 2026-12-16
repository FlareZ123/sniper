# Parity-minimal real reliability roots in every dense Erdős–Rényi model

Agent 41, 2026-12-10. Complete author-level proof candidate extending the uniform-model manuscript; independent nonauthor review and literature priority decision required. Same Brown–McMullin §4 problem, not another counted solution.

## Theorem

Fix any 0<p<1. Let G~G(n,p), m=|E(G)|, N=binom(n,2), d=m-n+1. With probability 1-o(1), G is connected and its all-terminal reliability polynomial in the edge-failure parameter q has exactly d mod 2 real roots other than q=1; if d is odd the unique nontrivial root is simple and in (-1,0). Consequently the existence probability tends to 1/2 for every fixed p. Uniform unlabelled sampling follows for p=1/2 as in the earlier manuscript (asymmetry and asymptotic unlabelled enumeration).

For real u in (-1,1) set F(z,u)=sum_{j>=0} u^{binom(j,2)} z^j/j!. We prove it has a unique smallest-modulus zero -r(u), negative and simple. Put u_0=1-2p, r_0=r(u_0),
\[
 \beta_0=\frac{r_0F(-u_0^2r_0,u_0)}{F_z(-r_0,u_0)}>0,\qquad
 Z_n=\frac{m-pN}{n}.
\]
Conditionally on odd d, write the unique root q=-exp(-t_G). Then
\[
 (m-np\beta_0/2)t_G
 =\log((n-1)!)-n\log r_0+2\beta_0 Z_n-\beta_0^2p(1-p)+o_{\mathbb P}(1). \tag{T}
\]
In particular t_G=(2/p+o_P(1))log(n)/n. At p=1/2, r_0=beta_0=1, agreeing with the earlier uniform-model formula up to o_P(1).

We use the established real-root localization for connected multigraphs, namely all real reliability roots belong to [-1,0) union {1}, quoted in Brown–McMullin §3. The proof treats every q in [-1,0), including nonvanishing at -1 on the high-probability event.

## 1. Deterministic entire function: nearest zero

**Real-root preservation.** If P(z)=sum c_j z^j has only real zeros, then P_s(z)=sum c_j exp(-s j(j-1)/2)z^j has only real zeros for s>=0. First assume distinct real roots x_i(0). For as long as simple real branches exist, differentiating P_s(x_i(s))=0 and using d_s P_s=-(z²/2)P_s'' gives
\[
 x_i'=x_i^2\sum_{j\ne i}1/(x_i-x_j).
\]
Thus the log of the positive ordered Vandermonde product has derivative
\[
 \frac{d}{ds}\log\prod_{i<j}(x_j-x_i)
 =\sum_i x_i^2\left(\sum_{j\ne i}1/(x_i-x_j)\right)^2\ge0.
\]
On each finite s-interval roots remain bounded, by the coefficient bound and nonvanishing leading coefficient. A first loss of reality or simplicity would require collision; its Vandermonde would tend to zero, contradicting monotonicity. Approximate repeated roots by distinct real roots and use continuity of roots to complete preservation.

For 0<a<1, apply preservation with s=-log a to (1+z/M)^M and let M tend to infinity. Its coefficients are bounded by 1/j!, so local uniform convergence after multiplication proves all zeros of F(z,a) real by Hurwitz. For F(z,-a), start instead with the real polynomial
\[
 P_M(z)=((1-i)(1+iz/M)^M+(1+i)(1-iz/M)^M)/2 .
\]
For real z this is a positive modulus factor times cos(M arctan(z/M)-pi/4). The argument sweeps an open interval of length M*pi whose endpoints are not cosine zeros, yielding exactly M distinct real roots; the leading coefficient is nonzero. Its jth coefficient is (-1)^{j(j-1)/2} binom(M,j)/M^j. Preservation followed by the same locally uniform limit gives all zeros of F(z,-a) real. At u=0, F=1+z.

For fixed |u|<1, F has subexponential growth: for any epsilon>0 the large-j terms of its absolute series are bounded by (epsilon |z|)^j/j!, while finitely many others form a polynomial, so log(max_{|z|<=R}|F|)=o(R). If F had no zero, it would admit an entire logarithm h with h(0)=0, h'(0)=1. The positive-real-part coefficient bound applied to log(max|F|)-h on the R-disk gives |h'(0)|<=2 log(max|F|)/R (by Fourier integration of the nonnegative real part on smaller circles), a contradiction. Hence a smallest-modulus zero exists, modulus r>0. All zeros are real. Since F_z(z,u)=F(uz,u), F_z(x,u)>0 on [-r,r]: ux lies strictly inside the zero-free interval and F is positive there. Thus F(r,u)>1, the nearest zero is uniquely -r and simple. In addition F(-u²r,u)>0 and F_z(-r,u)>0.

The series is jointly holomorphic for |u|<1. At u_0 fix radii r_0<R_1<R_2 with exactly one zero in |z|<=R_2. Rouché and the implicit function theorem give a small complex neighborhood of u_0 on which this unique zero is analytic -r(u), with |r(u)| bounded away from 0 and below R_1 by a fixed margin. Let L=floor(n/2), mu(t)=1-p-pe^t, and
\[
 F_0(z,t)=\sum_{j=0}^L\mu(t)^{\binom j2}z^j/j!.
\]
On a fixed complex t-neighborhood of 0, |mu|<=a<1, so F_0 approximates F(z,mu(t)) on |z|<=R_2 to O(exp(-c n²)). For large n Rouché and the simple-root theorem give exactly one zero there, simple analytic -r_n(t), with r_n-r(mu(t))=O(exp(-c' n²)) uniformly on a smaller fixed neighborhood (factor the limiting function and use its lower bound near the zero). Real coefficients and uniqueness give r_n(t)>0 for real t. Factor F_0=(1+z/r_n)g_n(z,t). On the outer circle |z|=R_2, g_n and its inverse are uniformly bounded because the limiting function is nonzero there and r_n remains bounded away from zero and R_2. The maximum principle extends both bounds inside. Also g_n(0,t)=1, and its analytic log normalized at 0 is uniformly bounded on |z|<=R_1 by derivative estimates on the larger disk and radial integration.

Define
\[
 F_2(z,t)=\sum_{j=0}^{L-2}\mu^{\binom j2+2j}z^j/j!,\quad
 h_n=F_2/g_n,\qquad \beta_n(t)=r_n(t)^2h_n(-r_n(t),t).
\]
Since g_n(-r_n)=r_n F_{0,z}(-r_n), beta_n(0)->beta_0; F_2 tends uniformly to F(mu²z,mu). These functions are uniformly bounded, and r_n, 1/r_n, beta_n and their t-derivatives are bounded on a smaller fixed complex neighborhood by Cauchy's estimates. In particular beta_n(t)->beta_0 uniformly for t=o(1).

## 2. Partition expansion and exact centered-edge coefficients

For a partition pi of [n], write k_pi for its block count and C_pi for the potential pairs within blocks. Let I_e denote independent Bernoulli(p) variables on the N potential edges. The exact polynomial identity
\[
 R_G(q)=\sum_\pi(-1)^{k_\pi-1}(k_\pi-1)!\,
         q^{\sum_{e\notin C_\pi}I_e} \tag{1}
\]
follows by expanding each summand as the weight of all edge states with all cross-block edges absent: an edge state with j components has coefficient sum_{k=1}^j S(j,k)(-1)^{k-1}(k-1)!=1_{j=1}, by log(1+(e^z-1))=z.

For complex t define X_e=(-1)^{I_e}e^{t I_e}, Y_e=X_e-mu=-(1+e^t)(I_e-p). Call pi small if all blocks have size<=L. Set
\[
 S_n(t)=\sum_{\pi\ {\rm small}}(-1)^{n-k_\pi}
 \frac{(k_\pi-1)!}{(n-1)!}\prod_{e\in C_\pi}X_e.
\]
Let H_n(t) be the contribution in (1), at q=-e^{-t}, of all remaining partitions, including the one-block term 1. Exactly
\[
 R_G(-e^{-t})=H_n(t)+(-1)^d(n-1)!e^{-tm}S_n(t). \tag{2}
\]
The centered-edge expansion is multilinear: S_n=sum_D a_D prod_{e in D}Y_e, over all edge supports D in the complete potential graph. Distinct D give orthogonal terms in the complex L2 inner product by independence and centering. The squared norm is |a_D|² v_t^{|D|}, with b_t=(1-p)+p e^{2 Re t}, v_t=b_t-|mu|²=E|Y_e|².

For nonempty D, take the graph of D on its nonisolated vertices. Write r for its number of connected components, s_i>=2 their sizes, e_i their edge counts, v=sum s_i, M=n-v. Regard the components as r distinguishable marked atoms. A partition contributes to a_D exactly when it contains each component in a single block. For nonempty J subset of atoms, put s_J=sum s_i, e_J=sum e_i over J and
\[
 F_J(z)=\sum_{j=0}^{L-s_J}\mu^{\binom{s_J+j}2-e_J}z^j/j!,
\]
zero if s_J>L. This weights a block with exactly those atoms and j ordinary vertices, omitting D edges from the mean factors. With u_J=prod_{i in J}u_i, the formal logarithm generating the set partitions is log(F_0+sum_{J nonempty}u_J F_J). Extracting u_1...u_r and z^M gives
\[
 a_D=(-1)^{n-1}\frac{M!}{(n-1)!}[z^M]
 \sum_{\sigma\ {\rm partition\ of}\ [r]}
 (-1)^{k-1}(k-1)!\frac{\prod_{J\in\sigma}F_J(z)}{F_0(z)^k},
 \quad k=|\sigma| . \tag{3}
\]
Indeed the log expansion gives the factorial and sign of total block count; M! labels ordinary vertices. Expanding log(F_0)+log(1+sum u_J F_J/F_0) and grouping disjoint J proves (3) directly. For D empty,
\[
 a_\emptyset=(-1)^{n-1}n[z^n]\log F_0. \tag{4}
\]
These are formal coefficient identities with the cap on every block explicit.

## 3. Global uniform support bound

Work on the complex 2/n-neighborhood of [0,T_n], T_n=(17/(8p))log(n)/n. This lies in the fixed analytic neighborhood above for large n. Constants may depend on fixed p but not on t,n,D. Write R=R_1, u=|mu(t)|<=a<1, E_D=sum_i(binomial(s_i,2)-e_i). On |z|<=R,
\[
 |\prod_{J\in\sigma}F_J(z)/g_n(z,t)^k|\le C^k u^{E_D}.
\]
Indeed binomial(s_J+j,2)-e_J>=sum_{i in J}(binomial(s_i,2)-e_i), and each remaining absolute series is bounded by e^R. No division by mu; use 0^0=1.

For H analytic bounded by B on |z|<=R and |r_n|/R<=theta<1, coefficient convolution with the binomial series gives, for k>=1, M>=0,
\[
 |[z^M]H(z)(1+z/r_n)^{-k}|
 \le B(1-\theta)^{-1}|r_n|^{-M}\binom{M+k-1}{k-1}. \tag{5}
\]
Each binomial in the convolution is at most the last one and the other factors sum geometrically. Multiply by (k-1)! and use (k-1)! binom(M+k-1,k-1)<=n^{k-1}. Also M!/(n-1)!<=(3/n)^{v-1} for large n, since the geometric mean of the largest v-1 integers among 1,...,n-1 is at least ((n-1)!)^{1/(n-1)}>n/3. The number of partitions of r marks into k blocks is <=(r²/2)^{r-k}/(r-k)! by choosing a canonical spanning forest within each block, whose union uniquely encodes the partition. Hence
\[
 \sum_\sigma C^k n^{k-r}\le C^r\exp(r²/(2nC))\le C_1^r,\quad r<=n/2,\ C>=1 .
\]
Combining (3),(5), and the factor |r_n|^n yields
\[
 |r_n^n a_D|\le C_2^v n^{-(v-r)}u^{E_D}
                 \le (C_3/n)^{v-r}u^{E_D}, \tag{6}
\]
since v>=2r. This replaces the small-mean assumption by an exact nearest-zero normalization.

On the complex tube b_t<=exp((9/2)log(n)/n) for large n, because log b_t=2p Re t+O((Re t)²) and 2pT_n=(17/4)log(n)/n. For a fixed collection of component vertex sets, sum squared (6) times v_t^{|D|} over connected supports on those sets. Dropping connectedness in that sum bounds each j-vertex factor by sum_{D' subset of pairs} u^{2(binomial(j,2)-|D'|)}v_t^{|D'|}=b_t^{binomial(j,2)}. Discarding disjointness and marking a bad block, the total squared contribution of supports with some component size>=3 is therefore at most
\[
 \exp\left(\sum_{j=2}^{L}\binom nj(C_3/n)^{2(j-1)}
                         b_t^{\binom j2}\right)
 \sum_{j=3}^{L}\binom nj(C_3/n)^{2(j-1)}b_t^{\binom j2}
 = O(1/n). \tag{7}
\]
Components>L have coefficient zero. To justify the estimate, the j=2 term is O(1); for j>=3 a term is <=C_3^{2(j-1)}n^{2-j}n^{(9/4)j²/n}/j!. If j<=sqrt(n), the extra power <=2^j for large n, yielding O(1/n) total. If sqrt(n)<j<=n/2, use n^{(9/4)j²/n}<=n^{9j/8} and j!>=(j/e)^j>=n^{j/2}e^{-j}, leaving a constant times n^{2-3j/8}(e max(1,C_3²))^j, with superpolynomially small sum. For matchings with r edges, their count <=N^r/r! and (6) bound total squared contribution by C_4^r/r!. In particular r>floor(log n) gives a superpolynomial tail.

## 4. Leading matching coefficients and product approximation

From (4), log F_0=log(1+z/r_n)+log g_n and the analytic bound on log g_n,
\[
 r_n^n a_\emptyset=1+O(n\theta^n). \tag{8}
\]
For a matching D with 1<=r<=K=floor(log n), v=2r, M=n-2r. In (3) the singleton-mark partition k=r contributes h_n(z,t)^r/(1+z/r_n)^r. Replacing the numerator by its value h_n(-r_n,t)^r gives, including all signs and prefactors and the normalization r_n^n, exactly
\[
 (-1)^r\beta_n^r\frac{(n-r-1)!}{(n-1)!}. \tag{9}
\]
Indeed the binomial coefficient of z^M is (-1)^M r_n^{-M} binom(M+r-1,r-1), and (r-1)! M! times the binomial is (n-r-1)!. The total sign is (-1)^{n-1+r-1+M}=(-1)^r. The factorial ratio is n^{-r}(1+O(r²/n)) uniformly for r<=K by taking logs of prod_{i=1}^r (1-i/n)^{-1}.

The numerator difference h_n(z)^r-h_n(-r_n)^r is divisible by 1+z/r_n, with quotient bounded by C^r on |z|<=R via the boundary bound and maximum principle. For r>=2 apply (5) with pole order r-1. The prefactor (r-1)! times the binomial is <=(r-1)n^{r-2}; M!/(n-1)!=n^{-(2r-1)}exp(O(r²/n)), and |r_n|^{2r} is at most a constant to the rth power. Thus the remainder is <=C^r r n^{-r-1}. For r=1 no pole remains; direct Cauchy gives exponentially small error times 1/(n-1). The partitions with k<r contribute <=C^r r² n^{-r-1} by (5), the same sharper factorial ratio, and
\[
 \sum_{\sigma:k<r} C^k n^{k-r}
 \le C^r(\exp(r²/(2nC))-1)=O(C^r r²/n).
\]
Thus
\[
 |r_n^n a_D-(-\beta_n/n)^r|\le C^r r² n^{-r-1}. \tag{10}
\]

Set W_n(t)=r_n(t)^n S_n(t), Q_n(t)=prod_e(1-beta_n(t)Y_e(t)/n). The coefficient of D in Q_n is (-beta_n/n)^{|D|}. Its nonmatching supports have total squared norm O(1/n): mark an adjacent pair of edges, O(n³) choices each of weight O(n^{-4}), and bound the remaining positive sum by (1+C/n²)^N. Large matching supports have the factorial tail C^r/r!. For matchings with r<=K, square (10) and multiply by N^r/r! and v_t^r=O(1)^r; summing gives O(n^{-2}) since sum C^r r^4/r! converges. Finally (8) handles the constant coefficient. By orthogonality and (7), with |x-y|²<=2|x|²+2|y|² on discarded supports,
\[
 \sup_{\operatorname{dist}(t,[0,T_n])\le2/n}
  E|W_n(t)-Q_n(t)|²=O(1/n). \tag{11}
\]

## 5. Uniform positivity and derivative control

D_n=W_n-Q_n is analytic on the fixed small neighborhood. Cover [0,T_n] by O(log n) disks centered on it with spacing <=1/(4n). The subharmonic mean-value inequality on the 2/n disk about a center c bounds the supremum of |D_n|² on the 1/n subdisk by C n² times the integral of |D_n|² on the larger disk: a radius-1/n disk about each point of the smaller disk is contained there. By (11) expectation of this supremum is O(1/n). Summing and applying Markov gives sup |D_n|=o_P(1) over the union of smaller disks. For every real t in [0,T_n], a radius-1/(2n) disk about t lies in this union, so Cauchy gives sup |D_n'|=o_P(n).

On the real interval r_n, beta_n and Y_e are real, and the factors of Q_n are positive for sufficiently large n. Z_n=(m-pN)/n is tight by the variance bound. Uniformly,
\[
 \frac1n\sum_eY_e=-(1+e^t)Z_n,\qquad
 \frac1{n²}\sum_e Y_e²=
 \frac{(1+e^t)²}{n²}\big(p(1-p)N+(1-2p)(m-pN)\big)
 =2p(1-p)+o_P(1).
\]
Taylor expansion of the log product gives
\[
 \log Q_n=2\beta_0 Z_n-\beta_0²p(1-p)+o_P(1) \tag{12}
\]
uniformly, since beta_n(t)->beta_0 and T_n->0. The log derivative is -n^{-1}sum_e (beta_n'Y_e+beta_n Y_e')/(1-beta_nY_e/n). Replacing denominators by 1 costs O(N/n²)=O(1), because each summand numerator is uniformly bounded; the remaining centered sum is uniformly O_P(1) from Y_e=-(1+e^t)(I_e-p). Thus Q_n'=O_P(1) uniformly. Combining with D_n yields
\[
 \sup_{0\le t\le T_n}|W_n(t)-\exp(2\beta_0 Z_n-\beta_0²p(1-p))|
       =o_P(1),\qquad \sup_{0\le t\le T_n}|W_n'(t)|=o_P(n). \tag{13}
\]
The positive comparison factor and reciprocal are tight, so W_n is positive throughout w.h.p. and sup |W_n'/W_n|=o_P(n) (restrict first to |Z_n|<=M, then let M grow).

## 6. Deterministic large-block estimate and root count

By Hoeffding, with probability 1-O(n^{-3}) every nontrivial cut S,S^c satisfies e(S,S^c)>=c|S|(n-|S|), c=p-2 sqrt(log(n)/n)>0 for large n. A cut with smaller shore size s<=n/2 fails with probability <=exp(-2(2 sqrt(log(n)/n))² s(n-s))<=n^{-4s}; sum <=n^s cuts per s. This ensures connectedness. Also m=(p/2+o_P(1))n².

For any partition with largest block n-s, summing cut bounds gives cross count >=c(n²-sum b_i²)/2>=cns/2. Choose such a largest block (ties may overcount) and order remaining blocks to absorb (k-1)!. Their ordered partition count on s vertices is <=s!2^{s-1} via a permutation and separators. Thus
\[
 |R_G(q)-1|\le\tfrac12\sum_{s=1}^{n-1}(2n|q|^{cn/2})^s\le1/2
 \quad\text{for } |q|\le e^{-2\log(4n)/(cn)} . \tag{14}
\]
This covers t>=T_n.

Let t_-=(15/(8p))log(n)/n. Every nontrivial partition in H_n has unique largest block n-s>n/2, and ordered remaining blocks of sizes b_1,...,b_j summing to s<n/2. Their number for a fixed composition is (n)_s/prod b_i! after absorbing j!. Cross-edge count is >=c[s(n-s/2)-sum b_i²/2]. For t in [t_-,T_n], absolute contribution for that composition is at most
\[
 (n e^{-tc(n-s/2)})^s\prod_i e^{tc b_i²/2}/b_i!.
\]
Here tc>=(15/8-o(1))log(n)/n and n-s/2>=3n/4, so the first base <=n^{-1/3} for large n. Since tc<=(17/8)log(n)/n, for 2<=b<=n/2 monotonicity of log x/x on x>=3 gives tc b²/2<=(17/32)b log(2b); with b!>=(b/e)^b this bounds each remaining factor by C^b, also for b=1. Summing 2^{s-1} compositions and then s yields
\[
 H_n(t)=1+O(n^{-1/3}),\qquad H_n'(t)=O(m n^{-1/3}) \tag{15}
\]
uniformly on the middle interval, since the derivative multiplies each nonconstant term by at most m.

For t<=t_-, the absolute normalized large-block sum (divide by (n-1)!e^{-tm}) is monotone termwise nondecreasing in t, each term becoming a fixed nonnegative factorial ratio times e^{t e_inside}. Its value at t_- is at most
\[
 (1+O(n^{-1/3}))e^{t_-m}/(n-1)!=\exp(-(1/16+o_P(1))n\log n)
\]
by the preceding absolute estimate and Stirling. Meanwhile S_n=r_n^{-n}W_n, with r_n positive bounded above/below, and W_n bounded away from zero in probability uniformly by (13). Thus (2) has constant sign (-1)^d throughout [0,t_-] w.h.p.

In the middle interval set A(t)=(n-1)!e^{-tm}r_n(t)^{-n} W_n(t). W.h.p. A>0 and
\[
 A'/A=-m-n r_n'/r_n+W_n'/W_n=-m+O(n)+o_P(n)
\]
uniformly. Hence A decreases strictly, with -A'/A>=m/2 on a high-probability event. For even d, (2) is H_n+A>0. For odd d, it is H_n-A. Any zero lies in the interval where 1/2<=A<=2 by (15); there derivative H_n'-A'>0 by (15) and -A'>=m/4. The endpoint signs are opposite by the lower-interval estimate and (14), giving exactly one simple zero in t and hence q=-exp(-t), whose derivative is positive. For t>=T_n no zero by (14); q=0 has R_G=1, and standard real-root localization excludes further nontrivial real roots.

E[(-1)^m]=(1-2p)^N->0, so P(d odd)->1/2. All high-probability estimates transfer to conditioning on odd d or connectedness. This proves the theorem.

## 7. Root location

At the unique odd-case root, A(t_G)=H_n(t_G)=1+O(n^{-1/3}). Taking logs and using (13),
\[
 mt_G=\log((n-1)!)-n\log r_n(t_G)
       +2\beta_0Z_n-\beta_0²p(1-p)+o_P(1).
\]
Uniform convergence of r_n to r(mu(t)) is exponentially fast, and t_G=O(log(n)/n). Differentiate F(-r(mu(t)),mu(t))=0 using F_z(z,u)=F(uz,u) and F_u(z,u)=(z²/2)F(u²z,u). Since mu'(0)=-p, the derivative of log r(mu(t)) at t=0 is -p beta_0/2. Taylor's theorem with n t_G²=o(1) proves (T). Stirling and m~pn²/2 give the coarse location.

## Scope, provenance and review

J. I. Brown and I. McMullin, "On the real reliability roots of graphs", Discrete Applied Mathematics 388 (2026), 174–180, DOI https://doi.org/10.1016/j.dam.2026.03.037, arXiv:2603.09059, §4, asks whether almost every graph has a nontrivial real root and whether almost every graph has zero or one. This proof supplies respectively no (limit 1/2) and yes (indeed parity-minimal simple count), for both the uniform graph interpretation and every fixed-p G(n,p) interpretation. It does not assert uniformity as p tends to 0 or 1 with n. The distinct real-root density conjecture has an external proof by Omar, arXiv:2604.03530v2 (revised 2026-12-03); no credit claimed for density; full-text priority comparison of that paper pending.

This is analytic, not computational extrapolation. Section 1 proves the needed real-parameter deformed-exponential zero property directly rather than invoking a conjecture about complex parameters. The established real-root localization and elementary standard probability/complex analysis are the only outside mathematical inputs to the labelled model. The uniform unlabelled transfer is in uniform-random-root-count-agent41.md, §7. Independent reviewers should especially check marked-atom identity (3), uniform support bound (6), low matching error (10), and passage from (11) to uniform positivity and derivative. The theorem supersedes the earlier small-mean restriction; the uniform proof remains a separate shorter proof of that special case. Do not mark verified or increment the complete-solution count without required independent reviews and priority clearance.
