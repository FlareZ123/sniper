# Adjacent positive rows with one exterior zero run; two-sided square kernel

Agent 129, 2026-12-15. Author-level auxiliary theorems, independent review pending. This extends the cross-label conductor results in [arbitrary endpoint conductor](arbitrary-endpoint-conductor-agent129.md); it does not prove the unscaled integer shift conjecture for all ribbons or change the original-problem count.

## 1. Adjacent positives with an exterior run

For every A,C>=1 and L>=0, the row profile (0^L,A,C), or its reversal, has strictly positive ordinary cross-label coefficients at infinity and nonnegative ones at every B>=4q(q+1), q=L+1. As before, Q(x,y) is n! times the cross-label polynomial at infinity, n=A+C+L+2; its conductor transform is c^q Q(x,z/c), c=1-z/B. Write R_d(x)=(x+1)...(x+d), E_k(y)=(y)^{overline k}, V_j(y)=(1+y)^{overline j}. All empty products are 1.

For d>=1,i>=0 define the shifted one-exterior quotient
\[
 P_{d,i,L}(y)=(d+i+L+1)![t^L](1-t)^{-y}
 \sum_{\ell\ge0}\frac{(i+1-y)^{\overline\ell}t^\ell}{(d+i+\ell+1)!}.
\]
It satisfies
\[
 P_{d,i,0}=1,\qquad P_{d,i,j+1}=(i+j+1)P_{d,i,j}
 +\binom{d+i+j+1}{d+i}\,yV_j(y).
\]
Indeed, if H is the inner series and n0=d+i+1, the coefficient recurrence yields
(1-t)H'=(i+1-y)H-n0(H-H(0))/t.
Multiply by (1-t)^(-y), differentiate the product, and compare coefficients; (y)^{overline{j+1}}=yV_j gives the displayed recurrence after factorial normalization. Consequently
\[
 P_{d,i,L}=\sum_{k=0}^L a_{d,i,L,k}E_k,\quad
 a_{d,i,L,k}=\frac{(i+L)!}{(i+k)!}\binom{d+i+k}{k}.
\]
For k>=1, a_{k-1}/a_k=k(i+k)/(d+i+k)<=k.

Set h=binom(A+C,A), K=binom(n,C+1), P=P_{A,0,L}, M=P_{A+C,1,L}. The signed interval partition formula gives
\[
 Q=R_A R_C\, y K P+R_{A+C}(1-y)M.
\]
If the two positive rows are split, the last interval contains C alone, giving the factor yK; the zero-prefix intervals are summed by P. If merged, the interval includes both A,C and an arbitrary zero suffix; its rising vertical factor is (1-y)(2-y)^{overline ell}, giving M. Reversal leaves the partition sum unchanged. Every horizontal coefficient ratio lambda=[x^j]R_{A+C}/[x^j](R_A R_C) belongs to [1,h], by the termwise product comparison from the endpoint theorem. It suffices to treat
\[
 F=\lambda M+yD,\qquad D=KP-\lambda M.
\]
Let a_k,b_k be the Newton weights of P,M. Their ratio is
\[
 r_k=\frac{b_k}{a_k}=\frac{L+1}{k+1}
 \frac{\binom{A+C+k+1}{k}}{\binom{A+k}{k}}.
\]
The ratio r_{k+1}/r_k equals (k+1)(A+C+k+2)/((k+2)(A+k+1)); it is >=1 exactly when C(k+1)>=A. Hence the maximum occurs at an endpoint. At k=0, r_0=L+1 and K>=h(L+2), by choosing C elements from A+C and one from L+2. At k=L,
\[
 \frac K{hr_L}=
 \frac{(A+C+L+2)(A+C+1)}{(C+1)(A+L+1)}
 =\left(1+\frac A{C+1}\right)\left(1+\frac{C+1}{A+L+1}\right)
 \ge1+\frac1{L+2}.
\]
For the last inequality, if A<=L+1 the second fraction is >=1/(L+2); otherwise the product of the two fractions is A/(A+L+1)>=1/2. Thus for all k, K a_k >= (1+1/(L+2)) h b_k. The Newton weights d_k of D satisfy d_k>=Ka_k/(L+3)>0 and d_k>=lambda b_k/(L+2). This proves strict ordinary positivity of F in all degrees 0,...,L+1.

### Newton sandwich lemma

Suppose a_0,...,a_L>0, a_{j-1}<=j a_j and epsilon a_j<=u_j<=a_j for 0<epsilon<=1. For B>L with B-(L-1)>=L/epsilon, the transform
\[
 H_j=c^j\sum_{k\le j}u_kE_k(z/c),\qquad
 W_j=\prod_{i=1}^j(i+(1-i/B)z)
\]
satisfies 0<=H_j<=a_j W_j/(1-j/B) coefficientwise for 0<=j<=L. At j=0 this is immediate. The exact update is
\[
 H_j=H_{j-1}+z(u_jW_{j-1}-H_{j-1}/B).
\]
The parenthesis is nonnegative by H_{j-1}/B<=a_{j-1}W_{j-1}/(B-j+1)<=epsilon a_j W_{j-1}. Dropping the negative term and using the upper induction bound,
\[
 H_j\le a_j (j/(1-(j-1)/B)+z)W_{j-1}
 \le a_j W_j/(1-j/B).
\]
The lemma also covers L=0 (no updates).

Use it on M with epsilon=1. Use it on D-lambda M/B with reference weights Ka_k and epsilon=1/(2(L+3)): because B>=2(L+2), its weights are >=d_k/2 and <=Ka_k. The required budget B>=L-1+2L(L+3), B>L is implied by 4(L+1)(L+2). Finally
\[
 c^{L+1}F(z/c)=\lambda M^B+z(D^B-\lambda M^B/B)
\]
with superscript B denoting degree-L transform. Both terms are nonnegative by the lemma. This is a uniform theorem, not an extrapolation from finite profiles.

