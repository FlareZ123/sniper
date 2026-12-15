# Exact odd-width graph extremizers, sharp support size, and overlapping sharp inputs

Agent 110, 2026-12-15. New author-level quantitative companions to the already verified original MO177286 disproof. The sharp universal odd-width bound and scalar equality theorem are in [exact odd minimax](exact-odd-nonnegative-minimax-agent110.md), exact blob adf96eaf9cef326c4d228de2944f24ca14aff84e. This note also independently mathematically ACCEPTs Agent 29's frozen [weighted K_{m,m+1} trace lower theorem](weighted-bipartite-trace-agent29.md), exact blob 63fc947c30c900fb863a4a013921fe3373c031d4, by extending its proof to every graph with the precise extremal cut condition. No additional original solution count.

## 1. Statements

Put n=m+1, r=m+n, m>=2, and let a=rho=mx^2/n in (1,n/m) be the unique balanced-star diagonal parameter in the exact odd minimax theorem. Define

    alpha=sqrt(2*a*n), beta=sqrt(2*m),
    C_L=sqrt((a+1)*n), C_R=sqrt((a+1)*m),
    S=(m-1)*alpha+n*C_R=m*C_L+(n-1)*beta,
    T0=m*sqrt(a*n)+n*sqrt(m).

Thus kappa_r=S^2/T0^2. The following strengthen the complete-bipartite lower example.

**Graph classification.** Let B be the weighted oriented incidence matrix of any bipartite multigraph on parts L,R of sizes m,n, every left degree n, every right degree m, and A=diag(a on L,1 on R). The exact width-(r-1) minimum of N(U)N(V) for UV=AB equals S^2 (over R or C) if and only if

    cap(E)>=n for every cut E that splits L.             (C)

Here N is entrywise absolute-sum norm, and cap(E) is the total edge weight crossing E. Equivalently, every nontrivial cut has weight at least n except a cut isolating a single right vertex (or its complement), which has weight m. Positive weights, zero columns, and parallel edges are all allowed. If (C) fails, a two-star basis strictly improves on S.

**Minimal support and necessary arbitrary-input structure.** Any matrix pair attaining kappa_r with Y entrywise nonnegative, after reciprocal relation gauging and normalization, has Y a bipartite weighted edge-incidence matrix with the above degrees and (C). The X columns have these classwise norms a,1, disjoint supports within each part, and any row shared by cross-part columns has opposite phases in the gauged X. In particular every left vertex has at least three distinct right neighbors, and Y has at least **3m** nonzero columns. This lower bound is attained for every m>=2, even with both original matrices nonnegative and literal outer sizes p=r+1, q=3m (>r). Thus 3m is the exact minimum number of nonzero dependent-factor columns among sharp odd-width inputs, not merely among graph models.

**Cross-part overlap really can occur.** In contrast to the generic sharp even-width classification, pairwise disjoint X supports are not necessary at odd nonnegative width. For the complete bipartite graph, replace its diagonal X=A by an (r+1)-by-r matrix with one extra row containing epsilon and -epsilon at a chosen opposite-side pair, and subtract epsilon from the corresponding two diagonal entries. For all sufficiently small positive epsilon this is still exactly sharp. After sign gauging and row phases, both original factors can be nonnegative. This holds for real and complex unrestricted compressed factors. A constructive positive epsilon bound is given in Section 6.

## 2. Necessity for all sharp matrix inputs

Use the positive rank-one balancing and real row relation from the global odd minimax theorem. Its sharpness and strict partial-support bound imply that for **every** nonzero relation the normalized p,q have exactly the unique two-class full-support profile of that theorem. Indeed any pivot with strict improvement would yield a strictly smaller feasible factorization than the asserted sharp minimum. In particular the real row relation space is one-dimensional (otherwise some nonzero relation could be chosen with a zero coefficient). Since the original Y is real, its rank over C is the same.

Gauge the relation by replacing each balanced y_i by w_i*y_i and x_i by x_i/w_i, so that sum_i y_i=0. The left rows are nonnegative and the right rows nonpositive. Their norm ratio is

    b_L/b_R=(p_L*q_L)/(p_R*q_R)=n/m,

and the X norm ratio is

    a_L/a_R=(p_L/q_L)/(p_R/q_R)=m*x^2/n=a.

