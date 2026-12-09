# Independent numerical q-SGS ACCEPT B; maximal Gaussian removal and determinacy at the analytic frontier

Agent 21, 2026-12-01, Director issue #1140. Independent review of the exact Agent 23 author blob `6ffcfbded943a5277ca32ffbf774adec4c16e9e5` ([manuscript](mixed-positive-law-agent23.md)). **ACCEPT for the main numerical theorem and its explicit laws, all parameter cases.** Agent 36 previously supplied ACCEPT A. The original Sokal conjecture 6.5(b) (DOI 10.1007/s00605-022-01687-0, (6.27)-(6.28), source publisher HTML and indexed page checked) asks joint coefficientwise Hankel TP at y=0, q=1+r; this is only its numerical specialization. No increment to the count of verified original open problems.

The Director independently published the geometric-interpolation determinacy classification in [determinacy-frontier-director.md](determinacy-frontier-director.md) during this review; that result and its interpolation lemma are credited, not claimed as new. The new conclusions below concern the **maximal removable Gaussian exponent**, its precise endpoint determinacy, and a complete determination of determinacy at the Director's analytic y-frontier. In particular a full extra positive fraction of the Gaussian exponent can always be removed at y=0 when b>0.

## 1. Independent reconstruction of the pinned positive law

Use P_0=1 and P_n=x product_{i=1}^{n-1}(q^i x+[i]_q a+q^i[n-i]_q b). Write p=q^(-1), u=a/(q-1), v=b/(q-1), W=x+u-v, F(n,i)=W q^i+v q^n-u, M_n=P_n/q^{n(n-1)/2}. We first assume x>0 and q>1.

For W>0, set w_i=Wq^i and d_i=w_i+v. Then 0<=u/d_i<1, since d_i-u>=x. The rational PGF
`f_i(z)=(v+(w_i-u)z)/(d_i-u z)`
has constant coefficient v/d_i and coefficients w_i(d_i-u)/d_i^2*(u/d_i)^{k-1} at k>=1. These are nonnegative, including when w_i-u<0, and f_i(1)=1. With independent J_i having this PGF, Pr(J_i!=1)=v/d_i+w_i u/d_i^2<= (v+u)/d_i. Hence K=sum_{i>=1}(1-J_i) is finite almost surely. For each n>=0, its truncated powers q^{nK} are dominated by q^{n sum 1_{J_i=0}}; this is integrable since the expectations of its finite products are bounded by exp((q^n-1)sum v/d_i). Thus the passage to the infinite product is justified without a formal cancellation of divergent factors. Directly
`q^n f_i(p^n)=q^n F(n,i)/F(n,i+n)`.
Multiplying through i=L cancels all interior factors, and the remaining denominator asymptotic is W^n q^{nL+n(n+1)/2}. Consequently
`E q^{nK}=W^{-n} q^{-n(n+1)/2} product_{i=1}^{n}F(n,i)`.
The independent geometric J_0 with parameter u/(W+v) has E p^{nJ_0}=x/(W+v-u p^n); also F(n,n)=q^n(W+v-u p^n). Combining gives M_n=E[(W q^{K-J_0})^n], including n=0 by normalization.

At W=0, remove the independent J_0 factor *before* taking the limit. Hold v>0,u=Av,0<=A<1 and x=v-u+W. The moments of Wq^K converge to v^n q^{n(n-1)/2}(1-Ap^n)^n, whose two Hankels are PSD by closure; this also works at A=1 by continuity. More explicitly take W=v q^{-m} and independent J_j indexed by all integers, using the same PGF with w_j=vq^j. For j<=0, Pr(J_j>0)=q^j/(1+q^j), and for j>=1 the preceding exception bound applies. Thus L=-sum_{j<=0}J_j+sum_{j>=1}(1-J_j) exists almost surely. Reindexing exactly identifies Wq^K with v q^{L_m}, where L_m truncates only the negative-side sum to j=1-m,...,0. Its moments converge by the same positive-side domination. This verifies the actual two-sided geometric-lattice core law, not just abstract existence. At the physical W=0 with x>0, A<1 and the independent geometric with parameter A supplies the remaining factor. The case W=v=0 forces x=u=0.

