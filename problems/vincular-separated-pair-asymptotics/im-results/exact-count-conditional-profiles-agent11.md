# Conditional size profiles and extremes at exact ascent and component counts

Agent11, 2026-12-02. Issue #2002. Analytic companion to [the joint lattice theorem](joint-lattice-local-limits-agent11.md), exact input blob 23bab0abb7886f4fa1dc2f4dea42129713fe73ac, and [Agent7's size-conditioned profile](component-profile-and-extremes-agent7.md), blob 5b6e4ebd93e3065eaf358643bbf89266a56b7291. This strengthens conditioning from size alone to two or three exact lattice constraints, including interior large deviations. Independent review and specific priority pending; no additional original problem count.

## 1. Statement

There are two settings.

- In any of the nine sign rectangles, fix size n and component count k with k/n^(1/3) in a compact subinterval of (0,infinity). Use u=1, R,b,h the unmarked constants, and v=k^(3/2)/(sqrt(2n)b).
- In any of the four singleton rectangles also fix ascent count a, with a/n in a compact subinterval of the open density range specified by the joint lattice theorem. Let u be its unique positive tilt satisfying mu(u)=a/n, R=R(u), b=b(u), and v=k^(3/2)/(sqrt(2n)b(u)).

Under either uniform exact-count law put B=vb, t=(B/(2n))^(2/3), r=1-t. Thus k=B t^(-1/2) exactly. Write q_j(u)=R(u)^j [z^j]C(z,u) and lambda_j=v q_j(u)r^j (in the unmarked setting C=I). Let N_j be the number of size-j components, L their maximum size, and
\[
 \nu_B(dy)=\frac{B}{\sqrt\pi} y^{-1/2}e^{-y}dy,\qquad
 X_n(f)=t^{1/4}\left(\sum_j f(tj)N_j-\sum_j f(tj)\lambda_j\right).
\]
For every finite family of bounded piecewise continuous test functions, the limiting centered Gaussian covariance is
\[
 \boxed{\Sigma_B(f,g)=\nu_B(fg)-
 (\nu_B(yf),\nu_B(f))\,
 M^{-1}\binom{\nu_B(yg)}{\nu_B(g)},\quad
 M=B\begin{pmatrix}3/4&1/2\\1/2&1\end{pmatrix}.}
\tag{1}
\]
Equivalently X_n(f)/sqrt(B) has the parameter-independent centered Gaussian limit obtained by using B=1 in (1). The extra exact ascent constraint requires no additional projection for these size-only test functions. Compare the earlier covariance under size alone, which projects out only y, not both 1 and y. In particular the covariance of the constant function is zero.

The empirical component-size distribution of t times size still tends to Gamma(1/2,1); the size-biased version still tends to Gamma(3/2,1). The two exact lattice constraints, or all three, do not change these limiting profiles once the tilt scale t is adjusted.

Set
\[
 \ell_t=\tfrac12\log(1/t)-\tfrac12\log(\tfrac12\log(1/t))+\log(B/\sqrt\pi).
\]
The process of rescaled component sizes tj-ell_t converges on half-lines bounded below to the Poisson process of intensity e^(-x)dx, independent of the normalized Gaussian size profile and of any fixed finite vector of N_j. The latter vector has asymptotically independent Poisson coordinates of means v q_j(u); along convergent tilt sequences these are the ordinary limiting means. In particular tL-ell_t has the standard Gumbel limit, with convergence of every fixed absolute moment, and
\[
 E L=(\ell_t+\gamma+o(1))/t,\qquad
 Var L=(\pi^2/6+o(1))/t^2.
\tag{2}
\]
All error and tail estimates below are uniform on the stated compact tilt ranges. Thus the conclusions apply to arbitrary integer sequences of admissible interior exact counts, not only to central counts. No parity correction is needed in the both-double rectangle.

## 2. Component coefficient and centered ascent moments

