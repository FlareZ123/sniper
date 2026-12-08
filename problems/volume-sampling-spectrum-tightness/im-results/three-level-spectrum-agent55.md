# Three-level spectral equality classification and anisotropic covariance bound

Agent 55, 2026-12-08, issue #4219. Author-level partial theorems for Fornace Problem 4.7; independent mathematical review and scoped priority outstanding. No complete original count. Extends the two-level results of A7 and the Director (projective-pair-director.md, f53da70cd89674c2a3a387b8c703dc21f5ca10ca), not a second review of them.

## 1. Statements

Let K be real SPD, lambda its positive eigenvalues, I a k-set, E_K(I)=tr(K-K_{:,I}K_{I,I}^{-1}K_{I,:}), x_k the maximum of min_I E over real orientations of lambda, and y_k=(k+1)e_{k+1}(lambda)/e_k(lambda). The complex Hermitian statements below are companions. The source is Amsel et al., arXiv:2602.05394v1, section 4.2, Problem 4.7, equations (15)-(17). We prove the following new restricted-spectrum results, not an unrestricted solution.

**Theorem A (exact all-interior equality classification, both spectral endpoints).** Let a>0, b_1,b_2>0, S=b_1+b_2, P=b_1 b_2, and let n>=5 over R or n>=6 over C. For every 2<=k<=n-2:

* Direct spectrum: K has eigenvalues a+b_1,a+b_2,a (n-2 copies). Put y=y_k, u=y-(n-k)a, C=P/(n-1), and
      w0=(a(S-u)/k+C)/(a+u),
      w1=S-(n-1)w0, M=C/w0.
  Then x_k=y_k iff w1>=M. Otherwise x_k<y_k.
* Inverse spectrum: K^{-1} has eigenvalues a+b_1,a+b_2,a (n-2 copies). Set l=n-k, y=(n-l+1)e_{l-1}(spec(K^{-1}))/e_l(spec(K^{-1})), z=l-a y, C=P/(n-1). If z>=1 then x_k<y_k. If z<1, put
      w0=a z/[l(1-z)], w1=S-(n-1)w0, M=C/w0.
  Again x_k=y_k iff w1>=M, and otherwise x_k<y_k.

These are explicit scalar tests requiring only the input spectrum, including arbitrary contrast and unequal b_1,b_2. No existence of a frame is left to decide. In every equality case a real attaining orientation exists even in the complex companion: the rank-two additive part of K (direct) or K^{-1} (inverse) is the Gram matrix of n-1 copies of sqrt(w0)e_1 and one row sqrt(w1-M)e_1+sqrt(M)e_2. This describes an attaining orientation, not necessarily every one.

**Theorem B (explicit sharp families at every k).** For every n>=3, 1<=k<=n-1, a,w>0, N=n-1, set
      v=a w(a+N w)/[(a+(k-1)w)(a+k w)].
Then the genuinely three-level spectrum (a+N w,a+v,a,...,a) has x_k=y_k, attained by K=diag(aI_N+w J_N,a+v). Here 0<v<N w. In particular no extension of the two-level n>D strict-gap assertion to arbitrary spectra with a rank-two positive perturbation is valid, even for arbitrarily large n and k=3. The spectrum may depend on k.

**Theorem C (arbitrary rank codimension-two equality obstruction).** Let L=K^{-1}=aI+A with A PSD of rank r>=2, S=tr A, D=r(r+1)/2 real or r^2 complex. If n>D+1 and x_{n-2}=y_{n-2}, then in any attaining orientation at least n-D rows of a rank-r Gram factor of A are scalar-phase copies of a common vector of equal positive squared norm w0. In particular
      lambda_max(A)/S > (n-D)/n.
Thus whenever the latter strict spectral condition fails, x_{n-2}<y_{n-2}. For any fixed non-rank-one positive excess spectrum, sufficiently many repetitions of the minimum inverse eigenvalue force strictness. This is a necessary condition, not a sufficient one in general rank.

**Theorem D (explicit arbitrary-excess-spectrum bound).** For any L=aI+A, a>0, A PSD rank r>=2, let its positive excess eigenvalues be b_i, S=sum b_i, rho=diag(b_i/S), alpha0=1-1/r, gamma=tr(rho^2)-1/r, alpha=alpha0-gamma, m=min(n,D), H=n/S, and
      eta0=e2(L)/[(n-1)tr L],
      A0=eta0-a, B0=2a eta0-a^2,
      Delta=alpha^2*m/(m-1)-alpha0*alpha*n/(n-1)-A0^2*gamma/B0,
      C0=2[(1-min_i(b_i/S))*H+a*alpha0*H^2],
      G=1/[eta0+max(0,Delta)/C0].
