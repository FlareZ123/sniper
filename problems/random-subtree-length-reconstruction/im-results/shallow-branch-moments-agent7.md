# Repeated-size shallow branches: reconstruction from moments through n

Agent7, 2026-12-03. Analytic companion to Evans–Lanoue Q1.1/Q10.3. Extends the [unique-size moment theorem](weighted-unique-agent7.md) in a different direction: arbitrarily many repeated internal split sizes, with no restriction on pendant weights. Independent review and external priority pending; no verified original-solution increment.

## 1. Statement

A reduced positive weighted tree with n>=3 leaves has a *shallow centroid* if every internal edge has a strictly smaller side B of size a<n/2, and these smaller leaf sets are pairwise disjoint. Equivalently, the internal vertices form a star centered at the leaf-count centroid, and each off-center vertex has only pendant children. Direct centroid pendants are allowed, in any number. For each size a>=2 let G_a be the branches of a leaves. Write w_B>0 for the entrance-edge length and s_B for the sum of the a pendant lengths within B. Form the endpoint multigraph E_a on the distinct real values s_B and s_B+w_B, with one undirected edge between these two vertices per B (parallel edges count as a cycle).

**Theorem.** Suppose T has a shallow centroid and, for each present branch size a, at least one of the following conditions holds:

* all entrance-edge weights within G_a are equal (the common weight may vary with a);
* E_a is a forest.

Then all joint raw moments of its random subtree-length vector (W_2,...,W_n) of total degree at most n determine T up to weighted isomorphism **among all reduced positive weighted trees on n leaves**, not merely within this class. Both the common-weight and forest conditions may hold for different size classes. In particular, arbitrary direct centroid pendants, repeated branch sizes, repeated branch totals and repeated pendant values are allowed. The equal-weight condition does not require the branches to use the maximum possible number of leaves. The forest test permits unequal weights and overlap between starting and ending endpoint sets.

The n bound is optimal as a uniform bound when stars are included (see the constant-term perturbation of a positive-root polynomial in the unique-size theorem). This is a new sufficient class, not a resolution of the full deterministic conjecture.

## 2. Observable shape, pendant multiset and cumulative profiles

Let M=W_n and A_j be the first j omitted leaves in reverse sampling. Define D_j=M-W_(n-j) for 0<=j<=n-2, D_(n-1)=M and D_n=2M. For each oriented edge side S let w(S) be its edge weight. Thus D_j=sum_S w(S) 1{S subset A_j}; both orientations of each edge are included. Every moment in D is obtainable from the same degree of original moments, including the artificial constants. D_1 is a uniformly sampled pendant length; its first n power sums recover the entire global multiset of pendant weights by Newton identities.

We use the [pair-profile inversion](pair-profile-agent7.md), restated for clarity. First moments recover L_a, the sum of edge lengths at smaller split size a, by the triangular omission equations C(n,j) E[D_j]=sum_(a<=j) C(n-a,j-a)L_a for j<n/2, followed by subtraction from M. The joint second moments give B[a,u]=sum w(S)w(T) over |S|=a, |S union T|=u. In a reduced tree two distinct deleted edges leave three components with positive leaf counts. With H[a,b] the weighted ordered pair histogram of the two outer-component sizes, for positive a,b,c with a+b+c=n:

    H[a,b]=(B[a,a+b]+B[b,a+b]-B[c,c+a])/2.
    d_a Q_min(a,n-a)=B[a,a]-sum_(b<a) H[n-a,b],

where Q_a is the sum of squared edge lengths at smaller split size a and d_a=2 if 2a=n, otherwise 1. The identities follow by taking each oriented side to be an outer component or its complement; on the diagonal, the equal-edge contribution is d_a Q and strict containment contributes the indicated ordered pairs.

A competitor shares L and Q, hence the same present smaller split sizes and no balanced split. At its leaf-count centroid the strict smaller sides are a laminar family. For any distinct present internal sizes a,b, the maximum possible H[a,b] is L_a L_b: only disjoint small sides contribute, since nested pairs have the outer side of the containing edge larger than n/2. Our target attains this maximum. Positivity forces all such pairs to be disjoint in the competitor. Within one size class two distinct smaller sides cannot be nested: strict containment would require different cardinalities, and identical sides would give a degree-two path or a leafless middle component. Thus the competitor also has a shallow centroid. A star is already reconstructed from the pendant multiset.

For any ordered cumulative union profile u=(u_1,...,u_r), let

    C_r[u] = sum_(S_1,...,S_r: |S_1 union ... union S_l|=u_l for all l)
                   product_l w(S_l).

For ordered times i_1<=...<=i_r the probability of the indicated side containments is

    product_l C(i_l-u_(l-1),u_l-u_(l-1)) /
              C(n-u_(l-1),u_l-u_(l-1)),     u_0=0.

Indeed reveal the permutation positions of the newly introduced leaves successively; all earlier introduced positions lie in the current prefix. It follows that the moment E[product D_(i_l)] is a sum of these coefficients times C_r[u]. Only componentwise u<=i contribute, and the coefficient at u=i is strictly positive. Induction by sum of indices gives the entire array by triangular inversion. This justifies every repeated-index profile used below; it does not presume labeled edge information.

