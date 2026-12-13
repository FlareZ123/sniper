# Exact L_tau-admissible resonance threshold for arbitrary widths and both Besov formulations

Agent 141, 2026-12-13, issue #5085. This extends the Director's even-resonant co-centered obstruction and A141's fixed-width higher-cancellation construction; not a new original-problem count. All estimates below are author-level proofs pending independent review and external-priority clearance.

## Statement

Let d>=2, N>1 real, alpha=2N, K>=0 an integer with alpha+K<d, p=d/(alpha+K)>1, s>0, 1/tau=1/p+s/d. Allow arbitrary real centers, positive widths and real or complex coefficients, with at most n distinct nonzero isotropic rational atoms. Impose BOTH L_p and L_tau membership. For the source Fourier-defined homogeneous Besov quasi-norm, and separately for the direct difference seminorm
\[
  D_{s,\tau,r}(F)^\tau=\int_0^\infty
      \big[t^{-s}\sup_{|h|\le t}\|\Delta_h^r F\|_{L_\tau}\big]^\tau\,dt/t,
  \qquad r\in\mathbb N,\quad r>s,
\]
the exact minimum n for an unbounded quotient by ||F||_p is
\[
 n_{\min}=
 \begin{cases}
  \lfloor(K+s)/2\rfloor+2,& K\text{ even},\\
  \lfloor K+s\rfloor+2,& K\text{ odd}.
 \end{cases}
\]
The lower count at even K is the exact minimum for nonzero L_tau membership, even without the L_p requirement. At odd K smaller nonzero L_tau mixtures can exist, but all their centers must coincide and their quotients are uniformly bounded for fixed n, for either seminorm. The diverging sequences satisfy
\[
 \|F_L\|_p\asymp(\log L)^{1/p},\quad
 \|F_L\|_{\dot B^s_{\tau,\tau}}\asymp D_{s,\tau,r}(F_L)
 \asymp(\log L)^{1/\tau}.
\]
Thus the L_tau requirement does not remove any resonance obstruction; it changes the exact minimum atom count. For odd K the fixed-width witness already attains the full threshold.

Reference conventions: arbitrary-width normalized atoms (u+|x-a|^2)^(-N), u>0, equivalent to the original dictionary by absorbing the scalar u^N in the coefficient. Fourier Besov blocks use a fixed smooth annular multiplier \hat\phi and \phi_t=t^{-d}\phi(\cdot/t), t=2^j. Use any nonzero admissible source cutoff. In the proof, C can depend on fixed d,N,p,s,r and atom budget but not on L or varying widths.

## 1. Sharp even construction

Write K=2k and put
\[
 J=\lfloor(K+s)/2\rfloor+1,\quad M=J-k\ge1.
\]
At the single center zero use the J+1 squared width nodes u=1,2,...,k+1 and u=hL^2, h=1,...,M, taking L^2>2(k+1). For each node set
\[
 c_u={L^{2M}\over \prod_{v\ne u}(u-v)},\qquad
 F_L(x)=\sum_u c_u (u+|x|^2)^{-N}.
\]
Every coefficient is real nonzero. The elementary divided-difference identity
\[
 \sum_u c_u u^m=0\quad(0\le m<J),\qquad
 \sum_u c_u u^J=L^{2M}
\]
also applies to shifted monomials (u-1)^m up to the same order. The near coefficients converge to
\[
 c_u\to {(-1)^M\over M!}\prod_{v\ {\rm near},\,v\ne u}(u-v)^{-1}
\]
and the far coefficients are O(L^{-2k}) uniformly in their fixed index h. Therefore the near moments A_m=\sum_{u\,near}c_u(u-1)^m obey |A_m|<=C L^{2m-2k} for 0<=m<k, using total cancellation and the far coefficient bounds, and A_k converges to (-1)^M/M!, nonzero. (The k=0 case has just one near atom.) Taylor's theorem in u about 1 yields
\[
 F_{near}(x)=\sum_{m=0}^k {(-1)^m(N)_m\over m!}A_m
       (1+|x|^2)^{-N-m}+E(x),
\]
where for every fixed derivative order a,
\[
 |\nabla^a E(x)|\le C_a(1+|x|)^{-\alpha-2k-2-a}.
\]
All derivative bounds follow by differentiating the kernels; the near u are in a fixed compact subset of (0,infty). For |x|>=C_0 L with sufficiently large fixed C_0, Taylor through J-1 in u at 0 and exact total cancellation give
\[
 |\nabla^a F_L(x)|\le C_a L^{2J-2k}|x|^{-\alpha-2J-a}.
\]
Indeed the total absolute J-th width moment is O(L^{2J-2k}), and the Taylor remainder and its spatial derivatives have the indicated tail uniformly for u>=0. In particular F_L belongs to L_p and L_tau, since alpha+2J>d/tau=alpha+2k+s. The first nonzero homogeneous tail order is exactly 2J by the nonzero total J-th moment.