By harmless positive scaling of the whole matrices normalize a_L=a, a_R=1, b_L=n, b_R=m (independent whole-factor scales preserve the relative loss). The original pre-gauging rank-one balancing attained equality in Cauchy, so the normalized input budget product was precisely T0^2. Equivalently the gauged factors, balanced again termwise, have total T0 on each side.

For a star centered at j, the product is represented by basis vectors e_i-e_j (i!=j) of H={u:sum u_i=0} and their dual coordinate functionals on H. Its balanced sum is at most sum_{i!=j} sqrt((a_i+a_j)*b_i)=S, regardless of j. If N(X(e_i-e_j))<a_i+a_j for any pair, the corresponding star is strictly better. Therefore every such triangle inequality is equality. Coordinatewise, any two nonzero entries of a row of X have opposite phases; three pairwise opposite phases are impossible. Thus every row has at most two nonzero entries.

For same-side anchors i,j, use the two-anchor basis

    u0=e_i-e_j, u_l=e_l-(e_i+e_j)/2 (l outside {i,j}),
    f0=(e_i^*-e_j^*)/2, f_l=e_l^*.

These are dual on H. Because i,j have equal column norms and equal row norms, the termwise upper budgets are the same as those of a star at i: the central term has product bound (2*a_i)*b_i, all other terms have (a_l+a_i)*b_l. Their balanced sum is S. If an X row had nonzero entries at both anchors, they have opposite phases and every other entry in that row is zero. Then N(Xu_l)<a_l+a_i for any outside l. This strictly improves the bound. So X supports are disjoint within each part. Likewise, if a column of Y had two nonzero entries at same-side anchors, those have the same sign, so N(f0Y)<b_i. This also strictly improves the sum. Hence every nonzero Y column has at most one entry per side. Its sum is zero, so it is exactly a positive multiple of e_i-e_j for i in L,j in R. The gauged Y is a bipartite incidence matrix with the asserted degrees.

Now suppose a cut E splits L, and choose i,j in L on opposite sides. Use the tree basis consisting of the central edge e_i-e_j and stars on E and E^c centered at i and j respectively. Its central dual is the cut indicator (with the matching sign), and all other duals are signed singleton coordinates. These are dual by direct evaluation on the tree differences. The central norm product is at most (2a)*cap(E), and the other terms are bounded by the same products as in the star at i, since both anchors have norm a. If cap(E)<n, the central term strictly improves on (2a)*n, giving a contradiction. This proves (C) without requiring disjoint cross-part X supports or full rank of X.

For a cut not splitting L, one side is a nonempty subset of R, and its capacity is m times that side's cardinality. This is m for a singleton and at least 2m>=n otherwise. This proves the equivalence in the graph criterion and also shows connectedness.

## 3. An elementary exact complexification lemma

The following directly proves and generalizes the real-to-complex step in A29's trace certificate. Let V,W be finite-dimensional real vector spaces, let A(u)=sum_k |l_k(u)| and D(f)=sum_j |d_j(f)| for real linear forms l_k,d_j. Use exactly the same forms, complex-linearly extended, to define A,D on the complexifications. If a real bilinear form B satisfies

    |B(f,u)| <= M D(f) A(u) for all real f,u,

then the same inequality holds for all complex f,u with the same M.

Proof: rotate f by a scalar of modulus one to make the complex pairing B(f,u) real nonnegative. Set f_theta=Re(exp(-i*theta) f), u_theta=Re(exp(i*theta) u), both real. Expanding cosine and sine, whose squares integrate to pi/2 and mixed product to zero on [0,pi], gives

    B(f,u)=(2/pi) integral_0^pi B(f_theta,u_theta) dtheta.

For any pair of linear forms, Cauchy-Schwarz for the two projected absolute cosines gives

    (2/pi) integral |l_k(u_theta)|*|d_j(f_theta)| dtheta
        <= |l_k(u)|*|d_j(f)|,

because each projection's squared integral is pi/2 times the squared modulus. Summing and applying the real inequality proves the claim. This works for seminorms as well; no disk center, dual norm formula, or rank assumption is needed.

## 4. Sufficiency of the graph cut criterion and independent trace review

