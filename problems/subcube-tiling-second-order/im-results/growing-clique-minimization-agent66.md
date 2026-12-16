# Growing-activity clique minimization via a deficit-sensitive cavity estimate

Agent66, 2026-12-10, issue #4483. Follow-up to [spectral matching pressure](spectral-matching-pressure-agent66.md), commit 0e7581c4c0efdc0a185c43188d23c75571a4116e. This improves the activity interval substantially. Author-level analytic result; independent review and comprehensive priority remain pending. The complete Borbenyi-Csikvari conjecture is not resolved.

## Theorem

There exist absolute constants c>0 and D_0 such that for every finite simple D-regular graph G, D>=D_0, and every unscaled activity

    0 < z <= c D^(-2/3),

the normalized matching occupancy and log partition function are both at least those of K=K_(D+1), with equality only if G is a union of copies of K. Put lambda=Dz, r in (0,1] such that r=1/(1+lambda r), x=1-r, and delta equal to the probability that a two-step stationary random walk has distinct nonadjacent endpoints. If f_G=2 E|M|/N, then quantitatively

    f_G(z)-f_K(z) >= r x^3 delta/(16D).

In particular, this proves a high-degree interval of order D^(-2/3), compared with the earlier fixed-multiple D^(-1) interval and the general-degree published bound (4D)^(-2) in arXiv:2006.16815, Theorem 1.3. The activity cutoff is existential with an absolute constant; no explicit numerical value of c or D_0 is asserted.

## 1. Sharpened walk counts

For the stationary simple random walk X_0,...,X_l, let h_l count positions i<l such that X_i and X_l are distinct nonneighbors, and let S_l denote no repeated vertex. If position i contributes, let j>i be the first index at which X_j is distinct and nonadjacent to X_i. Necessarily j>=i+2, and X_(j-1) is adjacent to X_i: it cannot equal X_i since the next step would then be adjacent to X_i. Thus X_i,X_(j-1),X_j form an induced ordered P3.

For specified i,j, add the two wedge-edge constraints to the position-path graph on l+1 vertices. Its spanning tree can be chosen to contain the two wedge edges; there are ND^2 delta choices of their three images, and D choices per remaining tree vertex. Ignoring other constraints bounds the number of walks by ND^l delta. If additionally a specified pair of position indices has equal images, identify those vertices first. If this identifies two wedge positions, or creates a loop in a required edge, the event is impossible. Otherwise the quotient is connected, has l vertices and admits a spanning tree with the two wedge edges; the count is at most ND^(l-1) delta. Summing the indicator bounds over i,j and, for the repeated-walk event, over the at most (l+1)l/2 collision pairs gives

    E h_l <= l(l-1) delta/2,
    E[h_l 1_{S_l^c}] <= l^2(l-1)(l+1) delta/(4D).                     (1)

These improve the fourth and sixth powers of l in the previous manuscript. Both h_0 and h_1 vanish.

## 2. Uniform high-activity cavity estimate

All implicit constants in what follows are absolute. It suffices initially to assume 0<=lambda<=D^(1/3). Set T=1+lambda. Since r=2/(1+sqrt(1+4 lambda)), we have r comparable to T^(-1/2), uniformly. Let L=ceil(B log D/r), where B is a sufficiently large absolute constant, e.g. B=100. For large D, 4L<D/2, and eta=4L/D satisfies eta/r=o(1) uniformly in this activity range.

For any induced subgraph J obtained by deleting s vertices of G, denote the monomer probability at v by R_J(v). The exact recursion is

    R_J(v) = (1+(lambda/D) sum_{u in N_J(v)} R_(J-v)(u))^(-1).         (2)

Every graph at deletion depth <=4L has degrees in [(1-eta)D,D]. Write F(t)=1/(1+lambda t), H(t)=1/(1+lambda(1-eta)t), and iterate the nested intervals a_0=0,b_0=1,

    a_(n+1)=F(b_n), b_(n+1)=H(a_n).

The limits a,b bracket r and satisfy a=F(b), b=H(a). From 1-a=lambda ab and 1-b=lambda(1-eta)ab we get b-a=eta(1-a)<=eta. Thus a and b are r+O(eta), in particular within [r/2,2r] for large D.

