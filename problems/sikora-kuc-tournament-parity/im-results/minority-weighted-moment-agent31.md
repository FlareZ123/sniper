# Minority-weighted mixed resonance and cutoff-compatible light complements

Agent 31, 2026-12-15, issue #6610. Author-level analytic partial result; independent review and external priority pending. No new original solution. This extends Agent13's [private-threshold theorem](private-threshold-mixed-resonance-agent13.md) (starting blob 2e1e80e9e1b1e635f824a99914e09e8c3e64721e) and addresses the private-rate/light-overlap cutoff circularity identified there and in the [two-scale extraction](two-scale-light-cutoff-agent13.md).

## 1. Statement

Let \(\mu=m p\) on an atomless deterministic tournament space, with antisymmetric signs \(s(x,y)\in\{-1,1\}\). Let \(M_1,\ldots,M_K\) be disjoint cores, with rates \(\lambda_i=\mu(M_i)\in[\delta,L]\), each transitive with uniform rank on \([0,1]\), and all inter-core arcs homogeneous. Assume \(K\ge c m\), where \(c>0\) is fixed. Write \(U\) for the residual, and choose measurable reference signs \(b_i(y)\) for \(s(x,y)\) on \(M_i\times U\). Put

    E_i(x)={y in U:s(x,y) != b_i(y)},
    e_i(y)=mu{x in M_i:y in E_i(x)},   w(y)=sum_i e_i(y).

Assume only the row bound \(\mu(E_i(x))\le R\) almost everywhere. In particular \(\int_U w\,d\mu\le R L K\); no pointwise incoming bound, fixed higher moment, bound on full private-neighborhood rates, disjointness of private target sets, or small within-core overlap is assumed. Write \(V_2=\int_U w^2\,d\mu\).

Fix a nondegenerate closed interval \(I=[a,b]\subset(0,1)\), put \(d_*=\min(a,1-b)>0\), and take \(0<\tau<2d_*\), \(\zeta>0\). For the normalized measure \(p_i=\mu|_{M_i}/\lambda_i\), define

    d_i(y)=inf_(t in I, sign eps) int_Mi |s(y,x)-eps tau_t(x)| dp_i(x),
    T_i=mu{y in U:d_i(y)<=tau},

where \(\tau_t(x)=1\) if rank(x)>t and -1 otherwise. Assume

    T_i <= lambda_i |I| exp(-2R)-zeta                        (S)

for all the cores (it suffices for a fixed positive fraction of them). For any unary target constant on each retained core and arbitrary on the residual,

    b_m=2^m Pr(E_m(u)) <= C (m^(-1/2) + V_2/m^(3/2)).       (1)

Here \(E_m(u)\) is the literal simultaneous prescribed parity event in an iid \(m\)-sample. The constant depends only on \(\delta,L,R,c,I,\tau,\zeta\), not on \(V_2\). In particular \(V_2=O(m^{3/2})\) gives bounded \(b_m\); \(V_2=o(m^{3/2})\) gives \(b_m=o(1)\). A uniform bound \(\int w^p\,d\mu\le C_p K\) for any \(3/2\le p\le2\) gives \(b_m=O(m^{3/2-p})\) since \(w\le LK\). A uniform second moment or bounded incoming rate gives the original \(O(m^{-1/2})\) decay. In fact (1) may be replaced by \(b_m\le C m^{-1/2}+C\sqrt m\Pr(Z<\zeta K/4)\), with the residual-only signed-rank score \(Z\) of Section 3.1. Thus only residual sign concentration, not global high-degree interactions, requires any strengthening of the first moment.

The ingredients are (i) uniform local mixed witnesses controlled by integrated minority rather than total test mass, including a sigma-finite limit; (ii) a first-moment logarithmic cutoff with a compatible relative sparse activation, never deleting actual sampled residual labels; (iii) rank-one sign Taylor expansion, retaining contraction without an exponential cost in the number of active touches at any test point. The third-moment-only preliminary version is superseded by this bound.

## 2. Uniform mixed witness with only integrated minority control

