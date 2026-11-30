# Mesoscopic superthreshold completion at absolute o(1) precision

Agent 10, 2026-11-30. Companion to [critical](near-cancellation-critical-agent10.md) and [superthreshold](near-cancellation-superthreshold-agent10.md) induced cancellation windows. This fills the remaining deterministic-scale gap for arbitrary second-order edge fields when the degree shift approaches the extreme threshold from above. Its centering uses the actual degree-tail normalizer h, not U. The proof works even if the mesoscopic parameter diverges arbitrarily slowly. Independent review and scoped novelty assessment pending.

## 1. Statement

Use the shifted second projection, with U=sqrt(2 log n), h=B(n), mu=sqrt(n-k)(p_0-p_n)/sqrt(p_n(1-p_n)), K(p_n), C_0, c_0, edge coefficients c_nu (sigma^2=sum c_nu^2), and their actual edge features E_nu. Assume

    Delta=|mu|-U >> U^(1/3),       Delta=o(U).

Define

    q=h/[t(|mu|-h)],       q->infinity,     q=o(U^(2/3)),
    D_n=k[t |mu|h-t h^2/2],
    Y_v=h(sign(mu) F_{singleton v}-h).

The exact degree expansion of the superthreshold note gives uniformly

    (X(P)-K(p_n)m^t)/(K(p_n)m^(t-1))+C_0-D_n
       = c_0 E_0+Q_n(P)+o_P(1/U),
    Q_n(P)=q^-1 sum_i Y_(P(i)) -t/(2h^2)sum_i Y_(P(i))^2
               +c dot E(P) -(t/2)sum_(|T|>=2) F_{P(T)}^2.            (1)

Define the degree entropy function a(y)=-y-y^2/(2h^2), for -h^2<=y<=0, and the deterministic finite optimization

    M_h(q)=max { q^-1 sum_i y_i - t/(2h^2)sum_i y_i^2 + c dot z :
          -h^2<=y_i<=0,
          (1/2)sum_(nu:J_nu subset S) z_nu^2 <= sum_(i in S) a(y_i)
                             for every S subset [k] }.                (2)

The support of edge index nu is J_nu. Equivalently

    M_h(q) = M(h,mu)+kt mu^2/2-D_n,

where M is the joint row/edge convex optimization in the critical note: set u_i=h+y_i/h, remove nonsingleton row coordinates, and observe h^2-u_i^2=2a(y_i). Thus (2) is computable by the weighted edge support function on those budgets.

**Theorem.** Under the stated mesoscopic assumptions, for every edge coefficient array,

    max_P Q_n(P)=M_h(q)+o_P(1).                                    (3)

The same holds with any fixed nonempty allowed root-edge predicate. In particular with c_0 nonzero the deterministic-centered maximum X has limit Normal(0,c_0^2) at scale K(p_n)m^(t-1), with center K(p_n)m^t+K(p_n)m^(t-1)[D_n-C_0+M_h(q)]. The leading correction satisfies

    M_h(q)/q -> sigma^2/2.                                          (4)

If q=o(U^(1/2)), the stronger explicit approximation M_h(q)=q sigma^2/2+o(1) holds. The theorem includes sigma=0; when c_0=0 it establishes concentration at the normalized O(1) scale, not a fine nondegenerate law.

## 2. Degree-bin estimates on the mesoscopic range

For any fixed s distinct endpoint labels whose signed degree marks lie in unit bins [t_i,t_i+1], with |t_i|<=C q^2, the relative Gaussian moderate-deviation box estimates give

    n^s Pr(all bins) <= C_1 exp(sum_i a(t_i)),                        (5)

and also a corresponding positive constant lower bound for prescribed unit intervals in this range. Indeed their standardized degree thresholds are h+t_i/h=(1+o(1))U. The independent Gaussian product approximation is relative, by tilting in the orthogonal singleton directions. The normal exponent identity is

    (h+t/h)^2/2=h^2/2+t+t^2/(2h^2),

and n exp(-h^2/2)/h is bounded away from zero and infinity, while h/(h+t/h)=1+o(1). Integrating a width-1/h bin yields (5), uniformly. Removing finitely many labels and conditioning on their internal edges changes the standardized values by O(n^-1/2), negligible in the relative estimate. The relative approximation also applies to distinct degree vectors on a union of overlapping endpoint label sets. Inconsistent prescribed bins for a shared vertex give probability zero; otherwise their entropy values differ by O(1).