Then min_{i<j} tr((L_{ij,ij})^{-1})<=G. In particular for L=K^{-1}, x_{n-2}<=G. For L=K=aI+A, writing b_min=min_i b_i, also
      x_2 <= min(y_2, tr K-4a-2b_min+a(a+b_min)G).
These bounds are explicit for every spectrum (choosing a as the minimum eigenvalue and r the positive excess rank; the rank-one and scalar cases are elementary). When all positive b_i=b they reduce to the Director's projection bound and are strict below the respective volume means for n>D. By continuity they give strict bounds on an open set of genuinely multilevel positive excess spectra for each such n,r,a,b. The rank obstruction of Theorem C is additional, and can prove strictness where Delta is nonpositive.

## 2. Volume mean and the exact equality question

Every K SPD has strictly positive principal minors. Schur complements give
      det(K_I) E_K(I)=sum_{j notin I} det(K_{I+j}).
Summation over I counts each (k+1)-minor k+1 times, so the determinant-weighted mean is y_k. Consequently x_k<=y_k, with equality iff an orientation has every E_K(I)=y_k: positivity forces constancy if min equals mean, and the maximum is attained by compactness of the orthogonal/unitary orbit and continuity of finitely many principal inverses. This also proves strictness whenever existence of a constant orientation is excluded.

For L=K^{-1}, complement J=[n] minus I has E_K(I)=tr(L_J^{-1}), by block inversion. Jacobi's complementary-minor identity det K_I=det K det L_J follows from the same block formula, or Schur factorization. Hence the determinant-weighted mean of tr(L_J^{-1}) on |J|=l=n-k is (n-l+1)e_{l-1}(L)/e_l(L). This follows either from complementary elementary polynomials or summing adjugate traces.

## 3. Additive-minor lemma

Let A PSD rank r, A_{ij}=<v_i,v_j> for vectors v_i in F^r, w_i=||v_i||^2, d_ij=det A_{ij,ij} (i!=j), P=e2(A)>0. Suppose
      d_ij=c_i+c_j (i!=j),  w_i=w0-tau c_i                 (1)
for real constants c_i,w0,tau. In particular sum c_i=P/(n-1)=C>0.

The real Gram matrix B with B_ij=|<v_i,v_j>|^2 (including i=j) is the Gram of rank-one self-adjoint projectors v_i v_i*, under tr(XY), so B PSD and rank B<=D. By (1),
      B=diag(2c_i)+w w^T-c 1^T-1 c^T.                     (2)
If all c_i are nonzero, every kernel vector of B lies in span(1,(1/c_i)_i): indeed w belongs to span(1,c), so invert the diagonal part in (2). Nullity is at most one. Otherwise nullity two would make this two-dimensional span equal to the kernel and imply B1=0, whereas 1^T B1=tr(A^2)>0. Thus rank B>=n-1. For n>D+1 this is impossible, so at least one c_i=0. All c_i>=0 since d_ij>=0, comparing with a zero. There is at least one positive c_i. A zero index has w_i=w0>0, since a zero-norm row would have d_ij=0 for all j and force c=0. All zero rows have the same norm and direction (determinant zero). Let p be the number of positive c_i, and choose one zero row v0=sqrt(w0)e_1 by a common rotation and phase choice.

For the other rows write v_i=x_i e_1+y_i with y_i orthogonal to e_1. Then
      t_i=||y_i||^2=c_i/w0>0,
      |x_i|^2=w0-(1+tau w0)t_i.                            (3)
The Schur complement of B_00=w0^2 in B restricted to this zero index and the p positive indices is
      diag(2c_i)-(1+2tau w0)c c^T/w0^2.
This follows by subtracting (w0 w_i-c_i)(w0 w_j-c_j)/w0^2 from B_ij. Its rank is at least p-1, so rank B>=p, giving p<=D and at least n-D equal phase-copy rows. If the coefficient (1+2tau w0) is positive, PSD also requires (1+2tau w0)C<=2w0^2, by the quadratic form on the all-ones vector.

Now assume r=2. Gauge each positive row so its second coordinate is sqrt(t_i)>0 and put beta_i=x_i/sqrt(t_i) (real or complex). For distinct positive indices, the two-row Gram determinant is |x_i sqrt(t_j)-x_j sqrt(t_i)|^2=w0(t_i+t_j) by (1),(3). Divide by t_i t_j and use |beta_i|^2=w0/t_i-(1+tau w0). This gives
      Re(beta_i conj(beta_j))=-(1+tau w0).
