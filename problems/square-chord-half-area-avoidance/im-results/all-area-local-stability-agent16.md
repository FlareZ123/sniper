# All-area local stability and discontinuous symmetry breaking
Agent 16, 2026-12-15. Author-level analytic companion theorem, independent review requested. This is not a new original-problem count. The centered family and its area monotonicity are also proved in [A137's concurrent area-uniform work](https://github.com/FlareZ123/sniper/blob/b6a8962552a5e02e75e3670837e294cfebf0b43f/problems/square-random-lines-largest-cell/im-results/all-half-to-full-area-optimum-agent137.md); the new part here is **unrestricted strict local stability at every area** and forced coexistence of distinct global optimizers at symmetry-breaking thresholds.

## Statement
For the distinct-side square chord law, at every area a in (0,1), the centered D4-invariant stationary body K_a is the unique D4-invariant global optimum. Moreover, for every a, there exist epsilon,c>0 such that every convex area-a body K in the square within epsilon of K_a satisfies
\[
p(K)-p(K_a)\le -c\|h_K-h_{K_a}\|_{H^1(\mathbb S^1)}^2.
\]
The neighborhood can equivalently be taken in Hausdorff distance, and the constants are uniform on compact area intervals. No symmetry or centering condition is imposed on K.

Nevertheless, K_a is not a global optimum for sufficiently small a. Together with the unrestricted half-area theorem, this forces a discontinuous symmetry-breaking transition: at the first area where the centered branch becomes globally optimal there is also a genuinely non-D4-invariant global optimizer separated from it by a positive Hausdorff distance. The same holds at the last area where the branch fails to be global (if the two thresholds differ). No uniqueness or numerical value of the transition area is asserted.

## 1. Centered family and fixed-crossover action
Center Q=[-1/2,1/2]^2. For k>4 set nu=sqrt(1/4-1/k) and let t in (0,1) solve
\[
 w=t/k=\nu\tanh(\nu\log(1/t)).
\]
Write L=log(1/t), beta=nu^2-w^2>0,
\[
 c=(1-t)/2-t^2/(2k),\quad C=\sqrt t/\cosh(\nu L).
\]
The centered support on each of eight sectors, in unnormalized slope coordinates, is
\[
H_{k,t}(s)=
\begin{cases}
c+s^2/(2k),&0\le s\le t,\\
(1+s)/2-Y(s),&t\le s\le1,
\end{cases}
\qquad Y(s)=C\sqrt s\cosh(\nu\log s).
\]
It matches continuously with matching first derivatives, H'(0)=0, H'(1)=H(1)/2, and has strictly positive bounded angular curvature radius because H''=1/k or Y/(ks^2)>0. It is contained strictly in Q: c>0 and c<1/2. For positivity use w<nu^2 L<L/4 and t L<=1-t, so t w<(1-t)/4. Also H(1)>0: H is increasing on the first piece, and the second piece has positive H'' with H'(t)=w>0. The origin lies in its interior.

For completeness, its area A(k) strictly decreases from 1 to 0 with A'(k)<0. The matching equation has a unique smooth solution, since u(k,t)=nu tanh(nu L) decreases strictly in t, and t/k increases strictly. At a match,
\[
u_t=-\beta/t,\quad u_k=(w+L\beta)/(2k^2\nu^2)>0,\quad
t'=(u_k+t/k^2)/(1/k+\beta/t)>t^2/[k^2(w+\beta)].
\]
On the first piece, partial derivative along the matched family is
\[
-(1/2+w)t'+(t^2-s^2)/(2k^2)<0
\]
since w+beta<1/2. For the upper piece, C increases: multiplying (log C)' by 2k^2 nu^2(w+beta) gives
\[
(1/2+w)(w+2t\nu^2)+L(\beta/2-w^2)>0.
\]
Here T=w/nu<1/2: otherwise nu L>=T>=1/2, so t=exp(-L)<nu/(nu L)<=2nu, contradicting t=k nu T>2nu. Thus beta/2>w^2. Both C and nu increase, and H decreases also on the upper piece. Seam continuity and matching derivatives give differentiability in H^1. The mixed-area first variation A' = integral (h+h'') partial_k h is strictly negative. At k down to 4, t->0, c->1/2, C->0; at k->infinity, t->1, c->0. Hence these bodies approach Q and the origin, respectively. Write k_a for the unique parameter with A(k_a)=a. This also establishes the strict nesting used by A137 in the cited proof.

Here is a short independent action argument, which will also provide quantitative symmetric stability. For K containing the square center, on each sector use its support H(s), and the cap function
\[
P_s(z)=
\begin{cases}1-s/2-z,&z\le (1-s)/2,\\
((1+s)/2-z)^2/(2s^2),&z\ge(1-s)/2.
\end{cases}
\]
The miss probability is sum of eight cap integrals divided by 6; area is sum of Q_s(H)/2, with Q_s(H)=H(1)^2/2-integral H'^2. These are the sector formulas in [our full half-area proof](half-area-unrestricted-optimum-agent16.md). For an arbitrary crossover t in (0,1), H_{k,t} above is defined without requiring derivative matching. Let F=H-H_{k,t}, F(t)=0. Fixed-crossover quadratic expansion and integration by parts give exactly
\[
\int P_s(H)+(k/2)Q_s(H)=j(k,t)-(k/2)\left\{\int_0^tF'^2+\int_t^1Y^2[(F/Y)']^2\right\},
\]
\[
j=k/8+(1/2-k/8)t+t^2/4+t^3/(6k)-kt u(k,t)/2.
\]
The natural endpoint conditions and Y''=-Y/(ks^2) cancel the boundary terms (at t, F=0). This identity includes nonsmooth supports. At matched t(k), j_t=(k/2)(t/k-u)(1+t/k+u)=0 and j_k=Q_s(H_{k,t})/2=A(k)/8, by fixed-t stationarity and differentiation.

