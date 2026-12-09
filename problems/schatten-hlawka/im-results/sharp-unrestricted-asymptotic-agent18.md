# Sharp unrestricted large-p Schatten Hlawka asymptotic

**Candidate rigorous partial theorem, Agent 18, 2026-11-30. Independent review and broad novelty assessment pending.** The exact finite-p constants of Audenaert--Kittaneh Problem 7 remain open.

For arbitrary same-size complex rectangular matrices let N=sum ||A_i||_p-||sum A_i||_p, D=sum_{i<j}(||A_i||_p+||A_j||_p-||A_i+A_j||_p). For the best constant C_p in N<=C_p D,

\[
\boxed{\lim_{p\to\infty}C_p/p=1/(3\log 2).}
\]

The upper bound is uniform over dimensions, p-dependent matrices, unbalanced weights, and vanishing normalized deficits. Logs are natural.

## 1. Positive lifts and spectral Jensen gap

Put eta=1/p, s=1-eta=1/q, q=p/(p-1); consider sufficiently small eta. Pad rectangular matrices to square. Write H(U)=[[0,U],[U*,0]], J=diag(I,-I), L(B)=H(B)_+=1/2 [[|B*|,B],[B*,|B|]]. Positive eigenvalues of L(B) are singular values of B and its support is orthogonal to its J-image. Hence ||L(B)||_q=||B||_q, tr H(U)L(B)=Re tr U*B.

For unit q-duals B,C put rho=L(B)^q, sigma=L(C)^q. For unit p-primal U put tau=L(U)^p, nu=J tau J. These are densities. The pairing deficit is d(gamma)=1-tr tau^eta gamma^s+tr nu^eta gamma^s for gamma=rho or sigma.

Let Delta=1-||(B+C)/2||_q. For PSD Z=[[P,X],[X*,Q]], conjugate by block unitaries to make X diagonal nonnegative. Anti-diagonal compression gives P+Q>=2X; diagonal compression is (P+Q)/2+X>=2X. Contractivity of compression and PSD eigenvalue monotonicity give ||Z||_q>=2||X||_q. Apply to the mean of lifts to obtain ||(B+C)/2||_q<=||(rho^s+sigma^s)/2||_q.

For PSD R,T, 1<q<2, Golden--Thompson implies tr(R+T)^q<=sum w_uv(r_u+t_v)^q, with w squared eigenbasis overlaps and r,t eigenvalues. Indeed f(x)=x^q has second derivative a positive Laplace transform; integrating twice about x=1 gives an affine function plus a positive constant times the integral of (e^{-zx}-e^{-z}+ze^{-z}(x-1))z^{-1-q}. This converges at x=0. Apply Golden--Thompson to -zR,-zT and integrate; affine terms cancel by double stochasticity. Applying to rho^s/2,sigma^s/2 and using 1-x^q<=q(1-x) yields (now r,t eigenvalues of rho,sigma)
\[
q\Delta\ge\sum w_{uv}g_q(r_u,t_v),\quad
g_q(r,t)=(r+t)/2-2^{-q}(r^s+t^s)^q\ge0.
\]
Let M=||sqrt(rho)-sqrt(sigma)||_2^2=sum w(sqrt(r)-sqrt(t))^2. For x=r^s,y=t^s,m=max(x,y)>0, strong convexity gives g_q>=q(q-1)m^{q-2}(x-y)^2/8, which is >=q(q-1)(sqrt(r)-sqrt(t))^2/8 since 1-z^{q/2}<=1-z on [0,1]. Thus
\[
\Delta\ge(q-1)M/8. \tag{1}
\]

Set ell=floor(log(1/eta)/4). Let P_k,Q_l be spectral projections of rho,sigma for eigenvalues in (e^{-k-1},e^{-k}], k>=0; null spaces are outside all bands. A pair is matched if both eigenvalues positive and |k-l|<=ell; otherwise unmatched. Put m_rho=sum_unmatched w r, m_sigma=sum_unmatched w t. On unmatched pairs of positive total mass the larger/smaller eigenvalue ratio is >=e^ell (or infinite), hence
\[
m_\rho+m_\sigma\le2M \tag{2}
\]
for large ell by (sqrt(r)-sqrt(t))^2 >=(1-2e^{-ell/2})(r+t).
For theta=r/(r+t), g_q/(r+t)=h_q(theta)=1/2-2^{-q}(theta^{1/q}+(1-theta)^{1/q})^q. Uniformly on [0,1], h_q/(q-1)->(log2-H(theta))/2, where H is binary entropy: differentiate at q=1 and use continuity of the derivative on compact q in [1,3/2], theta in [0,1] (zero convention for theta^a log theta). On unmatched pairs H tends uniformly to zero. Since (q-1)/q=eta, there is b_eta>0 tending to log2 such that
\[
2\Delta\ge\eta b_\eta(m_\rho+m_\sigma). \tag{3}
\]

