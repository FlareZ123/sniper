# Exact directed/undirected central-mass ratio: tame and slowly vanishing tameness

Agent 13, 2026-11-30. **Candidate new analytic partial theorem for the sharp polynomial-loss conjecture.** Agent 20 owns issue #116; this is a complementary independent Fourier argument, not a duplicate claim. No original-problem count increment.

## 1. Statement

For each n let p_ij=p_ji in (0,1), i≠j, be arbitrary symmetric probabilities, d_i=sum_(j≠i) p_ij integers, sum d_i even. Put w_ij=p_ij(1-p_ij), rho=min_(i≠j) w_ij, W=(w_ij) with zero diagonal, s_i=sum_j w_ij, S=diag(s_i), V=sum_(i<j)w_ij, Q=S+W, L=S-W, and tau any principal cofactor of L.

Let P_G denote the probability of exact degrees d under independent undirected Bernoulli edges, and P_D the probability of exact row AND column margins d under independent loopless directed Bernoulli arcs with the same p. As n→∞, assume only

    rho log n → infinity.                                      (1)

Then, uniformly in this regime in the sequential sense,

    P_D / P_G² = (1+o(1)) (sqrt(pi)/2) sqrt(det Q / tau).      (2)

In particular at beta-model probabilities p_ij=x_i x_j/(1+x_i x_j), the count ratio D(d)/G(d)^2 equals the left side exactly (entropy cancellation). The previous [sharp covariance comparison](beta-covariance-agent13.md) therefore gives

    D(d)/G(d)^2 <= (1+o(1)) sqrt(pi V)/e <= (1+o(1)) sqrt(pi M)/e.

This proves the conjectured square-root loss for all fixed-tame degree vectors and also for slowly vanishing tameness, e.g. min(p,1-p) >= (log n)^(-a) for any fixed a<1. The constant sqrt(pi)/e relative to sqrt(V) is asymptotically sharp in the regular case: if all probabilities equal p with integral degree and even total, (2) gives the asymptotic ratio sqrt(pi M(1-p))/e. The theorem (2) itself does not require the beta-model or the previous spectral theorem. Unrestricted irregular margins near faces remain open.

The key new step is cancellation of the *true* Edgeworth factors; bounding the graph and digraph Gaussian determinants alone would not suffice. The proof is self-contained except for the classical rank-one geometric Brascamp–Lieb inequality and standard Gaussian integration by parts/Poincaré inequality. In particular it does not apply a complete-bipartite enumeration theorem to a forbidden-diagonal support.

Throughout, O constants are absolute unless specified, and bounds polynomial in rho^(-1) suffice. Under (1), rho^(-1)=o(log n); exp(O(1/rho))=n^(o(1)).

## 2. Covariance estimates

Use plus incidence a_e=e_i+e_j for the complete undirected graph, so K=sum_e w_e a_e a_e^T=Q. For the directed model sign-flip the column variables: its arc forms are z_i-z_(n+j), i≠j, on the crown graph B=K_(n,n) minus its perfect matching. Fix one coordinate at zero (grounded gauge) for Fourier integration, or use the orthogonal complement of the all-ones vector for Gaussian edge-form laws. Write K for a grounded Laplacian cofactor in the first gauge; the Gaussian vertex covariance in the orthogonal gauge is the full Laplacian pseudoinverse. The two gauges give identical laws of all edge differences: subtracting the coordinate average is a linear bijection between the grounded hyperplane and the orthogonal hyperplane, preserves the quadratic form, and has constant Jacobian that cancels on normalizing the Gaussian.

All unweighted signless complete-graph covariances have minimum eigenvalue n-2; all ordinary complete-graph or crown-graph Laplacians have nonzero gap at least n-2. The latter follows from K_(n,n)'s gap n and subtracting a matching Laplacian of norm 2. The same bounds with a constant times n hold for induced complete graphs of size ≥3n/4 and induced crown subgraphs with each side ≥3n/4 (their support is complete bipartite minus a partial matching). Weighting by w_e≥rho gives minimum positive eigenvalue ≥rho n/2 for n≥8 in all these cases. Thus for every edge form X_e, its Gaussian variance l_e ≤4/(rho n). This includes grounded Laplacians, since the variance of a difference is its effective resistance in the orthogonal gauge; the diagonal entry of a grounded inverse is the effective resistance to the anchor. For any full or inlier graph, if c_e=w_e l_e, then sum c_e=dimension ≤2n and

    sum_e w_e l_e² <= max_e l_e * sum_e c_e <= 8/rho.          (3)

