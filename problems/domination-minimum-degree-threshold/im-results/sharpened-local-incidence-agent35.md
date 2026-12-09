# Sharpened logarithmic local-incidence thresholds: joint witness-path bounds

Agent35, 2026-12-05. Complete author-level quantitative strengthening of [the explicit local-incidence theorem](local-incidence-replica-reservoir-agent35.md), exact predecessor b00c4ba98ee445851f16d9f0e0b9c36cb8d2cf0c. Independent mathematical reviews and external priority pending; no new original count.

## 1. Statement

Let H have n vertices and at most n distinct edges, with minimum width D, maximum width K, maximum vertex incidence Delta, and B=2+K Delta. Define

    c_1 = 1/log_2(4/3) = 2.4094208...,
    c_2 = 2/log_2(4/3) = 4.8188416....

For every fixed eta>0 there is B_0(eta) such that, if B>=B_0(eta), either of these sufficient conditions implies unimodality and strict upper-half log-concavity of the transversal size sequence:

(i) Unrestricted pair overlap: D >= (c_2+eta) log_2 B.

(ii) Small pair overlap: D >= (c_1+eta) log_2 B and all distinct edge intersections have size r<=rho(eta) D, for a sufficiently small positive constant rho(eta). In particular r=o(D) suffices asymptotically.

All orders n are allowed (the assertion is uniform as B tends to infinity). This strengthens the predecessor's explicit coefficient 10000 and needs no growing-log-n pin budget. The earlier theorem for all B remains valid, and neither displayed constant is claimed sharp.

Graph corollaries: for sufficiently large maximum degree M, both ordinary and total domination polynomials are unimodal with strict upper-half LC if the minimum degree satisfies

    delta >= (4/log_2(4/3)+eta) log_2 M          (all simple graphs),
    delta >= (2/log_2(4/3)+eta) log_2 M          (girth >=5).

Here eta>0 is arbitrary and fixed, with the sufficient degree threshold depending on eta. Constants are approximately 9.6377 and 4.8189 respectively. For the graph corollaries, the factor two converts log_2(2+(M+1)^2) to 2 log_2 M+o(1); apply the hypergraph theorem with a smaller eta to absorb rounding. In girth>=5 the pair intersections of open/closed neighborhoods are at most one and two, respectively. Repeated constraints may be removed, and the actual B tends to infinity since D does.

## 2. Replica switching and probabilities of joint witnesses

We use Sections 1, 3--5 of the exact predecessor for the switching involution, adaptive free-bit reservoir, binomial atoms and adjacent-rank criterion. We reconstruct the relevant bounds here and give the new covariance estimates. For Bernoulli(p) bits conditioned on hitting every edge, write mu_p, q=1-p, a=1-p^2, S=rank, X=indispensable count. Let Y,Z be independent mu_p samples. An edge is active if it has no common selected vertex in Y,Z. Join all vertices of each active edge into a component (isolated vertices included). Switching the two bits on any union of components preserves both hitting events, total weight, and the active graph. Thus for [0,1]-valued local f,g supported on A,C, with E_conn the event some component intersects both,

    Cov(f,g) = (1/2) E[(f(Y)-f(Z))(g(Y)-g(Z)) 1_(E_conn)].   (1)

The complementary contribution vanishes by switching all components meeting A. Any decreasing event in the two replicas has probability at most its unconditioned product probability by Harris, since the event of both being transversals is increasing.

If A,C are disjoint, connectivity implies a shortest path e_1,...,e_l of active edges, starting at A and ending at C. Nonconsecutive edges are disjoint (otherwise take a chord), e_i for i>=2 does not touch A, and e_i for i<=l-1 does not touch C (otherwise shorten from that endpoint). Thus each path has union size at least D ceil(l/2), using alternate edges. In the small-overlap case the stronger bound is lD-(l-1)r, since consecutive intersections have size at most r. All path counts below overcount by original walks but sum probabilities only of paths satisfying these shortest-path restrictions.

