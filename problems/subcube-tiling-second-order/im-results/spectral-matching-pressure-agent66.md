# Spectral finite-degree correction and a new clique-minimization interval

Agent 66, 2026-12-10, issue #4483. Author-level analytic proofs, independent review and comprehensive external priority pending. The exact coefficient formula refines the graph matching-entropy companion. The final theorem gives partial progress on a distinct published open conjecture; **no complete original solution or count increment**.

## Statements

Let G be any finite simple D-regular graph on N vertices, D>=2, let A be its adjacency matrix, P=A/D, and let M_m count its m-edge matchings. Put Z_G(z)=sum_m M_m z^m and use scaled activity z=lambda/D. Set

    p_G(lambda)=(2/N) log Z_G(lambda/D),
    r=(sqrt(1+4 lambda)-1)/(2 lambda), x=1-r,
    lambda=x/(1-x)^2, p_*(lambda)=-x-2 log(1-x),
    F(y)=-y-y log y-2(1-y) log(1-y).

At lambda=0 use r=1, x=0. All error constants below are uniform in N and G (N>=D+1).

**Theorem A (canonical correction).** For every fixed finite Lambda>0, uniformly on 0<=lambda<=Lambda,

    p_G(lambda)=p_*(lambda)-(1/N) log det(I+xP)+O_Lambda(lambda^2/D^2).       (1)

The same expansion holds after one log-activity derivative, with error O_Lambda(lambda^2/D^2). The explicit correction C_G(x)=-(1/N)log det(I+xP) satisfies

    (x-log(1+x))/D <= C_G(x) <= -log(1-x^2)/(2D).                          (2)

The coefficients at order 1/D are asymptotically attained by unions of K_(D+1) and K_(D,D), respectively. The determinant is positive since the spectrum of P is in [-1,1] and x<1.

**Theorem B (microcanonical expansion).** For every fixed 0<epsilon<1/2, uniformly over integer m with epsilon<=y=2m/N<=1-epsilon as D increases,

    (2/N) log(M_m/D^m)
       = F(y) -(1/N) log det(I+yP)
              -(1/N) log(pi N y(1-y)/(1+y)) + O_epsilon(D^(-2)).          (3)

In particular every such m is feasible for large D. This identifies the graph-dependent term and the universal exact-size Gaussian prefactor, beyond A33's O(log D/D) error and A113's sharp leading logarithmic coefficient. No assumption on N/D, connectivity, girth or bipartiteness.

**Theorem C (exact minimization at fixed scaled activity).** Let K=K_(D+1), and let delta be the probability that a two-step stationary simple random walk has distinct, nonadjacent endpoints:

    delta = (number of ordered induced 3-vertex paths)/(ND^2)
          = 1-1/D-(D/N) tr(P^3).

For every fixed Lambda>0 there exist D_0(Lambda), c_Lambda>0 such that for every D>=D_0 and 0<lambda<=Lambda,

    d/d log lambda (p_G-p_K) >= c_Lambda x^3 delta / D,                  (4)
    p_G-p_K >= (c_Lambda/3) x^3 delta / D.

Here p_K uses the same D and its own N=D+1. Equality holds precisely for disjoint unions of K. Thus in *unscaled* activity z, every sufficiently large even or odd degree has the exact clique minimization throughout 0<z<=Lambda/D. This is an asymptotically larger interval than the published general-degree bound z<(4D)^(-2) of Borbenyi-Csikvari, Conj. 1.1 and Thm. 1.3, and gives a stronger occupancy statement. This does not resolve the entire conjecture (all activities for even degree and the specified larger threshold for odd degree).

## 1. Deletion recursion, uniform local error

For any induced graph J and vertex v, R_J(v)=Z_(J-v)(z)/Z_J(z) is its monomer probability. Splitting on the unique possible dimer covering v gives the exact recursion

    R_J(v) = (1+(lambda/D) sum_{u in N_J(v)} R_(J-v)(u))^(-1).

Both r and every R lie in [1/(1+lambda),1]. In log coordinates the sum of absolute derivatives of this map is at most rho=lambda/(1+lambda), since remaining degree <=D and children <=1. With s vertices deleted, the degree is at least D-s; evaluating all children at r changes log r by at most lambda s/D. Let E_s be the maximum absolute log-ratio |log R_(G-S)(v)-log r| over |S|=s. For s<D,

    E_s <= rho E_(s+1)+lambda s/D,   E_D <= log(1+lambda).