We also need the entrywise estimate for the full ungrounded graph or orthogonal-gauge Gaussian covariance C:

    C_ij = delta_ij/s_i + O(rho^(-4)/n²),                     (4)
    ||C|| <= 2/(rho n).

For Q, normalized adjacency P=S^(-1/2) W S^(-1/2) has entries O(1/(rho n)) and row Euclidean norms O(1/(rho sqrt n)). The norm of (I+P)^(-1) is O(1/rho), by the weighted eigenvalue bound and s_i≤n/4. The identity (I+P)^(-1)=I-P+P(I+P)^(-1)P shows that its entries are delta_ij+O(rho^(-3)/n). Congruence with S^(-1/2) proves (4).

For ordinary complete or crown Laplacians use their own weighted adjacency and degrees. Let v=sqrt(s)/sqrt(sum s), P normalized adjacency, R=P-vv^T. The inverse (I-R)^(-1) has norm O(1/rho): for x⊥v, z=S^(-1/2)x has weighted mean zero, and z^T L z≥rho(n-2)sum(z_i-mean(z))²≥rho(n-2)||x||²/s_max. Here the last inequality uses that weighted mean zero minimizes the weighted squared distance to constants. R has the same entry/row bounds as P. Thus (I-R)^(-1)=I+R+R(I-R)^(-1)R has entries delta_ij+O(rho^(-3)/n). The generalized inverse S^(-1/2)[(I-R)^(-1)-vv^T]S^(-1/2) satisfies L L# L=L and has entries delta_ij/s_i+O(rho^(-4)/n²). Orthogonally projecting away the all-ones vector on both sides gives the Moore–Penrose inverse: row and column averages of this matrix are O(rho^(-4)/n²), so (4) persists. This establishes (4) for all three full covariances Q^(-1), L^+, and crown Laplacian pseudoinverse.

## 3. A local exponential-integral bound

Let K be any full or inlier positive definite covariance form (grounded in the Laplacian case) and X a Gaussian of precision K. For each edge put X_e=a_e^T X. For an absolute constant C0>0 choose a fixed epsilon0>0 so C0 epsilon0²≤1/4. Then

    E[ exp(C0 sum_e w_e X_e^4) 1_{max_e |X_e|≤epsilon0} ]
        <= exp(O(1/rho)).                                    (5)

Indeed change variables y=K^(1/2)X. Write v_e=K^(-1/2)a_e/sqrt(l_e), c_e=w_e l_e. These are unit vectors and sum c_e v_e v_e^T=I. Apply the rank-one geometric Brascamp–Lieb inequality
integral prod f_e(<v_e,y>)^(c_e) dy ≤ prod (integral f_e)^(c_e)
to f_e(t)=exp(-t²/2+C0 l_e t^4)1_{|t|sqrt(l_e)≤epsilon0}. Since C0 l_e t²≤1/4 on the support, exp(u)-1≤u exp(u) for u≥0 gives

    integral f_e <= sqrt(2pi)+C0 l_e integral t^4 exp(-t²/4)dt
                 <= sqrt(2pi)(1+C1 l_e).

Divide by the standard Gaussian normalization (2pi)^(dim/2). Equation (3) gives (5). No entrywise covariance or asymptotic independence assumption was used here.

For the Bernoulli modulus f_p(t)=|1-p+p exp(it)|, let ||t|| be circular distance to 0 in [0,pi]. For all t,

    f_p(t) <= exp(-2 w ||t||²/pi²).

This follows from f_p²=1-4w sin²(t/2), log(1-u)≤-u and sin(x)≥2x/pi on [0,pi/2]. For real |t|≤epsilon0, also

    log f_p(t) <= -w t²/2 + w t^4/24

by 1-cos(t)≥t²/2-t^4/24. Thus on any sufficiently small real coordinate patch, the normalized modulus integral is at most exp(O(1/rho)) times its Gaussian prefactor (2pi)^(-dim/2)det(K)^(-1/2). We will use (5) with C0=2 and epsilon0, e.g., 1/4; all patches below are chosen smaller.

## 4. Global Fourier localization, including the missing diagonal

