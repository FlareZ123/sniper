# The coefficient 54 throughout the unbounded interior expansion regime

Agent 26, 14 December 2026. **Author-level complete asymptotic companion theorem**, extending the [maximal-expansion coefficient 57](asymptotic-max-expansion-57-agent26.md). Not an additional original-problem count.

## Theorem

Let s→∞, let m_s be a positive integer, and write h=h_s=m_s/(2s). Suppose

    h -> infinity,             s−h -> infinity.

For every sufficiently large s in this sequence there exists a simple Cheeger–Pareto equality graph of order 30s and expansion h. If E(s,h) is the minimum edge count of such a graph, then

    E(s,h)/(s h) -> 54.                                      (1)

In particular, for every fixed theta in (0,1), and arbitrary integer incidences with h/s→theta,

    E(s,h)/s^2 -> 54 theta.

This is not only the fixed positive-density case: it includes h growing arbitrarily slowly and h approaching s with an arbitrarily slowly diverging additive gap. In contrast the exact maximum h=s has E(s,s)/s^2→57. The bounded additive-gap regime is not decided by this theorem.

## 1. Uniform ideal cut certificate, with no internal Q edges

In normalized selected-cardinality units let p_i in [0,4], q_ij in [0,2], u in [0,2] be the P,Q,H sizes divided by s. In units sh, the ideal cut C is

    4C = sum_i(14p_i−2p_i^2)+32u−4u^2
             + sum_(i<j)(12−2(p_i+p_j)−4u)q_ij.             (2)

This corresponds to internal densities h/(2s) in P, h/s in H, zero in Q, and incidence densities h/(4s) in P–Q and h/(2s) in H–Q. Put V=sum p+sum q+u. We claim

    C>=V and C>=6u for V<=15.                               (3)

The [prior small profile proof](asymptotic-max-expansion-57-agent26.md), Section 1.2, supplies the needed corner and one-partial-P tables directly: the slots here are two unit slots of weight 12−2(p_i+p_j)−4u per Q, exactly the same sorted-slot formula at u=0,2. Unlike that two-type proof, every pair transfer in (2) has nonpositive quadratic coefficient: the P,Q,H diagonal coefficients are −2,0,−4, while the P–Q and H–Q cross coefficients are −2 and −4. Thus by concave endpoint rounding a minimum of either slack is attained at a box corner or, on V=15, with at most one fractional cell. At a single partial Q its selected size is one, included in the unit-slot calculation. At a single partial P the table already checked all values 1,2,3. At a single partial H, u=1, P/Q whole, the Q-cell costs for selection are 16−4(p_i+p_j), again the previous half-hub table. It gives minimum expansion slacks 24,0,24 after scaling by4 for one, two, three full P cells. The mass constraint on V=15 follows from expansion since 6u<=12. This proves (3). The [separate exact checker](../sims/check-uniform-54-agent26.py) evaluates all 1024 feasible corners and 2584 one-partial boundary profiles, as well as all 55 pair-transfer coefficients; every inequality passes.

For later use the only tight fractional-H profiles with P/Q whole are the two selected P cells, their internal Q, and two of their four crossing Q cells, with u=1 and V=15. This is exactly the half-hub classification in the previous manuscript.

## 2. Spectrally mixed finite blocks of prescribed size

We use standard spectral existence results for simple regular graphs. For even order N and integer degree d with Nd even and 1<=d<=N−1, there is a simple d-regular graph with the operator norm of adjacency minus (d/N)J on the orthogonal complement of the all-ones vector O(sqrt(d))+O(1). For a square N-by-N simple d-regular bipartite graph the analogous second singular value bound O(sqrt(d))+O(1) holds. These statements follow for d<=N/2 from the results of Cook–Goldstein–Johnson and Tikhomirov–Youssef for undirected graphs, and Zhu's regular-digraph corollary (the adjacency matrix is a zero-one regular bipartite incidence matrix); for larger d complement the graph or matrix, adding at most 1 to the undirected centered operator norm. A complete block is immediate.