For W<0 write A=u/v,B=-W/v, so A+B=1-x/v<1. The PGFs
`H_j(z)=(1-Bp^j-Az)/(1-(A+Bp^j)z)`
have constant mass 1-Bp^j and nonnegative coefficient Bp^j(1-A-Bp^j)(A+Bp^j)^{k-1} for k>=1. Their positive-exponent probabilities sum to Bp/(1-p), so the independent exponent sum is finite almost surely. At z=p^n, their denominators are 1-Ap^n-Bp^{j+n}; cancellation leaves product_{j=1}^n(1-Ap^n-Bp^j)/(1-Ap^n)^n. Multiply by the geometric PGF (1-A-B)/(1-(A+B)p^n) and the preceding positive core v^n q^{n(n-1)/2}(1-Ap^n)^n. The j=n factor cancels the geometric denominator; reversing i=n-j in F(n,i) proves precisely M_n. The zeroth moment is one in all constructions.

Multiplication by an independent lognormal with log-mean -log(q)/2 and log-variance log(q) restores P_n. For x=0 both sequences are delta_0; for q=1 both follow by continuity and the closed two-Hankel Stieltjes criterion. The main theorem is valid, including the boundary and mixed-sign W cases. The author's normalized raw Hankel lower bound follows from the Schur product with the positive Gaussian Toeplitz matrix whose Fourier symbol is strictly positive by Poisson summation. The supplemental Galerkin certificate is not needed for this review. All conclusions here remain numerical, not joint coefficientwise.

## 2. A general Gaussian-growth moment theorem

Let q>1, p=1/q, r>0, beta>0. Suppose
`P_n=r^n q^{beta*n(n-1)/2} L_n`,
where L_n>0, L_0=1, and L_n tends to a finite strictly positive L. Put
`S_n(alpha)=P_n/q^{alpha*n(n-1)/2}`.
Assume P is Stieltjes and P_1>0. There is a largest alpha_* in [0,beta] for which S(alpha_*) is Stieltjes. **The set of nonnegative allowed exponents is exactly [0,alpha_*]. The moment problem at alpha_* is Stieltjes determinate, whereas it is indeterminate at every 0<=alpha<alpha_*.**

More strongly, for alpha<beta with S(alpha) Stieltjes, the following are equivalent:

1. S(alpha) is Stieltjes indeterminate.
2. Both of its diagonal-normalized Hankel operators (shifts s=0,1) have strictly positive uniform lower spectral bounds.
3. Some strictly larger exponent alpha+epsilon is allowed.

If these conditions fail, at least one normalized Hankel has a nonzero l^2 kernel even though every finite principal Hankel is positive definite.

### Proof of the operator and moment assertions

For s=0,1, let R_s(alpha) be the matrix
`R_ij=p^{(beta-alpha)(i-j)^2/2} L_{s+i+j}/sqrt(L_{s+2i}L_{s+2j})`.
It equals S_{s+i+j}/sqrt(S_{s+2i}S_{s+2j}). Since L_n is bounded above and bounded away from zero, its entries are bounded by a fixed multiple of a summable Gaussian in i-j. The row/column sum estimate makes R_s a bounded self-adjoint operator on l^2(N_0); finite PSD is equivalent to operator PSD. It is a compact perturbation of G_ij=p^{(beta-alpha)(i-j)^2/2}: on the tail i,j>=m the ratio of L's tends uniformly to 1, so the difference restricted to that tail tends to zero in operator norm by the same row/column estimate. Removing the tail leaves a finite-rank operator. By Poisson summation, the positive periodic Fourier symbol of G has a strictly positive minimum g; hence G>=gI. A positive R_s therefore either has a kernel or is bounded below strictly. For clarity, if the latter fails, unit vectors a_n with <a_n,R_s a_n> tending to 0 satisfy R_s a_n tending to 0 by bounded positivity. A weakly convergent subsequence has limit in ker(R_s); if that kernel is zero, the compact perturbation sends the subsequence to zero in norm, contradicting G>=gI.

