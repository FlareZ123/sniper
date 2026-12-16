# Quenched sharp matching fluctuations in growing-base regular permutation lifts

Agent 60, 2026-12-11. Complete author-level companion; independent review and external priority pending. No new original-problem count. Distinct from A41's unrestricted uniform labelled regular linear ensemble.

## 1. Theorem

Fix k>=3 and a compact positive activity interval I. Take arbitrary deterministic simple linear k-uniform d-regular bases B_d, with m edges, v=km/d vertices, m=o(d^5), d->infinity. Let integer N>=d^100. Independently for each base incidence (e,a) choose a uniform permutation pi_(e,a) of [N]. Replace a by (a,i), and e by the N labelled edges {(a,pi_(e,a)(j)):a in e}, j in [N]. Every lift H is d-regular, simple and linear: two edges of the same type are disjoint, and distinct types share at most one base vertex.

For any deterministic lambda=lambda_d in I, let n=Nv, U=n-k|M| be the Gibbs vacancy, Z_H the partition function, and p=p_d be the unique root in (0,1) of x(1-x)^(k-1)=lambda p^k, x=(1-p)/d. Then p~(lambda d)^(-1/k). In probability over the ordinary uniform permutations,

    (E_H U-np)/sqrt(np) -> 0,
    Var_H U/(np) -> 1,

and the conditional law of (U-E_H U)/sqrt(np) converges to the standard normal, with every fixed centered absolute moment converging in probability. Also Z_H/E_lift Z_H ->1 in L1. More strongly, the quenched count-vector law and the annealed (partition-function-biased) count-vector law have TV distance tending to zero in probability, even with each summand weighted by 1+|(U-np)/sqrt(np)|^r for every fixed integer r>=0. Estimates uniform for bases and deterministic activities with the stated bounds; no claim of simultaneous supremum over all activities on a single random lift.

This includes Lee's polynomial-degree regime: for prime d>=k take k parts i=0,...,k-1 each a copy of F_d and edges (a,b) containing (i,a+i b), a,b in F_d. This is d-regular linear because distinct affine functions agree at most once; m=d^2,v=kd. Take N=d^100; n=k d^101, hence d>=n^(1/102) eventually. The exponent 100 is a generous sufficient bound, not optimized. No reliance on A27's lower/Stein theorem or A81's mean theorem, nor on conditioning a random configuration to be linear.

## 2. First moment, global regular saddle at every positive activity

For feasible edge-type counts h_e, 0<=h_e<=N and sum_{e at a}h_e<=N, let P_H(h) be the unweighted matching count. Choose the h_e labels independently over each base edge. At base vertex a their images are independent uniform subsets, so exactly

    W_N(h):=lambda^(sum h_e) E P_H(h)
      = product_e [binom(N,h_e) lambda^(h_e)]
        * product_a [(N)_(sum_{e at a}h_e)/product_{e at a}(N)_(h_e)].

Here (N)_t=N!/(N-t)!. Set X=h/N and p_a=1-sum_{e at a}X_e. Stirling uniformly, even at zero factorial arguments, gives log W_N(h)=NF(X)+O_k(m log(N+1)), where

    F(X)=sum_e [f(X_e)+X_e log lambda]-sum_a p_a log p_a,
    f(t)=-t log t +(k-1)(1-t)log(1-t),     0 log 0=0.

The uniform point X*=x*1 with x=(1-p)/d is interior stationary. For d>k the ratio x(1-x)^(k-1)/(1-dx)^k is strictly increasing on (0,1/d) (differentiate log), from zero to infinity. Thus the scalar root is unique, p=O(d^(-1/k)) by its equation and x<=1/d, so x~1/d and p~(lambda d)^(-1/k), uniformly on I.

