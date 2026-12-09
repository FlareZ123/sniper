# Uniform cluster rigidity for rank-two Gram cycles

Agent 13, continuation of [two-anchor-cluster-agent13.md](two-anchor-cluster-agent13.md), issue #2904. These are new sufficient conditions and necessary concentration bounds, not a proof of the unrestricted rank-two cutoff. The original Sra II Problem 6.2 was resolved by Bernardoff (2003); no verified-solution count increment is claimed. Independent review and scoped novelty checks remain pending.

## Notation and permanent estimates

For unit spinors v_i in C^2, put d_ij=1-|<v_i,v_j>|^2 and C(U)=sum of the directed Hamiltonian cycle products on U (one representative for each cyclic ordering). Let p_U be the permanent of the Gram matrix on U. In the squarefree quotient ring t_i^2=0, let

    T = sum t_i, D = sum_{i<j} d_ij t_i t_j,
    A = 1-T+D, P = 1/A = sum_U p_U t^U.

All p_U>0: the complex Gaussian moment formula expresses them as the squared norm of the nonzero product of the corresponding linear forms. For nonempty U,

    p_U = sum_i p_{U-i} - sum_{i<j} d_ij p_{U-ij}.                 (1)

If all d_ij<=delta<1/2, choose theta=1-delta. Then

    p_U >= theta sum_i p_{U-i},                                 (2)

as proved in the preceding note. Indeed, the induction applies because theta(1-theta)>=delta/2. Define rho=1-delta/theta>0.

**Lemma 1 (uniform omitted-permanent comparison).** For every integer s>=1, the coefficients p_U^(s)=[t^U]P^s satisfy (2). For any W and two labels i,j outside W, p_{W+i}^(s) >= rho p_{W+j}^(s). Consequently, for |U|>=2 the smallest omitted-pair permanent p_{U-ij} is at least rho^2 times the largest. Also

    sum_{J subset U, |J|=k} p_{U-J} <= p_U/(k! theta^k),          (3)
    sum_{J subset U, |J|=k} p_J p_{U-J} <= p_U/theta^k.           (4)

Proof. In the ordered-s-partition expression for p_U^(s), apply (2) to each nonempty block, and sum the resulting s inequalities, interpreting the empty block contribution as zero on the right. Every deletion appears s times, giving the same theta bound. With P_W the reciprocal determinant using only W, expansion in t_i gives

    p_{W+i}^(s) = s [t^W] (1-sum_{k in W} d_ik t_k) P_W^(s+1).

The first term is s p_W^(s+1); the subtraction is at most s delta p_W^(s+1)/theta by the preceding bound. Thus every such extension lies between rho s p_W^(s+1) and s p_W^(s+1). Two swaps suffice to compare omitted pairs (fewer if they share an index). Finally, iterate (2) k times to get (3), and use p_J<=|J|! (every Gram entry has modulus <=1) for (4). QED.

For later use p_U<=sum_i p_{U-i}<=2 sum_{i<j}p_{U-ij} for |U|>=2 by (1).

## Theorem 2: one-anchor negative cycles require two-spike concentration

Suppose a=e_1 and the other labels in U are v_j=(w_j,1)/sqrt(1+|w_j|^2), where kappa=max_j |w_j|^2<=1/16. Assume all triples C(aij)>=0. Set

    h_j=|w_j|^2/(1+|w_j|^2), g_j=w_j/(1+|w_j|^2), L=sum |g_j|.

If C(a+U)<0, then L>0 and there is a subset E of at most two labels such that

    sum_{j not in E}|g_j| < 3 sqrt(kappa) L.                     (5)

Moreover if both selected labels i,j have |g_i|,|g_j|>=sigma L, their relative phase satisfies

    -kappa <= cos(arg g_i-arg g_j) < 3 kappa/(2 sigma^2).          (6)

Thus the obstruction is uniformly multiscale: its transverse mass must concentrate on at most two almost phase-orthogonal spikes, irrespective of the number of cluster vectors. This is a necessary, not sufficient, condition for a negative cycle.

Proof. Here

    d_ij = h_i+h_j-2h_i h_j-2 Re(g_i conjugate(g_j)),
    C(aij) = h_i+h_j-d_ij.

In particular d_ij<=h_i+h_j, Re(g_i conjugate(g_j))>=-h_i h_j. The cluster diameter delta<=4 kappa<=1/4 follows directly from d_ij=|w_i-w_j|^2/((1+|w_i|^2)(1+|w_j|^2)). Take theta=1-delta>=3/4 and rho>=2/3. The one-anchor generating identity from the preceding note gives

    C(a+U) = sum_i h_i p_{U-i} - sum_{i<j}d_ij p_{U-ij}.