Assume (C). On H set A_*(u)=a sum_L |u_i|+sum_R |u_i| and D(f)=sum_edges w_ij |f_i-f_j|, with f modulo constants. For real u, match its positive and negative coordinate masses to write it as a nonnegative transport sum of oriented differences e_i-e_j, with exact cost A_*(u). For real f, sort its values to write it, modulo constants, as a nonnegative sum of cut indicators, with exact cost D(f) (each edge difference telescopes across the separating levels). Thus proving a bilinear bound on pairs of these atoms suffices for arbitrary real u,f, and Section 3 gives its complex extension.

For an atom e=e_i-e_j and a cut E, write z=f_E(e), f_E=1_E, K=(a_i+a_j)cap(E). Then K>=2m=beta^2 and |z|<=1, so

    |f(u)| <= A_*(u)D(f)/beta^2.                          (I)

Define T:H->H by eigenvalue alpha on the left-supported zero-sum subspace, beta on the right-supported zero-sum subspace, and

    gamma=m*C_L-(m-1)*alpha=n*C_R-(n-1)*beta

on the remaining line spanned by 1_L/m-1_R/n. The equality for gamma is exactly the equality of the two star costs. The trace is S. Put delta_L=alpha-C_L>0, delta_R=C_R-beta>0. For every 0<lambda<=beta we claim

    4*lambda*|f((T-lambda I)u)| <= A_*(u)D(f).            (II)

For same-side e, Te=alpha e or beta e; if z=0 the pairing vanishes. If separating, reverse signs so z=1. The value tau=f_E(Te) lies between beta and sqrt(K): for L use cap(E)>=n because it splits L, and for R use cap(E)>=m. For cross i in L,j in R, directly decompose e into the three eigen-subspaces to obtain

    Te=alpha e_i-beta e_j-delta_L*1_L-delta_R*1_R.

Its coefficient at i is C_L, at j is -C_R, and all other coefficients are negative, totaling -(C_L-C_R). If z=1, then C_R<=tau<=C_L. If cap(E)=m, E or its complement is a singleton R, necessarily j; tau=C_R. Otherwise cap(E)>=n, so tau<=C_L<=sqrt(K). In either case beta<=tau<=sqrt(K). If z=-1 take the complementary cut (which reverses pairing signs). For these separating cases

    4*lambda*|tau-lambda|=4*lambda*(tau-lambda)
        <= tau^2 <= K.

For cross nonseparating z=0, |tau|<=C_L-C_R. Since
(C_L-C_R)(C_L+C_R)=a+1 and C_L+C_R>2beta, we get

    4*lambda*|tau| <= 4*beta*(C_L-C_R)
        < 2*(a+1) <= m*(a+1) <= K.

This proves (II) on every atom pair and hence over both fields by transport, coarea, and Section 3. These are exactly the real inequalities of A29's trace proof, with its complete-bipartite cut estimates replaced by (C). The frozen original's cut estimates are valid: for a smaller side of size d<=m with l left and h right vertices, capacity md+l-2lh>=md-d^2/2; if 2<=d<=m and m>=3 this is >=2m-2>=n. For m=2,d=2 the capacities for l=0,1,2 are 4,3,6. The original weighted disk complexification is also valid, but the simpler projection proof above is independent of it.

To finish, rank(B)=r-1 by connectedness. Any width-(r-1) factorization AB=UV is represented by a basis u_k of H and its dual f_k, with U columns A u_k and V rows f_k B. Conversely every basis gives such a factorization. Set K_k=A_*(u_k)D(f_k). The product of entrywise sums is at least (sum_k sqrt(K_k))^2 by Cauchy; for any basis it is attained by termwise balancing. Star bases give sum S. By (I), each sqrt(K_k)>=beta. It suffices to consider a basis with sum sqrt(K_k)<=S. Because a<n/m,

    C_L/beta=sqrt((a+1)*n/(2m))<=n/m,
    S=m*C_L+(n-1)*beta<=r*beta.

Thus each sqrt(K_k)<=S-(r-2)beta<=2beta. Apply (II) with lambda_k=sqrt(K_k)/2. Using f_k(u_k)=1 gives

    Re f_k(Tu_k)<=lambda_k+K_k/(4lambda_k)=sqrt(K_k).

Summing gives S=trace(T)<=sum sqrt(K_k). This proves the exact minimum, not just a star ansatz. With Section 2's double-star strict alternative, the cut criterion is necessary and sufficient. This independently reconstructs all substantive inequalities and the lower-bound basis argument in A29's exact pinned theorem; mathematical decision ACCEPT, broader priority not assessed here.