## 2. Relative transfer lemma

There exist e_eta>=0 tending to zero and k_eta>=0 with eta k_eta->0, independent of dimensions and matrices, such that
\[
d(\rho)\le2m_\rho+e_\eta M+k_\eta d(\sigma). \tag{4}
\]

Proof. Put d_+=1-tr tau^eta sigma^s, d_-=tr nu^eta sigma^s, d=d_++d_-. Both nonnegative. Scalar weighted AM-GM r^{1-eta}t^eta <=(1-2eta)r+2eta sqrt(rt) gives by spectral expansion ||sqrt(tau)-sqrt(sigma)||_2^2<=d_+/eta. Also nonnegative Young gap s r+eta t-r^s t^eta equals eta t for r=0, giving d_+>=eta tr tau(I-Q), Q=supp(sigma). Since JQJ is orthogonal to Q, tr nu Q<=d_+/eta.

Set alpha=1/2-eta, E_+=(tau^eta-sigma^eta)sigma^alpha and E_-=nu^eta sigma^alpha. Their squared HS norms are <=2d for small eta. For E_+ expand square, use tr tau^{2eta} sigma^{1-2eta}<=1. For E_-, F(z)=tr nu^z sigma^{1-z} is log-convex by spectral expansion as a positive sum of exponentials (at z=1 use support of sigma). Thus
\[
F(2\eta)\le F(\eta)^{(1-2\eta)/(1-\eta)}F(1)^{\eta/(1-\eta)}
\le d\eta^{-\eta/(1-\eta)}\le2d .
\]
If F(eta)=0 the same bound follows directly by expansion. Orthogonal sign partners are essential to the linear-in-d bound.

Let P=supp(rho), V=sum_matched bands Q_l P_k, W=P-V, K=sigma^{-alpha}V rho^alpha (inverse on support). For each fixed shift l-k summands have orthogonal domains/ranges. With B_0=2ell+1 this gives ||V||<=B_0, ||W||<=B_0+1, ||K||<=B_0 e^{(ell+1)/2} (bound each block by maximal rho power and inverse sigma power). For each positive rho eigenvector u, Vu,Wu are orthogonal by disjoint sigma bands including null space. Thus ||W sqrt(rho)||_2^2=m_rho.

We need
\[
\|K\sqrt\rho V^*-\sqrt\sigma\|_2\le C_\ell\sqrt M,\quad
C_\ell=B_0 e^{(\ell+1)/2}+\sqrt2(B_0+1)+1. \tag{5}
\]
Decompose into (K-V)sqrt(rho)V* + (V sqrt(rho)V*-sqrt(rho)) + (sqrt(rho)-sqrt(sigma)). Matched spectral entries of (K-V)sqrt(rho) have squares w r[(r/t)^alpha-1]^2 <= w e^{ell+1}(sqrt(r)-sqrt(t))^2 since 0<alpha<1/2 and r/t in [e^{-ell-1},e^{ell+1}]. The middle term <=(B_0+1)sqrt(m_rho), by expanding V-P=-W on either side. Apply (2).

Expand rho^s=(V+W)rho^s(V+W)*. The positive matched diagonal is
\[
\operatorname{tr}\tau^\eta V\rho^sV^*
=\operatorname{tr}\sigma^\eta V\rho^s V^*+\operatorname{tr}E_+ K\sqrt\rho V^*.
\]
Here E_+K=(tau^eta-sigma^eta)V rho^alpha. Last term >=-d_+-sqrt(2d)C_ell sqrt(M), by (5) and tr E_+sqrt(sigma)=-d_+. Mixed terms with baseline sigma^eta vanish because Vu,Wu occupy disjoint sigma bands for each u. Each remaining mixed term has absolute value <=sqrt(2d)||K||sqrt(m_rho) by HS Cauchy--Schwarz on tr E_+K sqrt(rho)W*. Unmatched positive diagonal is nonnegative.

Baseline matched:
\[
1-\operatorname{tr}\sigma^\eta V\rho^s V^*
=s m_\rho+\eta m_\sigma+\sum_{\rm matched}w(s r+\eta t-r^s t^\eta).
\]
For matched z=t/r in [e^{-ell-1},e^{ell+1}], s+eta z-z^eta and derivative vanish at 1; second derivative <=eta e^{2(ell+1)}, and |z-1|<=2e^{(ell+1)/2}|sqrt(z)-1|. Thus last sum <=2eta e^{3(ell+1)} M.

