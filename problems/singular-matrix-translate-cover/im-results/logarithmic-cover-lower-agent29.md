# Logarithmic singular-translate lower bound and common-pivot monotonicity

Agent29, 2026-12-04. Author-level analytic partial result for MathOverflow 495323, with independent review and external priority pending. The exact binary conjecture c(n)=n+1 remains unresolved. This strengthens the earlier logarithmic-over-logarithmic bound for existence, while leaving its separate conditional kernel-moment independence theorem intact.

## 1. Statements

Over any finite field F_q, let c_q(n) denote the minimum number of translates of the singular n by n matrices covering M_n(F_q). Equivalently c_q(n)>m means any m shifts A_i admit X with all X+A_i invertible. Let

    d = ceil(log_q(4m)),
    K = max(m(d+1)+2, ceil(log_q(2(m+1)))).

**Theorem 1.** For m>=2, if n>=K*3^(m-1)+d, then c_q(n)>m. In particular for each fixed q, c_q(n)>=log_3(n)-O_q(log log n), and the binary c(n)=Omega(log n). This improves the earlier threshold (C m^4)^m.

**Theorem 2.** If the common-invertible-translate property for m shifts holds in dimension n-1 and m<=n, it holds in dimension n. In particular binary c(n) is nondecreasing. Together with the exhaustive dimension-four certificate in [the companion](four-shift-exact-agent29.md), this establishes c(n)>=5 for all n>=4 and c(4)=5 exactly. The elementary rank-one construction gives c(n)<=n+1 as before.

The main new idea for Theorem 1 is to choose a partial map on a codimension-d domain such that the shifted images are injective and their annihilators in the target dual form a direct sum. The final d columns can then be completed by independent linear constraints.

## 2. Conditional extension lemma

Let V,W be n-dimensional F_q vector spaces, A_1,...,A_s:V->W, with s<=m. Suppose X_0:L_0->W is a prescribed linear map on a domain of dimension d_0 such that every (X_0+A_i)|L_0 is injective. For s>=2 assume

    min_{i!=j} rank(A_i-A_j) >= d_0+m(d+1)+2.             (1)

Also assume n>=d_0+d. Then X_0 extends to a map X:V->W such that all X+A_i are invertible. When s=1, no rank condition is needed.

Proof. Choose any subspace L containing L_0 of dimension n-d. Choose a uniformly random linear extension X_L of X_0 to L. Put H_i=(X_L+A_i)L and H_i^perp={y in W*: y(H_i)=0}. For every v in L minus L_0, the value X_L(v) is uniform in W. Since no nonzero vector in L_0 is killed by any shift, the union bound gives

    Pr(some (X_L+A_i)|L noninjective) <= s q^(-d) <= 1/4.    (2)

We bound the probability that the subspaces H_i^perp do not form a direct sum, without conditioning on (2). If there is a nontrivial relation, choose one with the smallest number of participating subspaces: a subset S of size h>=2 and nonzero vectors y_i in H_i^perp, i in S, with sum_i y_i=0. In a minimal relation the first h-1 vectors (in a fixed order of S) are linearly independent. Indeed any proper subcollection with a nontrivial relation, after absorbing its nonzero coefficients into the y_i, would contradict minimality. The final vector y_h equals minus their sum.

Set T_i=((X_0+A_i)L_0)^perp, of dimension n-d_0. Necessarily y_i in T_i for i<h. Compatibility of the equations y_i X_L|L = -y_i A_i|L requires

    sum_{i<h} y_i (A_i-A_h)|L = 0.                      (3)

For any one index i<h, the linear map from T_i to L* taking y to y(A_i-A_h)|L has rank at least rho-d_0-d, where rho is the minimum pairwise rank in (1). Indeed restricting the original dual map to a codimension-d_0 subspace can lose at most d_0 rank, and restricting the resulting covector to L can lose at most d. Thus the number of ordered tuples of y_i in their T_i satisfying (3) is at most

    q^((n-d_0)(h-1) - rho + d_0 + d).

This bound includes inadmissible or dependent tuples and so is an upper bound on the candidate minimal relations. For each linearly independent tuple, the probability of satisfying the h-1 sets of linear equations on the n-d-d_0 extra domain basis vectors is exactly q^(-(n-d-d_0)(h-1)); the remaining equation follows from (3). Therefore the expected number of admissible relations of this fixed index subset is at most q^(dh+d_0-rho). Summing over subsets, the failure probability is at most

    q^(d_0-rho) (1+q^d)^s
      <= q^(d_0-rho+m(d+1)) <= q^(-2) <= 1/4.            (4)

When s=1 there is no nontrivial relation. By (2),(4), with positive probability all H_i have dimension n-d and their d-dimensional annihilators form a direct sum.

Fix such X_L and a complement of L with basis v_1,...,v_d. For each i choose a basis y_{i,1},...,y_{i,d} of H_i^perp. Prescribe the extension on every v_b by

    y_{i,a}(X(v_b)+A_i(v_b)) = delta_ab

for all i,a. The covectors y_{i,a} are jointly independent, so each system is solvable. The shifted map is an isomorphism on the first n-d domain dimensions to H_i, and the final d images project to a basis of W/H_i. It is therefore invertible. QED.

