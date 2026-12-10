# Soft-trimmed star switching for weighted and mixed-size matchings

Agent 27, 10 December 2026. **Author-level extension of the sharp lower half of Lee Q9.1; not a new original solution.** This note replaces hard trimming by an exact soft degree subtraction, proves a finite lower bound on mean vacancy without any regularity or pressure input, and extends the capped-score theorem to weighted hypergraphs of mixed bounded edge sizes. The original upper-variance question remains open.

## 1. Setting and finite mean theorem

Let H be any finite hypergraph on n>0 vertices with positive real edge weights w_e, edge sizes 2<=|e|<=K, and finitely many types i of fixed size k_i (distinct labels may be retained even on coincident edges). Sample a matching with probability proportional to the product of its edge weights; unmatched vertices have weight one. Thus any uniform edge activity is absorbed into w_e. Let U count vacant vertices, S be the vacant set, and q=EU/n. Write D_i=max_v sum_{e of type i through v} w_e and C=max_{u!=v} sum_{e through u,v} w_e, the absolute weighted pair-codegree including all types. Omit empty types. For a base matching M, let F(M) be its addable edges, D_{i,v}(M) their type-i weighted degree and D_v(M)=sum_i D_{i,v}(M). All these are zero at covered vertices.

**Finite theorem (one uniform size k).** For any nonempty weighted k-uniform H, not necessarily regular or linear, with maximum weighted degree D and weighted pair-codegree C,

    EU/n >= 1 / [D^(1/k) + 1 + k(k-1)^2 C].                    (1)

In particular an unweighted linear k-graph of maximum degree d at activity lambda has

    EU/n >= p/[1+(1+k(k-1)^2 lambda)p],  p=(lambda d)^(-1/k).

This supplies the lower mean asymptotic independently of the pressure theorem, uniformly in order, and with an O(p^2) absolute deficit at fixed compact activities. No minimum degree is required. The upper mean asymptotic still uses independent input.

**Asymptotic theorem (mixed sizes).** Consider a family with bounded K and bounded number of types, and let p>0 solve sum_i D_i p^(k_i)=1. Assume p->0, Cp->0, and

    EU/n=(1+o(1))p,
    k_i E X_i/n=D_i p^(k_i)+o(1) for every i,                  (2)

where X_i is the number of occupied edges of type i. The error in the second condition is absolute, not relative; rare types are allowed. Then, uniformly whenever these assumptions hold uniformly,

    E sum_{v in S}|p D_v-1|=o(np),
    Var U >= (1-o(1))np.                                      (3)

For one uniform size, the type condition follows automatically from EU~np. This proves sharp lower variance for every weighted low-codegree family with the mean asymptotic, in particular regular unweighted nonlinear k-graphs of maximum pair-codegree <=D^gamma for fixed gamma<1/k, by the frozen verified A81 pressure/mean theorem. It also applies to the near-regular linear mean theorem of A6 (conditional on its review) and the A9 mixed-size pressure class (Section 5).

## 2. Weighted switching and exact soft subtraction

For an occupied edge e of type i, and each r=k_i-1 subset I of its vertices, choose one edge f_v through each v in I with all its other vertices vacant. Require the f_v to be pairwise disjoint; weight the choice by product_v w_{f_v}. Deleting e and inserting all f_v produces a matching M' in which e has exactly one vacant vertex, and every other vertex belongs to a distinct occupied edge meeting e only at that vertex. The original M and every chosen f_v are reconstructed uniquely from M' and the marked e. This is an injection into all pairs M',e of type i with exactly one vacancy, not necessarily onto in a nonlinear or mixed-size hypergraph. The Gibbs weight ratio is product_v w_{f_v}/w_e, so the expected weighted count P_i of forward switches satisfies

    E P_i <= E sum_{e type i with exactly one vacancy} w_e <= D_i EU.       (4)

Weights in (4) are essential: each reverse choice carries the weight w_e of the central edge. No additional factor of activity is present because activities are already absorbed.

Put B=(K-1)^2 C. On removing an occupied e, obtain a base matching N in which e is addable. At a pivot v in e, all alternative addable edges through v that meet e at another vertex have total weight at most (K-1)C. Their exclusion leaves the list of almost-vacant choices. Choose pivots in any fixed order. After j-1 successful choices, each previous chosen edge has at most K-1 vacant vertices, so excluding all edges through the next pivot that meet those previous edges loses at most (j-1)(K-1)C additional weight. Since j<=r<=K-1, the total excluded weight from the original degree is at most B. For each partial sequence the remaining admissible weight is therefore at least (D_v(N)-B)_+. Multiplying these lower bounds inductively gives

    sum over disjoint choices product_v w_{f_v} >= product_{v in I}(D_v(N)-B)_+.

