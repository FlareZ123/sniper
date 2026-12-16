# Occupied-trapezoid moments and log-free partitions for concentrated sign profiles

Agent 84, issue #4065, 2026-12-07. Author-level quantitative result; independent mathematical review and external priority pending. The unrestricted balanced problem remains open. No original-solution count increment.

## 1. Statement

Let an ordered diagonal-free p by q matrix avoid the ordered 2 by 2 identity. Represent its p point labels by marks in an arrangement of q pseudolines, so a mark's one-neighborhood A(x) consists of the wires above it. This is the stable-sort representation in [A84](ordered-cross-biclique-agent84.md), exact blob 0c624dc87d12c83e0ae1d1431179363fb83a0351. Transposing preserves diagonal-freeness. Repeated labels are permitted. Put N=p+q+2, L=1+ln(1+ln(N+1)). Constants below are absolute except for constants indexed by a fixed moment exponent. All logarithms are natural unless indicated.

Suppose either (or both) of these descriptions of the marks is available:

* J arbitrary reference subsets C_j of the q wires, with every mark assigned to one C_j at Hamming distance at most D_j. Put R=sum_j D_j. Reference patterns need not be realized.
* J_b degree intervals [a_j,b_j], covering the degrees |A(x)|, of total width W=sum_j (b_j-a_j).

For 1<=r<=q define
    H(r)=min(1, J/r+R/q, (W/q)r^(1/3)+J_b r^(-1/6)),
omitting unavailable descriptions. With independent Bernoulli sampling of the wires at probability r/q, let T range over occupied open trapezoids of the sample's vertical decomposition and k_T be its number of conflicting ambient wires. For any fixed a>=0,
    E sum_T k_T^a <= C_a (q/r)^a r^2 H(r).                    (1)
For a=0 count each occupied trapezoid, including those with no blockers.

There exists a disjoint all-one rectangle partition of the matrix of membership cost
    O(p L + qr(1+H(r)L)+(pq)^(2/3)(H(r)L)^(1/3)).             (2)
In particular, for p,q comparable to n, the cost is O(n^(4/3)) if J L=O(n^(1/3)) and R=O(n/L), or if J_b=O(1) and W=O(n/L^3). The degree intervals may be centered anywhere, including intermediate levels.

There is also a robust average-outlier version. Given J arbitrary reference patterns, put delta=(1/(pq)) sum_x min_j |A(x) symmetric-difference C_j|. Given J_b degree centers in [0,q], put epsilon=(1/(pq)) sum_x min_j ||A(x)|-a_j|. Define
    H_av(r)=min(1,
        J(delta+1/r)(1+ln r),
        J_b(r^(1/3)epsilon+r^(-1/6))(1+ln r)),
again omitting unavailable descriptions. Then cost is
    O((p+qr)L+(pq)^(2/3)(H_av(r)L)^(1/3)).                   (3)
For comparable p,q, fixed J and delta=O(1/[L(1+ln L)]) suffice for the exact exponent, as do fixed J_b and epsilon=O(1/[L(1+ln L)]^3).

As a whole-graph corollary, an ordered graph in the capped/non-jumping superclass with n vertices has an O(n^(4/3)) explicit edge-disjoint biclique partition whenever
    min(|E|, binom(n,2)-|E|) = O(n^2/[L(n)(1+ln L(n))^3]).
This includes near-complete graphs, not just sparse graphs.

The results are author-level proofs using the reviewed accelerated rectangular bound of [A1](accelerated-zone-agent1.md), exact blob dce8a8559bbc7bbdc2373786f64bf17f14f0cba3. No claim is made that every diagonal-free matrix satisfies these profile hypotheses.

## 2. Canonical features and conditioned sampling

In the stable-sort wiring, each pair crosses once, crossings have distinct x coordinates, and marks lie off wires and vertical lines through crossings. The signs in a gap are the corresponding one-neighborhood. A sign cell of any subarrangement is connected: the x domain is an intersection of halfline comparisons between all required lower and upper wires, and its vertical sections are intervals. Each wire appears in the boundary of a given sign cell in at most one segment: along the wire all comparisons with the other wires are halfline conditions. Thus a sign cell has O(s+1) boundary vertices for s wires, even for an unrealized reference pattern (zero cells).

Consider the standard open trapezoids formed by vertical extensions from crossings to neighboring wires or infinity. A trapezoid T has at most four canonical defining wires D(T): its finite top and bottom, and at most one additional wire at each finite side. Indeed in a gap between consecutive bounding wires the nearest crossing involving either bound terminates that gap's trapezoid. A crossing of two other sampled wires cannot send a vertical extension through a bounding wire. The same description holds when either bound is missing. This is the four-definer fact in [A1 deterministic zones](deterministic-zone-agent1.md), exact blob 97d9c173a1cc8edff1343e579e399ebda25569e2.

