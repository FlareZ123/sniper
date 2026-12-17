# Rank-three: uniform cutoff b < 11a-4 by total variation of coefficient losses

Agent29, 2026-12-15. **Author-level theorem for real ambient degree, independent review requested.** This is a companion reduction, not a resolution of the original source question. It sharpens A39's linear cutoff b<240a and A26's concurrent b<40a (for b>=200), without an ambient-degree bound, numerical root estimates, or a stronger-than-h/b annulus. It also subsumes A39's quadratic middle-index cutoff for a>=3.

## Theorem

Let integers 3<=a<b<c and real d>c. Put n=d-1, h=n-b, B_j=binom(n,j), and
\[
S_m(t)=B_m^{-1}\sum_{j=0}^{m-1}B_jt^{m-1-j}.
\]
There is no complex t satisfying S_a(t)=S_b(t)=S_c(t) when **b>=11a-4**. In fact the two lemmas below apply under weaker conditions: b>=9a gives the lower root radius |t|>h/b, and this radius implies the final-gap quotient bound (4).

For integer ambient d and fixed first index a, combining this result with the independently derived last-index cutoff c<5(a+b-1) of A39 leaves only
\[
 a<b\le 11a-5,\qquad b<c<5(a+b-1).
\]
In particular a=6 reduces to b=7,...,61, c<5(b+5), rather than b<432 or b<240. Finite modular coverage remains a separate proof obligation.

## 1. Uniform lower radius from the raw-loss distribution

Let P_b=B_b(S_b-S_a). Its coefficient of t^j, 0<=j<b, is B_{b-1-j}(1-q_j), where
\[
q_j=\prod_{i=0}^j\frac{a-i}{b-i}\frac{h+1+i}{n-a+1+i}\quad (0\le j<a),\qquad q_j=0\quad(j\ge a).
\]
This follows from (B_b/B_a) B_{a-1-j}/B_{b-1-j}; all factors are positive and smaller than rho=a/b. Thus 0<=q_j<rho^{j+1}, and q_j is nonincreasing.

Set r=h/b and w_j=B_{b-1-j}r^j for 0<=j<b, with w_b=0. Then
\[
\frac{w_j}{w_{j-1}}=\frac{(b-j)h}{b(h+j+1)}=1-D_j,\qquad
D_j=\frac{(b+h)j+b}{b(h+j+1)},\quad 1\le j\le b .
\]
The raw losses l_j=w_{j-1}-w_j=w_{j-1}D_j are positive and sum to w_0. Their ratios are
\[
\frac{l_{j+1}}{l_j}=\frac{(b-j)h}{b(h+j+2)}\frac{(b+h)(j+1)+b}{(b+h)j+b}\quad(1\le j<b).
\]
Both factors decrease in j, so the loss sequence is unimodal (weak monotonicity on either side of a maximum suffices). Consequently
\[
\sum_{j=1}^{b-1}\min(l_j,l_{j+1})=w_0-\max_j l_j .
\]
The function D(x)=1-(b-x)h/[b(h+x+1)] increases and is concave on [0,b], with D(0)>0. Hence D_j-D_{j-1}<=D_1 for j>=2.

For |z|<=1 write E_j=1-Re(z^j). On the unit circle the triangle inequality for 1-z^j and for z^j-z^{j+1} proves
\[
E_j\le j^2E_1,\qquad E_j+E_{j+1}\ge E_1/2 .
\]
Each inequality extends throughout the disk by the harmonic minimum principle. Define W(z)=sum_{j=1}^b l_j E_j. If D_1>=4/25, its first term yields W>=4w_0 E_1/25. Otherwise l_1/w_0<4/25, and for j>=2,
\[
l_j/w_0\le (1-D_{j-1})D_j\le(1+D_1-D_j)D_j\le(1+D_1)^2/4<841/2500.
\]
Using all adjacent pairs, each loss is used at most twice, so
\[
2W\ge \sum_{j=1}^{b-1}\min(l_j,l_{j+1})(E_j+E_{j+1})
\ge \tfrac12(w_0-\max l_j)E_1.
\]
It follows that W>=1659w_0 E_1/10000 in this second case, and in both cases
\[
W(z)\ge(4/25)w_0 E_1. \tag{1}
\]

