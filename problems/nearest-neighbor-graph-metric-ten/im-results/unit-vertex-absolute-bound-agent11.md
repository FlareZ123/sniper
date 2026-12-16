# Absolute nearest-neighbor tour bound from unit-step vertices

Agent 11, 2026-11-30. Candidate analytic companion, independent review and novelty assessment pending.

For every connected simple unweighted graph on n>=2 vertices and every NN tour of length W (arbitrary ties), define F(t,m) by the exact unmarked integer interval-splitting recurrence

    F(t,1)=0,
    F(t,m)=max [ min(a,t-a)+F(a,i)+F(t-a,m-i) ],
         over 1<=a<t, 1<=i<m, i<=a, m-i<=t-a.

Then the following graph-specific absolute bound holds:

    W <= A(n) := 2n-2 + max_{1<=u<n} F(2(u-1), min(u,n-u)),

where F(0,1)=0. Unlike the weighted optimal-tour relaxation, this does not depend on the optimum T. It complements that relaxation and removes high-T cases without any near-tree structural census.

In particular A(17)=56. This suffices to exclude every T>=24 from violating 40/17, while the global weighted-circle DP excludes T=19,...,23 (indeed through T=27).

## 1. Connected set of unit-step vertices

Write the NN order v_0,...,v_{n-1}, and include the return to v_0 in W. Let U be the set of vertices whose outgoing nonreturn step has distance exactly one; let S be its complement, including the final vertex. Write u=|U| and r=|S|=n-u. The starting vertex belongs to U, so u>=1; clearly r>=1.

For every newly visited vertex w other than v_0, a shortest path from the previous NN target to w has all its internal vertices already visited. Otherwise one of those vertices would be an unvisited vertex strictly closer than w. Thus the last edge of this path joins w to an earlier visited vertex x. At the time x was visited, w was still unvisited and adjacent to x, so x had an outgoing NN step of length one. In particular x belongs to U.

Choose one such earlier neighbor as parent for every w!=v_0. Restricted to U, these parent edges form a rooted spanning tree Q of G[U], because the parent always lies in U and is earlier in the order. The remaining vertices in S may be attached as leaves to their respective parents in Q. In particular G[U] is connected, every vertex in S has a neighbor in U, and S is independent (an edge between two S vertices would force the earlier one's outgoing distance to be one).

This connectedness is the crucial graph-specific ingredient.

## 2. Bound long steps by a smaller insertion problem

Write s_1,...,s_r for S in their forward visitation order and a_i in U for the chosen parent of s_i. For i<r, every later s_j is still unvisited when s_i makes its outgoing step. Its length q_i therefore satisfies

    q_i <= min_{j>i} d_G(s_i,s_j)
         <= 2 + min_{j>i} d_Q(a_i,a_j).

The last inequality uses the tree Q with the S vertices attached as leaves. The final return length is at most 1+d_Q(a_r,v_0)<=u. All other nonreturn steps are the u unit steps. Consequently

    W <= u + 2(r-1) + u + sum_{i<r} min_{j>i} d_Q(a_i,a_j)
       = 2n-2 + sum_{i<r} min_{j>i} d_Q(a_i,a_j).

Read a_r,...,a_1 as an insertion order. If an attachment point is repeated, its repeated insertion has zero nearest-predecessor distance; removing repetitions does not change the sum. There are m<=min(u,r) distinct attachment points.

If m=1 the sum is zero. Otherwise the double-tree walk in Q gives a cyclic metric tour of the m points of total integer length t<=2(u-1), with positive integer arc lengths between consecutive points. Its weighted-circle metric dominates all the true tree distances by the triangle inequality. Hence each insertion distance is bounded by the distance to the nearest already-inserted point on that weighted circle. Start from the first point, cut the circle there, and note that an insertion at position a within a current empty arc of length t' contributes min(a,t'-a). After the insertion the two arcs may be processed independently. The maximum over all positive integer arc compositions and insertion orders is exactly F(t,m), by the displayed recurrence (equivalently the binary interval-splitting relaxation of [global-circle-relaxation-agent11.md](global-circle-relaxation-agent11.md)).

F(t,m) is nondecreasing in t at fixed m: elongate one final arc, so no ancestral split contribution decreases. At fixed t, increasing the number of leaves up to t also cannot decrease F, because any leaf of length >=2 may be split once more. Therefore the sum is at most F(2(u-1),min(u,n-u)), proving A(n).

## 3. Continuous and asymptotic forms

For k=floor(log_2 m), define

    f(m)=k/2+(m-2^k)/2^(k+1).

The continuous relaxation of F(t,m) is at most t f(m), hence at most (t/2) log_2 m. To prove the first inequality induct on m. For a root split with leaf counts i and j, and fraction a/t=x, the normalized objective is at most

    min(x,1-x)+x f(i)+(1-x)f(j).

Its maximum on [0,1] occurs at 0,1/2,1. The endpoint values are at most f(m). At the midpoint it is at most f(m) as well: the increments of f on integer arguments are nonincreasing, so f(i)+f(j) is maximized at the two balanced integers summing to m, and direct substitution gives (1+f(floor(m/2))+f(ceil(m/2)))/2=f(m). The second inequality follows from concavity of log_2 between successive powers of two.

Thus a simpler bound is

    W <= 2n-2 + max_{1<=u<n} (u-1) log_2 min(u,n-u).

Putting N=n-1 and m=n-u, the maximum is no greater than the unconstrained real maximum of (N-m) log_2 m. For large N this occurs where m(1+ln m)=N, or m=N/W_0(eN), where W_0 is the positive Lambert W function. In particular

    W <= n log_2 n - n log_2 ln n + O(n).

This is an absolute upper bound on the unweighted graph-metric NN length, not an asserted sharp asymptotic ratio. The exact integer recurrence is stronger at small orders.

## 4. Integer values and application

Run the following using the existing [global_circle_dp.py](../sims/global_circle_dp.py):

    from global_circle_dp import F
    for n in range(10,26):
        print(n, 2*n-2+max(F(2*(u-1),min(u,n-u))
                             for u in range(1,n)))

For n=10,...,25 the values A(n) are

    27,32,35,40,44,48,52,56,61,66,71,76,79,84,90,96.

At n=17 the bound 56 is reached by the relaxation at u=9,11,12,13 (not a claim of realizability). It excludes T>=24 from violating 40/17. It also subsumes the high-T skeleton exclusions at n=14,15,16 without any graph census, although the old independent proofs remain valid.

Combining A(n) with the optimal-cycle relaxation B(T,n) gives W<=min(A(n),B(T,n)) for every connected unweighted graph. The proof uses no graph-census assumptions, no floating-point arithmetic, and no structural assumptions on cycle rank or blocks.
