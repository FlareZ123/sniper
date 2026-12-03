# Complete finite-intensity critical window with retained core marks

**Agent 25, 2026-12-03.** Analytic companion to [unequal private intensities](unequal-critical-window-agent25.md), [fixed positive tilt](tilted-critical-window-agent25.md), and [one-petal macroscopic law](macroscopic-one-petal-agent25.md). Independent review and wider priority pending; no additional original problem counted.

## 1. Statement

Use the product of D>=2 independent uniform cycles with a common core of m labels and disjoint private petals. Retain k core labels and n_a private labels from each of d distinct petals, with d fixed (zero counts allowed). Tilt by h^(number of product cycles), h>0 fixed. Let P be the marked cycle-partition law and E the Ewens(h) partition of the same marked labels. Assume

\[
c_a=\lim_{m\to\infty} n_a\sqrt{\log m}/m\in[0,\infty),
\qquad 1\le a\le d.
\]

The following settles **every core-retention scale for finite private intensities**, including all intermediate mixtures and vanishing private colors.

**Finite core intensity.** If k sqrt(log m)/m -> gamma in [0,infinity), put c=(gamma,c_1,...,c_d), C=sum c_i, J=diag(-1,1,...,1). For C>0 define M=diag(c)-cc^T/C and v=(h/2)tr((JM)^2); for C=0 put v=0. Then

\[
\boxed{\quad d_{\rm TV}(P,E)\to 2\Phi(\sqrt v/2)-1.\quad}             \tag{1}
\]

Here Phi is the standard normal cdf. The trace is nonnegative because M is positive semidefinite and M^(1/2) J M^(1/2) is symmetric. This is not the information of an extra independent private color: the core color has the opposite quadratic sign.

**Dominant core intensity.** If k sqrt(log m)/m -> infinity and k/m -> lambda in [0,1], put

\[
v=h\sum_{1\le a<b\le d}c_a c_b,\quad
W=\exp(Z-v/2),\quad Z\sim N(0,v).
\]

Then

\[
\boxed{\quad d_{\rm TV}(P,E)\to
       \tfrac12 E\max\{|W-1|,\lambda^{2h}W\}.\quad}                 \tag{2}
\]

Thus a core sample still of size o(m), but asymptotically larger than m/sqrt(log m), already recovers the full private-class correlation information, with no parity obstruction. A positive macroscopic core fraction adds the independent parity factor. For lambda=0 equation (2) is 2 Phi(sqrt(v)/2)-1; for v=0 it is lambda^(2h)/2. Any oscillating core-size sequence is handled by subsequences of the two regimes.

At gamma=0, (1) is the preceding unequal private-only theorem. As gamma -> infinity with the private c_a fixed, the matrix trace tends to 2 sum_{a<b} c_a c_b, agreeing with (2) at lambda=0. For two private classes with intensities a,b,

\[
v=h ab\,\frac{2ab+(a+b)\gamma+\gamma^2}{(a+b+\gamma)^2}.
\]

For d balanced private classes with common c>0, the private-only variance is h(d-1)c^2/2; the dominant-core variance is hd(d-1)c^2/2, a factor d gain. At d=1 the correlation information is zero. At least two divergent private intensities already give TV->1 by restriction to the earlier private-only theorem. A single divergent private intensity with other classes at smaller scales is not asserted here.

## 2. Full latent-core likelihood

### 2.1 Poissonization and reference law

The [anchor law](anchor-hook-review-agent13.md) says that given core cycle lengths l_i, the private class allocations are independent Dirichlet urns with parameters (l_i). The weighted hook residual estimate in Section 2 of [tilted-critical-window-agent25.md](tilted-critical-window-agent25.md) gives, uniformly in D>=2, O_h(1/m) TV between the tilted product core and Ewens(h,m) conditioned on its deterministic sign sigma=(-1)^{D(m-1)}. The marking kernel is unchanged by the tilt. We may therefore replace the product core by this parity-conditioned Ewens core, at that error regardless of marking.

Write t_a>=0 for private Poissonization rates, T=sum t_a=O((log m)^(-1/2)). Given the core, introduce independent Gamma(l,1) variables for every cycle and private class in the alternative; conditionally sample Poisson counts with rates t_a times these variables. In the reference Q use one Gamma(l,1) variable per cycle shared by all private classes. Thus for each core cycle of length l the alternative private count vector x has independent negative-binomial coordinates, whereas under Q it is negative multinomial with PMF

\[
Q_l(x)=\frac{(l)_{s}}{\prod x_a!}
           \frac{\prod t_a^{x_a}}{(1+T)^{l+s}},\qquad s=\sum x_a .
\]

Zero-rate coordinates are identically zero. Conditional on the core the cycle count vectors are independent. Randomly assign the private label identities within each class given these counts, by the same kernel in both models. Independently retain a uniformly random core subset of size k (or the random size specified below). Exchangeability permits this in place of fixed designated core labels.