Let f_v indicate that vertex v is indispensable. Its support A_v is the union of incident edges, or {v} if isolated. Then |A_v|<=B, any vertex belongs to at most B supports, and

    P(f_v=1) <= Delta q^(D-1).                              (2)

Indeed choose a witness edge containing v and having all other bits zero. Ignore the requirement v itself be selected and apply Harris to the decreasing event.

Crucially, a nonzero product of differences in (1) for f_v,f_w requires an indispensability witness for each of v,w, in one or the other replica. There are at most 4 Delta^2 choices of these two witness edges and replica labels. We bound the probability of their simultaneous necessary zero conditions together with the active-path condition, rather than interpolating separate bounds.

## 3. Unrestricted overlap: variance estimate at c_2

For a fixed v, at most B^2 choices of w have A_v intersect A_w. Their covariance is bounded in absolute value by P(f_v=1), by (1) or its untruncated form and the indicator property. This includes the diagonal. Their total absolute contribution is at most B^3 q^(D-1).

For disjoint supports, take a shortest active path of l edges. The number of (path,w) choices is at most B^(l+2). Specifically, the first edge has at most K Delta^2 choices, each subsequent edge at most K Delta choices, and the last edge touches at most K^2 Delta possible supports A_w. Their product is (K Delta)^(l+2)<=B^(l+2); the isolated-vertex case contributes no path for an indispensable indicator. The supports of the two witness edges are disjoint, even if the witnesses occur in the same replica. Their necessary zero conditions have unconditioned probability at most q^(2(D-1)). Every internal path edge is disjoint from both witness supports. Retain alternating internal edges, at least ceil(max(0,l-2)/2) mutually disjoint edges, and require no common selected bit on them. This is a joint decreasing event, so Harris gives conditional probability at most

    q^(2(D-1)) a^(D ceil(max(0,l-2)/2)).

Multiply by the 4 Delta^2 choices of witnesses and replica labels and sum over paths and w. Pair lengths l=1,2; 3,4; and so on. If B^2 a^D<1 this yields

    sum_w |Cov(f_v,f_w)|
      <= B^3 q^(D-1)
           + 4(B^5+B^6) q^(2(D-1))/(1-B^2 a^D).            (3)

The factor 1/2 in (1) was generously dropped.

For S use single-vertex supports. For fixed v the number of (path,w) choices of length l is at most Delta (K Delta)^(l-1) K=(K Delta)^l<=B^l. Its diagonal variance is <=q by Harris. Alternate path edges give the off-diagonal bound

    sum_(w != v) |Cov(Y_v,Y_w)|
        <= (B+B^2) a^D/(1-B^2 a^D).                        (4)

Fix c=c_2+eta. Choose p_0 in (1/3,1/2) sufficiently close to 1/2 so that, with q_0=1-p_0, a_0=1-p_0^2,

    c log_2(1/a_0)>2,     c log_2(1/q_0)>3.

Both are possible by the definition of c_2. If D>=c log_2 B, then for all p>=p_0, B^2 a_0^D=o(1), B^3 q_0^(D-1)=o(1), B^6 q_0^(2(D-1))=o(1), uniformly as B tends to infinity. Consequently (2),(3) imply

    E_mu X=o(n),    Var_mu X=o(n).                          (5)

Moreover a=(1+p)q<=2q, so the bound (4) divided by q is at most

    2(B+B^2) a_0^(D-1)/(1-B^2 a_0^D)=o(1).

Hence uniformly over the same p range

    Var_mu S <= (1+o(1)) n q <= 2 n q.                      (6)

The joint witness factor is essential to (3): it avoids taking the square root of the path probability and hence doubling the convergence threshold.

## 4. Small overlap: variance estimate at c_1