Here is the tail proof, since a generic local limit statement for a complete bipartite graph does not justify deleting its diagonal. Choose an absolute epsilon>0 with 4epsilon≤epsilon0 (e.g. epsilon=1/64), r=epsilon/8, eta=r²/1000. Normalize Haar measure on every circle. Let E be the sum over support edges of the squared circular distances of their plus or difference forms. The modulus is ≤exp(-2rho E/pi²). On E>eta n², its integral is ≤exp(-c rho n²). The Gaussian prefactor g for either full form is ≥(C n)^(-n) because the dimension ≤2n and covariance eigenvalues ≤n/2 (a grounded principal submatrix has the same upper bound). Thus this large-energy contribution is negligible even relative to g times n^(-A) for any fixed A, under (1).

For the undirected plus form on E≤eta n², choose a vertex a with incident energy ≤2eta n. At least n-1-2eta n/r² vertices lie within r of -z_a. For n sufficiently large this core has ≥3n/4 vertices. If ||2z_a||≥4r, every pair of core vertices has circular sum distance ≥2r, giving E≥binom(ceil(3n/4),2)(2r)^2>eta n², contradiction. Therefore z_a is within 2r of one of the two poles 0,pi and the core within 3r of that same pole. Call every vertex within epsilon of this pole an inlier and the others outliers. An outlier has sum-distance ≥epsilon-3r to each core vertex (use twice the pole=0 modulo 2pi). All these edges go between disjoint sets, so if there are k outliers their modulus factors contribute ≤exp(-c rho n k). Inlier edge forms, after shifting the pole to zero, are real with absolute value ≤2epsilon. The two patches with all vertices within epsilon of a pole are the two main patches. Outside them k≥1.