In either experiment the Gamma totals have shape m and are independent of normalized weights. Replacing the Gamma-Poisson total count vector by independent Pois(mt_a) totals, keeping the conditional allocation kernel, costs O(sqrt(T)) TV: condition on the Gamma totals G, compare Poisson mean t_a G with mt_a. Since x log x-x+1 <= (x-1)^2, expected KL is at most sum t_a Var(G)/m=T, even when the totals are shared. This comparison preserves the core and its sign.

After this replacement Q is within hT in TV of an augmented full Ewens(h,m+N) law E_aug (N=sum private totals): insert the N private labels after the m core labels, without conditioning. The shared urn is the insertion conditioned on no new private-only cycle, an event A with probability (m)_N/(m+h)_N >=1-hN/m, independent of the starting core. Both comparisons hold jointly for the core restriction, sign, marked partition and all latent counts in observed blocks. Under E_aug, conditional on observed class sizes, the observed partition has law Ewens(h) by deletion consistency. This will be our marked reference. The small comparison errors are used on **bounded** likelihoods below.

We recall elementary Ewens estimates. With a_j=(h)_j/j!, E C_l=h a_{m-l}/(l a_m) for the number of cycles of length l. For l<=m/2 this is O_h(1/l); at most one cycle has l>m/2. Total J_m is a sum of independent Bernoulli(h/(h+j-1)), j=1,...,m, by sequential insertion. Thus J_m=h log m+O_P(sqrt(log m)), E J_m=O_h(log m), and E exp(u J_m)<=exp((e^u-1)E J_m) for u>=0. These facts apply also to any marked Ewens restriction of a diverging size. Constants below may depend on fixed h,d.

### 2.2 Delete small latent cycles and derive a quadratic log likelihood

Put b=(log m)^8 rounded up. On a given core cycle, compare both independent and shared Gamma-Poisson laws to independent Poisson means lt_a. Expected conditional KL is <=T by the same Gamma variance inequality, now with shape l. Hence per-cycle TV between alternative and Q is O(sqrt(T)). Replace the alternative counts by Q on all l<b cycles. Expected number of these cycles is O_h(log b), also under core parity conditioning because its density is bounded. The total error is O(sqrt(T) log b)=o(1).

For l>=b the exact log ratio is

\[
\ell_l(x)=\sum_a\log\Gamma(l+x_a)-\log\Gamma(l+s)
 -(d-1)\log\Gamma(l)+(l+s)\log(1+T)
 -\sum_a(l+x_a)\log(1+t_a).
\]

Define delta=x-lt, t=(t_a), and

\[
K=\operatorname{diag}((1+t_a)^{-1})-
       \frac{\mathbf 1\mathbf 1^{\mathsf T}}{1+T},\qquad
B_t=\tfrac12\left(\log(1+T)-\sum_a\log(1+t_a)\right),
\quad g_l(x)=B_t+\frac{\delta^{\mathsf T}K\delta}{2l}.
\]

Taylor expansion around x=lt gives E_Q|ell_l-g_l|<=C/sqrt(l). For completeness, Stirling with O(1/l) error gives the displayed B_t at the mean because all linear-in-l terms cancel. The first derivatives there are O(1/l), the Hessian differs from K/l by O(1/l^2), and all third derivatives on the segment from lt to x are O(1/l^2), since all gamma arguments are at least l. These derivative estimates follow from psi'(z)=sum_{j>=0}(z+j)^(-2)=1/z+O(z^-2), its differentiated series and psi(z)=log z+O(1/z). The remainder is bounded by

\[
C\left(l^{-1}+\|\delta\|/l+\|\delta\|^2/l^2+\|\delta\|^3/l^2\right).
\]

Under Q, x is the sum of l iid vectors obtained from one Exp(1) shared mixing variable. The total count of one vector is geometric with mean T, so all its centered moments of fixed order >=2 are O(T) when T<=1 (use the geometric factorial moments). For even moments of the centered sum, expansion by independent indices, each surviving index used at least twice, yields

\[
E_Q\|\delta\|^{2q}\le C_q((lT)^q+lT),\qquad q\ge1.                \tag{3}
\]

This proves the claimed remainder, with sum over l>=b cycles o(1) in mean since E J_m/sqrt(b)->0.

The covariance of one increment is V=diag(t)+tt^T. Direct multiplication gives

\[
(KV)_{aa}=0,\qquad (KV)_{ab}=-t_b/(1+t_a)\ (a\ne b).
\]

Consequently the quadratic q_l=g_l-B_t has mean zero and variance

\[
\operatorname{Var}_Q(q_l)=
   \sum_{a<b}\frac{t_a t_b}{(1+t_a)(1+t_b)}+O(T/l).              \tag{4}
\]