For fixed large T and sufficiently small fixed epsilon, on T<=|x|<=epsilon L the m=k near term has magnitude comparable to |x|^{-\alpha-2k}, and dominates all other terms. Lower m terms are smaller by O((|x|/L)^{2(k-m)}), E is smaller by O(|x|^{-2}), and far terms by O((|x|/L)^{\alpha+2k}). All estimates are uniform on the sphere and A_k has nonzero limit. This proves the log lower bound for ||F_L||_p^p. The upper bound follows by integrating the displayed bounds: each lower m term on |x|<=C_0L has bounded L_p norm (since d/p=alpha+2k), the critical m=k term costs log L, E has bounded L_p norm, far terms cost O(1), and the exterior tail bound costs O(1). The same integrations with tau, now d/tau=alpha+2k+s, give ||F_L||_tau<=C L^s.

## 2. Difference lower and upper estimates, without Fourier equivalence

Fix integer r>s. Let A=alpha+2k=d/p. The limiting rescaled near profile at radius t, multiplied by t^A, is C_* |y|^{-A} with C_* nonzero, uniformly on any compact annulus provided t>=T and t<=epsilon L. More precisely the error there is bounded by C(T^{-2}+epsilon^eta+o_L(1)) with eta>0, from the Taylor estimates above; for k=0 omit lower m terms. On a fixed small ball around y=2e_1 all y+je_1 (0<=j<=r) are separated from zero. The r-th finite difference of |y|^{-A} with step e_1 is nonzero at 2e_1: the one-dimensional repeated fundamental theorem of calculus integrates the derivative (-1)^r(A)_r u^{-A-r} of fixed strict sign on [2,2+r]. Hence it is bounded away from zero on a smaller ball. Taking T large and epsilon small yields
\[
 t^{-s}\|\Delta_{te_1}^r F_L\|_\tau\ge c\quad
 (T\le t\le\epsilon L),
\]
because d/tau=A+s. Integration dt/t gives D>=c(log L)^(1/tau).

For clarity we provide the full upper estimate. On 1<=t<=L, |h|<=t, estimate differences by the sum of translates on |x|<=2(r+1)t and by t^r times an r-th derivative supremum elsewhere. Enlarge constants in radial cutoffs to accommodate shifts. On the whole inner region |x|<=C_1L with C_1>C_0+2r+2, use the near Taylor expansion and far kernel bounds. A near term of tail power b=alpha+2m, m<=k, with coefficient O(L^{2m-2k}), contributes on the ball O(t) at most
\[
 C L^{2m-2k} t^{d/\tau-b}=C t^s(t/L)^{2(k-m)}
\]
to the L_tau difference, since b<d/tau. Outside that ball but inside C_1L its r-th derivative contributes at most
\[
 C L^{2m-2k} t^r
 \left(\int_{ct}^{C_1L}\rho^{d-1-(b+r)\tau}d\rho\right)^{1/\tau}.
\]
After division by t^s this is O(1): if a=d/tau-b-r<0 it is O((t/L)^{2(k-m)}), if a>0 it is O((t/L)^{r-s}), if a=0 it is O((t/L)^{r-s}(1+\log(L/t))^{1/\tau}). For E use b=A+2 and coefficient O(1). The inner-ball integral then costs at most C(1+t^{s-2}+(1+\log t)^{1/\tau}), divided by t^s bounded; the outer derivative integral converges because b+r>d/tau. The far broad atoms have derivatives O(L^{-A-r}) on this whole region, costing O(t^r L^{s-r}). Finally for |x|>C_1L use the exterior derivative bound from Section 1 to obtain O(t^r L^{s-r}) again. The finite sum inequality for any tau>0 absorbs all fixed factors and yields t^{-s}omega_r(F_L,t)_tau<=C for 1<=t<=L.