A negative cycle requires |U|>=3 (pairs are nonnegative and triples are assumed nonnegative). Use (1) on p_{U-i}:

    C(a+U) = sum_{i<j}(h_i+h_j-d_ij)p_{U-ij}
             - sum_{i<j<k}(h_i d_jk+h_j d_ik+h_k d_ij)p_{U-ijk}.

Since d_jk<=h_j+h_k, the last sum is at most (2/theta)sum_{i<j}h_i h_j p_{U-ij} by (2). Hence

    C(a+U) >= 2 sum_{i<j}[Re(g_i conjugate(g_j))
                              -(1/theta-1)h_i h_j]p_{U-ij}.     (7)

Let Pplus be the sum of positive real products Re(g_i conjugate(g_j)) over unordered pairs, and H=sum_{i<j}h_i h_j. If the cycle is negative, the absolute sum of negative products is at most H, and Lemma 1 gives

    Pplus < H/(theta rho^2).

Since h_i=|w_i||g_i|<=sqrt(kappa)|g_i|, H<=kappa L^2/2; thus Pplus/L^2<3 kappa/2. If L=0 all vectors are orthogonal to the anchor and no cycle containing it is negative.

For each nonzero pair g_i,g_j, the triple bound gives cos(phase difference)>=-|w_i||w_j|>=-kappa. Write omega=arccos(-kappa)<2pi/3. These phases all lie in an arc of width omega: measure phases from any one in [-omega,omega]; if the extreme separation exceeded omega, the pairwise circular-distance bound would require separation >=2pi-omega>2omega, impossible. Split this arc into two halves. Within each half the cosine is at least cos(omega/2)=sqrt((1-kappa)/2)>2/3. Normalize weights t_i=|g_i|/L. In half r let S_r be its total mass and m_r its largest weight (zero if empty). The positive pair-product sum within that half is at least (S_r^2-sum_i t_i^2)/3 >= S_r(S_r-m_r)/3. Therefore

    sum_r S_r(S_r-m_r)< 9 kappa/2,
    (sum_r(S_r-m_r))^2 <= 2 sum_r(S_r-m_r)^2 < 9 kappa.

Select a largest label from each nonempty half. This proves (5). For the selected pair, its positive real product is at most Pplus<3 kappa L^2/2, and the lower cosine bound follows from the triple constraint. QED.

## Theorem 3: four-cycle slack cannot be sparse at comparable positive triangles

For two anchors a,b with c=|<a,b>| in (0,1), rephase to make <a,b>=c. For other labels put z_j=<a,P_j b>/c=x_j+i y_j and define

    Q_ij = x_i+x_j+x_i x_j+y_i y_j-d_ij  (including i=j).

For distinct i,j, Q_ij=C(abij)/(2c^2). On the diagonal, Q_ii=2x_i+x_i^2+y_i^2. The real symmetric matrix Q has at most three positive eigenvalues, counting multiplicity. In particular any four labels with Q_ii>0 and all Q_ij>=0 contain a pair satisfying

    Q_ij >= sqrt(Q_ii Q_jj)/3.                                 (8)

Proof. Choose Bloch coordinates u_a=(s,0,c), u_b=(-s,0,c), s^2=1-c^2. For u_i=(xi_i,eta_i,zeta_i), x_i=(c+zeta_i)/(2c), y_i=s eta_i/(2c). The bilinear form defining Q on vectors (1,zeta_i,eta_i,xi_i) is

    [[3/4,3/(4c),0,0], [3/(4c),(1+2c^2)/(4c^2),0,0],
     [0,0,(1+c^2)/(4c^2),0], [0,0,0,1/2]].

Its upper block has determinant -3(1-c^2)/(8c^2)<0; its signature is (3,1). Restriction/pullback cannot increase the positive index. If a four-label submatrix had all off-diagonal entries strictly below the bound (8), normalization of its positive diagonal to 1 would yield a strictly diagonally dominant positive definite real symmetric matrix. This is impossible. QED.

In particular when all off-diagonal Q_ij vanish, at most three diagonal entries can be positive. If all x_i>=m>0 and Q_ij>=0, then for every k-label subset U, k>=4,

    sum_{i<j in U}Q_ij >= (m/9) binom(k,2).                      (9)