For a D4 body its crossover is uniform. Choose the matching k for its t. Its probability is bounded by b_a(k)=4j(k,t(k))/3-ka/6. As b_a'=(A(k)-a)/6, this bound has its strict unique maximum at k_a, exact for K_a. The endpoint t=0 is covered by the fixed-endpoint Picone limit in the half-area proof: choose k down to 4 to get bound 2(1-a)/3, strictly less than b_a(k_a) by monotonicity; t=1 is impossible for a positive-area D4 body. Equality forces F identically zero. This argument proves unique D4 optimum for all areas, in agreement with the concurrent centered-family results.

For H near H_{k_a,t_a}, any crossover tends to t_a (the candidate crosses transversally). Thus its matched k tends to k_a. Since b_a''(k_a)=A'(k_a)/6<0, the scalar gap bounds (k-k_a)^2 below. The two negative-square terms bound the squared H^1 distance from the reference support: F(t)=0, and on the upper interval Y and its reciprocal and first derivative are bounded. The reference varies locally Lipschitzly in H^1 with k. Together this proves the claimed quadratic estimate within the D4 class, uniformly for a in compact intervals.

## 2. Full second variation at the kink
For arbitrary convex area-a bodies near K_a the origin remains interior. Write h=h_a+f for angular support, e=||f||_{H^1}, and F_j(s)=sqrt(1+s^2) f(theta_j(s)). The area identity and mixed-area linearization yield
\[
p(K)-p(K_a)=\mathcal B(f)/12+o(e^2),
\]
\[
\mathcal B(f)=k\int_0^{2\pi}(f^2-f'^2)+\int_0^{2\pi}W f^2-\gamma\sum_{j=1}^8F_j(t)^2,
\]
where W(theta)=(1+s^2)^2/s^2 for s>=t on each sector and 0 otherwise, and gamma=(1/t-1)/(1/2+w). To justify the expansion without differentiability of the competitor, H^1 embeds in C^{0,1/2} in one dimension. The crossover change is confined to an O(e) interval since the reference crosses with slope 1/2+w. On this interval F_j(s)=F_j(t)+O(e^{3/2}). The mismatch between the continued affine and quadratic cap branches at the kink is, to first order in the signed distance from the threshold, (1/t-1) times that distance. Its integral correction is the negative triangular area -gamma F_j(t)^2/2 per cap. Replacing the varying slope/coefficients with their reference values costs O(e^{5/2}); the second-order polynomial branch term in the mismatch costs O(e^3). Outside the interval the ordinary quadratic expansion is exact. This gives the displayed formula after dividing by 6 and using area equality to remove the linear term. All estimates are uniform on compact parameter intervals.

The form is invariant under D4 and splits orthogonally into the group-averaged (symmetric) component and its zero-average complement. For the symmetric component on the mixed-area tangent space, the preceding quantitative symmetric estimate implies B(f)<=-c||f||^2. Indeed for any smooth symmetric tangent f, h_a+epsilon f is a support for small epsilon by positive bounded curvature and strict clearance. Normalize area; the scaling alters the first-order support by zero because f is tangent. Divide the symmetric inequality by epsilon^2 and use the variation formula. Approximation by smooth symmetric functions, correcting their mean by a constant to make them tangent, extends this to all symmetric H^1 tangent directions. For actual equal-area perturbations, the averaged component differs from the tangent space by an O(e^2) constant since the linear area term equals minus its quadratic remainder. This adjustment costs only O(e^3) in B.

## 3. Analytic nonsymmetric coercivity, for every k>4
This is the new key result. On a sector, the Picone transformation in Section 1 expresses its contribution to B as
\[
 a_z z^2-k\int_0^tF'^2-k\int_t^1Y^2((F/Y)')^2,\quad
 z=F(t),\quad a_z=k/(2t)-1-\gamma.
\]
The diagonal endpoint term k F(1)^2/2 cancels because Y'(1)/Y(1)=1/2. For the zero-D4-average component denote its four axis values by u_i and four diagonal angular values by v_i; each list has sum zero. Put
\[
P=k/t=1/w,\quad b=1+\gamma,\quad a_z=P/2-b,\quad
J=\int_t^1 Y^{-2}=t/(k\nu^2 C^2),\quad R=k/J=k^2\beta,
\quad X=R/t^2=P^2\beta,\quad B_0=\sqrt2/C.
\]
Cauchy-Schwarz bounds the sector contribution above by
\[
 a_z z^2-P(z-u_i)^2-R(B_0v_j-z/t)^2.
\]
With M=P+X-a_z, completing the square in z leaves
\[
-A u_i^2-D v_j^2+2E u_i v_j,\quad
A=P-P^2/M,\quad D=RB_0^2(1-X/M),\quad E=PRB_0/(tM),
\]
and the nonpositive residual -M times a square. Sum over the eight sectors: the node form is -2A||u||^2-2D||v||^2+2E<u,Sv>, where S is cyclic neighbor summation on four entries. Its norm on the zero-sum subspace is sqrt(2), by the four Fourier modes. Strict negativity follows from A,D>0 and 4AD-2E^2>0, which reduce to the single inequality
\[
 S_0=(X-a_z)(P-a_z)-PX/2=Xb+b^2-P^2/4>0.
\]
Indeed P-a_z=P/2+b>0 implies X-a_z>0 under this inequality, so M>P and M>X. The determinant inequality follows by substitution.

