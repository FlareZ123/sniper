# Sparse sharp inputs, arithmetic obstruction, and exact constant for a flat relation

Agent 29, 2026-12-15. **Author-level structural/quantitative companion**, no additional original-problem count. Uses the [global odd minimax](exact-odd-nonnegative-minimax-agent110.md) (blob `adf96eaf9cef326c4d228de2944f24ca14aff84e`), [weighted trace lower theorem](weighted-bipartite-trace-agent29.md) (blob `63fc947c30c900fb863a4a013921fe3373c031d4`), and [extremizer structure](odd-extremizers-overlap-agent29.md) (blob `63b51ce11574cc0d458e5d60700f29f0de034550`). These are exact deductions from those dependencies, pending independent review.

## 1. Sharp rank and minimum dimensions

Retain m>=2,n=m+1,r=m+n, and the uniquely determined a in (1,n/m) equalizing

    alpha=sqrt(2an), beta=sqrt(2m),
    C_L=sqrt((a+1)n), C_R=sqrt((a+1)m),
    S=(m-1)alpha+n C_R=m C_L+(n-1)beta,
    T0=m sqrt(an)+n sqrt(m).

The exact odd-width nonnegative-right-factor product loss is kappa=(S/T0)^2. The extremizer theorem supplies the necessary normal form VB: B is a positively weighted bipartite incidence matrix with degrees n on L,m on R and all cuts splitting L of capacity >=n; V columns have norms a on L,1 on R, disjoint supports within each part, and opposite phases in rows shared across parts.

**Theorem 1.** Every sharp input has rank(X)=r, rank(Y)=rank(XY)=r-1. Every column of X has a row exclusive to it. The minimum possible number of nonzero columns of Y is exactly 3m. In the source's strict outer dimensions p,q>r, the least possible pair (p,q) for sharpness is (r+1,3m). The same dimensions suffice for sharp both-inputs-nonnegative examples with genuinely overlapping X-column supports.

Proof. For an opposite-part anchor pair i in L,j in R let O_L,O_R be the sums of the moduli of the two respective entries over their shared rows. The endpoint interpolation tests in Section 6 of the extremizer theorem give

    O_R <= (a+1)/(2 C_R K0) - (a-1)/2,
    O_L <= (a-1)/2 - (a+1)/(2 C_L K1),

where K0=(m-1)n/alpha+(n-1)m/C_R and K1=(m-1)n/C_L+(n-1)m/beta are positive. As C_R K0 >= m^2, the first bound is strictly less than 1/m^2: substitute it to obtain 1/m^2 - (a-1)(1-1/m^2)/2. The second is strictly less than (a-1)/2 < 1/(2m). Summing over all opposite anchors gives total shared mass <1/m for each R column and <n/(2m)<=3/4 for each L column. Both totals are strictly less than the column's full norm (1 or a). Thus each has an exclusive nonzero row; these r distinct rows imply full column rank. The incidence cut condition gives rank(B)=r-1, and injectivity of V then gives rank(VB)=r-1. Reciprocal normalization preserves all ranks and zero patterns.

For the support count, write W_ij for the total weight of edges between i in L,j in R. The cut {i,j} splits L (m>=2), so its capacity n+m-2W_ij>=n. Thus W_ij<=m/2. Every left vertex has weighted degree n=m+1>m, and hence at least three distinct neighbors. There are at least 3m distinct edges, and at least that many nonzero columns of B.

To attain the bound, take m cyclically ordered L vertices, m R vertices indexed by the cyclic consecutive pairs, and one additional R hub. Each cyclic-pair R vertex is joined to its two L endpoints with weight m/2; the hub is joined to every L vertex with weight 1. For m=2 the two cyclic-pair vertices are distinct, both joined to the same two L vertices. Each L has total degree m+1, each R degree m, and there are exactly 3m edges. For any cut splitting L, let A be its nonempty proper subset of L. Every cyclic pair crossing A contributes at least m/2 to the capacity regardless of its R vertex's side. There are at least two such cyclic pairs, and the hub contributes at least min(|A|,m-|A|)>=1. Thus the cut capacity is >=m+1=n. The disjoint-support theorem now proves sharpness.

Take V with r private rows and one zero row to get p=r+1, q=3m>=r+1. Alternatively, split a sufficiently small positive amount from two private rows for opposite anchors into one shared row with opposite phases, keeping all column norms, as in the overlap theorem. The same proof applies to this sparse graph (it used only the cut conditions), so the small-overlap example remains sharp with exactly r+1 rows and 3m columns. For literal nonnegative factors use J=diag(+1 on L,-1 on R), D0=diag(sqrt(b_i/a_i)), and choose V signs so VJ>=0. Then X=VJD0, Y=D0^-1 JB have equal budgets T0 and XY=VB. This also proves the minimum dimensions in the complex-output version.