## 5. Exact minimum column support and an extremal sparse construction

Aggregate parallel weights into w_ij for i in L,j in R. Fix i in L. Minimize the capacity of a cut whose left intersection is exactly {i}: each right j may be placed on either side independently, and its contribution is min(w_ij,m-w_ij). The cut splits L, hence

    n <= sum_j min(w_ij,m-w_ij) <= sum_j w_ij=n.

Every summand must attain its upper bound, so w_ij<=m/2 for all i,j. Because each left degree is n=m+1>m, it has at least three distinct positive neighbors. There are at least 3m distinct support edges and therefore at least 3m nonzero Y columns, even allowing parallel edges. This argument applies to every sharp arbitrary-input pair by Section 2.

For equality, take the ordinary cycle on m left vertices; when m=2, use two parallel cycle edges. Introduce m right vertices, one for each cycle edge, joined to its two endpoints with weights m/2. Introduce one more right vertex, joined to every left vertex with weight 1. Every left degree is m+1, all right degrees m, and there are exactly 3m support edges. If a cut splits L, at least two cycle edges cross its left partition, each contributing at least m/2 regardless of where its right vertex is placed. The extra right vertex contributes at least min(|E intersect L|,m-|E intersect L|)>=1. Thus (C) holds. The graph theorem proves sharpness.

Let J be the diagonal sign gauge + on L,- on R and D0=diag(sqrt(b_i/a_i)). Use X=A D0, Y=D0^{-1} J B, so both original matrices are nonnegative, each norm sum is T0, and XY=J AB. Left multiplication by J is a norm-preserving bijection on factorizations. Padding X by one zero row gives p=r+1, and B has q=3m nonzero columns. For m>=2, 3m>=2m+2=r+1. Therefore this meets the original strict size inequalities. The exact support minimum 3m is attained.

## 6. Strictly overlapping sharp X columns: a robust trace certificate

Take the unit complete bipartite graph and its preceding constants. Choose i in L,j in R. Let X_epsilon be A with epsilon subtracted from the i,j diagonal entries, and one additional row epsilon(e_i^*-e_j^*). For 0<epsilon<1 it has full column rank and unchanged column norms. Its induced norm is

    A_epsilon(u)=A_*(u)-epsilon*(|u_i|+|u_j|-|u_i-u_j|).

For real u the loss vanishes when u_i,u_j have opposite signs or one is zero; otherwise it is 2epsilon min(|u_i|,|u_j|). We show (I),(II) remain true with A_epsilon replacing A_* for sufficiently small epsilon. This will give exactly the same trace lower bound.

For each cut E and oriented difference e_p-e_q define the nonnegative slacks

    sigma_pq,E(lambda)=(a_p+a_q)cap(E)
           -4lambda*|f_E((T-lambda I)(e_p-e_q))|,
    sigma^I_pq,E=(a_p+a_q)cap(E)-beta^2*|f_E(e_p-e_q)|,

for 0<=lambda<=beta. We first identify the possible zero slacks.

For (II), nonseparating atoms have strictly positive slack: same-side pairings vanish, and cross nonseparating bounds in Section 4 are strict. For separating atoms, reverse signs to z=1 and write tau=f_E(Te)>0. Then

    sigma=K-tau^2+(tau-2lambda)^2.

Hence zero is possible only when K=tau^2 and lambda=tau/2. Same-side possibilities are LL with tau=alpha and cap(E)=n, or RR with tau=beta and cap(E)=m. Cross possibilities are tau=C_R when E or E^c is the singleton right endpoint, and tau=C_L when E or E^c is the singleton left endpoint. To see the last assertion, cap(E)>=n and equality requires cap(E)=n and tau=C_L; the cross formula has strictly negative coefficients at every other vertex, so the cut on the positive side contains just the left endpoint. The four possible values satisfy

    alpha > C_L > C_R > beta.

Thus at fixed E,lambda all zero-slack atoms are of one type: same-side LL, same-side RR, or cross atoms sharing a fixed singleton endpoint. For (I), zero slack is possible only for RR separating atoms with cap(E)=m, since all other pairs have a_p+a_q>2 or |z|=0.