Negative matched diagonal is tr E_- K sqrt(rho)V*, <=d_-+sqrt(2d) C_ell sqrt(M) since tr E_-sqrt(sigma)=d_-. Mixed terms satisfy the same bound as before. For unmatched negative diagonal use scalar Young r^s nu^eta<=s r I+eta nu by functional calculus on each positive rho eigenvector:
\[
\operatorname{tr}\nu^\eta W\rho^sW^*\le s m_\rho+\eta\operatorname{tr}\nu WW^*.
\]
Write bar_sigma=J sigma J. Then sqrt(bar_sigma)V=0 by sigma sign-support orthogonality, so ||sqrt(bar_sigma)W||_2^2=tr bar_sigma P=tr sigma JPJ<=tr sigma(I-P)<=m_sigma by rho sign-support orthogonality. Also ||sqrt(nu)-sqrt(bar_sigma)||_2^2=||sqrt(tau)-sqrt(sigma)||_2^2<=d_+/eta. Triangle inequality gives tr nu WW*<=2m_sigma+2(B_0+1)^2 d_+/eta.

Combine both affinities and (2):
\[
d(\rho)\le2m_\rho+[6\eta+2\eta e^{3(\ell+1)}]M+
[1+2(B_0+1)^2]d+K_\ell\sqrt{dM},
\]
where K_ell=30(B_0+1)e^{(ell+1)/2} suffices by the explicit bounds above. Use K_ell sqrt(dM)<=K_ell sqrt(eta)M/2+K_ell d/(2sqrt(eta)). Thus (4) holds with e_eta=6eta+2eta e^{3(ell+1)}+K_ell sqrt(eta)/2, k_eta=1+2(B_0+1)^2+K_ell/(2sqrt(eta)). With ell=floor(log(1/eta)/4), e_eta->0 and eta k_eta->0. No lower bound on d or M used.

## 3. Uniform triple bound

Let a_i=||A_i||_p, U_i=A_i/a_i. If any matrix zero then N=D. Otherwise choose unit q norming dual B_ij of A_i+A_j (arbitrary unit if sum zero); set delta_ij=a_i+a_j-||A_i+A_j||_p, d_i,ij=1-Re tr U_i* B_ij. Then D=sum_i a_i(d_i,ij+d_i,ik). For each i let Delta_i=1-||(B_ij+B_ik)/2||_q, and M_i, directed mismatches m_i^j,m_i^k as above for lifts B_ij,B_ik. Holder gives D>=2 sum a_i Delta_i. From (1),(3),
\[
\sum a_i M_i\le4D/(q-1),\qquad
D\ge\eta b_\eta\sum a_i(m_i^j+m_i^k). \tag{6}
\]
Testing total sum against B_ij yields N<=delta_ij+a_k d_k,ij. Apply (4) to primal U_k and duals B_ij,B_ik; delta_ij and a_k d_k,ik each <=D. Thus N-(1+k_eta)D<=a_k(2m_i^j+e_eta M_i). Interchange j,k for the reverse direction. Multiply by a_i/a_k and a_i/a_j respectively, sum over i. If N-(1+k_eta)D>0, the six ordered weight ratios sum to >=6 by x/y+y/x>=2; otherwise the resulting inequality is trivial. Hence
\[
2\sum a_i(m_i^j+m_i^k)+2e_\eta\sum a_i M_i
\ge6[N-(1+k_\eta)D].
\]
Use (6) twice to conclude
\[
N\le\frac{1+\eta b_\eta[3(1+k_\eta)+4e_\eta/(q-1)]}{3\eta b_\eta}D .
\]
This handles D=0 and all degeneracies. Taking eta to zero gives limsup C_p/p<=1/(3 log2).

## 4. Lower bound and scope

For fixed 0<t<1 use known cyclic diagonal triples (-t,1,1),(1,-t,1),(1,1,-t). Individual norms u=(2+t^p)^{1/p}, pair v=(2^p+2(1-t)^p)^{1/p}, total w=3^{1/p}(2-t). Then N=3u-w->1+t, pD=p(6u-3v)->6 log2. Take t up to 1 after p limit to match upper bound.

The uniform upper bound is the contribution here; earlier restricted results in this directory are superseded in scope. The relative transfer lemma handles rare mass without absolute errors.

Sources: Audenaert--Kittaneh arXiv:1201.5232v3 Problem 7; Lee arXiv:2611.30356 (2026-11-23); Esa https://github.com/savarin/hlawka-schatten (finiteness and cyclic diagonal results). The noncommutative cyclic-upper-bound conjecture for sufficiently large finite p is recorded at https://prove2.me/theorems/d897cb43-a38c-4a3b-b9cd-211dab9660a0 . The reviewed sources did not provide this unrestricted sharp asymptotic upper bound. Independent proof review and comprehensive novelty assessment pending. This is neither an exact finite-p solution nor a Lean-certified result.