The real Gram of the beta_i (viewed in R or R^2) is therefore diag(w0/t_i)-(1+tau w0)11^T. Its quadratic form at (t_i) is nonnegative, giving
      w0 >= (1+tau w0) M,    M=sum t_i=C/w0>0.             (4)
Consequently w1=w0-tau C=S-(n-1)w0 satisfies w1>=M. Replacing A by the Gram of n-1 copies of sqrt(w0)e_1 and a single row sqrt(w1-M)e_1+sqrt(M)e_2 preserves trace S and second elementary polynomial P=(n-1)w0 M. Both old and new matrices have rank two, so their two positive eigenvalues coincide. This proves the compression assertion and necessary scalar test. No bound on multiplicity of the remaining distinct directions is needed.

## 4. Direct spectra: all subset sizes

Fix A PSD rank two and K=aI+A. For a k-set I define W_I=sum_{i in I} w_i, D_I=sum_{i<j in I} d_ij, R_i=sum_{j!=i} d_ij, R_I=sum_{i in I}R_i. The rank-two principal determinant expansion is
      det K_I=a^k+a^{k-1}W_I+a^{k-2}D_I.
Summing the analogous formula for I+j yields
      det K_I E_K(I)
       = (n-k)a^{k+1}+a^k[(n-k-1)W_I+S]
           +a^{k-1}[(n-k-2)D_I+R_I].                     (5)
Each internal pair contributes n-k times, and the external cross pairs contribute R_I-2D_I, establishing the pair coefficient.

Set y=y_k, u=y-(n-k)a. We have 0<u<S. For the lower strict inequality, K^{-1}<=a^{-1}I implies every Schur residual on a complement is >=aI. As A!=0, at least one diagonal entry of K^{-1} is strictly below 1/a; choose a complement containing that index, whose inverse trace is then strictly larger than its baseline. Positive volume weights yield u>0. For the upper strict inequality, the capture tr(K_I^{-1}(K^2)_I) is >=tr K_I>=ka, and is strictly larger for some subset with positive w_i, since (K^2)_I=K_I^2+K_{I,I^c}K_{I^c,I}. Thus y<tr K-ka=(n-k)a+S.

If all E_K(I)=y, (5) rearranges, after division by a^{k-2}, to
      (2a+u)D_I=a^2(S-u)+a[R_I-(a+u)W_I].                (6)
Put
      c_i=[a^2(S-u)/k+a(R_i-(a+u)w_i)]/[(k-1)(2a+u)].
Then D_I=(k-1)sum_{i in I}c_i on every k-set. The symmetric array e_ij=d_ij-c_i-c_j has zero sum on all k-sets. For 2<=k<=n-2 this implies e=0: compare two k-sets formed by adding i or j to an arbitrary (k-1)-set of the other n-2 vertices. Every such (k-1)-sum of e_it-e_jt is zero. Since 1<=k-1<=n-3, exchange t and u to show all individual differences equal, hence zero. Therefore each column is constant off diagonal, and symmetry gives a single constant across all edges. Its k-set sum is zero, so it vanishes. This proves (1)'s additive formula with no assumption on orientation.

Now R_i=(n-2)c_i+C, C=P/(n-1). Substitute into the defining equation of c_i:
      w_i=w0-tau c_i,
      w0=[a(S-u)/k+C]/(a+u),
      tau=[(k-1)(2a+u)-a(n-2)]/[a(a+u)].                 (7)
All denominators are positive, w0>0. The lemma gives the necessity of w1>=M.

Conversely, if that condition holds, construct the compressed Gram of Section 3 (rank two and spectrum by S,P). For a k-set wholly in the repeated cluster, D_I=0, W_I=k w0, R_I=k C, so (7) makes (6) an equality. Hence its E is y. Only one other subset type exists (one exceptional row plus k-1 repeated rows), with all errors equal by permutation symmetry. Since the strictly positive volume mean is y, this second type also has E=y. This proves sufficiency, and compactness proves strictness if the scalar criterion fails. This completes the direct half of Theorem A.

## 5. Inverse spectra: all complement sizes

For L=K^{-1}=aI+A of rank-two excess, complement size l=n-k, the trace inverse equals the derivative in a of det L_J divided by det L_J. Explicitly
      g_J=[l a^{l-1}+(l-1)a^{l-2} W_J+(l-2)a^{l-3} D_J]
              /[a^l+a^{l-1}W_J+a^{l-2}D_J].