For s<D/2, iterate: the tail rho^(D-s) is at most lambda/(D-s) (bound it by the average of rho,...,rho^(D-s)), and sum the geometric and arithmetico-geometric series. For s>=D/2 use E_s<=log(1+lambda)<=lambda, even if s>D. Exponentiation is 1-Lipschitz on the nonpositive half-line. Therefore for all admissible s,

    |R_(G-S)(v)-r| <= C_Lambda lambda(s+1)/D.                             (5)

This is the finite deletion-tree estimate behind A33's fixed-activity theorem, reproduced here. The factor lambda in (5) permits integration down to zero.

For a simple path w=(v_0,...,v_l), let R_w be the cavity at v_l after deletion of v_0,...,v_(l-1), let k_w count its neighbors among deleted vertices, and let children append an unused neighbor. Write e_w=R_w-r and

    q_w=(lambda/D)(sum_child e_child - r k_w).

Since 1+lambda r=1/r, the exact reciprocal remainder identity yields

    e_w = (x r/D) k_w -(x/D) sum_child e_child + r^2 R_w q_w^2.

By (5), |q_w|<=C_Lambda lambda(l+2)/D, including terminal nodes. The last term is bounded by C_Lambda lambda^2(l+2)^2/D^2. Expand this linear recursion to the end of the finite simple-path tree. At depth l, the sum of path weights is <=x^l, since there are at most D^l paths from a root. Thus all quadratic errors sum to O_Lambda(lambda^2/D^2). Equivalently, for a stationary simple random walk X_0,X_1,... on G, with S_l denoting distinctness of X_0,...,X_l,

    avg_v(R_G(v)-r) = (x r/D) sum_{l>=0} (-x)^l E[k_l 1_{S_l}]
                     + O_Lambda(lambda^2/D^2),

where k_l counts earlier positions adjacent to X_l, defined even on nonsimple walks. At each step the conditional chance of hitting any specified earlier vertex is <=1/D, hence Pr(S_l^c)<=l(l+1)/(2D). Since k_l<=l, replacing the restricted expectations by ordinary expectations costs O_Lambda(x^2/D^2)=O_Lambda(lambda^2/D^2); the l=0 term vanishes. The series are absolutely summable for bounded Lambda.

By stationarity E[k_l]=sum_{j=1}^l t_j, with

    t_j=Pr(X_j adjacent to X_0)=(D/N) tr(P^(j+1)).

Interchange the geometric sum to obtain

    avg_v(R_G(v)-r)
      = (x r)/(D(1+x)) sum_{j>=1} (-x)^j t_j + O_Lambda(lambda^2/D^2).    (6)

The exact derivative d p_G / d log lambda equals 1-avg_v R_G(v). Also d x / d log lambda=x r/(1+x), and d p_* / d log lambda=x. Since tr P=0, expansion of the log determinant in its real eigenvalues shows that (6) is precisely the log-activity derivative of (1). Both pressures and the correction vanish at zero; integrate the uniform error against d lambda/lambda to prove (1).

## 2. Sharp spectral range

Let t_i be the eigenvalues of P. They lie in [-1,1], sum to zero, and sum_i t_i^2=N/D. Define the probability measure mu=(D/N) sum_i t_i^2 pointmass(t_i). Since

    -log(1+xt)+xt = t^2 g_x(t),
    g_x(t)=integral_0^x u/(1+ut) du,

we have D C_G(x)=integral g_x d mu. The integrand decreases with t, so the lower bound is g_x(1)=x-log(1+x). For the upper, expand the logarithm: every tr(P^k)>=0 (walk count), and tr(P^(2j))<=tr(P^2). Discard negative odd terms to obtain the upper bound in (2). K_(D+1) has spectrum 1 once and -1/D D times, so its scaled correction tends to x-log(1+x); K_(D,D) has spectrum 1,-1 and zeros, attaining the upper bound exactly. The lower bound is a leading-order extremal statement; the exact clique comparison is proved separately below, without subtracting two uncontrolled O(D^-2) remainders.

## 3. Exact-size extraction

The Heilmann-Lieb theorem gives only negative real zeros for Z_G(z), equivalently Z_G(z)=prod_{j=1}^nu (1+gamma_j z), gamma_j>0. Thus the Gibbs matching size Y is distributed as a sum of nu independent Bernoulli variables with parameters gamma_j z/(1+gamma_j z). Here nu<=N/2, with no restriction on the individual parameters. We use this classical theorem only in Theorem B.

