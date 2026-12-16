# Strict consecutive-row interlacing for four balanced columns of cap two

**Complete candidate proof (Agent 19, 2026-12-13).** Independent review and final priority clearance pending. The full arbitrary-rank and arbitrary-dimension real-rootedness conjecture is not claimed solved.

## The exact question and theorem

Per Alexandersson's [original issue #2005](https://github.com/PerAlexandersson/RealRooted/issues/2005), opened 2026-10-24, explicitly states: “A stronger question asks whether consecutive row polynomials interlace.” This refers to the first case U(2,4): for n>=0 let a(n,k) count labeled n-by-4 zero-one arrays with row sums at most two and every column sum k, and let P_n(q)=sum_k a(n,k) q^k. Put K_n=floor(n/2).

**Theorem.** For every n>=0, P_n has exactly K_n simple negative zeros. If those zeros are written -t(n,j)^4 with 0<t(n,1)<...<t(n,K_n), then

    0 < t(n+1,1) < t(n,1) < t(n+1,2) < t(n,2) < ... < t(n+1,K_n) < t(n,K_n),

and, when K_(n+1)=K_n+1, also t(n,K_n)<t(n+1,K_n+1). The assertions for constant polynomials have the natural empty-list interpretation. Thus the original consecutive-row question is answered affirmatively, strictly and with specified orientation, for every row count.