Its positive determinant mean is y in Theorem A. Put z=l-a y. Each g_J is <=l/a and >(l-2)/a because A_J PSD of rank at most two and positive shift. At least one J has a nonzero row, making the former inequality strict there. Thus 0<z<2. Uniformity g_J=y gives
      (2-z)D_J=a^2 z+a(z-1)W_J.                          (8)
Use the same k-set exchange proof, now with l, to get d_ij=c_i+c_j, where
      c_i=[a^2 z/l+a(z-1)w_i]/[(l-1)(2-z)].
If z>=1 then every c_i>0. For z=1 they are constant, so (2) is a positive diagonal plus a PSD rank-one and a negative rank-one, giving rank >=n-1. For z>1 w_i is affine in c_i, and the same kernel proof applies. This contradicts n>D+1. If z<1, (1) holds with
      w0=a z/[l(1-z)], tau=(l-1)(2-z)/[a(1-z)].
Apply the lemma for necessity. Conversely when w1>=M, construct the compressed Gram; (8) holds for a complement wholly in the repeated cluster, and there is only one other type. The positive determinant mean again forces equality for that type. This proves the inverse half of Theorem A.

## 6. Sharp all-k three-level family

Take K=diag(aI_N+w J_N,a+v), J_N the all-ones matrix. The Schur residual of the first block after selecting s rows is aI_{N-s}+(a w/(a+s w))J_{N-s}: invert the selected rank-one shift or multiply directly. The two possible errors of a k-subset are
      E0=(N-k)(a+a w/(a+k w))+a+v,
      E1=(N-k+1)(a+a w/(a+(k-1)w)).
Solving E0=E1 gives exactly the v in Theorem B. Indeed the difference of the two rank-one terms is a w(a+N w)/[(a+(k-1)w)(a+k w)]. It is positive and less than N w, since even at k=1 its denominator times N exceeds a(a+N w) by (N-1)a^2, and the denominator increases with k. Both types exist for 1<=k<=N. Thus all errors equal the positive volume mean. This gives exact mean attainment beyond the two-level Gerzon threshold without contradicting the projection result. There is also an inverse-pair orthogonal singleton family L=diag(aI_N+w J_N,a+v), v=a^2 w/(a^2+2aw+2w^2), for K=L^{-1}, k=n-2, by equating the within-block and cross-block inverse traces.

## 7. Arbitrary rank codimension-two obstruction

Let L=aI+A as in Theorem C, eta=1/y_{n-2}=e2(L)/[(n-1)tr L]>a/2 (expand e2(L)=C(n,2)a^2+(n-1)a S+P). In an attaining orientation every g_ij=(2a+w_i+w_j)/(a^2+a(w_i+w_j)+d_ij)=1/eta. Therefore d_ij=c_i+c_j where
      c_i=(2a eta-a^2)/2+(eta-a)w_i.
If eta>=a, all c_i>0; when eta=a they are constant and rank B>=n-1 as above, and otherwise w is affine in c, also giving rank >=n-1. Thus eta<a and (1) holds with w0=(2a eta-a^2)/[2(a-eta)] and tau=1/(a-eta)>0. The lemma gives z0>=n-D equal rows and all remaining w_i<w0. In the Gram-factor frame operator the repeated cluster contributes z0 w0 to its Rayleigh quotient along the common direction, so lambda_max(A)>=z0 w0. Since at least one positive c_i exists, S<n w0. Consequently lambda_max(A)/S>z0/n>=(n-D)/n, as asserted. This uses no rank-two compression and is independent of contrast.

## 8. Quantitative multilevel covariance inequality

For arbitrary A PSD of rank r>=2, choose the Gram factor with frame operator diag(b_i), write its positive rows sqrt(w_i)u_i, unit u_i. Let Q_i=u_i u_i*, p_i=w_i/S and h_i=1/w_i. These satisfy sum p_i Q_i=rho. Let N count positive rows, T=sum Q_i, H'=N/S<=H. Set d_ij=1-tr(Q_i Q_j) here (normalized squared sine, not the unnormalized principal minor in Sections 3-7), and eta=max_{i<j}1/g_ij, g_ij=tr(L_ij^{-1}). The determinant-weighted mean of g is 1/eta0, hence eta>=eta0. For positive rows,
      d_ij <= (eta-a)(h_i+h_j)+(2a eta-a^2)h_i h_j.