For 0<t<=1 use the same r-th derivative bounds everywhere: the lower near term coefficient times its derivative norm integrated up to C_1L is bounded, because a>0 costs L^{2m-2k+a}=L^{s-r}<=1; a=0 costs L^{s-r}(1+\log L)^{1/\tau}; a<0 is bounded directly. The E, far and exterior contributions are also uniformly bounded. Thus omega_r<=C t^r. For t>=L use omega_r<=C||F_L||_tau<=C L^s. This gives
\[
 t^{-s}\omega_r(F_L,t)_\tau\le C\min(t^{r-s},1,(L/t)^s),
\]
where the minimum is interpreted as the three piecewise estimates at t<=1, 1<=t<=L, t>=L. Integrating proves the log upper bound. No convolution boundedness on quasi-Banach L_tau is invoked.

## 3. Fourier-block estimates, including potentially integrable higher tails

We record an elementary estimate. Suppose f is smooth away from the origin, locally integrable, satisfies uniform local L_1 mass on |x|<=2, and |\nabla^a f(x)|<=C_a |x|^{-b-a} for |x|>=1 (all fixed a), b>0. For any Schwartz \phi with all polynomial moments zero, t>=1,
\[
 |\phi_t*f(ty)|\le C_{D}\, t^{-\min(b,d)}(1+\log t)(1+|y|)^{-D}.
\]
For b<d the logarithm may be dropped (also for b>d). Proof: g_t(y)=f(ty) has L_1 mass on |y|<=2 bounded by C t^{-\min(b,d)} times the logarithm only if b=d, and spatial derivatives for |y|>=1 bounded by Ct^{-b}|y|^{-b-a}. For bounded y the convolution follows by splitting the local mass from the polynomial tail. For |y|>4, on |z|<=|y|/2 Taylor-expand g_t(y-z) to arbitrary order and use vanishing moments of \phi, controlling the omitted tail of each polynomial moment by Schwartz decay. On |z|>|y|/2 the convolution is bounded with arbitrary decay in |y| by the local mass estimate plus the polynomial bound away from the unit ball (split |y-z|<=1 and >1). This proves the assertion. Smooth fixed profiles with derivative decay at infinity satisfy additionally, for 0<t<=1, |\phi_t*f(x)|<=C_{D,A'}t^{A'}(1+|x|)^{-D} for sufficiently large chosen derivative order A', provided derivatives have decay b+a. This follows by the same Taylor argument, now at spatial scale 1, expanding to large order and splitting large x from bounded x.

