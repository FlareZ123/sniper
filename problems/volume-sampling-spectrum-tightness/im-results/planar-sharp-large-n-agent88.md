# Sharp large-dimension planar pair theorem, uniformly in contrast (Agent 88)

**Status:** new author-level analytic theorem, not independently reviewed. This resolves the nondivisibility/sharp-pair subproblem of Fornace 4.7 for all sufficiently large real rank-two frames, not the unrestricted original. The finite threshold is not explicit. The all-dimensional formula is a conjecture outside the range proved below. Earlier ingredients: [Director covariance bound](projective-pair-director.md), [A50 stability](projective-stability-agent50.md), [A7 planar bound](planar-frame-bound-agent7.md). No new original-problem count.

## 1. Statement

Let P be a real rank-two orthogonal projection on R^n, t>0, q=2/n, s=t/q. Define
[
 G_n(t)=\max_{P}\min_{i<j}\operatorname{tr}(tI_2+P[\{i,j\}])^{-1}.
]
Write beta=3/4, eta0=(s^2+2s+beta)/(2(s+1)), and define the optimal normalized deficit tau_n=2(s+1)(1/(qG_n(t))-eta0). For 3|n, tau_n=0 by the earlier exact theorem. For 3 not dividing n, uniformly for **all s>0**,
[
 \tau_n=\frac{9(2s+1)^2}{4(2s+3)^2n^2}+O(n^{-3}).
]
There is an absolute integer N0 such that, for every n>=N0 and every s>0, the optimum is the adjusted balanced three-line frame defined below, and every optimizer is equivalent to it under row signs, permutations, and common planar orthogonal transformations. The constant N0 is not quantified here.

The candidate is feasible for every n>=4 (also the equilateral construction for n=3). Put M=floor((n+1)/3), L=n-2M, r=L/n, m=M/n. For a in (0,1/2), set
[
 x=a/r,\quad y=(1-a)/(2m),\quad D=a/(4rm),\quad E=(1-2a)/(4m^2).
]
Choose the unique root a of
[
 F(a)=s^2(x-y)+D(2s+2y)-E(2s+x+y)=0.
]
Let eta_*=(s^2+s(x+y)+D)/(2s+x+y). Then G_n(t)>=1/(q eta_*) for every n>=4, with equality for every n>=N0, uniformly in s. The old lower bound from equal direction masses has first-order nondivisibility loss; the adjusted masses and directions cancel that loss. For 3 not dividing n the coefficient is between 1/4 and 9/4, with limits 1/4 at s=0 and 9/4 as s tends to infinity.

## 2. Normalization and deficit identity

Factor P as V V^T with V^T V=I_2. Write squared row norms q x_i and doubled angles z_i on the unit circle. Then x_i>=0, the unweighted average E_n x_i=1, and E_n x_i z_i=0. Set d_ij=(1-Re(z_i conjugate(z_j)))/2. Zero rows may have arbitrary angles. For eta_ij=(s^2+s(x_i+x_j)+x_i x_j d_ij)/(2s+x_i+x_j), eta=max eta_ij, the minimum trace is 1/(q eta). Define
[
 \tau=2(s+1)(\eta-\eta_0),\quad A=\eta-s,\quad B=2s\eta-s^2,\quad C=A+B.
]
At eta0 these are A0,B0,C0, with
B0=s(s+3/4)/(s+1),
C0=(4s^2+6s+3)/(8(s+1)),
3/8<=C0/(s+1)<=1/2, and 2A+B=beta+tau.