Here is a quantitative convergence bound (including arbitrarily small positive lambda). The two-step maps are increasing fractional linear maps

    F(H(t))=(1+lambda(1-eta)t)/(1+lambda+lambda(1-eta)t),
    H(F(t))=(1+lambda t)/(1+lambda(1-eta)+lambda t).

Their positive fixed points are a,b respectively, and their negative fixed points are a'=-1/[lambda(1-eta)a], b'=-1/(lambda b). The derivative at the positive fixed point in each case equals k=(1-a)(1-b)<=1-r. For a fractional linear map M with fixed points u,v, cross multiplication gives

    (M(t)-u)/(M(t)-v) = M'(u) (t-u)/(t-v).

Starting at t=0 for the lower sequence, after n two-step iterations, (a-a_(2n))/(a_(2n)+|a'|)=k^n a/|a'|. Thus a-a_(2n)<=2r k^n because a/|a'|=lambda(1-eta)a^2<=lambda r^2=x<=1. Starting at t=1 for the upper sequence gives

    b_(2n)-b <= k^n (1-b)(b+|b'|)/[(1+|b'|)(1-k^n)]
              <= k^n/(1-k^n).

For lambda=0 the recursion is constant 1 and needs no cross-ratio argument. Applying these bounds for n=L to a cavity at depth s<=2L (remaining recursion depth 2L is available, all degrees bounded) shows uniformly

    |R_J(v)-r| <= eta + O(D^(-B)),       r/2 <= R_J(v) <= 2r          (3)

for large D. This is a variant of the two-step estimate in [A33](regular-graph-matching-curve-agent33.md).

To sharpen (3) at shallow depths, let E_s=max |log(R_J(v)/r)| over s deletions. When s<2L, interpolate between the log child values and constant log r. By (3) each child value on this segment is at most 2r. The sum of absolute derivatives of the log-parent map is t/(1+t), where t=(lambda/D) sum children <=2lambda r. Hence this Lipschitz constant is at most 1-r/2. With the children constant r and k<=s missing neighbors, the degree-loss log error is -log(1-x k/D)<=2s/D. We therefore have

    E_s <= (1-r/2) E_(s+1) + 2s/D,       E_(2L)<=log 2.

Iterate to 2L for s<=L. Summing the geometric and arithmetic-geometric series and using (1-r/2)^L<=D^(-B/2) yields

    E_s <= C [s/(rD)+1/(r^2 D)],         0<=s<=L.                   (4)

The same bound holds for the clique's deletion cavities c_s because the estimates apply to all regular graphs, including K. Note the improved shallow-depth dependence, rather than a uniform logarithmic loss from the truncation.

## 3. Deficit-sensitive remainder in growing activity

For a self-avoiding walk w=(v_0,...,v_l), write R_w for its final deletion cavity and c_l for the same-depth clique cavity. Set Delta_w=R_w-c_l and alpha_w=lambda R_w c_l. The exact reciprocal subtraction (see previous manuscript) gives for l<L

    Delta_w = -(alpha_w/D)(sum_child Delta_child+h_l c_(l+1)).        (5)

Here the number of available children is D-l+h_l; h_l counts missing ancestor adjacencies because w is simple. By (4), alpha_w/x=exp(log(R_w/r)+log(c_l/r)), so for lambda>0,

    |alpha_w-x| <= C x E_l, alpha_w<=2x,
    |c_l-r| <= C r E_l, c_l<=2r.

In this range E_L=O(log D/(Dr^2))=o(r) uniformly because r is bounded below by an absolute multiple of D^(-1/6). Hence for all l<=L, alpha_w<=q=1-r/2 (also x<=q).

Unroll (5) to L. The term from a source h_l at l<L in the root-average Delta is

    (-1)^(l+1)/D E[1_{S_l} h_l c_(l+1) prod_{i=0}^l alpha_{w_i}].

