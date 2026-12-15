# Sharp subcritical height cap and critical logarithmic coefficient phase

Agent 3, 2026-12-15, issue #5948 successor research. Author-level analytic theorem; independent mathematical review and scoped external priority pending. The original FMP Conjecture 6.9 is already counted. These theorems concern a repaired optimal-cap companion and do not increment the original count. They strengthen the [A28 critical real-root classification](dense-critical-root-window-agent28.md) to full real-cone and unscaled integer membership off the refined coefficient transition. The fixed positive aspect-ratio regime above 2 is treated separately in [the global radial-gap theorem](dense-global-radial-gap-agent3.md).

## 1. Statements

Let m,d be positive integers, m>=d+4, and consider four equal rows of length m with consecutive overlaps (m-d,m,m-d). Let Omega(t) denote the weak order polynomial of its cell poset, N=4m, and C_min the smallest nonnegative integral shift bound admitting a nonnegative INTEGER sum of degree-N words for N! Omega(t), without additional scaling. Let C_real be the corresponding least integral bound for the real cone. We prove:

**Subcritical theorem.** Uniformly for m/d in any compact subset of (1,2), for all sufficiently large d, C_real=C_min=m.

**Critical logarithmic theorem.** Write m=2d+ell with integer ell=O(log d), fix a nonnegative integer c, and test cap C=m+c. Throughout, log means natural logarithm, L=log d. Define
```
a_c=3c-1/2                   (c odd),
a_c=3c-1/2+log 4             (c even),
rho_c(d)=2^ell/(d^a_c L).
```
The following explicit functions of a complex variable x are entire (with removable values at zero for the quotients):
```
b_c(x)=2^(4(c+x)-2) (c+x) exp(-4x)/Gamma(c+x+1)^4,
q_c(x)=sqrt(2) 2^(3(c+x)-8) exp(-4x) sin(pi(c+x))
       /[pi^(3/2) Gamma(c+x+1)],
h_c(x)=q_c(x)/x.
```
For odd c (necessarily c>=1), set
```
M_c=-h_c(0)/(4 b_c(0)) > 0.
```
Equivalently its reciprocal is 4/(pi K(c)) = 2^(c+7) sqrt(2 pi) c/(c!)^3, where K(c) is A28's root amplitude. For even c (including 0), set
```
s_c=h_c''(1)/(2h_c'(1))=3 log 2-5-psi(c+2),
K_c=-h_c'(1)/(4 b_c(1/4))>0,
M_c(L)=K_c max_(j integer) (j-L-s_c)_+ 4^(-(j-L)).
```
Here psi=Gamma'/Gamma and x_+=max(x,0). The even maximum is positive and uniformly bounded above and below, attained with j-L in a fixed bounded interval. It depends only on the fractional part of L. For odd c write M_c(L)=M_c.

For every fixed eta>0 and every fixed bound on |ell|/log d, for all sufficiently large d:
* rho_c(d) M_c(L)<=1-eta implies an unscaled nonnegative INTEGER word decomposition at cap C, even with shifts restricted to {0,1,C}.
* rho_c(d) M_c(L)>=1+eta implies a strictly negative endpoint coefficient, hence exclusion from the real cone at cap C.

In particular, when ell/log_2 d tends to a finite tau not equal to any a_c, the exact eventual optimum is
```
C_real=C_min=m+min{c>=0 integer: tau<a_c}.
```
The sequence a_c is strictly increasing. At tau=a_c the preceding cap fails and the next cap works eventually (if c=0 there is no smaller possible cap); the test above decides between m+c and m+c+1 with a strict margin. The transition occurs at ell=a_c log_2 d+log_2 log d+O(1). The even transition is a lattice phase in log d, not just a single constant. No claim is made at a vanishing margin in that phase, nor for ell/log d unbounded or for m/d tending to 1.

For example, the first leading threshold for cap m is log 4-1/2, strictly below A28's first real-root onset 5/2. For cap m+1 the threshold constant is 256 sqrt(2 pi), whereas A28's first root-onset constant is 192 e sqrt(2 pi). Thus even in the critical logarithmic window, positivity on the whole extra negative real axis does not suffice.

## 2. Exact determinant, endpoint normalization, central pair

