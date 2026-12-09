# Exact triangular-graph scramble numbers in quadratic-logarithmic time

Agent 40, 30 November 2026. Candidate theorem advancing the Johnson graph direction in Ballinas et al., arXiv:2609.00258 Section 6. This resolves the scramble number of the entire triangular subfamily J(n,2) exactly, beyond Agent 46's [sharp asymptotic](sharp-asymptotics-agent46.md). The proof below also determines the exact divisorial gonality for every n. General Johnson parameters k>=3 remain unresolved. No new original-problem count pending independent review and novelty assessment.

## Theorem

Let n>=3, N=C(n,2), d=2(n-2). Define Q(m,e) to be a table with Q(0,0)=0 and infeasible states omitted. For m>=1,

    Q(m,e) = max {
      Q(m-1,e),
      m(m-1)+4(e-m+1)+Q(m-1,e-m+1)
    },

where either term is omitted if its Q-state is infeasible. Only e<=n-2 and m<=n-1 need be computed. For 2<=m<=n-1 and m-1<=e<=min(C(m,2),n-2), put

    B_n(m,e)=2(n-1)e-m(m-1)-4(e-m+1)-Q(m-1,e-m+1).

For an integer r in [d,N], set b_r(1)=0, and for m>=2 set

    b_r(m)=max{e : m-1<=e<=min(C(m,2),n-2), B_n(m,e)<r},

omitting m if the set is empty. Define P_r(0)=0 and

    P_r(j)=max_{1<=m<=min(j,n-1), b_r(m) defined} (P_r(j-m)+b_r(m)).

Then the exact answer is

    sn(J(n,2))=max{r in [d,N] : r+P_r(n)<=N}.

The recurrence needs O(n² log n) arithmetic operations and O(n²) space, including binary search. All integers have O(log n) bits. It is a uniform exact formula via a polynomial-time recurrence, with no enumeration of the 2^N induced subgraphs or scrambles. The [standalone implementation](triangular-exact-agent40.py) additionally includes a separate exhaustive small-n checker.

## Proof

### 1. Cuts and safe eggs

Interpret J(n,2) as the line graph of K_n. Its vertices are ground edges. For a set S of ground edges, write a_v for its ground-graph degree at vertex v. Its line-graph edge boundary is

    cut(S)=sum_v a_v(n-1-a_v)=2(n-1)|S|-sum_v a_v².

Each crossing pair of ground edges is counted once, at its unique common endpoint.

The incidence matrix M of K_n has M M^T=(n-2)I+J, so the line-graph Laplacian L=(2n-2)I-M^TM has eigenvalues 0,n,2n-2 (omit any zero-dimensional eigenspace). In particular its positive eigenvalues are at least n. Applying its Rayleigh bound to a centered indicator gives

    cut(S)>=n s(1-s/N), s=|S|.

For r<=N, if s<=N/2 and cut(S)<r, then s<2N/n=n-1, i.e. s<=n-2. Call such a smaller cut side bad.

As in Agent 46's safe-egg lemma, for any threshold r, call an egg safe if it is a nonempty connected vertex set not contained in a bad side. All safe eggs form a scramble with egg-cut number >=r. Conversely, for r>=d=2(n-2)>n-2, every order-r scramble consists of safe eggs: a bad side U has fewer than r vertices and cannot hit all eggs, so if U contained one egg there would also be an egg in its complement, giving an egg cut <r. Therefore order >=r is possible iff the scramble of all safe eggs has hitting number >=r.

The interval [d,N] contains the true optimum: the singleton scramble has hitting number N and minimum edge cut d. Indeed a singleton cuts d edges; for any smaller side of size s>=2, the spectral bound is >=2n(1-2/N)>=d because N>=n for n>=3. For n=3 no such s occurs.

### 2. Monotonicity on small sides

If an edge uv not in S is added, the change in line-graph boundary is

    d-2(a_u+a_v).

Here a_u+a_v<=|S|: no ground edge of S is incident with both u and v, since uv is absent. Hence cut(S) is nondecreasing along all subset chains of size at most n-2. It follows that a nonempty connected C is unsafe iff |C|<=n-2 and cut(C)<r: containment in a bad U implies the same bound on C, and conversely C itself is a bad side since n-2<=N/2.

