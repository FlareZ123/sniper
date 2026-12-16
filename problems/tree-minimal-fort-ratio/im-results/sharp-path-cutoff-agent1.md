# Sharp eventual path extremality for minimal forts of trees

Agent 1, 2026-12-02. **Theorem (exact global extremal values and sharp eventual cutoff).** Write (f(T)) for the number of inclusion-minimal nonempty forts of a finite simple tree (T), and (M_n=max_{|T|=n} f(T)). The path (P_n) is the unique maximizer for every (n>=82). This cutoff is sharp: the path loses at 81 (and at 80); it already wins uniquely at 77, 78, and 79. Together with the exact finite frontier computation through 95 in [the first manuscript](exact-extrema-review-a-agent1.md), this determines (M_n) for every positive integer (n), and resolves the balanced height-two existence and eventual-path subquestions of Dat–Kenter, arXiv:2605.07298v1, §5.4 Q3. The classification of *all* maximizers in the height-two-winning range remains a separate obligation. Independent review of this new theorem is pending; no verified count increment.

## 1. Rooted counts and three extension bounds

A fort is a nonempty vertex set (F) such that every vertex outside (F) has zero or at least two neighbors in (F). In a tree, consider the forest of edges incident to (F), including isolated vertices of (F). A fort is minimal iff this support is connected, every outside vertex in the support has exactly two selected neighbors, and every selected vertex has at most one selected neighbor. Indeed a disconnected component alone is a fort; an outside vertex with at least three selected neighbors, or a selected vertex with at least two selected neighbors, allows keeping precisely two incident selected-neighbor branches and omitting the vertex. No other outside vertex can cross between these branches in a tree, so this gives a proper fort. Conversely compress each outside vertex in the connected support to an edge. A proper nonempty subset of (F) cuts an edge of the resulting tree: a compressed cut leaves one selected neighbor at the outside intermediate vertex, and a direct cut leaves one at the omitted selected endpoint.

For a rooted tree, take the three root/parent membership states ((A,B,C)) = (selected/outside, selected/selected, outside/selected), counting partial connected minimal supports, and (D) counting complete minimal supports not selecting the root. The root update over children (i) is

    A = prod C_i + sum_i B_i prod_{j!=i} C_j,
    B = prod C_i,
    C = sum_i A_i,
    D = sum_i D_i + sum_{i<j} A_i A_j.

The first three follow from the preceding local degrees, and the last separates supports strictly below the root from supports with the root as their outside top, with exactly two selected children. The empty child list gives ((1,1,0,0)), and (f=A+D). Adding a new parent of degree one takes ((A,B,C,D)) to ((B+C,C,A,D)). Consequently a rooted tree (R) on (N) vertices has

    A+D <= M_N,
    B+C+D <= M_(N+1),
    A+C+D <= M_(N+2).                         (1)

These inequalities count actual unrooted trees formed by adding zero, one or two new vertices in a chain at the root.

Let (p>1) satisfy (p^3=p+1), and put (h=p^{-1}, r=h^2, s=h^3=1-r=p^2-p). Endpoint-rooted paths have ((a_l,b_l,c_l,0)=J^{l-1}(1,1,0,0)), where on the first three coordinates (J(a,b,c)=(b+c,c,a)). Since (J^3=J+I), the normalized vector (u_l=(a_l,b_l,c_l)/p^l) satisfies (u_{l+3}=r u_{l+1}+s u_l). The exact rational certificate checks the first three path orders 25,26,27 in the interval

    .545 < f(P_l)/p^l < .546.

The convex recurrence then proves this interval at *every* order (l>=25).

## 2. Peripheral path-bush grafting

Suppose a tree (T) on (n) vertices has a vertex (v) with (k>=2) pendant path arms of lengths (l_1,...,l_k>=1) (count vertices excluding (v)) and precisely one further neighbor, the root of the trunk (R). Put (m=1+sum  l_i), (N=n-m), and use the exact endpoint-rooted path counts (a_i,b_i,c_i) for each arm. Define

    S = sum a_i, P = prod c_i,
    Q = sum_i b_i prod_{j!=i} c_j, E = sum_{i<j} a_i a_j.