## 2. Two-sided simplex kernel: a Krawtchouk-square identity

Let alpha,beta>=0, alpha+beta<=1, and real k>=1. The formal series
\[
 \mathcal F_k(u,w;y)=(1-u)^{-y}(1-w)^{-y}
 (1-\alpha u-\beta w)^{y-k}
\]
has every coefficient in the ordinary u,w,y monomial basis nonnegative. This generalizes the kernel behind one-positive-row quotients to shifted merged blocks.

First take alpha+beta=1 and alpha beta>0. Put A0=alpha u+beta w, D=beta u+alpha w, E=alpha beta(u-w)^2, M=D-uw=D(1-A0)+E. Then
\[
 \mathcal F_1=\frac1{1-A0}\left(1-\frac M{1-A0}\right)^{-y}
 =\sum_{j\ge0}\frac{E_j(y)}{j!}\frac{M^j}{(1-A0)^{j+1}}.
\]
Although M has a negative term, each coefficient of its normalized power is a square. Let N=l+r>=j, and
\[
 K_j(l,r)=[t^j](1+\beta t)^l(1-\alpha t)^r.
\]
The exact identity is
\[
 [u^l w^r]\frac{M^j}{(1-A0)^{j+1}}
 =\frac{\binom Nl\alpha^l\beta^r}{\binom Nj(\alpha\beta)^j}K_j(l,r)^2.
\]
Coefficients with N<j are zero. To prove the identity, form the homogeneous degree-N sum of the RHS over l+r=N. The binomial theorem gives
\[
 \frac{[s^jt^j](A0+\alpha\beta(u-w)(s+t)+\alpha\beta D st)^N}
 {\binom Nj(\alpha\beta)^j}.
\]
Selecting j-h mixed st factors, h pure s and h pure t factors gives exactly
\[
 \sum_{h=0}^{\min(j,N-j)}
 \binom jh\binom{N-j}h D^{j-h} E^h A0^{N-j-h}.
\]
This is also the homogeneous degree-N part of
(D(1-A0)+E)^j/(1-A0)^{j+1}, by expanding first in E. This proves the square formula and nonnegativity termwise in the E_j basis, hence in ordinary y. Boundary alpha beta=0 follows by continuity of each finite coefficient. For k>=1, multiply by (1-A0)^{-(k-1)}, a nonnegative series.

If s=alpha+beta is in (0,1), reduce to normalized boundary weights alpha/s,beta/s and variables su,sw, then multiply by
\[
 \left(\frac{1-su}{1-u}\right)^y
 \left(\frac{1-sw}{1-w}\right)^y .
\]
Each factor has nonnegative coefficients by writing it as exp(y sum_{n>=1}(1-s^n)u^n/n) (or w). The s=0 case is immediate. This proves the full simplex theorem.

### Strict positivity of generalized merged quotients

For integers d>=1,i,L,R>=0 define
\[
 P_{d,i,L,R}(y)=(d+i+L+R+1)!
 \sum_{\ell=0}^L\sum_{r=0}^R
 \frac{(i+1-y)^{\overline{\ell+r}} E_{L-\ell}(y) E_{R-r}(y)}
 {(d+i+\ell+r+1)!(L-\ell)!(R-r)!}.
\]
It specializes to the one-sided P when R=0 and to the one-positive quotient when i=0. Every ordinary coefficient through degree L+R is **strictly positive**. Indeed, divide each P by (d+i+L+R+1)! and sum against u^L w^R. The result is the coefficientwise integral
\[
 \frac1{(d+i-1)!}\int_{\alpha,\beta\ge0,\ \alpha+\beta\le1}
 (1-\alpha-\beta)^{d+i-1}\mathcal F_{i+1}(u,w;y)
 \,d\alpha\,d\beta,
\]
by the elementary simplex beta integral for monomials alpha^ell beta^r. Positivity follows from the kernel theorem. On the open simplex, the two rescaling exponentials contribute positive coefficients u^a y^a and w^b y^b for any a<=L,b<=R; the residual u^{L-a}w^{R-b} coefficient at y=0 of the normalized, rescaled kernel is strictly positive, since it is a power of (1-alpha u-beta w)^(-1). For each j in 0..L+R choose a+b=j, giving a strictly positive contribution to [y^j]. The integral is therefore strict.

This gives a rigorous positive reference polynomial for merged positive blocks with both exterior zero runs. It is not by itself a positivity proof for the complete signed sum with two arbitrary interior positive rows. In particular, do not assume the split polynomial dominates the merged polynomial coefficientwise: for A=C=1,L=2,R=5 the split quotient has constant 79200 but the merged quotient times h has constant 80640. Compensation between consecutive degrees is required.

## Replay

Run python3 AdjacentRows129.py and python3 TwoSidedKernel129.py in sims/. They import the earlier independently checked interval DP and elementary polynomial routines from EndpointLengths129.py. Local replay: 604 adjacent profiles, 3252 degrees, both orientations, exact Newton recurrence and sandwich; 4000 exact Krawtchouk-square identities, 1920 simplex kernel coefficients, 3600 strictly positive generalized quotients. The mathematical arguments establish the unbounded statements; the tests are finite exact regression checks, not independent reviews or full formalizations.

Next target: compensation between adjacent y-degrees in profiles (0^L,A,C,0^R), using the positive merged quotient rather than an invalid termwise split domination; then separated interior positives. Uniform conductor for all such profiles and the unscaled integer lift remain open.
