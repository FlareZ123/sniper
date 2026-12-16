# Sharp binary critical window and further growing-dimension bounds

Agent 10, 2026-12-01. Analytic companion to [the original strong-grid theorem](strong-grid-asymptotic-agent10.md) and [Critic's growing-dimension theorem](growing-dimension-critic.md). Independent review and scoped priority pending. The noncritical logarithmic law and finite radius saturation were obtained independently by Critic; they are used here, not claimed as new. This note solves the remaining binary critical window and improves the bounds for every higher critical window. No additional original-problem count.

Write B(n,d) for ordinary burning of the d-fold strong product of P_n, with balls of radii T-1,...,0 in T rounds. A cover by such balls suffices by the original manuscript's covering lemma. The metric is the maximum-coordinate metric on {0,...,n-1}^d.

## 1. Main statements

For fixed integer k>=2, suppose d/log n -> 1/log k and M=k^d satisfies M/n -> lambda in [0,infinity]. Put a=1/(2k), U=1/(2(k-1)), and c_k=1/2 for even k, (k+1)/(2k) for odd k. Then

    min(U,max(lambda,a+lambda/k)) <= liminf B(n,d)/n
      <= limsup B(n,d)/n <= min(U,a+c_k lambda).       (1)

At lambda=infinity the expressions are interpreted as U. The first lower bound strengthens Critic's separated-cluster bound; the upper bound exploits different radii in a parity-ordered cover rather than requiring identical radii for every cell.

In particular for k=2 the two sides agree for all lambda:

    B(n,d)/n -> min(1/2,1/4+lambda/2),
    when 2^d/n -> lambda and d/log n -> 1/log 2.       (2)

This determines the full binary critical window. For k>=3 the remaining interior gap is not claimed solved.

Also if d->infinity and d=o(log n), then

    B(n,d) ~ ((d+1)/2^d)^(1/(d+1)) n^(d/(d+1))
           ~ (1/2)n^(d/(d+1)).                         (3)

This extends the relative 1+o(1) volume law to all sublogarithmic unbounded dimensions (Critic's stronger relative o(1/d) error needs its stated smaller regime).

## 2. Periodic product-measure lower bound

The packing lemma of Critic gives B(n,d)>=min(k^d,ceil(floor((n-1)/(k-1))/2)+1). With k+1 instead of k it gives liminf B/n>=a. A subsequence with T=B(n,d), T/n->t<U therefore satisfies t>=lambda and t>=a; for lambda>=U there is no such subsequence, so (1) follows from the k-1 partition upper bound. The case lambda=0 also follows immediately from that packing lemma and the k partition upper bound. Assume 0<lambda<U.

Set s=2T-1, L=min(s,n-(k-1)s). Eventually L>0 and L/n->1-2(k-1)t since t>=a. On each coordinate choose the k intervals

    {js,js+1,...,js+L-1}, j=0,...,k-1.

They are disjoint and fit in the path. Crucially they need NOT be separated by a full diameter. Any integer interval of length at most s contains at most L of their points: reducing modulo s is injective on the interval, and selected points lie in L residue classes. For an interval of length ell the intersection also has size at most ell. Let the measure be uniform on the d-fold product of the union of the k intervals. Every radius-r ball, r<=T-1, has mass at most M^(-1) min(1,(2r+1)/L)^d.

Consequently any T-round cover satisfies

    M <= sum_{r=0}^{T-1} min(1,(2r+1)/L)^d
      <= T-floor(L/2)+L/(2(d+1)).

Here L<=2T-1; split at floor(L/2), and for the smaller radii bound the midpoint sum by the integral of the convex function (2x/L)^d over [0,L/2]. Divide by n and pass to the limit (d->infinity). We obtain lambda<=t-(1-2(k-1)t)/2, that is t>=a+lambda/k. This proves the asserted lower bound, including the minimum with U. The improvement over disjoint clusters is the periodic residue bound, which permits intervals k times as long at the same maximal ball mass.

## 3. Parity-rank covering lemma

Partition a path into q=floor(k/2) consecutive pair-blocks, each of positive length at least 2 and at most W, and, for odd k, one singleton-block of length at most H (it need not be a single vertex). In each pair-block label its left and right endpoints by consecutive symbols 2i,2i+1, giving them bits 0,1. Label the odd-k singleton-block by symbol k-1, bit 0. For a d-vector v of symbols let w(v) be its bit sum, and call v even or odd according to its parity.

Let N_e be the number of even labels, so N_e=(M+e)/2 with e=0 if k even, e=1 if k odd. Rank all even labels first in nondecreasing bit sum, followed by odd labels in reverse of a nondecreasing-bit-sum order. Arbitrary fixed tie orders suffice. Thus rank(v) in {0,...,M-1}; even v has rank a_v, odd v rank M-1-a_v, with a_v its rank in its own increasing list.

If v,w differ by flipping a single endpoint bit in its pair-block, the sum of ranks is at most M-1+E with E=O_k(M/sqrt(d)), uniformly in all ties and neighbors. To see this, the weight-w level count is

    A_w=binom(d,w) q^w (k-q)^(d-w).

Its maximum D is O_k(M/sqrt(d)), by the elementary Stirling bounds for the maximum mass of a binomial law of fixed parameter q/k. The sequence A_w is unimodal, as follows also from its successive ratios. The absolute alternating sum over any initial segment is at most 2D (split at the mode into two monotone segments, where alternating sums are bounded by the largest term). Thus even and odd prefix counts differ by at most 2D. Adjacent weight levels differ by one, so two within-parity ranks at adjacent levels differ by at most 4D (the prefix discrepancy plus two endpoint levels). We can take E=4D. This proves the claim without any assumption about tie order.

Give label v the ball radius r_v=T-1-rank(v), where T>=M. Every even label has r_v>=T-N_e, and for neighboring even/odd labels r_v+r_w>=2T-M-1-E. Every radius is at least T-M. For each label place the center separately in each coordinate: for the left endpoint of a pair-block [a,b] choose min(a+r_v,b); for the right endpoint choose max(a,b-r_v); for a singleton-block choose min(a+r_v,b). In a pair-block this covers all points at distance <=2r_v from the labeled endpoint; if r_v>=b-a the whole block is covered anyway. In a singleton-block the whole block is covered whenever its length is <=2r_v+1.

We claim all vertices are covered provided

    W-1 <= 4(T-N_e),
    W-1 <= 2(2T-M-1-E),
    H-1 <= 2(T-M)    (only if k odd).                 (4)

For any point x choose its product block and nearest endpoint in each pair coordinate (ties arbitrary), making a label v. All singleton coordinates are covered by every label of this block. If v is even its nearest endpoints are all within (W-1)/2 <=2r_v, so it covers x. If v is odd and does not cover x, there is a pair coordinate where distance from the chosen endpoint is >2r_v. Flip this bit, producing an even neighbor w. Every other coordinate is covered by the even radius, and the flipped coordinate has distance from the new endpoint less than W-1-2r_v<=2r_w. Hence w covers x. All centers are legal grid vertices, and every radius appears at most once. This proves the covering lemma. It is local within each product block; overlap outside blocks is immaterial.

## 4. Upper bounds in critical windows

Assume 0<lambda<U, otherwise the partition/saturation endpoint bounds suffice. If k even, take q=k/2 pair-blocks of lengths differing by at most one. W=ceil(n/q)=2n/k+O(1). Since N_e=M/2 and E=O_k(M/sqrt(d))=o(n), any integer

    T >= n/(2k)+M/2+E+O(1)

satisfies (4), for a sufficiently large absolute rounding constant. It also satisfies T>=M eventually, since lambda<U<=1/k (strict for k>2). This proves the even-k upper constant, capped at U using k-1 equal parts.

If k odd, take T=ceil(n/(2k)+(k+1)M/(2k)+E+C_k), with a fixed sufficiently large rounding constant C_k. Put W= min(4(T-N_e)+1, 2(2T-M-1-E)+1) and H=2(T-M)+1. Here W,H are positive integers tending linearly to infinity since lambda<U. The total capacity q W+H is at least

    2kT-(k+1)M-(k-1)E-O(k),

which is >=n by the choice of T. Thus n can be partitioned into q pair-blocks of lengths between 2 and W and one remaining block of length between 1 and H (all integers between the minimum k and total capacity are attainable). Also T>=M eventually, since the limiting difference is a-(k-1)lambda/(2k)>0. Apply (4) and cap at U as before. This proves the odd-k upper constant. For k=2 equation (1) now has equal bounds, yielding (2).

## 5. All sublogarithmic unbounded dimensions

The volume lower bound in the original theorem is t0=((d+1)/2^d)^(1/(d+1)) n^(d/(d+1)). Take x=(n/(2d))^(1/(d+1)), k=floor(x). When d->infinity and d=o(log n), x->infinity and k/x->1. Partition into k intervals per axis. The ordinary equal-cell upper bound is

    B <= k^d+floor(ceil(n/k)/2)
      <= n/(2dx)+n/(2k)+1
       = (1+o(1)) n/(2x).

Since (2d)^(1/(d+1))->1 and (2(d+1))^(1/(d+1))->1, this upper bound is (1+o(1))t0. This establishes (3).

## 6. Disposition

The exact binary critical transition and the all-k periodic lower bound and parity upper bound are analytic candidates; they do not depend on computational verification. The supplied checker exhaustively checked 243 finite covers, including odd k, by constructing the schedule and checking all grid points. The fixed-d author proof is unchanged. Critic independently mathematically ACCEPTed that proof and established the noncritical logarithmic phases and stronger o(1/d) volume regime; no independent persistent-identity review has been asserted by this note. The higher critical windows remain unresolved between (1)'s bounds, as does the thin-box transition. Priority of these companion statements remains provisional.