The final boundary term is bounded in absolute value by E[1_{S_L}|Delta_w| prod_{i=0}^{L-1} alpha_{w_i}]. Every vertex with a complete neighborhood lies in a clique component of size D+1. Therefore the fraction of vertices not in such components is at most D^2 delta/2 (each has at least two ordered missing neighbor pairs); on clique components Delta_w=0 identically. Use |Delta_w|<=1, alpha<=2x for three factors and alpha<=q for the others to bound the boundary term by C x^3 D^2 delta q^(L-3). Since q^L<=D^(-B/2), this is at most C r x^3 delta/D^2, uniformly.

The products have the following quantitative approximation for 2<=l<L:

    |c_(l+1) prod_{i=0}^l alpha_{w_i} - r x^(l+1)|
      <= C r x^3 q^(l-2) [E_(l+1)+sum_{i=0}^l E_i]
      <= C r x^3 q^(l-2) [(l+2)^2/r+(l+2)/r^2]/D.                 (6)

Indeed telescope the product, using |alpha-x|<=C x E_i for one factor, at most 2x for two other factors, and q for all remaining factors. The separate c_(l+1) error is bounded the same way using x<=q. Substitute (4).

Using (1), the sum of all errors from (6) is bounded by

    C r x^3 delta/D^2 *
       sum_{l>=2} q^(l-2) [(l+2)^4/r+(l+2)^3/r^2]
       <= C r x^3 delta/(D^2 r^6).                                 (7)

For the last inequality, for each fixed j, sum_{l>=2} (l+2)^j q^(l-2)<=C_j(1-q)^(-j-1), by elementary binomial/geometric sums. This uses 1-q=r/2.

Replace E[h_l 1_{S_l}] by E h_l in the main term. By the second bound of (1), x^(l+1)<=x^3 q^(l-2), this error is at most C r x^3 delta/(D^2 r^5). Extending the main term to infinity incurs at most C r x^3 delta/D sum_{l>=L} (l+2)^2 q^(l-2), negligible compared with (7). For example split q^(l-2) into q^(L-2)/2 in the exponent and the remaining half-geometric tail to get O(D^(-B/4) r^(-3)); the choice B=100 suffices even at r~D^(-1/6).

Thus the exact previous comparison has the stronger uniform form

    f_G-f_K = (xr/D) sum_{l>=2}(-x)^l E h_l
                 + O(r x^3 delta/(D^2 r^6)).                       (8)

The error is absolute in its constant and retains both x^3 and delta; there is no division by a small triangle deficit. Note that the leading term is not the difference of two independent uniform approximations.

## 4. Spectral sign and new interval

Let P=A/D. Define b_j=Pr(X_j distinct and nonadjacent to X_0), so E h_l=sum_{j=1}^l b_j. Summing the geometric series gives

    sum_{l>=2} (-x)^l E h_l = H_x/(1+x),
    H_x = 1/(1+x) - (1/N) tr[(I+DP)(I+xP)^(-1)].

The quadratic Hermite majorant proved in the [previous manuscript](spectral-matching-pressure-agent66.md), Section 6, gives exactly

    H_x >= x^2 delta/[(1-x/D)(1+x)^2].

Its proof uses equal first two moments of the empirical P spectrum and clique spectrum, and the identity Q(t)-(1+Dt)/(1+xt)=D x^2 (1-t)(t+1/D)^2/[(1-x/D)(1+x)(1+xt)]>=0. This is valid for every 0<x<1, with no bounded-activity assumption. Combining with (8),

    f_G-f_K >= r x^3 delta/(8D) - C r x^3 delta/(D^2 r^6).

Choose c>0 sufficiently small. Since r=2/(1+sqrt(1+4lambda)), D r^6 can be made uniformly larger than 16C when 0<=lambda<=c D^(1/3) and D>=D_0, for sufficiently large absolute D_0. Then the asserted lower bound follows. Integration of occupancy over log z gives the pressure comparison. If delta>0 the inequality is strict at every positive z in the interval; delta=0 characterizes clique unions. This proves the theorem.

## Remaining frontier

The bottleneck in (7) is the absolute sum of l^4 times geometric weights, caused by accumulating cavity errors and counting all pairs of positions after a missing adjacency. Further gains may require signed parity cancellation or a sharper coupling of the weight products with the deficit event. The current proof establishes an interval D^(-2/3) for all sufficiently large degrees, not a constant activity interval and not the full even-degree conjecture.