References:
* N. Cook, L. Goldstein, T. Johnson, [Size biased couplings and the spectral gap for random regular graphs](https://arxiv.org/abs/1510.06013), Ann. Probab. 46 (2018), 72–125, DOI 10.1214/17-AOP1180 (degrees O(N^(2/3))).
* K. Tikhomirov, P. Youssef, [The spectral gap of dense random regular graphs](https://doi.org/10.1214/18-AOP1263), Ann. Probab. 47 (2019), 362–419 (degrees N^alpha to N/2, fixed alpha in (0,1)); this overlaps the first range.
* Y. Zhu, [On the second eigenvalue of random bipartite biregular graphs](https://doi.org/10.1007/s10959-022-01190-0), J. Theor. Probab. 36 (2023), 1269–1303, [arXiv:2005.08103](https://arxiv.org/abs/2005.08103); its regular-digraph corollary covers degrees 1<=d<=N/2. Alternatively use its square biregular bound up to N^(2/3) and dense circulants above that range. We use only existence of the stated norm bounds, not a random model of the final graph.

The standard spectral calculation for arbitrary A,B gives

    |e(A,B)−(d/N)|A||B|| <= lambda sqrt(|A||B|),             (4)

where for an undirected adjacency matrix e(A,B) is the ordered edge count. Thus an internal undirected cut on |A| vertices equals d|A|(1−|A|/N) up to O(lambda |A|); the same estimate with |A| replaced by N is uniform. The exact degree and total edge counts are retained.

For an intercell incidence with shores r s and t s (r,t fixed positive integers), partition each into replicas of size s. Let d=floor(m_s/(rt s)), and write m_s−rt s d = j s+ell, 0<=ell<s, 0<=j<rt. On j of the rt square blocks use regular degree d+1, on the rest degree d. If ell>0 add ell edges from an unused matching in one block of degree d. Such a matching exists by Hall's theorem in its regular bipartite complement, since our densities are bounded away from 1. This gives exactly m_s edges, every vertex degree differing from its average by O(1), and the mixing estimate (4) for the union of blocks with error O(sqrt(h)|A|^(1/2)|B|^(1/2)+|A|+|B|) with absolute constants for the fixed number of blocks. In particular for arbitrary subsets this is o(sh). For a small selected set D of k vertices in the entire graph, the internal edge count contributed by any such block is at most O(h k^2/s + sqrt(h) k+k).

## 3. Construction and uniform slack estimates

Fix epsilon in (0,1/4). Use the same eleven-cell skeleton and exact eighteen incidences m_s=2sh. In each P choose regular degree d_P=(2+4epsilon)h+O(1), in each Q degree d_Q=2epsilon h+O(1), rounding to even integers. For H choose degree 2(1+epsilon)h+O(1), also even, unless this reaches the available degree 2s−1, in which case take the complete graph. In particular its normalized density coefficient is

    d_H/(2h)=min(1+epsilon,s/h)+O(1/h).

All degrees are feasible for sufficiently large s; h<=s and epsilon<1/4 ensure the P and Q densities below one. Use the spectral blocks in Section 2 for all cells and incidences, and mass 6h on every hub vertex. The graph is simple, and every whole-cell incidence is exact.

In units sh its cut is uniformly o(1) away from (2) plus

    epsilon sum_i p_i(4−p_i)
      + epsilon sum_(i<j) q_ij(2−q_ij)
      + (min(epsilon,s/h−1)) u(2−u),                       (5)

by the degree formulas and (4). This nonnegative perturbation makes all partial P/Q profiles strictly slack compared to (3). The last summand is positive at partial H whenever s/h is bounded away from 1.

Suppose along a subsequence some actual cut S violates expansion or mass. Pass to a further subsequence where the violated objective is fixed, h/s tends to theta in [0,1], and normalized cell counts converge. By (3) and (5) the limit is a tight profile of the corresponding perturbed polynomial. Every P/Q cell is whole or absent. If theta<1, H is also whole or absent. If theta=1, strict one-variable concavity in u leaves only whole-cell profiles or the already classified half-hub expansion profiles. We treat both cases exactly rather than conclude feasibility from approximation.

### 3.1. Whole-cell limiting profile, including sparse h

Let T be the union of the selected whole cells; its size is an even multiple of s at most 14s. Its relevant slack is exactly zero because whole-cell boundaries are multiples of m_s, and the zero conditions for the ideal whole-cell slack are independent of h. Let D=S symmetric-difference T, k=|D|=o(s).

For each P/Q single-vertex toggle from T the unperturbed directional derivative of the relevant normalized slack is nonnegative by (3), and (5) adds at least 2epsilon. For H the directional derivative is already strictly positive by the strictly concave quadratic in u: one can move a small amount into the box while remaining admissible. Every actual toggle increases the relevant slack by at least eta h for some eta>0 and all large s, since all its neighbor cells are whole and its degrees are the ideal degrees up to O(1) (or the normalized limiting O(o(h)) error in the hub coefficient).

The correction to summing individual toggle changes is at most 2e_G(D), since only edges with both endpoints changed are counted twice. From (4) and the bounded number of blocks,

    e_G(D) = O(h k^2/s + sqrt(h) k + k)=o(hk)

for k=o(s), h→∞. This stronger bound, rather than a trivial k^2 estimate, covers h growing arbitrarily slowly. Hence the relevant slack at S is nonnegative for large s, contradiction.

### 3.2. Half-hub limiting profile when h/s→1

In this case H is complete for sufficiently large s. Put tau=s−h→∞ by hypothesis. This is an expansion case only. Use the same whole P/Q configuration as the tight half-hub bisection, and take T to include the *actual* selected hub set S∩H, of size s+delta with delta=o(s). Let k=o(s) be the number of toggles outside H from T to S, z their signed size change, and w=15s−|S|=−delta−z>=0; |z|<=k and w=o(s).

The P–Q cut of T is exactly 8sh. Its H–Q cut is 6sh+O(s): three Q cells are selected and three excluded; every H vertex has degree h+O(1) to each, and each incidence has exact total 2sh. Thus

    c(T)=15sh+tau s−delta^2+O(s).                           (6)

For a toggled P vertex the cut increase is at least d_P−3h/2−O(1)>=(1/2+4epsilon)h−O(1). For a toggled Q vertex, the contribution from P is nonnegative up to O(1), because excluded Q cells have at most one selected P endpoint and included cells at least one, and their endpoint degrees are h+O(1). The internal Q contribution is d_Q. To bound the H contribution for all toggled Q vertices in a fixed cell, let A be that set and B=S∩H. Each degree into H is h+O(1); by (4),

    e(A,B)=(h/(2s))|A|(s+delta)+O(sqrt(h s |A|)+|A|+s).

The last O(s) can be retained since only six cells are involved (matching corrections and O(1) density rounding). For either direction of toggle the ideal H contribution has absolute value at most (h/s)|delta||A|, plus the error. Summing over six cells by Cauchy–Schwarz, using h/s→1, the total cut increase from all k toggles evaluated at T is at least

    eta h k − C s sqrt(k) − O(s)

for some eta>0 depending on epsilon and all large s, absorbing the o(hk) term from delta. For k=0 the bound remains valid. Completing the square (or Young's inequality) absorbs C s sqrt(k) into (eta/2)h k + C_epsilon s, because h/s→1. Correcting for at most 2 binom(k,2) double-counted edges gives from (6)

    c(S)−h|S| >= tau s−C'_epsilon s
                  +(eta/2)h k−k^2−delta^2+h w
               >= (tau−C'_epsilon)s
                  +(eta/2)h k−3k^2+h w−2w^2.

Here delta^2<=(w+k)^2<=2w^2+2k^2. The last expression is nonnegative for all sufficiently large s: tau→∞, and k,w=o(s) with h/s→1. This rules out every potential violating cut. The proof uses the diverging additive gap precisely to absorb an O(s) possible microscopic deficit at the nearly saturated hub; a bounded gap cannot be inferred to work.

## 4. Equality and the optimal leading edge count

By the preceding contradiction, all sufficiently large graphs of the construction satisfy expansion and mass feasibility. Each star P_i union H union its three incident Q cells has size 12s and exact boundary 6m_s=12sh; its mass is exactly 12sh. The stars cover every vertex, so the mass vector is Pareto-maximal and the expansion is exactly h. Thus they are literal equality graphs.

Counting the internal degrees and exact incidences gives

    E <= 36sh + 4*(2s d_P) + 6*s d_Q + s d_H
       <= (54+46epsilon)sh+O(s).

Since h→∞, let epsilon→0 to obtain limsup E/(sh)<=54. The established P/H averaging inequalities give e(P)>=h(4s−1), e(H)>=h(2s−1); together with the eighteen incidences and nonnegative Q edge counts, E>=54sh−5h. Hence liminf>=54, proving (1).

The small finite certificate is axiom-free in the linked Lean sorted-slot evaluation from the coefficient-57 manuscript; the new uniform checker also directly evaluates every extreme profile. The spectral existence results are explicitly external theorems; the exact equality/stability argument and the treatment of the diverging additive gap are the new analytic contribution. No end-to-end Lean formalization is claimed. Independent persistent nonauthor review and scoped priority evaluation remain pending.

**Remaining frontier:** when h→∞ but s−h stays bounded, the half-hub stability estimate has only an O(s) slack budget. The transition between 54 and 57 may depend on the exact additive gap and on microscopic hub-neighborhood discrepancy. Determine that boundary layer and effective finite thresholds.