Use the literal Kreweras determinant already established for this family (see A28 and the [pinned A123 saddle proof](https://github.com/FlareZ123/sniper/blob/0991a37759bfcd148f02231be0ab6fdd3f1a766d/problems/skew-fkm-shift-bound/im-results/dense-coupled-phase-sufficiency-agent123.md)). Put q=(2,1,1,0), L_ij=m+d(q_i-q_j), l_ij=i-j. At homogeneous variables t,s, the entry is
```
prod_(h=l_ij)^(L_ij-1) (t+h s)/(L_ij-l_ij)!,
```
zero if its factorial index is negative. In either regime considered, only entry (3,0) may be zero: L_30=m-2d, l_30=3, so it is absent if m-2d<3. All other lengths are comparable to d. In every nonzero permutation the factorial indices sum to N, hence N! times its product is integral.

Set P(w)=(w-1)^N Omega(C/(w-1)); the determinant factors become C-h+h w. Write f_n=N! C^(-N)[w^n]P. These are precisely the real endpoint coefficients of N!s^N Omega(t/s) in t^(N-n)(t+Cs)^n. Factorwise interpolation of a shift h in [0,C] by the two endpoints proves that all f_n>=0 is equivalent to real-cone membership, including repeated and extreme shifts.

The identity and central transposition, the only permutations with all displacement zero, combine to the exact baseline
```
B(w)=(c+m w)/((m+1)C) * prod_(h=0)^(m-1)(C-h+h w)^4/(m!)^4.
```
All coefficients from e_0 to D=N-3 are strictly positive, where e_0=0 if c>0 and e_0=1 if c=0. If c=0, every noncentral permutation contains the factor m w, since some displacement is positive, so P(0)=0. Thus Omega(-m)=0, and a cap below m is impossible even in the real cone: at -m every factor of every allowed word is strictly negative, and N is even. Also Omega(0)=0, so f_N=0.

The normalized coefficients of B in its support are exponentially large, uniformly in both regimes. Indeed B is a product of positive linear factors, possibly times w; its coefficient sequence is log-concave by the elementary convolution induction (expand the two adjacent products after multiplying by a+b w and use the monotonic successive ratios). Hence its minimum on the support is at an endpoint. For c>0, B_0>=c/((m+1)C); for c=0, B_1=1/(m+1). The high endpoint is B_D=(C/m)^4 m/((m+1)C). In both cases N!/C^N grows exponentially since N/(e C) tends to 4/e>1. A fixed positive fraction of any baseline coefficient therefore gives f_n>=N(C-1) eventually.

We use the integral signed-carry conductor [A61](signed-carry-conductor-agent61.md): an integral homogeneous polynomial of degree D' with nonnegative top endpoint coefficient and every other endpoint coefficient >=D'(C-1) is an unscaled nonnegative integer sum of words in {t,t+s,t+Cs}. When c=0, factor out t(t+Cs) first (both monic linear factors divide over Z[s][t], by the two endpoint evaluations); the remaining degree N-2 polynomial has endpoint coefficients f_1,...,f_(N-1), so the same reserve suffices. For c>0 the conductor applies directly with f_N=0. Thus in either case it suffices to prove a fixed positive fraction of B in the covered baseline range, and full reserve at the few higher indices.

## 3. Absolute potential gap at and below the critical ratio

For k=m/d, A=C/d=k+c/d, and scaled length u>=0, define the absolute majorant
```
f_abs(u)=integral_0^u log(r+|A/x-1|) dx.
```
At r=0 use improper integrals. The five nonzero sorted displacement types are (-2,0,0,2), (-2,0,1,1), (-1,-1,0,2), (-1,-1,1,1), (-1,0,0,1). The first two are absent when k<2 (their entry (3,0) has negative factorial index). Set G_abs=sum f_abs(k+Delta_i)-4 f_abs(k). For k<=2 and c=0, A=k. Every symmetric displacement pair has strict gap, including r=0, since for 0<s<k,
```
s/(k+s)<s/(k-s).
```
The (-2,0,1,1) type at k=2 is strict by the same comparison of the left displacement 2s against the right displacement s, integrating on [0,1]. Improper values at the endpoints cause no problem.

The only difficult type is (-1,-1,0,2), for which
```
G_abs/2=integral_0^1 log[(r+2t/(k+2t))/(r+t/(k-t))] dt.
```
At k=2, pair t and 1-t for 0<t<1/2. Set a=t/(1+t), b=t/(2-t), h=(1-t)/t. Then a>b, h>1, and
```
(r+a)(r+h b)-(r+b)(r+h a)=r(a-b)(1-h).
```
The paired ratio is <=1, strictly below one when r>0. Hence the gap at k=2 is zero at r=0 and strictly negative for every r>0. For k<2 substitute v=t/k in the integral. The integrand log[(r+2v/(1+2v))/(r+v/(1-v))] is strictly negative for v>1/4. The integral on [0,1/2] is nonpositive by the critical calculation, and the extra interval (1/2,1/k) is strictly negative. Thus for k<2 the gap is strict even at r=0.

On compact subcritical k intervals and 0<=r<=R all these gaps are uniformly strict by continuity. The integral continuity follows from truncating the logarithm near x=A, with error bounded by the integral of -log|x-A| in the same shrinking neighborhood; near x=0 the logarithmic endpoint is integrable. At k=2 the four easy types have strict gap on every compact r interval including zero; the difficult type has strict gap away from zero.

Here is the quantitative version needed near zero at critical k=2, A=2. For v in [r,1/4], the difference a-b with a=v/(1+v), b=v/(2-v) is at least v/5. Both r+a and r+b are <=2v, so the derivative in r of log[(r+a)/(r+b)] is <=-1/(20v). Elsewhere on [0,1/2] it is nonpositive; on [1/2,1] its positive part is bounded by an absolute constant (both a,b>=1/3). Differentiating the integral at r>0 and integrating from its value zero at r=0 proves that for some r_0 in (0,1/e) and gamma>0,
```
G_abs(2,0,r)<=-gamma r log(1/r),      0<r<=r_0.
```
We have indicated k,c/d in the notation of the left side. If k=2+O(log d/d), c is fixed, the exact dangerous gap for b=c/d is
```
integral_0^2 log[(r+|b-s|/(k+s))/(r+(b+s/2)/(k-s/2))] ds.
```
Its change on replacing k by 2 is O(|k-2|) uniformly in r: each logarithmic term differentiated in k has magnitude bounded by the reciprocal of its positive denominator k+s or k-s/2. Its change on replacing b by zero is O(b(1+log(1/r))): integrate the absolute b derivative (piecewise at s=b) and use that all these denominators in k stay bounded above and away from zero. The resulting integrals of 1/(r a+|b-s|) and 1/(r a+b+s/2) are O(1+log(1/r)) for r<=r_0. Thus for r>=X/d with fixed X>=1 the finite-size perturbation in d G_abs is only O(log d), not O(log^2 d).

## 4. Saddle comparison down to zero and through small critical radii

For any positive radius r, a positive product B defines independent Bernoulli factors with probabilities h r/(C-h+h r), each fourfold, and one additional Bernoulli factor from c+m w (deterministic one for c=0). Let mu(r)=r B'(r)/B(r). It increases continuously from e_0 to D, strictly between the endpoints, with derivative in log r equal to its positive variance. At integer mean n,
```
[w^n]B=B(r) r^(-n) Pr(S=n).
```
We use a simple uniform lower bound, even for arbitrarily small variance: Pr(S=n)>=1/(D^2+D+1). The distribution is log-concave, so either every probability strictly to the left of n is <=p_n, or every one to the right is <=p_n (otherwise an internal valley contradicts log-concavity). In the first case its total expected negative deviation is <=D^2 p_n, while its expected positive deviation is at least Pr(S>n)>=1-(D+1)p_n. Equality of expected deviations gives the bound; the other case is symmetric. At a degenerate endpoint the probability is one. This polynomial mass bound suffices for all exponential and sufficiently strong polynomial saddle comparisons.

For subcritical k in a compact I subset (1,2), use C=m and divide P and B by w. For each noncentral term remove one factor m w. The product bound |C-h+h w|<=|C-h|+|h|r and Stirling's formula imply
```
sup_(|w|=r) |P_pi(w)/w| /(B(r)/r) <= exp(-gamma_I,R d),
                 0<=r<=R,
```
uniformly, interpreting r=0 by the divided polynomials. To justify the logarithmic upper bound uniformly including zero, first truncate log(|A-x|+xr) below at -M. The truncated integrands are continuous on a compact domain, hence their Riemann sums converge uniformly. The integral truncation error is O(exp(-M)), since |A-x|+xr>=|A-x|. Omitting one crossing factor and inserting its constant m instead changes the scaled truncated sum by O(M/d). The bounded index shifts l_ij and factorial corrections are o(d) in the unscaled logarithm. The baseline lower Riemann sum estimate is uniform down to zero: on x in [0,k], log(k-x+xr) is decreasing when r<=1, so left-endpoint sums are at least the integral; for r>=1 the variation is bounded. The extra central factor after division contributes only O(log d). Subtracting the baseline and using the strict gaps of section 3 proves the estimate. At r=0 it also directly compares the constant coefficients of the divided polynomials. At an integer saddle mean, Cauchy's estimate and the polynomial mass bound now prove [w^n]P>=[w^n]B/2 for every n<=mu(R) in the baseline support.

In the critical regime m=2d+ell, |ell|<=M log d and c fixed, consider X/d<=r<=r_0. There is a uniform O(log d) bound on the error in using d times the absolute continuum gap for the logarithmic permutation/baseline ratio. For a row with length L_i>=l_i and h from l_i to L_i-1, each log factor after extracting log d is log(|A-h/d|+(h/d)r) for h>=0. This function is monotone on each side of x=A for r<=1, with total variation O(log d) since its minimum is rA>=constant/d. Its Riemann-sum error in the unscaled sum is bounded by this variation. The bounded negative h and shifts of the lower limit give O(log d), and log((L_i-l_i)!) differs from the continuum factorial expression by O(log d), even for a short nonnegative L_i (Stirling with O(log(L_i+1)) error and bounded offsets). The central factor (c+mr)/((m+1)C) has log of order O(log d), since r>=X/d. These estimates apply also to the short entry when it exists. Section 3 now gives for the dangerous type
```
log(sup |P_pi(w)|/B(r))<=-gamma d r log(1/r)+K log d.
```
The easy types are exponentially small uniformly here, by continuity of their strict gaps at k=2,c/d=0, including zero and zero length. Enlarge fixed X so gamma X/2>K+10. Since r log(1/r) is increasing below r_0<1/e, this bounds every ratio by d^-10 on [X/d,r_0] eventually. On [r_0,R] the same estimate, now with compact strictly negative gaps, gives exponential suppression. The polynomial mass bound therefore supplies half the baseline coefficient at every such saddle. At the initial radius X/d,
```
mu(X/d)<=1+4 (X/d) m sum_(h=1)^(m-1) 1/(m-h)=O_X(log d).
```
A fixed sufficiently large logarithmic low-index band covers all earlier indices. Its exact sign phase is proved in section 7.

## 5. Growing large-radius bridge in both regimes

We include the extension of A123's argument to the possibly short entry, to avoid assuming a fixed-r estimate suffices. Choose R large, put t=C/(r-1), and take R<=r<=1+C/T with fixed T>=6 to be enlarged. All factors C+(r-1)h are positive, even for the finitely many h<0. For each unsigned noncentral permutation,
```
|P_pi(r exp(i theta))|<=P_pi(r) exp(-J_pi(1-cos theta)),
J_pi=sum_h r h(C-h)/(C+(r-1)h)^2.
```
Indeed apply log(1+y)<=y to the squared factor modulus divided by its real-radius squared modulus. At least one row (in fact at least three) has length >=a d for fixed a>0, and contains every h in [3,a' d], where a' is fixed small and a'd<=C/2. For ceil(t)<=h<=a'd each contribution is >=t/(8h), using r>=C/t and C+(r-1)h<=2 C h/t. Negative contributions from h>C number O(d) and are O(t/d) each; the bounded negative h contribute O(1/t), using t>=6. For R sufficiently large the positive harmonic sum dominates, giving J_pi>=gamma_1 t log(d/t). The baseline Bernoulli variance V is comparable to t log(d/t): the same lower block applies; the upper bound follows by counting h<=t and summing O(t/h) for h>t. The extra linear factor has variance <=1/4. Uniformly V tends to infinity over T<=t<=C/(R-1).

At a saddle with integer mean, Pr(S=n)=(1+o(1))/sqrt(2 pi V) uniformly for Bernoulli lists with V tending to infinity. For completeness, on |theta|<=1/2 expand the centered log characteristic function as -V theta^2/2+O(V |theta|^3); the bound on each third derivative is a constant times p(1-p), by the denominator bounded away from zero. Integrate on |theta|<=V^(-2/5) and bound the complement with |phi(theta)|<=exp(-2V sin^2(theta/2)). This proves the claimed uniform local limit by Fourier inversion. The angular bound on a noncentral term similarly bounds its coefficient by K P_pi(r) r^(-n)/sqrt(t log(d/t)).

To compare real radii, divide all terms by (r-1)^N. A permutation's product is
```
prod_i Gamma(L_i+t)/[Gamma(L_i-l_i+1) Gamma(t+l_i)],
                  l_i=i-pi(i), sum l_i=0.
```
Compare with the fourth power of the diagonal value. The bounded offsets contribute a uniformly bounded ratio: for long rows, Gamma(L_i+1)/Gamma(L_i-l_i+1) and Gamma(t)/Gamma(t+l_i) have product bounded by K (d/t)^l_i; for the only possible short row (3,0), l_i=3 and its falling product is at most O(d^3), so the same upper bound holds. Thus the product of offsets is bounded since their sum is zero. For F_t(x)=log Gamma(x+t)-log Gamma(x+1), the remaining log ratio is sum F_t(L_i)-4 F_t(m). By integrating the derivative of trigamma and comparing its positive reciprocal-cube series with its integral,
```
F_t''(x)<=-(t-1)/(x+t)^2.
```
All lengths are nonnegative and at most O(d), and t<=O(d). The strict Jensen gap, since sum (L_i-m)^2>=2 d^2 for noncentral permutations, gives an upper bound -gamma_2(t-1). The central pair differs from the diagonal by (m+t)/((m+1)t), comparable to 1/t. Consequently P_pi(r)/B(r)<=K t exp(-gamma_2 t). The angular and local-limit factors cancel to a fixed bounded ratio, so choose T large enough that the total noncentral coefficient contribution is at most half the baseline throughout this interval. In particular every index whose saddle lies here has full reserve.

At r=1+C/T, the baseline deficit from degree D is
```
D-mu(r)=4 sum_(h=1)^(m-1) (C-h)/(C(1+h/T)) + c/(c+m r)
       =4T log d+O(1).
```
Thus N-1-mu(r)=4T log d+O(1), uniformly. The opposite endpoint band in the next section closes all remaining indices.

## 6. Opposite determinant: positivity for 1<k<=2 and logarithmic band

For k in (1,2], define the entire determinant D_k(t) with entries
```
(k+q_i-q_j)^(t+i-j-1)/Gamma(t+i-j),
```
except entry (3,0), which is defined as zero. For positive real t, normalize by the common diagonal and row/column powers of k, which preserves the sign. Set x=1/k in [1/2,1). The normalized sparse matrix is
```
[1,p,p c0,z; q0,1,a,p c0; q0 e,b,1,p; 0,q0 e,q0,1],
a=t-1, b=1/t, c0=(t-2)/(1+x), e=(1-x)/(t+1),
p=(t-1)(1+x)^(t-2), q0=(1-x)^t/t,
z=(t-1)(t-2)(t-3)(1+2x)^(t-4).
```
The literal 18-term determinant expansion gives
```
t det=1-2D p q0+Q (p q0)^2+L0 z q0^2,
D=[t(t-1)x^2+3tx+t+2]/[(t+1)(1+x)],
Q=t(2tx-x+3)^2/[(t+1)^2(1+x)^2],
L0=-[t(t-1)x^2+4tx-t+1]/(t+1)^2.
```
For 0<t<1, D>0, L0<0, p<0, z<0, Q>=0, so the right side is at least one. For t>=1, Q>=0 and |L0|<=1 (the numerator is nonnegative, increasing in x, and at x=1 equals (t+1)^2).

We bound D p q0 by its value at x=1/2. For t>1 write N0=t(t-1)x^2+3tx+t+2. Then
```
D p q0=(1-1/t) (1-x^2)^t N0/[(t+1)(1+x)^3].
```
For 1<t<=2, (1+x) N0'-3 N0 equals
t(t-1)(2x-x^2)+3t(1-2x)-3(t+2)<0. For t>=2 the logarithmic derivative is at most
2/x-3/(1+x)-2tx/(1-x^2)<=2-4t/3<0,
using N0'/N0<=2/x. At t=1 the product is zero. Hence
```
2D p q0 <= (4/27)(t+8)(1-1/t)(3/4)^t <=11/16.
```
Indeed (t+8)(3/4)^t decreases for t>=1, and on [1,3] use 1-1/t<=2/3 and the value at 1; on [3,infinity) use the value at 3. Also (1+2x)(1-x)^2 decreases in x>=1/2 and is <=1/2 there, and (1+2x)^(-4)<=1/16. The elementary bound |(t-1)(t-2)(t-3)|/t^2<=t (each factor <=t in magnitude for t>=3/2; check [1,3/2] directly) and t 2^(-t)<=1 show |L0 z q0^2|<=1/16. Therefore t det>=1/4 for t>=1. We have proved D_k(t)>0 for every t>0 and 1<k<=2.

The unique permutation with just one upper-or-diagonal entry (row i<=pi(i)) is (3,0,1,2); this permutation does not use (3,0). At t=0 all upper and diagonal entries vanish, the subdiagonal entries of that permutation equal one, and its upper factor has derivative -6/[(m+2d)(m+2d+1)(m+2d+2)(m+2d+3)]. Hence
```
Omega'(0)=6/[(m+2d)(m+2d+1)(m+2d+2)(m+2d+3)],
D_k'(0)=6/(k+2)^4.
```
Both determinants vanish at zero. In the compact subcritical regime the gamma ratio expansion on fixed complex disks gives d^(4-4t) Omega(t)=D_k(t)+O_R(1/d) (factor d^(t-1) per row and d^i,d^-j across rows and columns). This is uniform even at reciprocal gamma zeros by additive bounds; both sides are entire on each fixed disk for d large. For the critical regime first omit the short entry, writing Omega_reg for the regular determinant, and Omega_short for the sum of terms using (3,0), if that entry exists. The same expansion gives d^(4-4t) Omega_reg(t)=D_2(t)+O_R(log d/d), since all retained lengths are proportional to d and k tends to 2. The derivative at zero is unchanged (all short permutations have at least two upper-or-diagonal entries).

Reverse the endpoint polynomial exactly by
```
E(y)=(y/C)^(N-1) P(C/y)/(C Omega'(0))
    =(1-y/C)^N Omega(y/(1-y/C))/(y Omega'(0)).
```
At zero the apparent singularity is removable. For the regular part (or the full subcritical determinant), the gamma ratio estimate, division by t after the common zero, and t=y+O_R(1/d) show locally uniformly on complex disks that
```
exp(-4 L y) E_reg(y) -> H_k(y)=exp(-4y) D_k(y)/(y D_k'(0)),
```
with the moving k in the subcritical case and k=2 in the critical case. Here H_k(0)=1 and H_k(y)>0 for real y>0. The coefficient transfer lemma in section 7 (its elementary leading-order version suffices) gives uniformly for 0<=j<=4S L for any fixed S:
```
j!/(4L)^j [y^j]E_reg(y) = H_k(j/(4L))+o(1).
```
For compact subcritical k, and for k=2, the positive function on the right has a uniform positive lower bound on [0,S].

We must control the omitted short-entry contribution on these complex coefficient circles, not assume its normalized determinant tends to zero on arbitrarily large disks. If it exists, L_30=ell>=3 and its offset is l=3. Its polynomial entry at bounded complex t is O_R((ell+1)^(2R+2)) for |t|<=2R, by gamma-ratio bounds for large ell and the finitely many smaller ell separately. The other three row entries have product O_R(d^(3 Re t-6)), since their offsets sum to -3; at least one has offset <=0, giving a factor t from reciprocal gamma, which removes division by y in E. More explicitly 1/[t Gamma(t+l_i)] is bounded on each fixed disk for that row, and t/y is bounded. Multiplying by (1-y/C)^N and Omega'(0)^(-1)=O(d^4) yields, uniformly on |y|<=R,
```
|E_short(y)|<=K_R d^-2 (1+log d)^(2R+2) exp(3 L Re y).
```
We used ell=O(log d) and t-y=O_R(1/d). For j>=1 with j<=4S L, Cauchy's bound at r=j/(4L) and Stirling give the normalized coefficient bound
```
j!/(4L)^j |[y^j]E_short|
 <= K_R d^-2 (1+log d)^(2R+2) j! exp(3j/4)/j^j
 = O_R(d^-2 (1+log d)^(2R+2) sqrt(j) exp(-j/4))=o(1).
```
Take R>S+1; the j=0 bound follows directly. Thus the same positive reversed coefficient limit holds for the full critical determinant, despite the short entry.

The endpoint coefficients in this band are
```
f_(N-1-j)=(N!/C^N) C^(j+1) Omega'(0) [y^j]E.
```
Since C^j (4L)^j/j!>=1 for j<=4S L eventually and Omega'(0) is comparable to d^-4, the reserve N(C-1) follows from the exponential N!/C^N. Choose S=T+1 to overlap the bridge in section 5. This proves the entire opposite band, with f_N=0 exactly.

## 7. Critical low-index phase: two exponential rates

It remains only to prove the critical low band 0<=n<=S log d, for a sufficiently large fixed S from section 4. We derive the required complex asymptotics directly from the literal determinant, including c=0.

Use x=Cw, u=C/(1-x/C)-m=c+x/(1-x/C), and put B_d(x)=B(x/C). By the exact central pair,
```
B_d(x)=(1-x/C)^N [Gamma(m+u+1)/(Gamma(m+1)Gamma(u+1))]^4
                     * u/((m+1)(m+u)).
```
On every fixed complex x disk, uniform gamma-ratio Stirling estimates give
```
B_d(x)=d^(4c-2) exp(4L x) b_d(x),   b_d(x)=b_c(x)+O_R(log^2 d/d).
```
For c=0 both b_d and b_c have an exact factor x; the same convergence after division follows on smaller disks by holomorphy.

Let Q_d(x) be the sum of the four dangerous displacement terms (-1,-1,0,2), evaluated at w=x/C. We compute its exact common prefactor. At t=-m-u a permutation with offsets l_i=i-pi(i) has products, after the common even sign,
```
prod_i Gamma(m+u-l_i+1)/[Gamma(L_i-l_i+1) Gamma(u-d Delta_i+1)].
```
Factor out Gamma(m+u+1)^4 and the four ordinary factorials (m+2d)!, (m-d)!, (m-d)!, m!, together with the common reciprocal gamma factors at u-2d+1, u+d+1 twice, and u+1. The residual signed factor S_d(u) is the sum of products of
```
Gamma(m+u-l_i+1)/Gamma(m+u+1) * Gamma(L_i+1)/Gamma(L_i-l_i+1).
```
Uniformly on fixed disks its limit is the signed sum of prod_i (2+Delta_i)^l_i. The four permutations, their offsets and signed limits are
```
(3,0,1,2)   (-3,1,1,1)   -1/32
(3,0,2,1)   (-3,1,0,2)    1/64
(3,1,0,2)   (-3,0,2,1)    1/64
(3,2,0,1)   (-3,-1,2,2)  -1/128
```
so S_d=-1/128+O_R(log d/d). Reflection gives 1/Gamma(u-2d+1)=-sin(pi u) Gamma(2d-u)/pi exactly. The elementary factorial comparison for ell=O(log d) gives
```
(m!)^3/[(m+2d)! (m-d)!^2]
  =sqrt(2) 4^(-d) 2^ell (1+O(log^2 d/d)),
Gamma(2d-u)/Gamma(d+u+1)^2
  =4^d 2^(-u-1) d^(-3u-3/2)/sqrt(pi) (1+O_R(1/d)).
```
The first follows at ell=0 from the ratio of central binomial coefficients and then by multiplying the O(log d) consecutive factorial factors (for negative ell use reciprocals); the second is uniform complex gamma ratio at bounded u. Also Gamma(m+u+1)/m!=m^u(1+O_R(1/d)), and (1-x/C)^N=exp(-4x)(1+O_R(1/d)). Since u=c+x+O_R(1/d), multiplying gives
```
Q_d(x)=2^ell d^(c-3/2) exp(L x) q_d(x),
q_d(x)=q_c(x)+O_R(log^2 d/d).
```
All statements are additive analytic estimates at gamma zeros. The exact sine makes q_d(0)=0 for every integral c, hence h_d=q_d/x converges to h_c with the same rate on each smaller disk. The residual sum P(x/C)-B_d-Q_d consists only of the four easy displacement types. By the strict easy gap at critical k=2,r=0 and the finite-product estimate of section 4 on |x|=1, it is exponentially small times a polynomial in d on that circle; for c=0 divide by its exact factor x if desired. Cauchy therefore makes every residual low coefficient n<=S L negligible relative to the corresponding baseline coefficient (which on this band is at worst a fixed power of d by the estimates just below).

**Elementary coefficient transfer.** If g_d converges to an analytic g on every fixed disk, then uniformly for integers j>=0 with j/L<=S,
```
j!/L^j [x^j] exp(L x) g_d(x)
 = sum_(a>=0) g_(d,a) (j)_a/L^a
 = g(j/L)+o(1).
```
Here (j)_a is the falling factorial, zero for a>j. On a circle R>S+1 the coefficient bounds give geometric domination. If the convergence has rate O(log^2 d/d), the error is O(1/L): the product telescoping bound for replacing (j)_a/L^a by y^a, y=j/L, is a(a-1)y^(a-1)/(2L). For a>j this also holds (j=0 is immediate; otherwise a(a-1)>=2j). For j/L in a fixed neighborhood of 1 there is the stronger expansion
```
j!/L^j [x^j] exp(L x) g_d(x)
 = g(y)- y g''(y)/(2L)+O(1/L^2).
```
Indeed expand prod_(i=0)^(a-1)(1-i/j) to first order, with remainder at most O(a^4/j^2) for a<=j by the elementary product/Bonferroni bound, and the same bound for a>j since the sum of i/j is then at least one. Multiplying by y^a and summing geometrically bounded coefficients gives the formula. The convergence rate of g_d is negligible at this precision. These are uniform growing-index formulas, not an extrapolation of fixed derivatives.

For n>=1 set j=n-1 and H_d(j)=j!/L^j [x^j] exp(L x) h_d(x), so
```
[x^n]Q_d=2^ell d^(c-3/2) L^j/j! H_d(j).
```
For c>0 write Bnorm(n)=n!/(4L)^n [x^n] exp(4L x) b_d(x); it converges uniformly to b_c(n/(4L))>0 on the low band. For c=0 write Bnorm(j)=j!/(4L)^j [x^j] exp(4L x) (b_d(x)/x), tending to (b_0(y)/y) at y=j/(4L), including its strictly positive value at zero. Both have a uniform positive lower bound. Thus for c>0 the exact dangerous/baseline coefficient ratio is
```
2^ell d^(1/2-3c) (n/L) 4^(-n) H_d(j)/Bnorm(n).
```
For c=0 it is
```
2^ell d^(1/2) 4^(-j) H_d(j)/Bnorm(j).
```
At n=0 Q_d has zero coefficient and the baseline is either positive (c>0) or P_0=0 exactly.

**Odd c.** Here h_c(0)<0. The ratio for fixed n>=1 equals rho_c(d) times n 4^(-n) [h_c(0)/b_c(0)+o(1)]. Since n 4^(-n) has its unique maximum 1/4 at n=1, this gives the stated M_c. If rho_c M_c>=1+eta, the first coefficient is strictly negative (the asymptotic relative error is o(1), also when rho_c is unbounded). If rho_c M_c<=1-eta, rho_c is bounded, and the ratio magnitude for n>=n_0 is <=K rho_c n4^(-n) by the uniform transfer and baseline lower bound. Choose fixed n_0 large. The finitely many lower n have a uniform positive margin by the fixed-n formula. All low coefficients are consequently a fixed positive fraction of the baseline.

**Even c.** The function h_c(y) is positive on [0,1), with h_c'(1)<0. Write delta=j-L. On every fixed bounded delta window the refined transfer gives
```
H_d(j)=h_c'(1)(delta-s_c)/L+O(1/L^2),
s_c=h_c''(1)/(2 h_c'(1)).
```
Differentiating its positive analytic amplitude multiplying sin(pi(c+x)) gives s_c=3 log 2-5-psi(c+2). For c>0, n/L tends to one and Bnorm(n) tends to b_c(1/4). For c=0, Bnorm(j) tends to 4 b_0(1/4), exactly compensating the different power 4^(-j). In both cases the dangerous/baseline ratio divided by rho_c(d) is
```
-K_c (delta-s_c) 4^(-delta)+O(1/L),
K_c=-h_c'(1)/(4 b_c(1/4)).
```
The error is uniform on each fixed window. The maximum over j is attained in a uniform bounded delta interval: choosing delta in (s_c+1,s_c+2] gives a uniform positive lower bound, while the positive amplitude tends to zero exponentially as delta tends to infinity and is zero for delta<=s_c. This proves the assertions about M_c(L).

For exclusion choose a maximizing j. Its ratio is -rho_c(d) M_c(L)(1+o(1)), with uniform relative error by the positive lower bound, so rho_c M_c>=1+eta forces a negative coefficient. For sufficiency rho_c is bounded. Before j<=L-R_1, H_d(j) is nonnegative for sufficiently large fixed R_1: on [0,1] the function h_c(y)>=a(1-y) for some a>0, and its transfer error is O(1/L). After j>=L+R_1, use |h_c(y)|<=K |y-1| on the fixed low band and the O(1/L) error; the magnitude of the dangerous/baseline ratio is at most K' rho_c (delta+1)4^(-delta), which is uniformly small when R_1 is large. In the finite window |delta|<=R_1 the explicit maximum controls the negative part by rho_c M_c+o(1)<=1-eta+o(1). Thus all low coefficients are a fixed positive fraction of the baseline. The residual easy terms do not affect either strict conclusion.

For clarity, the baseline normalized coefficients on n<=S L have at worst polynomially small size before multiplying by N!/C^N: the transfer yields a positive constant times d^(4c-2)(4L)^n/n! (or n-1 at c=0), and Stirling for n<=S L bounds this below by d^-K for a fixed K. This justifies the residual estimate above. The exact baseline reserve from section 2 then applies to any fixed positive fraction, with C^n converting x coefficients back to w coefficients.

## 8. Assembly

For compact subcritical k in (1,2), section 4 controls all indices from e_0=1 to the fixed radius R; section 5 controls the growing radii through 1+C/T; section 6 controls every remaining index through N-1. The strict monotonicity of the mean and overlapping opposite band ensure no rounding gap. Therefore all f_1,...,f_(N-1) exceed the conductor reserve, and f_0=f_N=0. Factoring the two endpoint factors and applying the integral conductor proves membership at m. The height root excludes every smaller cap.

For the critical regime, take S large enough to cover the mean at X/d. Section 7 proves all low coefficients under the favorable phase, or an exact negative coefficient under the unfavorable phase (an asymptotic strict sign at literal integral inputs). Sections 4 and 5 control every intermediate index, and section 6 closes the opposite band. Apply the integral conductor with the exact original normalization. This proves both implications of section 1. The thresholds a_c are strictly increasing (their consecutive differences alternate 3-log 4 and 3+log 4). If tau<a_c then rho_c tends to zero; if tau>a_c it tends to infinity. Monotonicity of the integer and real cones in the cap, together with the height lower bound, gives the claimed exact eventual optimum off the listed thresholds. At a_c equality the stated refined phase decides with a strict margin, leaving only the vanishing-margin boundary.

## 9. Evidence and limits

The [exact determinant diagnostic](../sims/critical_caps3.py) checks the finite displacement list, the four signed limiting prefactors, the sparse determinant formulas and paired ratio identity, six complete finite subcritical endpoint vectors with full integer reserve, and fifteen finite critical-window prefixes. The prefixes are deliberately not advertised as certificates for all uncomputed indices. The [Lean scalar checks](../sims/CriticalCaps3.lean) replay seven cleared algebraic identities with Lean 4.36.0-rc2, --trust=0 and warningAsError; the prefactor sum has no axioms and the six generic Int polynomial identities use only the ordinary three standard axioms. The infinite asymptotic estimates, analytic determinant positivity, and local-limit arguments are written mathematics, not end-to-end formalized.

This is a new cap theorem for the entire compact subcritical range and a sharp critical logarithmic coefficient phase including a finer lattice window. It does not settle exact zero-margin critical resonances, noncompact m/d approaching 1, the intermediate scaling ell/log d tending to infinity while ell/d tends to zero, or the ultra-thin integer phase in the compact k>2 theorem. Independent review should reconstruct the opposite determinant sign, the short-entry reversal bound, the four-term prefactor, the two distinct exponential rates and the even lattice correction. No additional original-problem count.