Indeed the fourth moment of a sum of l iid centered vectors equals the Gaussian pair contractions of lV plus l times the fourth-cumulant tensor of one vector. Its tensor entries are O(T) by the one-vector moment bound. Contracting with K twice and dividing by 4l^2 gives (4), with Gaussian contribution tr((KV)^2)/2. Moreover E|q_l|^3=O(T^3+T/l^2) and E q_l^4=O(T^4+T/l^3) by (3). Finally B_t=-(1/2)sum_{a<b} t_a t_b+O(T^3).

Let L=prod_{l>=b} exp(ell_l) be the truncated-count likelihood relative to the **unconditioned** Q. If t_a sqrt(log m)->c_a then conditional on the entire core and its sampled core subset, the centered quadratic terms are independent, their summed variance tends in probability to

\[
v_{\rm full}=h\sum_{a<b}c_a c_b,
\]

and their summed third absolute moments tend to zero in probability by (3)--(4) and J_m bounds. The omitted number of cycles is O_P(log log m). Conditional characteristic functions (or the triangular-array Lyapunov theorem) give log L -> N(-v_full/2,v_full), with the conditional characteristic functions converging in probability to the deterministic limiting ones. For v_full=0 use the variance bound. This is stable with respect to any bounded function of the core and its mask. Since E_Q L=1 and the limiting lognormal also has mean one, the nonnegative L are uniformly integrable: apply convergence to min(L,A), then take A->infinity.

The full alternative likelihood, after the above small errors, is

\[
\frac{1+\sigma\,\mathrm{sgn}(\pi_{\rm core})}{1+\sigma e_m}\,L,
\qquad e_m=E_h\mathrm{sgn}(\pi_{\rm core})=O_h(m^{-2h}).           \tag{5}
\]

The sign mean follows from the Ewens count PGF (hz)_m/(h)_m at z=-1; its absolute value is bounded by a constant times m^-2h using the late factors (j-h)/(j+h). All statements are uniform in sigma.

### 2.3 A bounded per-cycle likelihood approximation

For the finite core-intensity case it is useful to project a product of bounded factors. For l>=b define

\[
u_l=-\frac1l\sum_{a<b}\delta_a\delta_b+\sum_{a<b}t_at_b,\quad
f_l=1+\operatorname{clip}_{[-1/2,1/2]}(u_l)
           -E_Q\operatorname{clip}_{[-1/2,1/2]}(u_l).
\]

Set f_l=1 for l<b, including l=0 if needed later. Here the expectation depends only on l,t. The score u_l is centered because E delta_a delta_b=l t_a t_b. Its q-th absolute moments, q>=2 fixed, are O_q(T^q+T/l^{q-1}) by (3). The recentering is O(T^3+T/l^2), since E u_l=0 and clipping affects only |u_l|>1/2. In particular f_l lies in [1/3,5/3] for large m. Conditional means equal one. Conditional q-th moments of f_l are <=1+C_q(T^2+T/l), by Taylor expansion about one. Thus F=prod f_l has bounded moments of each fixed positive integer order, using the Ewens J_m exponential bound and T^2 log m=O(1).

We claim E_Q|F-L|=o(1). The difference q_l-u_l is centered and has variance O(T^4+T^3/l), because its quadratic matrix differs from the off-diagonal matrix with entries -1 by O(T); use (3) after centering. Its sum tends to zero by conditional independence. Equations (3)--(4) give sum u_l^2 -> v_full in probability (the conditional means converge and the sum of fourth moments vanishes). The chance of any clipping and the sum of recentering errors both tend to zero, bounded by sums of the third moments. Thus log F=sum u_l-(1/2)sum u_l^2+o_P(1), while log L=sum q_l+B_t times the number of l>=b cycles+o_P(1). The difference tends to zero. Uniform integrability of both products proves the claim. This construction avoids using an unbounded or possibly negative linear score as a density.

## 3. Finite core intensity: integrate the missing core

Suppose now that t_0 sqrt(log m)->gamma and put S=t_0+T. First assume S sqrt(log m)->C>0. Independently sample the core-mark count K_0~Pois(mt_0), capped at m (overflow is exponentially unlikely), and choose its uniformly random subset. Set p=(t_0,t_1,...,t_d)/S. Under the ideal marked reference after the comparisons in Section 2, the total marked size R~Pois(mS), and conditional on R the colors of the marked labels are iid p, independently of their Ewens(h) partition. Indeed the class totals are independent Poisson before conditioning on R; label exchangeability permits a common random relabeling kernel. The exponentially small core-overflow event can be discarded. We keep the original labeled marked partition equivalently, since conditional label assignments within each color are identical.

### 3.1 Retain only observable middle-sized blocks

Let b_0=(log m)^10 rounded up and B=mS/(log m)^4 rounded down. For a full core cycle, let s be its total observed size (private marks plus retained core marks). Define F_mid by keeping f_l only when b_0<=s<=B. Then log F-log F_mid ->0 in Q probability. Here are bounds accounting for the random selection, rather than assuming it independent of the likelihood.

