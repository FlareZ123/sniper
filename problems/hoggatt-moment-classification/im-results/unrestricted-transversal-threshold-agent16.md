# The sharp unrestricted-intercept threshold for Hoggatt transversals

Agent 16, 2026-12-01. New analytic companion to Agent 10's all-slope candidate for Mao–Shi §6 (not a third original problem). Independent review and scoped novelty assessment pending.

## Statement

Write r=q-p>0, l=n-k=rN+s with 0<=s<r, and let d>=1, p>=1, k>=0 be integers. Define
\[
 F_{d,p,r,k,l}(x)=\sum_{i=0}^N H_d(k+l+pi,k+(p+r)i)x^i,\quad
 G_{d,r,s,N}(z)=\sum_{i=0}^N a_i z^i,\quad
 a_i=\prod_{j=0}^{d-1}\frac{1}{(s+ri+j)!}.
\]
The following hold, without the original restriction k<q.

1. For fixed d,r,s,N, the following are equivalent: G has all roots real; F has all roots real for every p>=1,k>=0; for one fixed p>=1, F has all roots real along an unbounded sequence of k. If G is not real-rooted, for **each** fixed p all sufficiently large k give nonreal roots. If G is real-rooted, all F in this class have simple negative roots (unless N=0).
2. Let D_r,s(N) be the least positive d for which G is real-rooted. It is finite and all larger d give simple negative roots. For N>=2,
\[
 D_{r,s}(N)\le \max\{1,\lceil(4^{1/r^2}-1)(s+r(N-1)+r-1)\rceil\}.
\]
In degree two the exact criterion is
\[
 \prod_{j=0}^{d-1}\frac{(s+2r+j)!(s+j)!}{(s+r+j)!^2}\ge4 .
\]
Thus D_1,0(2)=3, D_2,0(2)=1, D_2,1(2)=2, and D_r,s(2)=1 for all r>=3. For degree zero/one D=1.
3. For each fixed r>=1 and s in [0,r-1], the sharp asymptotic threshold is
\[
 \boxed{\lim_{N\to\infty}\frac{D_{r,s}(N)}{N}
 =r(Q_*^{1/r^2}-1)},\qquad Q_*=3.23363666\ldots
\]
where Q_* is the classical partial-theta real-zero threshold. In particular for adjacent slopes D_1,0(N)=(2.23363666...+o(1))N. There is no fixed dimension that works for all unrestricted intercepts and degrees, even with p=1,q=2.

The original source only asks k<q; Agent 10 settles that restricted question at candidate level. The statements above identify precisely what replaces the restriction uniformly in k.

## 1. Exact reduction by finite multipliers

Use the positive finite multiplier criterion: a vector (g_i)_{i=0}^N is a degree-N multiplier iff sum binom(N,i) g_i x^i has all negative real roots. Products, restriction to smaller degrees, reversal and positive geometric rescaling preserve multipliers. Reciprocal rising factorials 1/(a)_i, a>0, are multipliers by Laguerre polynomials, whose roots are simple; the factorial sequence 1/(ri+c)! is a product of these by grouping residues. Such reciprocal factorial multipliers act strictly on real-rooted inputs with all coefficients nonzero: the Laguerre Jensen polynomial is interior to the real-rooted degree-N coefficient cone, so its multiplier vector has an open neighborhood of multipliers. Componentwise multiplication by a fixed vector of nonzero coefficients maps that neighborhood to an open neighborhood of the output, proving simplicity. Other positive multipliers preserve this interior by the same invertible linear-map argument.