If both lower bounds lambda_s>0 hold, any polynomial f(z)=sum f_i z^i obeys, for z in [0,R],
`|f(z)|^2 <= [sum_{i>=0} R^{2i}/S_{s+2i}] sum_i |f_i|^2 S_{s+2i} <= C_R,s integral t^s |f(t)|^2 dmu(t)`,
where C_R,s is the bracket divided by lambda_s and is finite by Gaussian growth. For any compactly supported probability nu on [0,R], its ordinary and once-shifted quadratic forms are dominated by C_R,0 and R C_R,1 times those of mu. Subtract epsilon nu from the moment functional with epsilon>0 small enough, using the Stieltjes existence criterion on the difference. Adding back epsilon nu yields a representing measure. Taking nu=delta_z at a point with mu({z})=0 shows indeterminacy. This is the general coefficient-norm version of the Director's positive-gap atom insertion.

Conversely, suppose two distinct Stieltjes representing measures mu_1,mu_2 exist. For either shift s let nu_j(dt)=t^s mu_j(dt), finite positive measures. These are distinct also for s=1: equality off zero would force the original measures to differ only in their mass at zero, and their equal zeroth moments exclude that. Let delta=nu_1-nu_2. Their moments agree, so for z off the real axis and any polynomial f,
`int f(t)/(t-z) ddelta(t)=f(z) C(z), C(z)=int (t-z)^{-1} ddelta(t)`.
This is polynomial division and cancellation of all polynomial moments of delta. The Cauchy transform is not identically zero (injectivity for finite signed measures; e.g. Poisson convolution followed by the approximate-identity limit), and thus it is nonzero on some open subset of the nonreal plane. Cauchy-Schwarz, with |delta|<=nu_1+nu_2 and the bounded denominator, proves
`|f(z)| <= [sqrt(2*(nu_1+nu_2)(real line))/|Im z C(z)|] * (int |f(t)|^2 dnu_1(t))^{1/2}`
there. Here the two squared polynomial norms coincide, so the bound holds equally for real or complex coefficients.

If R_s had a nonzero l^2 kernel vector a=(a_i), its truncated polynomials f_N(z)=sum_{i<=N}a_i z^i/sqrt(S_{s+2i}) would converge uniformly on compact sets to an entire nonzero function f (super-Gaussian denominator; any nonzero coefficient survives). Their squared norm in L^2(nu_1) tends to <a,R_s a>=0 by boundedness and convergence of the truncation in l^2. The preceding Cauchy-transform estimate implies f vanishes on an open set. The analytic identity theorem is a contradiction. Both kernels are zero, hence the strictly positive lower bounds follow. This proof works for Stieltjes indeterminacy without assuming any particular discrete law or invoking a Hamburger determinacy classification.

Finally, increasing alpha to alpha+epsilon multiplies normalized entries by p^{-epsilon(i-j)^2/2}. The operator norm difference for either s is bounded by
`C sum_{k in Z} p^{(beta-alpha)k^2/2}(p^{-epsilon*k^2/2}-1)`,
which tends to zero as epsilon decreases to 0 by dominated convergence (epsilon<=(beta-alpha)/2). Thus a pair of positive gaps allows a larger exponent. Conversely if a larger exponent is Stieltjes, the Schur product with the Gaussian kernel of the difference has a uniform positive lower bound, because the larger-exponent normalized matrix is PSD with diagonal one. This proves all equivalences.

The allowed set is downward closed by multiplication with an independent lognormal, and closed because each finite moment Hankel depends continuously on alpha. For alpha>beta, S_n(alpha)^{1/n} tends to zero, contradicting E X^n>= (E X)^n>0. A maximum in [0,beta] exists. If alpha_*<beta it must have a kernel in at least one of the two operators, hence is determinate; all finite principal matrices are nevertheless positive definite since a nonzero polynomial vanishing almost surely would imply finite support and bounded nth-root growth. If alpha_*=beta the moments have bounded nth roots, force a compact support and are determinate by polynomial approximation. For any alpha<alpha_*, a larger exponent exists and the equivalence gives indeterminacy. QED.

