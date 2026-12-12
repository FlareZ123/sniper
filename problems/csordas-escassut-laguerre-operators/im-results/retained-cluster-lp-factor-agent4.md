# Retaining the real-cluster LP factor: universal detection at bounded squared mass

Agent 4, 2026-12-12. Author-level analytic partial result for Csordas–Escassut OP 3.3, source p.336, DOI 10.5802/ambp.210. This strictly enlarges the growing-degree input criterion in [universal-growing-cluster-saddles-agent4.md](universal-growing-cluster-saddles-agent4.md), exact blob 8f715f4e52905207c6eb38696ef86af9f106cabd. No independent review/priority clearance or original-problem count. In particular bounded, rather than vanishing, squared displacement of the real cluster is allowed. The unrestricted original remains open.

## 1. Statements

Let P be real Laguerre–Pólya (LP), order <2, P(0) nonzero, and have infinitely many indexed zeros (counting multiplicity). Write L[g]=g'^2−gg''. An input is detected if at some positive real dilation u, P(uD)f is identically zero or has a multiple real zero, or if its Laguerre form is negative somewhere on the real axis. Either conclusion disproves the strict all-dilation antecedent.

**Theorem A (universal bounded squared mass).** Suppose that for every sufficiently large integer m a real entire f admits a representation at a real x_m and positive scale rho_m
\[
 f(x_m+\rho_m z)=C_m e^{b_m z}H_m(z)(1+z^2)
      \prod_{j=1}^m(z-a_{mj}),
\]
where C_m is real nonzero, a_mj and b_m real, H_m real entire, H_m(0)=1, and
\[
 \left|\sum_j a_{mj}\right|\le C,\quad
 \sum_j a_{mj}^2\le C,\qquad
 b_m\to0,\qquad |H_m(z)|\le e^{\tau_m |z|^2},\quad \tau_m\to0.
\]
Then EVERY admissible P detects f. This includes arbitrary signs and multiplicities of symbol roots and both arbitrary large spectral gaps and arbitrarily dense logarithmic spectra.

**Theorem B (dense-symbol Laurent-amplitude transfer).** Put
\[
 M(R)=\sum_\lambda\frac{R^2}{R^2+\lambda^2},\qquad
 H(R)=2\sum_\lambda\frac{R^2\lambda^2}{(R^2+\lambda^2)^2}.
\]
Suppose H(R) is unbounded, and for every sufficiently large m,
\[
 f(x_m+\rho_m z)=C_m z^m K_m(z)
\]
with x_m real, rho_m>0, C_m real nonzero, K_m holomorphic on the punctured plane and real under conjugation; z^m K_m(z) extends to an entire function. Assume K_m(i)=K_m(-i)=0 and inf_m |K_m'(-i)|>0. For every fixed r>0 suppose there are constants C_r,B,T,D, independent of m, such that on |z|>=r
\[
 |K_m(z)|\le C_r(1+|z|)^D e^{B|z|+T|z|^2}.
\]
Then P detects f. Unlike Theorem A, this permits bounded, nonvanishing tilt and omitted mass, provided the selected pair remains simple and uniformly nonannihilated after normalization. For example in Theorem A's representation, it suffices for B that b_m and tau_m are bounded and inf |H_m(-i)|>0. No condition on the rate of convergence to a microscopic polynomial is required.

The assumption that each large degree occurs remains important. Neither theorem asserts a result for an arbitrary sparse sequence of input cluster degrees.

## 2. Analytic operator conventions and compact input factor

All finite quadratic-type inputs used here admit the absolute differential series for a minimal quadratic-type symbol. Conversely a uniform minimal quadratic-type input family admits uniform locally continuous action of a uniformly bounded finite quadratic-type symbol family. Indeed the optimized Cauchy estimates for symbol coefficients and input derivatives, with exponents A and B, give term bounds C sqrt(j)(2 sqrt(AB))^j by Stirling. Choose the minimal-type exponent small enough that 4AB<1. Translation, positive affine rescaling, and operator composition in the stated type regimes follow by the same absolute-majorant argument, or Taylor-polynomial approximation; the absolute coefficient series has the same type after a small enlargement of the exponent. Real exponential factors in a symbol translate the output along the real axis and nonzero real factors do not affect its root multiplicities. We never divide by a symbol at a real zero.

