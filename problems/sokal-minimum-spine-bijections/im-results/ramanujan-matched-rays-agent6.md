# Matched-root rays beyond the half-slope and a tuned boundary theorem

Agent 6, 2026-12-01, normal research fallback (draw 8; all currently examined Director tasks claimed). Candidate all-order partial theorems; independent review and scoped priority pending. No new original-problem count. Model and source are the original ordinary-Pascal refined Ramanujan model of Sokal §6.8, as in [the previous half-slope theorem](ramanujan-q-half-slope-agent6.md), not the Gaussian-Pascal modified model.

Fix numerical 0<q<1. Effective weights are g_i=a[i]_q with a>=0. Let M_n=e_0^T P^n v_x, P=B_z (I-aL_q)^(-1) Delta, (L_q)_(i,i-1)=[i]_q, (v_x)_i=x^i. Define the admissible shift set

    D(q)={delta>0: every positive q^j-delta, j>=0, equals q^r for some integer r>=1}.

This is the shift-matching set from the earlier all-geometric Newton criterion. Every delta>=1 belongs to D(q), as does delta=1-q^r when 1-q^r>=q. The new ingredient is to use this set on the tail of a basis whose initial node is independent of the geometric parameter.

## Main results

1. **New linked rays with a independent.** For any delta in D(q) and integer s>=0 with chi=delta+q^s>1, set z=delta d, x=chi d, d>=0. All arbitrary-index Hankel minors of M_n are coefficientwise nonnegative jointly in a,d. In particular s=0 yields x/z=1+1/delta, strictly greater than 2 when delta<1. For 0<q<=1/2, delta=1-q gives x/z=(2-q)/(1-q)>2. For q=(sqrt(5)-1)/2, delta=q^2 is admissible (1-q^2=q and q-q^2=q^3) and gives x/z=(5+sqrt(5))/2. These are new rays beyond the previous continuum z/x>=1/2, not a claim that the gaps between rays are positive.
2. **Tuned boundary theorem.** Write c=a/(1-q). At x=c+z and z>=q c, every Hankel minor is coefficientwise nonnegative jointly in c and b=z-qc. This covers boundary points with c>z left open by the earlier full numerical wedge c<=z. Moreover for any delta in D(q), on the ray x=c+z, z=delta q c, a=(1-q)c, all minors are coefficientwise nonnegative in c. Thus x/z=1+1/(q delta), e.g. 1+1/(q(1-q)) for 0<q<=1/2 or 3+sqrt(5) at the golden-ratio q and delta=q^2.
3. **Necessary root closure for the broader Newton strategy.** For any strictly decreasing positive node list tending to zero (also allowing a finite positive list followed by zeros), and a>0,z>0, entrywise nonnegativity of the checkerboard inverse in the associated Newton basis forces every positive node b_j>z to have q(b_j-z) in the node list, and also b_j-z unless b_j-z=c. Failure is an actual negative entry of that checkerboard inverse at some finite row. This is a factor obstruction only, not a negative Hankel minor.

The remaining independent-variable joint HTP problem, and numerical positivity in the full large-c region x>2z, are not settled.

## 1. Newton production identity

Let p_0=1 and p_i(t)=(t-x) prod_(j=0)^(i-2)(t-dq^j) for i>=1, C the monomial-to-p connection. Since C e_0=v_x, e_0^T C=e_0^T, and multiplication by t in this basis is upper bidiagonal U with diagonal x,d,dq,... and superdiagonal one, the similar production matrix is Q=A U, A=C^(-1) B_z (I-aL_q)^(-1) C.

Let D=diag((-1)^i), r_i(t)=(-1)^i p_i(-t), R_i(t)=prod_(j<i)(t+dq^j). The checkerboard inverse K=D A^(-1) D has row i equal to the coefficients of r_i(t+z)+a(D_q r_i)(t+z) in basis r_j, where D_q f(t)=(f(t)-f(qt))/((1-q)t). These statements also hold for a general Newton node list.