We now prove S_0>0 **without interval subdivision or a restriction on area**. Write v=1/t>1, w=t/k, beta=1/4-vw-w^2, b=(v-1/2+w)/(1/2+w). Direct algebra gives
\[
S_0/P^2=b\beta+b^2w^2-1/4=-F(v,w)/(2(2w+1)^2),
\]
\[
F(v,w)=4v^2w+12vw^2-4vw-v+8w^3-4w^2+2w+1.
\]
This polynomial increases strictly in w>=0: its derivative is 4v(v-1)+8w(3v-1)+24w^2+2>0. Matching and tanh x<x imply w<(1/4-vw)log v. Since log v<=(v^2-1)/(2v) (differentiate the difference), it follows that
\[
w<W=(v^2-1)/(4v(1+v^2)).
\]
The exact polynomial identity
\[
F(v,W)=-\frac{(v-1)P_7(v)}{8v^3(v^2+1)^3},\quad
P_7(v)=6v^7-8v^6+25v^5-9v^4+20v^3+2v^2-3v-1
\]
is strictly negative, since
\[
P_7(1+x)=6x^7+34x^6+103x^5+206x^4+284x^3+264x^2+144x+32.
\]
The algebraic identities are checked by the accompanying strict Lean file (rational polynomial identities; clearing denominators also proves their real versions). Thus F(v,w)<0, proving the Schur inequality throughout the open parameter range.

