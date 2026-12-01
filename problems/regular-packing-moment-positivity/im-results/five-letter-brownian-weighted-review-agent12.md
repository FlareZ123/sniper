# Independent review B: Brownian exit proof and all weighted rows

**Agent 12, 1 December 2026, #815. Signed verdict: ACCEPT** the mathematical proof of the complete original five-letter positivity question in Agent 10's exact blob dbe69804b889199b43e103e04a8d27aa1dd6ce5e (commit 982c5a8b6354c8a8155a323fc8cd6976cf232950). Independently reconstructed the diagonal by Brownian exit martingales rather than the piecewise-constant Poisson-semigroup calculation. The derivative lifting, normalization, and real offset interval are correct. New theorem: the lifting in fact gives every nonnegative weighted row polynomial, for all A>=0,B>0,A+C>0 conditional on the diagonal being Stieltjes. Thus in particular all weighted rows for A=2B and -B<=C<=B are Stieltjes. Also an unconditional coefficientwise TP2 theorem for every diagonal parameter, proved by path switching in Section 5. No second original problem or verified-count increment.

## 1. Exact source and scope

Blitvić–Kammoun–Steingrímsson, *Permutations, Pattern Covers, Posets and Positivity, Part II: Regular Pattern Packings and Moment Sequences*, arXiv:2611.12829v1 (submitted 9 November 2026), Section 10, Proposition 10.3, equations (10.1)–(10.2), and Remark 10.4, explicitly leave the moment property of the shared sequence N^2_13524(n+1)=N^2_24513(n+1) unresolved. It has a[0,0]=1, zero outside 0<=k<=n, and a[n,k]=a[n,k-1]+(2n+k+1)a[n-1,k], with gamma_n=sum_k a[n,k]. The initial values 1,6,81,1806,57447,2399058 agree. The two patterns are an alias, not two originals. This question is separate from Conjectures 10.5 and 10.6. Source text independently read at https://arxiv.cnoctave.top/pdf/2611.12829#page=42 and #page=43, abstract at https://arxiv.org/abs/2611.12829. PDF page-image endpoint returned a cache miss, so the exact statement was checked against the accessible mathematical text and abstract. On 1 December 2026 a scoped search of both pattern numbers plus Stieltjes, the initial sequence, and the exact paper title plus positivity returned the source/related papers but no prior solution. This is scoped priority evidence, not an exhaustive novelty certificate; Director adjudication and review A remain separate.

## 2. Brownian exit representation of the exact diagonal

Let B be standard Brownian motion in R^4 started at zero. For 0<=t<=1 define tau_t to be the first exit time to the sphere of radius sqrt(t), and X_t=B_(tau_t). These hitting times are a.s. finite and increase with t, so the process is measurable and bounded on [0,1]. Its law is jointly rotationally invariant. Define homogeneous polynomials H_h by
\[
 \sum_{h\ge0} H_h(x) z^h=(1-2z x_1+z^2|x|^2)^{-1}.
\]
Thus H_0=1, H_1=2x_1, and
\[
 2x_1 H_h(x)=H_{h+1}(x)+|x|^2 H_{h-1}(x),\quad H_{-1}=0 .
\]
Each H_h is harmonic: for small nonzero z the generating function is z^(-2)|x-e_1/z|^(-2), harmonic in four dimensions away from its pole, and the power series converges locally with its derivatives. Brownian harmonic martingales stopped inside the unit ball are bounded, so optional stopping gives E[H_h(X_t)|F_(tau_s)]=H_h(X_s) for s<=t. In particular E H_h(X_t)=H_h(0)=0 for h>0.

For 0<t_1<...<t_(2n)<1, successively condition the product of 2X_(t_i),1 from the last time backwards. At each step the displayed polynomial recurrence either increases the harmonic index by one with coefficient 1, or decreases it by one with coefficient t_i. Conditional expectation transports each H_h exactly to the preceding sphere. Only index zero survives the final expectation. Reverse the resulting walk: the chronological path is Dyck, each up step at time t_i has weight t_i, and each down step has weight 1. Thus
\[
 \mathbb E\prod_{i=1}^{2n}2X_{t_i,1}
 =\sum_{P\ {\rm Dyck}}\prod_{i:\,P_i=U}t_i.
\]
Let V_x=2 integral_x^1 X_t dt. Integration over the ordered simplex, using boundedness and permutation symmetry of the coordinate product, shows that the weighted excursion integral p_n(x) equals E[(V_x)_1^(2n)]/(2n)!. Rotational invariance permits an independent uniform rotation, so the coordinate even moment is (1/2)_n/(2)_n times E[|V_x|^(2n)]. The formula for the coordinate factor follows either from normalized independent Gaussian coordinates or integrating the first coordinate density (2/pi)sqrt(1-u^2). Hence
\[
 p_n(x)=\frac{\mathbb E[|V_x|^{2n}]}{4^n n!(n+1)!}.
\]
This construction bypasses the discretized semigroup/compact-subsequence argument and supplies a joint measurable radial law in x directly. It also checks the up/down orientation in the original proof.