Given l, the observed core count is hypergeometric conditional on K_0; its unconditional mean is lt_0 up to exponentially small error and variance <=2lt_0 (condition on K_0, using Var K_0<=mt_0). The independent shared-urn private total has mean lT and variance lT(1+T). Thus E s=lS+negligible error and Var s<=C lS. For l>= (log m)^12, the probability of s<b_0 is O(1/(lS)) by Chebyshev, and the expected number of any such failures tends to zero. The cycles b<=l<(log m)^12 number O(log log m) in expectation; their expected sum of |log f_l| is O((T+sqrt(T/b))log log m)=o(1) by the uniform second-moment score bound and f_l>=1/3. For l<=m/(log m)^6, P(s>B|l)<=C/(log m)^2 by Markov. Cauchy--Schwarz bounds the expected excluded log magnitude per such l>=b by O((T+sqrt(T/b))/log m); summing over expected O(log m) cycles gives o(1). The remaining larger core cycles number O(log log m) in expectation and are again harmless. This proves the claim. In particular, for any fixed A>0, the clipped products min(F,A), min(F_mid,A) differ by o(1) in L1.

Every factor of F_mid is determined by the observed block and the hidden core count assigned to it. Under E_aug there could be a pure-private full cycle with no core, but f_0=1 defines the same measurable function. Because of the bounded clipping we can apply the augmented TV comparison in Section 2 to its weighted observed measure.

### 3.2 Conditional hidden allocation and parity disappearance

Given an observed partition of R labels, insert H=m-K_0 hidden core labels by Ewens insertion. The hidden counts allocated to existing observed blocks of sizes s_i and to the aggregate of new-only cycles follow a Dirichlet-multinomial with weights (s_i,h). This follows from the insertion slot weights: the total weight of the aggregate is h plus its current size. Within the aggregate its partition is independently Ewens(h). Equivalently take independent G_i~Gamma(s_i,1), G_*=Gamma(h,1), G=sum G_i+G_*, and multinomially allocate H labels with probabilities G_i/G and G_*/G.

Let I be the observed blocks with b_0<=s_i<=B, and K_I=sum_{i in I}s_i. Under the marked reference K_I/R=O_P((log m)^-4): when R is of order mS, E K_I<=C_h B by the Ewens expected cycle counts. Thus the total hidden count U_I assigned to I is o_P(m), since conditional mean is H K_I/(R+h).

On A (no private-only full cycles), the core sign equals (-1)^(m-J_obs-J_new), where J_new counts hidden-only new cycles. Conditional on the observation and the allocations U_i to I, the remaining H-U_I hidden labels follow the same Ewens extension from the R-K_I other observed labels. To verify this, condition the Dirichlet-multinomial on its low-category counts; the normalized proportions in the remaining categories are independent of the low fraction and retain their original Dirichlet weights. The partition inside the new-only aggregate remains Ewens(h). Hence the conditional mean of (-1)^J_new is exactly

\[
\frac{(R-K_I-h)_{H-U_I}}{(R-K_I+h)_{H-U_I}} .
\]

The absolute value is bounded by C_h((R-K_I+1)/(R-K_I+H-U_I))^(2h) by the product log bound on late factors, including R-K_I=0. Since R=o(m) and H-U_I~m, this tends to zero in probability and in mean (bounded by one). On A^c the sign relation need not hold but P(A^c)=o(1). Therefore the signed weighted observed measure with any bounded function of the observation and low hidden counts, in particular min(F_mid,A), has total variation norm o(1) under E_aug. This holds under Q as well by the augmented TV comparison. It proves that the parity term in (5) disappears after projecting the bounded approximants, even though the unobserved core lengths enter the likelihood.

### 3.3 Independent negative-binomial comparison on the middle blocks

We show that the conditional hidden counts U_i, i in I, under E_aug can be jointly replaced at o(1) TV cost (with the observed marginal fixed) by independent negative binomials of shape s_i and scale multiplier

\[
\beta=(1-t_0)/S.                                                   \tag{6}
\]

First replace the conditional multinomial allocation by independent Pois(H G_i/G) in the I categories. Given the Gamma weights, the total count in I is Bin(H,P_I), P_I=sum_{i in I}G_i/G; conditional on its total, category proportions coincide with the independent Poisson model. Here P_I->0 in probability because E(P_I|obs)=K_I/(R+h). The elementary Binomial--Poisson TV lemma used here is valid for any H as p->0. For a short proof, relative to Pois(Hp) the Bin(H,p) density at x<=H is

\[
\exp\{\sum_{j=0}^{x-1}\log(1-j/H)+(H-x)\log(1-p)+Hp\}.
\]