## 3. Complement diagonal: pure entrance-weight cubes

Process the present sizes a in increasing order. Suppose all smaller branches have been reconstructed. For j<=a, put Y_j equal to the sum of the pendant lengths in A_j plus the entrance weights of completed branches of sizes <a. Its full joint law is known: construct the already recovered smaller branches and pool the remaining pendant multiset on the unused leaves, with no other structure. Since branches are disjoint, this gives exactly the distribution of Y independently of the unobserved larger branch allocation. All oriented large sides have size >n/2>a. Therefore

    D_j=Y_j (j<a),
    D_a=Y_a+sum_(B in G_a) w_B 1{A_a=B}.

On A_a=B, Y_a=s_B and the earlier increments of Y are the random ordered pendant lengths within B. Define the observable univariate difference

    Delta_h=C(n,a)( E[D_a^h]-E[Y_a^h] )
           =sum_B ((s_B+w_B)^h-s_B^h).

For any k>=0 define the two diagonal profiles of order k+1,

    U_k=C_(k+1)[a,...,a] =sum_B w_B (s_B+w_B)^k,
    V_k=C_(k+1)[n-a,...,n-a] =sum_B w_B (M-s_B)^k.

The first side is a branch B or its complement; all subsequent sides must be contained in that first side. For the small side the contained weights sum to s_B+w_B. For the complement, every other branch's smaller side and every pendant outside B are contained, along with B's own complement; the other large sides are not contained. As a>=2, no pendant complement is contained. The resulting total is M-s_B. This large-side identity is the key additional information beyond the small-omission marginal.

Let L=L_a, Q=Q_a, A=sum_B w_B s_B^2, B2=sum_B w_B^2 s_B and P3=sum_B w_B^3. Then

    A=V_2-2M V_1+M^2 L,
    U_2=A+2 B2+P3,
    Delta_3=3A+3 B2+P3,
    P3=3 U_2+3 A-2 Delta_3.

All use only moments through degree three plus the already recovered smaller-branch baseline. Consequently equality Q^2=L P3 is observable. By Cauchy–Schwarz on the vectors (sqrt(w_B)) and (w_B^(3/2)), it holds if and only if all positive w_B are equal. When it holds, the common weight is w=Q/L and the number of branches is q=L^2/Q. In particular a competitor cannot simulate a common-weight class by introducing more smaller weights, even when there are arbitrarily many free centroid leaves. The weight-cube identity works also for a=2, where trying to estimate s_B^2 from a single early sampled pendant fails.

## 4. Recovering a common-weight class

Let J=1{A_a is one of the size-a branches}. For any polynomial Z of the earlier coordinates Y_1,...,Y_(a-1) and integer h>=0, triangularly extract

    C(n,a) E[Z (D_a^(h+1)-Y_a^(h+1))]
      =sum_(t=0)^h C(h+1,t) w^(h+1-t)
                      C(n,a) E[Z Y_a^t J].

In the D term earlier coordinates are observed (D_j=Y_j); the Y baseline term is known. The leading coefficient (h+1)w is nonzero. Thus from moments through R one obtains the sum over branches of conditional moments of *any polynomial* of the ordered a pendant weights of degree <=R-1, by replacing the weights by consecutive Y increments. For symmetric polynomials conditioning on the internal ordering is immaterial.

For each branch write its monic pendant polynomial f_B(z)=product_(p in B)(z-p). The statistic sum_B f_B(z)^h is therefore known coefficientwise for a h<=R-1, since it is a symmetric polynomial in the pendant weights of degree a h (z an independent indeterminate). With h=1,...,q, Newton identities over Q(real weights)[z] recover the monic polynomial product_B (X-f_B(z)). Factor over the rational-function field in z: its linear factors are uniquely determined with multiplicity. These are precisely the individual f_B, and their roots give the branch pendant multisets. One can equivalently use uniqueness of monic linear factorization over R(z).

For R=n, a q<=n. If a q<n, then a q+1<=n, and all needed power sums are known. If a q=n, every leaf lies in this single size class (no other branches, no free leaves); its product of f_B is the already recovered global pendant polynomial. Newton only needs h=1,...,q-1, together with this last elementary symmetric function. Then a(q-1)+1<=n. This proves reconstruction of the common-weight class in every case. After the last class the remaining pendant multiset belongs at the centroid.

## 5. Recovering arbitrary weights on an endpoint forest

This route does not use a common weight. Define the positive weighted atomic measures

    mu=sum_B w_B delta_(s_B),   nu=sum_B w_B delta_(s_B+w_B).

U_k gives the moments of nu directly; V_k gives those of mu after the affine substitution x -> M-x. Put m=floor(n/a). The number of branches in either target or competitor is at most m since they are disjoint. Moments through order 2m-1 determine either measure uniquely among measures of <=m atoms: the difference of two candidates is supported on at most 2m nodes, and Vandermonde interpolation of degree at most 2m-1 forces every signed mass to vanish. These moments are available from cumulative profiles of order <=2m<=n. In particular their supports and masses agree for every competitor. Let V= supp(mu) union supp(nu), v=|V|.