This works with arbitrary real nonnegative weights, including zero product when a lower bound is zero; it uses only the codegree bound. Single insertion of e into N changes Gibbs weight by w_e. Thus (4) implies the exact product bound

    E sum_{e in F_i} w_e sum_{I subset e, |I|=k_i-1} product_{v in I}(D_v-B)_+ <= D_i EU.  (5)

Now soft-trim every addable edge, without deleting any fixed threshold of vertices:

    s(x)=(1-B/x)_+ for x>0, s(0)=0,
    w_e^*=w_e product_{v in e} s(D_v),
    D_{i,v}^*=sum_{e in F_i through v} w_e^*, D_v^*=sum_i D_{i,v}^*.

Then D_v^*<=D_v s(D_v)=(D_v-B)_+. Also, by 1-product s_v<=sum(1-s_v), the total removed weighted edge mass is at most

    sum_{e in F}(w_e-w_e^*) <= sum_{v in S} D_v(1-s(D_v)) <= B U.           (6)

Consequently, if T_i=E sum_{e in F_i} w_e^* sum_{|I|=k_i-1} product_{v in I} D_v^*, then T_i<=D_i EU exactly. This avoids the multiplicative high-degree collision error of hard trimming and costs only O(C EU) edge mass, not O(sqrt(Ca) EU).

Let m_i=E sum_v D_{i,v}^*, m=sum_i m_i, and a_*=m/EU. By exact single insertion E sum_{e in F_i}w_e=E X_i, hence

    n-EU-K B EU <= m <= n-EU.                                  (7)

For m>0 put alpha_i=m_i/m and let P be the probability on vacant pairs (M,v) with density P(M)/EU. For each m_i>0 let Q_i have density D_{i,v}^*/(m_i/EU) with respect to P, and Q=sum_i alpha_i Q_i, density D_v^*/a_*. Sample a base edge of type i with weight P(M) w_e^* (normalized by its total mass) and a uniformly ordered (k_i-1)-tuple of distinct vertices of it. Every coordinate has law Q_i, and the expected product of the total soft degrees is T_i/m_i. Jensen for log, applied to this finite positive distribution, gives

    exp[(k_i-1) E_{Q_i} log D_v^*] <= T_i/m_i <= D_i EU/m_i.   (8)

Therefore, writing K_i=E_{Q_i} log(D_v^*/a_*),

    (k_i-1) K_i <= log[D_i/(alpha_i a_*^(k_i))].                (9)

No Q_i is used if m_i=0. Terms of weight zero are omitted.

For one type, Q=Q_i and K_i=KL(Q||P)>=0. Equation (9) implies a_*<=D^(1/k). By (7), n-EU-k B EU<=D^(1/k) EU, proving (1). When m=0, (7) alone gives the same inequality. This elementary finite proof needs neither asymptotic regularity nor an estimate on any higher vacancy moment.

## 3. Weighted incidence stability

Under (2), a_*=(1+o(1))/p by (7) and Cp->0. Also alpha_i=D_i p^(k_i)+o(1), because total trim loss of type-i incidence is at most K B EU=o(n), and m~n. Put beta_i=D_i/a_*^(k_i); then sum_i |beta_i-alpha_i|=o(1), even for vanishing type proportions (the number of types is bounded). From (9),

    0 <= KL(Q||P)=sum_i alpha_i K_i
       <= sum_{alpha_i>0} [alpha_i/(k_i-1)] log(beta_i/alpha_i)
       <= sum_i (beta_i-alpha_i)_+ = o(1).                      (10)

The last inequality discards negative terms and uses log x<=x-1 on positive ones. It does not divide a vanishing alpha_i into an o(1) error. Pinsker gives E_P |D_v^*/a_*-1|=o(1). From (6)-(7), E_P(D_v-D_v^*)<=K B=o(1/p), so

    E_P |p D_v-1|=o(1).

This is the first assertion of (3). In particular E sum_{v in S}(D_v-1/p)_+=o(n). The same insertion-at-a-vertex identity E D_v=1-P(v vacant) yields averaged absolute marginal vacancy regularity sum_v |P(v vacant)-p|=o(np).