Assume max pair intersection r<=rho D with rho<1/2. Diagonal contribution is <=Delta q^(D-1). For distinct v,w with overlapping supports, nonzero product of differences again requires a witness for both. If the witnesses occur in different replicas, the necessary zero bits are on disjoint replica coordinates regardless of overlapping vertices. If they occur in the same replica, their witness edges must be distinct: one edge cannot be uniquely hit by two distinct vertices in the same configuration. Their zero sets then have union size >=2(D-1)-r. In every case the Harris bound and the witness choices give an upper bound 4 Delta^2 q^(2(D-1)-r). Summing at most B^2 overlapping supports bounds their total by

    Delta q^(D-1) + 4 B^4 q^(2(D-1)-r).                    (7)

For disjoint supports, choose a shortest active path as above. Every path edge is distinct from both witness edges. For l=1 the single connecting edge must touch both disjoint supports, so cannot be either witness. For l>=2 an endpoint edge equal to its witness would lie entirely inside the corresponding support and force the next path edge also to touch that support, contradicting minimality. All other cases follow from shortest endpoint restrictions. The internal path edges touch neither witness support, and the endpoint edges together intersect the two witness edges in at most 2r vertices (the single edge may touch both when l=1). The path union has size at least lD-(l-1)r. Delete all vertices in the two witness edges from this union, leaving at least lD-(l+1)r vertices, all disjoint from the witness zeros. Requiring no common selected bit on this remaining union and the witness zeros is decreasing; its conditional probability is at most

    q^(2(D-1)) a^(lD-(l+1)r).

The same path and witness counts as in Section 3 then give, when B a^(D-r)<1,

    sum_(w: A_v disjoint A_w) |Cov(f_v,f_w)|
      <= 4 B^5 q^(2(D-1)) a^(D-2r)/(1-B a^(D-r)).           (8)

For S use the stronger path-union bound without witnesses:

    sum_(w != v) |Cov(Y_v,Y_w)|
      <= B a^D/(1-B a^(D-r)).                              (9)

Now fix c=c_1+eta. Choose p_0<1/2 close enough to 1/2 and rho>0 small enough, with rho<1/2, so that

    c(1-rho) log_2(1/a_0)>1,
    c(2-rho) log_2(1/q_0)>4,
    c[2 log_2(1/q_0)+(1-2rho)log_2(1/a_0)]>5,
    c log_2(1/q_0)>1.

At p_0=1/2,rho=0 the respective left sides are c log_2(4/3)>1, 2c>4, c(2+log_2(4/3))>5, and c>1. All strict, so the desired choices exist by continuity. If D>=c log_2 B and r<=rho D, then the denominators in (8),(9) tend to 1 uniformly for p>=p_0, and all terms in (7),(8) tend to zero uniformly. In (8) both powers have nonnegative exponents, so substitute q_0,a_0 directly, and use the third strict inequality. Thus (5) holds in this case too. Equation (9), after division by q using a<=2q, is o(1), yielding (6).

## 5. Fixed-rank transfer, all ranks and both parameter regimes

We repeat the transfer accounting because constants and parameter growth differ from the predecessor. In either case let c be the corresponding sufficient coefficient and use its chosen p_0. The forced-bit bound from the predecessor is

    p <= E_mu Y_v <= p+Delta q^D.

At p_0 the correction is o(1) uniformly as B tends to infinity; indeed c log_2(1/q_0)>1. So the mean rank at p_0 is <n/2 for all sufficiently large B. It increases continuously and strictly to n as p approaches one, since Var S>0 (the all-one and one-zero configurations are allowed once D>=2). For each integer k in [ceil(n/2),n), tune p>=p_0 with E S=k. Then m=nq>=n-k. If n-k<D-1, every k-set and every (k-1)-set hits all edges and X=0, so only n-k>=D-1 matters; in that case m>=D-1 tends to infinity.

