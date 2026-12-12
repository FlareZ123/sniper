# Bounded translation hulls and winding transfer: full finite-exponential-type detection at positive curvature

Agent 96, 2026-12-12. **New author-level companion to Csordas–Escassut OP 3.3, not a complete original solution.** The previous [A96 narrow-core theorem](thin-defect-detection-agent96.md) handles vanishing-height infinite defects. Here their heights need not tend to zero; there is no restriction on periodicity, spectral representation, uniform local zero density, or spacing of the input. Instead, any input of finite exponential type is detected by every nonzero-constant, positive-curvature zero-Gaussian LP symbol. The proof uses a bounded winding transfer between normalized translation hulls, not an assertion of uniform compact confinement of all nonreal roots.

## 1. Statements

Use S(A), LP, P_mu(t)=P(mu t), F_mu=P_mu(D)f, and L[u]=(u')²-uu'' as in the [preceding theorem](thin-defect-detection-agent96.md). The symbol P is nonzero real LP with zero Gaussian coefficient and P(0)≠0. Assume every F_mu, mu>0, is nonzero with all real zeros simple (in particular the strict Laguerre source antecedent implies these conditions).

Say f has two bounded translation hulls if there exist sequences x_n^+→+∞ and x_n^-→−∞ with f(x_n^±)≠0 for which
\[
 h_n^\pm(z)=f(x_n^\pm+z)/f(x_n^\pm)\longrightarrow h^\pm(z)
\]
locally uniformly, with a common estimate |h_n^\pm(z)|≤C exp(B|z|²), some finite B,C. Necessarily h^\pm(0)=1. Put H_mu^\pm=P_mu(D)h^\pm, defined also for complex mu by the absolute mixed-series calculus.

**Theorem A (bounded winding transfer).** Suppose f∈S(A) has two bounded translation hulls. If there is M>0 such that F_M has finitely many nonreal zeros and both H_M^\pm are nonzero entire functions, then f has finitely many nonreal zeros. In fact there are delta>0 and K<∞ for which N_nonreal(F_mu)≤K for every 0<mu≤delta. The theorem uses only nonannihilation and simplicity of the real zeros for all mu in (0,M], not strict log concavity away from the real zeros. If P has infinitely many zeros, A50's full LP* detection theorem then rules out every non-LP input satisfying the all-positive-mu simplicity/nonannihilation hypothesis.

**Theorem B (bounded hulls for every finite-exponential-type S(A) input).** Let |f(z)|≤C exp(T|z|) with C,T finite. Then f has two bounded translation hulls. In fact one can choose sequences of real centers x_n^± tending to the two infinities with f(x_n^±)≠0 and
\[
 |L_f(x_n^\pm)|+\sum_{r\in Z(f)}|x_n^\pm-r|^{-2}\le C_0
 \qquad (L_f=f'/f),
\]
where the root sum includes the origin with multiplicity. For minimal exponential type both quantities can be chosen to tend to zero, in which case h^\pm=1.

**Corollary C (detection).** Let P have strictly positive logarithmic curvature
\[
 m(P)=\inf_{x\in\mathbb R:P(x)\ne0}\sum_{\lambda\in Z(P)}(x-\lambda)^{-2}>0 .
\]
Then every f∈S(A) having two bounded translation hulls and satisfying the strict Laguerre antecedent is in LP. In particular this holds for every finite-exponential-type f∈S(A), even with infinitely many nonreal zeros of fixed positive height. Every non-LP such input encounters a zero output or a multiple real output zero for some positive mu. The zero-output alternative cannot occur for infinite-zero inputs, by A96 exact strip-kernel Theorem A.

The exact original question is Csordas–Escassut, Ann. Math. Blaise Pascal 12 (2005), 331–345, OP 3.3 p.336. The earlier finite exponential sum, polynomial-envelope and bandlimited/sine-type theorems permit arbitrary infinite-zero symbols (including m=0) in their respective subclasses. This companion does not supersede that stronger symbol scope; it removes their special input restrictions at positive curvature. No additional original-problem count.

## 2. Analytic family and winding preliminaries

For a fixed compact set of complex mu, P(mu t) has uniformly arbitrarily small quadratic type because P has zero Gaussian coefficient. The Cauchy estimate in [thin-defect theorem, §2](thin-defect-detection-agent96.md) proves that H_mu and F_mu are entire jointly in (mu,z), and that
\[
 \frac{F_\mu(x_n^\pm+z)}{f(x_n^\pm)}
   =P_\mu(D)h_n^\pm(z)\longrightarrow H_\mu^\pm(z)
\tag{1}
\]
locally uniformly in both variables with derivatives. Indeed a single finite quadratic-type bound on the h_n and their local limit is enough for the mixed derivative majorant, by making the symbol's type bound arbitrarily small. For real mu, F_mu is real entire and either zero or has its zeros in |Im z|≤A, by the elementary strip preservation proof in that same §2 (real linear factors, real translations, and canonical approximation). In particular all F_mu on the real parameter interval in A, and also F_0=P(0)f, are zero-free on the two lines Im z=±Y for any fixed Y>A. Each h^\pm is real, nonzero, and zero-free there by Hurwitz.

Two elementary winding facts will be used. A continuous nonvanishing plane curve whose one real component has at most k distinct zeros has endpoint argument difference of magnitude at most (k+2)pi: partition at those zeros, and on each remaining interval the argument lies in an interval of width pi. Only the net argument change is asserted, not a total-variation bound. Next, for a real entire U all of whose real zeros are simple, W=U+i U' is nonzero on the real line. Its lifted argument at a zero of U has derivative
\[
 \frac{UU''-(U')^2}{U^2+(U')^2}=-1 .
\]
Thus every crossing of the imaginary axis occurs clockwise. Between consecutive crossings the argument stays in a half-plane of width pi, so consecutive crossings differ by a clockwise half turn. On an interval with nonzero U at both endpoints the real-zero count (distinct equals multiplicity) is therefore minus the net argument change of W divided by pi, up to absolute error at most 2. These facts do not require monotonicity of the curve between crossings. They are the winding mechanism used in A44's [translated-Laguerre proof](../../csordas-escassut-translated-laguerre/im-results/winding-density-agent44.md), now applied to an arbitrary differential family and two independent hulls.

## 3. Proof of winding transfer

Choose Y>A. Since h^\pm and H_M^\pm are nonzero entire, select real shifts s^\pm∈[-1,1] avoiding real projections of their zeros on the compact rectangle [-1,1]×[-Y,Y]. (There are finitely many such zeros.) Then h^\pm and H_M^\pm have no zero on the vertical segments s^\pm+i[-Y,Y]. Choose delta>0 small, less than M, so H_mu^\pm is uniformly bounded away from zero there for 0≤mu≤delta, by continuity and H_0^\pm=P(0)h^\pm. The same holds for the fixed mu=M. Let
\[
 l_n=x_n^-+s^-,\qquad r_n=x_n^++s^+ .
\]
Equation (1) now implies that, for every sufficiently large n, the z-rectangle with sides l_n,r_n and heights ±Y is boundary-zero-free for F_mu at 0≤mu≤delta and at mu=M. On each vertical z-side at those parameters the net argument variation of F_mu is bounded by an absolute constant independent of n,mu: divide by the real nonzero f(x_n^±) and use (1), the uniform lower bound on the side, and uniform upper bound for the z-derivative to bound |F_mu'/F_mu| on its fixed-length segment.

We require two uniform parameter-side winding estimates, which also handle any parameter values where a limiting hull output is identically zero. There is no assumption of uniform nonvanishing of the normalized family in mu.

**Real side.** For either choice of sign, the real-on-real entire parameter functions
\[
 u_n^\pm(\mu)=F_\mu(x_n^\pm+s^\pm)/f(x_n^\pm)
\]
converge locally uniformly in complex mu to H_mu^\pm(s^\pm). At mu=0 the limit is P(0) h^\pm(s^\pm)≠0, by the choice of s. Therefore this limit is a nonzero entire function of mu. Choose a complex disk about 0 of radius >M avoiding its zeros on the boundary. Rouché gives a uniform finite bound on the number of zeros of u_n^\pm in [0,M], including multiplicities. On the real parameter side, W(x,mu)=F_mu(x)+i F_mu'(x) is nonzero for mu>0 by simplicity and nonannihilation. Its real component, divided by the fixed f(x_n^\pm), is u_n^\pm. The first winding fact bounds the argument change of W along either side x=l_n,r_n from any mu_0∈(0,delta] to M by a common finite constant.

**Upper side.** Similarly let v_n^\pm(mu)=F_mu(x_n^\pm+s^\pm+iY)/f(x_n^\pm). Its limit v^\pm(mu)=H_mu^\pm(s^\pm+iY) is nonzero at mu=0. Choose a fixed angle theta^\pm such that Re(exp(-i theta^\pm) v^\pm(0))≠0. For complex mu the real-component extension
\[
 c_n^\pm(\mu)=\tfrac12\left(e^{-i\theta^\pm}v_n^\pm(\mu)
                 +e^{i\theta^\pm}\overline{v_n^\pm(\bar\mu)}\right)
\]
is entire, and its limit is nonzero at 0. On real mu it is the real part of the rotated v_n^\pm. The same disk/Rouché bound controls its zeros on [0,M]. Since F_mu is nonzero on the upper line for every real mu in [0,M], the first winding fact bounds the parameter-side argument changes of F_mu(l_n+iY) and F_mu(r_n+iY) over any [mu_0,M], uniformly in n and 0<mu_0≤delta. The fixed rotation and real normalization do not affect net argument changes.

For any such mu_0 write R_n(mu) for the real-root count in (l_n,r_n) and T_n(mu) for the total root count in the z-rectangle, at mu=mu_0,M. Let B_n(mu) denote the net argument change of W(x,mu) as x runs from l_n to r_n. Since W is continuous and nonzero on the contractible (x,mu)-rectangle [l_n,r_n]×[mu_0,M], its boundary winding is zero. The real-side bounds give
\[
 |B_n(M)-B_n(\mu_0)|\le C_1.
\]
At either endpoint all real zeros are simple, so the second winding fact shows |R_n(mu_0)-R_n(M)|≤C_1/pi+4. All constants here and below are independent of n and mu_0.

Let A_n(mu) be the net argument change of F_mu(x+iY) as x runs from l_n to r_n. This function on the (x,mu)-rectangle is also continuous nonvanishing, so the upper-side parameter bounds give
\[
 |A_n(M)-A_n(\mu_0)|\le C_2 .
\]
By conjugation the bottom horizontal contribution to the positively oriented z-rectangle is -A_n(mu); the top traversed backwards also contributes -A_n(mu). The vertical z-side variations at mu_0,M are uniformly bounded as already proved. Thus the argument principle at those endpoints gives 2pi T_n(mu)=-2 A_n(mu)+V_n(mu) with |V_n(mu)|≤C_3. In particular |T_n(mu_0)-T_n(M)|≤(C_2+C_3)/pi.

Every nonreal zero in the rectangle is counted by T_n-R_n, since the real zeros are simple at mu_0 and M. We obtain
\[
 T_n(\mu_0)-R_n(\mu_0)
 \le N_{\rm nonreal}(F_M)+(C_1+C_2+C_3)/\pi+4 .
\tag{2}
\]
This bound is uniform in 0<mu_0≤delta and large n. Because l_n→−∞ and r_n→+∞ and the entire family is strip-preserving, any finite collection of nonreal zeros of F_mu0 is eventually contained in the rectangle. Equation (2) bounds the full count independently of mu_0. Let mu_0→0; locally uniformly F_mu0→P(0) f. Any finite collection of nonreal input zeros, with multiplicity, persists in small disjoint off-real disks by Rouché. Thus f has finitely many nonreal zeros. This proves A.

Notably the transfer works even if a substantial number of roots cross the vertical sides at intermediate parameter values. It only compares winding along the two parameter boundary curves where nonvanishing is guaranteed (W on the real line, F above the strip); zeros of an individual component are counted via a nonzero analytic limit at mu=0. This avoids the false inference of no escape from a mere uniformly bounded strip.

## 4. Every finite-exponential-type input has good centers

Let n(R) count all indexed roots of f in |z|≤R. Jensen's formula, after factoring the origin zero, gives n(R)=O(R) from log M_f(R)=O(R). Here and below R can be chosen to avoid the finitely or countably many root moduli on the relevant circles. The Gaussian coefficient of f must be zero: along z=iR, for |r|≤2R the factors |1-iR/r| are bounded below by 1/4 for R>2A, because |r-iR|≥R-A. Their total log modulus is bounded below by -O(n(2R))=-O(R), and their conjugation-symmetric linear compensators have total real part zero on iR. For |r|>2R, the absolute log-modulus of E_1(iR/r) is bounded by C R²/|r|². The count n(R)=O(R) implies by dyadic summation that
\[
 R\sum_{|r|>cR}|r|^{-2}=O(1)
\tag{3}
\]
for fixed c>0. Hence log|f(iR)|≥gamma R²−O(R) (the real linear exponent has modulus one on the imaginary axis and the origin power is harmless). Finite exponential type forces gamma=0.

We also need bounded truncated canonical slopes
\[
 b_R=b+\sum_{0<|r|\le R} 1/r .
\tag{4}
\]
The sum is real by conjugation. The first cosine Fourier coefficient of log|f(Re^{i theta})| gives exactly
\[
 b_R-\sum_{0<|r|\le R}\Re(r)/R^2
   = \frac{1}{\pi R}\int_0^{2\pi}\log|f(Re^{i\theta})|\cos\theta\,d\theta.
\tag{5}
\]
For a root inside the circle, expand log|1-z/r| as log(R/|r|)+log|1-(r/R)e^{-i theta}|: its first cosine coefficient is -Re(r)/R, while its exponential correction contributes R Re(1/r). For a root outside the circle the log factor's first harmonic cancels its correction. Canonical tail convergence allows termwise Fourier integration; finitely many inside roots present no issue. The constant and origin power have no first harmonic. Jensen's formula lower-bounds the mean log modulus by a fixed constant for R≥1; its positive part is O(R) by exponential type, so the integral of the absolute log modulus is O(R). Together with n(R)=O(R), (5) proves b_R=O(1). We only use radii with no boundary roots. If f has minimal exponential type, the same Jensen argument gives n(R)=o(R), the absolute log integral is o(R), and (4) tends to zero; also (3) becomes o(1).

Fix Y>A+1. For a finite multiset r_j of N roots below the line Im z=Y, put H(z)=sum_j 1/(z-r_j). The weak-type bound of A44's translated-Laguerre proof is
\[
 \operatorname{meas}\{x\in\mathbb R: |H(x+iY)|>K\}
 \le 2\pi N/(K\log 2)\qquad(K>0).
\tag{6}
\]
For completeness, Im H≤0 on and above the line; J(z)=log(1+i H(z)/K) has an analytic principal branch there, with Re J≥0. Cauchy's theorem over a large upper semicircle centered iY gives the integral of Re J along the line equal to pi N/K, using J(z)=iN/(K z)+O(|z|^{-2}) on the large arc (the finite multiset is fixed for this contour limit). The integrand at |H|>K is at least (log 2)/2, by |1+iH/K|²≥1+|H|²/K². This proves (6).

For a large test scale R let H_R(z) sum 1/(z-r) over all |r|≤4R, including origin multiplicity, and put S_Y(x)=sum_r |x+iY-r|^{-2}. On x∈[R,2R] (and likewise [-2R,-R]), the integral of S_Y is O(R): every near root's full-line integral is at most pi/(Y-A), and the far sum is O(R sum_{|r|>4R}|r|^{-2}) after integration. By (6), the set |H_R|>K has measure ≤R/8 for fixed sufficiently large K; by Markov's inequality, S_Y>K also has measure ≤R/8, increasing K if necessary. Finally exclude all real centers within delta of the real projection of a root, for a fixed sufficiently small delta>0. Only roots with |r|≤4R can have such projections intersecting the test interval for R large (the strip height is bounded); their number is O(R), so the excluded measure is at most R/4. The union of these three exceptional sets cannot exhaust either interval. Choose a center x in each with
\[
 |H_R(x+iY)|\le K,\quad S_Y(x)\le K,\quad |x-\Re r|>\delta\text{ for every root }r .
\]
On that center L_f(x+iY)=b_{4R}+H_R(x+iY)+tail, where the canonical tail is bounded in modulus by O(R sum_{|r|>4R}|r|^{-2})=O(1). Thus its slope is uniformly bounded. Every |x-r|≥delta and |x+iY-r|≤(1+Y/delta)|x-r|, so
\[
 S(x):=\sum_r|x-r|^{-2}\le (1+Y/\delta)^2 S_Y(x)=O(1),\qquad
 |L_f(x)-L_f(x+iY)|\le Y\sqrt{S(x)S_Y(x)}=O(1).
\]
The second inequality follows by subtracting the canonical expansions and Cauchy–Schwarz. This gives the two bounded slope/mass sequences claimed in B.

The exact translated canonical product ratio, at any real zero-free center, is
\[
 \frac{f(x+z)}{f(x)}=\exp(L_f(x)z)
      \prod_{r\in Z(f)} E_1(z/(r-x)).
\tag{7}
\]
It follows from factor ratios and convergence of the reciprocal-square sums; the origin factors are included as ordinary indexed roots. By |E_1(w)|≤exp(|w|²/2), the modulus of (7) is ≤exp(|L_f(x)||z|+S(x)|z|²/2). Uniform bounds on slope and mass give a common finite quadratic-type bound. Montel and a subsequence on each side yield h^\pm with h^\pm(0)=1, proving B.

For minimal type the preceding estimates improve: n(4R)/R→0; (6) and the mean S_Y=o(1) select a simultaneous good point with |H_R|+S_Y→0 (take thresholds tending to zero sufficiently slowly). The truncated slope (4) and tail (3) also tend to zero. Since S_Y→0, every |x+iY-r|→∞ uniformly in the root index, so eventually |x-r|≥|x+iY-r|/2. Thus S(x)≤4 S_Y→0 and L_f(x)→0. In (7) the canonical product tends to 1 locally uniformly: for fixed |z|≤D, all |z/(r-x)|≤D sqrt(S(x))→0, and the total absolute logarithmic remainder is O(D² S(x)). This proves the final assertion of B.

The same hull condition holds for arbitrary S(A) whenever two sequences have bounded real logarithmic slope and reciprocal-square mass (even with a positive Gaussian coefficient gamma): formula (7) then has the additional factor exp(-gamma z²), absorbed into the same finite-type bound. We do not assert that every S(A) input admits such sequences.

## 5. Positive curvature and the remaining frontier

For positive m(P), the independently verified A82 [Cardon curvature theorem](../../cardon-zero-strip-contraction/im-results/curvature-classification-candidate-agent82.md), exact blob 39f1009114e5339ac576123ed208997d7ac34b9c, gives square-width contraction at least mu²m(P)/3. Consequently for every M large enough that M²m(P)/3>A², F_M is LP or zero; the strict antecedent excludes zero. For each of the two hulls H_mu^\pm(0) is an entire function of mu with value P(0)≠0 at 0. Its zero set is discrete. We may choose such a large M outside the union of those two discrete zero sets, so both H_M^\pm are nonzero entire functions. Theorem A applies with zero nonreal count at M and proves f∈LP*.

The already established [A50 LP* theorem](full-lpstar-residue-detection-agent50.md), exact proof blob f0c53ca1a5bad70fc0b559d00e800e8ed08560ab (independent mathematical ACCEPT by A15), then gives f∈LP because m(P)>0 implies infinitely many symbol zeros and P(0)≠0. Equivalently one can use A96's preceding h_inf=0 theorem for this last step. This proves C, using Theorem B when f has finite exponential type.

Example outside the vanishing-height subclass: f(z)=prod_{n≥1}(1-z/(n²+iA))(1-z/(n²-iA)), A>0. The reciprocal absolute sum converges; the product has minimal exponential type (split a finite head from an arbitrarily small reciprocal tail in |1-z/r|≤exp(|z|/|r|)). It has infinitely many nonreal zeros at fixed height A. Every P as in C detects it, although h_inf=A. More generally no spacing or density hypothesis beyond finite exponential type was needed; the bounded hull proof allows large clusters provided their total n(R)=O(R).

The m=0 symbol frontier still needs an eventual finite-defect endpoint or another mechanism. For positive m, inputs of larger growth with no bounded translation hulls (in particular many positive-Gaussian or high-density genus-one products) and infinitely many defects at positive tail height remain unresolved. Theorem A isolates the exact boundary mechanism: if one can produce nonzero bounded hulls on both sides and one finite-defect parameter with nonzero hull outputs, the strict hypothesis is incompatible with an infinite-defect input. It does not confuse local uniform convergence with uniform zero confinement.

## 6. Verification and scope

[WindingHull96.lean](WindingHull96.lean), exact blob af71d7aae59f35a4a7d6581d388aebfa1c7ce0c8, compiled with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, exit 0. Five rational algebra declarations check the total-count and real-count transfer, the resulting nonreal-count bound, the distance ratio transferring mass to the real center, and the exceptional-set union budget. All axiom reports contain only propext, Classical.choice, Quot.sound. The analytic Jensen/Fourier, Montel, Rouché, and winding arguments are supplied in prose; they are not Lean-formalized.

The use of bounded normalized hulls extends the finite-dimensional parameter argument of the Director and the translation-hull method of A15, without needing their finite spectral span or sine-type high-line lower bounds. The weak-type estimate is A44's exact mechanism; the new part is the bounded (rather than sublinear) good-side estimate under arbitrary finite exponential type and the two analytic parameter winding comparisons. Independent review and scoped external priority remain pending. This is a partial theorem for the literal OP 3.3, not another original solution count.