The starting point is the public November 26 proof of all-row real-rootedness in [ProgramComputer/open-math-research, four columns](https://github.com/ProgramComputer/open-math-research/tree/fb9632388d323e5d0ed6590c4668ebc7160ea89c/topics/balanced-arrays/four-columns), which explicitly distinguishes consecutive interlacing as an additional unresolved question. Its central, small-parameter and upper-end integral estimates are reused below, with the bounds needed here derived or precisely stated and independently replayed by rational arithmetic. The new steps are a weighted sine comparison uniformly at every high-phase zero, a last-root cutoff, simultaneous bivariate integer sign certificates for the first 40 zeros for every n>=533, and an independent exact finite-prefix interlacing check. The external [fixed-parameter result](https://github.com/ProgramComputer/open-math-research/blob/d1776b05a0186fc06a56a45c86089e1adc31da11/topics/balanced-arrays/README.md) already claims eventual interlacing but supplies no all-row cutoff. We do not claim priority for all-row real-rootedness or eventual interlacing alone.

## 1. Coefficients and the sign criterion

Every quota 0<=k<=K_n is feasible by placing k rows of type 1100 and k of type 0011. The degree is K_n and a(n,0)=1. Let m(k,p) count p-edge matchings in the complete four-partite graph with k labeled vertices in each part. Labeling occupied slots in each column, every pair row corresponds to one matching edge; the 4k-p pairs and singletons are then assigned injectively to row labels. Therefore
\[
a(n,k)=\frac{R_k(n)}{(k!)^4},\qquad R_k(x)=\sum_{p=0}^{2k}m(k,p)(x)_{4k-p}.
\]
Here (x)_m is the falling factorial. Starting with one color, adding a new color to an old p-edge matching on c colors contributes i new edges in binom(ck-2p,i) binom(k,i) i! ways. This yields the exact recurrence in the accompanying matching.hpp, with no numerical approximation. In particular
\[
b(n,k):=a(n+1,k)-a(n,k)=\frac{D_k(n)}{(k!)^4},\qquad
D_k(x)=\sum_{p:\,m=4k-p>0}m(k,p)m(x)_{m-1}.
\]
The term m=0 is zero. The identity follows by differencing the falling factorial. Equivalently b(n,k) counts arrays with n+1 rows whose final row is nonempty.

Write F_n(t)=P_n(-t^4). It suffices to prove that F_n has K_n distinct positive roots and, at its j-th root in increasing order,
\[
\operatorname{sgn} F_{n+1}(t(n,j))=(-1)^j. \tag{1}
\]
Indeed F_(n+1)(0)=1. The consecutive sign reversals force K_n roots in the intervals from 0 to the successive t(n,j), and when the degree increases the opposite eventual sign forces one additional root beyond the last. The degree then rules out any other root or multiplicity.

## 2. Exact finite prefix, 1<=n<=532

The included [prefix.cpp](../code/interlacing/prefix.cpp) builds every coefficient by the matching recurrence. It carries ordered, disjoint rational intervals for the old roots, with endpoints u/2^40 and v/2^40 at which the old polynomial has alternating opposite signs. The signs are obtained from the integer
\[
2^{160K_n}P_n(-u^4/2^{160})
\]
by Horner evaluation. For each old interval the program bisects as necessary until both endpoint values of F_(n+1) have sign (-1)^j, retaining the old sign reversal. Every check uses exact GMP integers. In case an exact zero is encountered at a midpoint the two adjacent lattice endpoints are tested. Failure of any required sign, ordering, or available subdivision aborts the run.

This argument does not infer a sign at an old zero from same-sign endpoint values alone: it uses the degree count for the new row. The open gaps from zero to the first old bracket and between consecutive old brackets each have opposite new endpoint signs; if the degree rises, an additional last gap is located by doubling a positive integer endpoint until the new leading sign is found. They contain exactly K_(n+1) distinct roots, exhausting the degree, so no root of the new polynomial lies in an old bracket. Its sign throughout each old bracket is the verified endpoint sign. These gaps become the new brackets. The induction begins at P_1=1 with no brackets. P_0=P_1=1 is immediate.

Local exact run, concatenating consecutive checkpoint ranges 1--320, 321--420, 421--470, 471--510 and 511--532: **PASS 532 pairs, 70756 old-root brackets, 142028 subdivisions**. No floating-point sign is used. A single default invocation reconstructs the whole induction from row 1. Thus (1) is established for all n<533.

## 3. Simultaneous lower certificates for every n>=533

Deletion of a chosen occupied slot in each column, starting from quota k+1, gives
\[
(k+1)^4 a(n,k+1)\le n^4a(n,k).
\]
For b(n,k), insist that the four deleted slots avoid the last row; there are at least k choices in each column, and the last row stays nonempty. The deletion and the ordered row indices uniquely recover the original array, so
\[
k^4 b(n,k+1)\le (n+1)^4 b(n,k)\qquad(k\ge1).
\]
Consequently the alternating sums defining F_n(t) and F_(n+1)(t)-F_n(t) have nonincreasing absolute terms from index M onward whenever (n+1)t<M. Coefficients outside the degree are zero. If M is odd, the truncation through M is a lower bound; if M is even it is an upper bound. To certify a positive (negative) sign use an odd (even) M.

Let N=533 and X=n-N. For each j=1,...,40 the integer data (j,s,l,h,m) are in [bands.txt](../code/interlacing/bands.txt). The j-th band is
\[
I_j(n)=[l/(16n-s),\,h/(16n-s)].
\]
For a desired sign sigma in {+1,-1}, choose M=m or m+1 so (-1)^M=-sigma. The checker verifies the exact inequalities (N+1)y<M(16N-s) for the corresponding endpoint y=l or h, and s>=-1. Since (n+1)/(16n-s) decreases, the alternating-tail bounds apply throughout the relevant interval. It also checks the strict band ordering for all n>=N by comparing the linear cross-products at N and their slopes. All denominators are positive.

For the signs of F_n at the two endpoints, set d=16(N+X)-s and w=y^4. Define integer polynomials
\[
A_0=1,\quad A_k=k^4d^4 A_{k-1}+(-1)^k R_k(N+X)w^k.
\]
Induction gives A_M=(M!)^4 d^(4M) times the truncated F_n(y/d). The checker tests every coefficient of A_M for the sign sigma, taking sigma=(-1)^(j-1) at l and (-1)^j at h. Strict sign of every coefficient implies strict sign on X>=0, including X=0.

For the difference F_(n+1)-F_n over the entire band, let Z>=0 and write
\[
t^4=\frac{l^4+h^4Z}{d^4(1+Z)}.
\]
Use the bivariate recursion
\[
A_0=0,\quad A_k=k^4d^4(1+Z) A_{k-1}+(-1)^kD_k(N+X)(l^4+h^4 Z)^k.
\]
Now A_M=(M!)^4 d^(4M)(1+Z)^M times the truncated difference. The checker tests every coefficient in the full rectangle X-degree 0..4M-1, Z-degree 0..M for sign (-1)^j, with parity M chosen for that sign. This proves the sign for X,Z>=0 and also for t=h/d, since the leading Z coefficient has strictly signed coefficients and the normalization is positive. The falling-factorial polynomial is built by multiplying by the successive linear factors X+N-a+1; the recurrence for m(k,p) is exact. The coefficient arrays, including their expected zero slots before addition, have the stated degree bounds, so no terms are omitted.

The [lower.cpp](../code/interlacing/lower.cpp) checker completed all 120 sign tests for the 40 bands, with zero wrong-sign or zero coefficients in every test. In particular there are at least 40 distinct roots, one inside each disjoint band. At any old root in I_j, F_n=0 and the difference has sign (-1)^j. We will exhaust the remaining degree in Section 7, proving these are exactly the first 40 roots and proving (1) at them.

## 4. Torus formula and explicit unweighted Gaussian estimates

Put zeta=exp(i*pi/4), S=1+4 zeta t+6it^2, Lambda=(2 zeta t+4it^2)/S, H=|Lambda|, L=Re Lambda, theta=arg S, and
\[
\Psi=n\theta-\tfrac32\arg\Lambda,\qquad C_n=(\pi nH)^{3/2}/|S|^n.
\]
All arguments here are principal. Both real and imaginary parts of Lambda are positive (see formulas below), and 0<theta<pi/2.

Constant-term extraction expresses F_n as the average of R^n, R=1+t e_1(y)+t^2e_2(y), on the product torus prod y_j=-1. Choose y_j=zeta exp(i epsilon_j.p), where epsilon_j are the four sign vectors of product +1. The angular map has nonzero determinant on three coordinates, hence pushes normalized Haar measure to normalized Haar measure. Put Q=sum p_i^2, C=prod cos p_i, D=prod sin p_i, U=sum cos^2 p_i and A=U-3/2. Expansion gives
\[
R=1+2\sqrt2t(C+D)+i(2\sqrt2t(C-D)+4t^2 A).
\]
In the half U>=3/2 recenter the eight cubes at integer multiples of pi. Four preserve both C,D and four negate both, giving R_+,R_- on Omega={p in [-pi/2,pi/2]^3: U>=3/2}. The other half conjugates R under p_i -> pi/2-p_i. Thus
\[
F_n=\pi^{-3}\Re\int_\Omega(R_+^n+R_-^n)\,dp. \tag{2}
\]
The same reduction works with any multiplier that conjugates with R, in particular W=(R-Re S)/Im S.

For reference, the following unweighted estimates are from the pinned external [central](https://github.com/ProgramComputer/open-math-research/blob/fb9632388d323e5d0ed6590c4668ebc7160ea89c/topics/balanced-arrays/four-columns/central.md), [small](https://github.com/ProgramComputer/open-math-research/blob/fb9632388d323e5d0ed6590c4668ebc7160ea89c/topics/balanced-arrays/four-columns/small.md) and [main compact calculation](https://github.com/ProgramComputer/open-math-research/blob/fb9632388d323e5d0ed6590c4668ebc7160ea89c/topics/balanced-arrays/four-columns/proof.md). We give the formulas and derivation needed for their use and independently check the final numerical enclosures by [prior_constants.py](../code/interlacing/prior_constants.py). Importantly the estimates bound the **complex integral before taking its real part**, not merely the cosine. Set J_n=C_n*pi^(-3) int_Omega(R_+^n+R_-^n). For n>=533:

- If t<=1/5 and nt>=40, |J_n-exp(i Psi)|<2/5.
- If 1/5<=t<=38/7, |J_n-exp(i Psi)|<34/100.

Here are details of the estimates. With C,D signed as appropriate, the exact squared-modulus gap is
\[
|S|^2-|R|^2=4\sqrt2t(1-C-D)+16t^2(1-C^2-D^2)+16\sqrt2t^3(3/2-A(C-D))+16t^4U(3-U).
\]
For h=U/3, AM-GM bounds |C|<=h^(3/2), |D|<=(1-h)^(3/2), hence |C|+|D|<=1-h(1-h), C^2+D^2<=1-3h(1-h); also 3/2-A(C-D)>=min(U,3-U)>=U(3-U)/3. Let
\[
B=4\sqrt2t/9+16t^2/3+16\sqrt2t^3/3+16t^4,\quad
a=3B/(\pi^2|S|^2),\quad b=(2\sqrt2t+12\sqrt2t^3)/|S|^2.
\]
Since U>=3/2 and sum sin^2 p_i>=4Q/pi^2, |R_+/S|<=exp(-aQ); the same is true for R_-. In the minus cube the first gap bracket is at least 1/2 and the third at least 3/4 (C<=0, |D|<=1/(2sqrt2)), giving the additional relative gap b. Averaging the two gap bounds yields |R_-/S|<=exp(-aQ/2-b/4).

In Q<=1/4, use 0<=C-1+Q/2<=Q^2/8, 0<=Q-sum sin^2 p_i<=Q^2/3, |D|<=(Q/3)^(3/2). More generally when Q<=u<=1, the four gap brackets are bounded below by Q times
\[
d_1=1/2-u/8-\sqrt u/(3\sqrt3),\quad d_2=1-2u/3,\quad
d_3=1-u/3+(3/2-u)d_1,\quad d_4=(3-u)(1-u/3).
\]
For d_2 use 1-C^2-D^2=sum sin^2 p_i-sum_(i<j) sin^2 p_i sin^2 p_j; for d_3 write (3-U)+A(1-C+D); the other two follow directly. At u=1/4,1/2,1 these vectors are at least 37/50,3/5,1/3 times the respective leading vector (1/2,1,7/4,3). Thus on Q<=1/4 we can use damping a0=(37/50)L. Direct expansion gives
\[
L=(\sqrt2t+8t^2+14\sqrt2t^3+24t^4)/|S|^2,\quad
\Im\Lambda=(\sqrt2t+4t^2+2\sqrt2t^3)/|S|^2.
\]
In particular H/L<=sqrt2, H<=2t/(1+t), L>=(2/3)t/(1+t), and H<=1 by squaring and comparing coefficients.

Write R_+(p)/S=J+K and R_+(-p)/S=J-K. The odd part obeys |K|<=K0 Q^(3/2), K0=4t/(3sqrt3|S|); the even part |J-exp(-Lambda Q)|<=B0 Q^2, B0=(t/2+4t^2/3)/|S|+H^2/2. These follow from the preceding Taylor bounds and the exponential remainder in Re Lambda>0. Convexity of the modulus bound along the segments to J cancels the odd linear term, bounding the averaged nth powers' difference from J^n by binom(n,2) K0^2 Q^3 exp(-(n-2)a0 Q). Telescoping between J^n and exp(-n Lambda Q) adds n B0 Q^2 exp(-(n-1)a0 Q). Integrate using int_R^3 Q^j exp(-hQ)dp=pi^(3/2)(3/2)_j h^(-3/2-j), where the rising factorial appears. The limiting Gaussian integral is (pi/(n Lambda))^(3/2) and the factors lost by replacing n-1,n-2 with n are less than 21/20 for n>=533. With G_m(x)=Gamma(m+1/2,x)/Gamma(m+1/2), the resulting full complex error bound on the compact interval is
\[
E_0\le \frac{21}{20}\frac{(H/a_0)^{3/2}}{na_0}
\left(\frac{15B_0}{4a_0}+\frac{105K_0^2}{16a_0^2}\right)
+(H/a)^{3/2}G_1(na/4)+(H/L)^{3/2}G_1(nL/4)+(2H/a)^{3/2}e^{-nb/4}. \tag{3}
\]
These terms bound the local error, actual plus tail, Gaussian tail, and entire minus contribution in that order. Each decreases in n. The independent rational checker covers [1/5,38/7] by 2048 equal closed subintervals, bounds every positive polynomial at its endpoints, and uses lower rates and upper numerators; the largest upper bound at n=533 is <34/100 (diagnostic approx .332617).

For t<=1/5, direct comparison of the formula for L gives L>=5t/4. The three local damping rates above are then alpha*t with alpha=37/40,3/4,5/12 on Q<=1/4,1/2,1 respectively. The global plus rate improves to t/4. To see the latter, Jensen's inequality for log cos sqrt(x) and log sin sqrt(x) gives C<=cos^3 w, |D|<=sin^3 w, w=sqrt(Q/3). For w<=pi/4, 1-(cos^3 w+sin^3 w)>=cos^2 w sin^2 w>=4w^2/pi^2. For pi/4<=w<=pi/sqrt8, use |D|<=1/(2sqrt2); 1-1/(2sqrt2)-cos^3 w-4w^2/pi^2 is concave and positive at both endpoints. Thus 1-C-D>=4Q/(3pi^2). Together with the other gap brackets this gives damping at least (8sqrt2 t/3+16t^2+16sqrt2t^3+48t^4)/(pi^2 |S|^2)>t/4. The last inequality and L>=5t/4 follow by expanding, using 7/5<sqrt2<17/12, pi^2<10 and 0<t<=1/5. For the minus cube the first gap alone is >=(4sqrt2-2)t>|S|^2t (|S|^2<=16/5), hence |R_-/S|^n<=exp(-nt/2).

For sharper integrated errors on Q<=1/2, average the Taylor inequalities on each sphere. The averages of sum p_i^4, sum_(i<j)p_i^2p_j^2 and p_1^2p_2^2p_3^2 are 3Q^2/5,Q^2/5,Q^3/105 respectively, from Gaussian moments. Using the sharper fourth-order cosine expansion and sine-square remainder gives average |J-exp(-Lambda Q)|<=(26/45)t Q^2 and average |K|^2<=(16/105)t^2 Q^3. Indeed the first coefficient is bounded by ((3/10)t+(4/5)t^2)/|S|+H^2/2, and |S|>=1+2sqrt2t. Put T=nt, and
\[
\mathcal L(T,\alpha,q)=\frac{(100/99)^5}{T}(2/\alpha)^{3/2}
\left[\frac{15}{4}\frac{26}{45\alpha^2}G_3(99\alpha Tq/100)+\frac{1}{\alpha^3}G_4(99\alpha Tq/100)\right].
\]
The preceding power-difference integration, with n>=200, bounds the two local regions by Lcal(T,37/40,0) and Lcal(T,3/4,1/4). The remaining actual plus tails, the Gaussian tail, and the minus cube contribute at most
\[
(24/5)^{3/2}G_1(5T/24)+8^{3/2}G_1(T/4)+(8/5)^{3/2}G_1(5T/8)+(2\pi T)^{3/2}e^{-T/2}.
\]
The sum decreases for T>=40. Its rigorous rational upper bound at T=40 is <2/5 (diagnostic .372398), as checked independently. For both replays, integration by parts and the elementary Gaussian tail bound give, for x>0,
\[
G_m(x)\le e^{-x}\pi^{-1/2}\left(x^{-1/2}+\sum_{j=1}^m x^{j-1/2}/(1/2)_j\right).
\]
All square roots are enclosed by integer square roots and e^-x above by the reciprocal of a finite positive Taylor sum for e^x, with x rounded downward. No floating-point enclosure is used.

## 5. New weighted sine comparison in the small and compact ranges

Use W=(R-Re S)/Im S and let
\[
V_n=C_n(F_{n+1}-\Re S\,F_n)/\Im S.
\]
The torus reduction (2) applies with amplitude W. Since W-i=(R-S)/Im S, the same complex error E0 from Section 4 controls the real part of iJ_n, which is -sin Psi to error E0. The remaining error E1 is the normalized integral of |R/S|^n |R-S|/Im S over the two cubes, with prefactor (nH/pi)^(3/2).

For the plus cube,
\[
|R_+-S|\le4t(1-C+|D|)+4t^2Q.
\]
Use 1-C<=Q/2, |D|<=(Q/3)^(3/2), Q<=3pi^2/8, and Im S=2sqrt2t+6t^2 to get |R_+-S|/Im S<=(5/4)Q. The coefficient comparison is 1/sqrt2+2 sqrt(3pi^2/8)/(3sqrt6)<5/4; the t^2 coefficient ratio is 2/3. For the minus cube the analogous estimate is 4t(1+C+|D|)+4t^2Q, giving the ratio <=4 since C+|D|<=1 and (2/3)Q<4.

Integrating Q against the radial Gaussian on each of the four small-t regions, with lower squared-radius q, gives
\[
E_1\le \sum_{(\alpha,q)}
\frac{15}{8}\frac{(2/\alpha)^{3/2}}{\alpha T}G_2(\alpha Tq)
+4(2\pi T)^{3/2}e^{-T/2},
\]
where the four pairs are (37/40,0),(3/4,1/4),(5/12,1/2),(1/4,1). We used H<=2t and enlarged each radial region to Q>=q. This decreases for T>=40 and is <1/4 at 40 by the rational checker [constants.py](../code/interlacing/constants.py).

For the compact range, we have H/a0<2, a0>=37/450, a>=1/25, H/a<=8, b>=7/100. The first two follow from the displayed bounds on L,H. For the last three, put s_l=7/5,s_u=17/12, B_l=4s_l t/9+16t^2/3+16s_l t^3/3+16t^4, S_u=1+4s_u t+16t^2+24s_u t^3+36t^4, N_u=4t^2+8s_u t^3+16t^4. The polynomials 75 B_l-10 S_u and 576 B_l^2-100 N_u S_u have strictly positive coefficients after t=x+1/5 (checked exactly), implying the claimed a and H/a using pi^2<10. Also 2s_l t+12s_l t^3-(7/100)S_u is bounded below, on t<=38/7, by -0.07+t(2.40333...-1.12t+.74t^2)>0 (complete the square and t>=1/5). Therefore
\[
E_1\le \frac{15}{8}\frac{2^{3/2}}{n(37/450)}
+\frac{15}{8}\frac{8^{3/2}}{n/25}G_2(n/100)+4(16)^{3/2}e^{-7n/400}<3/10.
\]
The last strict inequality follows at n=533 by the rational checker, and the bound decreases.

We have thus proved, at all t in these ranges,
\[
|C_n F_n-\cos\Psi|\le E_0,\qquad |V_n+\sin\Psi|\le E_0+E_1.
\]
Here E0<2/5 and E1<3/10 (the smaller bounds above also hold). At a root, |cos Psi|<2/5 implies |sin Psi|>sqrt(21)/5>9/10, so F_(n+1) has the sign of -sin Psi. This conclusion remains valid even when t is of order 1/n, since normalization by Im S cancels the small phase increment.

## 6. Upper range: retain both positive-half saddles

For t>=38/7 put v=1/t, c=sqrt2/3, h=cv(1-i), d=-iv^2/6 and L_eps=1+eps h+d. The external [upper calculation](https://github.com/ProgramComputer/open-math-research/blob/fb9632388d323e5d0ed6590c4668ebc7160ea89c/topics/balanced-arrays/four-columns/upper.md) gives the opposite-pair coordinates; we recall the formulas and estimates. In coordinates p'=2p, the two lifts give R_eps=6it^2 Z_eps, with
\[
A=\tfrac13\sum\cos p'_i,\quad C=\prod\cos(p'_i/2),\quad D=\prod\sin(p'_i/2),\quad
Z_\epsilon=A+\epsilon h(C-iD)+d.
\]
On p' in [-pi,pi]^3 average the two lifts. They parametrize the torus because the product constraints determine two choices; equivalently the monomial average kills odd total degree and all even-degree monomials except equal column exponents. Torus conjugation maps A to -A, so F_n=Re (6it^2)^n int_(A>=0)(Z_+^n+Z_-^n)dmu, dmu=dp'/(2pi)^3. This also applies with W.

Put delta=1-A and M_n=int_(A>=0) A^n dmu. Since sum sin^2(p'_i/2)=3delta/2, AM-GM and product estimates give 1-3delta/2<=C<=1-delta/2, |D|<=(delta/2)^(3/2). Hence |C-iD-A|<=sqrt(3/8)delta<=5delta/8. Consequently
\[
|Z_\epsilon-L_\epsilon A|\le\eta |L_\epsilon|\delta,\qquad
\eta=(5v/12+v^2/6)/(9/10)<3/32,
\]
because |L_eps|>=1-cv>9/10. Also |L_eps|<=6/5. Use the integral bound
\[
n\int_{A\ge0}\delta(A+\eta\delta)^{n-1}d\mu/M_n<5/2,\qquad n\ge200. \tag{4}
\]
For completeness, write w_i=sin(p'_i/2), delta=(2/3)|w|^2. On delta<=1/6 the density relative to dw/pi^3 lies between 1 and 2/sqrt3<7/6; the Jacobian-free radial factor is K delta^(1/2)d delta with K=2(3/2)^(3/2)/pi^2>1/4. With B_n=Beta(3/2,n+1), M_n>=K(B_n-(5/6)^n) and B_n>=1/[3(2n)^(3/2)] by integrating delta<=1/(2n). The relative beta tail is <=12 n^2(5/6)^n<1/100 for n>=200. In the numerator over the small ball substitute z=(1-eta)delta and enlarge to [0,1], using n Beta(5/2,n)=(3/2)B_n. This bounds its ratio by (100/99)(3/2)(7/6)(32/29)^3. On the complement A+eta delta<=163/192, so its ratio is <=52n^3(163/192)^(n-1)<1/100. The sum is <5/2, proving (4).

The difference-of-powers identity and (4) yield, with N_n=(6t^2)^n M_n |L_+|^n, r_n=|L_-/L_+|^n and S=6it^2 L_+,
\[
|J_n^*-\exp(in\theta)|\le E_0^*:=r_n+(1+r_n)(5/2)\eta,\quad
J_n^*=\frac{(6it^2)^n}{N_n}\int_{A\ge0}(Z_+^n+Z_-^n)d\mu.
\]
In fact each lift error is at most (5/2)eta times its respective saddle magnitude. The secondary saddle itself is bounded by r_n. Write alpha=pi/2-theta=atan((cv+v^2/6)/(1+cv)). We have alpha<v/2, indeed alpha<=cv since c^2>=1/6, and 0<arg Lambda<alpha by the identity Lambda=(2/3)(1+(v/2) exp(-i*pi/4))/L_+. Thus 0<(3/2)arg Lambda<21/152. Moreover
\[
|L_+|^2-|L_-|^2=4cv(1+v^2/6),\quad |L_+|^2<121/100,\quad
r_n\le \exp(-3nv/4)
\]
by c>7/15 and log(1-z)<=-z.

**Last-root test.** At t=n/3, n>=533, v=3/n and eta<.003, r_n<.106. Hence E0^*<7/45. Put x=n alpha. Then 1<x<=sqrt2: the upper bound follows from alpha<=cv, and the lower from atan z>=z-z^3/3 for z=(cv+v^2/6)/(1+cv)<v/2, giving x> (7/5)/(1+v/2)-v^2/8>1. If n=2K then (-1)^K cos(n theta)=cos x>=7/45, by the alternating Taylor lower bound through degree 6 at sqrt2. If n=2K+1 then the signed cosine is sin x>=5/6. Thus F_n(n/3) has sign (-1)^K. Also Psi(n/3)>(K-1)pi since n alpha<=sqrt2 and (3/2)arg Lambda<21/152.

For every t>=38/7 with t<=n/3 we have nv>=3, r_n<.106 and E0^*<.366. For the weighted comparison, W-i=(6it^2/Im S)(Z_eps-L_+) and the prefactor has modulus <=1. For the plus lift |Z_+-L_+|<=(1+eta)|L_+|delta. For the minus lift the analogous bound gains |L_--L_+|=4v/3. Since |Z_eps/L_eps|<=A+eta delta<=1, (4) bounds the normalized integral of its nth power times delta by (5/2)/n. The difference-of-powers inequality also gives int(A+eta delta)^n/M_n<=1+(5/2)eta. Therefore the weighted remainder is bounded by
\[
E_1^*\le (1+r_n)(1+\eta)(6/5)(5/2)/n
+r_n(4v/3)(1+(5/2)\eta)<.04,
\]
using n>=533, v<=7/38 and the exact rational comparisons. As in Section 5 this proves
\[
\left|F_n/N_n-\cos(n\theta)\right|\le E_0^*,\qquad
\left|\frac{F_{n+1}-\Re S\,F_n}{N_n\Im S}+\sin(n\theta)\right|\le E_0^*+E_1^*.
\]
At a root the sign of F_(n+1) is the sign of -sin(n theta), since |sin(n theta)|>sqrt(1-.366^2)>.9. This controls the upper end without discarding the competing saddle.

## 7. Absolute phase indexing, root count, and conclusion

The phase Psi is strictly increasing: writing N=2 zeta t+4it^2, Psi=(n+3/2)arg S-(3/2)arg N,
\[
(\arg S)'=(2\sqrt2+12t+12\sqrt2t^2)/|S|^2,\qquad
(\arg N)'=4\sqrt2/(4+8\sqrt2t+16t^2).
\]
The first derivative is positive and larger than the second (cross-multiply and compare the strictly positive coefficients). Hence Psi'>0.

Let t0=710/(16n-566), the upper end of band 40. By the integer certificates, 40 distinct roots lie below t0 and F_n(t0)>0. We have nt0>40, t0<9/100, and Psi(t0)<41pi: indeed using atan x<=x, n theta is at most (710+566t0)(2sqrt2+6t0)/(16(1+2sqrt2t0)), which is less than 128.7<41pi. Replace sqrt2 in numerator by 17/12 and in denominator by 7/5, then the inequality follows from positivity of the concave quadratic difference at 0 and 9/100 (exact checks in constants.py).

Since Psi(n/3)>(K-1)pi and t0<n/3, choose the unique increasing nodes of phase j*pi for j=41,...,K-1 between these two endpoints. At these nodes the sign of F_n is (-1)^j by Section 4 in the first two ranges. In the upper range use the bound E0^*<.366 with n theta=Psi+(3/2)arg Lambda; the latter offset is between 0 and 21/152, so the main signed cosine is >.99. Thus the same sign holds. The sign of F_n at n/3 is (-1)^K. These successive signs force K-40 additional roots in the disjoint gaps between t0, the phase nodes, and n/3. Together with the 40 band roots this exhausts degree K. All roots are simple positive in t, all lie before n/3, and the lower ones are precisely the labeled band roots.

For each j>=41 the old root has Psi>(j-1)pi. This is immediate from the gap for j>=42. For j=41, if Psi(t0)>=40pi it follows by monotonicity; otherwise the unique phase-40 node lies between t0 and phase 41 and has positive F_n by the same estimates. The unique root in that interval must follow it. For j<K we also have Psi<j*pi.

For j=K, we still have Psi<K*pi at a root in the small or compact ranges. In fact for t<n/3, increasing theta and the last-root estimate give n theta<K*pi in even rows and n theta<K*pi+pi/2-1 in odd rows. Since Psi<n theta, if Psi>=K*pi then its cosine has magnitude >=cos(pi/2-1)=sin(1)> .8, incompatible with |cos Psi|<.4 at a root. Thus in the first two ranges, for every high root, sin Psi has sign (-1)^(j-1); Section 5 gives (1).

In the upper range replace Psi by n theta. It is greater than (j-1)pi. For j<K, if n theta>=j*pi its excess above that multiple is less than 21/152, impossible at a root since |cos(n theta)|<.366. For j=K use the same even/odd bound n theta<K*pi+pi/2-1 and the cosine contradiction. Therefore sin(n theta) also has sign (-1)^(j-1) for every upper root. Section 6 gives (1). Section 3 gives (1) for the 40 lower roots. Together with Section 2 and the sign criterion this proves strict interlacing for every n>=0.

## 8. Reproduction and scope

From the directory [code/interlacing](../code/interlacing/), on a 64-bit platform with C++17 and GMP development headers, run:

~~~sh
g++ -O3 -std=c++17 prefix.cpp -lgmpxx -lgmp -o prefix
./prefix
g++ -O3 -std=c++17 lower.cpp -lgmpxx -lgmp -o lower
./lower
python3 constants.py
python3 prior_constants.py
~~~

Assertions must remain enabled (the C++ programs reject NDEBUG). The prefix may be split into consecutive ranges by starting with a text state "1 0 0 0" and using ./prefix LAST INPUT OUTPUT; the output stores the exact brackets and counters, which become the next input. The default single run starts from row 1 and avoids any trusted checkpoint. For lower.cpp optional first/last band numbers permit splitting, with all 40 bands' order and tail inequalities checked in every run. The local complete runs certified 70756 old-root brackets, 120 integer polynomial sign tests and all stated rational comparison bounds. The diagnostic decimal outputs are not used in the certificates. All four analytic ranges, degree transitions, and n=0,1 constants are covered; neither a finite sample nor an ineffective asymptotic threshold is substituted for the theorem.

The external public work is credited for its unweighted analytic estimates and prior eventual theorem. The new conclusion is an author-level complete answer to the explicitly stated all-row U(2,4) consecutive-interlacing question. Independent review of this exact manuscript and all certificates, plus a final external priority check, remain required before any verified-original count. In particular this is not a solution of all-r,d real-rootedness or all-r,d interlacing.