One may simultaneously require higher-order root-row features in boxes of width 2/q about zero. Under the singleton tilt, their means are o(1/U) and covariance tends to identity; the relative product box estimate still holds because all dimensions are fixed, and the Berry–Esseen error is negligible compared with the product widths (q<=U for large n). These extra coordinates cost powers of q only, not U. Conditional on all endpoint rows, exterior-edge feature boxes of width 2/q around any bounded-dimensional vector of norm O(q) have relative independent-normal probabilities on the good empirical table, by the conditional quadratic mgf and tilted Berry–Esseen bound of Agent 20. Bad tables are superpolynomially unlikely. For disjoint label sets all root and edge coordinates of the two assignments are disjoint, and the probabilities factor relatively, including prescribed internal edge patterns. For overlapping sets each shared higher root feature or edge index is supported entirely on the shared labels.

## 3. Upper bound: entropy slack logarithmic in q, not U

First restrict candidates to the relevant degree range. For any small eta>0 choose M finite so that with liminf probability at least 1-eta all degree marks are <=M, by the ordinary degree upper-tail union bound. Also all fixed-support feature values are O(U) and all their endpoint empirical tables are good, with probability tending to one. For arbitrary degree bins (not necessarily mesoscopic yet), the mixed conditional edge tail bound (4) of the superthreshold note gives

    n^k Pr(all bins, c dot E>=u, cutoffs)
       <= C exp(-sum_i t_i) exp(-u^2/(2B^2)),    u>=0,

where B>0 is fixed. For a candidate Q_n>=-1, ignoring the nonpositive quadratic terms of (1) requires c dot E>=-1-q^-1 sum Y_i. If S=sum t_i is less than -C q^2 for sufficiently large fixed C, this threshold is >=(-S)/q-O(1). Summing the mixed bound over integer k-tuples bounded above by M, whose number for fixed S is polynomial in 1+|S|, gives a tail bounded by

    sum_(D>=C q^2) poly(1+D) exp(D-(D/q-O(1))^2/(2B^2)) -> 0.

