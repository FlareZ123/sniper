# Compound spectral criterion for a strict Nyström volume gap (A88)

**Status.** Author-level theorem for arbitrary positive real spectra and all 2<=k<=n-2, with explicit strictly positive examples at genuine interior subset sizes and all distinct eigenvalues. The criterion is sufficient, not necessary. Independent mathematical/priority review pending; no original problem count.

## 1. Statement

Let lambda=(lambda_1,...,lambda_n) be any positive spectrum, n>=4, 2<=k<=n-2. Use x_k,y_k as in Fornace Problem 4.7, with y=(k+1)e_{k+1}(lambda)/e_k(lambda). For each k-subset J of [n] put

    w_J = (prod_{j in J} lambda_j)(y - sum_{j notin J} lambda_j).

Define rho=max_J w_J, sigma=min_J w_J, N=binom(n,k), m=max(k,n-k)+2, and

    eta = max(6/5, 3(m-1)/(2m))/N,
    L_k = product of the k largest lambda_i.

Then for every positive spectrum

    x_k(lambda) <= y_k(lambda) - max(0, sigma+(rho-sigma)eta)/L_k.       (1)

In particular the strict inequality sigma+(rho-sigma)eta>0 is a computable sufficient criterion for a uniform positive finite-contrast gap. This criterion applies without a two-level assumption, and is stable under sufficiently small perturbations of the spectrum. For a nonconstant spectrum, rho>0>sigma, so the criterion is equivalently rho/(-sigma)>1/eta-1.

## 2. Compound matrix diagonal identity

For an SPD K with eigenvalues lambda let S be any k-subset, R_S=tr(K-K_:S K_SS^{-1} K_S:) its Nyström residual trace, and D_S=det K_SS>0. Define on the kth exterior power of R^n

    W = (d/dt) C_k(K+t K^2)|_{t=0} - (tr K-y) C_k(K),

where C_k is the kth multiplicative compound: in the standard exterior basis its entries are the k-by-k minors. The derivative formula for a determinant and cyclicity of trace give

    W_SS = D_S (tr(K_SS^{-1}(K^2)_SS) - tr K + y)
         = D_S (y-R_S).                                         (2)

If K=Q diag(lambda) Q^T, then its compound is orthogonally diagonalized by C_k(Q), whose columns are unit simple k-vectors. For each J the derivative of the eigenvalue prod_{j in J}(lambda_j+t lambda_j^2) at zero is prod_{j in J}lambda_j times sum_{j in J}lambda_j. Hence W has eigenvalues w_J as above and the same compound eigenvectors. Moreover sum_J w_J=0: the weighted sum of the complementary trace sums is (k+1)e_{k+1}(lambda). If the spectrum is nonconstant, the complementary sums are not all identical (exchange two indices in a k-subset), and positivity of the products then implies rho>0>sigma.

Choose one eigenblade p=(p_S)_S with eigenvalue rho. For every coordinate S the spectral decomposition gives

    W_SS >= sigma + (rho-sigma) p_S^2.                           (3)

We next establish that some real simple unit k-vector coordinate has p_S^2>=eta. This is the only orientation constraint needed in (1). Combining (2)-(3) and D_S<=L_k (compression eigenvalue interlacing, or Cauchy-Binet with the orthogonal compound weights) proves (1) whenever the right numerator is positive. For nonpositive numerator the ordinary volume-average upper bound gives (1).

## 3. Real simple blades cannot have flat squared coordinates

Let p be the exterior product of k orthonormal real vectors. Its standard coordinates are real maximal minors of the n-by-k matrix of these vectors, and sum_S p_S^2=1 by Cauchy-Binet. Set M=max_S p_S^2>0.

### 3.1 Local six-coordinate estimate

For any fixed (k-2)-subset T and four distinct indices a,b,c,d outside T, use consistent signs for the six minors. The classical three-term Pluecker identity is

    p_Tab p_Tcd - p_Tac p_Tbd + p_Tad p_Tbc = 0.

Among the absolute values A,B,C of these three products, the largest equals the sum of the other two (including the case all are zero), since the quantities are real with a signed sum zero. Each product is at most M. Consequently A^2+B^2+C^2<=2M^2. If x,y are the squared coordinates in any paired product, 0<=x,y<=M gives (M-x)(M-y)>=0, i.e. x+y<=M+xy/M. Summing over the three disjoint pairs, the sum of the six squared minors is at most

    3M+(A^2+B^2+C^2)/M <= 5M.

Each k-subset occurs the same number binom(k,2) binom(n-k,2)>0 of times among these sextuples: choose the two elements to remove from it to form T and two extra indices outside it. Thus the average of the sextuple sums is 6/N, and M>=6/(5N). This factor is sharp at n=4,k=2: take the column vectors (1,0),(0,1),(1,1),(1,1) of a 2-by-4 matrix, whose six minors are five units up to signs and one zero. Normalizing the exterior vector gives M=1/5=6/(5*6).

### 3.2 Rank-two contraction estimate