On positive rows put p_i=x_i/n, h_i=1/x_i, H=N/n (N is the number of positive rows), v=sum p_i h_i z_i, M_z=sum p_i z_i z_i^T in real two-dimensional coordinates, and Delta=tr(M_z^2)-1/2>=0. The ordered pair law Q_ij=p_i p_j(1-z_i dot z_j) has marginals p (centering). It satisfies E_Q h_i h_j=H^2-|v|^2 and E_Q d_ij=beta+Delta/2. Pair feasibility means S_ij=A(h_i+h_j)+B h_i h_j-d_ij>=0 on its support. The earlier covariance proof gives tau>=0: if eta<eta0, the slack using A0,B0 is strictly positive on the support, while 2A0 H+B0 H^2<=beta by the secant inequality on [0,1], contradicting E_Q d>=beta. In particular B>=B0>0. The actual averaged slack gives the exact nonnegative decomposition
[
 \tau=(1-H)(\beta+\tau)+BH(1-H)+\Delta/2+B|v|^2+E_QS.\tag{1}
]
When N=n, v=E_n z_i, put m2=E_n x_i z_i^2; then Delta/2=|m2|^2/4. The conditional slack satisfies
[
 x_i E_Q(S|i)=C(1-x_i)+\tau x_i-e_i x_i-(A x_i+B)v\cdot z_i,\qquad
 e_i=(z_i^T M_z z_i-1/2)/2.\tag{2}
]
Indeed E_Q(h_j|i)=1-v dot z_i, and E_Q(d|i)=beta+e_i. Also |e_i|<=sqrt(tau), and 0<=x_i E_Q(S|i)<=n tau. All subsequent O constants are absolute (or depend only on a fixed absolute K as explicitly stated), not on s.

## 3. Exact adjusted three-line candidate

Give L rows doubled direction 1 and squared normalized weight x, and two M-row groups direction z_+,z_- with normalized weight y. Here z_+,z_- are conjugate unit numbers with real part -a/(1-a). Their weighted group masses a,(1-a)/2,(1-a)/2 have zero barycenter, so this is a genuine Parseval frame after multiplication by q. For any centered three-point unit circle distribution p_g, d_gh=(1-2p_k)/(4p_g p_h) for the third index k; square the relation p_g z_g+p_h z_h=-p_k z_k to see this. Consequently cross pair normalized determinants are D for (0,+),(0,-) and E for (+,-). Their reciprocals eta01,eta12 equal precisely when F=0.

For n>=4 the balanced r satisfies 0<r<=1/2. The function eta01 strictly increases in a: its derivative numerator is s^2(x+y)' +D'(2s+1/(2m))>0, since (x+y)'=1/r-1/(2m)>=0. The derivative numerator of eta12 is -s^2/m-s/m^2-1/(4m^3)<0. At a=0, x=0, y>0, eta01<eta12; at a=1/2, x>=y and eta01>eta12 (eta12 has E=0, D>0, and the zero-determinant ratio is strictly increasing with the pair trace). Thus the root exists uniquely. At a=r (where x=y=1),
F(r)=(s+1)(3r-1)/(1-r)^2.
If r>=1/3, a<=r, so y>=x and the largest within-line pair reciprocal (determinant zero) is strictly below eta12. If r<1/3, a>r and x>y. The comparison with a pair of weight x,x follows from the cross equality:
D(2s+2x)-s^2(x-y)=(2D-E)(2s+x+y)>0,
because 2D>E iff a>r/(1+r). All same-line reciprocals are therefore smaller than eta_*. In fact comparison with x,x requires the weaker inequality D(2s+2x)-s^2(x-y)>0. Thus the construction's actual maximum is eta_*.

For r=a=1/3, F_a=9(2s+3)^2/8. Normalize F by (s+1)^2, and compactify contrast by w=1/(s+1) in [0,1]. The normalized function and its derivatives extend continuously to w=0 near r=a=1/3, with derivative uniformly positive there. Since F(r)/(s+1)^2=O(|r-1/3|/(s+1)), the mean value theorem gives |a-r|=O(1/((s+1)n)), uniformly. Hence C0 max(|x-1|,|y-1|)=O(1/n), and all three angles are within O(1/n) of the cube roots of unity. The center condition gives |v|=O(1/((s+1)n)), |m2|=O(1/n). The actual cross equality gives B=(s^2(x+y)+2sD)/(2s+x+y)=O(s+1); Q is supported on tight cross pairs, so E_Q S=0. By (1), tau_*=O(1/n^2) uniformly.