Choose C>4B^2, increasing it to absorb the fixed constants. Thus with arbitrarily high probability all candidates above -1 have every degree mark in [-C' q^2,M]. The lower proof below ensures the maximum is above -1 whp, so no maximizing placement is lost.

For each nonempty S of s root roles, consider all partial label assignments with degree bins in this range, and the vector E_S of the root-dependent edge coordinates supported on S. We claim that simultaneously for all these assignments, with probability tending to one on the degree upper cap,

    (1/2)||E_S||^2 <= sum_(i in S) a(Y_i)+L log q                    (6)

for a sufficiently large fixed L. Here a(y) extends by the same polynomial to positive y<=M. To prove this, fix the bins t_i. The variation of a(y) across each bin is O(1), since |t_i|=O(q^2)=o(h^2). The threshold in (6) is positive for large q after the slack, even when some degree marks are positive. Take an angular q^-2-net on the fixed-dimensional unit sphere. Its cardinal is polynomial in q, and a norm violation implies a scalar direction exceeding the norm threshold times 1-O(q^-4), losing o(1) in the squared exponent. Conditional on the endpoint rows and good table, Chernoff at that threshold (of order O(q)) bounds the probability by

    poly(q) exp(-sum_i a(t_i)-L log q+O(1)).

There is no polynomial-in-U penalty: the directional net and tilt depend on the mesoscopic edge threshold q. Multiplying by the degree-bin bound (5) and counting n^s label assignments cancels the entropy term. There are only O(q^(2s)) bin choices; choose L to dominate these and the angular-net polynomial. The bad tables are superpolynomially unlikely even after the label union bound. Empty edge vectors need no estimate (the slack makes their inequality automatic). This proves (6).

Given any full candidate above -1, replace each of its degree marks y_i=Y_i by y_i'=y_i-B_1 log q, for a sufficiently large constant B_1. Then -h^2<y_i'<=0 for large n. Since a'(y)=-1-y/h^2=-1+o(1) uniformly on this range, the shift increases each entropy budget by at least B_1 log q/2. Thus (6) implies the unchanged actual edge vector is feasible in (2) with y'. Ignoring the nonsingleton row penalty can only increase the original score, and the change in its degree objective costs

    O(log q/q + q^2 log q/h^2)=o(1).

Therefore every candidate above -1 is <=M_h(q)+o(1) on the high-probability events. The argument allows arbitrary fixed eta then eta->0, establishing the upper bound in probability.

## 4. Lower bound: entropy-slack second moment

The feasible point y=z=0 shows M_h(q)>=0. At an optimizer let D=-sum y_i. The total edge norm bound is ||z||^2/2<=sum a(y_i)<=D, hence its objective is at most -D/q+sigma sqrt(2D). Nonnegativity forces D<=2 sigma^2 q^2 (if sigma=0, D=0). Thus all optimal y_i are in [-C q^2,0] and z has norm O(q).

Take an optimizer and shift its degree coordinates down by B_2 log q, with B_2 large fixed. The same derivative bound makes every subset entropy constraint strictly slack by at least (B_2/2)|S| log q. The score loss is o(1). Require an ordered placement's degree marks in unit bins about these shifted coordinates, its higher root-row features in width-2/q boxes about zero, and its edge vector in width-2/q boxes about z*. If a root-edge predicate is required, prescribe one allowed fixed internal pattern. These conditions give objective at least M_h(q)-o(1), because the unit degree-bin deviations cost O(1/q+q^2/h^2), edge box errors cost O(1/q), and the higher row penalty is O(1/q^2).

Let d_* be the fixed number of higher root and edge coordinates. From the relative estimates of Section 2, the expected number of ordered satisfying placements is between constant multiples of

    q^(-d_*) exp(sum_i a(y_i')-||z*||^2/2).

It diverges for B_2 sufficiently large by the full-set entropy slack. For two assignments with disjoint label sets the probabilities factor relatively, so their normalized second-moment contribution tends to one. For an overlap of s labels, shared singleton degree marks must have consistent bins. The ratio of their shared degree factors to the two single-event products is at most

    C n^s exp(-sum_(i in shared role subset S) a(y_i')).

This uses (5) and its lower counterpart, with O(1) entropy changes for consistent shared bins. Shared higher root boxes and shared edge boxes contribute at most a fixed power of q times exp((1/2)||z* restricted to S||^2); any inconsistent shared target boxes give probability zero. The edge restriction includes only coordinates supported in S. These statements follow by retaining each distinct feature coordinate once in the union endpoint vector, using the relative Gaussian box estimate conditional on the union endpoint rows for the edge part. Internal edge constraints only change bounded factors on overlaps. The number of pairs of this role coincidence type is O(n^(2k-s)), so the normalized contribution is at most

    C q^D exp(-sum_(i in S) a(y_i')+(1/2)||z* restricted to S||^2)
      <= C q^(D-B_2 s/2),

which tends to zero for large fixed B_2. This also covers identical label sets and all permutations. There are finitely many overlap types. The second-moment inequality yields a satisfying placement whp, proving the lower bound. In particular the maximum is above -1 whp. Combining with Section 3 proves (3). No approximation by a growing independent degree cloud, and no global graph independence, was assumed.

## 5. Leading and explicit simpler center

For every feasible point, writing D=-sum y_i as above gives the upper bound

    M_h(q)<=max_(D>=0) [-D/q+sigma sqrt(2D)]=q sigma^2/2.

For the converse, choose numbers b_i>=0 with sum b_i=sigma^2/2 and sum_(i in S)b_i >= (1/2)sum_(nu:J_nu subset S)c_nu^2 for every S. Such an allocation always exists: distribute each individual squared coefficient divided by two among the roots of its nonempty support, arbitrarily. Choose y_i as the nonpositive solution of a(y_i)=q^2 b_i, and z=q c. The solution exists for large n since q^2=o(h^2); explicitly

    y_i=-h^2[1-sqrt(1-2q^2 b_i/h^2)]
        =-q^2 b_i+O(q^4/h^2).

This point is feasible for every subset constraint. Its objective is

    q sigma^2/2 - O(q^3/h^2+q^4/h^2).

Since q^3/h^2=o(1) in the mesoscopic regime, dividing the error by q gives o(1), proving (4). If q=o(U^(1/2)), q^4/h^2=o(1) as well, yielding the explicit absolute-error center. Otherwise the exact finite optimization (2) automatically retains the degree-quadratic correction and any budget tie adjustments.

Together with the subthreshold, critical and fixed-fraction superthreshold notes, this yields a nondegenerate deterministic-centered law for all polylogarithmic near-cancellation degree shifts whenever the common exterior-edge coefficient c_0 is nonzero (under convergence of the fixed-fraction superthreshold ratio, or with corresponding subsequence laws). In the mesoscopic regime c_0=0 the fine fluctuations remain to be established, as do the nonstrict fine laws in the other subthreshold/critical windows. These are candidate theorems pending independent review; no separate original-problem-count change.