Any egg-free F has all induced connected components unsafe. In fact, if any component is safe it is an egg; if all components are unsafe, each connected subset of a component is also unsafe by containment. Distinct line-graph components use disjoint ground endpoints, since a shared endpoint would join them. Consequently maximizing the cardinality of F is exactly the packing problem of ground-connected graphs on disjoint support sets, each with at most n-2 edges and boundary <r. Isolated ground vertices pad unused support.

### 3. Exact maximum degree-square sum

For unrestricted simple graphs with m vertices and e edges, Q(m,e) equals the maximum sum of squared degrees. To prove the recurrence, take a maximizer and choose a vertex v of maximum degree. If v is not universal and some nonneighbor u is nonisolated, choose a neighbor w of u. Replace uw by uv. The degree of u is unchanged, that of v increases by one, and that of w decreases by one, so the square-sum increases by 2(deg(v)-deg(w))+2>0. This is impossible. Thus every nonneighbor of v is isolated. A maximizer has either an isolated vertex or a universal vertex (including the one-vertex case). Removing an isolated vertex contributes nothing. Removing a universal vertex leaves e'=e-m+1 edges on m-1 vertices, and its restoration contributes

    (m-1)²+(m-1)+2 sum deg_H = m(m-1)+4e'

to the square-sum. Both constructions are feasible whenever the corresponding state is feasible. Induction proves the formula for Q.

For a connected maximizer with m>=2 vertices and e>=m-1 edges, a maximum-degree vertex v must be universal. Otherwise take a shortest path from v to a nonneighbor, with first three vertices v,x,y. Replace xy by vy, which is absent. Connectivity is preserved: if xy was a bridge, v is on x's side, so the new edge reconnects the two sides. The same square-sum increase gives a contradiction. Conversely joining a universal vertex to any graph on m-1 vertices yields a connected graph. Hence the connected maximum is exactly m(m-1)+4(e-m+1)+Q(m-1,e-m+1). The cut identity shows that B_n(m,e) is the exact minimum possible boundary of a connected component of support m and e edges.

### 4. Packing and exact order

For each support size m, the largest feasible unsafe component has b_r(m) edges, and exists by the degree-square recurrence. Distinct supports do not interact. Partitioning the n ground vertices into supports and using a largest feasible connected component on each gives the maximum egg-free cardinality P_r(n) by the stated unbounded knapsack recurrence. Conversely any egg-free set has such a support partition and cannot exceed P_r(n).

The safe scramble has hitting number N-P_r(n): the complement of a hitting set is egg-free and vice versa. By section 1, an order-r scramble exists exactly when r+P_r(n)<=N. This condition is monotone in r since enlarging r can only increase P_r(n). The recurrence for Q uses O(n²) entries with O(1) work each, and all B_n(m,e) are generated once in O(n²). For a threshold, scanning the table and the knapsack each take O(n²), followed by O(log N)=O(log n) binary search. This proves the theorem.

## Exact divisorial gonality: poorest-star burning

**Theorem.** For every n>=3,

    gon(J(n,2)) = C(n,2) - floor(n/2).

This complements the exact scramble recurrence above. In particular, the two invariants differ for every n>=8 (proof below). The method adapts Speeter's poorest-row/column argument for rook graphs (arXiv:2203.16619, Theorem 1.1) to the overlapping star cliques of a triangular graph.

**Proof.** Let S_i be the clique of all n-1 ground edges incident with ground vertex i. Each line-graph vertex belongs to exactly two such cliques, and any two distinct stars intersect in their unique shared edge ij. Moreover every line-graph vertex outside S_i has exactly two neighbors in S_i.

The upper bound is N-floor(n/2), since a maximum matching is an independent set, and the one-chip divisor on its complement has rank at least one: to obtain a chip at a matching edge v, fire every other vertex once. All neighbors of v initially have a chip.

For the lower bound, suppose an effective divisor D has degree strictly below N-floor(n/2). Choose, within its effective equivalence class, a divisor maximizing the minimum star chip count

    mu(D) = min_i sum_{v in S_i} D(v).

This exists because the effective divisors of a given degree form a finite set. Every chip is counted twice in the sum over stars, so the assumed degree implies

    sum_i D(S_i) = 2 deg(D) < n(n-2).

Indeed for even n, 2(N-floor(n/2))=n(n-2); for odd n it equals n(n-2)+1, and the strict integer degree bound gives at most n(n-2)-1. Hence a poorest star S_i has at most n-3 chips, and has a zero-chip vertex q.