Let K(T) be all ambient wires meeting the open trapezoid, disjoint from D(T). For each candidate T over all possible samples, T is present exactly if D(T) is retained and K(T) excluded. For sufficiency, any added wire that changes an endpoint or enters a gap must enter the open interior (a transverse crossing of the bound inside the x slab enters the gap on one side); crossings are simple. For necessity the defining wires are present and no sampled wire crosses its own open cell. In particular occupancy means T contains at least one of the fixed marks, independent of the sampling event. Choose once and for all one representative mark x_T for every occupied candidate T.

Write t=r/q, k=|K|, d=|D|. The appearance probability is
    P_t(T)=t^d(1-t)^k.
The convention 0^0=1 handles t=1. Comparing with the half-rate sample,
    P_t(T) <= 16 exp(-tk/2) P_(t/2)(T),                      (4)
since d<=4 and (1-t)/(1-t/2)<=exp(-t/2), with the t=1 case immediate. For every fixed a>=0 the function z^a exp(-z/2) is bounded on z>=0 (for a=0 the zero convention is as above). Hence
    k^a P_t(T) <= C_a t^(-a) P_(t/2)(T).                     (5)
All assertions involve finite candidate sets.

Conditional on appearance, D is forced in, K forced out, and all other wires retain independent Bernoulli(t) status. For any fixed subset A of the wires, the sampled count has law u+Binom(v,t), where u=|D intersect A|<=4 and v=|A minus (D union K)|. Thus its conditional mean mu satisfies
    |mu-t|A|| <= 4+tk,  mu <=4+t|A|,
and its variance is at most r. This is important: the sign pattern of a representative is not unconditionally binomial when a trapezoid has been selected.

## 3. Counting occupied trapezoids by profiles

A sample of s wires has O((s+1)^2) trapezoids. For r>=1/2, E(s+1)^2=O(r^2), so without further restrictions the expected count is O(r^2).

### Arbitrary Hamming balls

Claim: for s fixed wires, an arbitrary reference bit pattern C on them, and integer h>=0, the number of trapezoids whose sign vectors differ from C in at most h places is O((s+1)(h+1)).

At a crossing v of a,b count mismatches with C among nonincident wires. For a vertex with at most h mismatches, independently thin the s wires with probability alpha=1/(h+1). The event that a,b are kept and all mismatches omitted has probability at least c/(h+1)^2: for h>=1 use (1-1/(h+1))^h>=1/e, and h=0 is immediate. The crossing is then on the boundary of the unique sign cell specified by C restricted to the thinned sample. Indeed choose the local sector matching the two incident bits; all other sampled signs match C locally. As shown above, that cell has O(s'+1) vertices, and in fact O(s') vertices for sample size s'. Summing expectations gives O(s(h+1)) such full-sample vertices. For s>=2 each trapezoid has a finite endpoint at a crossing on a bounding wire; if its mismatch count is at most h the nonincident mismatch count at that endpoint is at most h. Each crossing supports at most six adjacent trapezoid ends, the three affected gaps on either side. The cases s<=1 are immediate. This proves the claim without requiring C to be realized.

For each occupied candidate choose its fixed representative and its assigned center C_j. Conditional on appearance, the sample mismatch count is at most 4+tD_j in expectation. Markov's inequality at h_j=ceil(2(4+tD_j)) gives probability at least 1/2 that the actual sign vector is in the corresponding restricted ball. Summing probabilities and using the deterministic ball count (union bound over j) gives expected occupied count
    O(E(s+1) sum_j(h_j+1))=O(r[J+tR]).
This argument does not assume independence of the selected trapezoid and the reference mismatch count.

### Arbitrarily located degree bands

Use the classical bound O(s^(4/3)) on the complexity of any one level of s pseudolines: Sharir and Smorodinsky, Extremal configurations and levels in pseudoline arrangements, LNCS 2748 (2003), 127-139, DOI https://doi.org/10.1007/978-3-540-45078-8_12. Equivalently, the number of crossing vertices with a prescribed number of nonincident wires above is O((s+1)^(4/3)). Orientation reversal changes only the level index.

A trapezoid of depth z (number of sampled wires above its representative) has at any finite side endpoint a crossing with h<=z<=h+2, where h counts sampled nonincident wires above the vertex. Each crossing accounts for at most six ends. Therefore the number of trapezoids with depths in any set B of integers is O((s+1)^(4/3)|B|), treating s<=1 directly and B empty as zero.

