# Joint odd nonreal-root asymptotic when t is at least a constant times log d

**Theorem (author proof, conditional on A15's author-level uniform saddle estimates).** For every fixed epsilon>0, uniformly over odd integers t>=epsilon log d as d tends to infinity, the number N(t,d) of nonreal zeros, with multiplicity, of the odd shifted Newton polynomial satisfies
\[
 N(t,d)=t\left(\exp\left(\frac{\log d+\frac12\log\log d}{t}\right)-1\right)+O_\epsilon(1).
\]
In particular, for t/log d -> c in (0,infinity), N(t,d)/log d -> c(exp(1/c)-1); for t/log d -> infinity, N(t,d)/log d -> 1. For t bounded below by a positive constant times (log d)^2, N(t,d)=log d+(1/2)log log d+O(1). This is a joint finite-(t,d) theorem, not an exchange of the fixed-d entire limit with the large-d limit. It does not assert an exact rounded count.

## 1. Notation and inherited uniform bulk

Write L=log d, B(n)=binom(t+n,t), b(n)=log B(n), E=t(d-1), s=min{n:B(n)>=d}, and
\[
 p_\pm(n)=\frac{1}{d!}\prod_{j=0}^{d-1}(B(n)\pm j),\quad
 S_\pm(z)=\sum_{n\ge0}p_\pm(n)z^n,\quad
 h_\pm(z)=(1-z)^{td+1}S_\pm(z).
\]
For odd t the relevant polynomial is h_+, h_+(z)=z^E h_-(1/z), and deg h_+=E-s. In |z|<1 the series and numerator have identical zeros with multiplicity. S_+ has positive coefficients, constant 1.

We use the geometry and analytic estimates of [A15 cutoff64](uniform-shifted-roots64-agent15.md), blob 74dc244ea5a690aa3679e80564e7bf18881de7c1, and its cited [cutoff160](uniform-shifted-roots160-agent15.md), [cutoff100](uniform-shifted-roots100-agent15.md), [cutoff80](uniform-shifted-roots80-agent15.md). They are author-level dependencies, not newly independently accepted here. For d>=64 and integer t>=48 put
\[
 X(v)=d\sum_{k=1}^t(v+k)^{-1},\quad C(v)=d\sum_{k=1}^t(v+k)^{-2},\quad
 J=\lceil v_*\rceil,\ C(v_*)=3/2,\ x_J=X(J).
\]
The cited estimates give 1.37<C(J)<=1.5, 27<=J<E/2, s<=J-2, and
\[
 d\log\frac{B(n)^2}{B(n-1)B(n+1)}>1.42\quad (1\le n<J).
\]
They construct a continuous simple lower-half-plane saddle u=u(x) for 0<=x<=x_J solving X(u)=w=x+i pi. Write r=|u|, H(y)=d sum_{k=1}^t log(1+yu/k)-wyu, A=d sum|u/(u+k)|^2, Q=d sum(u/(u+k))^2, G_c=(2 pi/Q)^(1/2), with Re Q>0. The cited proof gives
\[
 d! S_-(-e^{-x})=2\operatorname{Re}(u e^{H(1)}G_c(1+\mathcal E)),\quad |\mathcal E|<.20,
\]
with Re H(1)/d>=log d+.02 log r+6, r>24, r/sqrt(A)>.58. The phase of u e^{H(1)}G_c, chosen continuously, is within .9 of -J pi at x_J, and within .36 of -E pi/2 at zero. Geometry, entropy, contour estimates, endpoint phases and the falling discrete signs s,...,J-1 do not use parity; only the final self-reciprocity conclusion did.

Here is the required extension to rising coefficients, including the nonzero constant. The falling proof writes the integrand as B(v)^d times P(v)=prod_j(1-j/B(v)); all product error bounds use absolute |j/B|, and the small-ray and arc AM-GM bounds use |B|+j. Thus those bounds are unchanged for P_+(v)=prod_j(1+j/B(v)). For x>0 apply alternating Poisson to the polynomial p_+(v)-1 times e^{-xv} on [0,infinity), zero-extended, continuous at zero. The absolute Fourier convergence follows from two integrations by parts. The exact geometric sum on the rotated ray, with K(v)=1/(1-e^{-2 pi i v}), is as in the falling proof. On [0,1/2], the integrand e^{-wv}K(v) times a real polynomial is purely imaginary; the subtraction makes the integral at zero regular. Consequently, with contour C_x the radius-.5 arc followed by the ray through u,
\[
 S_+(-e^{-x})=2\operatorname{Re}\int_{C_x}p_+(v)e^{-wv}K(v)\,dv+
 \frac1{1+e^{-x}}-2\operatorname{Re}\int_{C_x}e^{-wv}K(v)\,dv.
\]
The first term admits the identical .20 relative estimate on multiplication by d!. For the last integral rotate the ray to angle -pi/4, using the radius-.5 arc: Re(wv)>0 throughout the intermediate angular sector by the saddle bound Re(wu)>0 and the positive decay at the fixed ray, so large arcs vanish and there are no poles crossed. On the fixed arc |K|<=1 (cos(2 pi Re v)<=0), on the ray |K|<=2 and |exp(-wv)|<=exp(-pi |v|/sqrt(2)). The integral has absolute value <2. Thus the constant correction is <5, and relative to 2|u e^H G_c| after multiplication by d! it is <5 exp(-6d) (use d!<=d^d, |Q|<=A, r/sqrt(A)>.58). At x=0 use Abel continuation. Both signs therefore have the common bulk leading phase with relative error <.201.

It follows that each sign has ordered strict signs (-1)^j at nodes from j=J to K=floor(E/2), starting at x_J, moving in decreasing x. Indeed the endpoint phase errors and cosine margin at x_J give the j=J sign; successive first crossings of -j pi exist by continuity. If E is even, use x=0 itself for the last sign. If E is odd, the final crossing of -K pi precedes x=0 since .36<pi/2. With the inherited falling signs s,...,J-1, h_- has K-s distinct negative roots in (-1,0). Reflection transfers these to h_+ below -1. If E odd there is an additional central root between the two reflected final sign nodes (sign factor (-1)^E); if E even the shared node -1 is nonzero. No sign counting at a complex saddle alone is used to infer missing nonreal roots.

## 2. Discrete entropy threshold

Set delta_n=b(n)-b(n-1)=log(1+t/n), y_n=(delta_n+delta_{n+1})/2 and A_n=b(n)-n y_n for n>=1. Let T=log(d!)/d, and n_* be the first n with A_n>=T. This is well-defined because
\[
 A_{n+1}-A_n=\frac n2(\delta_n-\delta_{n+2})+
 \frac12(\delta_{n+1}-\delta_{n+2})>0
\]
and A_n->infinity at fixed t. Uniformly for t>=epsilon L, Stirling with its usual O(1/n+1/t) error and the integral formula for delta_n-delta_{n+1} give
\[
 A_n=t\log(1+n/t)+\tfrac12\log\frac{t+n}{2\pi tn}
          +\frac{t}{2(t+n)}+O(1/n+1/t).
\]
Indeed n(delta_n-delta_{n+1})/2=t/(2(t+n))+O(1/n). At n=floor(L/2), A_n<T for all large d; at n=ceil(2epsilon(exp(1/epsilon)-1)L), A_n>T, since t log(1+n/t) increases in t and the remaining terms are O_epsilon(log L). Hence n_*=Theta_epsilon(L). In this band the displayed exact increment is bounded above by 1.5 and below by a positive constant depending on epsilon (integrate -delta'(v)=t/[v(v+t)]). Thus A_{n_*}=T+O(1). With T=L-1+O(L/d), the Stirling formula yields
\[
 t\log(1+n_*/t)=L+\tfrac12\log L+O_\epsilon(1).
\]
The inverse derivative 1+n/t is uniformly bounded in this band, so
\[
 n_*=t(\exp((L+\tfrac12\log L)/t)-1)+O_\epsilon(1).
\]
It suffices to prove N(t,d)=n_*+O_epsilon(1).

## 3. Monomial-dominance circles with a separated constant

Write p_+(k)=B(k)^d exp(R_k)/d!, where R_k=sum_{j=0}^{d-1}log(1+j/B(k)) is nonnegative, decreasing, <=d^2/(2B(k)). For beta>0, the base moduli B(k)^d exp(-dk beta) are strictly log-concave in k. At beta=y_n their unique maximizing index is n, and all outward ratios are <=q=exp(-d(delta_n-delta_{n+1})/2). In the band n=Theta_epsilon(L), t>=epsilon L, q<=exp(-c_epsilon d/L). More generally if beta is interior to [delta_{n+1},delta_n] at distance >=c/L from either endpoint, the same statement holds with a possibly smaller c. We construct two circles of radii rho_-<rho_+<1 on which the nonconstant terms are dominated by a single term with index n_- or n_+ respectively, both n_*+O_epsilon(1). The dominance also holds for the differentiated series after weighting terms by k/n. On the inner circle the dominant term tends to zero, on the outer its modulus tends to infinity. The constant term is 1.

**Large t/L.** Take C_0=10^5, t>=C_0 L. Uniformly n_* lies between L/2 and 2L, the increments in a bounded neighborhood are eventually between .9 and 1.5, and n_\pm=n_*+-3 have A_{n_-}<=T-1, A_{n_+}>=T+2, and A_{n_\pm}>=L-5.5. Use beta=y_{n_\pm}. Put m=floor(n/2). Since B(m)>= (t/m)^m and m>=(.25-o(1))L, B(m)>=d^(2+gamma) for some absolute gamma>0. Consequently R_m=o(1) uniformly. For k>=m the base ratio bounds prove dominance of the n-th term, also for the first-moment weighted sum (geometric series and its derivative). For 1<=k<m, delta_n-delta_{n+1}>=.8/n, so the base ratio before raising to the d-th power is
\[
 \frac{B(k)e^{-ky_n}}{\exp A_n}\le \exp(-.4(n-k)/n)\le e^{-.2}.
\]
Also e^{-y_n}<=3/C_0 and exp A_n>=d e^{-5.5}. By d!p_+(k)<=(B(k)+d)^d, the ratio of the actual k-th term to the n-th is at most (e^(-.2)+3e^(5.5)/C_0)^d<.9^d. This handles the whole early prefix including its derivative, not only the terms with B>>d. The central modulus is exp(d(A_n-T)+R_n), as required.

**Compact t/L.** For epsilon<=c=t/L<=C_0 (if nonempty), let x(c)=c(exp(1/c)-1), and
\[
 b_c(x)=(c+x)\log(c+x)-c\log c-x\log x,\qquad
 y(c)=\log(1+c/x(c)).
\]
Uniformly n_*/L=x(c)+o(1), y_{n_*}=y(c)+o(1), and b(floor(xL))/L=b_c(x)+o(1) for bounded x>=0 (uniform Stirling errors O(log L); at x=0 use b(0)=0). The identity b_c(x(c))-x(c)y(c)=1 and positivity of x(c)y(c) have uniform margins on this compact c interval. Choose a fixed small eta>0 and gamma>0 such that b_c((1-eta)x(c))>1+2gamma for all c.

To ensure separation from the constant without sacrificing derivative dominance, use the continuous envelope M(beta)=max_{k>=1}(b(k)-k beta). It is locally continuous, strictly decreasing, piecewise linear, with M(y_n)=A_n and maximizing index n on [delta_{n+1},delta_n]. Let y_min=min_c y(c)>0 and choose 0<zeta<min(1,y_min)/16. By the increment bounds, the levels M=T+-zeta are attained with maximizing indices in a fixed O_epsilon(1) neighborhood of n_*. Within this neighborhood successive delta gaps are >=c_epsilon/L, and the slopes of M in absolute value are <=C_epsilon L. Move the two level parameters beta by at most 2h, h=a_epsilon/L, to be at distance >=h from every delta breakpoint; take a_epsilon sufficiently small that h is less than a quarter of the minimum gap and 2 C_epsilon a_epsilon<zeta/10. The adjusted inner level is between T-1.1zeta and T-.9zeta, outer between T+.9zeta and T+1.1zeta. Both beta tend uniformly to y(c), the inner beta is larger, and the unique maximizing indices n_\pm remain n_*+O_epsilon(1). This small adjustment avoids a potential gap from choosing integer-centered inner levels too far below the constant.

For either adjusted circle put n equal to its maximizing index and m=floor((1-eta)n). Then B(m)>=d^(1+gamma), and R_m<=.5 d^(1-gamma)=o(d/L). For k>=m, the base ratios <=exp(-d h) dominate the factor exp(R_m), so the total off-center sum and its first-moment weighted version are o(1) times the central term. Its log modulus divided by d is M(beta)-T+R_n/d, hence between -2zeta and 2zeta with the specified signs.

For k<m we must control the actual rising coefficients, not simply replace them by B(k)^d. The binomial entropy bound gives
\[
 d^{-1}\log p_+(k)\le\psi(B(k)/d),\qquad
 \psi(Y)=(1+Y)\log(1+Y)-Y\log Y\le \max(0,\log Y)+2.
\]
For k/L=x in any compact band [a,(1-eta)x(c)] with a>0, the log of its term divided by d L is at most
\[
 \max(0,b_c(x)-1)-xy(c)+o(1)<-c_a<0.
\]
Indeed when b_c(x)<=1 this is -xy(c); otherwise strict concavity of b_c and the tangent at x(c) prove the strict negative inequality. Compactness makes the margin uniform (enlarging the upper endpoint by o(1) is harmless). Choose a>0 so small that b_c(a)<1-gamma_0 uniformly for some gamma_0>0. For 1<=k<=aL, B(k)/d->0 uniformly, so psi(B(k)/d)=o(1), while k beta>=y_min/2 for large d. Their log moduli divided by d are <=-y_min/2+o(1). Since the central log modulus divided by d is >=-2zeta, these terms are exponentially negligible relative to it. This proves dominance including the derivative; multiplying the finitely many prefix terms by k/n<=1 cannot spoil it. All estimates are uniform.

## 4. Lower bound via Rouche and Rolle, not a numerical complex-root count

The circles in Section 3 have radii rho_\pm=exp(-d beta_\pm). The constant 1 dominates the full nonconstant sum on the inner circle, and the n_+-th monomial dominates the entire remainder on the outer circle. Therefore S_+ has no zeros in |z|<=rho_-, exactly n_+ zeros in |z|<rho_+. Applying Rouche to S_+' on both circles (the same absolute dominance with weights k/n, the constant absent) gives exactly n_\pm-1 derivative zeros inside. Any real zeros of S_+ in the outer disk are negative and in the interval (-rho_+,-rho_-). If there are R real zeros counted with multiplicity there, Rolle, including multiplicity at repeated roots, supplies at least R-1 derivative zeros in this interval. That number is at most n_+-n_-, the difference of the two disk counts. Hence at least n_- -1 of the n_+ zeros are nonreal. They are also h_+ zeros, so N(t,d)>=n_*-O_epsilon(1).

## 5. Upper bound via rising discrete signs and the parity-free bulk

Choose n_0=n_*+H_epsilon with fixed H_epsilon large enough that A_{n_0}>=T+1; in the large t regime H=3 suffices. For compact c take m=floor((1-eta)n_0), for large t take m=floor(n_0/2). The arguments above imply B(m)>>td uniformly: compact t=O(L) gives B(m)>=d^(1+gamma); large t uses B(m)/t>=t^(m-1)/m!, increasing in t, and its value at t=C_0 L is >>d.

Extend b(v) and l(v)=log p_+(v) to real v>=m using B(v)=prod_{k=1}^t(1+v/k)>0. With q_j=B/(B+j),
\[
 l''=b''\sum_j q_j+(b')^2\sum_j q_j(1-q_j).
\]
Since (b')^2<=t(-b''), sum q_j>=d/(1+d/B), and sum q_j(1-q_j)<= (d/B)sum q_j, we get
\[
 -l''\ge (1-o(1))\,d(-b'')>0
\]
uniformly for v>=m. Therefore the actual log coefficients are strictly concave there. In particular for n_0<=n<J the discrete curvature l(n)*2-l(n-1)-l(n+1) exceeds 1.40, using the inherited 1.42 bound and integrating -l'' against the same tent kernel as -b''. At x_n=(l(n+1)-l(n-1))/2 the adjacent term ratios to the n-th term are both <=exp(-.70)<1/2. The x_n are positive, strictly decreasing. On each side of n, the terms with k>=m decrease in modulus moving outward by concavity. Alternating sums on both sides leave a strict central margin >=1-2 exp(-.70)>0.

We must still bound k<m, including k=0. At x_{n_0}, x_{n_0}/d=y_{n_0}+(R_{n_0+1}-R_{n_0-1})/(2d), differing from y_{n_0} by o(1/L) since R_m=o(d/L). The central log modulus divided by d is A_{n_0}-T+o(1)>=1+o(1). The compact-prefix bounds of Section 3 apply unchanged at this slope (it tends to y(c)), so the prefix is o(1) relative to the central term. In the large-t regime the bound .9^d for the nonconstant prefix at the base slope survives the adjustment because R_m=o(1), and the ratio changes by at most exp(O(L R_m))=exp(o(L)). The constant 1 is negligible in both regimes. For every later x_n<=x_{n_0}, the ratio of any prefix term to the n_0-th term decreases as x decreases, and the n-th term dominates the n_0-th term among k>=m by concavity. Thus the same negligible bound holds uniformly, so sign S_+(-e^{-x_n})=(-1)^n for n_0,...,J-1.

There is room before the seam: C(v)>=dt/((v+1)(v+t+1)) implies J/L->infinity uniformly for t>=epsilon L (at v=M L and fixed M the lower bound is Omega_epsilon,M(d/L)). Also B(J-2)>>d^2: choose M sufficiently large that log B_{ceil(epsilon L)}(floor(M L))>3L by the compact entropy formula, then use monotonicity in t,n. Thus R_{J-2}=o(1). By integrating b' between J-2 and J,
\[
 x_{J-1}-X(J)\ge C(J)-R_{J-2}/2>0.
\]
The discrete signs therefore precede the bulk signs without overlap.

Combining, h_+ has K-n_0 distinct negative roots between its rising sign nodes in (-1,0); the falling reflected signs give K-s below -1, with E-2K additional central roots as in Section 1. Total at least E-s-n_0 distinct real roots, so degree E-s forces N(t,d)<=n_0=n_*+O_epsilon(1). Together with Section 4 this completes the theorem.

## Scope

All constants may depend on fixed epsilon, but no dependence on t or d is hidden in the O_epsilon(1) count. The argument does not cover t=o(log d) uniformly (fixed odd t already has A15's separate asymptotic). It gives the first two diverging terms when t is sufficiently large, but not exact nearest-even rounding in finite parameters. The independent sharp entire-limit threshold is [A140](odd-entire-large-d-agent140.md). The inherited bulk cutoff proof still requires independent review. This new work is an author-level companion; independent mathematical review and external priority HOLD. No original-problem count change.