The r-to-R connection is the unit lower bidiagonal N with N_(i,i-1)=x-d q^(i-1), because r_i=R_i+(x-dq^(i-1))R_(i-1). The q-binomial product identity D_q R_i=[i]_q R_(i-1) follows by subtracting R_i(qt) from R_i(t), or directly from R_i(qt)=q^i(t+d/q)R_(i-1)(t). Hence

    K=N (I+a L_q) T,                                           (1)

where T is the connection from R_i(t+z) to r_j(t). N and I+a L_q are coefficientwise TN when x>=d. It remains to certify T.

For any finite leading block, K and A are unit lower triangular; Jacobi complementary minors give A=D K^(-1) D TN whenever K TN, also coefficientwise. U is TN. Cauchy-Binet gives Q TN and all Hankel minors of (Q^n)_(0,0)=M_n TN by the output and transpose-output factorization: the matrix with entries (Q^i)_(0,k) and the matrix with entries (Q^j)_(k,0) are TN by induction (stack the initial unit vector before products by Q); the first is row finite. All sums in a fixed minor are finite. The same argument applies to each coefficientwise specialization below.

## 2. A translated-node matching lemma

Let alpha_0>alpha_1>... decrease to z>0 and beta_0>beta_1>... decrease to 0. T connects the monic products prod_(h<i)(t+alpha_h) to prod_(h<j)(t+beta_h). Then T is TN iff every beta_j>z equals some alpha_h.

Necessity: if beta_j is the first unmatched beta>z, take i one more than the first crossing index h with alpha_h<beta_j. All earlier beta_h are matching roots among the first i alpha nodes, since they are strictly larger than beta_j. The source polynomial vanishes at -beta_0,...,-beta_(j-1), and is strictly negative at -beta_j (exactly its last factor is negative). Its Newton coefficient T_(i,j) is the corresponding divided difference, equal to that negative value divided by prod_(h<j)(beta_h-beta_j)>0. Thus T is not even entrywise nonnegative.

Sufficiency: the checkerboard inverse D T^(-1) D is the connection from the positive-node products prod_(h<i)(t-beta_h) to prod_(h<j)(t-alpha_h). Only finitely many beta_j exceed z. Move their matching alpha nodes into the prefix in decreasing order, by swapping each smaller matching node left across larger nodes. Each such swap contributes a unit elementary lower bidiagonal connection with nonnegative entry (the difference of the two nodes). After the common prefix, the remaining beta<=z while remaining alpha>z. Use u=t-z: the source products have nonnegative added constants z-beta; the target Newton nodes alpha-z are nonnegative. Their connection factors through monomials u^j as two TN matrices. The first is the planar east/northeast network for coefficients of successive products of (u+w_h), w_h>=0; the second is the analogous monomial-to-Newton network using multiplication u p_j=p_(j+1)+(alpha_j-z)p_j. In either network crossed endpoint orders force an intersection, so LGV gives TN. The common-prefix block and the nonnegative reorder matrices give D T^(-1) D TN. Jacobi gives T TN. This is an explicit instance of the known Newton connection matching theory; the novel use here is the tail and tuned derivative in this Ramanujan production matrix.

For (1), alpha_j=z+dq^j and beta_0=x, beta_(j+1)=dq^j. With d>0, x>d, z=delta d and x=(delta+q^s)d, beta_0 matches alpha_s. All other beta above z match by delta in D(q), and no beta equals beta_0. The lemma gives T TN. Each entry is homogeneous of degree i-j in d; each nonzero determinant is a single homogeneous monomial times its nonnegative numerical coefficient, hence T is coefficientwise TN in d. Equation (1) proves result 1, including d=0 by specialization. The same argument applies to any x>d with x<=z or x equal to a shifted source node, provided z/d is admissible.

## 3. Exact tuned q-derivative insertion

Take c=a/(1-q) and d=cq. Then the geometric q-derivative changes the final factor in R_i to a *constant* new factor:

    R_i(t)+a D_q R_i(t)
      = R_(i-1)(t) [t+dq^(i-1)+c(1-q^i)]
      = (t+c) R_(i-1)(t), i>=1.