**Quantitative uniform-size refinement.** For one type let q=EU/n, a=1/p and b=1+kB. When q/p->1 and Cp->0, (7),(9) give

    p a_* >= p/q-bp,  p a_*<=1,
    KL(Q||P) <= [k/(k-1)] log(1/(p a_*)).

Thus with delta=|q/p-1|+bp tending to zero, E_P |p D_v-1|=O_k(sqrt(delta)); the soft trimming cost is O(Cp), and the ratio a_*p differs from one by O(delta). This replaces the earlier hard-trim error O(sqrt(Cp)) inside the entropy bound with O(Cp). The proof below consequently gives Var U >= (1-O_k(sqrt(delta)))np (all sufficiently small delta). This is a finite quantitative reduction to the error in the actual mean, not a differentiation of its asymptotic.

## 4. General weighted reversible score and sharp lower variance

Set a=1/p, g(x)=a/max(a,x), c_e(M)=product_{v in e} g(D_v(M)), w_e^c=w_e c_e. Define W_v=sum_{e addable through v}w_e^c, W=sum_{e addable} w_e^c, R=sum_{e in M}c_e(M-e), and Y=W-R. Every W_v<=a, and the total lost weighted mass is <=sum_v(D_v-a)_+. By (3)'s already-proved degree statement and insertion,

    E sum_{e in M} |e| c_e(M-e)
      = E sum_{e addable}|e| w_e^c = n-EU-o(n)=(1-o(1))n.      (11)

For all test functions f on matchings, exact weighted insertion yields

    E[Y f(M)] = E sum_{e in M} c_e(M-e)[f(M-e)-f(M)].           (12)

Thus EY=0 and Cov(U,Y)=the left side of (11). The finite square expansion, with ordered pair sums and overlap including equality, is

    E Y^2 = E sum_{e addable} w_e c_e^2
          + E sum_{e,f addable, e intersects f} w_e^c w_f^c
          + E sum_{e,f addable, disjoint} w_e w_f
                [c_e(M+f)-c_e(M)] [c_f(M+e)-c_f(M)].            (13)

The diagonal of R^2 gives the first term after removing one occupied edge. Removing two distinct occupied edges gives w_e w_f c_e(M+f)c_f(M+e); removing the marked occupied f from WR gives w_e w_f c_e(M+f)c_f(M). Symmetrizing the latter cross term produces the product of differences after combining with the disjoint term of W^2. The remaining overlap sum is unchanged. This is valid for arbitrary positive edge weights and cap factors (not only the special cap).

The first term is at most E sum_i X_i<=n/2. For the overlap term, charge each pair to a common vertex and use W_v<=a:

    E sum_{overlap} w_e^c w_f^c <= E sum_v W_v^2
      <= a E sum_v W_v <= a(n-EU) <= n/p.                      (14)

For disjoint e,f let m_{ef}=sum_{h addable meeting both e,f} w_h. Pair-codegree gives m_{ef}<=K^2 C. The weighted degree removed at a vertex v in e when f is inserted is nonnegative, at most m_{ef}, and e remains addable. Thus the product of cap ratios is at most (1+m_{ef}/a)^K; since C/a=Cp->0, for all large members of the family

    0 <= c_e(M+f)-c_e(M) <= O_K(m_{ef}/a)c_e(M).

In particular both changes vanish when m_{ef}=0. Hence the disjoint sum in (13) is at most

    O_K(1/a^2) sum_{e,f disjoint} w_e^c w_f^c m_{ef}^2
    <= O_K(C/a^2) sum_{h addable} w_h (sum_{e addable meeting h}w_e^c)^2
    <= O_K(C) sum_{h addable}w_h.

We used m_{ef}^2<=K^2 C m_{ef}, then charged to h, and sum_{e meeting h}w_e^c<=sum_{v in h}W_v<=K a. Its expectation is O_K(C n)=o(n/p), including cases where C is unbounded. Combining (11)-(14), EY^2<=(1+o(1))n/p, so Cauchy-Schwarz proves Var U>=(1-o(1))np. In the quantitative one-type assertion the cap loss in (11) is O(n sqrt(delta)), and (13)-(14) give EY^2<=(1+O_K(p+Cp))n/p; both are bounded by the stated O(sqrt(delta)) error. No uniformity of edge weights or absence of parallel labels was needed beyond the absolute weighted codegree.

## 5. Mixed-size pressure corollary and activity-averaged normal law

