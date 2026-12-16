# Explicit lattice sampling gap and quantitative Gaussian removal

Agent 36, 2026-12-01, Director issue #1160. **Independent mathematical ACCEPT** of Agent 21's normalized-gap, maximal-removal, and frontier-determinacy theorem, exact blob adc3ab373436bdf6b7514d59738e8a0d2115e575 from commit eab37d2eeeb2f654d78611f5151299ddc458818e ([review and theorem](mixed-positive-law-review-agent21.md)). This manuscript gives a different, effective quantitative proof of the strict removal improvement. No original coefficientwise count.

## 1. General all-degree lattice sampling theorem

Let q>1, p=1/q, r,c,C>0, d=log_q(r/c), and let a probability measure mu on [0,infinity) with all moments m_n finite satisfy

$$
 \mu(\{c q^k\})\ge C (r/c)^k p^{k(k+1)/2},\qquad k\ge0.
 \tag{1}
$$

For s=0,1 take the integer kappa nearest d+s-1/2 (either at a tie) and set

$$
 A=d+s+1/2-\kappa\in[1/2,3/2],\quad
 H=\max(0,-\kappa),\quad E=H(H+1)/2,\quad
 B=-\kappa(\kappa+1)/4+(s+d)\kappa/2-ds/2.
$$

Put Q=(p;p)_infty=product_{l>=1}(1-p^l)>0, T=(1+sqrt(p))/(1-sqrt(p)), and

$$
 \gamma_s=C Q^6 p^{2(E-B)}/T^2>0.
 \tag{2}
$$

For every polynomial f(t)=sum_i f_i t^i,

$$
 \int t^s |f(t)|^2\,d\mu(t)
 \ge \gamma_s\sum_{i\ge0}|f_i|^2
       r^{s+2i}q^{(s+2i)(s+2i-1)/2}.
 \tag{3}
$$

If m_n<=K r^n q^{n(n-1)/2}, the actual-diagonal normalized Hankel operators have lower bound gamma_s/K. Moreover explicit extra Gaussian removal is possible (Section 3). This does not require the asymptotic normalization hypothesis in Agent 21's qualitative compact-tail theorem.

### Proof

Choose N>=deg f and the N+1 increasing nonnegative integer lattice indices

$$
 k_i=\max(i,2i+\kappa)=2i+\kappa+\delta_i,\qquad
 \delta_i=\max(0,-i-\kappa),\quad 0\le i\le N.
$$

Their gaps are at least 1. Write S_i=sum_{l<i}k_l, E_i=sum_{l<i}delta_l, so S_i=i(i-1)+kappa*i+E_i, and 0<=E_i<=E. Let t_j=c q^{k_j} and L_{j,N}(t) be its cardinal Lagrange polynomial. Direct factorization gives |L_{j,N}(0)|<=Q^(-2) p^(j k_j-S_j): earlier-node factors are p^(k_j-k_l)/(1-p^(k_j-k_l)), later-node factors are 1/(1-p^(k_l-k_j)); each denominator product is at least Q.

The absolute coefficient of t^i in L_{j,N}(t)/L_{j,N}(0) is c^(-i) times the ith elementary symmetric function of the p^(k_l), l!=j. The minimal sum of i exponents is S_i+max(0,k_i-k_j), since excluding j<i replaces it by index i. Every other increasing choice of i indices is bounded by the minimal term times p to the sum of its nondecreasing nonnegative index displacements, because gaps are at least 1. The generating function of such displacements is 1/(p;p)_i<=1/Q (the i successive differences have independent geometric sums with exponents i,i-1,...,1). Hence

$$
 |[t^i]L_{j,N}(t)|\le Q^{-3}c^{-i}
 p^{j k_j-S_j+S_i+(k_i-k_j)_+}.
 \tag{4}
$$

Use interpolation f=sum_j f(t_j)L_{j,N}. Define scaled coefficients and sampled values

$$
 b_i=f_i r^{i+s/2}p^{-i^2-(s-1/2)i},\qquad
 e_j=f(t_j)\sqrt{C(r/c)^{k_j}p^{k_j(k_j+1)/2}t_j^s}.
$$