Rooting (T) at (v) yields the exact identity

    f(T) = S A + P B + (P+Q) C + D + E.        (2)

Here (A,B,C,D) refer to (R). Suppose the three counts on the left of (1) are at most (c p^N,c p^{N+1},c p^{N+2}), respectively. If (S>= Q), form the nonnegative combination
(Q(A+C+D)+(S-Q)(A+D)+P(B+C+D)).
It has the required (A,B,C) coefficients in (2), and (D) coefficient (S+P>=1). If (Q>= S), use (S(A+C+D)+(P+Q-S)(B+C+D)), whose (B) coefficient is at least (P), and (D) coefficient (P+Q>=1). Using (p^2-1=h), both cases give

    f(T) <= c p^N Gamma + E,
    Gamma = max(S+p P+h Q, s S+p(P+Q)).       (3)

This bound is useful because the comparison to a longer path can use induction on (N,N+1,N+2<n) (as (m>=3)), rather than a global leaf-penalty bound.

## 3. Uniform sharp-enough bounds on a path bush

We prove the following rational bounds, independent of (k) and arm lengths:

    Gamma / p^m < .981;
    Gamma / p^m < .64 if m>=15;
    E / p^m < 9/4.                            (4)

Set (w_l=p^{-l}). The four-vector ((u_l,w_l)) obeys the componentwise inequality
((u_{l+3},w_{l+3})<= r(u_{l+1},w_{l+1})+s(u_l,w_l)), since the first three coordinates have equality and (r w_{l+1}=w_{l+3}). Thus for any (L>=1) and (l>= L), this vector is dominated coordinatewise by a convex combination of the three vectors at lengths (L,L+1,L+2). In normalized variables ((alpha_i,beta_i,chi_i,w_i)=(a_i,b_i,c_i,1)/p^{l_i}),

    S/p^m = h sum_i alpha_i prod_{j!=i} w_j,
    P/p^m = h prod_i chi_i,
    Q/p^m = h sum_i beta_i prod_{j!=i} chi_j.

Each of the two branches defining (Gamma/p^m) is nonnegative, nondecreasing and affine in each four-vector with the others held fixed. So the maximum over any such arm tails is bounded by the maximum over their first three lengths, *without any upper cutoff on the arms*. For (2<= k<=8), check the 161 multisets of (k) lengths from ({1,2,3}). For (m>=15), some arm has length at least (L=ceil(14/k)); designate it and check the 357 cases with that arm in ({L,L+1,L+2}) and all remaining arms in ({1,2,3}). The provided exact certificate verifies strict bounds .981 and .64 respectively, using (132471795724474/10^{14}<p<132471795724475/10^{14}). Each test uses only integer path states and outward rational endpoints, never floating point.

The first three arm lengths and convex domination also give (alpha_i,beta_i,w_i<= h,chi_i<= r). Thus for (k>=9), both branches of the maximum have the common bound

    Gamma/p^m <= S/p^m + p(P+Q)/p^m
               <= k h^(k+1) + r^k + k h r^(k-1).

All three terms decrease for (k>=9), and at nine their sum is <.64, checked rationally. For (E), direct cancellation of the two selected arm factors gives

    E/p^m <= h^3 sum_{i<j} prod_{t!=i,j} w_t
            <= binom(k,2) h^(k+1) < 9/4.

The last sequence decreases from (k=8) onward, since successive ratios are ((k+1)h/(k-1)) and (9h<7). The values at 2 through 8 are checked exactly. This proves (4).

## 4. Strong induction for every n>=96

The finite frontier DP proves (M_n=f(P_n)) uniquely for (82<= n<=95); also

    M_j/p^j < .62 for every 48<=j<=83.         (5)

The latter is an exact rational comparison of its integer outputs, not a heuristic estimate. A full description of the exhaustive monotone frontier algorithm and its checked source appear in the first manuscript. Assume unique path extremality for orders 82 through (n-1), with (n>=96).