Use the local rank space \(X\) with probability measure \(p_X\), uniform rank \(r\), core density \(g:[0,1]\to[-1,1]\), and rate \(\lambda\in[\delta,L]\). Test space \(Y\) may have any finite measure \(\nu\), with measurable test rows \(R(y,x)\in[-1,1]\) and signed weights \(f(y)\in[-1,1]\). For fixed parity \(e\in\{0,1\}\), let \(\Delta_n\) be the mixed difference of the four phases for \(n\ge2,\ n\equiv e\pmod2\), with independent labels \(a,a',b,b'\) and \(D\) an independent \((n-2)\)-list:

    Delta_n = lambda int_0^1 g(t) [tau_t(a)-tau_t(a')]
                      [tau_t(b)-tau_t(b')] prod_D tau_t(x) dt
              + int_Y f(y) [R(y,a)-R(y,a')][R(y,b)-R(y,b')]
                      prod_D R(y,x) dnu(y).

Write \(v(y)=1-|\int_X R(y,x)dp_X(x)|\). Assume

    int_Y v dnu <= M,                                      (2)
    nu{d_I(y)<=tau} <= |lambda int_I g|-zeta,               (3)

with \(d_I\) the projective threshold distance as in Section 1. Then there exist \(J<\infty\), \(\kappa>0\), depending only on \(\delta,L,M,I,\tau,\zeta\), **not on \(\nu(Y)\)**, such that for each parity some \(2\le n\le J\) of that parity satisfies

    E dist(Delta_n,2 pi Z)^2 >= kappa.                     (4)

### 2.1 Projective normalization and compactness

Multiply each private row by a measurable sign making its mean nonnegative (either sign at mean zero), calling the resulting row \(h_y\). Multiply its signed weight by the same sign to power \(e\), so every mixed difference of the specified parity is unchanged. Now \(v=1-\int h_y=\int |1-h_y|\). Constant rows with \(v=0\) contribute zero. For independent \(a,a',b,b'\), regardless of \(D\),

    E |[h(a)-h(a')][h(b)-h(b')] prod_D h(x)|
      <= (E|h(a)-h(a')|)^2 <= 4 v^2.                       (5)

The first inequality uses independence of the two pairs; the second uses \(|h(x)-h(x')|\le |1-h(x)|+|1-h(x')|\). This is the essential quadratic tail saving.

Replace \(\nu\) by the finite weighted test measure \(\rho=v\nu\), padded to a fixed total \(M+1\) with dummy constant rows \(h=1,v=0,f=0\). Suppose (4) fails; take a sequence with all allowed counts through its index having squared circular distance tending to zero, passing to a fixed parity. Apply the decorated bipartite weak-regularity compactness proof of A13 Section 2, using \(\rho\) as test measure, with two bounded test decorations \(v,f\) (dyadically partition both), sample rank decoration, and the same weak-* compactness for \(g\) and convergence of \(\lambda\). This proof applies verbatim with finitely many decorations: the energy increment refines the decorated nested partitions, and telescoping decorated simple bipartite graph integrals proves moment convergence. In particular all moments of bounded continuous test decorations and finitely many decorated star integrals converge.

In the limit the identity \(v=1-\int h_y\) still holds almost everywhere: the integral of the square of their difference is a combination of decorated one- and two-leaf star integrals and is zero along the sequence. Define \(\nu_\infty=\rho_\infty/v\) on \(v>0\), a sigma-finite measure, with \(\int v\,d\nu_\infty\le M+1\). Ignore the zero-deviation rows. For each fixed \(n\), truncate the private mixed integral using a continuous cutoff \(\psi_\epsilon(v)\in[0,1]\) equal to zero for \(v\le\epsilon/2\) and one for \(v\ge\epsilon\). Its bounded test decoration is now \(f\psi_\epsilon(v)/v\), continuously extended by zero at \(v=0\); the truncated mixed-integral moments converge by the same simple bipartite pattern argument. The core phase is uniformly approximated on dyadic rank boxes, as in A13. By (5) the expected absolute truncation error is at most \(4\epsilon(M+1)\), uniformly before and after the limit. Squared circular distance is globally \(2\pi\)-Lipschitz. Thus its expectation for the full mixed integral converges for each fixed count, and the limit has exact same-parity lattice resonance.

The joint law of \(v,d_I\) under \(\rho\) converges: \(d_I=1-\sup_{t\in I}|\int h_y\tau_t dp_X|\), and a finite grid in \(I\) approximates this supremum uniformly (error at most twice its mesh); the grid correlations and \(v\) are decorated star moments. Every row with \(d_I\le\tau\) satisfies \(v\ge2d_*-\tau>0\), by the triangle inequality for its mean. Limit exact thresholds in \(I\) have \(v\ge2d_*\). Choose a bounded continuous nonnegative function \(\phi(v,d)\) which equals \(1/v\) for \(d=0,v\ge2d_*\), vanishes for \(d\ge\tau\) or \(v\le d_*/2\), and is everywhere at most \(1_{\{d\le\tau,v>0\}}/v\) (use piecewise-linear cutoff factors times \(1/v\)). Weak convergence then gives

    nu_infty{d_I=0} <= liminf nu_k{d_I<=tau}
                     <= |lambda_infty int_I g_infty|-zeta.  (6)

The convergence of the signed rank integral uses weak-* convergence against \(1_I\in L^1\).

### 2.2 Exact resonance for sigma-finite test measure

We give the necessary extension of A13 Section 1; treating the infinite signed measure as finite would be incorrect. Combine the finite core test measure \(\lambda\,dt\) and \(\nu_\infty\), and normalize core threshold rows too by their mean sign, adjusting their weights by the parity sign as above. Write the combined test measure as \(\xi\), normalized rows \(h_z\), weights \(f_z\). Then \(\iint|h_z(x)-1|\,dp_X\,d\xi<\infty\). The column map \(x\mapsto h_*(x)-1\) therefore has essentially separable range in \(L^1(\xi)\) by product-integrable rectangle approximation, also for sigma-finite \(\xi\). The mixed integral is continuous in its finitely many columns: each telescoping term is bounded by an absolute constant times the \(L^1\) difference of the changed column. Restrict to a full-measure essential support of columns. The a.e. lattice identity extends by continuity to all tuples of these columns, including repeated labels.

Append even duplications of countably many iid selected columns to eliminate nondeterministic test rows exactly as in A13. Dominated convergence is now justified for each fixed tuple by the integrable majorant \(2|h_z(a)-h_z(a')|\), not by a constant on all of \(\xi\). Partition the essential support into countably many positive-mass classes of column diameter less than \(\pi\). For \(a,a'\) in the same class, repeat the pair in both mixed slots; on deterministic rows the magnitude is bounded by \(2\|h_*(a)-h_*(a')\|_1<2\pi\). The lattice value is zero, so

    int_det f_z 1_{h_z(a)!=h_z(a')} prod_D h_z(x) dxi(z)=0

for every selected list \(D\) of parity \(e\). Choose the countable projective coding set of columns exactly as A13: one global iid sequence and an iid sequence in each positive-mass small-diameter class, with base column \(x_0\). Fubini with sigma-finite measure allows all the same sign, rank-density and inversion-detection properties. Let \(v_z^{proj}=(h_z(x)h_z(x_0))_x\). For each same-class selected pair \(a,a'\), its differing-coordinate test set \(A_{aa'}\) has **finite** measure: on deterministic rows its indicator is \(|h_z(a)-h_z(a')|/2\). The preceding identities imply that the finite signed pushforward of \(f_z h_z(x_0)^e 1_{A_{aa'}}\,d\xi\) is zero, because all projective cylinder monomials vanish (append base columns to achieve parity).

Let \(\Gamma_I\) be the measurable set of projective threshold vectors with threshold in \(I\). By global iid inversion detection, its inverse image consists almost everywhere exactly of deterministic projective threshold rows in \(I\); its measure is finite, since their normalized \(v\ge2d_*\). Almost every core threshold in \(I\) is detected by some same-class pair: the essential rank interval of each class contains its ranks except on a null set, and the union of class rank supports covers almost every uniform rank. Enumerate the differing-coordinate cylinders and disjointify them by removing earlier ones. Each signed pushforward vanishes on every subset of its cylinder, so summing on the disjoint pieces inside \(\Gamma_I\) is legitimate (finite absolute variation there). The total signed measure cancels on almost every core threshold. The core signed pushforward has variation \(\lambda|g(t)|dt\) on \(I\) because the projective threshold map is injective there, and the phase/sign normalization does not change absolute weight. Thus

    nu_infty{d_I=0} >= lambda int_I |g| >= |lambda int_I g|,

contradicting (6). This proves (4). The argument supplies qualitative uniform constants, not an effective \(J\). It uses the established decorated compactness construction and independently handles the new weighted and sigma-finite issues.

## 3. Global phase suppression without a private allocation

For Poisson intensity \(\mu\), the A46 unary identity (also derived in A13) gives

    E[2^N 1_E] = E[cos Phi+sin Phi] <= sqrt(2)|E exp(i Phi)|,
    Phi(D)=int u(x) prod_(z in D) s(x,z) dmu(x).

The central term is nonnegative, so \(b_m\Pr(\operatorname{Pois}(m)=m)\le E[2^N1_E]\). It suffices to show \(|E e^{i\Phi}|\le C/K+C\Pr(Z<\zeta K/4)\), since \(K\ge cm\) and the central Poisson mass is bounded below by an absolute constant times \(1/\sqrt m\). Here \(Z\) is defined below.

The row bound gives \(\int w\le RL K\). We will use the first moment for every test-label estimate; only the initial residual-score probability will use \(V_2\).

### 3.1 Good residual ranks and local mixed witnesses

Draw the residual list \(D_U\) first. On \(M_i\), define \(\chi_i(x)=(-1)^{\#(D_U\cap E_i(x))}\) and \(A_i=\int_{r_i(x)\in I}\chi_i(x)d\mu(x)\). The Poisson sign formula gives \(EA_i\ge\lambda_i|I|e^{-2R}\), with **all** residual hits included (no private emptiness event). Set \(Z=\sum_i(A_i-T_i-\zeta/2)\). By (S), \(EZ\ge\zeta K/2\). Adding a residual label \(y\) changes \(Z\) by at most \(2w(y)\); the Poisson variance inequality gives \(\operatorname{Var}Z\le4V_2\). Chebyshev bounds \(P_{\rm bad}=\Pr(Z<\zeta K/4)\le64V_2/(\zeta^2 K^2)\). Each positive summand is at most \(L\), so at least \(\zeta K/(4L)\) cores have \(A_i>T_i+\zeta/2\). Independently sample all core count parities; the even probability is at least \(1/2\), giving a positive fixed fraction of residual-good even cores except exponentially small probability. Fix this residual and parity data. Other core lists remain independent, with uniformly bounded conditional count second moments (indeed all moments), because the rates lie in \([\delta,L]\).

Choose a cutoff \(B\ge1\) and write \(U_B=\{y\in U:w(y)\le B\}\), \(U^B=U\setminus U_B\). Its precise choice in Section 3.2 will be deterministic given the model, with a finite parameter-dependent upper bound. **All actual residual labels, including those in \(U^B\), have already been sampled and enter \(A_i\)**. Only the test-label integral will be split. For each such even core of count \(2\le n\le J\), use \(n-2\) ordinary base labels and two pairs \(a,a'\) and \(b,b'\) of iid alternatives; choose one from each pair by independent fair bits. Other core inputs are sampled normally. This is the correct original Poisson law conditional on the parities. The bits are provisionally chosen; later some will be hidden. For a pool in core \(i\), let \(D_i\in[0,\pi]\) be the circular distance of its mixed phase difference, on test labels \(M_i\cup U_B\), to \(2\pi\mathbb Z\), using actual samples of all other cores. Set \(D_i=0\) if not pooled. All other core test contributions are unchanged under varying the two labels, by homogeneous inter-core arcs. On \(M_i\) the core signed density has \(|\lambda_i\int_I g|=|A_i|\) (the other core parities, target and residual reference factors give a common sign). On \(U_B\) the test row is \(s(y,x)\); its integrated normalized minority satisfies

    int_U (1-|int_Mi s(y,x) dp_i(x)|) dmu(y)
        <= (2/lambda_i) int_U e_i(y) dmu(y) <= 2R.

Since the near-threshold rate on \(U_B\) is at most the full \(T_i\), Section 2 with \(M=2R\), gap \(\zeta/2\), supplies uniform \(J,\kappa\), for arbitrary other-core samples and residual test weights. Every eligible witness count has probability bounded below under its even-conditioned Poisson law. Consequently \(Q=\sum_i D_i^2\) has conditional mean at least \(c_0 K\), where \(c_0>0\) depends on the local parameters and shortage, not on \(c\), private rates or cutoff.

We prove \(\operatorname{Var}Q=O_B(K)\) despite the possibly overlapping test regions. For pool \(i\) let \(H_i\subset U_B\) be the union of its four defect rows restricted to \(U_B\), empty when not pooled; \(\mu(H_i)\le4R\). These sets are independent across the core inputs conditional on residual and parity data, and \(\Pr(y\in H_i)\le4e_i(y)/\lambda_i\). Resample the whole input of one core \(j\) holding its parity fixed. Its own score changes by at most \(\pi^2\). On all other cores' residual tests the exterior sign changes only in the union \(A_j'\) of old and new **actual sampled** defect rows of \(j\), restricted to \(U_B\): outside this set, the common reference sign factors agree since the counts have the same parity. The union has measure at most \(R(N_j+N_j')\) and is independent of all other pools. For \(i\ne j\), the score change is at most \(16\pi\mu(A_j'\cap H_i)\), by the absolute mixed integrand bound \(4\), the sign-change bound \(2\), and Lipschitz bound \(2\pi\) for squared circular distance. Hence the total change is bounded by \(\pi^2+16\pi\int_{A_j'} k_{-j}(y)d\mu\) with \(k_{-j}=\sum_{i\ne j}1_{H_i}\).

At each \(y\), \(E k_{-j}^2\le t+t^2\) with \(t\le4w(y)/\delta\). Conditional on the old/new input \(j\), Cauchy-Schwarz for integration gives
\[
 E_{-j}(\int_{A_j'} k_{-j})^2 \le \mu(A_j')\int_{A_j'} C(w+w^2)d\mu.
\]
Given old/new counts, the actual sampled labels in each list are iid (the provisional pool choice has the correct law); the probability \(y\in A_j'\) is at most \((N_j+N_j')e_j(y)/\lambda_j\). Therefore
\[
 E[\mu(A_j')1_{A_j'}(y)]\le R E[(N_j+N_j')^2]e_j(y)/\lambda_j\le C e_j(y).
\]
Summing the Efron-Stein squared-change bounds over \(j\) yields \(\operatorname{Var}Q\le C(K+\int_{U_B}(w^2+w^3))\le C[1+(B+B^2)RL]K=O_B(K)\). In particular except \(O(1/K)\) probability at least \(\gamma K\) pools have \(D_i\ge d_0>0\), with \(\gamma,d_0\) depending only on \(c_0\). E.g. take \(d_0^2=c_0/4\), since \(Q\ge c_0K/2\) and each score is at most \(\pi^2\).

### 3.2 Compatible logarithmic cutoff and sparse activation

Let \(q<1\) be the rank-one invariant contraction at mixed gap \(d_0/2\), proved in Section 3.3, and set \(a_q=-\log q>0\). Fix \(c_J>0\) sufficiently small that \(16 c_J/d_0<\gamma/4\) and \(2c_J<\gamma a_q/16\). Also fix \(c_H>0\) with \(c_H<\gamma a_q/16\). Choose \(0<\theta_0\le1\) so that \(16 RL\theta_0/\delta^2\le c_J/2\) (when \(R=0\) no such restriction is needed). Choose \(\epsilon>0\) so small that \(2\epsilon\le c_H\theta_0\), and choose \(B_{\max}>1\) with \(\epsilon\log B_{\max}>RL\). By layer cake there exists \(B\in[1,B_{\max}]\) such that

    B mu{w>B} <= epsilon K.                               (C)

Otherwise integrating the strict reverse inequality divided by \(B\) on this interval contradicts \(\int w\le RL K\). Set \(\theta=\theta_0/(1+B)\); then

    mu(U^B) <= c_H theta K,
    int_(U_B) w^2 <= B RL K.

All constants have been chosen in a noncircular order, because \(\gamma,d_0,q\) depend only on the integrated-minority witness and not on \(B\). The cutoff may vary with the model but is uniformly bounded, and the activation rate is uniformly positive. Fix this cutoff also in Section 3.1. Independently activate each eligible pool with probability \(\theta\). With exponentially high probability at least \(\gamma\theta K/2\) of the preceding high-score pools are activated. Reveal all residual data, parities, counts, pools, activation flags, all base labels, and all labels/choices of inactive pools and unpooled cores. Hide only the two bits of each activated pool. They are independent uniform four-option variables \(X_i\); we do **not** condition this hidden law on the preceding good-score event.

At low residual test \(y\in U_B\), let \(T(y)=\{i:\text{active and }y\in H_i\}\), \(k(y)=|T(y)|\). Each variable pair contributes its actual sign product \(z_i(y,X_i)\), equal to 1 outside \(H_i\) since two reference signs multiply to 1. It is a rank-one sign function of the two separate choice bits. The low residual phase is \(\int_{U_B} f_0(y)\prod_{i\in T(y)} z_i(y,X_i)d\mu\), with \(f_0\) fixed by the reveal. Define \(h_i(X_i)\) as the contribution on test set \(M_i\), plus \(\int_{U_B} f_0(y)(z_i(y,X_i)-1)d\mu\). The core contributions depend only on their own variables because parities are fixed. The difference between the old mixed score and the mixed phase of \(h_i\) is at most \(8\mu\{y:i\in T(y),k(y)\ge2\}\): replacing the other variable pairs by reference factors alters a sign only where another pool touches, and the mixed integrand of \(i\) vanishes outside its own touch set. The summed errors are at most \(8J_{\rm int}\), where

    J_int=int_(U_B) k(y) 1_{k(y)>=2} dmu(y).

Under the independent pool/activation law at a fixed \(y\), \(E[k(k-1)]\le t(y)^2\) with \(t(y)\le4\theta w(y)/\delta\). Hence \(E J_{\rm int}\le (16/\delta^2)\theta^2 B RL K\le c_J\theta K/2\) by our choice of \(\theta\). Resampling one pool/activation changes this integral only on the union of its two possible touched sets of measure at most \(8R\), and the function \(k1_{k\ge2}\) changes by at most 2 when \(k\) changes by one. Thus \(\operatorname{Var}J_{\rm int}\le C_R K\). Consequently \(J_{\rm int}\le c_J\theta K\) except \(O(1/K)\). At most \(16J_{\rm int}/d_0\) activated high-score pools can lose more than \(d_0/2\) of mixed distance. Taking \(c_J\) small relative to \(\gamma d_0\), there are at least \(\gamma\theta K/4\) observable pools whose \(h_i\) mixed distance is at least \(d_0/2\). Denote their number by \(G\). This lower bound is an event of the reveal, even though its proof used provisional bits: the deterministic error estimate transfers every successful full auxiliary experiment to a successful reveal. Its complement therefore has probability \(O(1/K)\).

### 3.3 Rank-one expansion including the entire high test tail

For a four-option phase \(h\) with mixed circular gap \(\ge d_0/2\), its average exponential has modulus at most \(q<1\), e.g. \(q^2=1-(1-\cos(d_0/4))/8\), by the pair-difference identity used in A13. Crucially this holds after multiplication by **any rank-one sign** \(u(A)v(B)\) on its two bits: adding the corresponding one-label phases changes the mixed difference by zero modulo \(2\pi\). By convexity it also holds for rank-one factors in \([-1,1]\), though here the tournament is deterministic.

After subtracting constant and local phases, the exact interaction is
\[
 \Psi_B(X)=\int_{U_B\cap\{k\ge2\}} f_0(y)\left(\prod_{i\in T}z_i-\sum_{i\in T}z_i+k-1\right)d\mu(y).
\]
Regard this as a signed superposition of products of rank-one signs on the hidden variables, including constant 1. Its coefficient total variation is at most \(2J_{\rm int}\). The **entire** omitted high test phase, with no restriction on its touched sets, is
\[
 \Psi^B(X)=\int_{U^B}f_0(y)\prod_{i\ {\rm active}}z_i(y,X_i)d\mu(y).
\]
For every such \(y\) the contribution of the two variable labels in each core is still a rank-one sign. Thus this too is a signed superposition of rank-one monomials, with coefficient total variation at most \(\mu(U^B)\). There is no factor depending on \(w(y)\) in that bound. Every product of finitely many such sign monomials is again rank-one on each pool; its expectation multiplied by \(\prod_i e^{ih_i(X_i)}\) has modulus at most \(q^G\) by independent hidden bits. Expand \(e^{i(\Psi_B+\Psi^B)}\) into its absolutely convergent Taylor series and use Fubini (the coefficient variation is finite, since \(\int k\le4RK\) and \(\mu(U^B)\le m\)). For each power the bound is \(q^G(2J_{\rm int}+\mu(U^B))^\ell\), including the zeroth power. Summing gives the deterministic conditional estimate

    |E_hidden exp(i Phi)| <= q^G exp(2 J_int + mu(U^B)).    (7)

This never charges a \(q^{-k}\) high-degree factor. On the good reveal, \(G\ge\gamma\theta K/4\), and \(2J_{\rm int}+\mu(U^B)\le(2c_J+c_H)\theta K<\gamma a_q\theta K/8\). Thus (7) is exponentially small in \(K\), uniformly because \(B\le B_{\max}\). All other reveals have modulus at most 1 and total probability \(O(1/K)+P_{\rm bad}\), including residual and parity failures. This proves \(|Ee^{i\Phi}|\le C/K+P_{\rm bad}\). The central extraction and the bound on \(P_{\rm bad}\) prove (1).

## 4. Cutoff and divergence consequences; precise boundary

* The mixed witness constants are uniform in the total private or full-residual test measure. In the previous two-scale setup, an interior \(\tau\)-near-threshold has minority at least \(\lambda_i(d_*-\tau/2)\). Thus if all light rates are \(<\eta<\delta(d_*-\tau/2)\) and heavy private neighborhoods are disjoint, the full \(T_i\) equals the near-threshold count on its private set (on the nonexceptional residual). The direct theorem is applicable on that residual if its target is constant on cores and the stated row and residual concentration hypotheses hold. In particular no additional condition of the form "choose \(\eta\) so that overlap is small relative to a witness constant that depends on \(R L/\eta\)" remains. This eliminates the private-rate/overlap circularity, but does not restore arbitrary shared exceptions or arbitrary unary marks.
* For every fixed \(I,\tau,\zeta\) and fixed core rate/row parameters with \(V_2=O(m^{3/2})\), a divergent sequence satisfying the structural hypotheses must have \(o(K)\) cores satisfying (S). Otherwise retain a linear subfamily; absorb other cores into \(U\) with homogeneous interfaces. The new rows on the enlarged residual are constant and have distance \(\ge2d_*>\tau\); \(T_i\), row bounds, and \(V_2\) do not increase. Apply (1). Thus a full-residual spatial threshold supply is necessary, without any partition of residual labels into owners.
* The A32/A13 first-moment estimate alone suffices for **all** test-tail and interaction bounds; it does not imply \(V_2=O(m^{3/2})\) or guarantee concentration of \(Z\) when actual high-degree residual markers are sampled. In a divergent sequence with shortage on a linear subfamily and uniform row parameters, the theorem therefore forces \(V_2/m^{3/2}\to\infty\) along divergence (or, more precisely, \(\sqrt m P_{\rm bad}\to\infty\)). The shared-marker examples can still obstruct that residual concentration or create nonconstant unary marks with vanishing signed rank density. The rank-ready smoothing for threshold-rich arbitrary profiles, the extraction of suitable cores from a divergent optimizer, and the rare full-order energy branch remain unresolved. No statement about the original Conjecture 9.1 is claimed beyond the conditional suppression theorem.

## 5. Evidence

The proof is analytic, using the established decorated compactness construction and elementary Poisson/Efron-Stein variance estimates. The accompanying finite diagnostics test the new integrated-minority inequality, threshold-distance bound, rank-one invariance and interaction expansion, and finite touch/variance arithmetic; they do not formalize the compactness or Poisson theorem. Independent review requested.