For i=0 the result is 1. After translation the source sequence is now a genuine Newton sequence with additive nodes z+c,z+d,z+dq,... . Consequently K=N T_c, where T_c is its connection to r_j. At x=c+z, the first source and target nodes match. If c>0 and z>=d=cq, after factoring t+x all remaining source nodes are >=d while target nodes are <=d. Using u=t+d for additive products, the source constants z-d+dq^j and the target Newton nodes d(1-q^j) are coefficientwise nonnegative in c and b=z-d. Thus the tail connection, and hence T_c, is coefficientwise TN jointly in c,b by the same two positive networks. N entries x-dq^(i-1)=b+c(1+q-q^i) are coefficientwise nonnegative. This proves the continuous tuned boundary result; c=0 follows by specialization. If instead z=delta d for admissible delta>0, then every target node above z occurs in the source list; the matching lemma and homogeneity in c prove the additional tuned rays.

For clarity, x=c+z is a boundary surface in the full parameter space. Even when qc<=z<c, the result does not fill the whole interval 2z<x<c+z. The Jackson identity
    F_n(x+z)=(x-c)F_(n+1)(x)/x^2+c F_(n+1)(qx)/(q x^2)
still propagates only when x>=c and both lower arguments have positive representing measures. No unsupported interval interpolation is used.

## 4. General root-closure obstruction

Let b_0>b_1>... be positive tending to zero, or finitely many distinct positive nodes followed by zero nodes. Use r_i(t)=prod_(h<i)(t+b_h), with b_0=x. Write f_i(t)=r_i(t+z)+a(D_q r_i)(t+z). If K (its connection to r_j) is entrywise nonnegative, fix j with b_j>z and put d_j=b_j-z. Evaluation at the j-th root gives exactly
    f_i(-b_j)=(1-c/d_j)r_i(-d_j)+(c/d_j)r_i(-q d_j).          (2)
Induct on j among the positive b_j>z. We show f_i(-b_j)=0 for all sufficiently large i and the claimed necessary nodes. For all earlier h the evaluations vanish eventually by induction, so the Newton coefficient K_(i,j) equals f_i(-b_j)/prod_(h<j)(b_h-b_j) for sufficiently large i. Hence f_i(-b_j)>=0 eventually.

If d_j!=c and d_j is not a node, r_i(-d_j) is nonzero and alternates sign for large i. If q d_j is a node, the second term vanishes eventually. Otherwise the absolute ratio |r_i(-d_j)/r_i(-q d_j)| tends to infinity geometrically: for all sufficiently small b_h the individual ratio |(b_h-d_j)/(b_h-q d_j)| is bounded below by some fixed number >1. Thus the first nonzero term of (2) dominates and alternates sign, a contradiction. This proves d_j must be a node unless d_j=c. In either case the first term now vanishes eventually. Since c>0, the second term likewise alternates unless q d_j is a node. Once both necessary vanishings hold, (2) vanishes eventually. This closes the induction. Positive b_j are distinct, so the divided differences used here do not involve repeated zeros.

For example q=1/2, c=2, z=1, x=5/2, d=x-z=3/2 and the one-modified-root geometric basis has no node d-z=1/2. The exact negative checkerboard-inverse entry K_(5,1)=-105/1024 exhibits the obstruction. The Hankel sequence itself is not disproved.

The closure under b -> b-z and b -> q(b-z) whenever b>z is finite above z (each operation reduces the node by at least z). This identifies a precise finite-prefix route for extending positivity to continuous regions, but nonnegativity of entries alone is not sufficient for total nonnegativity.

## 5. Evidence and limits

[Standalone rational diagnostic](../sims/ramanujan-matched-ray-agent6.py) verifies both factorizations by direct polynomial coefficient calculations, checks all structurally possible minors of leading 6-by-6 blocks in 428 rational cases (366,368 exact TN minors), and checks the negative entry -105/1024. The all-order claims rely on the analytic identities and LGV/Jacobi, not finite scans. The golden-ratio matching identities are exact algebraic identities using q^2=1-q. No Lean formalization or independent review is claimed; scoped external priority is pending. No original-problem count increment.