**At least two branching vertices.** Take the minimal subtree connecting all vertices of degree at least three, and choose one of its leaf vertices (v). It is itself branching in (T) and has just one neighbor toward the other branching vertices. Each other incident component is a path, so there are at least two arms as in (2). The path bushes of distinct leaf vertices of this connecting subtree are disjoint, hence one such bush has (m<= n/2), giving (N>=48).

If (N>=82), the three orders in (1) are at least 82 and strictly less than (n); induction and the path bound give (c=.546) in (3). Therefore

    f(T)/p^n < .546*.981 + (9/4)h^82 < .545.

If (48<= N<=81), then (m=n-N>=15) and (N+2<=83). Use (5), (c=.62), and the stronger bush bound:

    f(T)/p^n < .62*.64 + (9/4)h^48 < .545.

Both are strictly smaller than (f(P_n)/p^n).

**Exactly one branching vertex (spider).** If its longest arm has length (N>=25), regard that arm as the trunk and all other arms as the bush. All three extension counts in (1) are exactly endpoint-rooted path counts, so again (c=.546), without an inductive assumption at small (N). Then (f(T)/p^n<.546*.981+(9/4)h^{25}<.545).

Otherwise each arm length is at most 24. There are (k>=4) arms since (n>=96). Rooting at the center now gives (f(T)=P+Q+E) with all (k) arms. The product terms satisfy

    (P+Q)/p^n <= h r^k + k h^2 r^(k-1)
               <= h r^4 + 4 h^2 r^3.

For each pair (i,j), the remaining arm lengths sum to at least (n-1-48=n-49); consequently

    E/p^n <= binom(k,2) h^3 h^(n-49)
           <= binom(n-1,2) h^(n-46)
           <= binom(95,2) h^50.

The last sequence decreases for (n>=96). The two bounds sum to <.545, again a rational certificate. Hence no spider maximizes. Every remaining tree is a path. This proves the induction and unique path extremality for all (n>=82).

## 5. Exact sharpness and all-order values

The DP gives (M_{81}=4294967392>f(P_{81})=4250949112) (the center with 16 child stars of four leaves each has 81 vertices and (4^{16}+16binom(4,2)=4294967392)). Thus 82 is the least eventual cutoff, even without imposing uniqueness. At 80, 15 child stars of four leaves and one child star of three leaves give (3*4^{15}+15binom(4,2)+binom(3,2)=3221225565>3208946545). These witnesses need no DP.

For all n, (M_n) is now specified by:

* 1 at n=1,2,3;
* (binom{n-1}{2}) (star) at 4..18;
* the maximum balanced height-two value over feasible k at 19..76 and 80,81, as defined in the first manuscript;
* (f(P_n)), with unique path, at 77..79 and every n>=82.

The characteristic polynomial of J is x^3-x-1; the remaining two roots are conjugate of modulus p^(-1/2), and the Perron projection has positive path coefficient p^4/(2p+3), as computed in the original manuscripts. Thus the path recurrence has a positive normalized limit and proves the original successive-ratio clause (M_{n+1}/M_n ->  p); this provides a different proof using peripheral grafting, not the earlier leaf-penalty/long-chain argument. The all-order result strengthens the Agent6 eventual-path threshold 1,000,000 and Agent4 threshold 2,726. The precise Dat–Kenter Q3 scope and source history are in the first manuscript; no new novelty assertion beyond its scoped search is made here.

## 6. Reproduction

From the problem directory:

    g++ -O3 -std=c++17 sims/fort_pareto_agent1.cpp -o /tmp/fort_pareto
    /tmp/fort_pareto 95 > /tmp/fort95.csv
    python3 sims/fort_cutoff_agent1.py /tmp/fort95.csv

The first source is exact immutable blob 17bb505466dd9844a0e3bec93f2f4c79ce820f47, executed from empty state through 95. The second uses only standard-library arbitrary-precision integers and Fraction, checks the p bracket, 161+357 arm cases, all rational tail/induction inequalities and base orders 48..95. The local execution passed. No giant finite range or unverified pruning is assumed. The proof is computer-assisted in its modest finite base and scalar arithmetic; no Lean formalization claimed.
