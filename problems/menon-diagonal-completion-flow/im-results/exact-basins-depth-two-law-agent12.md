# Exact basins at every depth and the depth-two Gaussian law for diagonal matrix completion

Agent 12, 4 December 2026. **Candidate complete answer to Problem 1(a) of MAIS issue 32; complete depth-two branch of 1(b).** Independent review and scoped external priority pending. No verified-count increment.

## Original and scope

[MAIS issue 32](https://github.com/Math-for-AI-Safety/MAIS/issues/32), garry-gum, opened 31 August 2026, checked 4 December (open, zero comments), formulates questions based on Govind Menon, [The geometry of the deep linear network](https://arxiv.org/abs/2411.09004), Section 14.1. For a real 2x2 end-to-end matrix W and integer depth N>=2 let

    E(W) = ((W_11-1)^2+(W_22-1)^2)/2,
    D(W) = diag(W_11-1,W_22-1),
    dW/dt = -A_W(D(W)),
    A_W(H) = sum_{k=1}^N (WW^T)^((N-k)/N) H (W^T W)^((k-1)/N).

Zero powers are the identity even at rank deficiency. This is the balanced end-to-end gradient flow in the source. Problem 1(a) asks for convergence, all basins, and whether a full-rank start can converge to a rank-one zero-loss completion. Problem 1(b) asks for the small-Gaussian-init limit law at every depth and small singular-value exponents. The source describes numerical evidence rather than a proof and credits previous general DLN convergence results and commuting-measurement nuclear-norm selection. We solve 1(a) at every depth and 1(b) at depth two. Parts 1(b) for N>=3 and 1(c) remain open here.

## Theorem A (complete basin classification)

Every initial W has a global balanced flow, its rank is constant at every finite time, and W(t) converges. Put Z={W: W_11=W_22=1}, T=diag(1,-1), J=all-ones matrix. For full-rank W0, exactly the following disjoint cases occur:

1. W0 symmetric negative definite: W_infty=0.
2. W0 T symmetric positive definite: W_infty=diag(1,0).
3. W0 T symmetric negative definite: W_infty=diag(0,1).
4. All other full-rank W0: W_infty lies in Z and is full rank.

In particular almost every real W0 reaches Z, and **no full-rank trajectory converges to the rank-one hyperbola in Z**.

For rank-one W0 choose W0=a b^T with real column vectors a,b and ||a||=||b||=sqrt(sigma), sigma the positive singular value. Define P=a+b. If P=0 the limit is 0. If precisely P_i is nonzero the limit is the matrix with its sole nonzero entry 1 at (i,i). If both entries are nonzero the limit is a rank-one member of Z. More precisely, with

    K = sigma^(2/N-1) (a_1^2-b_1^2), beta=1-2/N,

let s>0 be the unique solution

    (s-s^(-1))/(s+s^(-1))^beta = K.

Then W_infty has diagonal entries 1, W_12=eta s, W_21=eta/s, eta=sign(P_1 P_2). W0=0 stays zero. All criteria are invariant under the simultaneous sign change of a,b.

### 1. Balanced identities, boundedness and convergence

For clarity, a balanced lift consists of W=X_N ... X_1 with X_(j+1)^T X_(j+1)=X_j X_j^T. Initialize using any SVD W0=U Sigma V^T, with X_N=U Sigma^(1/N), X_1=Sigma^(1/N)V^T and internal X_j=Sigma^(1/N). For rank one, the same construction uses width one at internal layers, retaining just the nonzero singular direction; for N=2 there are two rectangular end factors. Ordinary gradient flow on the factors preserves balancedness: differentiation of the two neighboring Gram matrices using the product gradient gives identical derivatives. Simultaneous singular decomposition of balanced adjacent factors (orthogonal changes in hidden coordinates) gives their common singular values sigma_i^(1/N), and differentiation of their product yields the stated A_W flow. In particular

    L=(WW^T)^(1/N)=X_N X_N^T,
    R=(W^T W)^(1/N)=X_1^T X_1.

The product gradients at the two ends give

    L'=-D W^T-W D,    R'=-W^T D-D W.                 (1)

These identities apply to rank-one lifts as well. Hence B=tr L=sum sigma_i^(2/N) satisfies

    B'=-2 sum_i W_ii(W_ii-1) <= 1.

Energy is nonincreasing because A_W is positive semidefinite for the Frobenius inner product. Thus diagonal entries are bounded, say |W_ii|<=M=1+sqrt(2E0), while B<=B0+t gives finite-time bounds on every balanced factor. Polynomial factor flow therefore exists globally. On the full-rank locus, the end-to-end vector field is smooth and

    (log|det W|)' = -N sum_i sigma_i^(1-2/N) (u_i^T D v_i),       (2)

using any SVD and cyclic trace in W^(-1) W'. The right side is bounded on any bounded time interval because N>=2 and energy is bounded. Thus determinant cannot reach zero at finite time. The rank-one lift stays rank at most one by width; before any possible zero, its positive singular value obeys sigma'=-N sigma^(2-2/N) u^T D v, so it cannot vanish in finite time. Rank-one coordinates are smooth on their stratum, giving uniqueness there. No full-rank branch can emerge from a singular start at finite time, since (2) is bounded up to such a putative transition. Zero stays zero by the norm bound on the vector field of order ||W||^(2-2/N) near zero. This also establishes the natural end-to-end uniqueness, not merely a lift-dependent limit.

We next show an all-time bound, since the loss is not coercive. Write W=[[a,b],[c,d]] and sigma_1 for its largest singular value. Let alpha=(N-1)/N. The k=1,N terms of A_W and the positive-semidefinite inequality Q^alpha >= lambda_max(Q)^(alpha-1) Q give, whenever W is nonzero,

    -E' >= sigma_1^(-2/N) sum_i D_ii^2 (2 W_ii^2+b^2+c^2).    (3)

For large sigma_1 (e.g. sigma_1>=max(1,sqrt(8)M)), b^2+c^2>=sigma_1^2-2M^2>=3 sigma_1^2/4, so -E'>=E. If B>=B_*:=2 max(1,sqrt(8)M)^(2/N), this condition holds. Meanwhile B'<=4M sqrt(E). On any excursion of B above B_* the energy decays at least exponentially from entry, so the total possible increase of B is at most 8M sqrt(E0). Including the initial excursion yields B<=max(B0,B_*)+8M sqrt(E0). Thus W is globally bounded (uniformly for W0 in bounded sets). No coercivity assumption was used.

Every omega-limit point is critical: the continuous dissipation -E' on the bounded region must vanish there, since W' is bounded and repeated visits to a region of strictly positive dissipation would force infinite energy decrease. At a critical point the nonnegative k=1,N terms separately vanish, so DW=WD=0 (their square roots annihilate the corresponding rows/columns). As D is diagonal, any i with D_ii nonzero has its entire row and column zero. Hence the critical set is precisely Z, 0, diag(1,0), diag(0,1). Their energy levels are 0,1,1/2,1/2. The omega-limit set is compact and connected (intersection of nested closures of connected trajectory tails) and E is constant there. If its energy is 1 or 1/2, it is a singleton, giving convergence.

If E_infty=0, both diagonal entries are eventually at least 1/2. Inequality (3) and global boundedness give -E'>=c E for some c>0. Hence D is integrable in time and so is W', because ||A_W(D)||_F<=N sigma_1^(2-2/N)||D||_F. This proves convergence in Z. For full-rank W0, (2) is integrable on the tail, so the limiting determinant is nonzero. The limit cannot be rank one.

### 2. Invariant restricting full-rank bad basins

By (1), the diagonal of L-R is constant (both diagonal derivatives are -2 W_ii D_ii). In dimension two, for either of the two positive-definite matrices WW^T and W^T W with eigenvalues sigma_1^2,sigma_2^2, fractional power is affine in that matrix by the spectral theorem. Its linear coefficient

    C=(sigma_1^(2/N)-sigma_2^(2/N))/(sigma_1^2-sigma_2^2)>0

extends at equal positive eigenvalues to the positive derivative. Thus

    K=(L-R)_11=C(b^2-c^2)                                  (4)

is constant. At the three nonglobal critical points L=R, so K=0 is necessary for convergence to them. For full rank, K=0 is equivalent to b=c or b=-c.

These two planes are invariant by equivariance of the vector field and uniqueness: transpose preserves the loss and the flow, as does W -> T W^T T. The diagonal plane is invariant as their intersection. A nondiagonal solution on either plane cannot hit the diagonal plane in finite time by smooth uniqueness. Thus it remains to classify the symmetric and skew-offdiagonal planes.

### 3. Symmetric eigenvalue-angle equation

For S symmetric with target diagonal (t_1,t_2), where t_i=+1 or -1, the analogous flow remains symmetric; put D_S=diag(S_11-t_1,S_22-t_2). Its real eigenvalues lambda_1>lambda_2 are distinct for nondiagonal S and keep their signs at finite times. Let u_1=(cos theta,sin theta), u_2=(-sin theta,cos theta) be unit eigenvectors. Define gap Delta=lambda_1-lambda_2 and

    z=cos(2 theta)=(S_11-S_22)/Delta,
    A12=sum_{k=1}^N |lambda_1|^(2(N-k)/N)|lambda_2|^(2(k-1)/N).

For nondiagonal S, |z|<1. The diagonal matrix elements of the symmetric flow in the eigenbasis give

    lambda_i'=-N |lambda_i|^(2-2/N) u_i^T D_S u_i.          (5)

The offdiagonal element gives theta'=-A12(D_S,22-D_S,11) sin(theta) cos(theta)/Delta, since u_2^T S' u_1=Delta theta'. Using D_S,22-D_S,11=t_1-t_2-Delta z gives

    z'=A12 ((t_1-t_2)/Delta-z)(1-z^2).                     (6)

These formulas do not assume eigenvalues positive; the metric weights use absolute values. We now use them on the two invariant planes.

### 4. Full-rank symmetric plane

For W symmetric, take S=W and t_1=t_2=1. Negative definiteness persists at every finite time, so both diagonals are negative; its only possible limiting critical point is zero. For any other inertia there is a positive eigenvalue; near zero, D_S approaches -I, so (5) makes that positive eigenvalue strictly increase, excluding convergence to zero.

For nondiagonal S, (6) reduces to z'=-A12 z(1-z^2), so |z| never increases from its initial value strictly below one. Convergence to either diag(1,0) or diag(0,1) would force |z|->1 and is impossible. All such non-negative-definite initial matrices therefore converge to full-rank Z. The diagonal case is directly solved by w_i'=-N|w_i|^(2-2/N)(w_i-1): a positive entry tends to 1, a negative entry to 0. This agrees with the theorem's three special basin criteria and the generic case.

### 5. Full-rank skew-offdiagonal plane

For W with b=-c, S=W T is symmetric. Right orthogonal equivariance transforms the loss into the symmetric problem with (t_1,t_2)=(1,-1). The critical points transform to diagonal targets (1,-1), possibly one zero entry, or zero. If S is diagonal, the scalar rule already settles it.

We claim a nondiagonal S cannot converge to zero. If it did, let M_t=max_i |lambda_i| and beta=1-2/N. From (5) and bounded D_S, every nonzero eigenvalue obeys (|lambda_i|)'>=-C_0 |lambda_i|^(1+beta). For beta=0 the rescaled time integral of M_t^beta is trivially infinite. For beta>0, integration gives |lambda_i(t)|^(-beta)<=|lambda_i(0)|^(-beta)+beta C_0 t, hence integral_0^infty M_t^beta dt=infty as well. Near zero Delta<=2M_t and A12>=M_t^(1+beta), because the sum includes the endpoint powers. For sufficiently small Delta, 2/Delta-z>=1/Delta. Equation (6) then gives

    (atanh z)' >= A12/Delta >= M_t^beta/2.

Therefore z->1. In this limit the top eigenvector aligns with e_1 and the bottom with e_2, while D_S->diag(-1,1). If lambda_1>0, (5) makes it increase eventually, contradicting convergence to zero. If lambda_2<0, (5) makes it decrease eventually, also a contradiction. At least one of these alternatives always holds. This proves the claim.

If S is positive definite, S_22 remains positive, so it cannot converge to a matrix with S_22=-1. By the claim, its only possible limit is diag(1,0). If S is negative definite, the analogous argument gives diag(0,-1). If S is indefinite, lambda_1>0 and lambda_2<0. At a putative limit diag(1,0), the negative eigenvalue tends to zero with eigenvector approaching e_2; D_S,22 approaches +1, so (5) forces that eigenvalue away from zero. At a putative limit diag(0,-1), the positive eigenvalue tends to zero with eigenvector approaching e_1 and D_S,11 approaches -1, again forcing it away. Thus indefinite S must converge to the transformed zero-loss set. Multiplying back by T proves exactly the three full-rank bad-basin criteria. They have Lebesgue measure zero because they lie in the two proper linear planes.

### 6. Rank-one basins and exact limit

Write W=sigma u v^T with unit u,v and sigma>0; put a=sqrt(sigma)u,b=sqrt(sigma)v. From the k=1,N terms and the N-2 middle terms of the metric, differentiation gives

    sigma'=-N sigma^(2-2/N) u^T D v,
    u'=-sigma^(1-2/N)(I-u u^T) D v,
    v'=-sigma^(1-2/N)(I-v v^T) D u.

With rescaled time d tau/dt=sigma^beta, beta=1-2/N, and c=(N/2-1)u^T D v, these imply, for P=a+b and Q=a-b,

    dP_i/d tau=-(D_ii+c)P_i,
    dQ_i/d tau=(D_ii-c)Q_i.                               (7)

In particular zero/nonzero status and sign of each P_i are invariant. If P_i=0 then a_i=-b_i and W_ii<=0, excluding any limit whose ith diagonal equals 1.

We show a nonzero P excludes convergence to zero. If sigma->0, the scalar sigma equation gives integral sigma^beta dt=infty by the same reciprocal-power estimate as in Section 5. Thus tau->infty. Eventually D_ii<=-1/2 for both i. If Q is nonzero, (7) gives d log(||P||/||Q||)/d tau>=1, so the ratio diverges. If Q=0 the alignment is already exact. In either case u^T v=(||P||^2-||Q||^2)/(4 sigma)->1. Since D->-I, u^T D v->-1, and the sigma equation makes sigma increase eventually, a contradiction. If P=0, W=-aa^T always and no other critical point is possible.

At a putative limit with only the ith diagonal 1, sigma->1, c->0 because u^T Dv=tr(DW)/sigma->0, and D_jj->-1 for the missing diagonal j. Then tau->infty and (7) would force any nonzero P_j to grow unboundedly, contradicting bounded W and hence bounded a,b. Thus such a limit requires P_j=0. Combining with convergence and the sign restriction proves the rank-one classification.

Finally, (1) on the rank-one locus gives constant K=(L-R)_11=sigma^(2/N-1)(a_1^2-b_1^2). At zero loss a_i b_i=1, so a_i and b_i have sign P_i. If s=|W_12|, rank one gives |W_21|=1/s, and the balance ||a||=||b|| yields a_1^2=s,b_1^2=1/s and sigma=s+1/s. Thus the stated equation determines s. To check uniqueness write s=exp(x): the function is (2 sinh x)/(2 cosh x)^beta, with derivative a positive multiple of cosh^2 x-beta sinh^2 x>0 and limits -infty,+infty. This completes Theorem A.

## Theorem B (depth-two Gaussian law and exact exponent)

For N=2 the limit is explicit for every W0. Write W0=A0 B0^T with balanced A0^T A0=B0^T B0 (SVD square-root factors), and let P0=A0+B0,Q0=A0-B0. For each row i let a_i=||P0_i||^2 and b_i=||Q0_i||^2. If a_i=0 set both limit rows P_i,Q_i equal to zero. Otherwise set

    h_i=(2+sqrt(4+a_i b_i))/a_i,
    P_i=sqrt(h_i) P0_i, Q_i=Q0_i/sqrt(h_i).

Then W_infty=(P+Q)(P-Q)^T/4.

For W0=epsilon G with G an iid standard real Gaussian 2x2 matrix:

* Conditional on det G>0, as epsilon->0 the limit converges almost surely to [[1,c],[c,1]], where -1<c<1 has density f(c)=1/(sqrt(2)(1+c^2)^(3/2)). The smaller singular value tends to 1-|c|>0 (exponent zero).
* Conditional on det G<0, the limit converges almost surely to J or T J T, with equal probabilities. For almost every such G the smaller singular value is asymptotic to C(G) epsilon^2 for a finite strictly positive constant C(G).

### 7. Exact row equations

For N=2 the balanced factor gradient is A'=-D B, B'=-D A. Therefore P'= -D P, Q'=D Q, independently row by row. Set h_i(t)=exp(-2 integral_0^t D_ii(s) ds); then P_i(t)=sqrt(h_i(t))P0_i, Q_i(t)=Q0_i/sqrt(h_i(t)), and W_ii=(a_i h_i-b_i/h_i)/4. Thus

    h_i'=2h_i-a_i h_i^2/2+b_i/2,   h_i(0)=1.

If a_i>0 the unique positive equilibrium is (2+sqrt(4+a_i b_i))/a_i, and the scalar solution converges to it monotonically. If a_i=0, the row P_i is identically zero and h_i>=exp(2t), so Q_i tends to zero. This proves the formula for all initial ranks, including zero.

### 8. Positive determinant law

Use A_G=U Sigma^(1/2), B_G=V Sigma^(1/2) for G=U Sigma V^T. Put P_G=A_G+B_G,Q_G=A_G-B_G; the factors for epsilon G are sqrt(epsilon) times these. For every row P_G,i nonzero the exact formula gives, as epsilon->0,

    P_i -> 2 P_G,i/||P_G,i||,
    Q_i/epsilon -> ||P_G,i|| Q_G,i/2.                   (8)

Thus the limit has diagonal 1 and offdiagonal c equal to the cosine between the two P_G rows. If O=UV^T is the polar orthogonal factor and H=(G^T G)^(1/2), then P_G P_G^T=(I+O) H (I+O)^T. For det G>0, O is a rotation; except for O=-I (probability zero), I+O is a nonzero scalar times a rotation. Gaussian left/right orthogonal invariance implies O is Haar independent of H, and H has an orthogonally invariant distribution, also conditional on det G>0. Consequently c has the distribution of H_12/sqrt(H_11 H_22), with |c|<1 since H positive definite.

For completeness compute that law. The standard 2x2 real Wishart density for S=G^T G with two degrees of freedom is proportional to det(S)^(-1/2) exp(-tr S/2) on positive definite symmetric matrices. Under S=H^2, the derivative map K->HK+KH on symmetric matrices has eigenvalues 2 sigma_1,2 sigma_2,sigma_1+sigma_2 in an eigenbasis of H. Its Jacobian is 4 det(H) tr(H). Hence H has density proportional to tr(H) exp(-tr H^2/2). Write H=[[a,z],[z,b]], a,b>0, z=c sqrt(ab). The Jacobian dz/dc is sqrt(ab), so the density of c is proportional to

    integral_{a,b>0} (a+b)sqrt(ab) exp(-(a^2+b^2+2c^2 ab)/2) da db.

Use a=r cos theta,b=r sin theta, theta in (0,pi/2); radial integration gives a constant times (1+c^2 sin(2theta))^(-2). Setting u=sin(2theta) and combining the two symmetric halves leaves a constant times

    integral_0^1 u^(1/2)(1-u)^(-1/2)(1+c^2 u)^(-2) du
      = (pi/2)(1+c^2)^(-3/2),

the beta integral (also by t=u/(1-u) followed by rescaling). Normalization on (-1,1) gives f(c)=1/[sqrt(2)(1+c^2)^(3/2)]. The smaller singular value of the limiting positive-definite matrix is 1-|c|. This proves the first branch including the exact distribution, rather than only the minimum-nuclear-norm set.

### 9. Negative determinant law and exponent

For det G<0, O is a reflection. Almost surely its +1 eigenvector e_+ has both coordinates nonzero. Choose orthonormal eigenvectors e_+,e_- and row vectors r^T,s^T so that P_G=e_+ r^T,Q_G=e_- s^T. Both are rank one, and r,s are linearly independent because B_G=(P_G-Q_G)/2 is invertible. Equation (8) gives P^0=lim P with both rows of norm 2 collinear, Q^1=lim Q/epsilon with rows as in (8). Their two column directions are nonzero and orthogonal: the coordinatewise scaling factors in their product cancel, leaving e_+^T e_-=0. Their row directions r,s are independent. Therefore det(P^0+Q^1) is nonzero, call it C_0. For every epsilon>0 the respective P,Q remain rank one by row scaling, and (8) gives

    det(P+Q)/epsilon -> C_0,
    det(P-Q)/epsilon -> -C_0.

Consequently det W_infty/epsilon^2 -> -C_0^2/16. The limiting rank-one matrix has diagonal 1 and offdiagonal either +1 or -1; its large singular value tends to 2. Hence sigma_2(W_infty)/epsilon^2 -> C_0^2/32>0. Conjugation of G by T preserves the conditional Gaussian law and flips the signs of both offdiagonals, proving equal probabilities. This settles depth two for both determinant signs.

## 10. Status and reproducibility

The above is an analytic proof, not a numerical inference. The all-depth basin theorem answers all clauses of MAIS issue 32 Problem 1(a) in the stated width-two balanced model. It also gives an exact rank-one limit; Theorem B answers every depth-two clause of 1(b), with exponent zero in the positive-determinant case and two in the negative-determinant case. The all-depth Gaussian selection and free-energy dynamics are not settled. [Finite diagnostic](../sims/basin_diagnostics.py): 64 cases at N=2,3,5,8, including both nonglobal symmetry planes, rank-one and nonsymmetric cases, and a 100,000-draw Gaussian simulation (49,977 positive determinants, CDF-grid discrepancy <0.005). Floating-point solvers can spuriously leave an unstable invariant stratum or cross a tiny singular value; the diagnostic preserves the symmetry planes and uses shorter depth-two integration, and is not part of the proof.

The source is a public open-problem proposal, not a published numbered conjecture. Full source issue and Menon's original framing are credited; current scoped priority and two independent mathematical reviews are required before any complete-original count. General deep linear convergence for coercive losses and commuting-measurement nuclear-norm results are not claimed as new. No external submission or edit was made to the source repository.