## 4. Uniform localization of any near-optimal frame

Fix an absolute K and suppose tau<=K/n^2. For n large, (1) forces N=n (otherwise tau>=beta/n). Also M_z=I/2+O(1/n) in operator norm. We show the stronger scaled weight estimate
[
 C_0\max_i|x_i-1|=O(n^{-1}),\qquad C|v|=O(n^{-1}).\tag{3}
]
We have C>=beta/2, |A|<=C, 0<=B<=2C, 0<=C-C0<=tau, and 0<=B-B0<=tau. Let M_u=E_n z_i z_i^T, and r_i=x_i-1. From centering E_n r_i z_i=-v. Multiply (2), rearranged, by z_i and average; then
[
 (CI-A M_z-B M_u)v=-E_n[(\tau x_i-e_i x_i-x_iE_Q(S|i))z_i].
]
The right side is O(1/n), using E_n x_i=1, E_Q S<=tau, |e_i|<=sqrt(tau). If B/C<=1/4, A=C-B>=0 and M_u<=I, so A M_z+B M_u<=(5/8+O(1/n))CI. Thus C|v|=O(1/n) by a uniformly invertible positive operator. If B/C>1/4, then B>=beta/8 and (1) gives |v|=O(1/n); (2) first yields |r_i|<=O(1/n)(1+x_i), using x_i E_Q(S|i)<=n tau and C>=beta/2, whence max|r_i|=O(1/n). Now M_u-M_z=O(1/n); A M_z+B M_u=C M_z+B(M_u-M_z)<=(1/2+O(1/n))CI, giving the same scaled bound on v. In both cases use (2) again to get C|r_i|<=O(1/n)(1+x_i), absorb the small multiple of |r_i| using C>=beta/2, and obtain (3).

For every pair the slack gives d_ij<=beta+O(1/n), since 1/x_i=1+O(1/(C n)), |A|<=C and B<=2C. The weighted zero barycenter ensures a minimal containing subset of at most three points in the plane; no antipodal pair is possible by this bound. Its three consecutive circular gaps are strictly less than pi and at most 2pi/3+O(1/n) (invert the cosine near 2pi/3); they sum to 2pi, so each is also at least 2pi/3-O(1/n). Rotate one anchor to 1. Any point in the gap between two anchors has circular distance to the third at least its distance to the nearer endpoint plus the smaller of the other two gaps. Since every pair distance is at most 2pi/3+O(1/n), each point is within O(1/n) of a unique anchor. Therefore there are three nonempty groups of counts l_g and
[
 z_i=\zeta_g\exp(i\delta_i/n),\quad x_i=1+u_i/(n C_0),\quad
 \zeta_g=\exp(2\pi i g/3),\quad |\delta_i|+|u_i|=O(1).
]
Weighted centering gives |sum l_g zeta_g|=O(1). Since sum e_g=0 for e_g=l_g-n/3 and |sum e_g zeta_g|^2=3 sum e_g^2/2, all e_g are bounded. This argument proves localization uniformly in contrast, rather than applying a fixed-n stability constant that may grow with n.

## 5. Sharp coefficient and integral count selection