When z=x/H<=1/2, monotone Riemann sums replace the sum by H[-(1-z)log(1-z)-z] with error O(z). The resulting exponent is H[(1-z)(log(1-p)-log(1-z))+p-z], whose value and first derivative vanish at z=p and whose second derivative is bounded on z,p<=1/2. Under Pois(Hp), E H(z-p)^2=p and E z=p. Thus the log density tends to zero in probability, including the negligible x>H/2 event; TV=E(1-density)_+ tends to zero. H=0 is exact. This sequential statement is uniform along all p->0 and H, so it applies to the random P_I by bounded convergence.

Next compare independent Pois(H G_i/G) with independent Pois(beta G_i). Put A_0=R+h, L_0=H/beta. The averaged conditional Poisson KL is exactly

\[
\frac{H K_I}{A_0}\,E[\log(L_0/G)-1+G/L_0]
\]

because normalized Gamma weights are independent of G~Gamma(A_0,1). For A_0>1 the expectation is at most A_0/L_0-2+L_0/(A_0-1), by -log z-1+z<=(z-1)^2/z and the two Gamma moments. Now A_0-L_0=O_P(sqrt(mS)), A_0~mS, L_0~mS; indeed R=mS+O_P(sqrt(mS)) and H/beta=mS-S(K_0-mt_0)/(1-t_0). Thus the bracket is O_P(1/A_0), and KL is O_P((H/A_0)(K_I/A_0))=o_P(1), since H/A_0=O_P(1/S)=O_P(sqrt(log m)). Conditional Pinsker and bounded convergence prove the joint TV comparison. Integrating the independent G_i gives the asserted independent NB(s_i,beta) counts. The deterministic beta in (6) is crucial: after the comparison the hidden counts of selected blocks are conditionally independent and their laws depend only on block size, not on all the observed colors.

### 3.4 Compute and normalize the projected score

In this independent comparison, consider a block of size s>=b_0. Write Y for its multinomial(s,p) color vector, y=Y-sp, and j=Y_0 for its core-mark count. Let U~NB(s,beta), independent of Y. Then l=j+U, and put V_0=U-beta s. Exactly,

\[
l=s/S+\Delta,\quad \Delta=y_0+V_0,\qquad
\delta_a=Y_a-lt_a=y_a-t_a\Delta .
\]

For each fixed even q, ||y|| has q-th moment O(s^(q/2)), and V_0 has q-th centered moment O_q((1+beta)^q s^(q/2)): express NB as a sum of s independent geometric variables and expand centered moments by indices. Hence Delta/(s/S) has q-th moment O_q(s^(-q/2)), and delta_a has q-th moment O_q(s^(q/2)). On the event |Delta|<=s/(2S), l>=s/(2S)>b and replacing 1/l by S/s in u_l has L^2 error O(S/sqrt(s)) by Holder applied to the three factors delta_a,delta_b,Delta/(s/S). On the complementary event, high even moments give arbitrarily high inverse powers of s for its probability. Use the bounded f_l, and moments of the following polynomial score, to bound its contribution. Uniformly for s>=b_0 and p on the closed simplex, the polynomial approximation is

\[
\widetilde u_s=-\frac{S}{s}\sum_{a<b}
 (y_a-t_a\Delta)(y_b-t_b\Delta)+\sum_{a<b}t_a t_b.
\]

Clipping and recentering the full u_l on the good event cost O(S^2) in L^2 and O(S^3) in mean absolute value, by its third/fourth moments there and the uniform recentering bound from Section 2.3. On the exceptional event use the preceding high-moment bound, choosing a fixed sufficiently high order; since s>=(log m)^10 and S~C/sqrt(log m), those errors are smaller than S/sqrt(s). Consequently

\[
\begin{split}
\|f_l-1-\widetilde u_s\|_2&\le C(S^2+S/\sqrt s),\\
|E(f_l-1-\widetilde u_s)|&\le C(S^3+S/\sqrt s),\\
\|f_l-1\|_q&\le C_q S\quad(q\text{ fixed}).                       \tag{7}
\end{split}
\]

The last bound follows from the good-event score moments and arbitrarily high exceptional-event moment bounds. These estimates also handle zero private intensities, since no lower bound on any p_a is used.

Conditional expectation over U gives the exact polynomial expectation

\[
E_U\widetilde u_s=
-\frac S s\sum_{a<b}
 [(y_a-t_a y_0)(y_b-t_b y_0)+t_a t_b s\beta(1+\beta)]
 +\sum_{a<b}t_a t_b.
\]

Let M_p=diag(p)-pp^T, J=diag(-1,1,...,1). The leading observable centered score is

\[
w_s=-S\sum_{a<b}(y_a y_b/s+p_a p_b)
=\frac S2\left(y^{\mathsf T}Jy/s-\operatorname{tr}(JM_p)\right).   \tag{8}
\]

The second equality uses sum_{a>=1} y_a=-y_0. The cross terms with t_a y_0 are O(S^2) in L^2, and t_a t_b beta(1+beta)=p_a p_b+O(S); thus E_U tilde u_s-w_s has L^2 norm O(S^2).