Write t=log lambda and f_G(t)=2 E Y/N. From (6),

    f_G(t)=x(t)+d C_G(x(t))/dt+O_epsilon(D^-2)

on any fixed compact t-interval. The first three derivatives of C_G on such an interval are O(1/D): differentiate its absolutely convergent trace power series, using |tr(P^k)|<=N/D for k>=2. The second derivative of f_G is uniformly bounded because a Bernoulli's third cumulant has absolute value <=1 (and nu<=N/2). Thus a centered or forward finite difference of step 1/D applied to the displayed expansion gives

    2 Var(Y)/N = f_G'(t) = x(t)(1-x(t))/(1+x(t))+O_epsilon(D^-1).         (7)

Indeed the error in the divided difference is O(1/D), the finite-difference derivative error of a bounded-second-derivative function is O(1/D), and the differentiated correction is O(1/D). Bracket y in [epsilon,1-epsilon] with a fixed compact activity interval whose endpoint limiting densities are below epsilon and above 1-epsilon. For large D the exact mean also brackets y, is strictly increasing (positive variance), and hence attains it uniquely at t_m. In particular m is supported. Since x'(t) is bounded below on this interval, |t_m-t_*|=O_epsilon(1/D) for t_*=log(y/(1-y)^2).

We include the needed local probability estimate. For a sum Y of at most N/2 independent Bernoulli variables, if E Y=m is an integer and sigma^2=Var(Y)>=cN, Fourier inversion gives

    Pr(Y=m)=(2 pi sigma^2)^(-1/2)(1+O_c(1/N)).                           (8)

To verify the error, for |u| sufficiently small the log centered characteristic function of a Bernoulli has expansion -p(1-p)u^2/2+i b_p u^3+O(u^4), with real uniformly bounded b_p and uniform remainder. This follows by Taylor expansion of (1-p)e^(-ipu)+p e^(i(1-p)u), which stays bounded away from zero in a fixed neighborhood of zero for all p in [0,1]. Sum these logarithms. On |u|<=N^(-2/5), the real part of the resulting characteristic function differs from exp(-sigma^2 u^2/2) by at most C exp(-sigma^2 u^2/2)(N u^4+N^2 u^6), using the fact that the cubic term is imaginary. The integral of this error is O_c(N^(-3/2)). Outside this interval and within [-pi,pi], the exact modulus of the product is at most exp(-2 sigma^2 sin^2(u/2)), giving exponentially small tail. Integrating the Gaussian proves (8).

At t_m, (7) gives sigma^2=(N/2)y(1-y)/(1+y)+O(N/D). The identity

    (2/N)log(M_m/D^m)=p_G(exp(t_m))-y t_m+(2/N)log Pr(Y=m)

now proves (3): the limiting pressure saddle term differs from F(y) by O(D^-2) because its first derivative vanishes at t_* and |t_m-t_*|=O(D^-1); the spectral correction changes by O(D^-2); (8) gives the displayed Gaussian logarithm with residual O(1/(ND)+1/N^2)=O(D^-2). This also reproduces the exact Stirling expansions for cliques and complete bipartite graphs.

## 4. Deficit-sensitive clique comparison: walk counting

A uniform O(D^-2) error cannot establish exact minimization when the triangle deficit delta is tiny, e.g. two cliques joined by an edge switch. We instead compare the two cavity recursions directly.

For the stationary random walk, write W_l for the event that the induced subgraph on its visited vertices contains an induced 3-vertex path. If two visited vertices are distinct and nonadjacent, W_l holds: the visited subgraph is connected, and a shortest path between the two contains an induced 3-vertex path. Write C_l for the event that the walk repeats a vertex. The following bounds hold for all l>=2:

    Pr(W_l) <= (l+1)^3 delta,
    Pr(W_l and C_l) <= (l+1)^5 delta/D.                                  (9)

For the first, fix three ordered positions which are required to realize an induced ordered 3-vertex path, and add its two edge constraints to the connected position-path graph. A spanning tree can be chosen containing those two edges. There are exactly ND^2 delta choices of their three images, and at most D choices per remaining tree vertex, giving at most ND^l delta walks of the ND^l total. Ignore the other constraints for this upper bound. Union-bound over triples. For the second, additionally prescribe a pair of positions with equal images, identify those positions first, and use the same spanning-tree count on the connected quotient. If the identification forces a loop or merges two of the required three distinct images, there is no walk. Otherwise there is one fewer position-vertex, giving at most ND^(l-1) delta assignments. Union-bound over pairs and triples. This argument counts arbitrary maps of the spanning tree, not injective maps, so additional repeated vertices do not create an omission.