For any real rank-two projection on R^d (d>=2) the maximum squared Pluecker coordinate is at least 3/d^2, whenever d>=3. Here is a self-contained proof. Let V have orthonormal columns and nonzero row squared norms l_i>0, unit row directions u_i in R^2. Let p_i=l_i/2, z_i=(cos(2 theta_i),sin(2 theta_i)) for u_i=(cos theta_i,sin theta_i). Then sum p_i=1, sum p_i z_i=0. Put M_2=sum p_i z_i z_i^T; it is PSD with trace one, so tr(M_2^2)>=1/2. The ordered pair law C_ij=p_i p_j(1-z_i.z_j) has marginals p_i and total mass one. Write d_ij=sin^2(theta_i-theta_j)=(1-z_i.z_j)/2 and h_i=1/l_i. Direct expansion gives

    E_C d_ij = (1+tr(M_2^2))/2 >= 3/4,
    E_C(h_i h_j) = (sum p_i h_i)^2 - ||sum p_i h_i z_i||^2 <= d^2/4.

If B=max_{i<j} l_i l_j d_ij, then d_ij<=B h_i h_j for the nonzero row indices. Averaging proves B>=3/d^2. This also follows by taking the zero-shift limit in the existing real rank-two pair theorem, but the proof above is independent of limit arguments. No claim is made that 3/d^2 is sharp when d is not divisible by three.

Return to p. Fix a (k-2)-subset T. Its contraction by the corresponding coordinate covectors is a simple two-vector on the remaining d=n-k+2 coordinates, or zero. Indeed, contracting a simple wedge by one covector either gives zero or, by choosing a basis of its span with the covector zero on all but the first basis vector, gives a scalar multiple of a wedge of one fewer vectors. Iteration proves simplicity, and the contracted vector has coordinates +/-p_Tij outside T and zero elsewhere. If its squared norm is s_T>0, its normalization therefore has a squared coordinate at least 3/d^2. As no original coordinate exceeds M, s_T<=d^2 M/3 (also true if s_T=0).

Sum over T: every k-subset occurs binom(k,2) times, hence

    binom(k,2) <= binom(n,k-2) (n-k+2)^2 M/3.

Using the elementary subset-counting identity gives M>=3(d-1)/(2dN). The Hodge dual is also a real simple unit blade, with complementary coordinates equal up to signs. Applying the same argument to that blade of degree n-k gives d=k+2. Taking the stronger dimension and combining with the sextuple estimate proves M>=eta. This proof includes zero coordinates and repeated vector directions, and uses the real signed identity; it is not asserted over complex matrices.

## 4. Explicit non-two-level applications

A particularly simple family in codimension two takes L=K^{-1} with eigenvalues t+p,t+s,t,...,t (t,p,s>0), where ps=binom(n,2)t^2. For pairs of L, its volume inverse-trace mean is G=1/t. Write B=L-tI. The weighted inverse-trace deviation has the diagonal form

    det(L_pair) (G-tr(L_pair^{-1})) = det(B_pair)/t-t.

The spectrum of the corresponding operator C_2(B)/t-t I is rho=(N-1)t (one eigenvalue) and sigma=-t (the rest), N=binom(n,2). Applying the simple-blade estimate and det L_pair<=(t+p)(t+s) yields

    y_{n-2}-x_{n-2} >= t(N eta-1)/((t+p)(t+s)) > 0.

This applies to arbitrarily unequal p,s satisfying the product constraint; the [exact equality classification](rank-two-pair-equality-agent88.md) also proves nonattainment here. Continuity extends (1)'s strict spectral criterion to an open neighborhood, so it covers spectra with every eigenvalue distinct, not only repeated baselines.

There are strictly positive examples directly at higher k as well. The following exact rational computations use the displayed definition of w_J, not a numerical optimization:

* n=6,k=3, lambda=(551/100,11/2,549/100,101/100,1,99/100), all six distinct: the right gap in (1) is 20608580791/842207632500, approximately 0.0244697.
* n=8,k=4, lambda=(85003,85001,84999,84997,10003,10001,9999,9997)/10000, all eight distinct: the right gap is 4340758502445210103263002281/5139835909134330195625360481416, approximately 0.000844533.

The same formulas hold for every n,k in the theorem, though positivity need not hold for every spectrum. This is an explicit general-spectrum sufficient condition rather than a solution of all sharp-value questions. It complements the all-interior two-level gap by not requiring two levels, even at the middle subset sizes. The compound identity, the classical Pluecker relations, and the projective pair argument use standard ingredients; the specific combination yielding (1) is the new author-level claim. A scoped search for compound/Pluecker constraints on Fornace's spectrum-only tightness objective did not identify this bound; external priority and independent review remain open.

[Exact rational checker](../sims/compound_gap_agent88.py) PASS: 32 rational orientations, all compound diagonal identities and blade bounds, including the two exact positive examples. [Lean scalar checks](../sims/RankTwoCompound88.lean) 12 standard-only reports shared with the rank-two equality theorem; matrix/exterior-power arguments remain analytic.