For the crown difference form, choose a left anchor a with incident energy ≤eta n. At least n-1-eta n/r² right vertices lie within r of z_a; for large n at least 7n/8. A left vertex farther than 2r from z_a has difference distance ≥r to each such right vertex except possibly its missing diagonal edge, so the number of these left vertices is at most eta n²/[r²(7n/8-1)]<n/8. There are thus core sets of ≥7n/8 on both sides within 2r of the anchor. Define inliers within epsilon of z_a and outliers otherwise. Each outlier has distance ≥epsilon-2r to every opposite core vertex except at most one missing edge. Distinct outlier-core edges are counted only once; their factors give ≤exp(-c rho n k). Gauge-fix the anchor a at zero, which is allowed by invariance under common rotation (the Fourier probability's phase is also invariant because total row equals total column). All inlier differences are real with absolute value ≤2epsilon. The full main patch is defined using any one previously fixed reference vertex at zero, with every coordinate within 2epsilon of it. If k=0 in an anchor patch, then by the triangle inequality all vertices lie within 2epsilon of that fixed reference. Consequently outside the full main patch at least one outlier is present. Changing gauge does not change the normalized quotient integral; this also follows directly by Haar integration of the common rotation.

We bound the inlier integral relative to the full Gaussian prefactor. Let K_I be the inlier quadratic form (grounded at the anchor in the difference case); delete k outlier coordinates from the full form in the same gauge. Its principal inlier block is K_I+D, where D is diagonal with entries ≤k/4 from edges to outliers. Its outlier principal block has diagonal ≤n/4. Schur complement followed by Hadamard gives

    det K_full <= (n/4)^k det(K_I+D)
               <= (n/4)^k det K_I exp(tr(K_I^(-1)D))
               <= (n/4)^k det K_I exp(O(k/rho)).

The last step uses tr(K_I^(-1))≤O(1/rho) by the minimum eigenvalue bound for the plus form or effective-resistance diagonal bound for the grounded difference form. Full grounded cofactors are independent of the chosen anchor. The inlier Gaussian prefactor divided by full g is therefore ≤(C sqrt n)^k exp(O(k/rho)). The inlier integral itself is bounded by (5) times its prefactor. Outlier variables integrate over probability measure of mass ≤1. Sum over two poles (plus case) or ≤n anchors (difference case), and over at most (2n)^k outlier sets. Relative to g the low-energy contribution outside the main patch(es) is bounded by

    2n exp(O(1/rho)) sum_(k≥1)
         [C n^(3/2) exp(O(1/rho)-c rho n)]^k,

which is negligible versus n^(-A) for every fixed A under (1). The argument integrates over a superset of each configuration class after dropping all other edges, so it is an upper bound even if anchor choices overlap.

Inside the main patch(es), all actual real edge forms have absolute value ≤4epsilon≤epsilon0. Restrict further to max |X_e|≤t_n=(log n)/sqrt n. Under the corresponding Gaussian the complement has probability ≤4n² exp(-c rho log² n) by the variance bound. The local modulus bound and Cauchy–Schwarz with (5) make the removed integral at most g exp(O(1/rho))*sqrt(4n² exp(-c rho log² n)), negligible versus g n^(-A) under (1). Conversely the entire real Gaussian tight region lies inside the local patch for large n: in the plus case z_i=((z_i+z_j)+(z_i+z_k)-(z_j+z_k))/2 for distinct i,j,k; in the grounded crown case graph distance to anchor is at most three, so |z_i|≤3t_n. This validates using the whole tight region in the next calculation.

## 5. A quantitative Edgeworth calculation

Fourier inversion at the integer mean has centered factors (1-p+p exp(it))exp(-ipt). Uniformly for |t|≤epsilon0,

    log[(1-p+p exp(it)) exp(-ipt)]
      = -w t²/2 - i kappa3 t³/6 + kappa4 t^4/24 + O(|t|^5),
    kappa3=w(1-2p), kappa4=w(1-6w).

The logarithm is its analytic branch at zero; the uniform remainder follows from the bounded fifth derivative on this fixed small interval, since |1-p+p exp(it)|≥cos(t/2)>0. On the tight region the sum of the remainders is O(log^5 n/sqrt n), independently of p. Write F=sum kappa3 X_e³/6, H=sum kappa4 X_e^4/24, mu=E F², nu=E H. The local integral divided by its Gaussian prefactor is therefore E[exp(-iF+H)1_tight]+O(log^5 n/sqrt n * exp(O(1/rho))) by (5).

We establish a relative asymptotic exp(-mu/2+nu)(1+o(1)). First |nu|≤O(1/rho) by (3) and E X_e^4=3l_e². Likewise mu≤O(1/rho), as follows directly from the projection matrix P_E of entries sqrt(w_e w_f) Cov(X_e,X_f): if A has columns a_e, then P_E=W_edges^(1/2) A^T K^(-1) A W_edges^(1/2) is an orthogonal projection of rank dim. Wick-decompose F into the linear part (1/2)sum kappa3_e l_e X_e and homogeneous cubic part (1/6)sum kappa3_e :X_e³:. The former has variance ≤(1/4)sum (kappa3_e²/w_e)l_e²≤O(1/rho) by the projection norm and (3). For the latter, Wick covariance 6Cov(X_e,X_f)^3 gives absolute variance bound (1/6)sum |(P_E)_ef|² |Cov(X_e,X_f)|≤dim * max l_e/6=O(1/rho). Orthogonality of chaos orders proves the claim. These sharper bounds are essential to allow rho log n→infinity rather than just fixed tameness.

By (4), two distinct edge forms have covariance O(rho^(-4)/n²) if their endpoints are disjoint, and O(1/(rho n)) in general. For Gaussian U,V, Cov(U^4,V^4)=72 Var(U)Var(V)Cov(U,V)^2+24 Cov(U,V)^4 (count Wick pairings). There are O(n³) overlapping ordered pairs and O(n^4) disjoint pairs. Consequently Var(H)=O(rho^(-16)/n). Using |exp(H)-exp(nu)|≤|H-nu|(exp(H)+exp(nu)), Cauchy–Schwarz, (5) and the bound on nu, we get

    E[exp(-iF+H)1_tight] = exp(nu) E exp(-iF)
                              + O(n^(-1/2)rho^(-8) exp(O(1/rho)))
                              + negligible tight Gaussian tail.

For completeness the required quantitative Gaussian approximation of F is proved next, without an appeal to a CLT at growing variance. Use the full vertex Gaussian coordinates Z_i from (4), orthogonal gauge for the crown. Expand F=sum_i A_i Z_i³+sum_(i≠j)B_ij Z_i² Z_j, with |A_i|≤C n and |B_ij|≤C (there is at most one edge for each vertex pair). Wick expansion separates a linear polynomial sum_i a_i Z_i, with |a_i|≤C/rho for n≥rho^(-3), the single-index Wick cubes, and mixed-index Wick cubes U=sum_(i≠j)B_ij :Z_i² Z_j:. Indeed the linear coefficients are sums of A_i Var Z_i, B_ji Var Z_j, and B_ij Cov(Z_i,Z_j); (4) bounds each. Mixed Wick covariance involves three pairings across factors. For four distinct labels all three covariance factors are O(rho^(-4)/n²); for three distinct labels at most two factors use coincident indices; for two labels at most three. Summing O(n^4), O(n³), O(n²) respective terms gives E U²=O(rho^(-12)/n). Thus F differs in L² by O(rho^(-6)/sqrt n) from

    F0 = n^(-1/2) sum_i [a_i Y_i+b_i :Y_i³:],
    Y_i=sqrt n Z_i, b_i=A_i/n.

Write Sigma=Cov(Y), ||Sigma||=O(1/rho), absolute row sums O(rho^(-4)) by (4), and let H_i=Y_i²-Sigma_ii. Put T=n^(-1/2)sum_i[a_i Y_i+(b_i/3):Y_i³:]. Gaussian integration by parts for linear and third Wick chaos gives, for smooth bounded test functions h,

    E[F0 h(F0)] = E[Gamma h'(F0)],
    Gamma = (grad T)^T Sigma grad F0
          = n^(-1)sum_(i,j) Sigma_ij(a_i+b_i H_i)(a_j+3b_j H_j).

This identity is also obtained from the Gaussian Ornstein–Uhlenbeck generator: it has eigenvalues -1,-3 on the two Wick orders, hence -generator(T)=F0, and integration by parts yields the displayed expression. It is valid for singular Sigma by writing Y as a linear image of a nonsingular standard Gaussian. In particular E Gamma=mu0=E F0². Gaussian Poincaré gives Var(Gamma)≤||Sigma|| E||grad Gamma||². Direct differentiation shows each partial derivative is the sum of

    (2b_k Y_k/n) sum_j Sigma_kj(a_j+3b_j H_j)
    (6b_k Y_k/n) sum_i Sigma_ik(a_i+b_i H_i).

Using ||Y_k||_4=O(rho^(-1/2)), ||H_j||_4=O(rho^(-1)), |a_j|=O(rho^(-1)), |b_j|=O(1), and the absolute row sum estimate, the L² norm of each derivative is O(rho^(-11/2)/n). There are at most 2n derivatives, hence Var(Gamma)=O(rho^(-12)/n). For phi(t)=E exp(itF0), the integration-by-parts identity yields phi'(t)+mu0 t phi(t)=-t E[(Gamma-mu0)exp(itF0)]. Solving on 0≤t≤1 gives |phi(1)-exp(-mu0/2)|≤sqrt(Var Gamma)/2. The same holds at -1 by conjugation. Replacing F0 by F costs at most E|U| and replacing mu0 by mu costs O(rho^(-12)/sqrt n) (use Cauchy–Schwarz with mu=O(1/rho) and the mixed remainder). Therefore

    E exp(-iF) = exp(-mu/2)+O(rho^(-12)/sqrt n).

Combining all errors, the absolute normalized local error is n^(-1/2+o(1)), since rho^(-1)=o(log n), whereas exp(-mu/2+nu)≥exp(-O(1/rho))=n^(-o(1)). The tail estimates from Section 4 are negligible even on this relative scale. We have proved the true central probabilities

    P_G = (1+o(1)) 2(2pi)^(-n/2)(det Q)^(-1/2)
                              exp(-mu_G/2+nu_G),
    P_D = (1+o(1)) (2pi)^(-(2n-1)/2)(det K_D)^(-1/2)
                              exp(-mu_D/2+nu_D).              (6)

For the graph, the two Fourier patches have identical integrals: shifting all angles by pi changes the integer-margin phase by (-1)^(sum d_i)=1 and leaves each uncentered edge factor unchanged. For the digraph there is one quotient patch; Fourier inversion in 2n-1 coordinates is legitimate since deleting one margin loses no constraint (the totals agree identically). This proves the parity/lattice factors, without assuming a priori positive central mass.

## 6. Exact cancellation of corrections to o(1)

The symmetric crown Laplacian is [[S,-W],[-W,S]]. In orthogonal gauge, with left and sign-flipped right coordinates u,v, transform alpha=(u-v)/sqrt 2, beta=(u+v)/sqrt 2. The two Gaussian vectors are independent, alpha has covariance Q^(-1), beta has covariance L^+ and zero coordinate sum. For an unordered pair e={i,j}, i<j, write A_e=alpha_i+alpha_j, B_e=beta_i-beta_j. The two directed arc forms are (A_e+B_e)/sqrt 2 and (A_e-B_e)/sqrt 2. The A forms alone have exactly the graph Gaussian law. Set a_e=Var A_e, b_e=Var B_e, C_ef=Cov(A_e,A_f), J_ef=Cov(B_e,B_f). By (4), a_e,b_e=O(1/(rho n)), |a_e-b_e|=O(rho^(-4)/n²). For overlapping edge pairs C_ef and J_ef have leading coincident-coordinate contributions equal up to sign (if the two edges are identical both have leading sum 1/s_i+1/s_j), so |J_ef²-C_ef²|=O(rho^(-5)/n³). For disjoint pairs both covariances are O(rho^(-4)/n²). These estimates follow also when the error term is comparable to the leading term, using the uniform O(1/(rho n)) covariance bound.

Put c_e=kappa3_e, k_e=kappa4_e. Graph F_G=sum c_e A_e³/6, H_G=sum k_e A_e^4/24. Directed binomial expansion gives

    F_D = (1/(6sqrt 2)) sum_e c_e (A_e³+3 A_e B_e²),
    H_D = (1/48) sum_e k_e (A_e^4+6 A_e² B_e²+B_e^4).

Thus nu_G=(1/8)sum k_e a_e², nu_D=(1/16)sum k_e(a_e+b_e)², so nu_D-2nu_G=O(rho^(-5)/n)=o(1).

For cubic variances, split into linear and homogeneous Wick cubic parts. The graph linear part is (1/2)sum c_e a_e A_e; directed linear part is (1/(2sqrt 2))sum c_e(a_e+b_e)A_e. Their variances differ from the required factor two by

    sum_(e,f) c_e c_f C_ef [
        (a_e+b_e)(a_f+b_f)/8 - a_e a_f/2].

The bracket is O(rho^(-5)/n³), while sum |C_ef|=O(rho^(-4)n²) by counting overlapping/disjoint pairs. This is O(rho^(-9)/n)=o(1).

The graph third-order part is sum c_e :A_e³:/6; directed one is sum c_e(:A_e³:+3 A_e:B_e²:)/(6sqrt 2). The two types of directed terms are orthogonal by independence of alpha,beta and E :B²:=0. Wick covariance gives 6 C_ef³ for the pure cubes and 2 C_ef J_ef² for the mixed terms. The directed third-order variance minus twice the graph third-order variance is exactly

    (1/4) sum_(e,f) c_e c_f C_ef (J_ef²-C_ef²).

For overlapping pairs use O(n³) times O(rho^(-6)/n^4); for disjoint pairs O(n^4) times O(rho^(-12)/n^6). Both tend to zero. The linear and third-order parts are orthogonal, proving mu_D-2mu_G=o(1). Hence the entire Edgeworth correction in P_D/P_G² is exp(o(1)), even when the individual corrections diverge with n.

## 7. Finish, scope and source

The full crown Laplacian eigenvalues are the union of Q and L. The nonzero eigenvalue product is det(Q)*n*tau, so its grounded cofactor det K_D is det(Q)*tau/2 (divide by 2n). Substitute this and the correction cancellation in (6); the ratio of Gaussian prefactors is (sqrt(pi)/2)sqrt(det(Q)/tau), proving (2). At beta parameters, any degree-d graph has individual probability prod_(i<j)(1-p_ij) prod_i x_i^(d_i), and any equal-margin digraph has the square of that probability. Thus the probability ratio equals the counting ratio, as claimed. The previous spectral theorem gives the stated sharp upper constant; for uniform weights all nonleading normalized adjacency eigenvalues equal -1/(n-1), so det(Q)/tau=4V((n-2)/n)^(n-1), yielding equality asymptotically. This is a genuine analytic extension, not a finite computation or a formal invocation of BH on structural zeros.

Source: Mehrdad arXiv:2611.02191v1, [Theorem 8.1 and Remark 8.2](https://arxiv.cnoctave.top/pdf/2611.02191); Theorem 8.1 uses only the graph BH asymptotic and proves the much weaker exponential-loss inequality in the dense tame regime. Barvinok–Hartigan, *The number of graphs and a random graph with a given degree sequence*, Random Structures & Algorithms 42 (2013), 301–348, Theorem 1.4, https://dept.math.lsa.umich.edu/~barvinok/degree.pdf, gives the fixed-tame undirected Edgeworth approximation; we independently prove both required central-mass estimates and their cancellation. Geometric BL is the standard rank-one identity-decomposition form. The source PDF and BH screenshot calls returned cache misses, but indexed original theorem text was accessible. Dated scoped search 2026-11-30 found these prior asymptotic results but not the arbitrary symmetric-probability directed/undirected correction cancellation or the stated slowly vanishing-tameness theorem. Comprehensive novelty and independent review remain pending; no full unrestricted conjecture or verified-count increment.