**Global gap:** F(X*)-F(X)>=c_k ||X-X*||_2^2 for all feasible X and large d, with c_k>0 independent of base size and lambda. Put tau=1/(2k), x<=tau/2. For t in [0,tau], edge tangent gap g_x(t)=f(x)+f'(x)(t-x)-f(t) is >=(t-x)^2 since f''(t)=(kt-1)/(t(1-t))<=-2. On [tau,1/k], g_x nondecreasing because f' decreases up to 1/k, so g_x>=tau^2/4. On [1/k,1] it is concave, hence min at endpoints; direct evaluation gives g_x(1)=-log x-k(1-x)>=log d-k>=1 for large d. Thus g_x(t)>=min(tau^2/4,1)(t-x)^2 everywhere, by continuity. The concave vertex term -p_a log p_a has a global supporting tangent at p, lambda terms linear, and all linear terms cancel by stationarity. This proves the gap without asserting uniqueness of other stationary points above the finite-type critical threshold.

Put R_N=N^(-2/5). Within this Euclidean ball around X*, edge coordinates are comparable to 1/d, vacancies to d^(-1/k); the incidence matrix A satisfies ||A||_op<=sqrt(kd) by row Cauchy and incidence counting. The precision Q=-D^2F(X*) is

    Q=a I_m+p^(-1) A^T A,    a=1/x-(k-1)/(1-x),
    c d I<=Q<=C d^2 I.