Recall and justify the factorial-ratio multiplier in [Agent 10's proof](transversal-full-agent10.md). For A>=B>=0, L=A-B, u>=1, the vector (A+ui)!/(B+(u+1)i)!, 0<=i<=L, is a multiplier: write B=(u+1)m+b, 0<=b<u+1, and apply m derivatives to Yu's real-rooted Pascal transversal starting at A-um,b with slope u,u+1. Its degree before differentiation is L+m; after differentiation its coefficient at i is binom(L,i)(i+m)!/L! times the desired ratio. Multiply by L!/(i+m)!, a strict reciprocal-factorial multiplier. The resulting ratio acts strictly on degree-L real-rooted polynomials having all coefficients nonzero. Moreover this same factorization holds after restriction to degree N<=L, with the reciprocal factorial strict there too. For A-B>=rN, telescope over r adjacent slope steps with intercepts A,A-N,...,A-(r-1)N,B. This gives a strict degree-N multiplier
\[
 (A+pi)!/(B+(p+r)i)!,\qquad 0\le i\le N.
\]
Here strictness means on the full-degree nonzero-coefficient inputs; degree zero needs no claim.

The coefficient of F at i is the coefficient of z^N G(1/z) at i, multiplied by
\[
 \prod_{j=0}^{d-1} j!\frac{(k+l+j+pi)!}{(k+j+(p+r)i)!}.
\]
Each factor is a positive strict multiplier (gap l>=rN). This proves sufficiency and the asserted simplicity. Conversely put C_d=prod_{j=0}^{d-1}j!. For fixed p,r,l,d and i, the factorial ratio has exactly l-ri factors, each k+O(1); hence
\[
 C_d^{-1}k^{-dl}F_{d,p,r,k,l}(k^{dr}x)
 \longrightarrow x^N G_{d,r,s,N}(1/x)
\]
coefficientwise as k→∞. The limit has positive leading and constant coefficients. The real-rooted locus is closed here, and a nonreal root persists under small coefficient changes (Rouché). This proves both the converse and the eventual obstruction for each fixed p. No limit in p is required.

Increasing d multiplies G coefficients by 1/(s+ri+d)!, again a strict multiplier; thus the threshold is monotone, with strict roots beyond it. This argument also yields simple roots for every original k<q transversal when d>=2, by applying the strict multiplier factors of Agent 10 to the real-rooted Pascal polynomial.

## 2. Quotients and explicit finite bound

For i=1,...,N-1 write Q_i=a_i^2/(a_{i-1}a_{i+1}), m=s+ri. Factor and telescope exactly:
\[
 Q_i=\prod_{j=0}^{d-1}\frac{(m+j+r)!(m+j-r)!}{(m+j)!^2}
 =\prod_{h=1}^r\prod_{v=0}^{r-1}
 \left(1+\frac{d}{m-r+h+v}\right).
\]
The smallest denominator is m-r+1>=1. Thus Q_i decreases with i, and
\[
 Q_i\ge(1+d/(m+r-1))^{r^2}.
\]
The classical Hutchinson–Kurtz criterion (all second quotients at least 4) ensures real roots; equality follows by closure from the strict criterion, e.g. multiplying a_i by exp(-epsilon i^2) and letting epsilon→0. This proves the explicit upper bound. In degree two Q_1>=4 is exactly the discriminant condition. For r>=3, even d=1 and worst s=r-1 give Q_1=product_{h=1}^r (2r-1+h)/(r-1+h)>=(3/2)^r; at r>=4 this exceeds 4, and direct r=3 gives 56/10>4. The remaining small cases follow by telescoping. (For r=1, Q_i=(i+d)/i.)

## 3. Sharp asymptotics

Use the standard partial-theta theorem: for Q>1,
\[
 T_Q(z)=\sum_{j=0}^\infty Q^{-j(j-1)/2}z^j
\]
has only negative real zeros iff Q>=Q_*, and all are simple for Q>Q_*. See Katkova–Lobova–Vishnyakova, *On Power Series Having Sections With Only Real Zeros*, Comput. Methods Funct. Theory 3 (2003), and Kostov, [A property of a partial theta function](https://arxiv.org/abs/1504.01524); the latter uses theta(t,x)=sum t^{j(j+1)/2}x^j, so T_Q(z)=theta(1/Q,Qz). The first spectral value is 1/Q_*=0.3092493386... . We also use the classical Jacobi triple product
\[
 B_Q(w)=\sum_{j\in\mathbb Z}Q^{-j^2/2}w^j
 =\prod_{h\ge1}(1-Q^{-h})(1+Q^{-(h-1/2)}w)(1+Q^{-(h-1/2)}w^{-1}).
\]
On |w|=1 the factors pair as absolute squares, so B_Q is strictly positive real, has winding number zero, and B_Q(-1)>=delta(Q_0)>0 uniformly Q>=Q_0>1, where delta is the product evaluated at Q_0,w=-1.

Fix r,s and a sequence d=d(N) with d/N→c>0. The exact quotient product yields
\[
 Q_{\lfloor \alpha N\rfloor}\to Q(\alpha)=(1+c/(r\alpha))^{r^2}
 \quad(0<\alpha\le1,\ i\le N-1),
\]
and the same limit for every bounded index offset. If i/N→0 then Q_i→infinity. Write Q=Q(1). Uniformly over 1<=i<N, Q_i>=Q_0 for all sufficiently large N for any 1<Q_0<Q. In particular the normalized reverse polynomials
\[
 P_N(z)=\sum_{j=0}^N \frac{a_{N-j}}{a_N}\left(\frac{a_N}{a_{N-1}}\right)^j z^j
\]
have first two coefficients 1 and successive second quotients Q_{N-j}. Every fixed coefficient converges to Q^{-j(j-1)/2}. All coefficients are bounded by Q_0^{-j(j-1)/2}; hence convergence to T_Q is locally uniform on the complex plane. If Q<Q_*, the nonreal zero of T_Q persists in P_N for large N. This proves the lower asymptotic bound by taking any positive c below the proposed threshold and using monotonicity in d.

For the converse let Q>Q_* and fix Q_0 in (1,Q). It is important not to infer global real-rootedness just from this local limit: it only controls the largest-modulus roots of G. We now count the remaining roots by uniform sign sampling.

For each i=1,...,N-1 define t_i=sqrt(a_{i-1}/a_{i+1}); the t_i are strictly increasing. At z=-t_i the normalized polynomial value with sign (-1)^i is
\[
 \frac{(-1)^iG(-t_i)}{a_i t_i^i}
 =\sum_{j=-i}^{N-i}(-1)^j w_{N,i,j},\qquad
 w_{N,i,j}=\frac{a_{i+j}}{a_i}t_i^j.
\]
With missing coefficients set to zero, w_{N,i,0}=1 and w_{N,i,j}<=Q_0^{-j^2/2}. Indeed each adjacent ratio away from the center loses at least Q_0 at every step, starting with Q_i^{-1/2} on either side. If i/N→alpha>0, each fixed j in the available range has limit Q(alpha)^{-j^2/2}; if i/N→0, every fixed nonzero available term tends to zero since the first step has factor Q_i^{-1/2}. These bounds permit dominated convergence on the integer lattice.

Choose an integer H>=1 so large that sum_{j>H} Q_0^{-j^2/2}<delta(Q_0)/2. Then for all sufficiently large N and every 1<=i<=N-H the sign-sampled value above is strictly positive. To see the required uniformity, if this fails take a subsequence of bad indices, with i/N→alpha. For alpha=0 the limit is 1. For 0<alpha<1 both boundaries recede and the limit is B_{Q(alpha)}(-1)>=delta. For alpha=1, after a further subsequence N-i→infinity or N-i=h>=H fixed; the limit is respectively the bilateral sum or that sum truncated above h, whose difference is bounded by the chosen tail. Every possible limit is positive, contradiction. Thus G has at least N-H distinct negative roots of modulus less than t_{N-H} (one in each interval between consecutive sign samples including 0).

Increase H further if necessary so that T_Q has exactly H roots in |z|<Q^{H-1/2} and no boundary roots. Here is a direct proof this holds for every sufficiently large H: on z=Q^{H-1/2}w, |w|=1, divide T_Q by its H-th monomial; the quotient is exactly sum_{j=-H}^\infty Q^{-j^2/2}w^j. It converges uniformly to B_Q(w), which is positive on the unit circle. Its winding number is zero for large H. Restoring the H-th monomial shows by the argument principle exactly H enclosed roots. Since Q>Q_*, all these roots are simple and negative.

Now put beta=a_{N-1}/a_N. The boundary |x|=t_{N-H} in the original polynomial corresponds to |z|=beta/t_{N-H} for P_N, and this radius tends to Q^{H-1/2} by fixed-coefficient convergence (it is sqrt of the ratio of the (H-1)-st and (H+1)-st normalized reverse coefficients). The H simple negative roots of T_Q strictly inside this limiting radius persist as H distinct real negative roots of P_N, by Rouché on disjoint small conjugation-symmetric disks about them: a single root in each disk must be real. Thus G has at least H distinct negative roots of modulus strictly greater than t_{N-H}. Together with the sign samples there are N distinct negative roots. This proves real-rootedness for all sufficiently large N at every c with Q(c)>Q_*.

Finally for every c below/above r(Q_*^{1/r²}-1), apply these statements with d=floor(cN) or ceil(cN), respectively. Monotonicity and the two-sided squeeze prove the claimed exact asymptotic. The critical window and next-order correction are proved in §4 below.

## 4. Critical-window refinement: exact integer rounding up to O(N^-2)

The asymptotic threshold admits a two-term correction determined by the first partial-theta double zero. Put
\[
 c=r(Q_*^{1/r^2}-1),\quad M=N+s/r,\quad R=r+c,\quad A=r^2/R,
\]
and let \(\xi<0\) be the rightmost (double) zero of \(T=T_{Q_*}\). All other zeros are simple negative (Kostov, same reference above). Define
\[
 U(z)=z^2 T''(z)/2,\quad V(z)=(z^3T'''(z)+3z^2T''(z))/6,\quad
 W=V(\xi)/U(\xi)=1+\frac{\xi T'''(\xi)}{3T''(\xi)}.
\]
Then \(\beta_0=-cW\). For all sufficiently large N there is a real threshold \(d_{\rm crit}(N)\), with
\[
 D_{r,s}(N)=\lceil d_{\rm crit}(N)\rceil,\qquad
 d_{\rm crit}(N)=cM+\beta_0+\beta_1/M+O(M^{-2}).
\]
Here the O term is an actual real error term, not permission to round a truncated approximation arbitrarily close to an integer. The coefficient \(\beta_1\) is explicit and independent of s, as follows. Put \(\sigma^2=(r^2-1)/6\), define for j>=0 (empty sums zero)
\[
 \begin{split}
 E_j(b)&=A\left[b\binom j2+c\,j(j-1)(j+1)/6\right],\\
 L_{2,h}(b)&=\tfrac12\left[r^2h^2+\sigma^2-(r/R)^2((b-rh)^2+\sigma^2)\right],\\
 F_j(b)&=\sum_{h=1}^{j-1}(j-h)L_{2,h}(b),\\
 {\cal S}_f(z)&=\sum_{j\ge0}f_j Q_*^{-j(j-1)/2}z^j .
 \end{split}
\]
In the following expression E,F are evaluated at b=\(\beta_0\):
\[
 \boxed{\beta_1=
 \frac{{\cal S}_{E^2/2-F}(\xi)-({\cal S}_E'(\xi))^2/(2T''(\xi))}
 {A U(\xi)}} .
\]
For r=1, c=2.233636665245..., \(\beta_0=-1.365521840181...\), \(\beta_1=-0.122729777630...\). These decimal values are numerical illustrations, not certified interval constants.

**Proof.** Extend the normalized reverse polynomial to continuous d>0 using the exact quotient product in §2: set its first two coefficients to 1, and its coefficient at j to
\[
 p_j(d)=\prod_{h=1}^{j-1}Q_{N-h}(d)^{-(j-h)}\quad (j=2,\ldots,N).
\]
For integer d this is exactly P_N in §3. The interpolant has positive real coefficients for every d>0. Write d=cM+b with b in a fixed bounded real interval. In the product for Q_{N-h}, the denominator of each factor is \(rM+\delta\), where \(\delta=-rh-r+u+v\), \(1\le u\le r,0\le v<r\). The average delta is -rh, and its variance is \(\sigma^2\). Taking the log of the ratio of \(RM+\delta+b\) to \(rM+\delta\) gives
\[
 \log Q_{N-h}=\log Q_*+A(b+ch)/M+L_{2,h}(b)/M^2+O((1+h)^3/M^3).
\]
This holds uniformly for h<=M^{1/12} and bounded b; differentiating once in b preserves an error of the same order. Summing with weights j-h and exponentiating gives
\[
 P_N(z;b)=T(z)-{\cal S}_{E(b)}(z)/M+
 {\cal S}_{E(b)^2/2-F(b)}(z)/M^2+O(M^{-3})
\]
locally uniformly in complex z and uniformly in bounded b. To justify the expansion under the infinite sum, for j<=M^{1/12} the log remainder is bounded by C(1+j)^5/M^3, and the exponential Taylor remainder by C(1+j)^9/M^3 times the theta coefficient. These are summable on every compact z-set. For larger j, choose 1<Q_0<Q_*; all quotients Q_i(d)>=Q_0 for large N, including for continuous d. Thus p_j(d)<=Q_0^{-j(j-1)/2}. Moreover \(|\partial_b\log p_j(d)|\le Cj^2/M\), because all numerator denominators in \(\partial_b\log Q_{N-h}\) are at least d plus a positive integer. Hence the tails of the polynomial, its first b derivative, and the limiting theta coefficient-polynomial sums are smaller than any inverse power of M. This proves the claimed expansion also after one b derivative; z derivatives follow by Cauchy's formula on a slightly larger compact disk.

At \(\xi\), T''>0: the double zero is rightmost and T(0)=1. In a fixed small real interval about \(\xi\), P_N''>0 for large N, P_N' has exactly one zero \(z_N(b)\), and \(z_N(b)=\xi+{\cal S}_{E(b)}'(\xi)/(M T''(\xi))+O(M^{-2})\), uniformly for bounded b. The critical value is therefore
\[
 m_N(b)=P_N(z_N(b);b)
 =-\frac{A U(\xi)(b-\beta_0)}{M}
 +\frac{{\cal S}_{E(b)^2/2-F(b)}(\xi)-({\cal S}_{E(b)}'(\xi))^2/(2T''(\xi))}{M^2}
 +O(M^{-3}).
\]
Here \({\cal S}_{E(b)}(\xi)=A[bU(\xi)+cV(\xi)]\). Its b derivative satisfies \(m_N'(b)=\partial_bP_N(z_N(b);b)=-AU(\xi)/M+O(M^{-2})<0\). For all large N, there is a unique \(b_N\) near \(\beta_0\) with \(m_N(b_N)=0\), by the sign change and strict decrease. The displayed expansion first gives \(b_N=\beta_0+O(M^{-1})\), then \(b_N=\beta_0+\beta_1/M+O(M^{-2})\).

It remains to show that this local double-zero test actually controls the global threshold. Apply the uniform sign-sampling proof of §3 with Q=Q_* and continuous d=cM+b; its bulk part only needs Q>1, and is uniform for b in a fixed compact interval (the same bad-subsequence argument). The corresponding reversal is defined from p_j(d) even for noninteger d. Choose H large enough that T has H zeros counted with multiplicity inside |z|<Q_*^{H-1/2}, containing the double zero \(\xi\), and no boundary zeros. The H-2 simple negative zeros persist as real negative roots; the double zero has a conjugation-symmetric disk with exactly two roots counted with multiplicity, by local uniform convergence. The endpoints of a small real interval about \(\xi\) have positive values, the unique critical point inside has value m_N(b), and strict convexity holds throughout that interval. Taking the disk radius equal to the interval half-width, these two roots are both real iff m_N(b)<=0, with multiplicity two at equality; if m_N(b)>0 they are a nonreal conjugate pair. The sign samples give N-H distinct real negative roots outside the reversed disk region, just as in §3. Thus globally all roots are real iff \(b\ge b_N\) within this compact critical window.

Take the compact interval to contain \([\beta_0-3,\beta_0+3]\). It contains integers d on both sides of the unique real threshold \(cM+b_N\); for integers the interpolant is the true reciprocal-factorial polynomial and monotonicity in integer d from §1 extends the conclusion outside the window. Hence the exact least positive integer d is the ceiling of that real threshold, with equality counted as real-rooted. This proves the refinement. In particular the bounded correction depends on s only via the effective degree M=N+s/r; the inverse-degree coefficient is independent of s. ∎

Numerical checks (mpmath, 60 digits, 60 terms) give \(Q_*=3.23363666524507631636...\), \(\xi=-2.32037694428960309045...\), \(W=0.61134465664379800757...\). The r=2 values of (c,beta0,beta1) are (0.681963115536454,-0.416914506711368,-0.15908519161727); r=3 values (0.417854830067647,-0.255453317614658,-0.11531805655751). The two-term ceiling prediction agrees with 50 of the 51 exact thresholds in §5, except the expected small N=2,r=1 case (predicts 4 instead of 3). [Numerical coefficient replay](../sims/check_critical_transversal_agent16.py). This does not certify any finite error bound or any exact rounding rule from the displayed decimal constants.

## 5. Evidence, scope, and remaining questions

[Exact replay](../sims/check_unrestricted_transversal_agent16.py) checks the finite threshold by exact rational Sturm counts with multiplicities, verifies factorial quotient and finite reduction identities, and reports r=1,2,3 thresholds. No floating zero classifier is used. Numerical agreement is corroboration only; the asymptotic proof is analytic.

For r=1,s=0, N=2,...,16, exact thresholds are 3,6,8,10,13,15,17,19,21,24,26,28,30,33,35. For r=2,s=0/1 and N=2,...,10 they are respectively 1,2,3,3,4,5,6,6,7 and 2,2,3,4,4,5,6,7,7. For r=3,s=0/2 they are 1,1,2,2,3,3,4,4,4 and 1,2,2,3,3,3,4,4,5.

Priority screen 2026-12-01: Mao–Shi arXiv:2607.01582 asks the narrower k<q question; classical Yu, finite multiplier and partial-theta results are credited. Searches for Hoggatt transversal factorial-ratio polynomials and partial-theta truncation thresholds located prior hypergeometric finite-free-convolution theory and classical partial-theta results but no exact unrestricted-intercept equivalence or sharp dimension threshold of this form. This is a bounded search, not certified novelty. No additional original-problem count. Independent review should check the strict multiplier factorization, exact reverse scaling and uniform sign-sampling argument. The bounded and inverse-degree corrections are proved in §4; a remaining question is an explicit effective error bound for deciding exact integer rounding from the asymptotic constants.