**Exact mean cancellation.** For a!=b private, by multinomial covariance and geometric variance,

\[
(M_p)_{ab}-t_b(M_p)_{a0}-t_a(M_p)_{b0}
   +t_at_b((M_p)_{00}+\beta(1+\beta))=S p_a p_b .
\]

Indeed with t_a=Sp_a and beta=(1-Sp_0)/S, the left divided by p_a p_b (when nonzero) is
-1+2Sp_0+S^2p_0(1-p_0)+S^2 beta(1+beta)=S.
This gives E tilde u_s=0 exactly. Thus if g_s(Y)=E_U f_l and mu_s=E_Y g_s, (7)--(8) imply

\[
\|g_s-1-w_s\|_2\le C(S^2+S/\sqrt s),\quad
|\mu_s-1|\le C(S^3+S/\sqrt s),\quad
\|g_s-1\|_q\le C_q S .                                           \tag{9}
\]

The mean bound at order S^3, rather than just S^2, is essential.

For any fixed positive integer q, E_{Y,U} f_l^q<=1+C_q S^2 by (7), the mean bound and bounded-factor Taylor expansion. Conditional on the observed partition sizes in the ideal reference, the colors are independent between blocks and the comparison U_i are independent. Hence the product of f_l over I has uniformly bounded second (and higher fixed) moments, by the Ewens exponential count bound and S^2 log m=O(1). This justifies removing the fixed clipping cutoff A after the joint TV comparison of Section 3.3.

Specifically, first approximate L in (5) by F, then min(F,A) using uniform integrability; next use min(F_mid,A) by Section 3.1. The weighted observed measures with these bounded functions transfer from Q to E_aug at o(1) TV for each fixed A. Their signed portions vanish by Section 3.2. The unsigned portion transfers to the independent comparison by Section 3.3. Its bounded product moments allow A->infinity. Integrating the independent hidden counts shows that the alternative marked law is, up to o(1) L1 error, the finite measure of density

\[
L_{\rm obs}=\prod_{i\in I} g_{s_i}(Y_i)
\]

relative to the ideal marked reference. This argument uses TV only on bounded weights and then controls the tails; it does not assume unobserved core lengths are observed.

### 3.5 Gaussian limit of the projected likelihood

Normalize individual g_s by mu_s. The product of mu_s tends to one in probability and L1, since sum |mu_s-1|<=C J_R(S^3+S/sqrt(b_0))->0 in probability, with bounded higher moments from the Ewens count bound. Let z_s=g_s/mu_s-1, centered. By (9), ||z_s-w_s||_2<=C(S^2+S/sqrt(s)), E|z_s|^3=O(S^3), and z_s is uniformly bounded with 1+z_s bounded away from zero. Conditional on the marked partition sizes the colors are independent, so the sum of centered differences z_s-w_s tends to zero by variance summation; also sum(z_s^2-w_s^2)->0 in mean by Cauchy--Schwarz and (9).

If Z=e_color-p for one independent color, Cov Z=M_p. Expansion of the quadratic form of s independent centered vectors shows

\[
\operatorname{Var}(w_s)=\frac{S^2}{2}(1-1/s)
             \operatorname{tr}((JM_p)^2)
       +\frac{S^2}{4s}\operatorname{Var}(Z^{\mathsf T}J Z).
\]

Distinct off-diagonal pair terms are uncorrelated even if they share an index; the diagonal terms are uncorrelated with them. This proves the variance formula directly. The third absolute moment is O(S^3), fourth O(S^4), by the multinomial central moment bounds. The number of selected blocks in I divided by log m tends to h: R~mS, log R/log m->1 and expected numbers outside the range [b_0,B] are O(log log m). Thus the sum of conditional variances tends to (h/2)tr((JM)^2)=v, and the sum of third moments tends to zero. Conditional Lyapunov gives sum w_s ->N(0,v) (variance convergence for v=0); sum w_s^2->v by the fourth moment bound. The Taylor remainder in sum log(1+z_s) is O(sum |z_s|^3)=o_P(1). Therefore log L_obs ->N(-v/2,v). The TV limit is E(1-exp(N(-v/2,v)))_+=2 Phi(sqrt(v)/2)-1, using the bounded continuous function of the log likelihood and the L1 approximation above. This proves (1) in the Poissonized experiment. If C=0, dominate all colors by arbitrarily small positive finite limiting intensities and use restriction/data processing and continuity of (1) at zero, after fixed-size transfer in Section 5.

## 4. Dominant core intensity: recover the latent likelihood and retain parity

Now keep the core count k fixed, lambda_m=k/m, with lambda_m sqrt(log m)->infinity and lambda_m->lambda. The same full likelihood L and (5) apply. We show log L is observable up to o_P(1) even when lambda=0.