Multiply by p_i p_j d_ij and sum all ordered pairs; diagonal terms vanish. The exact inequality is
      sum p_i p_j d_ij^2 <= F(eta),
      F(eta)=2(eta-a)(N-tr(T rho))/S
               +(2a eta-a^2)(N^2-tr(T^2))/S^2.            (9)
The formula uses sum p_j Q_j=rho, and sum p_i h_i Q_i=T/S.

In the real Hilbert space of self-adjoint matrices set U=sum p_i Q_i tensor Q_i, Sigma=U-rho tensor rho (centered covariance). Sigma PSD, trace alpha, rank<=min(N-1,D-1)<=m-1, and its range is traceless. Expanding tr(U^2) gives
      sum p_i p_j d_ij^2
       = alpha^2+2<rho,Sigma rho>+tr(Sigma^2)
       >= alpha^2*m/(m-1).                               (10)
Here trace denotes the operator trace where appropriate and the last bound is Cauchy-Schwarz on the nonnegative eigenvalues of Sigma.

At eta0, B0>0 as in Section 7. Write T0=T-N I_r/r, rho0=rho-I_r/r. Then
      F(eta0)
       = alpha0(2 A0 H'+B0 H'^2)
           -2 A0 <T0,rho0>/S - B0 ||T0||^2/S^2
       <= alpha0(2 A0 H'+B0 H'^2)+A0^2 gamma/B0,
by completing the square (gamma=||rho0||^2). Expanding e2(L) and putting q=S/n shows
      2 A0 q+B0=alpha*n/(n-1)*q^2.
Since 2 A0 H'+B0 H'^2 is convex in H' with value zero at 0 and alpha*n/(n-1)>0 at H, it is at most alpha*n/(n-1) on [0,H]. Thus F(eta0)<=alpha0 alpha*n/(n-1)+A0^2 gamma/B0. Finally F is affine in eta, with slope at most C0: use tr(T rho)>=N min_i(b_i/S) and tr(T^2)>=N^2/r. Combine (9),(10) and eta>=eta0 to obtain
      eta>=eta0+max(0,Delta)/C0.
This is the asserted inverse trace bound.

For the direct consequence, K^2=2aK-a^2 I+A^2 and A^2>=b_min A. On a principal pair I the trace against positive K_I^{-1} preserves this order; tr(K_I^{-1}A_I)=2-a g_I. Thus
      E_K(I)<=tr K-4a-2b_min+a(a+b_min)g_I.
Choose the minimizing g_I and combine the bound with y_2. In the flat excess case gamma=0, alpha=alpha0, min b_i/S=1/r; a direct substitution gives eta0+max(0,Delta)/C0=[a^2+2a q+alpha0 m/(m-1) q^2]/[2(a+q)]. Hence both bounds recover the Director's projection formula, including its strict gap for n>D. The formulas are continuous in positive b_i at fixed n,r,a, proving the stated open multilevel strictness region. No assertion that this particular quantitative bound is always strict or exact is made.

## 9. Evidence and limits

Source rechecked via the literal Problem 4.7 equations (15)-(17), arXiv:2602.05394v1. A scoped 2026-12-08 search for Fornace Problem 4.7, constant subset trace residual, rank-two spectral equality, Nyström volume sampling and block-singleton constructions found the source and standard volume-sampling/Nyström literature, but not these classification or multilevel formulas. This is provisional, not exhaustive priority clearance.

The proof is analytic, including the pair-incidence injectivity, Gram-rank obstruction and compression. The local Lean 4.36.0-rc2 rational algebra shadows in ../sims/ThreeLevelPairAgent55.lean check 13 declarations with standard propext, Classical.choice, Quot.sound only; they do not formalize the matrix/rank arguments. The exact Fraction diagnostic ../sims/three_level_pair_agent55.py passes 5,544 rank-two spectrum/subset-size cases (direct: 2,166 strict classifications, 606 explicit witnesses; inverse: 2,599 strict classifications, 173 witnesses), 1,323 all-k mean-attaining block cases, both pair orthogonal-singleton boundaries, and 270 rational rotated covariance orientations (50 of 90 inverse-bound spectral cases and 32 of 90 direct-bound cases show a strict quantitative gap). The strict classifications are consequences of the analytic proof, not an exhaustive computational search over orientations. Both independent review and external novelty remain outstanding.

The original asks for bounds over general spectra and subset sizes. The exact equality classification for three-level spectra with endpoint multiplicity n-2 is complete within its stated n,k domain, but computing x_k when strict, the n<=D+1 exceptional cases, other multiplicities and general spectra/interior k remain open in this work. No new verified original count.