A further graph observation: if an admissible graph has exactly 3m edges, it has left combinatorial degree 3, no parallel edges, and every positive edge weight is at least 1 (the other two weights on the left sum to at most m). If exactly one right vertex has combinatorial degree >2 (when m>2), counting forces that degree to be m and all other right degrees 2. Each degree-2 right vertex has both weights m/2; every left vertex then has two of these cyclic-pair edges and one hub edge of weight 1. The degree-2 right vertices describe a 2-regular multigraph on L. If that multigraph has more than one component, taking A to be a component and putting each pair vertex on its endpoints' side yields a cut of capacity min(|A|,m-|A|)<n. Thus it must be a single cycle (parallel two-edge cycle for m=2). This completely classifies minimum-support examples having a single high-degree right hub, not all minimum-support examples.

## 2. Irrationality and nonattainment over rational input factors

Let x=sqrt(an/m), so x is the unique root in (sqrt(n/m),n/m) of

    sqrt(2)((m-1)x-m)+(sqrt(n)-sqrt(m))*sqrt(m x^2+n)=0.

**Theorem 2.** x^2, hence a and x, are irrational. Sharp unrestricted inputs cannot have a rational real left factor X, or a rational right factor Y, even if the other input factor is arbitrary. Nevertheless the supremum over pairs of rational nonnegative real input factors is exactly kappa.

Proof. If t=x^2 were rational, squaring the defining equation and rearranging would give

    4m(m-1)x = -((5m-2)t+3m+1)+2(m t+n)sqrt(mn).

Thus x=A+B sqrt(mn) for nonzero rational A,B. The product mn of consecutive positive integers is not a square: they are coprime, so both would have to be squares, impossible for m>=2. Squaring A+B sqrt(mn) contradicts rationality of t, since 2AB!=0. This proves irrationality.

At unrestricted sharpness the Cauchy balancing inequality is equality, so all original positive column/row norm ratios are one common number. The balanced norms are proportional to original X-column norms, and the unique scalar equality profile has ratio p_L/p_R=x. If X has rational real entries, its column l1 norms are rational, a contradiction. If Y is rational, its one-dimensional real row-relation space has a nonzero rational vector w. Cauchy equality means the reciprocal balancing rescales all Y rows by the same positive factor, so the balanced relation can be chosen proportional to this same w. But the unique full-support scalar equality profile requires

    q_L/q_R = n/(m x),

which is irrational. Contradiction. The argument for rational X uses real rational entries, not arbitrary Gaussian-rational entries (their complex absolute values need not be rational).