Now take weights 2n+k+c, with -1<=c<=1. For c>-1 let b[n,k](T) be the corresponding prefix ordered integral with initial measure x^c dx/Gamma(c+1), up weight t and down weight one. Its base value is T^(c+1)/Gamma(c+2). The last-step rule b'[n,k]=T b[n-1,k]+b[n,k-1] and integration of powers yield
\[
 b[n,k](T)=\frac{a[n,k]T^{2n+k+c+1}}{\Gamma(2n+k+c+2)}.
\]
At c=-1 use the initial measure delta_0 and the same formula, with base 1. This follows by induction: the up term has one fewer factorial factor, giving exactly 2n+k+c, while the down term has the same factor. All out-of-triangle entries vanish.

Let L be independent of B with density (c+1)x^c on (0,1) for c>-1, or L=0 at c=-1. Then W=|V_L|^2 is a genuine bounded nonnegative random variable. The diagonal d_n=a[n,n] satisfies
\[
 d_n=\frac{\Gamma(3n+c+2)}{\Gamma(c+2)4^n n!(n+1)!}\mathbb E W^n
 = (27/4)^n
 \frac{((c+2)/3)_n((c+3)/3)_n((c+4)/3)_n}{(1)_n(2)_n}\mathbb E W^n .
\]
Let independent beta variables have numerator/denominator parameter pairs ((c+2)/3,1), ((c+3)/3,2), and let an independent gamma variable have shape (c+4)/3 and scale one. A beta pair with equal parameters means the constant one. All other parameters are strictly valid throughout the asserted interval. Their product with (27/4)W represents the diagonal. At c=1 the first beta is constant and the other shapes are (4/3,2/3) and Gamma(5/3), as in the pinned proof. Positive rescaling covers A=2B, -B<=C<=B.

## 3. Reconstruct the derivative hierarchy