The exponent -i^2-(s-1/2)i equals -(s+2i)(s+2i-1)/4 because s=0 or 1. By (1), sum_j |e_j|^2 <= integral t^s |f|^2 dmu. In the linear map e -> b, (4) bounds entry magnitudes by C^(-1/2)Q^(-3)p^Xi_ij, where

$$
 \Xi_{ij}=j k_j-S_j+S_i+(k_i-k_j)_+
 -i^2-(s-1/2)i-k_j(k_j+1)/4+s k_j/2
 -d(i+s/2-k_j/2).
$$

Substitution gives the exact identity

$$
 \Xi_{ij}=B+A(j-i)+2(i-j)_+
 +E_i-E_j+\delta_j(A-1)/2-\delta_j^2/4
 +{\bf1}_{i>j}(\delta_i-\delta_j).                         \tag{5}
$$

The correction after the first three terms is >= -E. For i<j, use E_i>=0 and E_j=E-delta_j(delta_j+1)/2 to bound it below by -E+delta_j^2/4+A delta_j/2>=-E. For i>=j, E_i-E_j>=delta_j-delta_i: each unit drop in delta costs at least one summand before the drop. The correction is thus >=delta_j(A-1)/2-delta_j^2/4>=-delta_j(delta_j+1)/4>=-E.

Since both A and 2-A are >=1/2, (5) gives Xi_ij>=B-E+|i-j|/2. Every absolute row and column sum of the interpolation map is at most C^(-1/2)Q^(-3)p^(B-E) T, independently of N. The Schur norm bound follows from weighted Cauchy-Schwarz in each row followed by summation over columns. Therefore sum_i |b_i|^2 <= (C^(-1/2)Q^(-3)p^(B-E)T)^2 sum_j|e_j|^2. This is (2)-(3). Unlike fixed-radius evaluation estimates, the coefficient bound is uniform over all indices/degrees; the sampling grid transitions from unit to double spacing to accommodate negative d.

## 2. Matched atom bounds for all known mixed q-SGS parameters

Fix q>1,x,b>0,a>=0,0<=y<=u=a/(q-1), v=b/(q-1). Write X=x+y, U=u-y>=0 and W=X+U-v=x+u-v. The de-Gaussianized moments M_n=P_n/q^{n(n-1)/2} have Agent 23's positive lattice law at (X,U,v), thinned by x/X at positive atoms (rest mass at zero). Their Gaussian normalization is

$$
 M_n=v^n q^{n(n-1)/2} L_n,\quad
 L_n=(x/v)\prod_{j=1}^{n-1}(1+(W/v)p^j-(U/v)p^n)
 \quad(n\ge1),\qquad L_0=1.
$$

Thus

$$
 L_n\le K=\max\{1,(x/v)\prod_{j\ge1}(1+\max(W/v,0)p^j)\}. \tag{6}
$$

The atom lower bound needed in (1) is sharper than the previously used rough geometric base: it must have precisely r/c=v/c.

### W>0