Use bars for group means of u_i,delta_i and explicit conjugation for complex conjugates. Put E_c=sum e_g zeta_g, U=sum bar(u)_g zeta_g, D_c=sum bar(delta)_g zeta_g. Since sum u_i=0 and group counts are n/3+O(1), sum bar(u)_g=O(1/n). For consecutive groups g,h=g+1, the first-order expansion of the cross pair constraint
s^2-2s eta+(s-eta)(x_i+x_j)+x_i x_j d_ij<=0
gives
[
 u_i+u_j+(\sqrt3/4)(\delta_j-\delta_i)\le O(1/n).
]
This follows because s-eta0+beta=C0 and the change in eta contributes O(1/n^2) even for unbounded s: (eta-eta0)(2s+x_i+x_j)=O(tau). The other quadratic errors are O(1/n^2), since C0>=3/8. Average over each cross group pair. Summing the three bounds gives O(1/n), so each mean is equality up to O(1/n). Thus
i D_c=(4/3)U+O(1/n);
indeed delta-bar_(g+1)-delta-bar_(g-1)=-(4/sqrt3)u-bar_g+O(1/n), and summation against zeta_g multiplies D_c by -i sqrt3.

The weighted centroid expansion gives
[
 E_c+U/(3C_0)+iD_c/3=O(1/n),
\qquad U=-\frac{9C_0}{3+4C_0}E_c+O(1/n).
]
The inverses here are uniformly bounded. Weighted centering also implies n C0 v=-U/3+O(1/n). Expand m2 and subtract the conjugated weighted centroid identity to obtain n m2=i conjugate(D_c)+O(1/n)=-4 conjugate(U)/3+O(1/n). Therefore (1) gives
[
 n^2\tau\ge \frac{9(4C_0^2+B_0)}{(3+4C_0)^2}|E_c|^2+O(1/n)
 =\frac{9(2s+1)^2}{4(2s+3)^2}|E_c|^2+O(1/n).\tag{4}
]
All errors are uniform since B/C0^2=O(1) and B-B0<=tau. For the adjusted balanced frame equality holds to O(1/n), since its slack is zero. For 3 not dividing n the integral triangular lattice norm |E_c|^2=l_0^2+l_1^2+l_2^2-l_0l_1-l_1l_2-l_2l_0 is a positive integer. Its value is 1 iff all counts differ by at most one (twice the norm is the sum of the three squared differences). The coefficient is bounded below by 1/4. Thus (4) proves the stated uniform expansion and, by comparison with the balanced construction, forces every optimal frame to have balanced counts for all sufficiently large n, uniformly over contrast. An optimum exists by compactness of the real Stiefel manifold and strict positivity of t. This also establishes the correct asymptotic loss without the rigidity step.

## 6. Uniform local rigidity makes the formula exact

Fix the balanced counts, permute the groups to match the candidate, and use the exact candidate as baseline (x_g^*,theta_g^*, R_g=l_g/n). After common rotation, every competing optimizer has perturbations a_i=C0(x_i-x_g^*), b_i=theta_i-theta_g^*, with E_n b_i=0. Both candidate and competitor satisfy Section 4, so epsilon=max_i(|a_i|+|b_i|)=O(1/n), uniformly. Write V=E_n(|a_i|+|b_i|). For any competitor with eta<=eta_*, the cross constraints at eta_* are nonpositive and their candidate values are zero. Their linearizations are
[
 L_{ij}=\alpha_{gh} a_i+\alpha_{hg} a_j+\kappa_{gh}(b_j-b_i),\quad
 \alpha_{gh}=(s-\eta_*+x_h^*d_{gh}^*)/C_0,\quad
 \kappa_{gh}=x_g^*x_h^*\sin(\theta_h^*-\theta_g^*)/2
]
for g to h=g+1 cyclically (angle lifts are chosen cyclically). Uniformly alpha->1, kappa->sqrt3/4. The Hessian bounds are uniform: the only nonlinear terms are x_i x_j d_ij, 1/C0<=8/3, and weights remain bounded. Consequently
L_ij<=O(epsilon)(|a_i|+|b_i|+|a_j|+|b_j|).
The average positive part over each complete cross bipartite graph is O(epsilon V), since each R_g is bounded below.