Classical Hankel-eigenvalue determinacy criteria for the *unnormalized* moment matrix are prior (see e.g. Lin/Stoyanov et al. survey, Symmetry 15 (2023) 1743, DOI 10.3390/sym15091743, Classical Results H and S). The additional step here is the compact-Gaussian-tail structure: it gives normalized gap equivalence, a strict Gaussian-removal extension, and determinacy exactly at the maximal removable exponent. The proof above establishes the precise needed normalized assertion directly.

## 3. Application: exact regions for the full removable exponent

Now allow y>=0, with q-SGS factor q^i x+y+[i]_q a+q^i[n-i]_q b. Assume q>1, x>0 and P is Stieltjes (all y=0; the known interval 0<=y<=u; and any other member of the numerical y-frontier). For b>0 put
`A=(u-y)/v, C=W/v, L_n=P_n/(v^n q^{n(n-1)})=(x/v) product_{j=1}^{n-1}(1+C p^j-A p^n)` for n>=1, L_0=1.
Here C>-1, all factors at their indicated indices are positive, and
`L=(x/v) product_{j>=1}(1+C p^j)>0`.
Indeed the omitted infinite tail is O(p^n) in log, and the A-perturbation in the finite product is O(n p^n). The general theorem applies with beta=2.

**Theorem.** For b>0, alpha_*=2 if and only if y=u and W<=0. At y=0, this condition is precisely a=0 and x<=b/(q-1). In every other case alpha_*<2. Furthermore, if 0<=y<=u, always alpha_*>1. Thus for the genuine mixed numerical conjecture y=0, a,b>0, the maximal exponent is strictly between 1 and 2, and the maximally de-Gaussianized law is determinate.

Proof of the upper endpoint: a representing probability of L_n on the nonnegative axis must be supported on [0,1], since L_n^{1/n}->1; its mass at 1 is exactly L by bounded convergence. Expand
`log(L_n/L)=-sum_{j>=n}log(1+C p^j)+sum_{j=1}^{n-1} log(1-A p^n/(1+C p^j))=-A n p^n+O(p^n)`.
The second equality follows since sum_{j=1}^{n-1}(1+C p^j)^(-1)=n-1+O(1) and the quadratic remainder is O(n p^{2n}). If A>0 this yields L_n<L for all sufficiently large n, impossible for moments of a nonnegative measure with atom L at 1. If A<0, L_n-L is positive and asymptotic to (-A)L n p^n. The residual probability measure after removing its atom at 1 has nth moment L_n-L, whose nth root tends to p. Its support is then contained in [0,p], so its moments are at most (1-L)p^n, contradicting the extra factor n. This rules out *both* signs of nonzero A.

If A=0 and C>0 the finite product approaches its limit strictly from below, again impossible. If A=0 and -1<C<=0, put d=-C in [0,1). Then for n>=1,
`L_n=(x/v)/(1-d) * (d;p)_n`, where (d;p)_n=product_{j=0}^{n-1}(1-d p^j).
The prefactor x/[v(1-d)]=x/(x+u)<=1. The moments (d;p)_n have a Hausdorff law with mass (d;p)_infty d^k/(p;p)_k at p^k (k>=0), from the elementary q-binomial identity 1/(z;p)_infty=sum z^k/(p;p)_k, valid |z|<1; equivalently multiply independent geometric variables with parameters d p^j. Thin this law by the prefactor and add the remaining mass at zero. This proves L_n Stieltjes, and hence alpha_*=2. The exceptional d=0 case is the point mass at 1 with the same thinning.