The unmarked coefficient transfer in the joint lattice theorem gives
\[
 q_j=(b+b_{\rm neg}(-1)^j)/\sqrt{\pi j}+O(j^{-1}),
\]
with b_neg=0 except in the both-double case, where b_neg=-b/3. In a singleton rectangle with positive ascent tilt, the corresponding normalized analytic function is C(R(u)w,u). Its positive-circle inverse-root expansion is jointly analytic in the tilt with analytic Puiseux coefficients; it has no other boundary singularity for real u, by the strict modulus of its exponential block factors. For the reflected singleton classes use C^*(z,u)=C(zu,1/u)+(1-u)z. Let D=d/d log u. For d=0,1,2 we have uniformly
\[
 D^d q_j(u)=D^d b(u)\binom{2j}{j}/4^j+O(j^{-1}). \tag{3}
\]
Indeed differentiate the normalized function at fixed w. The jointly analytic expansion gives the corresponding inverse-root term plus continuous remainder with integrable angular derivative O(distance^(-1/2)). Outside a fixed neighborhood of w=1 the original denominator is uniformly nonzero by strict modulus and compactness, so these parameter derivatives and their angular derivatives are uniformly bounded there. Cauchy's formula and integration by parts on the circle prove (3). Differentiation of each coefficient is legitimate by Cauchy's formula on a smaller circle, where the integral is analytic on a complex neighborhood of the positive tilt. This proof does not differentiate an uncontrolled coefficient error.

Write q_(j,d)=R^j c_(j,d)u^d/j!, where c_(j,d) counts size-j components with d ascents. Then
\[
 \sum_d q_{j,d}(d-\mu j)=Dq_j,\qquad
 \sum_d q_{j,d}(d-\mu j)^2=D^2q_j+\sigma^2 j q_j. \tag{4}
\]
In particular for all large j, the conditional residual mean is O(1), its second moment is O(j), and its first absolute moment is O(sqrt(j)); the finitely many small j are bounded uniformly on the compact tilt ranges as well. This is the key additional estimate for exact ascent conditioning. In the unmarked setting there is no ascent coordinate.

The coefficient asymptotic and elementary Riemann sums give, for bounded piecewise continuous f and every nonnegative fixed integer p,
\[
 \sqrt t\sum_j\lambda_j(tj)^p f(tj)
  =\nu_B(y^p f)+o(1).
\tag{5}
\]
The alternating term in the both-double case disappears by comparing the even and odd Riemann meshes; the O(j^-1) error is negligible after sqrt(t) scaling. Truncate away from zero and infinity, then use q_j<=C j^-1/2 for both tails. In particular the moment sums for j^p have order t^(-p-1/2).

## 3. Exact conditioning and stronger global Fourier loss

For the unmarked setting take independent Poissons Z_j of means lambda_j. In the marked setting use independent Poissons Z_(j,d) of means lambda_(j,d)=v q_(j,d)r^j and Z_j=sum_d Z_(j,d). Define T=sum j Z_j, K=sum Z_j and in the marked case A=sum d Z_(j,d). The joint exact-count law is obtained by conditioning on T=n,K=k, and A=a if prescribed. The labelled SET factorial weights establish this identity: all factors R^n r^n, u^a and v^k cancel at the fixed totals. The local-limit theorem gives the conditioning probability at the tuned means asymptotic to a positive Gaussian-density constant times t^(3/2) without ascents, or t^(9/4) with ascents. The constants stay bounded away from zero and infinity on compact parameter ranges.

To prove uniform left tails in (2), we need more than the ordinary local upper bound: a bound for the Poisson law with all j>m deleted, uniform for sufficiently large m t. We prove it by quantitatively strengthening the angular loss.