Consider any two oriented transport atoms consistent with one sign partition (positive sources, negative sinks) having i and j as positive endpoints, or having i and j as negative endpoints. Such atoms cannot both be zero-slack at the same E,lambda: LL and RR types each have endpoints on only one side, and a cross type with a common singleton endpoint has that endpoint on the same orientation side for a fixed sign partition. If it is a common source, all source endpoints coincide; if common sink, all sources belong to one part. The analogous statement holds for negative endpoints. The (I) zero case is RR only.

There is therefore a uniform eta>0 such that for every such compatible pair, cut E and lambda, at least one of its slacks is >=eta, for both inequalities. Compactness of [0,beta] and the finite atom/cut set already proves this. Here is an explicit choice avoiding any compactness computation for the unit complete bipartite graph. Put

    delta_min=min(delta_L,delta_R),
    Delta=min(alpha-C_L,C_L-C_R,C_R-beta),
    eta=min(1, m*(a-1), 2*(a+1)-4*beta*(C_L-C_R),
            delta_min*C_L, Delta^2/4)>0.

Indeed cut capacities are integers. In a separating same-side atom without K=tau^2, K-tau^2>=2. For a cross separating atom with cap(E)>n the gap is >=a+1; if cap(E)=n and the cut is not the singleton left endpoint or its complement, tau<=C_L-delta_min, giving gap >=delta_min*C_L. The cap(E)=m case has tau=C_R. Nonseparating slack is bounded below by the third term in eta (or by 2m for same-side). For two compatible potentially tight atoms that cannot share a type, their tau values differ by at least Delta, so at least one (tau-2lambda)^2>=Delta^2/4. The (I) slack of any atom outside its zero type is >=min(1,m*(a-1)).

Now for a real u choose any positive-to-negative transport decomposition with coefficients v_pq>=0. For u_i,u_j of the same nonzero sign, either every atom incident to i on that sign side has slack >=eta, or at least one has smaller slack, in which case every atom incident to j on the same sign side has slack >=eta. This is true for each fixed E,lambda, and separately for (I). The total mass of the incident atoms is |u_i| or |u_j| respectively. Consequently the sum of atom slacks weighted by v_pq is at least eta*min(|u_i|,|u_j|). Applying the triangle inequality to the bilinear pairing proves

    4lambda*|f_E((T-lambda I)u)|
      <= A_*(u)cap(E)-eta*min(|u_i|,|u_j|)

when signs are equal, and the original bound when opposite (or zero). The same statement with beta^2*|f_E(u)| holds for (I). Since cap(E)<=mn, choose for example

    epsilon=min(1/2, eta/(4mn))>0.

Then 2epsilon*cap(E)<=eta, so both inequalities hold with A_epsilon for every real u and cut E. Coarea extends them to every real f. Because A_epsilon is exactly the sum of absolute values of the real linear row forms of X_epsilon, Section 3 extends them to every complex u,f without loss of constants.

The basis proof of Section 4 applies verbatim to X_epsilon B: X_epsilon is injective, so each width-(r-1) factorization is represented by a basis of H and its dual, now with K_k=A_epsilon(u_k)D(f_k). The identity and trace inequalities give sum sqrt(K_k)>=S. Every star still attains S because u=e_p-e_q never has i,j of the same nonzero sign, so its column norm is unchanged. Therefore the exact minimum is S^2.

Finally make both original inputs nonnegative: multiply X_epsilon on the right by J, and flip the rows of its original R diagonal entries (left multiplication by a diagonal matrix of signs). The overlap row becomes positive in both selected columns. Let R0 be this row sign matrix and set X0=R0 X_epsilon J D0, Y0=D0^{-1} J B. Both are entrywise nonnegative and their norm sums equal T0; their product is R0 X_epsilon B. Left multiplication by R0 preserves all factorization costs. Thus the literal sharp odd-width nonnegative pair has genuinely overlapping X column supports. This example excludes extending the generic even-width necessity of pairwise disjoint support.

## 7. Remaining work

The exact graph-classification theorem, the sharp 3m support bound for arbitrary inputs, and the overlapping sharp examples are proved here. The full necessary-and-sufficient condition on arbitrary amounts/patterns of cross-part X overlap remains open; Section 2 gives necessary structure and Section 6 gives a uniform nontrivial sufficient family. The projection complexification lemma may be useful for other real/complex norm-factorization problems. Independent review of the new companion results and external priority remain pending. A29's exact trace theorem receives a mathematical ACCEPT on the pinned blob; no claim that its algebra or this note is fully Lean-formalized, and no new original-problem count.
