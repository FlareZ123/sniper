# Quadratic matching-size variance in regular linear hypergraphs

Agent 16, 2026-12-11. Author proof; independent mathematical reviews and external priority decision pending. This disproves the unrestricted variance assertion of Kahn–Kim, Conjecture 1.4(b), not yet Lee Q9.1 with its polynomial-degree restriction.

## 1. Statement and source

Write Z_F(lambda)=sum_M lambda^|M| over matchings of a finite hypergraph F, and let X=|M| under this Gibbs law. At lambda=1 this is the uniform law. Write U=|V(F)|-kX for a k-uniform F.

**Theorem 1.** For every fixed integer k >= 5,000,001 and infinitely many arbitrarily large degrees d, there exists a constant C_d<infinity and, for every sufficiently large integer m, a finite simple linear d-regular k-uniform hypergraph H with n<=C_d m and

    Var_1 X >= m^2/3600.

In particular, at each such fixed d the variance can be quadratic in n (the construction also has n>=3m). Taking a suitable sequence d->infinity, m=m(d) gives Var U/(n d^(-1/k))->infinity. This disproves the universal fixed-k, order-unrestricted asymptotic Var X~n/(k^2 d^(1/k)).

Original source: J. Kahn and J. H. Kim, *Random matchings in regular graphs*, Combinatorica 18 (1998), 201–226, [author PDF, p.3, Conjecture 1.4(b)](https://sites.math.rutgers.edu/~jkahn/RM.pdf#page=3); also H. Lee, *Random matchings in linear hypergraphs*, Forum of Mathematics, Sigma 14 (2026), e117, [DOI and Conjecture 1.3(b)](https://doi.org/10.1017/fms.2026.10253). The original Kahn–Kim term "simple" means pair-codegree at most one. Lee's pointwise counterexample already disproves (a), and thus the conjunction; this manuscript addresses the separate variance assertion (b). Lee's rooted recursion is related to Section 2; we include a self-contained construction and additionally control the log-activity derivatives. This is not a claim of priority for the rooted extreme-vacancy construction. The new mechanism is its use to implement weighted independent sets with competing phases and different *total matching-size* slopes at exactly lambda=1. A preliminary targeted source search found the old variance assertion and the later polynomial-degree Q9.1, but no earlier proof of this variance disproof; an independent literature decision is required.

**Theorem 2 (conditional polynomial-order reduction).** Fix k as in Theorem 1. Suppose that for arbitrarily large d=1 mod k there is a linear k-uniform rooted gadget of at most d^C vertices, whose root has degree d-1 and other vertices degree d, and whose vacancy probability p at lambda=1 satisfies either p>=d^(-1/k+eta) or p<=d^(-1/k-eta), for fixed C,eta>0. Then there are constants epsilon>0 and actual d-regular linear k-graphs with d>=n^epsilon for which Var U/(n d^(-1/k))->infinity at lambda=1. Thus this condition would disprove Lee Q9.1. We do not establish that condition in this manuscript.

## 2. Rooted gadgets and their activity derivatives

Put r=k-1. A d-extendable rooted gadget is a finite simple linear k-graph whose root has degree d-1 and other vertices degree d. Its root vacancy is q_F(lambda)=Z_{F-root}(lambda)/Z_F(lambda). All partition functions here are strictly positive for lambda>0. Set theta=log lambda and rho_F=(d/dtheta) log q_F(e^theta), evaluated at theta=0 when no argument is shown.

For d=1+k ell construct a d-extendable seed as follows. There exists a finite d-regular linear k-graph F: take a field of size q a power of 2 at least max(d,k), distinct t_1,...,t_k in it, and d distinct slopes a. For each slope and intercept b make the edge {(i,a t_i+b):1<=i<=k}. The d edges through each vertex, and the unique affine line through any two points in distinct parts, prove regularity and linearity.

For each of ell groups take r disjoint copies of F; delete one edge (v_i,1,...,v_i,k) in each copy i. Add a common new root v and k edges, namely {v,v_i,1,...,v_i,r} for i=1,...,r, and {v,v_1,k,...,v_r,k}. All deleted incidences are restored and v has degree k ell=d-1. New edges within or across groups share only v; a surviving old edge can meet a new edge in at most one vertex since the old deleted edge was linear with it. This seed has O_k(d^2) vertices, since the field can be chosen less than 2 max(d,k).

Given any d-extendable gadget F, let S(F) have a new root, D=d-1 new edges through it, and r disjoint copies of F attached by their roots on each new edge. It is d-extendable and linear: each old root gains one edge, and every new edge uses distinct copies. Exact conditioning on whether the new root is covered gives the recurrence

    q_{S(F)}(lambda) = 1/(1+lambda D q_F(lambda)^r).             (2.1)

Indeed at most one of the D root edges is selected; when it is, the r designated child roots must be vacant in the independent child matchings.

We choose infinitely many d=1+kP with prime P>k. At lambda=1 the unique fixed point alpha of g(x)=1/(1+D x^r) satisfies D alpha^k+alpha=1 and alpha~d^(-1/k). It is irrational: if alpha=a/b in lowest terms, a=1 by the displayed polynomial, then D=b^(k-1)(b-1). Since the exponent of P in kP is one, P cannot divide b. Thus b^(k-1) divides k, impossible for b>=2 and k>=3. The finite seed has rational vacancy, not alpha.

Iterating g, the even sequence is monotone because g^2 is increasing, and stays strictly on one side of alpha. Its limit and the odd limit form a two-cycle. They cannot both equal alpha, because g'(alpha)=-r(1-alpha) has modulus >1 for large d, so (g^2)'(alpha)>1 and a nonfixed orbit cannot approach alpha. To justify the last assertion, in a neighborhood of alpha the mean value theorem gives |g^2(x)-alpha|>c|x-alpha| with c>1; all sufficiently late iterates in a convergent orbit would be in that neighborhood, a contradiction.

Write x<y for the two limits. They satisfy x=g(y), y=g(x); eliminating D yields

    x^(r-1)(1-x)=y^(r-1)(1-y).

The function on either side is strictly increasing up to (r-1)/r and strictly decreasing thereafter, so y>(r-1)/r. Consequently x=O_k(d^-1), y=1-O_k(d^(1-r)), and substitution again gives x~1/d. For each large d, after sufficiently many finite levels one parity remains arbitrarily close to y and the other to x. In particular we may choose a late starting high parity with q_high=1-O_k(d^(1-r)), q_low~1/d, uniformly over all subsequent iterations of the respective parity. For the last asymptotic choose the closeness of both parities tending to zero relative to 1/d.

We need more than the vacancy limits: internal matchings can change the total size when a root is constrained. Differentiate (2.1) exactly at theta=0:

    rho_{j+1}=-(1-q_{j+1})(1+r rho_j).                         (2.2)

On the late high parity,

    |rho_{j+2}| <= O_k(d^(1-r)) (1+r+r^2 |rho_j|).

The coefficient of |rho_j| is <1/2 for large d. Since the initial finite derivative is finite, by taking finitely many more high-parity steps we have |rho_j|=O_k(d^(1-r)). Take that high gadget H_d, and L_d=S(H_d). In summary, their vacancies h,l and log derivatives satisfy

    h=1-O_k(d^(1-r)),      rho_h=O_k(d^(1-r)),
    l~1/d,                rho_l=-1+o_d(1).                    (2.3)

Every step is an actual finite gadget; no limit graph is used. Size can be enormous, and no polynomial-order claim has been made.

## 3. Bounded-degree bipartite phase skeleton

Fix delta=1/1000 and Delta=5,000,000. For each m>=1 there exists a simple bipartite graph G with left side L of size m, right side R of size 2m, maximum degree <=Delta, with no edge-free pair of sets A subset L, B subset R each of size >=delta m.

Proof: take the union of Delta independent uniformly random injections L->R, deleting duplicate edges. For any specified A,B, the probability of avoiding all edges from A to B in one injection is at most (1-|B|/(2m))^|A|, by sampling without replacement. Hence the probability for all injections is <=exp(-Delta delta^2 m/2)=exp(-2.5m). There are at most 2^(3m) pairs, so a union bound is strictly <1. Degrees are at most Delta on either side, and deduplication does not destroy the condition.

Represent G as the intersection graph of a linear k-uniform skeleton: for every vertex i make an edge E_i, with one common port vertex for each incident graph edge ij shared exactly between E_i,E_j. Complete each E_i to size k using private distinct ports. Since k>=Delta+1, every E_i has at least one private port; choose one distinguished private port for each i in R. Every port has skeleton degree a=1 or 2.

We attach a private padding hypergraph F_v to each port v, using d-a new edges incident with v and r disjoint copies of d-extendable gadgets per new edge, all copies pairwise disjoint and away from the skeleton. Each such edge consists of v and the r child roots. Thus every child root now has degree d, every other child vertex has degree d, and each skeleton port has degree d. Linearity holds because distinct skeleton edges intersect in at most one port, each padding edge intersects the skeleton only at v, and all child copies are distinct and linear. The union is a finite d-regular linear k-graph H.

Three choices of padding:
* Ordinary: all children are copies of L_d, at all ports other than the distinguished right private ports.
* Active right private port: one new edge has r copies of H_d; its other d-2 new edges have copies of L_d.
* Inactive right private port: all d-1 new edges have copies of H_d.

The root vacancy p_v in the padding graph alone has denominator 1+lambda times the sum over new edges of the product of child vacancies, by the same conditioning as (2.1). Consequently, at lambda=1, with p' denoting the log-activity derivative of log p,

    ordinary:   p=1/(1+(d-a)l^r) ->1,      p' ->0;
    active:     p=1/(1+h^r+(d-2)l^r) ->1/2, p' ->-1/2;
    inactive:   p=1/(1+(d-1)h^r) ~1/d,     p' ->-1.

For derivative details: for each term lambda q^r its theta-derivative is that term times (1+r rho_q). Apply (2.3); low-child terms sum to O_k(d^(1-r)), with bounded logarithmic slopes, while high-child terms have slope 1+o(1). The ordinary estimates are uniform for a=1,2.

For any pattern of active and inactive right ports, the skeleton portion of a matching is exactly an independent set I of G. Conditioning on I, padding graphs are independent, with a root constrained vacant if a skeleton edge using it is selected. Thus

    Z_H(lambda) = B(lambda) sum_{I independent in G} product_{i in I} w_i(lambda),
    B(lambda)=product_v Z_{F_v}(lambda),
    w_i(lambda)=lambda product_{v in E_i} p_v(lambda).         (3.1)

This uses each constrained port once: two adjacent skeleton edges cannot both be selected. It also holds with the sum restricted to any class of independent sets. In particular at lambda=1 all weights are <=1. Write s_i=(d/dtheta)log w_i(e^theta) at zero. From the padding estimates, uniformly in G, m and the pattern,

    left:          w_i=1+o_d(1),   s_i=1+o_d(1),
    active right:  w_i=1/2+o_d(1), s_i=1/2+o_d(1),
    inactive right:w_i=o_d(1),     s_i=o_d(1).                 (3.2)

The fixed k can be very large; choose d sufficiently large depending on k. The derivative statements, not only the effective weights, are essential.

## 4. Tuning competing phases at exactly lambda=1

Define phase A by |I intersect L|>=delta m, and phase B by |I intersect L|<delta m. By the skeleton property phase A has |I intersect R|<delta m. Denote the two restricted weighted independent-set partition functions at lambda=1 by Z_A,Z_B. Both are positive.

We give useful quantitative estimates. For N=m or 2m,

    sum_{j<delta m} binom(N,j)
       <= (1+t)^N t^(-delta m),    t=delta/2,
       <= exp(delta(1+log(2/delta))m) < exp(0.009m).

The first inequality follows by multiplying each summand by t^j >= t^(delta m). For left-only independent sets, normalize their weights by P_L=product_{i in L}(1+w_i). Then their left occupancy count Y is a sum of independent Bernoulli variables with p_i=w_i/(1+w_i)>=0.49 for sufficiently large d. Hoeffding's inequality gives Pr(Y<=0.4m)<=exp(-2(0.09)^2m)=exp(-0.0162m). In particular pure-left sets give

    Z_A >= P_L(1-exp(-0.0162m)),     P_L=exp((log 2+o_d(1))m).

If all right ports are inactive, ignoring restrictions between sides gives Z_B<=exp(0.009m) product_{i in R}(1+w_i)=exp((0.009+o_d(1))m). Hence Z_B<Z_A for all sufficiently large d and m. If all right ports are active, right-only independent sets give Z_B>=product_{i in R}(1+w_i)=exp((2log(3/2)+o_d(1))m). The minority bound in phase A gives Z_A<=P_L exp(0.009m), so Z_B>Z_A, since 2log(3/2)-log 2=log(9/8)>0.009.

Now activate the distinguished right ports one by one in any order. Changing a single port changes only the weight w of its private skeleton edge. It increases this weight from an inactive value w_old to an active w_new (by (3.2)), both in (0,1]. For either phase P, write Z_P(w)=a_P+w b_P. Removing that right vertex from an independent set does not change its left occupancy, and gives a weight-preserving injection from the sets counted by b_P to those counted by a_P (excluding w). Therefore 0<=b_P<=a_P and

    1 <= Z_P(w_new)/Z_P(w_old) <= (1+w_new)/(1+w_old) <=2.

At the first crossover Z_B/Z_A>=1, the ratio is <=2, since it was <1 before. In this pattern both phase probabilities lie in [1/3,2/3]. This is a finite combinatorial choice of H at the fixed uniform activity lambda=1, not a change of activity, continuous edge weights, or nonregular intermediate graph.

## 5. The phases have macroscopically different total matching-size means

Let S(I)=sum_{i in I} s_i. We first estimate the two conditional means of S under the tuned independent-set law.

In phase A, the weight of all sets with |I intersect L|<=0.4m is at most P_L exp(-0.0162m) exp(0.009m): ignore cross restrictions and sum the <delta m right sets, each of weight at most one. Divide by the pure-left lower bound for Z_A. The conditional probability of |I intersect L|<=0.4m is therefore exponentially small, uniformly for large d. By (3.2) the left contribution is at least (1-o_d(1))0.4m(1-o_m(1)), and the right contribution is bounded below by -o_d(1) delta m. Thus

    E_A S >= (0.4-o_d(1)-o_m(1))m.

In phase B, the left contribution is <=(1+o_d(1))delta m. Conditional on the exact left set, all unblocked right vertices are independent Bernoulli variables of probabilities w_i/(1+w_i), and blocked ones are absent. The phase constraint depends only on the left set, so adds no further conditioning. For each right vertex its expected contribution is at most max(s_i,0) w_i/(1+w_i), which by (3.2) is <=1/6+o_d(1) even if inactive. Summing over the 2m right vertices,

    E_B S <= (delta+1/3+o_d(1))m.

Since 0.4-1/3-delta>0.05, for all sufficiently large d and m,

    E_A S-E_B S >= m/20.                                      (5.1)

This is also the difference of the expected *total* matching sizes. In fact for P=A,B, differentiation of the finite restricted partition function in (3.1) gives

    E_1[X | phase P] = (d/dtheta)log B(e^theta)|_{theta=0} + E_P S.

The baseline is identical for the two phases of the same hypergraph. Thus no uncontrolled cancellation of the possibly enormous numbers of internal gadget matchings occurs. Formula (5.1) is precisely why log-activity slopes were tracked.

The law of total variance with phase probabilities >=1/3 gives

    Var_1 X >= Pr(A)Pr(B)(E[X|A]-E[X|B])^2 >= m^2/3600.

There are at most 3km skeleton ports, and each padding has at most 1+(d-1)r max(|V(H_d)|,|V(L_d)|) vertices including its port. Hence n<=C_d m with C_d=3k[1+(d-1)r max(|V(H_d)|,|V(L_d)|)]. Also n>=3m because each skeleton edge has a distinct private port. This proves Theorem 1. Choose m(d) at least C_d d, and large enough for the phase estimates, to get

    Var U/(n d^(-1/k)) >= k^2 m d^(1/k)/(3600 C_d) -> infinity.

The actual hypergraphs meet the exact unrestricted Kahn–Kim hypotheses. The lower bound is not in conflict with a sharp mean or an integrated activity variance theorem: the relative phase mean separation can be an extremely small fraction of n.

## 6. Conditional passage to polynomial order

Suppose the seed in Theorem 2 exists. Work along a subsequence on which a_d=-log p/log d converges to a. The trivial root matching decomposition gives 1/d<=p<=1 for a degree d-1 root: each incident-edge occupied partition is at most the root-deleted partition, so this interval is valid. Hence a lies in [0,1], and the assumed power-scale gap ensures a !=1/k (passing to one of the two cases if necessary).

For a fixed number of star iterations, the limiting exponent evolves by

    T(a)=max(0,1-r a).

Indeed q=d^(-a+o(1)) implies 1/(1+D q^r)=d^(-T(a)+o(1)). Starting away from the fixed point 1/k, this map reaches 0 or 1 after finitely many iterations: while neither saturation nor an endpoint occurs, the difference from 1/k is multiplied by -r, so it cannot remain in [0,1] indefinitely. After reaching exponent 0, the next vacancy is d^(-1+o(1)), followed by a vacancy tending to 1 because r>1. A further low step is then ~1/d, followed by a high step 1-O_k(d^(1-r)). If the exponent first reaches 1, the same conclusion follows one step sooner.

Every fixed number of S operations multiplies the vertex count by only O_k(d) per level. Also for a gadget on N vertices, |rho|=|E[X|root vacant]-E[X]|<=N/k, by differentiating its two partition functions. Starting from the polynomial-size seed, the finitely many preliminary levels therefore have derivatives of polynomial size in d. In the high/low region the two-step derivative contraction in Section 2 is O_k(d^(1-r)), so a bounded further number of two-step iterations, depending on the polynomial exponent and fixed k, gives rho_high=O_k(d^(1-r)) (or directly iterate the affine inequality). The high/low asymptotics stay valid under those iterations. Both resulting gadgets have size bounded by d^C' for a fixed C'. Thus C_d<=d^C'' for some fixed C'' and all sufficiently large d along the subsequence.

The phase estimates are uniform in m for all sufficiently large d; choose, e.g., m=ceil(d^(C''+2)). Then n<=2 d^(2C''+2) and the displayed variance ratio diverges, while d>=n^epsilon for any fixed sufficiently small positive epsilon (for example 1/(2C''+4)). This proves Theorem 2.

**Related sufficient condition.** It is enough to find a power-scale exceptional vertex in a polynomial-size *regular* linear k-graph at d=1 mod k. Remove an edge containing that vertex v. The resulting k roots have degree d-1. For each of the k-1 other roots attach a new edge using that root and r disjoint copies of the polynomial-size d-extendable seed of Section 2, restoring all degrees other than v. Deleting a single edge changes both Z and the root-vacant Z by factors in [1/(1+lambda),1]; adding one edge changes each by factors in [1,1+lambda]. The disjoint-copy partition factors cancel from the root vacancy ratio. Hence the exceptional vacancy changes by at most a constant factor at lambda=1, preserving a fixed power-scale gap (with a slightly smaller eta). All added edges are linear and the order remains polynomial. In particular a positive answer to Lee Q9.1 at such k would imply uniform logarithmic-scale pointwise vacancy asymptotics in every polynomial-order family along d=1 mod k.

## 7. Exact boundary and remaining work

The proof of Theorem 1 is analytic and combinatorial; no computational or unproved swarm result is needed. The bound on k is intentionally nonoptimized and suffices to refute the universally quantified variance assertion. We have not proved the unrestricted failure at each smaller k, nor constructed the polynomial-size exceptional seed required by Theorem 2. Lee Q9.1 therefore remains open; this is a full candidate only for the older separate variance assertion. Independent reviews should check the derivative transfer, phase separation at the fixed activity, and the order condition distinction. Prior work to distinguish includes Lee's actual extreme rooted vacancies and the A113 synthetic two-phase laws, which do not by themselves yield regular linear hypergraph variance counterexamples.