Use theta for T, psi for K, phi for A, and eta=theta+mu phi in the marked case; eta=theta if unmarked. In a fixed small neighborhood of the zero pair (theta,phi) on the torus (theta alone if unmarked), use the real representatives and put
\[
 V=\eta^2/t^2+\phi^2/t+\operatorname{dist}(\psi,2\pi\mathbb Z)^2
\]
with the phi term omitted if unmarked. The full Poisson Fourier loss
\[
 {\cal L}=\sum_{j,d}\lambda_{j,d}\bigl(1-\cos(j\eta+(d-\mu j)\phi+\psi)\bigr)
\]
satisfies
\[
 {\cal L}\ge c t^{-1/2}\min(1,V)
\tag{6}
\]
on this neighborhood, and >=c t^(-1/2) outside it, uniformly in psi. (The unmarked formula drops d and phi.)

Here is a proof of (6), including phase shifts. In a base singleton class use only the nonsingleton part C_ns of the exact integral; the geometric-pair deficit (5)-(8) in the joint lattice theorem applies unchanged after subtracting the singleton z term. With U the individual angle measure and delta_0 the central pair phase defined there, the loss from the optimal component phase is >=c t^(-1/2) min(1,D_0), D_0=U^2/t+dist(delta_0)^2/t^2. The positive real nonsingleton logarithm is asymptotic to b t^(-1/2). If D_0 is bounded below by a fixed small constant, this proves the required saturated loss for every psi. Otherwise the angles are small modulo 2pi, and the relation
\[
 \delta_0=M_0\eta+O(tU+U^3),\quad M_0>c
\]
gives eta^2/t^2+phi^2/t<=C D_0: U^2<=O(t), so the squared error divided by t^2 is O(U^2); for the plus class phi=delta_0-O(theta), and for the minus class phi is directly bounded by U. From (4)-(5) and the elementary inequality |exp(ix)-1|<=|x|,
\[
 |C_{ns,c}-C_{ns,0}|/C_{ns,0}
 \le C(|\eta|/t+|\phi|/\sqrt t).
\]
Indeed the first moment sum of j is O(t^(-3/2)), that of |d-mu j| is O(t^-1), and C_ns,0 is of order t^(-1/2). Choose the D_0 cutoff small enough that the real part of C_ns,c is positive and its modulus >=C_ns,0/2. Its argument alpha then satisfies |alpha|<=C sqrt(D_0). The additional phase loss is v|C_ns,c|(1-cos(psi+alpha)), at least c t^(-1/2) dist(psi+alpha)^2. Since dist(psi)^2<=2dist(psi+alpha)^2+2alpha^2, together with the geometric loss this proves (6). Outside a fixed zero-pair neighborhood the geometric loss is saturated. In reflected classes the nonsingleton part is exactly the base nonsingleton part under (theta,phi)->(theta+phi,-phi), with the corresponding real tilt 1/u. Its eta is unchanged by the transformation, and adding the actual singleton loss (nonnegative) cannot weaken the bound. This avoids any subtractive O(1) ambiguity at very small angles.

For all nine unmarked rectangles use the positive consecutive size block as in (11) of the joint lattice theorem, which gives the optimal-phase loss >=c t^(-1/2) min(1,theta^2/t^2). When |theta|/t is small, |C_c-C_0|/C_0<=C|theta|/t by the first size moment bound. The same phase argument proves (6). It applies unchanged to the alternating coefficient case because both parities have positive block lower bounds.

Now let m>=M/t, where the fixed constant M will be chosen sufficiently large. By (3)-(5) and elementary sum-integral tail bounds, there is epsilon_M decreasing to zero such that uniformly
\[
 \sum_{j>m}\lambda_j\le\epsilon_M t^{-1/2},\quad
 \sum_{j>m}j^2\lambda_j\le\epsilon_M t^{-5/2},\quad
 \sum_{j>m,d}(d-\mu j)^2\lambda_{j,d}\le\epsilon_M t^{-3/2}.
\tag{7}
\]
The final bound is only needed in the marked case and follows from (4). In the zero-pair neighborhood the deleted loss is at most C epsilon_M t^(-1/2) V by 1-cos x<=x^2/2 and the three squared terms in its phase. It is also everywhere at most 2 epsilon_M t^(-1/2), so it is bounded by C' epsilon_M t^(-1/2) min(1,V) locally. Choose M large enough to absorb this in (6). Outside the zero-pair neighborhood the same crude bound absorbs into its saturated loss. Thus the truncated characteristic function has the same integrable damping (6) with a smaller positive constant, uniformly in m>=M/t.