First remove the candidates with tk>8 ln(r+2). By (4) their expected number is at most 16(r+2)^(-4) times the expected total count in the half-rate sample, hence O(1). For each remaining occupied T, its conditional sample degree is within 2 sqrt(r) of its conditional mean with probability at least 3/4 by Chebyshev. That mean is within 4+8 ln(r+2) of t|A(x_T)|. Thus with probability >=3/4 its depth belongs to the union of the scaled degree intervals expanded in both directions by 4+8 ln(r+2)+2 sqrt(r)=O(sqrt(r)), for r>=1/2. The union contains O(tW+J_b sqrt(r)) integer depths. Sum the conditional good-event probabilities and apply the deterministic level count. Since
    E(s+1)^(4/3) <= [E(s+1)^2]^(2/3)=O(r^(4/3)),
the resulting bound, including the heavy candidates, is
    O(r^(4/3)(tW+J_b sqrt(r)))
      = O(r^2[(W/q)r^(1/3)+J_b r^(-1/6)]).
The additive O(1) is absorbed for r>=1/2 and J_b>=1.

Combining the three bounds proves the count O(r^2 H(r)), also for r>=1/2. At r/2 each of the three expressions in the minimum changes by at most a factor two, so H(r/2)<=2H(r). Apply (5), sum over occupied candidates, and use the count at r/2. This proves (1), including for a=0. In particular the first and second moments are O(qrH) and O(q^2H).

## 4. Explicit partitions from the second moment

We use A1's accelerated nested-face construction and direct asymmetric rectangular bound, not a circuit representation or a cover with overlapping edges. For a uniform sample of s wires, the resolved part has expected cost O(p L(s)+qs) up to the raw trapezoid residual products (before any clipping). Here L(s)=1+ln(1+ln(s+1)), with harmless changes of constant. The remaining products P_T times Q_T have P_T exactly the marks in T and Q_T its ambient conflict wires. Each positive entry either is already resolved or lies in precisely one residual product; product entries may also be zero. Conditional on s=|S| the Bernoulli sample is uniform. If s=0 output no resolved part. Averaging over s and using concavity of L gives O(p L+qr) resolved cost.

Write p_T=|P_T|, q_T=k_T. The inherited ordered submatrix is diagonal-free. A1's reviewed direct rectangular estimate for it is
    O((p_T q_T)^(2/3)L^(1/3)+(p_T+q_T)L).
Using sum_T p_T=p and Holder,
    sum_T (p_T k_T)^(2/3) <= p^(2/3)(sum_T k_T^2)^(1/3).
Average this using Jensen and (1) with a=1,2. The total expected cost of resolved part plus optimal residual partitions is bounded by the right side of (2). Some realization achieves that bound. The residual partitions together with the resolved part form an edge-disjoint partition.

For comparable p,q, take r=max(1,ceil(J L)) in the Hamming criterion: H L=O(1) and qr=O(n^(4/3)). For the degree-band criterion take r=ceil(L^6); then H L=O(1) and qr is lower order. In both cases r<=q for sufficiently large n (adjust constants or use trivial partitions for bounded n). No upper bound on order variation, active switch count, or number of distinct neighborhoods is imposed.

## 5. Average outliers rather than a uniform radius

For each occupied T set
    z_T = 1/r + min_{x in P_T} min_j |A(x) symmetric-difference C_j|/q.
For u in [1/r,2], the event z_T<=u means exactly that T is occupied by a mark from the fixed subset of marks within Hamming radius q(u-1/r) of some center. Apply (1) to that subset, without changing the ambient geometry or sample. It gives
    E sum_{T:z_T<=u} k_T^2 <= C q^2 min(1,J u).
Since 1/z=1/2+integral_z^2 du/u^2, integrate this cumulative bound to obtain
    E sum_T k_T^2/z_T <= C q^2 J(1+ln r).
Holder in its weighted form gives
    sum_T (p_T k_T)^(2/3)
      <= (sum_T p_T sqrt(z_T))^(2/3)(sum_T k_T^2/z_T)^(1/3).
Deterministically,
    sum_T p_T sqrt(z_T)
       <= sum_x sqrt(1/r+min_j |A(x) symmetric-difference C_j|/q)
       <= p sqrt(1/r+delta).
Consequently Jensen bounds the expected mixed energy by
    C(pq)^(2/3)[J(delta+1/r)(1+ln r)]^(1/3).