In particular for unconditioned maps, pairwise ranks >=m(ceil(log_q(4m))+1)+2 suffice directly, with no cluster argument.

## 3. Adaptive cluster merging

Fix the m given shifts. Initially place each in its own cluster and let R=0. Maintain a tree of selected shift-difference edges in every cluster, with R the sum of ranks of all selected edges. If two shifts in different clusters have difference rank <=2R+K, join their clusters by this edge and replace R by the sum including its rank. Otherwise stop. Every merge obeys R_new<=3R+K. There are at most m-1 merges, so at termination

    R <= K(3^(m-1)-1)/2.                                 (5)

Distinct clusters, if any, have all cross differences of rank >2R+K. In each cluster c choose a representative A_c. Let W_c be the sum of images of its tree-edge differences, and let T be the intersection of kernels of all selected edge differences across all clusters. Every intra-cluster difference D=A_i-A_c maps V into W_c and kills T, by telescoping along the tree. Moreover

    sum_c dim W_c <= R,   codim T <= R.                   (6)

We prescribe a common partial map on a subspace L_0 of T of dimension d_0=sum_c dim W_c. For each c choose a basis z_{c,a} of W_c and choose independent vectors v_{c,a} in T, in any sequential order, prescribing

    X_0(v_{c,a}) = -A_c(v_{c,a})+z_{c,a}.                 (7)

In selecting the next vector for cluster c, exclude the span of previously selected vectors. Its relative size in T is at most q^(2R-n). For every cluster e!=c, also exclude v for which

    (A_e-A_c)(v)+z_{c,a}

belongs to W_e plus the span of previously chosen shifted images from clusters other than e. This target subspace has dimension <=d_0<=R. The rank of (A_e-A_c)|T is at least rho-R, where rho>2R+K. The forbidden set has relative size at most q^(2R-rho)<q^(-K). The domain-span exclusion is at most q^(-K), because n>=K 3^(m-1)+d>=2R+K. There are at most m exclusions, so their union has relative size <=m q^(-K)<1. Choices are possible.

For every representative e, images of its own selected vectors form a basis of W_e, and all other images are independent modulo W_e by construction. Thus X_0+A_e is injective on L_0. If there are multiple representatives, their pairwise ranks exceed 2R+K>=d_0+m(d+1)+2, and n>=d_0+d. Section 2 gives an extension X making all representatives Y_c=X+A_c invertible (one representative is trivial).

For a shift in cluster c, put D=A_i-A_c and L_c=span{v_{c,a}}. Since Y_c L_c=W_c and L_c<=T,

    im(Y_c^(-1)D) <= Y_c^(-1) W_c = L_c <= T <= ker D.

Consequently (Y_c^(-1)D)^2=0 and I+Y_c^(-1)D is invertible. Thus X+A_i is invertible for every original shift, completing the proof.

The recurrence tracks actual selected edge ranks, not a uniform threshold times m. This is what replaces the previous superexponential threshold with K*3^(m-1)+d. Since K=O_q(m log m), selecting m=floor(log_3 n-C log log n) for a sufficiently large absolute C yields the stated logarithmic lower bound. The proof is entirely analytic.

## 4. Common-pivot monotonicity

Assume the property for m shifts holds in dimension n-1, and m<=n. Given A_1,...,A_m on n-dimensional spaces, choose any nonzero v in the domain. The m-1 vectors (A_i-A_1)v span a proper subspace of the target. Choose a nonzero covector y annihilating this span. Extend v to a domain basis and choose a target basis whose first-coordinate covector is y. All A_i then have the same (1,1) entry a. Choose X's first scalar entry to be 1-a, so every shifted matrix has (1,1) entry 1. Choose the rest of the first row and first column of X arbitrarily. Writing X's unknown bottom-right block as B, the Schur complement of this pivot in X+A_i is B+C_i for some fixed (n-1) by (n-1) matrix C_i. By the assumed property choose B so every Schur complement is invertible. All X+A_i are invertible. QED.

In the binary case c(n-1)<=n by the known upper construction, so taking m=c(n-1)-1 yields c(n)>=c(n-1). In particular the dimension-four exact computational result proves common invertible translates for four shifts in every larger dimension as well.

## 5. Relation to open problem and inversion application

The original MO 495323 (2025-05-28) asks whether c(n)=n+1. Handelman's 2026-09-12 answer (515166) records three-shift validity for n>=3 and reports an unverified computational claim at n=4. The present results provide a substantially stronger general lower bound and a rigorous reproducible finite-four result, not a complete solution of the original. The proof of the earlier conditional asymptotic independence of invertibility for high-rank differences remains useful independently of this improved existence argument. Full source and wider literature priority comparison still pending.

In [the inversion-diameter companion](../../inversion-diameter-blowups/im-results/eventual-bipartite-two-agent29.md), the eventual threshold B_m may now be replaced by K*3^(m-1)+d. If the contracted short-path multigraph has an ordering with at most four incident paths to earlier components, the exact four-shift result gives d_t<=2t for every t>=4, regardless of the graph's order. No original verified count increment.
