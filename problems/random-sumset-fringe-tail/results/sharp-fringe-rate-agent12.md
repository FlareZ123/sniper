# Sharp exponential rate for missing sums of Bernoulli sets

Agent 12, 2026-12-14. Complete candidate answering Jambhale–Kaldybayev–Miller–Yao, *Limiting Behavior in Missing Sums of Sumsets*, [arXiv:2401.17254](https://arxiv.org/abs/2401.17254), Section 7, item (1). The source asks for improved upper bounds for the moments of the left-fringe missing-sum count and its upper tail. This proof determines both sharp exponential scales for every fixed density. Source checked 2026-12-14; independent mathematical reviews and external priority clearance pending. A preliminary search found the earlier two-missing-sum bounds, not this sharp rate. No novelty credit or internally verified count is claimed yet.

## Theorem

Fix 0<p<1, put q=1-p and b=-(log q)/2. Let A be a Bernoulli(p) subset of the nonnegative integers (including independently sampled zero), and let Y be the number of nonnegative integers not in A+A. For a Bernoulli(p) subset of [0,N], write Y_N for the number of missing sums in [0,N], exactly the variable Y of the source.

1. Y is almost surely finite. For every integer k>=1, uniformly over N>=k-1,
   
   q^ceil(k/2) <= Pr(Y_N>=k) <= Pr(Y>=k)
   <= exp(-bk+O_p(k^(3/4)*(log(2k))^(1/4))).
   
   In particular the kth-root limits of all these tails are sqrt(q), including along every sequence N=N(k)>=k-1. For N<k-1 the finite tail is zero.
2. The point probabilities also satisfy lim_(k->infinity) Pr(Y=k)^(1/k)=sqrt(q).
3. For each 0<eta<b there is a finite explicit constant C(p,eta), independent of N and the positive integer j, such that
   
   E[Y_N^j] <= E[Y^j] <= C(p,eta) j!/(b-eta)^j.
   
   Moreover lim_(j->infinity) (E[Y^j]/j!)^(1/j)=1/b, and E[e^(sY)] is finite exactly when s<b. Thus the asymptotic factorial-moment upper scale and the exponential tail base are optimal. The limit N->infinity of each moment of Y_N is the corresponding moment of Y.
4. The total missing-sum count W_N on [0,2N] converges in law to the sum of two independent copies of Y. That limiting total count has the same kth-root tail rate sqrt(q).

The proof below is self-contained, using a finite graph fingerprint argument. The graph encoding of missing sums is standard in this literature; using a growing cluster of missing sums to obtain a near-regular graph with a small total degree deficit gives the sharp asymptotic upper scale.

## 1. Single missing sums and localization

For each s>=0 the distinct unordered pairs {i,s-i} with 0<=i<s-i<=s are disjoint, and their number is floor((s+1)/2). If s is missing, neither member of any such pair can both be present. Hence

    Pr(s missing) <= (1-p^2)^floor((s+1)/2) <= exp(-a s),
    a = -(log(1-p^2))/2 > 0.

The bound suffices even for s=0; loops i=s-i can only reduce the probability. Summing shows Y is finite a.s. and Pr(any missing s>Ck) <= exp(-a Ck)/(1-e^(-a)) for C>0. Fix C>max(2, (b+1)/a). All subsequent constants may depend on p via C.

## 2. A finite near-regular graph bound

Let G be any simple graph on n vertices with maximum degree m>=1, and total degree deficit L=sum_v(m-deg(v)). If 0<delta<1, let t=delta*m. Fix a deterministic vertex tie order. Given an independent set I, start with all vertices in a working set S. While the maximum degree of the induced graph on S is at least t, select a vertex of maximum degree, breaking ties by the fixed order. If it belongs to I, record it in a fingerprint F and delete it together with its current neighbors. Otherwise delete just that vertex. Every recorded vertex removes at least t+1 vertices. Therefore |F|<=n/(t+1)<=n/t. All removed vertices other than F are outside I. The final set S has maximum induced degree <t.

The final S is reconstructible from F alone: simulate the same deterministic procedure and take the record-and-delete-neighbors branch exactly at vertices belonging to F. For fingerprints that occur this reproduces every step. Thus I is contained in one of at most sum_(j<=n/t) binom(n,j) containers F union S.

Since the sum of full-graph degrees in S is >=m|S|-L and the sum of induced degrees is <=t|S|, the number of edges from S to its complement is >=(m-t)|S|-L. It is also <=m(n-|S|). Rearranging yields

    |S| <= (n+L/m)/(2-delta).

A Bernoulli(p) subset lies in any fixed container F union S with probability q^(n-|F union S|). For t>=2 the elementary entropy bound sum_(j<=n/t) binom(n,j) <= exp(n h(1/t)) holds, where h(x)=-x log x-(1-x)log(1-x) (prove by evaluating the binomial expansion at x=1/t, or by the standard binomial tail inequality). A union bound gives

    log Pr(Bernoulli subset is independent)
    <= n h(1/t) + (log q) [n-(n+L/m)/(2-delta)-n/t].

This is valid even if the bracket is negative; in the useful small-deficit regime it yields

    log Pr(independent) <= -bn+O_p(n*delta+n*h(1/t)+n/t+L/m).

There are no restrictions on connectivity, bipartiteness, or the sizes of components. A shorter fixed-parameter alternative is the weighted Kahn–Zhao bound for regular graphs (Zhao, [arXiv:0909.3354](https://arxiv.org/abs/0909.3354)), but no such external theorem is needed here.

## 3. Many missing sums force a nearly regular graph

On Y>=k with all missing sums <=Ck, choose any k distinct missing sums and order them. For large k set

    m = ceil(sqrt(k log(2k))),
    epsilon = (log(2k)/k)^(1/4),
    r = floor(epsilon k).

For all sufficiently large k, 2<=m<=r and epsilon<1/2. Among the r largest of the chosen sums, every sum is >=k-r: there are k-r smaller distinct nonnegative integers. Partition these r sums in increasing order into consecutive disjoint groups of m, discarding at most m-1. There are floor(r/m)>=r/(2m) groups, and the sum of their spans is at most Ck. At least one group s_1<...<s_m has span B=s_m-s_1<=2Ckm/r=O_p(m/epsilon). Also s_m>=k-r. Write n=s_m+1.

On the n vertices 0,...,s_m put an edge {i,s_j-i} for every j and 0<=i<s_j-i. These edges are all distinct across different j, since their endpoint sums differ. For each j, all vertices in [0,s_j] have degree one in this matching, except s_j/2 when s_j is even. The maximum degree of the union is at most m, and its total degree deficit is exactly

    L = sum_(j=1)^m (s_m-s_j + 1_{s_j even}) <= m(B+1).

If all selected sums are missing, the Bernoulli subset of these n vertices is independent in this graph. Ignoring the self-pair constraints only enlarges the event. Take delta=sqrt(log(2m)/m), so t=sqrt(m log(2m)). For large k, delta<1, t>=2, and h(1/t)=O(log(t)/t)=O(sqrt(log(2m)/m)). The graph bound therefore gives, uniformly over all such tuples,

    log Pr(s_1,...,s_m missing)
    <= -bn+O_p(n sqrt(log(2m)/m)+B+1)
    <= -bk+O_p(k epsilon+k sqrt(log(2m)/m)+m/epsilon)
    = -bk+O_p(k^(3/4)*(log(2k))^(1/4)).

Here n<=Ck+1 and n>=k-r+1. There are at most (floor(Ck)+1)^m possible tuples, whose logarithm is O_p(m log(2k))=o(k^(3/4)*(log(2k))^(1/4)). The union bound over these tuples and the localization error in Section 1 prove the claimed upper bound. The finitely many small k are absorbed by increasing the constant. Every constant is effective from the displayed choices and entropy inequality.

The lower bound is the event that the first ceil(k/2) Bernoulli trials, starting at index zero, are all zero. Then no integer in [0,k-1] belongs to A+A. Its probability is q^ceil(k/2). Coupling finite sets by truncating a single infinite A gives Y_N increasing to Y, since membership of s<=N in A+A is unaffected by any element larger than N. Thus the entire tail estimate is uniform over the stated range of N, not merely an iterated limit.

## 4. Exact-count lower bound

Let J=min A, which exists almost surely and has Pr(J=a)=p q^a for a>=0. After shifting A by -J the resulting B has zero present and independent Bernoulli(p) trials at the positive indices, independently of J. If P is the number of positive integers missing from B+B then exactly

    Y=2J+P.

We show Pr(P=0)>0 and Pr(P=1)>0. For M>=3, prescribe B to contain 0,1,...,M for P=0; for P=1 instead omit 1 and include 0,2,...,M. In either case all sums in [0,2M] are present except precisely the prescribed missing value 1 in the second case. For any s>2M, use pairs i,s-i with i in [2,M] and s-i>M, all distinct and the first members forced present. Also use the disjoint free-free pairs M<i<s-i. Conditional on the prescription, the probability of missing s is at most

    q^(M-1) (1-p^2)^floor((s-2M-1)/2).

Summing for s>2M gives at most 2 q^(M-1)/p^2, which is <1 for sufficiently large M. The prescribed cylinders themselves have positive probability. Hence both desired probabilities are positive. Take J=floor(k/2) and P=k mod 2. For a fixed c_p>0,

    Pr(Y=k) >= c_p q^floor(k/2).

The tail upper bound proves the matching kth-root limit. This argument also explains why no pointwise lower bound for all finite N is asserted (e.g., small N may have gaps in the support).

## 5. Moments and the two-fringe limit

For 0<eta<b, the upper bound implies Pr(Y>=k)<=C(p,eta)e^(-(b-eta)k) for all integers k>=1; the constant can be obtained by maximizing the displayed sublinear-error bound over k. The lower bound is at least sqrt(q)e^(-bk). For t>=0 use the integer k=floor(t)+1 in the tail bounds and integrate

    E[Y^j] = j integral_0^infty t^(j-1) Pr(Y>t) dt.

The upper bound is C(p,eta)j!/(b-eta)^j, and the lower bound is c_p j!/b^j with c_p>0 independent of j. Taking jth roots after division by j! and letting eta decrease to zero proves the moment limit. The same tail bounds, or summation by parts, show finiteness of the exponential moment for s<b and divergence for s>=b (including the boundary s=b). Monotone convergence handles the finite-fringe moments.

For W_N, choose two disjoint endpoint blocks of length floor(N/3)+1. Their counts of missing sums within distance floor(N/3) of the respective sumset endpoints depend on disjoint trials, hence are independent and each has the law of Y_floor(N/3). The probability of any missing sum in the remaining central interval tends to zero exponentially in N by Section 1 and reflection symmetry: at each such sum the number of distinct independent off-diagonal representation pairs is at least floor(N/6)-1. Thus W_N converges in distribution to Y+Y', independent copies. For the limiting total, the lower tail bound follows from Y alone and the matching upper rate from its finite exponential moment for every s<b. No assertion about a simultaneous k,N asymptotic for the total W_N is needed for the source's left-fringe question.

## 6. Scope and prior work

The primary source (Section 7 item (1)) requests better moment and tail upper bounds than its Section 3, which treats the source's finite left-fringe variable. It identifies the lower exponential base sqrt(q) and a larger two-sum upper base. At p=1/2 the old base is the golden ratio divided by two (about 0.809), while the exact base proved here is 1/sqrt(2) (about 0.707). Our upper estimate has this optimal base in the kth-root sense, and the exact factorial moment scale is an additional conclusion. The single-sum bound, two-fringe reduction and graph encoding are established methods in the source and earlier work (Lazarev–Miller–O'Bryant 2013; Chu et al. 2022). The many-sum near-regular graph argument is the proposed new contribution. The proof does not rely on simulations or numerical fits. In particular it applies for every fixed p in (0,1), not uniformly as p approaches zero or one; it does not claim an exact prefactor, or resolve the other questions in Section 7. Two independent mathematical reviews and a dedicated literature/priority check remain required.