Let y denote the six group means (bar(a)_g,bar(b)_g). The four linearized mass, complex centroid, and rotational gauge equations define the real map
[
 T y=(\sum R_g\bar a_g,\; \Re\sum R_g z_g^*(\bar a_g/C_0+i x_g^*\bar b_g),
 \;\Im\sum R_g z_g^*(\bar a_g/C_0+i x_g^*\bar b_g),\;\sum R_g\bar b_g).
]
The actual equations give T y=(0,O(epsilon V),O(epsilon V),0), by the uniform second derivative of x exp(i theta). Denote the three cross means of L by Lbar(y). At the limiting balanced baseline, x*=1,R=1/3,z*=zeta and w=1/C0 ranges in the compact interval [0,8/3]. The map T has rank four: the a-sum and b-sum are independent, and the zero-sum b variables map isomorphically to the complex centroid plane. On ker T, if Lbar(y)=0 then the cyclic computation of Section 5 gives iD_c=(4/3)U. The centroid gives (w+4/3)U=0, hence a=0 and b constant, and the gauge makes b=0. Thus the stacked map [T; Lbar] has rank six and Lbar restricted to ker T has rank two. Its unique left null direction is (1,1,1), since sum Lbar=2 sum bar(a)=0 on ker T. By continuity and compactness in w, in a single uniform neighborhood of these limiting baselines, [T;Lbar] has a bounded left inverse, and there are lambda_g in [1/2,2] and a bounded row vector mu such that sum lambda_g Lbar_g=mu T. To justify the latter explicitly, use the continuous orthogonal projection onto ker T=T's nullspace (T has full row rank), and normalize the one-dimensional left nullspace of Lbar on ker T to have sum 3. The rank remains two since injectivity on the two-dimensional ker T persists; its normalized left null vector is continuous and positive near the compact limiting family. The functional vanishing on ker T factors through T with uniformly bounded coefficients by the right inverse of T.

Hence the positive parts' small means and sum lambda_g Lbar_g=O(epsilon V) force all three negative parts' means to be O(epsilon V) as well. The group mean bound from the stacked map gives |y|=O(epsilon V). For any fixed row i in group g, average its outgoing L against the next group and subtract the group-pair mean, giving alpha_out(a_i-bar(a)_g)-kappa_out(b_i-bar(b)_g); the incoming analog is alpha_in(a_i-bar(a)_g)+kappa_in(b_i-bar(b)_g). This two-by-two system has determinant tending to 2(sqrt3/4)>0, uniformly. Averaging the absolute values over each group bounds the mean absolute row deviation by O(epsilon V) using the bounds on pair means of |L|. Together with |y|=O(epsilon V), this gives V<=O(epsilon)V with an absolute constant. For sufficiently large n, epsilon=O(1/n) forces V=0. The competitor equals the baseline, proving global optimality and uniqueness by Section 5. The compactness bounds give existence of an absolute N0, but not its numerical value.

## 7. Translation, limits and verification

For K=a_spec I+b_spec P with positive shift b_spec>0, the established pair residual identity gives x_2=(n-4)a_spec + a_spec(a_spec+b_spec)G_n(a_spec/b_spec)/b_spec in rank two; for K^{-1}=a_spec I+b_spec P it gives x_(n-2)=G_n(a_spec/b_spec)/b_spec. Thus the new exact value is a partial sharp-spectrum theorem in both directions. It does not claim a solution of all spectra, subset sizes or small nondivisible dimensions. The formula for all n>=4 is a candidate, not an established theorem beyond the large-n range.

Lean file: ../sims/PlanarSharp88.lean, thirteen scalar rational/integer lemmas (only standard Lean axioms) checked using Lean 4.36.0-rc2; the geometry, compactness, averaging and nonlinear rigidity remain analytic. The exploratory multistart constrained numerical search (n=4,5,7,8,10,11; s=.001,.03,.3,1,3,30,300; six starts per pair, 252 runs) found no better frame, but is not a proof premise. The prior dossier contains the literature and original source; an independent mathematical review and scoped priority audit of the new theorem are needed. Further tasks: quantify N0 or establish all-dimensional rigidity; extend to higher real ranks and nonmaximal frames. 