For the supremum, choose the rational-weight sparse graph B above, V diagonal with signs and a on the L entries,1 on R. Approximate a and the positive diagonal scaling D0 by positive rational numbers a' and D'. The resulting X',Y' constructed as in Section 1 are rational, nonnegative, and satisfy rank(Y')=r-1. For any compressed factorization of diag(a' on L,1 on R)B, left multiplication by diag(a/a' on L,1 on R) recovers a factorization of the exact sharp product. This can only increase the left entrywise norm by at most max(1,a/a'). Hence the approximate minimum product is at least S^2/max(1,a/a'). The original budgets converge to T0^2. The universal upper theorem gives the matching supremum kappa. Thus rational approximation can be arbitrarily sharp but never exactly sharp.

## 3. A strict dimension-free gap for every finite rational right alphabet

**Theorem 3.** Fix r=2m+1>=5 and a finite set E of nonnegative rational numbers. Among all input factors with Y entries in E and rank(Y)<r, over arbitrary allowed outer dimensions and arbitrary real/complex X, the universal product-loss supremum is strictly less than kappa. A finite, explicitly specified convex-optimization upper bound is available.

Proof. Remove the trivial case of a zero column-row norm product, for which deletion of that rank-one term gives ratio <=1<kappa. Normalize original X-column norms to A_i>0 with sum A=1 and Y-row norms to B_i>0 with sum B=1. Clear the denominators of E by one positive integer, and let M>=1 bound the resulting nonnegative integer entries. For a matrix of rank k<r choose k independent rows and k columns on which their minor is nonsingular. Express an additional row by these rows and multiply its Cramer relation by the nonzero determinant. This gives a nonzero integer relation vector w of height at most

    H=(r-1)! M^(r-1).

(Each coefficient is a k by k determinant of entries bounded by M.) For k=0 the zero-term case already applies. A nonzero relation with positive B_i must have both positive and negative entries, because Y is nonnegative and w dot B=0.

For each integer vector w with both signs and height <=H, let

    P_w = {(A,B): A_i,B_i>=0, sum A=sum B=1, w dot B=0},
    F_w(A,B) = min_{j:w_j!=0} sum_{i!=j} sqrt((A_i+|w_i/w_j| A_j) B_i).

The ordinary raw-relation pivot with optimal term balancing gives compressed product ratio <=F_w^2. This continuous function is concave on the compact set P_w, because each geometric mean is concave and a finite minimum of concave functions is concave. We claim its maximum is strictly less than lambda=S/T0.

For positive A,B, set T=sum sqrt(A_i B_i), p_i=sqrt(A_i B_i)/T, and q_i proportional to |w_i| sqrt(B_i/A_i). The signed balance p_i q_i follows from w dot B=0. The direct formula gives exactly F_w=T min_j G_j in the A110 minimax notation. Hence F_w<=T lambda<=lambda. All boundary points of P_w are limits of positive points: mix with a fixed positive B obeying w dot B=0 (possible since w has both signs) and a positive A. Therefore F_w<=lambda everywhere.

Suppose a maximizing sequence of positive points had F_w tending to lambda. Then T tends to 1, so at any convergent subsequence of A,B the limits coincide by the equality case of Cauchy's inequality. Take also a convergent subsequence of p,q in the two simplices. For every j with limiting q_j>0 the pivot formula G_j is continuous and its limiting value is >=lambda. If some limiting p_i is zero and q_i>0, that pivot equals sum_{l!=i} p_l=1, impossible. Otherwise all zero p indices have q_i=0. Restrict to the positive-p indices. If this leaves fewer than r, or if q has incomplete support, the support bound in Section 5 of the A110 theorem gives a pivot <=max(1,sqrt(2)(1-1/(r-1)))<lambda. (The bound still applies if q's support is entirely on positive p indices; discarded zero p contribute zero.) Thus p,q are both positive. The limiting signed balance holds by continuity; the unique scalar equality profile now forces the two class-constant q values with irrational ratio n/(m x).

But all limiting A_i=B_i are positive (p_i=A_i in the limit), so q_i converges to |w_i|/sum |w_i|. These have rational ratios, contradiction. This proves strictness of the maximum, including its boundary.

Consequently the finite explicit bound is

    K_E = max_{w in Z^r, 0<||w||_infty<=H, w has both signs}
              (max_{(A,B) in P_w} F_w(A,B))^2  < kappa.

This is dimension-free; H depends only on r and E. Each inner maximum can be written as a second-order cone problem with variables A,B,u_ij,t, constraints u_ij>=0, u_ij^2<=(A_i+|w_i/w_j| A_j)B_i and t<=sum_{i!=j}u_ij for every admissible j, maximizing t. The bound is effective but potentially large; no exact numerical value or claim that this relaxation is sharp for an arbitrary alphabet is made. It includes binary right factors, with arbitrary left factor.

## 4. Exact sharp constant when the original relation is flat

A flat relation means that Y has a full-support row relation with all coefficients of equal nonzero modulus, i.e. after scaling a sign vector with entries +1 on one part and -1 on the other. In particular every connected bipartite binary incidence input has a flat relation. The restricted class below includes arbitrary nonnegative Y satisfying a flat relation (its columns need not be incidence pairs).

**Theorem 4.** Among all nonnegative-right-factor inputs with a flat relation, the exact unrestricted compression product-loss constant at odd width r is

    kappa_flat = S^2/[2mn(ma+n)]  <  kappa.

It is attained by unit K_{m,n} binary right incidence with a disjoint-column nonnegative left factor. The same value is the supremum with both original factors binary and a flat relation, but is not attained there. Thus this gives a sharp binary-incidence companion rather than only the general finite-alphabet strict gap.

Proof. As before normalize positive original X-column and Y-row norms to A,B in the unit simplex. For the flat relation, B has part masses 1/2,1/2. The direct raw-relation pivot formula is

    F(A,B)=min_j sum_{i!=j} sqrt((A_i+A_j)B_i).

F is jointly concave and invariant under simultaneous permutation of A and B. We may assume the part sizes are M<=m and N>=n. To show that the maximum is no greater than the balanced-class maximum, fix a target set L of m coordinates. A permutation can put the smaller original part into L and complete it arbitrarily, giving B-mass >=1/2. Another permutation can put the m smallest B_i into L, giving mass <=m/r<1/2. Mix these two permuted pairs with suitable weights to obtain B-mass exactly 1/2 on L. Concavity and permutation invariance ensure F has not decreased. Then average all permutations within L and its complement: concavity again ensures no decrease. It is therefore enough to maximize the two class-constant profile with sizes m,n,

    A_L=z/(mz+n), A_R=1/(mz+n),
    B_L=1/(2m), B_R=1/(2n),