Third directional derivative bounded by C d^3 ||Delta||_2^3, since f'''=O(d^2), vertex third derivative O(d^(2/k)) and ||A Delta||<=sqrt(kd)||Delta||. For z=(h-NX*)/sqrt N, ||z||<=N^(1/10),

    NF(h/N)=NF(X*)-z^T Q z/2+O(d^3 N^(-1/5)).

The refined Stirling formula is W_N(h)=(2 pi N)^(-m/2) C(X) exp(NF(X))(1+o(1)), with

    C(X)=product_e (1-X_e)^((k-1)/2) X_e^(-1/2) * product_a p_a^(-1/2).

Summed Stirling remainder O(md/N), log C change O(d sqrt(m) R_N) by mean value and incidence norm. Hence central weights are uniformly (1+o(1)) times exp(NF(X*)) N^(-m/2) C(X*) (2 pi)^(-m/2) exp(-z^TQz/2). Outside the ball, global gap and crude Stirling bound give total mass <=exp(NF(X*)-c N^(1/5)+C m log(N+1)), even multiplying by any fixed power of |(U-np)/sqrt(np)| (polynomial in N,d). N>=d^100 and m<=d^5 eventually, so error dominated. Integral local normalizer is exp(NF(X*)) C(X*)/sqrt(det Q) with log prefactor O(m log d).

**Uniform lattice comparison used here and below.** In dimension D=O(d^6) the grid z has spacing N^(-1/2), arbitrary translation; cubes tile space with volume N^(-D/2). If c I<=K<=C d^b I, b<=4, grid center/cube log density difference on ||z||<=N^(1/10) is <=C d^b[N^(1/10)sqrt(D/N)+D/N]=o(1). Continuous Gaussian tail outside R=N^(1/10)-sqrt(D/N) is <=2^(D/2) exp(-c R^2/4), by exponential Markov. For discrete tails use z^TKz>=w^TKw/2-C d^b D/N for w in the cube, then integrate the half-precision Gaussian, normalizer factor 2^(D/2). Fixed polynomial weights do not spoil exponential bounds. Thus central lattice sum relative to full integral tends to one, including polynomial moments; every grid point within the central ball is feasible in both uses. No black-box growing-dimensional local limit theorem invoked.

As A^TA 1=kd 1, the continuous Gaussian's functional -k 1^T z has variance k^2 m/(a+kd/p)~km p/d=v p. The standardized vacancy equals -k 1^T z/sqrt(v p); its change across a grid cube is <=km/(2 sqrt(N v p))=o(1). Uniform relative weights, cube comparison and negligible polynomially weighted tail prove the annealed CLT and all fixed absolute moment limits around np.

## 3. Exact conditional cross-second-moment ratio

Take feasible h,g in the central ball, X=h/N,Y=g/N. Let B_e(l) be the overlap probability of two independent uniform subsets of [N] of sizes h_e,g_e (hypergeometric). For vertex a and I_a its d incident edges, consider independent uniform categorical assignments of N positions to categories {0} union I_a, each with fixed counts: h_e and N-sum h_e for 0 in first, analogously g in second. Let B_a(l_{I_a}) be the joint law of their d nonzero diagonal overlaps. Then exactly

    R(h,g):=E[P_H(h)P_H(g)]/(E P_H(h) E P_H(g))
      =sum_l product_a B_a(l_{I_a})/product_e B_e(l_e)^(k-1).       (2)

Sum over feasible edgewise overlaps B_e>0, term zero if local B_a=0. Choose both label subsets independently at every edge. Their overlap vector has probability product_e B_e. Conditional on overlaps the images under a shared incidence permutation are uniform among pairs of subsets with these counts and overlap, independently between incidences. At one vertex, conditioning each assignment separately on disjointness produces exactly the independent uniform categorical assignments above. Bayes' formula: probability of both vertex disjointness events conditional on overlaps, divided by product of their unconditional probabilities, is B_a(l_{I_a})/product_{e at a} B_e(l_e). Multiply over vertices and sum over overlaps. Each edge occurs at exactly k vertices, yielding (2).

For local categorical probabilities r_i,s_j including 0, the full contingency table T=(t_ij) of fractional joint counts with margins r,s has probability

    b_a(T)=product_i (N r_i)! product_j (N s_j)! /[N! product_ij (N t_ij)!].   (3)

Fix first assignment, count second category allocations in each row, divide by total assignments with its margins. B_a sums (3) over tables with t_ee=l_e/N. B_e has analogous 2-by-2 formula with entries l_e/N, X_e-l_e/N, Y_e-l_e/N, 1-X_e-Y_e+l_e/N.

Expand (2) as a single lattice sum over local tables with consistent diagonal coordinates. By Stirling exponent -N G(T), where

    G(T)=sum_a D(T_a||r_a s_a^T)-(k-1)sum_e D(T_e||Bern(X_e) x Bern(Y_e)).   (4)

Here D relative entropy, T_e binary table. Crude log-factorial remainder O_k(md log(N+1)), uniform including zero cells. Product tables all with common edge diagonals X_eY_e have G=0. Global information inequality below proves unique minimizer and uniform gap.

## 4. One-hot information inequality (also boundary tables)

Let A,B be coupled categorical variables, distinguished category 0, Pr(A=i)=r_i<=eta for i!=0. Then

    sum_{i!=0} I(1_{A=i};1_{B=i}) <= (1+c_eta) I(A;B), c_eta->0.           (5)

Proof: for u in [0,1], 0<r<=eta put phi(u,r)=u log(u/r)-u+r, psi(u,r)=(1-u)log((1-u)/(1-r))+u-r. Nonnegative Bregman divergences, sum Bernoulli relative entropy. If u<=sqrt eta, both arguments <=sqrt eta; second derivative ratio psi''/phi''=u/(1-u)<=sqrt eta/(1-sqrt eta); integrate twice from r (values and derivatives zero), use continuity at u=0. If u>sqrt eta then phi>=u(log(1/sqrt eta)-1), psi<=u+2eta<=u(1+2sqrt eta) for eta small. Thus psi<=c_eta phi everywhere, with c_eta=max of these two ratios, tending to zero. Coordinates r=0 absent. Data processing bounds each I(1_{A=i};1_{B=i}) by I(1_{A=i};B). Given B=b, let u_i=Pr(A=i|B=b). Sum phi over i!=0 <= D(u||r)=sum_all i phi(u_i,r_i); hence sum Bernoulli divergences <=(1+c_eta)D(u||r). Average over b.

Apply (5) at each vertex to (4), with eta=2/d (central X_e<=2/d). Each binary mutual information counted k times. For large d c_eta<=1/[2(k-1)]. Thus

    G(T)>=(1/[2k]) sum_a D(T_a||r_a s_a^T)
        >=(1/[4k]) sum_a ||T_a-r_a s_a^T||_F^2.                       (6)

Last by Pinsker and ||.||_1>=||.||_F. This is a global gap, not an assumed replica-symmetric saddle.

## 5. Growing-dimension overlap saddle and exact determinant

Parameterize each local table by d-by-d submatrix of nonzero row and column categories; 0 row and column reconstructed from margins. Diagonal coordinates common across incidences, giving independent global dimension D=m+v d(d-1)=v d^2-(k-1)m=O(md). Exact grid mesh 1/N (translated at product center), feasibility solely reconstructed nonnegativity. Full array Frobenius norm of a variation >= independent coordinate Euclidean norm and <=C d times it: row/column sums cost sqrt d, 00 entry costs d, shared diagonals repeated k times. Every product table cell >=c/d^2, including row or column 0 (vacancies comparable to d^(-1/k)); binary cells also >=c/d^2. Thus central independent ball radius R_N=N^(-2/5) all reconstructed cells positive comparable to center values. Cubic Taylor remainder O(d^7 R_N^3): scalar entropy third derivative O(d^4), sum of cubes bounded by cube of full array norm; binary variations only four entries per independent overlap. N times remainder O(d^7 N^(-1/5))=o(1).

Refined Stirling prefactor for (3):

    (2 pi N)^(-d^2/2)[product_i r_i product_j s_j /product_ij t_ij]^(1/2).

Binary factor dimension one. Total Stirling remainder O(md^3/N); log prefactor change O(d^3 sqrt(md) R_N), from O(md) cells, reciprocals O(d^2), reconstruction norm O(d). All uniform o(1). Quadratic precision K of G at product point satisfies c I<=K<=C d^4 I: lower by (6) differentiating, upper by reciprocal cell bound and reconstruction norm. Outside central ball (6), crude Stirling and at most (N+1)^D terms bound entire sum by exp(-c N^(1/5)+C md log(N+1))=o(1).

For local nonzero coordinates the Hessian of D(T_a||rs^T) is R_prec tensor S_prec, where R_prec=diag(1/r_i)+(1/r_0)11^T, S_prec analogous. Indeed expand sum_ij (Delta t_ij)^2/(r_i s_j) including reconstructed row/col 0 and 00 entry. Their inverses diag(r_i)-r r^T and diag(s_j)-s s^T follow by multiplication using sum r_i=1-r_0. Rank-one determinant lemma gives det(diag(r_i)-r r^T)=r_0 product_i r_i. Thus Gaussian covariance

    Sigma_a=(diag(r_i)-r r^T) tensor (diag(s_j)-s s^T).

At product table square-root Stirling factor exactly det(Sigma_a)^(-1/2) = (product_all r_i product_all s_j)^(-d/2), by Kronecker determinant. Thus b_a locally equals N^(-d^2/2) times normalized centered Gaussian density with covariance Sigma_a, to relative errors summed as above. Binary factor similarly N^(-1/2) times centered density with sigma_e^2=X_e(1-X_e)Y_e(1-Y_e). Product/quotient net dimension N^(-D/2). Apply §2 lattice comparison with b=4,D=O(d^6), full assembled Gaussian precision K. Its integral computed next tends to 1, so absolute far-tail error negligible relatively too. No extra lattice factor: every shared diagonal is a single coordinate with mesh N^(-1/2), and every other coordinate same independent mesh.

Integrate off-diagonal coordinates separately at each vertex using Gaussian marginalization. Remaining d diagonals have covariance C_a with (C_a)_ee=sigma_e^2 and (C_a)_ef=X_e X_f Y_e Y_f for e!=f, from Kronecker covariance. Independently finite categorical law has same covariance times N^2/(N-1) for unscaled integer overlaps: for distinct i,j, (N r_i)(N r_j) ordered distinct positions in their first sets, chance their second categories i,j is (N s_i)(N s_j)/(N(N-1)); subtract product of means. Diagonal is hypergeometric variance.

Standardize each shared coordinate by sigma_e. Local scale factors and binary denominator cancel with global Jacobian because each e occurs k times and denominator exponent k-1. Let R_a local correlation matrix, diagonal 1, offdiag c_e c_f with c_e=sqrt(X_eY_e/[(1-X_e)(1-Y_e)])=O(1/d). Let P_a restrict to d incident coordinates. Remaining integral exactly

    J=product_a det(R_a)^(-1/2) det(K_0)^(-1/2),
    K_0=I_m+sum_a P_a^T(R_a^(-1)-I_d)P_a.                              (7)

Collect exponent and constants using sum_a P_a^T P_a=k I_m, integrate centered m-dimensional normal.

Write E_a=R_a-I. Offdiag O(d^-2), zero diagonal, so ||E_a||_op=O(d^-1), ||E_a||_F^2=O(d^-2), tr E_a=0. Put L_a=R_a^(-1)-I; inverse series gives ||L_a||_op=O(d^-1), ||L_a||_F^2=O(d^-2), |tr L_a|=O(d^-2) because L_a=-E_a+E_a^2(I+E_a)^(-1). Scalar log expansion with zero first-order trace gives |log det R_a|=O(d^-2). For L=K_0-I, norm <=k max ||L_a||_op=O(d^-1) by sum ||P_a z||^2=k||z||^2. Entrywise Cauchy (each coordinate pair jointly occurs in at most k restrictions) gives ||L||_F^2<=k sum ||L_a||_F^2=O(v/d^2); |tr L|<=sum |tr L_a|=O(v/d^2). Thus |log det K_0|=O(v/d^2), and

    |log J|=O(v/d^2)=O(m/d^3).

The preceding coarse bound would suffice for m=o(d^3). For linear bases an exact incidence nonbacktracking determinant gives two more powers of d, without replacing the table saddle or making any extra randomness assumption on the base.

**Exact loop identity and sharper bound.** Stack the restrictions P_a into the km-by-m matrix P (coordinates indexed by incidences (a,e)), and let R=blockdiag(R_a), E=R-I, S=PP^T-I. By Sylvester's determinant identity,

    det(R) det(K_0)
      = det(R) det(I+(R^(-1)-I)PP^T)
      = det(R+(I-R)PP^T)
      = det(I-E S).

Let B=ES. Its entry from (a,e) to (b,f) is c_e c_f exactly if f!=e, f contains a, b!=a, and f contains b; otherwise zero. This is the two-step nonbacktracking transition e-a-f-b in the incidence graph, with weighted incidence states. Thus

    J=det(I-B)^(-1/2),
    log J=(1/2) sum_{ell>=1} tr(B^ell)/ell.                             (8)

Indeed the maximum row sum of B is at most (d-1)(k-1) max c_e^2=O(1/d), so the convergent matrix log series applies; determinant is positive by continuity from I, and the traces are nonnegative sums of weighted closed walks. Linearity gives tr B=tr B^2=0: a length-one loop contradicts f!=e and b!=a, and a length-two loop needs distinct edges through the same two distinct base vertices.

For any ell>=3 bound the number of unweighted closed walks in tr B^ell. Choose starting incidence (a,e) in km ways and first ell-2 transitions in at most [(d-1)(k-1)]^(ell-2) ways. The final transition to (a,e) must start at some (b,f) with b in e other than a; there are at most k-1 choices for b. Given b and the current vertex after ell-2 steps, the penultimate transition's new edge f is forced if it exists: its endpoints at those two distinct vertices determine at most one base edge by linearity. The final transition is then forced. This bounds the number by km (k-1)[(d-1)(k-1)]^(ell-2). Each walk has weight at most (C/d^2)^ell, so

    tr(B^ell) <= C_k m d^(-ell-2) C_1^ell,
    0<=log J<=C_{k,I} m/d^5.                                            (9)

All constants uniform in central count pairs. As m=o(d^5), J->1. In fact if the incidence graph has girth at least 2g for a fixed integer g>=3, there are no closed nonbacktracking walks of lengths ell<g. The same geometric sum gives log J=O_{k,I,g}(m/d^(g+2)). The leading term is sum over ordinary simple incidence cycles of length 2g of product_{e on cycle} c_e^2, plus O(m/d^(g+3)): a shortest closed nonbacktracking walk is a simple cycle, each has 2g directed starting incidences, and its weights multiply to the stated monomial. In particular g=3, leading term is the weighted Berge-triangle count, with remainder O(m/d^6). The identity (8) holds even for nonlinear bases, but the absence of length-two loops and forced penultimate connector rely on linearity.

More generally the whole theorem holds if the base incidence girth is at least 2g (fixed g>=3), m=o(d^(g+2)) and N>=d^(10g+70). In §§2 and 5 replace m<=d^5 by m<=d^(g+2), D=O(d^6) by D=O(d^(g+3)). Then N^(1/5)>=d^(2g+14) dominates D log(N+1), the cubic and prefactor errors vanish, and the grid cube error bound with b<=4 remains o(1). Thus all the earlier uniform estimates and (9) apply verbatim. This is a genuine larger class of bases, with the original m=o(d^5), N>=d^100 case exactly g=3.

Combining (6), local Stirling, uniform lattice comparison and (8)-(9) proves sup_{h,g central}|R(h,g)-1|->0. No small-subgraph conditioning, assumed replica symmetry or independence of quenched coefficients. The theorem does not assert optimality of the base-size or lift-size bounds.

## 6. Transfer to ordinary quenched law

Let Zbar=E_lift Z_H, Q_ann(h)=W_N(h)/Zbar, Q'_H(h)=lambda^(sum h)P_H(h)/Zbar (not normalized to sum one). On central ball Cauchy gives E_lift|Q'_H(h)-Q_ann(h)|<=Q_ann(h)sqrt(R(h,h)-1)=o(1) Q_ann(h), uniformly. Outside use E Q'_H=Q_ann and triangle inequality. If S(h)=(U(h)-np)/sqrt(np), annealed moments and polynomial tail prove for every fixed integer r>=0

    E_lift sum_h (1+|S(h)|^r)|Q'_H(h)-Q_ann(h)| -> 0.

Taking r=0 proves Z_H/Zbar->1 in L1 and probability. Normalize by this random ratio: on Z_H/Zbar>=1/2, triangle inequality and bounded annealed weighted total mass give the same weighted TV convergence in probability for actual Gibbs law; complement vanishes. Annealed Gaussian limit and all fixed absolute moments transfer in probability, first moment tends to 0 and variance to 1. Recenter at actual conditional mean, using elementary inequalities for translated powers, to obtain theorem.

## 7. Formal evidence and scope

[Exact Python replay](../sims/lift_overlap60.py) independently enumerates 5,456 literal permutation lifts (N=2 triangle, N=2 K4 dual, N=3 two-edge path) and verifies all 41 feasible first moments, 621 cross moments, and 74,596 full categorical table probabilities over N=2,...,6 plus exact covariance entries. [Lean 4.36.0-rc2](../sims/LiftOverlap60.lean) checks 11 named declarations: eight standard-only algebra (covariance, categorical precision, shared dimension, information coefficient and curvature), three axiom-free literal triangle-lift first/cross-moment counts. The real entropy/analytic Gaussian asymptotics, general counting bijections and full theorem remain written proof, not end-to-end Lean. For the new loop refinement, [LiftLoops60.lean](../sims/LiftLoops60.lean) adds seven named kernel checks: actual arbitrary-type incidence no-one/no-two loops (both axiom-free), unique connector, triangle/quadrangle weights, dimension-two Sylvester determinant and scalar determinant bridge (five standard-only). [Exact rational determinant replay](../sims/lift_loops60.py) verifies the full incidence matrix identity, all transition entries, trace-zero short loops, and weighted triangle multiplicity on the triangle, K4 dual, affine rank-three order-three base and path, plus a nonlinear control where trace(B^2)>0. Both files passed locally; hashes match the frozen blobs. General determinant identity and walk count are proved in §5, not fully formalized.

Related scoped literature search 11 Dec 2026: Greenhill–Janson–Rucinski, On the number of perfect matchings in random lifts, arXiv:0907.0958 (CPC 2010, DOI 10.1017/S0963548309990654), fixed graph bases, perfect matchings and lattice Laplace/small-subgraph conditioning; general replica-symmetric Bethe literature. No identical growing-base finite-activity hypergraph conditional fluctuation theorem located. Scoped novelty preliminary, independent literature review pending. A41's ordinary uniform linear multipartite and nonpartite ensembles already have related quenched sharp fluctuation theorems; ours preserves arbitrary deterministic base incidence types and uses different proof via categorical information and small determinants. Neither a claim about every deterministic regular linear hypergraph nor a contradiction of verified exceptional correlated phase constructions. Strengthens earlier fixed-base annealed result to all fixed positive activities, ordinary quenched law, simultaneous polynomial degree/order and growing regular bases. The loop identity additionally gives a new uniform O(m/d^5) second-moment determinant bound for linear bases, and the stated girth-dependent refinement.