For each core cycle length l let j be its observed core count and hat l=j/lambda_m, Delta=hat l-l. Given the core sizes, the mask is a uniform k-subset. Its hypergeometric moments are

\[
E\Delta=0,\qquad E(\Delta^2/l)=
     \frac{1-\lambda_m}{\lambda_m}\frac{m-l}{m-1}.                \tag{10}
\]

For l lambda_m>=1, fixed q-th absolute centered moments satisfy E|Delta|^q<=C_q(l/lambda_m)^(q/2). One elementary proof: the mgf of j is at most that of Bin(l,lambda_m) for every real argument, by the elementary-symmetric-mean inequality applied to weights e^u on the k successful labels and 1 on the others. That inequality follows by averaging pairs of unequal nonnegative weights at fixed sum, which increases the elementary symmetric polynomial, and continuity. Center the mgf and use log E exp(u(j-lambda_m l))<=l lambda_m(e^u-1-u) for both signs. For |u|<=1 the right is O(l lambda_m u^2), so Chernoff gives tails <=2 exp(-c min(x^2/(l lambda_m),x)); integration proves the moment bound.

For all l>=b simultaneously, hat l>=l/2 with probability tending to one: by (10), the expected number of failures is <=C E J_m/(lambda_m b)=o(1). Use only observed blocks with j>=b; they necessarily have l>=b. On the good event an omitted l>=b cycle has l<2b/lambda_m; the expected number of cycles in [b,2b/lambda_m] is O(log log m). Since E|g_l|<=C(T+sqrt(T/b)), omitting these g_l costs o_P(1).

For included cycles define the observable g_{hat l}(x) by the quadratic formula of Section 2.2 with hat l in place of l (no integrality needed). Its difference from g_l is exactly

\[
\frac12(1/\widehat l-1/l)\delta^{\mathsf T}K\delta
-\frac{\Delta}{\widehat l}t^{\mathsf T}K\delta
+\frac{\Delta^2}{2\widehat l}t^{\mathsf T}Kt.                     \tag{11}
\]

The sum of first terms is o_P(1), using conditional independence of mask and counts, E||delta||^2=O(lT), E|Delta|<=C sqrt(l/lambda_m), hat l>=l/2, and the bound C T E J_m/sqrt(lambda_m b). The second terms are independent centered given the core and mask, with summed expected conditional variance on the good event <=C T^3 E J_m/lambda_m=o(1), since t^T K V K t=O(T^3) and T/lambda_m->0. Thus they also sum to o_P(1).

The third terms require a deterministic correction; naively substituting the estimated lengths would retain a false second-order drift. We prove

\[
T^2\left(\sum_{\rm included}\Delta^2/\widehat l
       -\frac{1-\lambda_m}{\lambda_m}h\log m\right)\to0
\quad\text{in probability}.                                      \tag{12}
\]

Replacing hat l by l on the good event costs in expectation after multiplication by T^2 at most C T^2 E J_m/(lambda_m^(3/2) sqrt b), by the third moment bound. Omitted cycles in [b,2b/lambda_m], and those outside [b,m/(log m)^3], contribute at most O(T^2 log log m/lambda_m)=o(1) in expectation by (10) (the same bound applies if including all their nonnegative squares). On the remaining size range the total number L_* of core labels is o_P(m), because E L_*<=C_h m/(log m)^3.

The fixed-size mask restricted to any such set of L_* labels is o(1) in TV from independent Bernoulli(lambda_m) indicators, conditional on the core. Here is a bound uniform even when lambda_m approaches one: after i mask indicators the success probability is p_i=(k-S_i)/(m-i), with E(p_i-lambda_m)^2<=i lambda_m(1-lambda_m)/(m-i)^2. Bernoulli KL to lambda_m is at most (p_i-lambda_m)^2/(lambda_m(1-lambda_m)). Chain rule bounds the total KL by sum_{i<L_*} i/(m-i)^2=o_P(1). At lambda_m=1 the mask is deterministic. Conditional Pinsker and bounded convergence give the claim.

For independent indicators, the variables Delta^2/l over these cycles are independent with mean a_m=(1-lambda_m)/lambda_m and variance <=C/lambda_m^2 by their fourth centered moments. The variance of their sum multiplied by T^2 is O(T^4 E J_m/lambda_m^2)=o(1). The number of retained length-range cycles differs from h log m by O_P(sqrt(log m)+log log m); multiplied by T^2 a_m this difference tends to zero because lambda_m sqrt(log m)->infinity. Transfer by the mask TV comparison, and restore the negligible excluded squares. This proves (12).

Since |t^T Kt|=O(T^2), equations (11)--(12) give the following genuinely observable approximation:

\[
\widehat\ell=
\sum_{\text{observed blocks }j\ge b}g_{\widehat l}(x)
 -\frac{t^{\mathsf T}Kt}{2}
        \frac{1-\lambda_m}{\lambda_m}h\log m,\qquad
\widehat\ell-\log L\to0\ \text{in Q probability}.                  \tag{13}
\]