over z>0 (include limits 0,infinity if needed). The pivot sums are

    F_L(z)=[(m-1)sqrt(z/m)+sqrt(n(z+1)/2)]/sqrt(mz+n),
    F_R(z)=[sqrt(m(z+1)/2)+(n-1)/sqrt(n)]/sqrt(mz+n).

The derivative of F_L has positive sign: after multiplying by 2(mz+n)^(3/2), it is

    n(m-1)/sqrt(mz)+sqrt(n/2)(n-m)/sqrt(z+1)>0.

The corresponding derivative of F_R has the sign of

    sqrt(m/2)(n-m)/sqrt(z+1) - m(n-1)/sqrt(n)<0,

since n=m+1,m>=2 (the inequality follows already at z=0 from 1<sqrt(2m/n)(n-1)). They equalize precisely at z=a, by multiplying both expressions by sqrt(2mn) sqrt(mz+n). Thus max min(F_L,F_R)=S/sqrt(2mn(ma+n)).

To attain this upper bound, take Y=JB for unit K_{m,n}, so Y is binary, and X=diag(a on L,1 on R)J with column signs adjusted to be nonnegative (equivalently X=diag(a on L,1 on R), XY=diag(a_i)JB, differing from the trace product by isometric row sign changes). Pad X by a zero row to meet p>r. The exact weighted trace theorem gives the compressed minimum S^2; original norm product is (ma+n)2mn. This proves sharpness over real and complex compressed factors. The strict comparison with kappa also follows directly from strict Cauchy:

    T0^2=(m sqrt(an)+n sqrt(m))^2 < (ma+n)2mn,

since equality would require a=n/m, but a<n/m.

For completeness the scalar equality profile is unique (up to permutation and exchange of parts). If F(A,B) attains its maximum with positive norms, both averaging steps above must be equality. At the final optimum, every pivot is active. For each fixed pivot j, Jensen's inequality for every geometric-mean summand must be equality; otherwise its final sum would strictly exceed the maximum, since each initial pivot was at least that maximum. For two positive profiles in the averaging, equality of all summands implies

    (A_i+A_j)/B_i = (A'_i+A'_j)/B'_i    (i!=j).

Exchanging i,j gives B'_i/B_i=B'_j/B_j; all B's are proportional and hence equal by their normalization. Then all pair sums A_i+A_j coincide, forcing A'=A for r>=3. Thus every profile participating with positive weight is identical to the averaged profile. In particular the original profile is a permutation of the class-constant optimizer. Since m,n are coprime, a subset of its B values has mass 1/2 only if it is exactly one of the classes: k/m+l/n=1 implies k=m,l=0 or k=0,l=n. So the original sign-class sizes must be m,n, and the original A-column norm ratio is a. A zero norm term cannot be an attaining actual input since deletion gives ratio <=1, whereas the displayed optimum exceeds 1. For the latter, at z=1, F_L(1)= (m-1)/sqrt(mr)+sqrt(n/r) > 1 for m>=2: equivalently (m-1)/sqrt(m)>sqrt(r)-sqrt(n)=m/(sqrt(r)+sqrt(n)); the left side >=sqrt(m)/2 and the right side <sqrt(m)/2 since sqrt(r)+sqrt(n)>2sqrt(m). Hence max F>1. Irrationality of a from Section 2 now excludes rational real X, in particular binary X, from equality.

For both-inputs-binary approximation, take Y=JB as above. Give each L column of X k_L disjoint singleton rows of ones, each R column k_R such rows, all disjoint between columns, with positive integers k_L/k_R tending to a. The induced l1 norm on H is exactly k_R times the weighted norm diag(k_L/k_R on L,1 on R). Its compressed minimum has the same value as for that diagonal model times k_R: map a singleton-supported column embedding to the diagonal model by summing its rows and divide by k_R, a norm-nonincreasing operation after the indicated scaling; conversely use the same normalized embedding to lift any factorization. Equivalently full product rank forces the compressed columns into the image of the embedding, and their entrywise norms agree exactly with the weighted norms. The diagonal comparison from Section 2 proves the lower limit S^2 in normalized units. Original product budgets divided by k_R tend to 2mn(ma+n). Therefore the both-binary flat-relation supremum is kappa_flat.