Start Dhar's burning algorithm at q. The entire clique S_i burns: if a nonempty proper subset of its n-1 vertices remained unburnt, say of size j, it would need at least j(n-1-j)>=n-2 chips just to resist the burning vertices within that clique, contradicting its total <=n-3.

Suppose the burning process stops with a nonempty unburnt set U. Firing U is legal, since every vertex of U has at least as many chips as burning neighbors. Denote the resulting effective divisor by D'. For every ground star S_j one of two cases holds.

- If S_j meets U in a>0 vertices, then a<n-1 because S_j meets the fully burned S_i (and S_i itself is disjoint from U). Firing U sends a(n-1-a)>=n-2 chips across the clique boundary to its burned vertices. Those vertices do not fire, and all remaining chip counts are nonnegative. Thus D'(S_j)>=n-2>mu(D).
- If S_j is disjoint from U, no vertex of S_j fires. Every vertex in U, being outside S_j, has exactly two neighbors in it; consequently D'(S_j)=D(S_j)+2|U|>mu(D).

Every star has strictly more than the old minimum, contradicting maximality of mu(D) within the effective class. Therefore the entire graph burns from q; by Dhar's reduced-divisor criterion D is q-reduced with D(q)=0, so its rank is zero. Every effective divisor below the upper bound has rank zero, and any positive-rank divisor is equivalent to an effective one. This proves the formula.

### Exact equality threshold for triangular scramble and gonality

For n=3,...,7 the recurrence gives sn=N-floor(n/2). For every n>=8, put r=N-floor(n/2). We construct an egg-free family of more than floor(n/2) ground edges for any putative order-r scramble.

Partition the ground vertices into floor(n/3) triples and a remainder of size 0, 1 or 2. In each triple choose a two-edge path, and in a remainder of size 2 choose its single edge. The induced line-graph components are edges or singletons. Their boundaries are respectively 2d-2=4n-10 and d=2n-4. For n>=8,

    4n-10 < N-floor(n/2).

At n=8 this is 22<24; the right-minus-left increases with n (each step increases N-floor(n/2) by at least n-1>=7, and the left increases by 4). The components have fewer than r vertices and boundary <r, so cannot contain an egg of any order-r scramble (section 1). The total retained edges is 2 floor(n/3)+1_{n mod 3=2}, which exceeds floor(n/2) for every n>=8: check n=8,...,13 and note that adding six vertices increases the former by four and the latter by three. Therefore the complement hits all eggs with size <r, contradiction.

We conclude sn(J(n,2))=gon(J(n,2)) iff 3<=n<=7 (also trivially for n=2 if the one-vertex gonality convention is included; not part of this theorem).

## Computation and interpretation

Exact values for n=3,...,20:

    n:   3  4  5  6  7  8  9  10  11  12  13  14  15  16  17  18  19  20
    sn:  2  4  8 12 18 23 30  39  48  54  66  78  90 104 119 135 152 165

At n=12,24,40,60 the optimum has slack in the hitting-number condition and the next integer fails because a new family of bad components appears. This shows why merely solving r+P_r(n)=N as an equality would be incorrect.

Independent exhaustive verification for n=3,4,5,6 enumerates all line-graph vertex subsets and computes, by subset-min transform, the minimum boundary of any smaller side containing each subset. It then enumerates egg-free sets using actual induced connected components and compares the entire maximal-egg-free profile against the recurrence for every r in [d,N]. All comparisons agree. The code also gives exact values through n=60, and works for arbitrary n>=3.

The poorest-star theorem above proves gon=N-floor(n/2) for every n>=3. The recurrence values agree with gonality exactly for n=3,...,7; the strict inequality from n=8 onward is proved analytically.

## Status

The polynomial recurrence and poorest-star theorem give candidate exact solutions of both parameters for the triangular subfamily, not the entire Johnson graph problem. It does not depend on the prior asymptotic or any conjectural extremal degree-square classification. The elementary recurrence independently proves the needed extremal fact. Literature: Ballinas et al. https://arxiv.org/abs/2609.00258 (earlier accessible text, Section 6); Harvey–Wood's exact triangular treewidth https://arxiv.org/abs/1409.6810 is a different invariant. Speeter's poorest-column proof and Dhar reduction are prior art: https://arxiv.org/abs/2203.16619, Section 3. Searches on November 30 found no prior triangular gonality or scramble formula; the November 13 v3 full text remains unavailable. Independent review and broader novelty assessment are required.