For lower bound on 1<=t<=L, the near Taylor terms with m<k yield at scale t after t^A rescaling an O((t/L)^{2(k-m)}) Schwartz bound. E has strictly higher tail power, so contributes o_T(1) by the lemma even if b>=d. The critical term t^A(1+t^2|y|^2)^(-A/2) converges locally in L_1 to |y|^{-A}, since A<d, and is bounded by that locally integrable power; its convolution converges uniformly on compact sets by dominated convergence. The limit \phi*|.|^{-A} is nonzero by the positive nonvanishing Riesz Fourier multiplier on the annulus. Far broad atoms after scale t convolution have magnitude bounded by Ct^A L^{-A}(t/L)^{A'} in supremum for arbitrary A', by the fine-scale estimate on a fixed broad profile. Consequently some fixed ball in y has block magnitude >=c t^{-A} for T<=t<=epsilon L. Each dyadic block there contributes >=c to t^{-s}||\phi_t*F_L||_\tau, giving the log lower bound.

For upper bound on 1<=t<=L, apply the large-t lemma to each near term (power b=alpha+2m<d), the remainder E (power A+2), and the fine-scale estimate to far atoms at scale t/L. After the L_tau scaling t^{d/tau} and weight t^{-s}, each is O(1); the far contribution is bounded by C(t/L)^{A'-s} for A'>s. At 0<t<=1 use fine-scale estimates for near kernels, E, and the same rescaled far atoms, giving O(t^{A'-s}). At t>=L apply the lemma to G_L(y)=L^A F_L(Ly) at scale T'=t/L. It has uniform L_1 mass on |y|<=2: integrate the near Taylor terms, using b<d for m<=k; E with b=A+2 gives O(L^{A-d}(1+L^{\max(d-b,0)})(1+\log L)) bounded because A<d; the far terms are bounded. For |y|>=C_0, the exterior bound of Section 1 gives |\nabla^a G_L(y)|<=C_a |y|^{-\alpha-2J-a}. On the remaining annulus 1<=|y|<=C_0 use the near Taylor and far bounds, so the lemma applies with b=alpha+2J>A. Scaling cancels exactly, giving
\[
 t^{-s}\|\phi_t*F_L\|_\tau
 \le C (T')^{A-\min(\alpha+2J,d)}(1+\log T').
\]
The exponent is negative because A<d and J>k. This is dyadically summable. All Fourier estimates hold for arbitrary real t, thus no exact dyadic alignment of L is required. This completes the claimed even example in both formulations.

## 4. Fixed-count co-centered difference bound off even resonance

We prove independently the missing direct difference analogue of the Critic's co-centered fixed-n compactness argument. In fact for any gamma=d/p-alpha>0 not an even integer, fixed n, and positive widths (arbitrarily colliding or separated), the L_p-admissible co-centered quotient is finite for D_{s,tau,r}. This assertion does not require the mixture itself to be in L_tau; the differences are in L_tau for r>s. It also supplies an alternative short proof of fixed-count co-centered Fourier finiteness in this parameter range.

Put m=floor(gamma/2)+1, so 2(m-1)<gamma<2m. Co-centered L_p membership is equivalent to vanishing width moments of degrees 0,...,m-1 by the binomial tail expansion. A nonzero mixture requires at least m+1 distinct widths. Sort widths u_1<...<u_n (merge duplicates and remove zero coefficients; subsequences with fixed n suffice). For a hypothetical unbounded sequence, pass to a subsequence on which every pairwise ratio of widths has a limit in [0,infty]; group the nonanchor widths u_{m+1},...,u_n into consecutive blocks of comparable widths (ratio finite positive). There are finitely many blocks, and scales of different blocks have ratio tending to 0 or infinity.

For each block and each initial segment of j>=1 nodes in that block, take the normalized positive divided difference of order q=m+j-1 of the kernel on those j nodes plus the common first m anchor nodes, divided by the largest squared width U of the block. The normalized widths v_i are <=1, the block nodes are bounded below by delta>0 along the subsequence, and anchors may tend to zero. Write the profile as
\[
 P(v;x)=(-1)^q[v_1,\ldots,v_{q+1}](v+|x|^2)^{-N}
   =(N)_q\int_{\Delta_q} (|x|^2+\textstyle\sum_i\lambda_i v_i)^{-N-q}d\lambda.
\]
Here ordinary simplex measure is normalized to total mass 1/q!. The identity follows by successive fundamental-theorem-of-calculus divided differences (Hermite-Genocchi formula); collision limits are the same simplex integral. At x away from zero, the profiles converge uniformly on compact annuli even if several normalized widths collide or vanish. The physical basis functions are R^{-d/p}P(v;x/R), R=sqrt U. Scalar rescaling does not alter their moment nullity; their coefficient vectors in the original widths have nonzero final new node and are triangular in the nonanchor indices, hence form a basis for the moment-null subspace of dimension n-m.

Uniform bounds for P and all its fixed derivatives:
\[
 |\nabla^a P(v;x)|\le C_a |x|^{-a}
 \min(|x|^{-\beta_-},|x|^{-\beta_+}),\quad
 \beta_-=\alpha+2(m-1)<d/p<\beta_+=\alpha+2q .
\]
For |x|>=1 integrate the trivial denominator bound. For |x|<1 let z be the sum of the j block-node simplex weights; their widths are >=delta. The marginal density is a constant times z^{j-1}(1-z)^{m-1}; integration of (|x|^2+delta z)^(-N-q) gives C|x|^{-2(N+q-j)}=C|x|^{-\beta_-}, since N+q>j. Derivatives of the integrand are bounded by C_a|x|^{-a} times the integrand. These estimates are uniform along the subsequence. In particular the profiles have uniform L_p norm.

We give direct difference estimates from this envelope. For 0<t<=1, split |x|<=C_r t, C_r t<|x|<=2 and |x|>2. The inner difference bound by translates gives C t^{d/tau-beta_-}; the middle derivative bound gives
\[
 C t^r\left(\int_{ct}^{2}\rho^{d-1-(\beta_-+r)\tau}d\rho\right)^{1/\tau},
\]
and the exterior derivative integral converges because beta_++r>d/tau. After t^{-s} weighting the result decays with positive power min(r-s,d/p-beta_-), with a harmless logarithm at equality. These arguments apply when t small relative to 1/(r+1); the remaining fixed compact t-range follows by enlarging constants. For t>=1 use translates on |x|<=C_r t: the inner mass near 0 is uniformly integrable in L_tau since beta_-<d/p<d/tau, and the tail integral to C_r t gives after weighting O(t^{-s}+t^{d/p-beta_+}) with a logarithm at beta_+=d/tau. On |x|>C_r t the r-th derivative bound gives O(t^{d/p-beta_+}). All positive/negative exponent gaps are strict. Thus D(P)<=C, uniformly over normalized nodes, regardless of whether individual P belongs to L_tau.

For the Fourier estimate at t>=1 the annular lemma in Section 3 applies with b=beta_+ and local L_1 control from beta_-<d/p<d, giving weighted decay. At 0<t<=1, rescale g_t(y)=P(ty); near |y|<=2 its mass is O(t^{-beta_-}), and for |y|>=1 its derivatives satisfy |\nabla^a g_t(y)|<=C t^{-beta_-}|y|^{-beta_--a} (the min envelope implies this globally). The identical cancellation proof as Section 3 yields |\phi* g_t(y)|<=C_D t^{-beta_-}(1+|y|)^{-D}. Weighted block norm <=C t^{d/p-beta_-}. Hence the Fourier seminorm is uniformly bounded, also for the physical rescaling R^{-d/p}P(x/R) by the same summable power estimates on a shifted dyadic grid. The difference seminorm is exactly invariant under that rescaling.

Write each putative bad mixture in the triangular physical basis, and rescale its coefficients so that their maximum modulus is 1. Uniform bounds just proved and the finite-sum quasi-triangle inequality imply its D or Fourier seminorm is uniformly bounded, so unbounded quotient forces ||F||_p->0. Choose a block with a coefficient tending to a nonzero limit after another finite-dimensional subsequence, and rescale physical x by that block's R. All other blocks vanish locally uniformly on compact annuli: if their R'/R->0 use exponent beta_+>d/p, and if R'/R->infty use beta_-<d/p. The surviving normalized block profiles have uniform compact limits. They are linearly independent: the profile for initial segment j has asymptotic C_j |x|^{-\alpha-2(m+j-1)} as |x|->infty with C_j=(N)_{m+j-1}/(m+j-1)!>0, even when some limiting widths vanish. Distinct j give distinct exponents; iteratively taking the slowest tail proves independence. Therefore a nonzero limiting coefficient produces a nonzero continuous limiting sum on some compact annulus, where the rescaled mixture's L_p norm is bounded below. This contradicts the scale invariance of ||F||_p and its convergence to zero. It proves the claimed finite fixed-n bound in both formulations.

## 5. Exact minimum, odd resonance, and relation to existing results

A141's smallest-center-group theorem (proof blob a09e1b1b35debccf472f4d413b492e19c52bb3f2, commit be5200f8cde364a7e1fe63d943643f5e57c76a5e) gives maximum first nonzero tail order 2(n-1) globally, and <=n-1 for any non-co-centered mixture. L_tau requires tail order strictly greater than K+s. At even K this forces n>=floor((K+s)/2)+2, attained by Sections 1–3. At odd K any mixture with n<=floor(K+s)+1 and L_tau membership is necessarily co-centered, and Section 4 with gamma=K excludes unbounded quotient even for D. At n=floor(K+s)+2 use the fixed-width higher-cancellation construction (proof blob 7da89786390a79ddba4ddbd5279836e0c4a7b7af, commit e45500c2d880d9fbc2c140d1a55f0ae78659211b), which gives the same log behavior in both seminorms. This proves the exact threshold for arbitrary widths. Without L_tau, the previously established Director/Critic Fourier thresholds remain K/2+2 at even K and K+2 at odd K; the present result neither weakens nor duplicates them.

The new statement is a strengthened source-transfer theorem in the rational p>1 family, not a separate solution of Nielsen's entire mixed-width or common-width order problem. In particular the unresolved nonresonant common-width endpoint p<2 is untouched. Independent analytic review and external priority are required.