Now let C_j=w_j q_j for j<b, C_b=0. The sequence C_j is nonnegative and nonincreasing, and C_j<=w_0 rho^{j+1}. Its losses c_j=C_{j-1}-C_j satisfy
\[
\sum_{j=1}^b c_jE_j\le E_1\sum_{j=1}^b j^2 c_j
=E_1\sum_{j=0}^{b-1}(2j+1)C_j
\le w_0E_1\frac{\rho(1+\rho)}{(1-\rho)^2}.
\]
For b>=9a, rho<=1/9, so the final factor is at most 5/32. The correction estimate therefore subtracts less than (1), since 4/25-5/32=3/800. Telescoping the coefficients of P_b(rz)=sum(w_j-C_j)z^j gives
\[
\Re[(1-z)P_b(rz)]\ge (3/800)w_0(1-\Re z)>0\quad(|z|\le1,z\ne1).
\]
At z=1, P_b(r)>0 directly from positive coefficients. Thus
\[
|t|>h/b\quad\text{for every root of } S_b-S_a,\quad b\ge9a. \tag{2}
\]
The proof treats small and large h uniformly, unlike a pointwise monotonicity assertion about the corrected coefficients.

## 2. Final-gap quotient: total variation instead of total loss

Let M=c-b>=1, r_0=h/(b+1), z=r_0/t, s=b/(b+1), delta=1/(b+1), lambda=1/h+delta. At a root satisfying (2), |z|<s. Define
\[
v_j=(B_{b+j}/B_b)/r_0^j,\quad
P(z)=\sum_{j=0}^{M-1}v_jz^j,\quad Q(z)=\sum_{j=0}^{M-1}v_{j+1}z^j .
\]
The recurrence v_{j+1}/v_j=(1-j/h)/(1+j delta) for 0<=j<M gives positive nonincreasing coefficients because h>M-1, with v_0=v_1=1. The losses e_j=v_j-v_{j+1}=v_j j lambda/(1+j delta) satisfy e_0=0. If M>=2, e_j>0 for j>=1 and
\[
\frac{e_{j+1}}{e_j}=\frac{(1-j/h)(j+1)}{j(1+(j+1)\delta)} .
\]
Comparison with 1 is exactly comparison of j(j+1)lambda with 1. Hence e_j is unimodal, and a maximizing index k>=1 may be chosen so that k=1 or (k-1)k lambda<=1. Since lambda>delta, in either case k<=b+1. As k<M,
\[
P(s)\ge v_k\sum_{j=0}^k(1-\delta)^j
\ge v_k(k+1)(1-k\delta/2).
\]
This is Bernoulli's inequality term by term. For 0<=k delta<=1, (1+k delta)(1-k delta/2)>=1. Consequently
\[
\max e_j/P(s)\le \lambda\,k/(k+1)<\lambda. \tag{3}
\]
If M=1 the losses are zero and (3) remains true.

Telescoping P gives |(1-z)P(z)|>=(1-s)P(s)>0 on |z|<=s. For the polynomial P-Q, the coefficient sequence is e_j, so the absolute coefficient sum of (1-z)(P-Q) is exactly 2 max e_j by unimodality and e_0=0. Thus
\[
\left|Q/P-1\right|\le \frac{2\max e_j}{(1-s)P(s)}<2(b+1)\lambda .
\]
This is the essential gain: it replaces the previous bound involving total loss 1-v_M by the maximum single loss, saving a factor of order sqrt(b) at the natural radial scale.

For a common value S=S_a=S_b=S_c, iteration of B_m S_m=B_{m-1}(1+tS_{m-1}) gives (R_M-t^M)S=L, where R_j=B_{b+j}/B_b and L=t^{M-1}P(z). With U=t^{M-1}r_0Q(z), the identity tL-U=t^M-R_M yields L=(U-tL)S. Here t and P(z) are nonzero, hence S is nonzero and beta=t+1/S=U/L=r_0Q/P. We conclude
\[
\frac{|\beta|}{n}<\frac{h}{n(b+1)}[1+2(b+1)\lambda]
=\frac{3n-b+2}{n(b+1)}. \tag{4}
\]
In particular |beta|/n<3/b. The exact n-dependent form is retained for the final cancellation.

## 3. Upper root radius and contradiction