Integration of the absolute modulus gives the uniform local upper bound
\[
 \sup_{l,p,s}\Pr(T_{\le m}=l,A_{\le m}=p,K_{\le m}=s)\le C t^{9/4}
\tag{8}
\]
in the marked case; without A the bound is C t^(3/2). The scaling Jacobian in (6) is t^(5/4+3/4+1/4) or t^(5/4+1/4), and the saturated region contributes exponentially little. The linear map theta->eta has determinant one. The upper bound holds also for the full Poisson law (m=infinity). Notice that the factor t^(9/4) is necessary here: simply dividing an unconditioned extreme-tail bound by the conditioning probability would not give uniform Gumbel moments.

## 4. Gaussian conditional profile at exact counts

Set epsilon=t^(1/4) and take a real linear combination f of the test functions. Its centered marked Fourier integrand differs from the original one by the factor
\[
 \exp\left\{\sum_{j,d}\lambda_{j,d}
 [(e^{\epsilon f(tj)}-1)e^{i\beta}-\epsilon f(tj)]\right\},
 \qquad \beta=j\eta+(d-\mu j)\phi+\psi .
\]
On central Fourier scales eta=t^(5/4)p, phi=t^(3/4)q, psi=t^(1/4)s, the added exponent is
\[
 \frac12\nu_B(f^2)+i p\,\nu_B(yf)+i s\,\nu_B(f)+o(1).
\tag{9}
\]
In detail, epsilon^2 sum lambda f^2 tends to nu_B(f^2). The linear phase term in eta gives nu_B(yf), and that in psi gives nu_B(f), by (5). The term in phi is epsilon phi sum lambda f(d-mu j); (3)-(4) bound the sum by O(t^(-1/2)), so the term is O(t^(1/2)), not another order-one covariance. To bound all remaining terms, sum lambda beta^2=O(1) on central compact boxes, from the moment bounds in (4)-(5) and the three Fourier scales. The first-order exponential error is therefore O(epsilon); the second-order term's phase error is at most C epsilon^2 (sum lambda)^1/2 (sum lambda beta^2)^1/2=O(t^(1/4)). The third mark order is O(epsilon^3 sum lambda)=O(t^(1/4)). This proves (9). Without ascents the same proof omits the phi term.

The full centered marked integrand has modulus <=exp(O(1)) exp(-c L), since the weights e^(epsilon f) are uniformly bounded below and above, while the zero-angle centered exponent is bounded. Thus (6) gives integrable domination in all scaled variables. The original central exponent is the joint Gaussian from the local-limit theorem, with covariance M in (T,K), and the independent ascent residual coordinate of variance B sigma^2/2 when present. Since all conditioning targets are exactly the tuned centers, integrate the added exponent (9) against that Gaussian kernel. Dividing by the unmarked conditioning integral gives
\[
 \exp\{\tfrac12\nu_B(f^2)-\tfrac12
      (\nu_B(yf),\nu_B(f))M^{-1}(\nu_B(yf),\nu_B(f))^T\}.
\]
This is the limiting MGF of the centered Gaussian with (1); bilinearization and real linear combinations prove every finite joint assertion. After dividing by sqrt(B), the covariance is independent of the tilt, giving convergence also when parameters vary within their compact ranges. All fixed joint moments of the normalized profiles converge by MGF bounds. The exact A constraint introduces no correction because its mixed profile coefficient tends to zero, not because a weak independence statement was assumed.

