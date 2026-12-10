# Lee Question 9.3: the second-order term for rank-three paving matroids

Director, 10 December 2026. **Complete author-level candidate; independent mathematical reviews and scoped priority clearance pending.** Source: Hyunwoo Lee, *Matching statistics in regular hypergraphs and applications*, arXiv:2611.17197v1 (12 Nov 2026), §9, printed p.58, Question 9.3. [Source abstract](https://arxiv.org/abs/2611.17197), [indexed source page](https://arxiv.cnoctave.top/pdf/2611.17197#page=58). The full statement is independently visible in indexed PDF text; page-image access failed. The argument below addresses the entire stated asymptotic, including unrestricted line sizes.

## Theorem

Let p(n,3) be the number of labelled rank-three paving matroids on [n], m(n,3) the number of all labelled rank-three matroids, b=sqrt(3)-1, a=b^(1/3), and c=(1+sqrt(3))/2 * exp(sqrt(3)/2-3). Then, for f=p or m,

    log f(n,3) = (n²/6)(log n + log c)
                  + (a/2 + a^10/120)n^(5/3) + o(n^(5/3)).

In particular C=a/2+a^10/120>0 answers the original Q9.3. The second summand of C comes from five-point lines, the first from two-point lines. All logs are natural.

## 1. Clique partition model and exact saddle

A partition of the pairs of [n] into edge sets of complete graphs of sizes at least two is a labelled linear space. Except for the unique single n-point line partition, these are exactly simple rank-three matroids, hence rank-three paving matroids: the bases are the triples not contained in any line. Two distinct lines meet in at most one point. If bases A,B and e in A\B violated basis exchange, every point of B would belong to the line through A\{e}, a contradiction. Conversely the rank-two flats partition pairs of a simple rank-three matroid. Thus p(n,3)=Z_all-1 for the count of all pair partitions.

First restrict line sizes to 2,3,4,5. Regard the N=binom(n,2) pairs as hypergraph vertices; each j-clique for j=3,4,5 is a hyperedge of size k_j=binom(j,2) with degree D_j=binom(n-2,j-2). A matching plus singleton uncovered pairs is exactly a restricted partition. Let p in (0,1) solve

    p + sum_{j=3}^5 D_j p^{k_j}=1,
    x_j=D_j p^{k_j}, theta_j=x_j/(1-p),
    F=-log p - sum_{j=3}^5 (k_j-1)x_j/k_j.

The solution is unique by strict monotonicity. Substitution p=t n^(-1/3) in the equation shows p~a n^(-1/3) with a^3+a^6/2=1; this follows by testing any two fixed positive t on either side of a. In particular theta_3,theta_4=O(1) and theta_5=O(n^(-1/3)), since D_5 p^10=O(n^(-1/3)). We prove

    log Z_restricted = N F + o(Np),   log Z_all <= N F + o(Np).      (1)

The first claim's lower bound is the main new survival argument; the upper bound works for every residual pair set and allows deletion of large lines.

## 2. Equal-hazard process: finite-depth survival proof specialized to cliques

Use the weighted mixed equal-hazard construction of A9 and finite-depth survival idea of A7 in [the Lee Q9.2 dossier](../../lee-order-uniform-hypergraph-vacancy/README.md), but derive the needed clique-specific estimates here. At time s let alpha=e^(-s), a_j(s)=D_j alpha^(k_j-1). The alive set is a subset of pairs. For each alive j-clique E (all its pairs alive), let d_j(v,s) be the number of alive j-cliques through pair v. Give E jump rate

    r_E(s)=theta_j / max(a_j(s), max_{v in E} d_j(v,s)).

This removes its pairs and adds E to the matching. For each alive pair v, singleton deletion has residual rate b_v=1-sum_{E contains v}r_E >=0, because each type contributes at most theta_j. Total rate at any pair is exactly 1; total jump intensity <=N, defining a nonexplosive finite-state time-inhomogeneous process by Poisson thinning. No global concentration premise is imposed.

For a fixed finite set S of underlying pairs put q_S=P(S alive) and Q_S=q_S/alpha^|S|. The exact union hazard on S while alive is |S| minus sum_E (|E intersect S|-1)_+ r_E; hence Q_S>=1, Q'_S>=0, Q_{v}=1, and

    Q'_S <= sum_j (theta_j/a_j) sum_{E: |E intersect S|>=2}
                    (|E intersect S|-1) alpha^|E minus S| Q_{S union E}.   (2)

The rates were bounded pointwise before taking expectations, and the event that S and E are alive is exactly the event that their union is alive. In particular Q'_S <= |S| Q_S by nonnegative union hazard.

Let r be the number of graph vertices of the j-clique E in the set of endpoints of S, and h=|E intersect S|. If h>=2 then 3<=r<=j and h<=binom(r,2); for each r,h there are at most O_{|S|}(n^{j-r}) such E. Since D_j is of order n^{j-2}, the contribution of this group in (2) is bounded by

    O_{|S|}(theta_j n^{2-r} alpha^(-(binom(r,2)-1)))
                      max_{|S'|=|S|+k_j-h} Q_{S'}.                       (3)

Define R_j(s)=sum_{r=3}^j n^{2-r} alpha^(-(binom(r,2)-1)) and L(s)=sum_j theta_j R_j(s). For times s<= (7/20) log n each coefficient in (3) is O(n^(-1/6)): for r=3 exponent is -1+2*7/20=-3/10, for r=4 it is -2+5*7/20=-1/4; r=5 occurs only for j=5 and includes theta_5=O(n^(-1/3)), giving -10/3+9*7/20=-11/60. These bounds are uniform for every fixed |S|, not uniform in growing |S|.

Here are explicit finite-depth details ensuring that no correlation assumption enters (3). For beta in [0,7/20] let P(beta) assert that for every fixed J all Q_S for |S|<=J, 0<=s<=beta log n, are bounded by constants independent of n. P(0) is exact. Extend from beta to beta+delta with delta<=1/100. At the new time, for each fixed j0, A_{j0}:=sup Q_S over |S|=j0 and the extended interval is at most O_{j0}(n^{delta j0}), by P(beta) and Q'_S<=j0 Q_S. Integration of (2)-(3) over the extended interval from zero, bounding Q by the A's, gives

    A_{j0} <= 1 + O_{j0}(n^(-1/7)) sum_{t=0}^8 A_{j0+t}.

Here log n*n^(-1/6)=O(n^(-1/7)); t=k_j-h ranges from 0 to 8. Absorb the t=0 term for n sufficiently large. Unroll the resulting inequality with t>=1 for a fixed number l of levels. The intermediate constant terms are uniformly bounded (finitely many fixed indices). The tail has exponent at most delta*j0-l(1/7-8 delta), which is negative for a fixed sufficiently large l. Thus P(beta+delta) follows for each fixed J. Exactly 35 stages of length 1/100 establish P(7/20). At each stage all fixed J are covered; unrolling uses only finitely many larger sizes, with no assertion of a bound uniform in J. For fixed small n any unavailable set size can have A_j=0.

Now integrate (3) once more using P(7/20); each alpha exponent is strictly positive, so integration from 0 to s is at most its final value divided by that exponent. We obtain uniformly in s<=T=-log p (eventually T<(7/20)log n), for every fixed size of S,

    1 <= Q_S(s) <= 1+O_{|S|}(L(s)).                              (4)

In particular L(s)=O(n^(-1/3)) on [0,T], by the endpoint estimates p~a n^(-1/3). This exploits actual numbers of graph vertices in overlaps, rather than a bound on maximum pair codegrees.

## 3. Conditional clique degrees and integrated singleton loss

Fix an underlying pair v, condition on its survival at s<=T, and set d=d_j(v,s), a_j=D_j alpha^(k_j-1). Equation (4) gives E d>=a_j. For the second moment expand ordered pairs E,E' of j-cliques through v. When their graph-vertex intersection is exactly the endpoints of v, their pair-set union has size 2k_j-1; the total conditional second moment contribution is at most a_j²(1+O(L(s))). For intersection size r>=3, including the diagonal r=j, there are O(D_j n^{j-r}) ordered choices, their pair-set union size is 2k_j-binom(r,2), and their conditional survival is O(alpha^(2k_j-binom(r,2)-1)) by the boundedness just proved. Dividing by a_j² gives O(n^{2-r}alpha^(-(binom(r,2)-1))). Consequently

    E[(d_j(v,s)-a_j)^2 | v alive] <= O(a_j²(L(s)+R_j(s))).         (5)

For the rate deficit let A be number alive, R'_j the total jump rate of type j (the prime distinguishes it from the deterministic R_j(s) above), B_j=theta_j A-k_j R'_j>=0, B=sum B_j=sum_alive b_v. A deterministic cap inequality is

    theta_j/a_j - r_E <= (theta_j/a_j) sum_{v in E, d_j(v)>a_j}
                                            (d_j(v)-a_j)/d_j(v).

Summing over E cancels d_j(v) in the denominator. The identity sum_alive d_j(v)=k_j*(number of alive j-cliques) now gives

    B_j <= (k_j theta_j/a_j) sum_alive |d_j(v)-a_j|.

Indeed theta_j A-k_j sum_E theta_j/a_j = (theta_j/a_j)sum_alive(a_j-d_j(v)); adding the cap losses gives the bound. Taking expectations by (5), using P(v alive)=alpha, and Cauchy with sum theta_j=1 yields

    E B(s) <= O(N alpha sqrt(L(s))).                             (6)

For the three possible intersection sizes,

    alpha sqrt(L(s)) <= O(n^(-1/2) + n^(-1) alpha^(-3/2)
                                       + n^(-5/3) alpha^(-7/2))
                      = O(n^(-1/2))   for 0<=s<=T.

The last term includes the rare-type theta_5 factor; at alpha=p each term is O(n^(-1/2)). Let b=integral_0^T E B(s)ds and J=integral_0^T (T-s) E B(s)ds. Then b=O(N n^(-1/2)log n)=o(Np), J=O(N n^(-1/2)log² n)=o(Np). In particular we need neither all degrees close simultaneously nor any bound on relative fluctuations of the rare K5 type at T.

## 4. Entropy lower bound at the exact saddle

Stop at T, retain matching M, singleton-deleted set G, and all labelled jump times. Let m_j=E(number of j-cliques selected), b_j=int E B_j(s) ds, b=sum b_j. Compensator identities, using exact marginal alpha, give

    k_j m_j+b_j=N theta_j(1-p)=N x_j,
    E integral(total intensity)=sum_j m_j+b,
    sum_j k_j E sum_{E of type j selected} s_E
                              =N[1-(T+1)p]-bT+J,
    E sum_{v in G}(T-s_v)=J.

Here G is a subset of the uncovered pairs of M, whose expected cardinality is Np+b. The path density relative to counting measure on (M,G) and Lebesgue measure on their individually labelled times is the product of realized jump rates times exp(-integrated intensity). Sorting distinct times reconstructs the path, with Jacobian 1 in each ordering chamber and no permutation multiplicity. Finite entropy follows since there are finitely many labels, rates are bounded by one, and -r log r is bounded at zero. Since r_E<=theta_j/a_j and singleton rates<=1,

    H_path >= sum_j m_j+b+sum_j m_j log(D_j/theta_j)
                               -sum_j(k_j-1) E sum_{E of type j} s_E.

Use the reference law with actual M marginal; given M include each uncovered pair independently in G with probability b/(Np+b); assign each edge time independent density e^(-s)/(1-p) and each singleton time density e^(s-T)/(1-p) on [0,T]. These are normalized densities with support covering actual paths; if b=0 use empty G. Nonnegativity of relative entropy gives the cross-entropy bound

    H_path <= H(M)+E_G+sum_j E sum_{E of type j} s_E+J
                                      +(sum_j m_j+b)log(1-p),

where E_G=(Np+b) h(b/(Np+b)) with binary entropy h and E_G=o(Np) by b=o(Np). Since log(D_j/theta_j)=k_j T+log(1-p), combine the bounds and the compensator identities to get

    H(M) >= N(T-1+p)+sum_j m_j+b-2J-E_G-b log(1-p)
          >= N F-2J-E_G.

The last inequality uses sum m_j+b>=N sum x_j/k_j, p+sum x_j=1 and -b log(1-p)>=0. As H(M)<=log Z_restricted, this proves the sharp lower bound in (1). The activity/degree cancellation is exact, with no loss proportional to log n times the rare-type count.

## 5. Upper bound for every residual pair set with lines <=5

Let R be any subset of the N pairs, W=|R|. Consider partitions of R into complete-graph pair sets of line sizes 2..5. For a feasible fixed integer profile with u singleton pairs and m_j j-cliques, W=u+sum k_j m_j, B=u+sum m_j, y_0=u/W, y_j=k_j m_j/W, let P be its number of partitions (ignore empty classes). We claim uniformly in R and the profile

    log P <= W Phi(y)+sum_j m_j e_j+O(log n),
    Phi(y)= -y_0 log y_0 + sum_j (y_j/k_j)[log(D_j/y_j)-(k_j-1)], (7)
    e_3=O(n^(-1/2)), e_4=O(n^(-2/5)), e_5=O(n^(-1/9)),

with all e_j nonnegative and zero fractions interpreted continuously. For W=0, P=1 directly. For B=1, W<=10, the partition is unique and the O(log n) absorbs any discrepancy.

For B>=2 choose a uniform actual partition, uniform random order of its B tiles, and independent uniform pair roots in each tile. Its augmented entropy is log P+log B!+sum m_j log k_j. Reveal each tile by type, root, then tile choice among available cliques through the root. The type sequence costs at most log(B!/(u! product m_j!)). At rank l=0,...,B-1 the expected remaining pair count is W(1-l/B); Jensen and conditional entropy at most log of support give total root cost <=B log(W/B)+log B!. At a type-j reveal, conditional on the actual partition and actual root tile, previous tiles are a uniform l-subset of the other B-1. Set t=(B-1-l)/(B-1). An alternative meeting d distinct actual tiles through the root is available with probability <=t^(d-1), by sampling without replacement. This conditional calculation bounds the expected candidate count under the true reveal law; Jensen bounds the expected log count. It does not impose a fictitious independent posterior.

The following pointwise bounds apply at every root pair in R, irrespective of how R was formed. Any alternative meeting a true tile in >=2 pairs contains a triangle within that tile, since true tiles are cliques; two disjoint pairs in a tile even imply all six pairs on their endpoints in that tile if present in the alternative. More directly intersections of clique pair sets are complete pair sets on the common graph vertices. True lines meet in at most one graph vertex. For a triangle alternative, either all three pairs are in a single true tile or they lie in three distinct tiles. At most O(1) triangle alternatives through a fixed root are contained in a true tile, since its line size is <=5. Hence the expected candidate count is at most D_3 t²+O(1).

For a four-point alternative, either no repeated tile (six distinct tiles), exactly one triangle contained in a true tile (four distinct tiles), or all pairs in one tile. There cannot be two contained triangles in different true tiles because any two triangles on four points share a pair; if in the same true tile, that tile contains all four points. In the middle case all other pairs lie in distinct tiles for the same reason. Through a fixed root ab, contained four-point alternatives number O(1). The number with a contained triangle is O(n): if that triangle uses both a,b there are at most 3 choices of the third point and n choices for the fourth; if it uses exactly one endpoint, the O(n) true lines through that point (distinct other points) contain O(n) triangles with it; it cannot avoid both endpoints. Thus the expected count is <=D_4 t^5+O(n)t³+O(1).

For a five-point alternative, count all bad alternatives through ab crudely by the existence of a triangle in a true tile. The number of true-tile triangles containing both endpoints is O(1), one endpoint O(n), neither O(n²), since line sizes <=5 and sum of pair counts <=N. Extend these triangles and ab to a five-point set in O(n²), O(n), O(1) ways respectively. Thus at most O(n²) bad choices, and expected count <=D_5 t^9+O(n²). These estimates also hold for alternatives not entirely in R, so restricting to available ones cannot increase them.

Each of the three upper bound functions inside log can be made positive at t=0 by choosing fixed sufficiently large constants in the O terms, is increasing, and has log range O(log n). A monotone uniform endpoint-grid average differs from its integral by at most O(log n/B), and the type-j reveal probability at each rank is m_j/B. Hence the total clique-choice cost is at most m_j[log D_j-(k_j-1)+e_j]+O(log n). Indeed log(1+A+B)<=log(1+A)+log(1+B), and for fixed integer ell>=2,

    integral_0^1 log(1+z/t^ell) dt=O_ell(z^(1/ell)) for 0<z<=1,

as seen by splitting at z^(1/ell) and integrating -log t on the first piece and z/t^ell on the second. For j=3 use z=O(1/n), ell=2; j=4 use z=O(1/n), ell=2 and z=O(1/n²), ell=5; j=5 use z=O(1/n), ell=9. This gives exactly the rates above. Subtract the augmented entropy overhead and use log multinomial<=B log B-u log u-sum m_j log m_j (from the multinomial theorem) to obtain (7).

The optimum and error absorption are exact. Put d(z,w)=z log(z/w)-z+w for w>0, z>=0. Substitution D_j=x_j p^(-k_j) and sum y=sum (p,x)=1 gives

    F-Phi(y)=d(y_0,p)+sum_j d(y_j,x_j)/k_j.

For e>=0, sup_{z>=0}(ez-d(z,w))=w(exp(e)-1). Thus (7) gives

    log P <= W[F+sum_j x_j(exp(e_j)-1)/k_j]+O(log n).
    
Here x_3,x_4<=1 and x_5=O(n^(-1/3)); the correction epsilon_n=sum_j x_j(exp(e_j)-1)/k_j is nonnegative and o(p). There are at most (N+1)^3 possible (m_3,m_4,m_5) profiles, with u determined. Summing them costs O(log n) uniformly, proving

    log Z_{<=5}(R) <= W(F+epsilon_n)+O(log n).                     (8)

This bound applies even to highly nonregular residual R, and is why a separate treatment of large lines is possible.

## 6. Unbounded lines and exact coefficient

Every unrestricted partition determines its set L of lines of size >=6, with disjoint pair sets, and a restricted partition of the remaining R. From (8), allowing all subsets of large cliques in the summation (an upper bound even without pair-disjointness),

    Z_all <= exp(N(F+epsilon_n)+O(log n))
                product_{j=6}^n (1+exp(-k_j(F+epsilon_n)))^binom(n,j).

Since F=(log n)/3+O(1), there is a fixed K with exp(-F-epsilon_n)<=v_n=e^K n^(-1/3). The log of the product is at most sum_{j>=6} binom(n,j) v_n^k_j. Its j=6 term is O(n); successive-term ratios <= n v_n^j/(j+1) <= O(n^-1) for j>=6 and large n (v_n<1). Hence all larger lines cost only O(n)=o(Np), proving the full upper bound (1). Together with the restricted lower bound we have log Z_all=NF+o(Np).

Write p0=a n^(-1/3), X_3=a³=b, X_4=a^6/2=b²/2, z_5=(a^10/6)n^(-1/3). We have D_3 p0³=X_3+O(n^-1), D_4 p0^6=X_4+O(n^-1), D_5 p0^10=z_5+O(n^-4/3), X_3+X_4=1. The exact root equation gives p=p0(1+delta), delta=O(n^-1/3), and

    (3 X_3+6 X_4) delta = -p0-z_5+O(n^-2/3).

For the first bound on delta, use p/p0->1 and a derivative bounded below away from zero for the scaled equation in a fixed neighborhood of 1; then Taylor expansion gives the second. Expand F:

    F = -log p0 - (2/3)X_3-(5/6)X_4
        -(3 X_3+6 X_4)delta -(9/10) z_5+O(n^-2/3)
      = (log n)/3 - log a -(2/3)b -(5/12)b²
          + (a + a^10/60)n^(-1/3)+O(n^-2/3).

Here the coefficient of -delta is 1+2X_3+5X_4=3X_3+6X_4. Multiplying by N=n²/2+O(n), using b²=2-2b and 1/b=(1+sqrt(3))/2, the leading constant satisfies

    -3 log a-2b-(5/4)b² = -log b+sqrt(3)/2-3 = log c.

Removing the unique degenerate partition changes the log by o(1) since the lower bound grows exponentially. This proves the asserted p(n,3) formula. For all rank-three matroids, simplify by discarding loops and identifying nonloop parallel classes. For each s<=n the simple rank-three matroid on its s classes is a paving matroid; extension by freely added points gives an injection p(s,3)<=p(n,3) (in the line model all pairs involving new points may be two-point lines). The assignment of n labels to loop/class labels can be encoded in at most (n+1)^n ways and s in n ways, so p(n,3)<=m(n,3)<=n(n+1)^n p(n,3). Thus their log difference O(n log n) is negligible.

## Verification obligations

This is a full analytic candidate, not an internally verified original. Priority remains open: the source states Q9.3 and gives the formal stationary-point scale, not a proof; exact novelty against intervening work must be assessed independently. The leading constant agrees with the Kwan–Sah–Sawhney leading-order theorem cited by Lee; that theorem is not used as a counting premise. The proof adapts the repository's A9 typed equal-hazard entropy and A7 survival hierarchy, explicitly improving both with clique overlap structure. Reviewers should independently reconstruct the finite-stage hierarchy (2)-(4), diagonal and overlap conditional second moment (5), rare-type loss (6), normalized labelled path entropy, the three upper candidate counts and grid normalization (7), the uniform residual bound (8), unrestricted large-line product, root expansion and exact source scope. No full Lean kernel proof is claimed.