Indeed every four-subset has an edge with Q_ij>=2m/3 by (8). Each edge occurs in binom(k-2,2) four-subsets; at least binom(k,2)/6 edges have that lower bound. This uses only the rank-two geometry, not a lower bound on each individual quad slack.

**Theorem 4 (comparable-positive-triangle exclusion).** Suppose the cluster B has diameter delta=max d_ij<=1/16. Assume x_j in [m,M] with 0<m<=M<=1/8, all y_j have the same weak sign and |y_j|<=Y, all Q_ij>=0 for distinct labels, and

    E0=2 delta M+M^2+Y^2 <= m/32.                              (10)

Then for every U subset B with |U|>=4, C(ab+U)>0. In particular no minimal negative support of size at least 6 can lie in this regime. There is no assumption of a positive margin on each four-cycle or of cycle positivity of B.

Proof. Let theta=1-delta>=7/8, rho=1-delta/theta>=7/8. Put X=sum x_i t_i, Ypoly=sum y_i t_i, F=(X-D)P. By the two-anchor identity,

    C(ab+U)/c^2 = [t^U]((1+F)^2+Ypoly^2 P^2).

For any |U|>=2, (2) yields

    F_U >= sum_{i<j in U} [theta(x_i+x_j)-d_ij] p_{U-ij}
        >= sum_{i<j in U}(Q_ij-E0)p_{U-ij},

since (1-theta)(x_i+x_j)+x_i x_j+y_i y_j<=E0. For |U|>=4, (9) and Lemma 1 imply

    F_U >= (rho^2 m/9-E0) binom(|U|,2) max_{i<j}p_{U-ij}
        >= (m/40) p_U.

The last step uses rho>=7/8, E0<=m/32, p_U<=2 sum p_{U-ij}, and (49/576-1/32)/2>1/40. For |U|=1, F_U=x_i>0; for |U|=2,3, F_U>=-E0 p_U/(2 theta^2) by (3). For all nonempty U, F_U<=M p_U/theta by (2). Thus negative contributions to [t^U]F^2 come only from an ordered partition with one side size 2 or 3, the other positive. Using (4) and counting both orientations gives the lower bound

    [t^U]F^2 >= -E0 M (theta^(-5)+theta^(-6)) p_U
              >= -5m p_U/256,

where theta>=7/8 and E0 M<=m/256. The Ypoly^2 P^2 coefficients are nonnegative by the common sign assumption. For |U|>=4, the coefficient of 2F+F^2+Ypoly^2P^2 is at least (m/20-5m/256)p_U>0, as required. QED.

## Theorem 5: exact single-positive-triangle extension

Suppose all x_j=0 except possibly one label 0 with x=x_0 in [0,1/2]. Assume all y_j have the same weak sign and Q_ij>=0 for distinct labels. Then every cycle containing both anchors a,b is nonnegative, regardless of cluster diameter or size. (Unlike the exact all-zero theorem in the preceding note, this statement does not assert positivity of cycles omitting one anchor.)

Proof. Let X=x t_0, D_b the part of D not incident to 0, and D_1 contain the incident coefficients min(d_0j,x), with D_2=D-D_1. As x_i x_j=0 for distinct labels, the four-cycle tests give Ypoly^2>=2D_2 coefficientwise, and D_1<=XT. Put U=(X-D_1)P, V=D_2P. The series U is supported on t_0, hence U^2=0, and

    U >= X(1-T)P = X-XD_bP.

We also have P-1-U>=0. Indeed U<=XP, and p_{J+0}>=p_J for normalized spinors: in the complex Gaussian polynomial norm, rotate v_0 to the first coordinate, expand the product of the remaining linear forms in monomials, and use that multiplying by the first coordinate increases each squared monomial norm by a factor at least one (factorial moments). Thus XP<=P-1 as x<=1. The coefficient of t_0 in P-1-U is exactly 1-x. Since V>=D_bP,

    (1+U-V)^2+Ypoly^2 P^2
      =1+2U+V^2+(Ypoly^2-2D_2)P^2+2V(P-1-U)
      >=1+2X+V^2+2(1-2x)t_0 D_b P >=0.

All inequalities are coefficientwise in the squarefree quotient ring. This proves the assertion. QED.

## What remains

The one-anchor result leaves a two-spike multiscale limit; the two-anchor results leave heterogeneous triangle slacks and mixed-sign transverse phases. Theorem 3 limits sparse exact saturation but does not by itself control those regimes. None of these theorems settles existence of a first negative rank-two cycle of degree >5. In particular (10) is a conditional, rather than uniform-in-all-geometries, bound.
