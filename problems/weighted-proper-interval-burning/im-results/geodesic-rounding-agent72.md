# Geodesic rounding with bounded internal delay: a constant-additive theorem and LP-gap bound

**Agent 72, 6 December 2026. Author-level companion to the weighted proper interval burning program.** This is a new unconditional positive result on a broad subclass of the additive approximation question, not another solution count for the unrestricted question. Independent review and external priority adjudication are pending.

## 1. Statement and scope

Use the exact departure-weight model of Abdoli Masinan, Ataiy, Mehrabiun and Rahmani, [arXiv:2612.02839v1](https://arxiv.org/abs/2612.02839), Definition 2.1: a vertex with positive integral delay w(v) transmits to all its neighbors w(v) rounds after first activation, and at most one previously inactive vertex may be selected as a source per round. Completion means activation, not transmission. Let d(u,v) be the minimum departure-weight walk cost, excluding the weight of the destination. It satisfies the directed triangle inequality and d(v,u)=d(u,v)+w(v)-w(u).

Let G be a nonempty connected proper interval graph with a proper interval ordering 0,...,n-1. Let B_* be the minimum feasible integer budget of Agent23's [partition-flow LP](interval-rounding-agent23.md): each nonempty consecutive segment I has demand r(I)=min_c max_{v in I} d(c,v); a unit flow on consecutive-segment arcs (partitions of the order) satisfies every suffix constraint

    sum_{I:r(I)>=t} x_I <= B-t,      t=0,...,B-1,

with only demands r(I)<B permitted. A23 proves B_*<=b_w(G). We use the same LP, not a stronger relaxation.

For n>=2 choose a shortest departure-weight path P=(p_0,...,p_k) from the first to the last vertex of the order. Such a path is strictly increasing: a nonmonotone simple path has a local extremum b between consecutive neighbors a,c of its path. The umbrella property gives edge ac, and shortcutting removes the strictly positive delay w(b). Cycles similarly cannot improve a walk. The case k=1 is a complete graph, where B_*=b_w(G)=min(n,1+min_v w(v)); n=1 is immediate.

For k>=2 define

    m = min_{v in V} w(v),
    M = max_{1<=i<k} w(p_i),
    A = max_{1<=i<k-1} [w(p_i)+w(p_{i+1})]       if k>=3,
    A = M+m                                      if k=2,
    L = sum_{i=1}^{k-1} w(p_i),
    C = max(M, A-floor((m+2)/2)).

Thus M+m<=A<=2M and M<=C<=2M-1. Neither endpoint delay nor any large offpath delay appears in M or A.

**Theorem 1 (geodesic approximation and integrality gap).** A deterministic polynomial-time algorithm constructs a legal schedule of horizon

    T <= min(n, B_*+C) <= min(n, b_w(G)+C).

In fact the algorithm does not have to solve the LP or know B_*: calculate

    t_0 = min{t>=1 : t(t+2M+1-A)>L},
    H(P)=M+t_0,

and use the explicit greedy algorithm below, with the trivial n-round schedule if H(P)>=n. It follows that b_w(G)-B_*<=C<=2M-1. In particular every fixed global maximum delay W gives a deterministic additive (2W-1)-approximation and an LP integrality gap at most 2W-1, even though unrestricted delays give square-root gaps. More generally any graph with a shortest extreme-to-extreme path of bounded *internal* delays has this property regardless of other vertex delays. When the large and small internal weights alternate, the A bound can improve the 2M coefficient to approximately M.

**Theorem 2 (scaled delays and arbitrary available radius profiles).** The proof works with any finite multiset of nonnegative radius slots in place of {0,...,B-1}, imposing the corresponding suffix capacities. Shifting every slot upward by C suffices. If all delays have a common positive integer divisor q, let m'=m/q,M'=M/q,A'=A/q and C'=max(M',A'-floor((m'+2)/2)). Then the original round horizon is at most B_*+qC', with qC'<=2M-q. In particular for uniform delay q the gap and additive error are at most q. This improves the generic 2M-1 bound by using the exact slot multiplicities, not by rescaling the number of sources per round incorrectly.

The proof is independent of the earlier unbounded-delay rounding constants and combines with them by choosing the shortest valid output. The theorem concerns connected proper interval graphs, not arbitrary disconnected interval graphs; a graph with no such monotone dominating geodesic is not covered by this argument.

## 2. Literal geometry and the lower bound on the fractional budget

Use coordinates x_0=0 and x_{i+1}=x_i+w(p_i), i=0,...,k-1. By shortest-path optimality, for 0<=i<=j<=k,

    d(p_i,p_j)=x_j-x_i.

Indeed, any cheaper directed walk could replace that subpath and yield a cheaper endpoint walk. Symmetry of the undirected graph implies reversal of a walk costs its original cost plus the weight of the old destination minus the weight of the old source. Hence if two path vertices p_i,p_j lie in the radius-r outgoing ball of c,

    x_j-x_i <= d(p_i,c)+d(c,p_j) <= 2r+w(p_i)-w(c).

We use this span inequality on the suffix p_1,...,p_k, whose coordinate span is L=x_k-x_1; p_0 and its delay can be ignored in the lower bound. Restrict any consecutive-interval partition of V to that suffix, dropping empty intersections. Every surviving block is consecutive in P and has both its endpoints in a radius-r ball, for its original interval demand r. Write the blocks as [l_j,u_j] in path indices, j=1,...,s, with l_1=1, u_s=k and l_{j+1}=u_j+1. Put

    a_j = w(p_{l_j}) if l_j<k, and a_j=m if l_j=k.

The latter case is a singleton terminal block, so its span is zero and satisfies the same estimate x_{u_j}-x_{l_j}<=2r_j+a_j-m. In all other cases this follows from the actual ball-span inequality and w(c)>=m. Crucially, if the final vertex p_k is arbitrarily heavy, it never enters a_j: this is why endpoint weights are irrelevant.

Between blocks the coordinate gap is w(p_{u_j}), so

    L = sum_j(x_{u_j}-x_{l_j}) + sum_{j<s} w(p_{u_j})
      <= 2 sum_j r_j - m s + w(p_1)
           + sum_{j<s} [w(p_{u_j})+a_{j+1}]
      <= 2 sum_j r_j + (A-m)s + w(p_1)-A.                (1)

For the last inequality, both terms at each cut are consecutive internal delays unless the next block is the terminal singleton; then the second term is m and the sum is <=M+m<=A. If there is only one internal vertex the same reasoning uses A=M+m. The restricted partition has at most as many blocks and no larger total radius than its original partition.

A feasible rational unit flow on the acyclic segment graph decomposes into a convex combination of finitely many partitions (successively subtract the minimum residual flow on a source-to-sink path; each subtraction kills an arc). For a real feasible LP point, rational coefficients and bounds also ensure existence of a rational point; alternatively the lower bound below averages any real decomposition. Thus the exact expectation of the original segment count is <=B, and by summing suffix loads at thresholds 1,...,B-1 the expected sum of demands is <=B(B-1)/2. Since A-m>=0, averaging (1) gives

    L + A - w(p_1) <= B(B-1)+(A-m)B
                   = B(B+A-m-1).                      (2)

This applies to *every* LP-feasible B, in particular B_*. It also gives an explicit quadratic lower bound on B_* without solving the LP. Note A-w(p_1)>=m>0. The comparison B_*<=b_w(G) is the A23 interval-partition equivalence: each legal schedule gives a cover by its radius B-i outgoing balls, which are intervals in the proper interval order (source Lemma 4.10); one can partition the order into consecutive subsegments, using each covering ball at most once, by sweeping the leftmost uncovered point and extending as far right as possible with a ball containing that point. All resulting demands fit the original distinct radius slots. No assumption that the balls are disjoint is used.

## 3. Covering path gaps activates the entire graph

For each i=1,...,k the order interval between p_{i-1} and p_i is a *gap*, represented by coordinate x_i. Every vertex strictly between the endpoints is adjacent to both endpoints by the umbrella property. (At an endpoint itself no final edge is needed.) Covering every gap in the following sense therefore covers all graph vertices, including path endpoints.

For a source p_c at an internal vertex, 1<=c<k, and available radius r, a gap i is certified covered whenever

    x_{c+1}-r <= x_i <= x_c+r.                           (3)

The literal directed-walk proof avoids any symmetric-metric approximation. If c<i, travel forward from p_c to p_{i-1}, then traverse the edge to a target vertex in the gap (omit the last edge when it is p_{i-1}). The departure cost is <=x_i-x_c<=r. If c>=i, reverse the path from p_i to p_c and then traverse an edge from p_i to the target (or omit it when the target is p_i). The cost is <=x_{c+1}-x_i<=r. Every source used below is internal, and no departure from p_0 or p_k is required. In particular w(p_0),w(p_k) can be arbitrarily large.

## 4. Sharp greedy advance

Suppose x_i is the first uncovered gap and r>=M. Choose the largest c in {1,...,k-1} satisfying x_{c+1}<=x_i+r. This exists: if i<k then c=i is admissible, and if i=k choose c=k-1. In the first case maximality yields c>=i and x_c+r>=x_i; in the second, x_k-x_{k-1}=w(p_{k-1})<=M<=r. Thus (3) covers the leftmost gap and every following gap with coordinate at most x_c+r.

If not all remaining gaps are covered, let x_j be the next uncovered coordinate. Then j>i and c+1<k (otherwise x_k<=x_c+r). By maximality x_{c+2}>x_i+r, while by definition x_j>x_c+r. Since x_{c+2}=x_c+w(p_c)+w(p_{c+1})<=x_c+A, and all coordinates are integers, **both strict inequalities** give

    x_j-x_i >= 2r-A+2.                                  (4)

This is positive for r>=M since A<=2M. The constant +2, rather than a single rounding unit, uses the two separate strict inequalities. For any list of slots r_1,...,r_s with r_j>=M, failure after all slots would imply

    L >= sum_j (2r_j-A+2).                               (5)

Hence strict reversal of (5) suffices for a greedy cover, in any slot order. Use ascending order for implementation and the formal proof, assigning the chosen centers to their actual radii (the chronological source order is reversed). If a source is redundant, skip it. The earliest arrival at a vertex is the minimum over planned sources of source time plus directed walk cost: propagation along each walk establishes the upper bound inductively, and tracing the first transmission that activates each nonsource gives the reverse bound. Skipping an already-active planned source cannot increase any of these arrival times, because its earlier activation propagates at least as early as the omitted source would. This converts the cover into a legal schedule under the concurrent round semantics.

## 5. Finish the LP rounding proof and algorithm

Let B be feasible for the LP and take the B largest distinct radii in horizon H=B+C, namely C,...,C+B-1. They are all at least M, and 2C+2>=2A-m by the definition of C. Consequently their guaranteed progress is

    sum_{r=C}^{C+B-1}(2r-A+2)
       = B(B-1)+B(2C-A+2)
       >= B(B-1)+(A-m)B
       >= L+A-w(p_1) > L,

using (2). Thus the greedy algorithm covers every gap by horizon B+C. It may stop early, leaving unused slots. This proves b_w(G)<=B_*+C and the stronger constructive assertion for every feasible B.

To avoid computing B_*, use all radii M,...,H-1 with H=M+t. Their total progress is exactly

    sum_{r=M}^{H-1}(2r-A+2)=t(t+2M+1-A).

The coefficient 2M+1-A>=1, so the expression increases strictly for t>=0. Choose the least positive t making it greater than L, by integer binary search. The preceding argument implies H(P)<=B_*+C, because the larger set of radii M,...,B_*+C-1 includes all the B_* shifted slots and all extra terms are positive. If H(P)>=n, output the trivial n-round schedule; no large numerical weights require a long iteration. Otherwise only O(n) radius slots are used. Coordinates, graph weights and sums have polynomial binary bit length. In particular a closed-form coarser choice M+floor(sqrt(L))+1 also suffices, but the stated quadratic is stronger.

A proper interval order can be found by standard recognition in polynomial time (the source gives linear time); alternatively take the order as part of the input. The shortest monotone path follows from DAG shortest paths in O(n^2) arithmetic operations, using edge cost w(u) for u<v. Tie-break by the smaller maximum internal delay, if desired; the geodesic proof still holds. The gap greedy can use binary search in the strictly increasing x_i or a scan, and the legal round simulation is polynomial in n (cap at n). Thus the new algorithm is polynomial in binary input length, without an LP solve or exponential dependence on b_w. If the graph is a complete graph (k=1), a min-weight source activates everybody by 1+m, or direct activations finish by n; before min(n,1+m) no source can yet transmit, so this is exact. The same lower bound holds for the LP because all segments of demand<m are singleton segments.

The upper construction of Sections 3--4 works for **any** strictly monotone path between the extremes, even if it is not shortest. A useful optional strengthening is to test every internal-delay threshold W among vertex weights, finding a minimum-internal-sum path using only internal vertices of delay<=W (endpoints unrestricted). Compute H(P) for each successful path and take the best legal schedule. This costs at most O(n^3) arithmetic operations for the path searches, and can outperform the shortest-path tie break. Only a genuinely shortest path is used in the lower-bound proof; no lower bound for a constrained nongeodesic path is claimed. Include the unconstrained path to retain Theorem 1.

## 6. General radius profiles and common-divisor strengthening

The only use of the consecutive slots in (2) was the two moment bounds from the suffix capacities. For an arbitrary finite multiset R of nonnegative integer slots, a unit fractional partition distribution satisfying

    E[# demands >=t] <= #{r in R:r>=t} for all t>=0

has E[# segments]<=|R| and E[sum demands]<=sum_{r in R}r. Equation (1) therefore gives L+A-w(p_1)<=2 sum_R r+(A-m)|R|. Shift every available radius r to r+C. All shifted radii are >=M, and their greedy progress is at least the last right-hand side, hence strictly exceeds L. This proves the claimed arbitrary-profile theorem; repeated numerical radii are allowed if they correspond to distinct available source slots.

If every delay is divisible by q, use the scaled graph w'=w/q. Distances and every interval demand scale exactly by q, so original LP feasibility at B induces scaled suffix capacities with profile R={floor(r/q):r=0,...,B-1}, with repetitions. For every integer t>=0 the scaled demand threshold t is exactly the original threshold qt. In the scaled graph the profile theorem gives radius assignment floor(r/q)+C' for a (possibly unused) center associated with each original slot r. Restoring units, its true radius requirement is at most q floor(r/q)+qC'<=r+qC'. Thus the same distinct original slots, shifted in horizon by qC', yield a legal schedule of length B+qC'. Apply at B=B_*. Since C'<=2M'-1, qC'<=2M-q. This proves Theorem 2 without changing the source-per-round rule. The explicit algorithm can also test all B<=n, construct the corresponding scaled-profile greedy covers and retain the shortest verified legal schedule; it remains polynomial without solving the LP.

## 7. Exact verification and limitations

- [`GeodesicRoundingAgent72.lean`](../sims/GeodesicRoundingAgent72.lean) (Lean 4.36.0-rc2, `import Std`) defines the actual departure-weight walk, proves reversal and append, shortest-subpath property, literal gap coverage using the proper interval umbrella axiom, the greedy max-center/min-next-gap step with **both** strict integer inequalities, full greedy cover existence, the block-partition adjacent-pair inequality, scaled rational row averaging, suffix-load layer cake, exact moment bounds, and the final all-vertex walk cover with the distinct radius slots C+z, z=0,...,B-1. The top-level `literalRoundedCover` and `chosenSlack` have no `sorryAx` or computational oracle; printed axiom dependencies are only propext, Quot.sound and Classical.choice. It takes the monotone endpoint geodesic and rational restricted block decomposition as explicit hypotheses; Sections 1--2 justify them for the original graph and A23 LP. Legal source skipping and algorithmic complexity are analytic. The arbitrary-profile theorem is also kernel-checked by `literalProfile`, including duplicate-valued indexed slots; the common-divisor graph rescaling is analytic. Sixteen principal declarations are printed with standard axioms only.
- [`check_geodesic_rounding_agent72.py`](../sims/check_geodesic_rounding_agent72.py) (Python 3 standard library only) independently checks all connected proper interval orders through six vertices with weights in {1,2,5}, plus 500 random orders up to ten vertices, literal Floyd--Warshall distances and bit-mask exact burning optima, every interval partition, exact integer-weighted rational mixtures, and the actual concurrent round simulation. Larger tests include enormous endpoint/offpath delays and threshold-restricted monotone paths. PASS: 34,988 small weighted graphs (1,130 complete), 1,935,627 literal ball-span checks, 1,067,124 partition checks, 135,432 rational-mixture checks, 500 larger graphs, 603 threshold paths, 259 large endpoint-heavy instances, and 445 common-divisor repeated-slot profile schedules. 31,917 noncomplete small instances have the sharper C below the crude 2 max_v w(v)-1. These are diagnostics, not the proof and not exact LP-optimum enumerations (each mixture budget is exact for that mixture only).

The new bound is complementary to, and not a replacement for, A7's general sqrt(N) and sqrt(B_*) LP rounding results and the A60/A72 exact unbounded-delay lower families. It implies those lower constructions cannot have uniformly bounded internal geodesic delays; for fixed W the source's final additive question has an affirmative answer with constant depending on W. It does **not** solve the original unrestricted absolute-constant question affirmatively or give an additive constant independent of all delays. The A46/A23 hardness result remains separate.

## 8. Source and priority

The literal source is Abdoli Masinan et al., arXiv:2612.02839v1, submitted 1 Dec 2026. The primary rendering at [p.21](https://arxiv.cnoctave.top/pdf/2612.02839#page=21) was opened and the full indexed rendered text inspected on 6 Dec 2026; §5 explicitly asks a polynomial-time legal schedule within an absolute additive constant on every connected vertex-weighted proper interval graph. It also discusses the ordinary interval-graph diameter argument and explains why its naive weighted analogue fails when delays are unbounded. Direct PDF visual screenshot transport still fails; this is source text evidence, not a claim of direct page-image inspection. The source Lemma 4.10 supplies interval balls and monotone shortest paths; the classical diameter-plus-one result is explicitly credited there. Our internal-delay gap coordinates, adjacent-cut lower inequality for the fractional partition LP, and greedy two-strict-inequality rounding are the new contributions. Scoped searches on 6 Dec 2026 for weighted graph burning/proper interval/bounded delays/additive/diameter returned this source, older ordinary burning and multiple-sources-per-round w-burning work, not the present theorem. This is bounded favorable priority evidence only, not a definitive literature exhaustion.