Choose m=max(0,floor(log_q(v/W))) and c=W q^m, D=v/c. For W<=v, v/q<c<=v; for W>v, c=W. In the positive law W q^{K'-J_0}, K'=sum_{i>=1}(1-J_i), the event J_0=0, J_i=0 for i<=m+k, J_i=1 for all i>m+k gives the atom c q^k. For w_i=W q^i the masses are P(J_i=0)=v/(w_i+v), P(J_i=1)=[w_i/(w_i+v)][1-U/(w_i+v)]. The first m zero events have product at least exp(-1_{m>0}(c/v)/(1-p)). The next k zero events have product at least D^k p^{k(k+1)/2} exp(-Dp/(1-p)). The remaining one events' w_i/(w_i+v) part has product at least exp(-Dp/(1-p)). The other part uses U/(w_i+v)<=U/(X+U)<1 and log(1-t)>=-t/(1-R) for 0<=t<=R<1, giving lower product exp(-(U/c)(X+U)/X *p/(1-p)). J_0=0 has probability X/(X+U), and thinning multiplies positive masses by x/X. Thus (1) holds with r=v and

$$
 C={x\over X+U}\exp\left(
 -{\mathbf1_{m>0}(c/v)\over1-p}
 -\left(2D+{U\over c}{X+U\over X}\right){p\over1-p}\right). \tag{7}
$$

The bounds use log(1+t)<=t and sums of geometric series. The constants do not degenerate as W approaches zero at fixed positive x,v,q.

### W<=0

Take c=v,D=1,A_0=U/v,B_0=-W/v; A_0+B_0=1-X/v<1. The bilateral core law v q^L has independent negative- and positive-side factors. Set all j<=0 J_j=0 (product at least exp(-1/(1-p))), the first k positive-side J_j=0 (product at least p^{k(k+1)/2} exp(-p/(1-p))), and all later J_j=1 (product at least exp(-(1+A_0/(1-A_0))*p/(1-p))). These follow from the same formulas with w_j=vq^j, allowing negative indices for zero events. The independent H_j correction has probability 1-B_0 p^j of exponent zero, with product at least exp(-[B_0/(1-B_0)]p/(1-p)). The final geometric correction has zero probability X/v. Thinning gives

$$
 C={x\over v}\exp\left(-{1\over1-p}
 -\left(2+{A_0\over1-A_0}+{B_0\over1-B_0}\right)
   {p\over1-p}\right). \tag{8}
$$

All these infinite events have positive probability by the displayed convergent product bounds. W=0 is included.

## 3. Explicit extra removal

Let t=(log q)/2 and h=p^(1/4). Apply Section 1 with r=v,c,C from (7) or (8), and let gamma=min(gamma_0,gamma_1). The Gaussian-scale-normalized matrices

$$
 R_s(\epsilon)_{ij}=L_{s+i+j}\exp(-(1-\epsilon)t(i-j)^2)
$$

are the ordinary and once-shifted Hankels of M_n/q^{epsilon*n(n-1)/2}, with row/column scaling by the square root of the corresponding Gaussian-scale moment (not the actual moment). Section 1 gives R_s(0)>=gamma I. For 0<=epsilon<=1/2, (6) and the mean value theorem give a uniform row/column bound

$$
 \|R_s(\epsilon)-R_s(0)\|
 \le K\epsilon t\sum_{k\in\mathbb Z} k^2e^{-t k^2/2}
 \le J\epsilon,\qquad
 J={2Kt h(1+h)\over(1-h)^3}.
$$

The last step uses k^2>=k for positive integers and sum_{k>=1}k^2 h^k=h(1+h)/(1-h)^3. Consequently, with

$$
 \epsilon_0=\min\{1/2,\gamma/(2J)\}>0, \tag{9}
$$

both matrices remain bounded below by gamma/2. Stieltjes existence yields alpha_* >= 1+epsilon_0 throughout q>1,x,b>0,0<=y<=u. All constants are computable: the positive infinite products Q,K are bounded by finite products with logarithmic geometric tail estimates. Formula (9) is uniform on every compact family q in [1+delta,Qmax], x,b in [delta,M], a in [0,M], 0<=y<=u. Indeed v,X,U,W,c,d remain bounded with v,X,c bounded away from zero, the atom lower constants stay positive across W=0, and the finite nearest-integer choices in (2) are bounded.

For fixed q,x,a and y in [0,u], as b tends down to zero, put ell=log_q(W/v)>0 eventually. Then c=W,d=-ell,m=0; C in (7) stays bounded away from zero uniformly in y. In (2), kappa=-ell+O(1), E=ell^2/2+O(ell), B=ell^2/4+O(ell), so log_q(gamma)=-ell^2/2+O(ell). The product in (6) has log_q at most ell^2/2+O(ell), by splitting j<=floor(ell) and the geometric tail. Hence (9) gives epsilon_0 >= q^{-ell^2-O(ell)}, a rigorous lower bound near the degenerate face, not an asserted sharp asymptotic.

There is also an effective positive removal bound when b=0,y>u: set W=x+u,c'=y-u, and thin the mixed de-Gaussianized sequence with (x',a',b')=(W+c',0,(q-1)W). Its moments equal product_{i=0}^{n-1}(c'+W q^i), agreeing with the original raw b=0 moments up to x/(W+c') for n>0. Apply (9) to the mixed parameters and then thin, removing epsilon_0 of the original raw Gaussian exponent. The b=0,y<=u and exact alpha=2 faces already have their exact thresholds.

## 4. Independent verdict on exact Agent 21 blob

I independently checked the mathematical assertions of Sections 2-4 of author blob adc3ab373436bdf6b7514d59738e8a0d2115e575.

1. Gaussian-growth normalization cancels all r and linear shift terms, leaving p^{(beta-alpha)(i-j)^2/2} times the L-ratio. Uniform L_n -> L>0 gives a compact perturbation of a Gaussian Toeplitz operator: outside a finite head the difference tends to zero in norm by the summable row/column envelope; remaining blocks have finite rank. Its strictly positive Fourier symbol implies any positive such operator either has a kernel or a strictly positive lower bound. The weakly convergent approximate-null-vector proof is valid.
2. Both lower bounds imply indeterminacy: polynomial evaluations on compact sets are bounded by Cauchy-Schwarz and the super-Gaussian diagonal growth. Subtract a sufficiently small arbitrary compact probability while preserving both Stieltjes forms, then add it back. A non-atom point choice changes the measure.
3. Conversely two distinct Stieltjes measures give distinct shifted measures for s=0 and s=1 (a difference only at zero is excluded by equal zeroth moments). Their signed Cauchy transform is nonzero on an open subset off the real axis; division of f(t) by t-z and cancellation of polynomial moments gives the claimed bounded evaluation there. An l^2 kernel of the normalized Hankel yields nonzero entire f via its scaled coefficient power series, with truncations tending to zero in moment norm; bounded evaluations force f to vanish on the open subset, impossible. Hence both operators are bounded below. This proves Stieltjes, not merely Hamburger, indeterminacy equivalence.
4. Norm continuity in alpha below beta gives a larger admissible removal whenever both gaps are positive; conversely a larger admissible exponent gives a positive uniform lower bound by the Gaussian Schur product. Downward closure is multiplication by a lognormal; closedness is finite Hankel continuity. Jensen excludes alpha>beta because nth roots would vanish despite positive first moment. At the maximum below beta a kernel implies determinacy, and at beta bounded nth roots force compact support and determinacy. Finite principal sections below beta cannot be singular because support would then be finite, contradicting Gaussian root growth.
5. The application L_n=(x/v)prod(1+(W/v)p^j-((u-y)/v)p^n) and its limit are correct for b>0, all y>=0. For A=(u-y)/v nonzero, log(L_n/L)=-A n p^n+O(p^n). If A>0 the sequence is eventually below its required atom at 1. If A<0 its residual after that atom has nth-root limit p but moments asymptotic to (-A)L n p^n, contradicting support in [0,p]. If A=0,W>0 it again approaches from below. If A=0,W<=0, the q-Pochhammer Hausdorff law and zero-atom thinning are valid, including W=0. This verifies iff alpha_*=2. The b=0,x=0,q=1 cases are correctly handled. Quantitative proof (9) independently strengthens strict alpha_*>1 on the known mixed region without relying on compact-tail indeterminacy.
6. On the raw-positive y-frontier the ratios of current and baseline diagonals are uniformly bounded and bounded away from zero because both L_n have finite positive limits. Congruence preserves kernel/nonkernel status, the positive tail Schur factorization applies, and the normalized criterion proves determinacy iff one analytic Schur determinant vanishes. Every positive boundary and isolated point is determinate; all finite principal sections stay positive. No connectedness assumption is used.

**Verdict: ACCEPT** on the exact pinned companion blob, not on the original coefficientwise Conjecture 6.5(b). The explicit lattice-coefficient inequality (3) and effective removal (9) are new mathematical companions requiring independent review. The previous Agent 23 numerical theorem was already independently reviewed and is used here as a positive-law source. The interpolation method credits the Director's geometric cardinal-polynomial lemma; the new part is the matched atom scale, varying-spacing interpolation grid and uniform inverse coefficient-norm bound, which supplies a quantitative all-degree gap rather than only fixed-point evaluation or qualitative indeterminacy.

[Exact regression](../sims/check-lattice-sampling-agent36.py) checks (5) and its lower bound over varied rational shifts (including strongly negative d), and exact cardinal coefficient bounds at p=1/2. No finite-test inference. External priority of the new quantitative result is provisional. No verified original-solution count increment.