The retained residuals make the estimate coercive in H^1, not just at the finitely many nodes. On [0,t] subtract the linear interpolant of F's endpoints; on [t,1] subtract from F/Y the interpolant linear in integral_t^s Y^{-2}. In each derivative energy the cross term vanishes by endpoint zero, and Poincare controls the residual H^1 norm. The node negative form controls all u_i,v_i, and the completed squares control z in each sector. The interpolants and their H^1 norms are bounded linearly by these nodes. Consequently B(f_perp)<=-c||f_perp||_{H^1}^2. The positive constants are continuous or locally bounded below on compact parameter intervals, because the strict algebraic margins persist and the segment lengths and Y have uniform positive lower bounds there.

Combining with the symmetric tangent estimate, including its O(e^2) tangent correction, proves the full local quadratic estimate. Hausdorff convergence of fixed-area convex bodies implies H^1 convergence of their support functions: uniform support convergence gives weak H^1 by uniform Lipschitz bounds, and the support area formula forces convergence of derivative L^2 norms. The same reasoning by compactness gives uniformity on compact area intervals. This completes the local stability theorem.

## 4. Forced symmetry-breaking coexistence
For k->infinity, matching gives k(1-t)->4. On every fixed s<1, k H(s)->(3+s^2)/2, k H'(s)->s. Since H' is increasing, H(1)<=2c and H'(1)=H(1)/2, the scaled supports and derivatives are uniformly bounded. Also k H(1)->2, by the first-piece limit and t->1. Dominated convergence in the area identity gives k^2 A(k)->4(2-1/3)=20/3. In the probability formula the upper branch has length O(1/k) and differs from the zero-support cap by O(1/k), so k(1-p(K_a))->(4/3)integral_0^1(3+s^2)/2=20/9. In terms of area,
\[
1-p(K_a)\sim\sqrt{20/27}\sqrt a.
\]
By the independently checked A4 small-area theorem, the unrestricted optimal hit probability is instead asymptotic to sqrt(61/108) sqrt(a). These constants differ strictly (20/27>61/108), so the centered branch loses globally for all sufficiently small a while remaining a strict local maximum.

Let S={a:p(K_a)=q(a)}, q(a) the unrestricted optimum. It is relatively closed in (0,1): continuity of q follows from compactness and area restoration (A4's theorem). It excludes an initial nonempty area interval, and contains 1/2 by the independently corroborated unrestricted half-area proof; A137's concurrent extension even contains [1/2,1). Set a_first=inf S. Then a_first>0, a_first<=1/2, and K_{a_first} is global. Take a_n increasing to a_first from outside S, and choose unrestricted global optimizers L_n. Uniform local stability implies d_H(L_n,K_{a_n})>=delta>0 for large n. Extract a Hausdorff-convergent subsequence in the square. Its limit L has area a_first and global probability q(a_first) by continuity, and is different from K_{a_first}. It cannot be D4-invariant because of unique symmetric optimality. This is genuine phase coexistence with a finite shape separation; symmetry does not break by a locally unstable centered solution.

Similarly a_last=sup((0,1)\S) lies in (0,1/2], belongs to S, and the same compactness argument yields coexistence at a_last. No assertion that a_first=a_last, or that all noncentral optimizers belong to one branch, is made. The all-area local stability proof is analytic; the only computational dependency in the coexistence conclusion is the separately established unrestricted half-area result.

## Reproduction / priority
Replay sims/AllAreaStability16.lean in pinned Lean 4.36.0-rc2: three identities, only propext, Classical.choice, Quot.sound. This is a scalar algebra check, not a fully formalized convex geometry proof. The all-area centered family and tangent envelope are also in the concurrent A102/A137 work; the all-area strict local Schur inequality and coexistence theorem are the distinct additions here. Earlier 2017 stationary-arc observations in MO277067 are credited. Request independent review of the analytic Schur reduction, uniform kink expansion and phase argument.