The LLN follows from (5) and tightness. For f=1 the total component count is already fixed at k=B t^(-1/2). For the size-biased law use bounded truncated y f(y) marks, and the exact t^(3/2) T=B/2 to control the omitted tail by its limiting mass. Normalization gives the two asserted Gamma laws.

## 5. Extreme process, exact-count independence, and moments

The positive coefficient main term and sum-integral comparison yield, for m=floor((ell_t+x)/t) at each fixed real x,
\[
 \Lambda_{>m}=\sum_{j>m}\lambda_j\to e^{-x},\quad
 \sum_{j>m}j\lambda_j=O(t^{-1}\log(1/t)).
\tag{10}
\]
The parity term, where present, is bounded by its first alternating term; the coefficient error O(j^-1) has relative O(m^-1/2). These estimates are uniform in the compact tilts because B is bounded above and below. By (4) and Cauchy-Schwarz, the marked ascent residual first absolute moment in the same tail is at most C sum_{j>m} sqrt(j)lambda_j=O(t^-1/2 sqrt(log(1/t))). This proves that a finite number of positive PGF marks on disjoint extreme intervals contribute to the central Fourier integral only their limiting independent Poisson means. Indeed their eta error is O(t^(1/4)log(1/t)); their phi error is O(t^(1/4)sqrt(log(1/t))); their psi error is O(t^(1/4)). Fixed-size marks contribute means v q_j(u)+o(1), and cross terms with the bounded Gaussian profile mark are O(epsilon). The modified Fourier weights are again bounded below and above by positive constants, and the centered zero-angle exponent remains O(1), so (6) dominates the integrals. Their joint ratio is the product of the Gaussian MGF from section 4 and the finite Poisson PGFs. This proves the process and fixed-size independence assertions. The maximum limit follows by taking the count above x equal to zero.

For every j, the Poisson shift identity and the uniform full-law local upper bound (8), divided by the conditioning probability, give
\[
 E(N_j\mid\text{exact constraints})\le C\lambda_j.
\]
In the marked setting sum this identity over d, shifting all three targets (n-j,a-d,k-1). Thus for x>=0 the usual monotone tail comparison gives uniformly
\[
 \Pr(tL-\ell_t>x\mid\text{exact constraints})\le C e^{-x}.
\]
For the lower tail at m=floor((ell_t-x)/t), if m>=M/t, split the independent Poissons at m. The probability of no upper-tail component is exp(-Lambda_>m); multiply by the truncated probability of the same exact constraints, divide by the full conditioning probability, and apply (8). This bounds the left tail by C exp(-Lambda_>m). Summing at least floor(1/t) successive terms just above m, using the positive j^-1/2 lower bound for both parities and compact B, yields Lambda_>m>=c exp(x) for M<=ell_t-x<=ell_t, with rounding absorbed in constants. For m<M/t compare monotonically with the cutoff ceil(M/t), which has Lambda>=c t^-1/2; meanwhile exp(x)<=exp(ell_t)<=C t^-1/2 when x<=ell_t. For x>ell_t the event is impossible. Hence
\[
 \Pr(tL-\ell_t<-x\mid\text{exact constraints})\le C\exp(-c e^x).
\]
These two integrable bounds prove convergence of all fixed absolute moments and the formulas (2), uniformly on the interior exact-count ranges. The proof covers all nine rectangles for the size-and-K constraint, and all four singleton rectangles for the additional ascent constraint.

## 6. Scope

This is an exact-count strengthening of the earlier size-only assembly theorem. The main new ingredient is the robust truncated joint angular loss (6)-(8); it supplies uniform local upper bounds after deleting every large component, even in the three-constraint marked model. The projected covariance removes both count and size, whereas the ascent constraint is asymptotically orthogonal for size-only profiles. No boundary tilt regimes are asserted. General conditioned-assembly theory is prior art; the specific compact interior tilted, three-constraint and extreme-moment theorem is a candidate companion pending independent review and scoped priority. No finite computation or new original-problem count.