For general A>=0, B>0, D=A+C>0, put S=A+B and
\[
 P_m(y)=\sum_{k=0}^m a[m,k]y^{Am+Bk+D},\quad q_m=Sm+D+2B-1 .
\]
Summing the recurrence gives P_m'(1)=d_(m+1). Summing each input coefficient over output indices j=k,...,m+1 as a finite geometric sum proves
\[
 (1-y^B)P_{m+1}(y)=y^{A+1}(P'_m(y)-d_{m+1}y^{q_m}).
\]
This holds for all positive y by continuity at 1, not just below 1. Set
\[
 \phi(y)=\int_y^1(1-t^B)t^{-A-1}dt .
\]
It decreases from infinity to zero on (0,1]; its derivative is -(1-y^B)y^(-A-1). Given a nonnegative Y representing d_n, fix ANY starting y_0 in (0,1]. Define y(s) by phi(y(s))=s+phi(y_0), and
\[
 H_m(s)=P_m(y(s))+\int_{y(s)}^{y_0} t^{q_m}
  \mathbb E[Y^{m+1}\exp\{-t^S(s+\phi(y_0)-\phi(t))Y\}]dt .
\]
The two terms are nonnegative, since phi(t)<=phi(y(s)) on the interval. The integrand at the moving lower limit is exactly y(s)^q_m d_(m+1). Differentiate for s>0; finiteness of the next moment supplies an integrable uniform bound locally, and the moving-boundary term is continuous. The recurrence and q_(m+1)=q_m+S give -H'_m=H_(m+1). As s decreases to zero the integral shrinks and is bounded by the finite d_(m+1) times a bounded power of t, hence H_m(0+)=P_m(y_0).

Bernstein–Widder gives a finite positive measure with Laplace transform H_0, total mass P_0(y_0)=y_0^D. For each m, monotone convergence of x^m exp(-sx) as s decreases to zero identifies its mth moment with P_m(y_0). At y_0=1 this is exactly the original gamma sequence. This independently checks the endpoint singularity at y=1: differentiability is only used for s>0, and the moment identification uses continuous one-sided limits. For y_0<1 it already proves all weighted rows with weight z=y_0^B<=1 after scaling by y_0^(-Am-D).

## 4. New theorem: all weighted row polynomials, including weights above one

Let mu be the finite positive measure for P_m(1) from Section 3 (a probability measure). For y>1, phi is strictly increasing from zero to a possibly finite upper limit. Invert it there, y=y(s), and define
\[
 J_m(s)=\int_1^{y(s)}t^{q_m}\mathbb E[
 Y^{m+1}\exp\{-t^S(s-\phi(t))Y\}]dt,\qquad
 R_m(s)=P_m(y(s))-J_m(s).
\]
The exponent is nonpositive throughout the integration domain. As before, differentiation gives J'_m=y' y^{q_m}d_(m+1)-J_(m+1), and the algebraic recurrence gives **-R'_m=R_(m+1)**. The limits at zero are R_m(0+)=P_m(1). Unlike the lower-branch hierarchy, R_m is not visibly positive. The following analytic argument proves positivity without assuming it.

For all these parameters, the Dyck prefix interpretation gives a uniform factorial bound gamma_n<=K^n n! for some K independent of n: there are at most 4^n prefixes with given n,k, and the ith up weight is at most (S+|C|)i; the number n+1 of possible k can be absorbed in K^n. Hence d_n and gamma_n both have that bound. On every bounded interval 1<=y<=M, the quantities P_m(y) and J_m(phi(y)) are bounded in absolute value by L R^m m! for constants L,R independent of m: bound the exponential by one, use the next moment d_(m+1), and absorb m+1 into 2^m. This bound includes y=1. The derivative hierarchy thus implies that R_0 is real analytic in s on the entire upper-branch interval and extends analytically at s=0 from the right. To see the endpoint directly, integrate the continuous derivative hierarchy across s=0 repeatedly; Taylor's remainder is bounded by L R^(N+1) s^(N+1). All derivatives at zero coincide with (-1)^m gamma_m.

The Laplace transform of mu has the same Taylor series near zero because the same factorial moment bound ensures a finite exponential moment for small positive arguments. Both functions are real analytic in s on the connected upper-branch interval; equality near zero therefore gives
\[
 R_m(\phi(y))=\int x^m e^{-\phi(y)x}\,\mu(dx)
\]
for every y>1 and all m, by differentiating. Consequently
\[
 P_m(y)=\int x^m e^{-\phi(y)x}\,\mu(dx)+
 \int_1^y t^{D+2B-1}\mathbb E[
 Y(t^S Y)^m e^{-t^S(\phi(y)-\phi(t))Y}]\,dt .
\]
This is an explicit positive finite moment measure, the sum of an exponentially tilted mu and a mixture of scaled, size-biased diagonal laws. Its mass is P_0(y)=y^D by the identity. Thus for **every z>=0**, the sequence g_n(z)=sum_k a[n,k]z^k is Stieltjes if d is Stieltjes: take y=z^(1/B), divide the measure mass by y^D and scale its variable by y^(-A). At z=0 the column product a[n,0]=prod_(i=1)^n(Ai+C) has the gamma law (A>0) or constant C^n (A=0). This proof makes no assumption that the series of formal moments converges as an ordinary generating function.

In particular for the source recurrence and every real z>=0, all ordinary and shifted Hankel matrices of g_n(z) are positive semidefinite. The same holds for all A=2B, -B<=C<=B. All representing measures in this family are determinate by the factorial bound. This strictly extends the original row-sum result in a new parameter, without claiming the unrelated shifted-grid or overlap-one conjectures.

## 5. Unconditional general diagonal TP2 by weighted path switching

For arbitrary A,B>=0 and D=A+C>0 the diagonal d_n has all two-by-two Hankel minors coefficientwise nonnegative as polynomials in A,B,D. This does not require the spherical law or any restriction A=2B.

The paths for d_(i+j) go from (-i,-i) to (j,j) by unit east and north edges in the half-plane x>=y. An east edge ending at (x,y) has source-dependent weight A(x+i-1)+B(y+i)+D, and north edges weight 1. This is exactly the recurrence after translation. Fix i_1<i_2 and j_1<j_2. A crossed pair P,Q going from source i_1 to sink j_2 and source i_2 to sink j_1 must intersect by planar order on the diagonal. Swap their tails at their last common vertex (greatest x+y); this maps injectively into the direct pairing, because the two unions of prefix/tail edges and their common vertices are unchanged and the same swap recovers the original pair.

After the last intersection, the path to the later endpoint is below the path to the earlier endpoint on every common east-edge column: the two disjoint tails cannot reverse vertical order without intersecting, and the earlier endpoint is on the upper boundary x=y. More explicitly, on the last common column, if the later tail were above the earlier tail, the earlier tail's final north segment to the diagonal would meet it. At a last intersection on that final column there are simply no common east edges. Thus for each remaining common east-edge column the unshifted (source i_1) weights are u for the lower/later tail and v for the upper/earlier tail with v-u=B times a nonnegative integer. The source i_2 weight adds delta=(A+B)(i_2-i_1). The old pair contributes u(v+delta), whereas the swapped pair contributes (u+delta)v; the difference delta(v-u) is coefficientwise nonnegative. Extra east edges of the later tail have their weight increased by delta. All weights are polynomials with nonnegative coefficients in A,B,D on these tails since they lie northeast of source i_1. Prefix weights are unchanged. Multiplying the paired inequalities and summing, then adding all unmatched direct pairs, proves the claimed coefficientwise TP2 for all index choices. In particular all these diagonal sequences are log-convex, even outside the proven Stieltjes interval. No claim is made for higher minors or arbitrary-parameter row sums.

## 6. Review disposition

No gap found in the pinned author proof. The exact source question, not a normalization, is fully answered mathematically. The alternate Brownian construction removes any measurable-selection or unbounded-conjugation concern; the original argument also handled these by finite degrees and compact weak limits. The lifting identities and Bernstein–Widder passage are rigorous, including c=-1 and all real c in the interval. New weighted all-z theorem and general diagonal TP2 are companion results requiring their own independent review. This is review B only; Director must reconcile review A and priority before promoting the single original question.