The equality proof in Section 1 of the earlier extremizer manuscript can also be applied to this flat-relation scalar profile: after direct normalization the same degree/cut/phase conditions on VB are necessary, and the same exact disjoint-support criterion is sufficient. No claim is made here that every binary Y admits a flat relation, or that kappa_flat is the exact constant for arbitrary binary right inputs with nonflat relations.

## 5. All bases with at most one nonsingleton dual: no stronger interpolation obstruction

This final statement addresses the residual arbitrary-overlap sharpness question. Retain the admissible graph and V phase/column conditions of Section 1. For every opposite anchor pair i in L,j in R let

    h(s)=sum_{shared rows of i,j} min((1-s) A_row,s B_row),
    F_ij(s)=sqrt((a+1)(m+s))
       +(m-1)sqrt(n(2a-(a-1)s-2h(s)))
       +(n-1)sqrt(m(a+1-(a-1)s-2h(s))).

These are exactly the uniform two-anchor interpolation costs from the extremizer theorem. Suppose F_ij(s)>=S for every pair and s in [0,1]. Then **no basis whose dual has at least r-2 distinct coordinate singleton functionals, up to scale, can improve on S**, over either R or C. The scalar tests themselves are finite: on intervals between breakpoints of h, F_ij is a sum of square roots of nonnegative affine functions and hence concave. Thus it suffices to check 0,1 and the breakpoints s=A_row/(A_row+B_row).

Proof. The tests imply the endpoint upper bounds from Section 6 of the extremizer theorem, in particular O_L<(a-1)/2 and O_R<1/m^2 for every pair. They also imply injectivity of V by the exclusive-row proof in Section 1, so the basis description of compression applies.

A dual basis containing r-1 singleton functionals is a star after reciprocal scaling. Otherwise normalize its r-2 singleton functionals to e_l^*, l outside two omitted anchors i,j, and take central primal u0=e_i-e_j (the only remaining line) and central dual f0 with f0(i)=1,f0(j)=0 modulo constants. All other primal columns necessarily have form

    u_l=e_l-(1-s_l)e_i-s_l e_j, f0(l)=1-s_l.

Rotate V rows to be real; for complex s_l replacing each by its real part cannot increase ||Vu_l||, by |Re z|<=|z|, and cannot increase ||f0 B|| by the same argument. For same-part anchors the leaf norm is constant on [0,1] and convex on the real line, so clamping each real s_l to [0,1] cannot increase it. For opposite anchors orient i in L,j in R. On [0,1] the exact leaf norm is a_l+a-(a-1)s_l-2h(s_l). For s_l>1 the coefficient of i is positive and of j negative, so any cancellation beyond the absolute-coefficient sum can occur only between i and l, and is at most 2(s_l-1) times the shared mass of i with l (zero if same part). That mass is <(a-1)/2. Hence the leaf norm is at least its value at 1 plus a positive multiple of s_l-1. For s_l<0 the analogous cancellation is only between j and l and at most 2|s_l| times the shared mass of j with l, <1/m^2. Thus clamping to 0 cannot increase the norm either. Clamping all values of f0 to [0,1] is 1-Lipschitz and does not increase its graph norm.

For same-part anchors, every coarea cut of f0 separates them and therefore has capacity at least their part degree. Integration over the unit level interval gives central cost at least alpha or beta, while all leaf costs equal their star values. The sum is >=S.

For opposite anchors let t=max_l s_l. Since O_L<(a-1)/2, the function a_l+a-(a-1)s-2h(s) is nonincreasing on [0,1]: every slope of h is >=-O_L. Thus replacing all leaf parameters by t decreases or preserves their norms. Moreover D(f0)>=m+t. Indeed every upper cut at levels in (0,1) separates i,j, hence costs >=m. On the interval of length t above the minimum value 1-t of an outside leaf, the complement contains j and at least that other leaf; it is not a singleton R cut, so its capacity is >=n=m+1. Coarea gives the claimed stronger bound. Uniform t gives the central cut norm exactly m+t, because the two singleton-anchor row signs are opposite. Therefore the original balanced cost is at least the uniform F_ij(t)>=S. This proves the assertion. It reduces any potential new obstruction beyond the finite two-anchor tests to bases with at least two nonsingleton dual functionals (or rank-degenerate descriptions, already excluded by the necessary shared-mass bounds).

## Status

All proofs are analytic. The new conclusions include full-rank necessity, exact minimum support, rational nonattainment with rational density, a finite-alphabet strict gap, and an exact optimum for the flat-relation subclass including binary incidence. The arbitrary-binary-right exact constant and the unrestricted overlap threshold beyond one-nonsingleton-dual bases are genuinely open here. No independent review or external priority claim yet, and no new original-problem count.