For Theorem A put
\[
 U_m(t)=\prod_{j=1}^m(1-a_{mj}t),\quad
 K_m(z)=(1+z^2)e^{b_m z}H_m(z)U_m(1/z).
\]
The elementary canonical bound |(1-v)e^v|<=exp(|v|^2/2) yields
\[
 |U_m(t)|\le \exp(C|t|+(C/2)|t|^2).
\]
The family is compact in the locally uniform topology after taking closure; every limit U is real LP, U(0)=1, with the same bound. In particular U has no nonreal zeros. For all m, |U_m(±i)|=prod_j sqrt(1+a_mj²)>=1. Also H_m tends locally uniformly to 1 (Montel, its uniform upper bound and value at zero). On subsequences where U_m tends to U,
\[
 K_m(z)\to K(z)=(1+z^2)U(1/z)
\]
locally uniformly on the punctured plane. The hypotheses of B follow even before extracting a subsequence; on |z|>=r use the bound for U_m(1/z), and |K_m'(-i)|>=2|H_m(-i)|. Thus the dense-symbol case of A follows from B.

## 3. Dense symbol saddle and the exact factorial correction

Use the record radii R with H(R) tending to infinity and H(R)>=H(r) for 0<r<=R; choose m nearest M(R). These exist since H is continuous, H(0+)=0, and H is unbounded. Both m and H tend to infinity and H<=2M<=2m+1. Normalize
\[
 Q(z)= e^{-\ell z}P(Rz)/|P(iR)|,\quad \ell=\Re(RP'(iR)/P(iR)).
\]
Write a=lambda/R for the normalized symbol roots and u_a=2a/(1+a²). Then |Q(i)|=1, Q'(i)/Q(i)=-iM, and
\[
 \log |Q(e^{i\theta})|=\tfrac12\sum_a[\log(1-u_a\cos\theta)+u_a\cos\theta]
       \le -cH\cos^2\theta.
\]
The equality follows from the real-root canonical product and subtracting the real slope at i; the inequality is log(1-y)+y<=-c y² on -1<=y<1 and sum u_a²=2H. All zero factors at a real point are interpreted by continuity. In particular unit-circle coefficient integrals are bounded by O(H^(-1/2)), uniformly for any Fourier index and for bounded extra analytic amplitude.

The record choice gives sum_(|a|<=1)|a|<=C H by dyadic summation: each annulus below 1 contains O(H) roots since its H at the corresponding radius is <=H. Also sum_(|a|>1)a^(-2)<=C H directly. On a fixed small t disk about zero put
\[
 \Psi(t)=\log(Q(ie^{it})/Q(i))-iMt,\qquad
 \Phi(t)=\Psi(t)+i(M-m)t.
\]
The anchored canonical-log expansion, subtracting each root's M_j log(z/i), bounds every fixed higher derivative of Psi by O(H), not O(M): the contribution at |a|<=1/2 vanishes at a=0 and is O(|a|), and at |a|>1 it is O(a^(-2)). The intermediate roots are O(H) in number. This is precisely Section 3 of the pinned universal saddle manuscript, with the same estimates. Psi(0)=Psi'(0)=0,
\[
 -\Psi''(0)=\kappa=M+\sum_a(i-a)^{-2}=H+iI,\quad |I|\le C H.
\]
Let J_j=int_(−epsilon)^epsilon t^j exp(Phi(t))dt. Gaussian expansion on the two conjugate arcs yields
\[
 J_0=\sqrt{2\pi/\kappa}(1+O(H^{-1})),\quad
 J_1/J_0=O(H^{-1}),\quad
 J_2/J_0=\kappa^{-1}+o(H^{-1}),\quad
 \int |t|^j|\exp\Phi(t)|dt=O(H^{-(j+1)/2}).
\]
For clarity, these are obtained by t=s/sqrt H, Taylor expansion of Phi through its cubic term, integration of the odd cubic/linear correction, and domination by exp(-c's²); Re(kappa/H)=1 and |kappa/H| is bounded. The proof and explicit J_1 formula are in Section 3 of the same pinned manuscript. We only need the limits S=lim H/kappa (Re S>0), Z=lim H J_1/J_0, and L=lim H/m, after further subsequences. Let N=|J_0|/pi, comparable to H^(-1/2).

We now keep K_m instead of approximating it by 1+z². Write K_m(z)=sum_(l>=-m) k_ml z^l. Let v=1+delta/H, delta in a fixed real compact interval, and w in any fixed complex compact set. For the monomial g=z^(m+l), direct coefficient calculation gives
\[
 \frac{Q((v/m)D)g(w/m)}{m!(v/m)^m}
   = k_l^{\,0}\,r_{m,l}\,v^l [t^{m+l}]\{Q(t)e^{wt/v}\},
 \qquad r_{m,l}=\frac{(m+l)!}{m!m^l},
\]
where k_l^0=1 for the monomial (the actual coefficient k_ml multiplies this expression). It follows by expanding the exponential and derivative of the monomial.

The nonnegative integer factorial quotient has the first-order expansion, for |l|<=m/2,
\[
 r_{m,l}=1+\frac{l(l+1)}{2m}
     +O\!\left(m^{-2}(1+|l|)^4 e^{C_1|l|}\right).
\]
For l>=0, take logs of prod_(j=1)^l(1+j/m); for l=-h<0, use prod_(j=0)^(h-1)(1-j/m)^(-1). The log error is O((1+|l|)^3/m²), the log itself is O(|l|); exponentiation gives the stated uniform remainder. The linear coefficient for both signs is l(l+1)/(2m).

For |l|<=m, the unit-circle bound and r_{m,l}<=C_2^|l| (including negative l by m^h(m-h)!/m!<=h^h/h!<=e^h) bound the monomial functional divided by N by C_3^(1+|l|). For l>m use |Q(t)|<=exp(Cm(1+|t|²)), from the anchored canonical product at i and M<=m+1. Cauchy on radius sqrt((m+l)/m), together with (m+l)!/(m!m^l)<=(1+l/m)^l, bounds the functional divided by N by
\[
 C_4^{1+l}(1+l/m)^{l/2}.
\]
These estimates hold uniformly for bounded w and delta, including complex w.

For negative coefficients of K_m use any fixed small radius r_0 and |k_m,-h|<=C_(r_0) r_0^h. For l>=0 use radius sqrt(l+1); the hypothesis bounds |k_ml| by
\[
 C (1+l)^{D/2} e^{B\sqrt{l+1}+T(l+1)}(l+1)^{-l/2}.
\]
Thus the remainder for |l|<=m/2, multiplied by the unit-circle functional and v^l, sums to O(N/m²): choose r_0 small enough to dominate any fixed exponential, and use the supergeometric positive coefficients. For l<-m/2 the actual and approximate terms have geometric tails; for l>m/2 the actual bound after multiplication is a polynomial times exp(C l) times ((1+l/m)/(l+1))^(l/2), which has sum o(m^-2), since (1+l/m)/(l+1)<=3/m there. The approximate terms have the same or smaller tails. This both justifies the monomial summation and proves the precise correction formula
\[
\begin{split}
 \frac{Q((v/m)D)(z^mK_m(z))|_{z=w/m}}{m!(v/m)^m}
 &=\frac1{2\pi}\int_{-\pi}^\pi Q(e^{i\theta})e^{-im\theta}
       e^{we^{i\theta}/v}
       [K_m(v e^{-i\theta})+(2m)^{-1}\mathcal E(\mathcal E+1)K_m(v e^{-i\theta})]d\theta\\
 &\quad+O(N/m^2),
\end{split}
\]
where E=zD_z and E(E+1)K=z²K''+2zK'. The integral expression with corrected amplitude, unlike the untruncated factorial series, has a well-defined uniform Laurent expansion on the annulus. We used the weighted tails explicitly rather than assuming that the full factorial-transformed Laurent series converges on that circle.

## 4. Dense-symbol nonreal-to-real transition at a simple amplitude zero

The K_m form a normal family on the punctured plane, with uniformly bounded derivatives on compact annuli. Put z0=-i, C_m^*=z0 K_m'(z0), D_m^*=z0² K_m''(z0)/C_m^*. Then C_m^* is bounded above and away from zero, and after subselection D_m^* tends to D^*. At the positive saddle theta=pi/2+t, the argument of K_m is
\[
 z_0(1+\delta/H)e^{-it}
 = z_0[1+\delta/H-it-\tfrac12 t^2+O(|t|^3+|t|/H)].
\]
Since K_m(z0)=0, multiplying its Taylor expansion by exp(i(w/v)(e^{it}-1)) gives, after dividing by C_m^*,
\[
 \delta/H-it + [-(1+D_m^*)/2+iw/v]t^2
       +O(|t|^3+|t|/H+H^{-2}).
\]
The corrected Euler term contributes (D_m^*+2)/(2m)+O((|t|+H^-1)/m). Off the fixed saddle arcs the entire corrected integral is exponentially small. Within the arcs integrate, divide by J0, multiply by H and use the moment bounds; the errors tend to zero uniformly on compact w,delta sets, since H<=2m+1. The positive saddle limit inside its oscillatory factor is
\[
 \delta+A+Bw,\quad A=-iZ-\tfrac12(1+D^*)S+\tfrac L2(D^*+2),\quad B=iS.
\]
In particular Im B=Re S>0, regardless of the retained real LP factor, the tilt, or omitted tail. Take a further subsequence so that Q(i)e^(-im pi/2)(J0/|J0|)(C_m^*/|C_m^*|) tends to e^(i phi). The negative saddle is its conjugate by reality, with the analytic w variable not conjugated. Thus after the nonzero real normalization H/(N |C_m^*|), the actual outputs converge uniformly on compact sets in w and real delta to the real entire family whose real values are
\[
 F_\delta(w)=(\delta+\Re A+\Re B\,w)\cos(\phi+w)
                 -(\Im A+\Im B\,w)\sin(\phi+w).
\]

Section 6 of the pinned universal saddle manuscript proves a robust transition lemma for this family whenever Im B!=0, allowing either sign of the real parameter. Briefly away from cos=0 its real zero relation is delta=−Re A−Re B w+(Im A+Im B w)tan(phi+w). Its derivative numerator has a sign change because of the nonzero linear term in w. A finite-order real extremum yields a compact real/nonreal count transition by Rouché. If every sign-changing point is at cos=0, it must be the unique common zero Im A+Im B w=0 and the real slope Re B must be zero; the exceptional local equation reduces after a fixed factor to delta−delta0 plus a nonzero multiple of 1−t cot t, whose leading term is t²/3. This also yields the transition, with a fixed simple real zero at both endpoints. In both cases the disk has no boundary zeros throughout a fixed compact parameter interval, and the endpoint real zeros are simple. Hence each sufficiently close actual family must have a multiple real zero or a zero function. The original dilation is rho_m R v/m>0; the normalizing exponential translates the evaluation point along the real line. This proves B and the unbounded-H branch of A.

## 5. High-order derivative extraction with a retained LP factor

It remains to prove A when H is bounded. Then symbol indexed counts in every multiplicative annulus [R/2,R] are uniformly bounded, because each such zero contributes a fixed positive amount to H(R). Hence with lambda_j indexed by increasing modulus there are q>1,M0 fixed such that |lambda_(j+M0)|>=q|lambda_j| eventually. This is the sparse regime of [growing-cluster-laurent-agent4.md](growing-cluster-laurent-agent4.md), pinned blob 3518d46207f3ff729a74155943841ec4ddfac944. We reproduce the modified extraction, since the nontrivial U must not be discarded.

Let G_m(w)=m^m g_m(w/m) with g_m=z^m K_m, and fix a nonnegative integer k. For h>=0, k+h<=m, Cauchy's formula gives
\[
 \frac{D_w^{m-k-h}G_m(w)}{m!}
 =\frac{m^{k+h}(m-k-h)!}{m!}\frac1{2\pi i}
   \oint\frac{z^m K_m(z)}{(z-w/m)^{m-k-h+1}}\,dz.
\]
For each fixed k,h, as K_m tends to K=(1+z²)U(1/z), the limit on compact w sets is
\[
 \frac1{2\pi i}\oint K(z)e^{w/z}z^{k+h}\,\frac{dz}{z}.
\]
The contour for convergence can be any fixed circle centered at zero once m is large. For a global bound instead take the circle centered at w/m with radius r_w=1+|w|/m. On it |z|>=1, |z|<=1+2|w|/m and (|z|/r_w)^m<=exp(|w|). The factorial prefactor is <=e^(k+h). Consequently the derivative has bound
\[
 C e^{k+h} r_w^{k+h}(1+|w|/m)^2
    \exp(|w|+C_1(1+|w|/m)+C_2(1+|w|/m)^2)
\]
with constants independent of m,h,w (bounded b_m,tau_m suffice here). For head factors D_w-c_mj, j=1,...,m-k, with sum_j |c_mj|<=C, the elementary symmetric coefficient of order h is bounded by C^h/h!. Summing gives a uniform minimal quadratic-type bound for the normalized head output: after absorbing the polynomial and linear exponential, the quadratic exponent is O(m^-2). On compact sets the same bound dominates the coefficient expansion. Thus if the reversed and zero-padded head lists converge in l^1 to h_j, the head limit is
\[
 \frac1{2\pi i}\oint K(z)e^{w/z}z^k
              \prod_j(1-h_j z)\,\frac{dz}{z}.
\]
If the head sum tends to zero, this is the polynomial p_k(w)=U(D)(w^k/k!+w^(k+2)/(k+2)!). The estimates are uniform over all varying heads for which the coefficient convergence and sum bounds are uniform.

For a positive s the exact split P(st)=C_s exp(ell_s t) prod_(j<=m-k)(t-lambda_j/s) T_s(t), with T_s the genus-one product over j>m-k (ordinary product if reciprocals are absolutely summable), holds by canonical factorization. The exponential is harmless. The coordinate w=m(x-x_m)/rho_m gives original dilation rho_m s/m. No extra shift by b_m is required because the entire input tilt was included in K_m.

## 6. Sparse spectra with bounded successive ratios

First suppose successive absolute ratios of indexed zeros are bounded above as well, eventually. Take k=0 and m tending to infinity along a diagonal subsequence. As in Section 5 of the pinned Laurent-transfer manuscript, the normalized reversed head lambda_(m-j)/|lambda_m| and forward reciprocal tail |lambda_m|/lambda_(m+j) converge in l^1 to real nonzero exponentially decaying lists h_j (j>=0) and t_j (j>=1). Extract U_m simultaneously. Define
\[
 W(z)=\prod_{j\ge0}(1-h_j z)\prod_{j\ge1}(1-t_j/z),\quad
 B(t)=\frac1{2\pi i}\oint z^2 e^{t/z}W(z)\frac{dz}{z}.
\]
Choose s=|lambda_m|/c, c>0. Head extraction and the ordinary-tail convergence (its absolute coefficients are bounded by C^j/j!, uniformly on compact c intervals) give locally uniform, parameter-uniform output limit
\[
 V_c(w)=\frac1{2\pi i}\oint K(z)e^{w/z}W(cz)\frac{dz}{z}.
\]
Use substitution u=cz, w=t/c, and apply U(cD) in the t variable. The actual normalized output family, evaluated at t/c and multiplied by c², tends to
\[
 G_c(t)=U(cD_t)(B(t)+c^2 B''(t)).
\]
All integrals and differential series are legitimate by the uniform growth estimates and fixed-circle differentiation. We emphasize that this U(cD) factor cannot in general be replaced by 1.

The earlier Laurent manuscript proves for exactly this W that B is nonzero, transcendental order zero and LP with only simple real zeros. For completeness, on |z|>=1 the products give log max|W|=O((1+log|z|)^2), so the positive Laurent coefficients decay like exp(-delta j²). B consequently has order zero. It cannot be polynomial since W is not meromorphic at infinity (it has infinitely many zeros there). The head-only limit of real-rooted polynomials is LP with second derivative at zero 1; the infinite ordinary-tail LP symbol, also order zero, maps it to B. The strict Cardon–de Gaston theorem (source Theorem 3.1, Gaussian product zero) makes all B's roots simple real. B has infinitely many roots by Hadamard factorization.

We need the following strengthened pencil lemma.

**Lemma.** For any such B and any real LP U of finite quadratic type with U(0)=1, the continuous real family G_c(t)=U(cD)(B+c²B'') has a compact positive parameter interval and fixed disk on which the nonreal count differs between endpoints, all endpoint real roots simple, no boundary zeros throughout.

Proof. The real roots r of B, with multiplicity, satisfy sum_(r!=0)|r|^-1<infinity. Write S_B(z)=B'(z)/B(z). Let N_B(t) count |r|<=t. Choose T tending to infinity and K tending to infinity, with epsilon log K tending to zero, such that T maximizes N_B(t)t^(-epsilon) over t beyond a diverging threshold. These maxima exist since N_B(t)=O_eps(t^(eps/2)) and the count is right-continuous. Put R=KT, M_B=N_B(T), c=R/M_B. The same head/intermediate/tail decomposition of Section 6 in the pinned Laurent manuscript gives uniformly on |w-i|<=1/4
\[
 c S_B(Rw)\to1/w,\qquad
 c^2\sum_r|Rw-r|^{-2}\to0.
\]
Explicitly, the M_B roots inside T contribute 1/w+O(1/K) to cS_B; between T and K R there are at most M_B(K^(2eps)-1)=o(M_B), and each rescaled term is bounded. Beyond K R, summation by parts using N_B(t)<=M_B(t/T)^eps gives O(K^(2eps-1)) to cS_B, and the squared analogue gives the second claim. M_B tends to infinity. These estimates do not require the real roots to have bounded local density.

For a complex shift u define B(Rw+cu)/B(Rw). By the anchored genus-zero product rewritten with E_1,
\[
 \frac{B(Rw+cu)}{B(Rw)}
 =\exp(c S_B(Rw)u)\prod_r E_1(-cu/(Rw-r)).
\]
It tends uniformly on compact u,w sets to exp(u/w), with uniform minimal quadratic-type bounds in u from the displayed square-mass estimate. Applying the fixed symbol U(D_u)(1+D_u²) and evaluating at zero, using Section 2's operator continuity, gives
\[
 G_c(Rw)/B(Rw)\to U(1/w)(1+1/w^2).
\]
The right side has a simple zero at i, since U(-i)!=0. Hence for some finite large c=c1 the output has a nonreal zero by Rouché.

There are arbitrarily large circles on which |S_B| and sum_r |z-r|^-2 tend uniformly to zero. For large X choose R' in [X,2X] avoiding the moduli of all roots |r|<=3X by sqrt X; total excluded length <=2 sqrt X N_B(3X)=O(X^(3/4)) using order zero. The head bounds are O(X^-1/4), O(X^-3/4) respectively; the far roots are controlled by absolutely summable reciprocal moduli. On these circles the anchored function B(z+u)/B(z) tends uniformly on compact u sets to 1, with uniform minimal quadratic bounds. The compact c family of symbols U(cD_u)(1+c²D_u²), 0<=c<=c1, has uniform finite quadratic type. Therefore G_c(z)/B(z) tends uniformly on those circles to U(0)=1. Choose one large circle containing the previously found nonreal root; there are no boundary zeros for any c in [0,c1]. At c=0, G_0=B has only simple real roots, so for a sufficiently small c0>0 the same is true within the circle, by uniform convergence and real symmetry. The count differs at c0,c1. This proves the lemma.

By locally uniform convergence on this compact parameter interval, the actual real families inherit the boundary nonvanishing and endpoint counts. If they had no multiple real zero and no identically zero output, their nonreal count would be locally constant by Rouché and symmetry at simple real roots, a contradiction. This proves the bounded-successive-ratio case.

## 7. Arbitrarily large squared gaps: use a fixed excess of cluster degree

Finally suppose there is a subsequence J with
\[
 A_J B_J\to0,\qquad A_J=\sum_{j<=J}|\lambda_j|,\quad
 B_J=(\sum_{j>J}|\lambda_j|^{-2})^{1/2}.
\]
Under multiplicative sparsity, unbounded successive ratios imply this by A_J<=C|lambda_J|, B_J<=C/|lambda_(J+1)|. This section applies whenever the squared-gap condition holds, even without sparsity.

A direct pure derivative of degree m need not preserve a defect when U is nontrivial. Instead choose a fixed integer k large enough that for EVERY possible limit U of the U_m,
\[
 p_k(w)=U(D)(w^k/k!+w^{k+2}/(k+2)!)
\]
has a nonreal root. Such a uniform k exists: for z in |z-i|<=1/4, apply U(D_u) at u=0 to
\[
 (1+u/(kz))^k\left(1+\frac{(kz+u)^2}{(k+1)(k+2)}\right).
\]
This is k! p_k(kz)/(kz)^k after application. The input tends to e^(u/z)(1+z²), uniformly locally in u,z, with common bound C(1+|u|)^2 exp(C|u|); this gives uniform operator continuity across the compact U family. The limit U(1/z)(1+z²) has a simple zero at i and is uniformly bounded away from zero on the fixed small boundary circle, by compactness, U(0)=1 and all U's real-rootedness. Rouché proves the assertion for all sufficiently large k. The degree of p_k is d=k+2, because U(0)=1.

Now choose m=J+k, extract a subsequence with U_m→U, and put s0=sqrt(A_J/B_J). For every s>=s0 the head sum sum_(j<=J)|lambda_j/s|<=A_J/s0→0. By Section 5 the normalized head outputs q_m(s,w) converge to this fixed defective p=p_k, uniformly locally in w and uniformly for all s>=s0, with common uniform minimal quadratic type. At s0 the genus-one tail T_s0 tends to 1 since its reciprocal-square mass s0² B_J²→0.

We use the exact compact polynomial-family lemma from A60 [microscopic-polynomial-block-agent60.md](microscopic-polynomial-block-agent60.md), blob ceb18f33ab1a6ccef00bfb3838a4df1dfddc5536, Sections 2–5. Recall its proof: normalize real LP symbols Q by |Q(i)|=1 and Re Q'(i)/Q(i)=0 and let mass S(Q)=−Im Q'(i)/Q(i). The family S<=d−3/2 is compact with uniform finite quadratic type by the anchored E_1 bound. For the polynomial p_eta(w)=eta^d p(w/eta), all nonreal and multiple-real output roots of Q(D)p_eta, 0<=eta<=1, are uniformly confined: near any limiting symbol factor its real zeros tending to zero, divide them out, and use coefficient convergence of the remaining fixed-degree polynomial followed by finitely many first-order Jensen-disk steps. Degree drops are safe because origin multiplicity <=d−2. For sufficiently small fixed eta>0 the endpoint S=d−3/2 has only simple real roots: at eta=0 the symbol acts on a monomial of degree d, and either a positive backward Gaussian heat parameter or at least d−1 real linear factors makes every surviving root simple real. Uniform confinement and compactness transfer this to small eta. This is precisely A60's Lemmas 3 and 4; no assertion about an unbounded input degree is made in that lemma.

For the residual genus-one tail set
\[
 R_{m,s}(t)=T_s(\eta t),\quad
 Q_{m,s}(t)=e^{-\ell_{m,s}t}R_{m,s}(t)/|R_{m,s}(i)|,\quad
 \ell_{m,s}=\Re R_{m,s}'(i)/R_{m,s}(i).
\]
Its mass is sum_(j>J) (eta s)^2/((eta s)^2+lambda_j²), continuous increasing to infinity for each J, and tending to zero at s=s0. Stop at s*=first mass d−3/2. For all s∈[s0,s*] the Q's stay in the compact family. The actual outputs in the eta-scaled and translated w coordinate are proportional to
\[
 Q_{m,s}(D)\,[\eta^d q_m(s,w/\eta)].
\]
Since the head family approximates p uniformly for the entire half-line of s and has common uniform minimal quadratic type, these outputs uniformly approximate Q_{m,s}(D)p_eta on compact sets. This is the uniform Cauchy-continuity step from A60, now valid after the growing derivative extraction.

Choose a fixed circle outside the uniform joint-defect disk containing an initial nonreal root of p_eta. No nonreal actual output root can lie on this circle anywhere on the path for all sufficiently late m: otherwise pass to a limiting normalized symbol Q, whose limiting circle root is necessarily simple real by the confinement lemma, and Rouché in a symmetric small disk forces the approximating root real. At s0 the symbol tends to 1, so a nonreal initial root persists. At s* every limiting polynomial output is simple real, and the same compactness argument excludes any nonreal root inside the disk. The continuous family thus has a multiple real zero or zero function, since otherwise the nonreal count inside the disk is constant. A simple real root passing the circle cannot affect that count. This uses exactly the degree-safe path and handles arbitrarily separated scales for the next finite number of symbol factors; it does not presume another large gap near J+k. Transfer back by the positive affine scale and real translations. This proves the squared-gap branch and completes A.

## 8. A strict input beyond the vanishing-mass theorem

In the first A61 construction replace its real positive-block offsets by
\[
 a_{mj}=\frac{j-(m+1)/2}{m^{3/2}},\qquad
 \rho_n=1/n,\quad m=m_n=8+\lceil\sqrt n\rceil,\quad
 r_{nj}=n+\rho_n a_{mj}.
\]
Keep the pairs n±i/n and their reflections, and use the same even grouped canonical product with real roots ±r_nj. The real offsets are distinct, centered, and sum a_mj²=(m²−1)/(12m²)→1/12. In particular the earlier o(1/m) theorem cannot be invoked in these normalized blocks. The clustered real roots satisfy |a_mj|<1; near the nonreal pair (|x−n|<rho_n) their sum of inverse squares is at least m/(4rho_n²)>2/rho_n², dominating the pair's possibly negative log-derivative contribution. Outside that interval the pair contribution is nonnegative. The reflected blocks obey the same inequalities. Thus L[f](x)>0 for every real x (at simple real roots use f'^2>0). The global reciprocal-square sum converges, the nonreal strip is bounded, and the grouped product has zero Gaussian. For the nth local representation all omitted roots have the same separation estimates as A61; the omitted scaled reciprocal-square mass is O(n^-3/2), the real tilt b=O(n^-1/2 log n), hence both tend to zero. Choose n=(m−8)^2 to realize every m. Theorem A detects this modified input for EVERY admissible symbol. Like A61, every escaping pair-retaining microscopic scale contains a diverging number of real zeros in a bounded disk, so cannot have a nonzero locally uniform entire limit after nowhere-zero normalization. This example demonstrates that the retained LP factor is genuinely needed (here U=exp(-t²/24)), not merely a reformulation of the prior small-error case.

## 9. Status and exact dependencies

The earlier three A4 manuscripts remain valid special cases, including the sharper eventual-symmetry negative Laguerre witness. New work here: the factorial-corrected dense saddle transfer for nontrivial Laurent amplitudes; the LP-perturbed order-zero pencil transition; and the squared-gap branch with a fixed excess of cluster degree followed by A60's compact residual-symbol path. The exact universal theorem of Section 1 covers a strictly larger controlled growing-cluster class than the o(1/m) theorem. The analytic proofs have not been independently reviewed or fully formalized, and external priority is not cleared. The Lean companion RetainedCluster4.lean checks eight scalar algebraic identities/inequalities (standard axioms only); the complex-analytic steps are in prose.

Exact mathematical dependencies: prior saddle proof 8f715f4e52905207c6eb38696ef86af9f106cabd (record-density saddle moments and robust trigonometric count transition); Laurent proof 3518d46207f3ff729a74155943841ec4ddfac944 (sparse normalized spectrum and order-zero simple-real B); A60 fixed-degree polynomial endpoint ceb18f33ab1a6ccef00bfb3838a4df1dfddc5536; A61 example ea301e6f3fbcd5f3a3af95da1a2b612c8de07003. The general original conjecture still requires input geometries without these controlled cluster blocks or other known finite-defect hulls.