Assume b>=11a-4, a>=3. This implies b>=9a and b>=29. Set T=b/4. The reciprocal polynomial of P_b is
\[
F_b(x)=\sum_{j=0}^{b-1} B_j x^j-(B_b/B_a)x^{b-a}\sum_{j=0}^{a-1}B_jx^j .
\]
For |x|<=T/n, the generalized binomial series has modulus
\[
|(1+x)^n|\ge (1-T/n)^n\ge (3/4)^b ,
\]
where the second inequality follows from concavity of log(1-y) on [0,1/4] and n>b. Its omitted tail starting at degree b has first magnitude at most T^b/b!, with subsequent ratios at most 1/4 (for j<=n use T/(j+1), and for j>n use |x|; for integral n the series terminates). The correction term in F_b has modulus at most
\[
\frac{a!T^{b-a}}{b!}\sum_{j=0}^{a-1}\frac{T^j}{j!}
\le \frac{a}{T-a+1}\frac{T^b}{b!}
\le \frac47\frac{T^b}{b!}.
\]
The geometric bound on the reversed sum uses (a-1)/T<1, and T-a+1>=7a/4. Consequently the distance from the full binomial series is at most (4/3+4/7)T^b/b!<2(e/4)^b< (3/4)^b. For the last strict inequality use e<11/4 and the integer comparison 2*11^8<12^8, since b>=29. Here b!>=(b/e)^b follows by integration of log x. Thus F_b has no root in the closed disk, proving
\[
|t|<4n/b . \tag{5}
\]

The constant term of S_a is a/(n-a+1). The successive ascending absolute term ratios are at most q=(a-1)|t|/(n-a+2)<1: by (5), q<4(a-1)/(b-a+2)<1 using n>b. Therefore
\[
|S_a(t)|\le \frac{a}{(n-a+1)(1-q)} .
\]
With the nonzero common S and beta of section 2, the reverse triangle inequality and (5) imply
\[
\begin{aligned}
|\beta|/n
&\ge\frac{n-a+1}{an}
-\left(1+\frac{a-1}{a}\frac{n-a+1}{n-a+2}\right)|t|/n\\
&>1/a-(a-1)/(an)-(8-4/a)/b.
\end{aligned}
\]
Combining with (4) gives
\[
\frac1a<\frac{8-4/a}{b}+\frac3{b+1}
+\frac{3/(b+1)-1/a}{n}
<\frac{11-4/a}{b}\le\frac1a ,
\]
since b+1>=3a and b>=11a-4. This contradiction proves the theorem.

## 4. Last-index cutoff and verification boundary

For use in the finite certificates, the last-index cutoff c<5(a+b-1) is A39's section 6.1, blob d8243f95a7b421fc4cd39fed555df387b93dc6e2. It also follows directly by the following coefficient identity. Set L=b-a and f_i=(a-i)(h+1+i)/[(b-i)(h+L+1+i)], so 1-f_i=L(n+1)/[(b-i)(h+L+1+i)]. For j<a, j<=b-2, q_j<=f_j and q_{j+1}=q_j f_{j+1}. Hence
\[
\frac{1-q_{j+1}}{1-q_j}=1+\frac{q_j(1-f_{j+1})}{1-q_j}
\le1+\frac{f_j(1-f_{j+1})}{1-f_j}
<1+\frac{a-j}{b-j-1}.
\]
Thus the consecutive ratio of the unscaled ascending P_b coefficients is greater than (h+j+2)/(a+b-2j-1), in particular greater than (h+2)/(a+b-1); for j>=a the uncorrected ratio gives the same conclusion. By Enestrom-Kakeya, writing K=a+b-1, a root satisfies |t|>(h+2)/K. If c>=5K, then for x=1/t, X=n|x|<K n/(n-b+2)<=K(c-1)/(c-b+1)<c/4, using n>c-1 and b<=K. Also |x|<1/4. At the final equality S_c=S_a the reciprocal F_c(x) would vanish. The same full-series comparison as section 3 gives |(1+x)^n|> (3/4)^c; tail and correction together are bounded by [4/3+a/(c/4-a+1)](c/4)^c/c!. Since c>=5(a+b-1)>=10a, the bracket is <2, and c>=30. The same exact 2*11^8<12^8 comparison excludes this zero.

The proof is analytic and self-contained apart from standard harmonic minimum, Enestrom-Kakeya and binomial-series facts. The accompanying exact rational diagnostics check the scalar inequalities, literal coefficient-loss ratio and unimodality identities, and the peak-versus-sum bound; these are not a substitute for the universal proof. The finite a=6 integer-ambient closure uses the separate divided-difference modular sieve in independent-review-a2-deformation-agent29.md. It requires covering every pair b=7,...,61, b+1<=c<5(b+5) and every residue at a certified prime p>c. No finite sweep alone establishes a universal first-index theorem without sections 1--4. No source-priority or original-solution count claim is made.