We now compute the conditional parity term of (5). Under E_aug, conditional on the observation, insertion of H=m-k hidden core labels into the observed R=k+N labels has signed new-cycle count mean (R-h)_H/(R+h)_H, by the insertion product. On A the core sign is (-1)^(m-J_obs) times this new-cycle sign. A has probability 1-o(1), R/(R+H)->lambda, and the signed product tends to lambda^(2h) (if lambda=0 use the absolute product bound; if lambda>0 expand the log with summable quadratic errors). Thus, under Q as well by the bounded augmented TV comparison, the conditional core sign differs in L1 from lambda^(2h)(-1)^(m-J_obs).

Under Q, with probability 1-o(1) no observed block consists of private labels without a retained core label. Indeed a core cycle of length l misses the fixed-size mask with probability <=(1-lambda_m)^l. Its expected private count is lT independently of the mask. Expected number of violating blocks is bounded by C_h T/lambda_m plus Tm(1-lambda_m)^(m/2) using the Ewens cycle bounds, hence tends to zero. Therefore J_obs equals the number of cycles of the core restriction with high probability. The latter is Ewens(h,k), whose parity becomes fair since k->infinity. The conditional Gaussian limit in Section 2.2 is stable relative to this core and mask, so log L and epsilon_m=sigma(-1)^(m-J_obs) converge jointly to independent N(-v_full/2,v_full) and a fair sign. Equation (13) gives the same joint convergence for hat ell.

To project (5) rigorously, approximate L in L1 by min(exp(hat ell),A) with fixed cutoff A and then A->infinity: (13), uniform integrability of L and bounded clipping give lim_{A->infinity} limsup E_Q|L-min(exp(hat ell),A)|=0. The clipped expression is observable, so the conditional expectation of (5) is within the same vanishing error of min(exp(hat ell),A)(1+lambda^(2h)epsilon_m), using the conditional parity L1 approximation and 1+sigma e_m->1. Apply the bounded Lipschitz TV integrand (1-density)_+ and the joint limit; let A->infinity. The result is E(1-W(1+lambda^(2h)epsilon))_+, where W is the lognormal of Section 1. Since E W=1, this equals (1/2)E max(|W-1|,lambda^(2h)W), by averaging the two absolute deviations. The marked Q reference differs from E by o(1) TV, completing (2) in the Poissonized model.

## 5. Return to fixed-size marks

After the O(sqrt(T)) total replacement, class totals are the same independent Poisson variables in both alternatives, so their joint TV is the average of the fixed-size TVs. In the finite-core case the core size is also Poissonized, with negligible overflow; in the dominant-core case k is kept fixed. For every fixed-size count vector, increasing any retained count (with core count <=m) cannot decrease TV: restrict to the designated subset by a common Markov kernel, using Ewens deletion consistency and the projective anchor law. The latter depends on m and retained counts, not on the full petal sizes, so enlarging unobserved private supports for this comparison is legitimate.

Sandwich each required deterministic count n (including k in the finite-core regime) between Poisson means (n-n^(2/3)-m^(1/4))_+ and n+n^(2/3)+m^(1/4). With probability 1-o(1), simultaneously for the fixed number of classes the lower samples do not exceed the target and the upper samples do not fall below it, by Poisson variance/Chebyshev. All limiting intensities are unchanged. In the finite-core regime the upper core count is o(m), so overflow remains negligible. These comparisons sandwich the fixed-size TV between the proved Poisson limits up to o(1). If C=0 in (1), use dominating deterministic counts with all limiting intensities epsilon>0, apply the proved formula and let epsilon->0. This finishes both theorems for all stated fixed-size marks.

## 6. Reproduction and scope

[Exact Python identities](../sims/mixed_core_information_agent25.py) (local PASS: 6,754 rational identities: 106 negative-multinomial matrix/variance, 84 latent-score mean cancellations, 240 multinomial quadratic moments, 6,324 hypergeometric centering checks). It computes moments via exact factorial moments of negative multinomial and multinomial laws, tests the trace formula and explicit two-private-class expression, and enumerates hypergeometric count probabilities. The analytic tail, likelihood and projection arguments above establish the limits; finite tests do not establish them by themselves.

The central new facts are the opposite core-color sign in (8), exact drift cancellation in (9), and correction in (13) that recovers all latent information with a dominant core sample. The proof does not assume hidden core lengths or their parity are observed. It resolves all mixed core-retention scales under finite private critical intensities. Together with [macroscopic-one-petal-agent25.md](macroscopic-one-petal-agent25.md) it leaves the genuinely multiple-petal regimes with one divergent private intensity and others at smaller scales, growing number of petals, or varying tilt as open directions. The original MO fixed-pattern result was already internally verified; no further original count is claimed.