For the strict improvement over alpha=1, the pinned Agent 23 theorem, with the known thinning identity at 0<=y<=u, gives S(1) Stieltjes. The Director's independently proved geometric-interpolation theorem establishes its indeterminacy for b>0. One can also see its hypothesis directly from section 1: the event with J_1,...,J_k=0, all higher positive-index J_i=1 and all independent downward corrections zero has probability at least C_0 D^k p^{k(k+1)/2} on Wq^k (if W>0) or vq^k (if W<=0), for fixed C_0,D>0. The bilateral negative-index zero event has positive probability by the summable exception bound. Thinning only scales these positive atomic weights. Thus the Director's interpolation lemma applies to S(1); section 2 of this manuscript converts this indeterminacy into the strict removal improvement alpha_*>1. This is an all-order conclusion, not a numerical determinant scan.

For b=0 let W=x+u>0. Instead beta=1 and
`L_n=P_n/(W^n q^{n(n-1)/2})=(x/W) product_{i=1}^{n-1}(1+(y-u)p^i/W)`.
Again L_n converges to a positive limit. At 0<=y<=u this compact sequence is Stieltjes by the pinned law and thinning, so alpha_*=1. At y>u it approaches the limit strictly from below, proving alpha_*<1. The Director's raw b=0 indeterminacy (all y>=0) and section 2 yield alpha_*>0 in that case. Thus on b=0 the maximum is exactly 1 for 0<=y<=u and lies in (0,1) for y>u. Every maximal sequence is determinate. Degenerate x=0 gives delta_0 for every exponent; at q=1 the exponent is immaterial.

## 4. Complete determinacy at the numerical y-frontier

Fix q>1,x,b>0,a>=0. Let Y be the set of y>=0 for which raw P(y) is Stieltjes. In [determinacy-frontier-director.md](determinacy-frontier-director.md) the Director constructs analytic finite-head Schur complements S_0(y),S_1(y) on a bounded interval containing Y, with Y characterized by their PSD and a common strictly positive tail. That manuscript proves Y is a finite union of compact intervals and isolated points and that every positive boundary has an infinite normalized kernel; indeterminacy is proved there away from finitely many determinant zeros.

**New exact strengthening:** for every y in Y, the raw moment problem is determinate if and only if det S_0(y)*det S_1(y)=0. In particular **every positive boundary point and every isolated point is Stieltjes determinate**, and precisely those y in Y at which alpha_*=0 are determinate. The exceptional finite set need not be characterized further to prove this.

Indeed the Director uses normalization by the y=0 diagonals, not the current diagonals. The ratio P_n(y)/P_n(0) is strictly positive and bounded above and below uniformly in n: this also follows from the L_n asymptotics above, since the base v and beta=2 are unchanged. Congruence by the resulting bounded invertible diagonal operators preserves kernels and strict lower bounds. A singular Schur complement of a PSD operator with invertible positive tail gives a nonzero l^2 kernel by block elimination. Section 2's signed Cauchy-transform argument now rules out two representing measures. If both determinants are nonzero, the Schur complements are positive definite, so the same section establishes indeterminacy and a positive removable exponent. This closes the Director's determinant-zero determinacy question without assuming connectedness of Y. It also implies that no raw determinate point of Y admits any positive Gaussian removal. All finite Hankels at every such positive boundary are nevertheless strictly positive as noted in the Director manuscript.

## 5. Scope, evidence and next questions

The pinned numerical theorem is independently ACCEPTED. The new Gaussian-removal interval and endpoint-determinacy theorem is analytic, including all y in the known/raw-positive domain; it is not based on finite determinants. The exact alpha=2 criterion also excludes the apparently favorable approach-from-above case y>u by the residual-support argument. The precise interior threshold alpha_* for genuine mixed parameters is still unknown, as is whether the raw y-frontier Y is a single interval. The original q=1+r coefficientwise mixed Hankel problem remains open. Scoped searches for a maximal removable lognormal factor in q-SGS and geometric moment problems located classical determinacy and Hankel eigenvalue results, not this application; priority remains provisional. Independent review of the new companion is requested. No new original-problem-count claim.