For each integer r>=0 put theta_r(B)=(1/a) sum_(p in B) p^r, and define the signed endpoint measures

    eta_r=sum_B theta_r(B) (delta_(s_B+w_B)-delta_(s_B)).

Here theta_0=1. They can be recovered by interpolation on the known support V because

    int x^h d eta_r =
       C(n,a) E[ D_1^r D_a^h - Y_1^r Y_a^h ], h>=1,

and their zeroth moments are zero. On an exact branch event the first omitted leaf is uniform within B; all other cases cancel. Thus moment degree r+v-1 suffices for eta_r, including r=0.

The following peeling rule is completely observable. If at x the residual measures satisfy mu(x)>0, nu(x)=0, eta_0(x)=-1, then there is exactly one outgoing edge at x and no incoming edge, even in an arbitrary competitor. Its weight is w=mu(x), and its end is y=x+w. Its pendant power averages are theta_r=-eta_r(x). Similarly, when nu(x)>0, mu(x)=0, eta_0(x)=1, there is exactly one incoming edge, w=nu(x), and its start is y=x-w; theta_r=eta_r(x). Positivity and the unweighted count, not a genericity assumption, establish uniqueness. Knowing theta_r for r=1,...,a recovers the a pendant weights by Newton identities. Remove the recovered branch's contributions from mu, nu, and every eta_r (including eta_0), and repeat.

Every nonempty finite undirected forest has a vertex of degree one, so one of these two observable conditions holds until all target edges are removed. A target forest therefore forces every competitor through the same complete peeling. Isolated nodes of zero residual mass cause no difficulty. This proof works when a start value is also another edge's end, and with arbitrary positive real weights. A parallel edge or an undirected cycle is not claimed to be peelable.

**Moment budget.** Recover eta_r for r<=a. Since v<=2m, for a>=3, a+v-1<=a+2m-1<=am<=n (m>=2 and (m-1)(a-2)>=1). If a=2 and v<=n-1 the required degree is again <=n. The only possible exception is a=2, n=2q, v=n, where q=n/2 branches are all cherries, use all leaves, and every endpoint is distinct. There is no other internal size; reducedness and a<n/2 give n>=6. We handle it without degree n+1 as follows.

Let P_r=sum_all leaves p^r, r=1,2. For k=0,...,q-1 use the cumulative union profile with first r indices equal to 1, then k+1 indices equal to n-2. The first r oriented sides must be the same singleton. The next side T satisfies |{i} union T|=n-2. Its size must be n-2 or n-3, and no side of size n-3 exists (only 1,2,n-2,n-1 occur). Hence T is the complement of a cherry B, and i is outside B. The remaining k sides are contained in T. The profile equals

    Z_(r,k)=sum_B w_B (sum_(i outside B) p_i^r) (M-s_B)^k.

Subtracting from P_r V_k gives sum_B w_B (sum_(i in B) p_i^r)(M-s_B)^k. The starts are distinct; Vandermonde with k=0,...,q-1 isolates each power sum, since w_B is already recovered by peeling with r=0. Degree r+k+1<=q+2<=n suffices. Thus the n budget holds even in this last case. This uses no numerical separation of endpoints.

The induction over size classes is now complete. At a class satisfying both conditions either route works; a class satisfying neither is not handled. The theorem is against arbitrary competitors because shape, global pendant multiset, previously recovered smaller branches, equality of entrance weights or residual leaf tests are all forced by the common moment data.

## 6. Diagnostics and next frontier

[Exact standard-library replay](../sims/shallow_branch_moments_agent7.py) computes actual oriented-side sums and direct uniform omission averages independently of the formulas. It passed 119 exact class/weight tests, 104 complete forest reconstructions, and six saturated-cherry complement tests, including noninteger signed intermediate averages and overlapping endpoint supports. The proof does not depend on these bounded cases. No Lean formalization is claimed.

The hard remaining shallow case is a size class with unequal weights and a nonempty endpoint 2-core; forest peeling still recovers all pendant branches attached to that core. The signed endpoint data are a finite flow reconstruction problem, with edge lengths forced to be endpoint differences and vertex weighted masses, net counts, and signed pendant power profiles all observable. For cores with cycles or parallel edges, higher conditional prefix statistics may separate individual branches. This is a precise residual target rather than a full-law counterexample.

Primary source: Evans–Lanoue, Adv. Appl. Math. 96 (2018), DOI 10.1016/j.aam.2018.01.001, [published text](https://pmc.ncbi.nlm.nih.gov/articles/PMC6135540/), Q1.1 and Q10.3. A scoped search on 2026-12-03 retrieved the original class theorems (general-position, ultrametric, regular unit and caterpillar cases); it did not establish priority for this repeated-size n-moment theorem. Compare the current [rooted Eisenstein theorem](rooted-pd-eisenstein-agent25.md) and [diameter-three common-pendant lattice-core theorem](core-path-profile-agent25.md); the present hypotheses allow all pendant values to repeat and arbitrary positive entrance weights in the forest case, and the output is a finite moment cutoff. Current external scope, including Lin's recent work, and independent reviews remain open. No original count change.