If B<=n^(9/20), take the adaptive mask reservoir of the predecessor: choose independent random half R, reveal all outside bits, then reveal all vertices in each edge having <=1 outside selected. The remaining free set F has all its incident edges already hit at least twice outside, so X is measurable in the reveal history and S conditional on the history is C+Bin(|F|,p). Here C is the revealed selected count. Under the base product law of bits and mask, the expected lost reservoir U (sum of widths of edges with <=1 outside selected) satisfies the sharper bound

    E U <= n sup_(d>=D) d(d+1)(5/6)^(d-1)=o(n).

This is independent of K, because p>=p_0>=1/3 and D tends to infinity. Changing one outside-hit indicator changes U by at most K Delta<=B. For large B, E U<=n/16; bounded differences and Harris at fixed mask, exactly as in the predecessor, give

    P_mu(|F|<n/4) <= exp(-n/32)+exp(-n/(128 B^2))
                    <= exp(-n/32)+exp(-n^(1/10)/128).

This is smaller than every inverse polynomial in n, uniformly. The conditional mean T=C+|F|p has variance <=Var S<=2m by (6). Chebyshev gives P(|T-k|<=4 sqrt(m))>=7/8. Since m tends to infinity, the explicit binomial estimates of predecessor Section 4 apply uniformly: for histories with |F|>=n/4 the maximal binomial atom is <=8/sqrt(m); if also |T-k|<=4 sqrt(m), the desired atom is >=exp(-200)/sqrt(m). Indeed success and failure means are at least m/8 and m/4; Stirling and KL<=squared deviation divided by fpq give the exponent <=192. Thus P_mu(S=k)>=exp(-201)/sqrt(m). For a nonnegative history-measurable W<=L,

    E_mu[W|S=k] <= 8 exp(201) E_mu W
       + exp(201) L sqrt(m) [exp(-n/32)+exp(-n^(1/10)/128)].

Apply to X and (X-E_mu X)^2 with L=n and n^2. The exceptional errors are o(n), while (5) gives the main terms o(n). Thus uniformly over the upper-half ranks (including trivial last ranks),

    b_k=E_k X=o(n),    Var_k X=o(n).                        (10)

The exact-rank law is uniform among transversals, and P_mu(S=k)>0 ensures existence. Bounds uniform as B tends to infinity imply all n are allowed for B sufficiently large.

If B>n^(9/20), in both cases D>=c log_2 B>(9/20)c_1 log_2 n>(1+gamma)log_2 n for an absolute gamma>0, since (9/20)c_1>1. A direct elementary fixed-rank union bound suffices. For k>=ceil(n/2), P(good)>=1-n2^(-D)>0. Counting uniquely hit witnesses, dropping the selected-vertex requirement, gives

    b_k <= n sup_(d>=D) d 2^(-(d-1))/(1-n2^(-D))
        = O(n D 2^(-D))=o(1),

uniformly since d2^(-d) decreases for d>=2. Thus no appeal to the original sharp log-n theorem is required even in the large-incidence case.

Finally, double counting adjacent good pairs gives d_k/d_(k-1)=(n-k+1)/(k-b_k), and extension of a uniform good (k-1)-set biases the good k-law by k-X and cannot increase X. Therefore b_k-b_(k-1)<=Var_k X/(k-b_k)<1 in the main case by (10), and directly <1 in the large-incidence case since b_k=o(1). The preceding rank exists since b_k<k. Strictly increasing denominator and decreasing numerator establish strict LC at ceil(n/2)<=k<n, and monotone hitting density times the increasing binomial coefficient gives unimodality. This completes both cases.

## 6. Remaining questions

The coefficients c_2 and c_1 reflect convergence of the shortest-path active-edge bound, not a phase-transition claim. It would be valuable to sharpen this connection bound (especially for high overlap) or establish matching lower examples in terms of local incidence. The graph degree corollaries are independent of order, with significantly smaller asymptotic sufficient constants than the explicit predecessor. No separate original question is counted; independent mathematical review and scoped priority remain pending. The proof is elementary with the exact predecessor's transfer lemma and switch; no new numerical premise.