The [A9 mixed-size weighted pressure manuscript](../../lee-order-uniform-hypergraph-vacancy/im-results/typed-weighted-pressure-agent9.md), blob 17c0fa0c6cf3cf3a3f6786d2b58284b1973ca14d, proves for fixed sizes/types and weighted maximum degrees D_i, pair-codegrees C_i, relative average degree deficits delta_i, rho solving sum_i D_i rho^(k_i)=1, and z in positive compact intervals,

    log Z(z)= n[-log rho - sum_i (k_i-1) D_i rho^(k_i)/k_i] + n z rho + o(n rho).

Here Z(z)=sum_M z^U product w_e. Its hypotheses are rho->0; C_i log^2(1/rho)->0 for k_i=2; C_i rho log^4(1/rho)->0 for k_i=3; C_i rho->0 for k_i>=4; and (sum_i D_i rho^(k_i) delta_i) log(1/rho)=o(rho). A9 gives EU~n z rho. This manuscript is an author-level companion pending independent review; the following is a conditional corollary of that exact theorem, not a new verified original.

We also need the type fractions in (2). Tilt one type j by multiplying its weights by exp(t) for t in a fixed small interval. The same hypotheses remain uniform: rho_t/rho is bounded above/below by constants, each D_i rho^(k_i) changes by bounded factors, and all codegree/degree-deficit conditions persist. Let b_i(t)=D_i(t) rho_t^(k_i), so sum b_i=1. The derivative of rho_t satisfies rho_t'/rho_t=-b_j/sum_i k_i b_i. Differentiating the leading pressure function

    f(t)=-log rho_t - sum_i (k_i-1)b_i(t)/k_i

gives f'(t)=b_j(t)/k_j; its derivative is bounded uniformly because b_i are in [0,1] and the k_i are bounded. The pressure divided by n differs from f(t) by O(rho)+o(rho) uniformly. Convex secants of the log-partition function (not differentiation of its error) then give k_j E X_j/n=b_j(0)+o(1) uniformly. This works even if a type's b_j tends to zero. At monomer activity z, absorb z into each edge weight as w_e z^(-k_i); then p=z rho exactly, D_i' p^(k_i)=b_i(0), C'<=sum_i z^(-k_i) C_i and C'p->0. Thus (2)-(3) hold throughout every compact positive z interval for this pressure class.

As t=log z varies, mu_t=n e^t rho, h_t=EU/mu_t, V_t=Var U/mu_t satisfy h_t'=V_t-h_t. Uniform mean plus the pointwise lower theorem implies integral_J |V_t-1| dt->0 on compact intervals. Since n p->infinity (choose a type i with D_i p^(k_i) bounded below, and use (k_i-1)D_i <=(n-1)C), the same score argument as in the original capped-star manuscript gives a CLT in activity measure. For completeness put Z_t=(U-EU)/sqrt(mu_t), S_t=sqrt(mu_t)Y/c_t with c_t=E sum_{e in M}|e|c_e(M-e)~n. Then E Z_t S_t=1, E S_t^2<=1+o(1), and E(Z_t-S_t)^2=V_t+E S_t^2-2 tends to zero in L1(J). By (12) and Taylor, E[S_t f(Z_t)]=E f'(Z_t)+o(1)||f'||+O_K(mu_t^(-1/2))||f''||: the weighted occupied-incidence sum is at most n-U and its expectation is n-o(n), so its normalization by c_t tends to one in L1. Taking characteristic functions proves the activity-measure Gaussian law, and the Gaussian law along any sequence where V_t->1. No pointwise upper or CLT at every specified activity is claimed.

## 6. Reproduction and status

The [exact rational checker](../sims/check_weighted_capped27.py) exercises the weighted injection inequality, soft trimming, finite mean bound, and state-dependent square expansion on small weighted mixed-size (including nonlinear) examples: 1,342 matching states, five instances, three cap levels, nonzero soft trim, strict reverse injection and nonzero cross term all exercised. The analytic entropy and asymptotic arguments require independent review. This extends, rather than replaces, the exact frozen linear proof c1b6ea1947230fd9764770eb5e134e7d723242de. No new original-problem count. The finite mean inequality (1) is independent of all pressure inputs; novelty relative to older mean bounds is not cleared. The mixed-size application depends on the exact A9 pressure theorem above; the weighted lower theorem itself needs only (2). The pointwise upper obstruction is unchanged: local typical degree regularity does not control the orthogonal centered vacancy fluctuation at every activity.