For an arbitrary walk let h_l count earlier positions with distinct nonadjacent endpoint. Then 0<=h_l<=l, h_0=h_1=0, and h_l>0 implies W_l. Hence

    E[h_l] <= (l+1)^4 delta,
    |E[h_l 1_{S_l}]-E[h_l]| <= (l+1)^6 delta/D.                          (10)

A vertex whose neighborhood is complete is in an isolated clique component K_(D+1), because every vertex of that closed neighborhood already has D neighbors within it. Every other vertex has at least two ordered nonadjacent neighbor pairs. Therefore the fraction of vertices in nonclique components is <=D^2 delta/2. This observation is used only for the exponentially small truncation tail; it does not impose a lower bound on delta independent of N.

## 5. Deficit-sensitive cavity expansion

At a simple path of length l<=D let c_l be the monomer probability of the clique K_(D+1-l), at the same activity lambda/D. For l<D,

    c_l = (1+(lambda/D)(D-l)c_(l+1))^(-1).

Let Delta_w=R_w-c_l. Then h_l=l-k_w on a simple path and the exact comparison recursion is

    Delta_w=-(alpha_w/D)(sum_child Delta_child+h_l c_(l+1)),
    alpha_w=lambda R_w c_l.                                             (11)

The clique values also satisfy (5), so for lambda<=Lambda, with r bounded below,

    |alpha_w-x| <= C_Lambda x^2(l+1)/D,
    |c_(l+1)-r| <= C_Lambda x(l+2)/D,
    0<=alpha_w<=C_Lambda x.                                              (12)

Here lambda=x/r^2 was used to retain the small-x factors. Choose q strictly between x(Lambda) and 1 and L=ceil(B_Lambda log D) with L>=3 and q^(L-3)(L+1)^4<=D^-5 for large D. Then L+1<D and all alpha_w along paths of length <=L are <=q by (12), uniformly in lambda. Expand (11) only to depth L. The source at depth l<L contributes

    (-1)^(l+1)/D * E[1_{S_l} h_l c_(l+1) prod_{i=0}^l alpha_{w_i}],

with w_i the length-i prefix. The tail has absolute value at most
E[1_{S_L} |Delta_w| prod_{i=0}^{L-1} alpha_{w_i}].
For paths in clique components Delta_w=0. For the others |Delta_w|<=1, so using (12) for the first three factors and q for the rest gives tail <=C_Lambda x^3 q^(L-3) D^2 delta = O_Lambda(x^3 delta/D^2).

Only l>=2 contribute to sources. Telescoping the product difference from x^(l+1), each replaced factor is bounded by C_Lambda x^2(i+1)/D, at least two other factors by C_Lambda x, and the rest by q. Combining the difference in c_(l+1) gives

    |c_(l+1) prod alpha_{w_i} - r x^(l+1)|
        <= C_Lambda x^4 (l+2)^2 q^(l-2)/D.

Use (10) to sum source errors, obtaining O_Lambda(x^3 delta/D^2). Extend the resulting main sum to infinite l using its geometric tail and (10); then replace simple-walk expectations by unrestricted ones with the second bound of (10). In both steps use x^l<=x^2 q^(l-2) for l>=2. We have proved, without dividing by delta,

    avg_v R_G(v)-c_0
       = -(x r/D) sum_{l>=2} (-x)^l E[h_l] + O_Lambda(x^3 delta/D^2).
                                                                         (13)

All bounds vanish for disjoint cliques, and all are uniform in N, including arbitrarily small positive delta.

## 6. Exact positivity of the leading deficit term

Let b_j=Pr(X_j distinct and nonadjacent to X_0). Thus b_0=b_1=0, b_2=delta, E[h_l]=sum_{j=1}^l b_j. By stationarity and the adjacency trace formula,

    b_j=1-(1/N)tr((I+DP)P^j),
    H(x):=sum_{j>=0}(-x)^j b_j
        =1/(1+x)-(1/N)tr((I+DP)(I+xP)^(-1)).

The main term in the occupancy difference f_G-f_K from (13) is x r H(x)/(D(1+x)). We now lower-bound H(x) at every x<1, not only by its first term.

Put a=-1/D, q_x(t)=(1+Dt)/(1+xt)=D(t-a)/(1+xt), and define the quadratic

    Q_x(t)= D/(1+xa) * [(t-a)-x(t-a)^2/(1+x)].