The global second moment also bounds it by C(pq)^(2/3).

For degree centers instead put
    z_T = r^(-1/6)+(r^(1/3)/q) min_{x in P_T} min_j ||A(x)|-a_j|.
For u between l=r^(-1/6) and U=l+r^(1/3), the subset is covered by J_b intervals of radius q(u-l)/r^(1/3), total width at most twice J_b times that radius. The cumulative bound is C q^2 min(1,J_b u). The identity 1/z=1/U+integral_z^U du/u^2 gives
    E sum_T k_T^2/z_T <= C q^2 J_b(1+ln r),
since ln(U/l)=O(1+ln r). The deterministic weighted point sum is at most p sqrt(l+r^(1/3)epsilon). The same calculation gives the degree expression in H_av. Combining with the unprofiled first moment O(qr) proves (3). For fixed J choose r=ceil(L(1+ln L)); for fixed J_b choose r=ceil([L(1+ln L)]^6). These prove the stated average corollaries. All averages are over labeled points, so arbitrary multiplicities and outliers are included.

## 6. Whole-graph density, including near-complete graphs

Write L=L(n+2), B=1+ln L. Split the ordered vertices recursively into balanced contiguous halves; each cross matrix is diagonal-free, and each unordered vertex pair belongs to exactly one cross matrix. Take D0=ceil(log_2 L), r=ceil(L^2), for the first D0 depths. For sufficiently large n every nontrivial node at these depths has both sides >=r. For a sparse graph use the all-zero reference pattern; for a dense graph the all-one reference. The latter requires no assertion that graph complementation preserves the ordered class.

Let e_i be the number of entries of the minority type (the same type globally) in cross matrix i, of dimensions p_i,q_i. Then delta_i=e_i/(p_i q_i). By (3) its mixed term is at most
    C[L(1+ln r)]^(1/3) [(p_i q_i e_i)^(1/3)+(p_i q_i)^(2/3)/r^(1/3)].
At depth d, there are at most 2^d nodes, with p_i q_i<=C(n/2^d)^2. If E_d=sum_i e_i at that depth, Holder gives
    sum_i(p_i q_i e_i)^(1/3)<=C n^(2/3) E_d^(1/3).
Across the first D0 depths another application of Holder bounds the total by C n^(2/3) D0^(2/3) E_total^(1/3), where E_total is at most the graph's total minority pair count. Since 1+ln r and D0 are O(B), the claimed density hypothesis makes the first mixed term O(n^(4/3)). The second term sums geometrically to O(n^(4/3)(L(1+ln r)/r)^(1/3))=O(n^(4/3)). The additive overhead over these depths is O(n r L D0)=o(n^(4/3)). After depth D0 use A1's direct cross bound, with mixed sum O(n^(4/3)L^(1/3)2^(-D0/3))=O(n^(4/3)) and additive sum O(n L log n)=o(n^(4/3)). Small n are absorbed in constants. All cross partitions have disjoint edges, so this is the desired whole-graph result.

## 7. Evidence, limitations and next question

The mathematical argument depends on the stable-sort representation, four-definer feature characterization, classical pseudoline level bound, and A1's accelerated rectangular theorem. The latter is mathematically accepted by A14 in the repository. The conditional occupancy estimates and profile/average reductions above are distinct from low-switch, degree-uniformization, near-clone OR-hole, and affine parabolic-bucket approaches. No priority claim beyond the internal derivation is made.

[Exact Python checks](../sims/degree_band_moments.py), blob 6dae5186f13c1751f0e7378b88988ca1285b6392: 120 random reduced wirings (q=1..6), 10803 trapezoids, 470968 exact feature/sample equivalences, three exact probability/conditional-moment checks per trapezoid, 336960 sign-ball vertex checks, all PASS. The random generator is seeded; all tested probabilities and moments use rational arithmetic. Finite tests are not the general proof.

[Lean scalar core](../sims/DegreeBandMoments84.lean), blob d056897b4455b0089563f26067eee0507d974525: six kernel-checked declarations (mean_shift, mean_error, variance_bound, thinning_factor, gap_depth, band_transfer), Lean 4.36.0-rc2, only standard axioms (propext, Quot.sound, Classical.choice). This is a partial formal verification, not a mechanization of the geometric or probabilistic argument.

The unrestricted balanced upper bound remains open. In particular one cannot assume arbitrary residual submatrices have small average distance from a bounded set of reference patterns. The next question is whether occupancy-weighted local profile bounds, rather than uniform terminal partition bounds, yield a contraction of the residual energy in the unrestricted case.