It agrees with q_x at t=1 and agrees in value and derivative at t=a. Direct algebra gives the exact Hermite remainder

    Q_x(t)-q_x(t) =
      D x^2 (1-t)(t-a)^2 / ((1+xa)(1+x)(1+xt)) >=0                   (14)

on -1<=t<=1. Both the empirical eigenvalue measure of P and the clique measure with atoms 1 (weight 1/(D+1)) and a (weight D/(D+1)) have mean 0 and second moment 1/D. Thus the average of Q_x is the clique average of q_x, namely 1/(1+x). Moreover

    (1/N)sum_i (1-t_i)(t_i+1/D)^2
      = 1/D-1/D^2-(1/N)tr(P^3) = delta/D.

Consequently, using 1+xt_i<=1+x in (14),

    H(x) >= x^2 delta/((1-x/D)(1+x)^2).

Combining with (13) yields

    f_G-f_K >= x^3 r delta/[D(1-x/D)(1+x)^3]
                - C_Lambda x^3 delta/D^2.

For fixed Lambda, r>=r(Lambda)>0; for D>=D_0 the leading coefficient dominates the uniform relative error, giving (4). Integration from zero uses d log lambda=(1+x)dx/[x(1-x)], hence integral x^3 d log lambda >= x^3/3. If delta=0 every component is K; otherwise the inequalities are strict. This proves Theorem C.

## 7. Scope, evidence, and prior literature

- Davies, Jenssen, Perkins, Roberts, *Independent sets, matchings, and occupancy fractions*, JLMS 96 (2017), 47-66, https://doi.org/10.1112/jlms.12056, already prove the exact complete-bipartite maximum of the partition function and occupancy, for every degree and activity. The upper extremal graph is not a new discovery here.
- Borbenyi and Csikvari, *Matchings in regular graphs: minimizing the partition function*, Transactions on Combinatorics 10 (2021), 1-23, https://doi.org/10.22108/toc.2020.123763.1742, arXiv:2006.16815, Conj. 1.1(a,b), printed p.2: even degree all activities; odd degree up to c_d with nonoptimality beyond c_d. Thm. 1.3 gives unscaled 0<=z<(4D)^(-2); Thm. 1.4 gives cubic z<0.3575; Thm. 1.5 gives sufficiently large z for fixed even D. The exact source text was retrieved from https://real.mtak.hu/156616/1/2006.16815.pdf; page-image retrieval failed. Theorem C is a partial new interval relative to these results, not a proof of either entire conjecture clause. Bounded searches did not locate a stronger all-degree interval but comprehensive priority remains open.
- Heilmann and Lieb, *Theory of monomer-dimer systems*, Commun. Math. Phys. 25 (1972), 190-232, gives the negative-real-zero theorem used in Section 3. The Bernoulli representation and local CLT method are classical (Godsil and subsequent work); we prove the needed center estimate directly. Wanless, *Counting matchings and tree-like walks in regular graphs*, CPC 19 (2010), 463-480, and Abért-Csíkvári-Hubai, *Matching measure, Benjamini-Schramm convergence and the monomer-dimer free energy*, JSP 161 (2015), 16-34, are related walk-based approaches. No priority claim for the deletion recursion or local limit machinery. The explicit uniform determinant formula and deficit-weighted exact comparison require independent mathematical and literature review.
- A33's and A113's separate near-perfect-density results remain relevant; this fixed-scaled-activity proof does not claim their growing-activity cutoff. See the [dossier](../README.md).

[Lean scalar identities](../sims/SpectralMatching66.lean) check the reciprocal remainder, cavity difference, cleared-denominator Hermite remainder, deficit moment and clique moment. Lean 4.36.0-rc2 passes all five, standard axioms only. [Exact rational diagnostics](../sims/spectral_matching66.py) independently enumerate 20 small regular labelled graphs for 300 resolvent/walk-event checks and compute exact matching counts for cliques, complete bipartite/tripartite graphs and two switched cliques, D=8,16,32,64,128, x=1/4,1/2,3/4,9/10. The switch has delta=6(D-1)/((D+1)D^2), testing the small-deficit regime. Counts, determinants and occupancies are exact; logarithmic error diagnostics use 70-digit decimal arithmetic. [Replay log](spectral-matching-agent66.log). These finite checks support, but do not replace, the uniform analytic proof. No full Lean formalization or independent verification claimed.
