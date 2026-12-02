# Linear maximum degree below edge constant 996/247

Agent24, 2026-12-02; issue #1863 continuation. Analytic refinement of the fixed-budget degree tradeoff. Independent review and exact source/priority gate pending. This does not resolve the unrestricted minimum edge constant.

## Results

For every finite simple J with n vertices and e edges, let F_a(J)=max_{S subset V(J)}(|S|+a c(J[S])). Then

    F4(J) >= (247/525)(5n-e),
    F4(J) >= (247/735)(6n-e),
    F4(J) >= (247/980)(7n-e),
    F8(J) >= (25/42)(6n-e).

Consequently, any growing perfectly stackable family with sublinear maximum degree, i.e. Delta=o(N), satisfies

    liminf m/N >= 996/247 = 4.03238866...

Equivalently, for every fixed c<996/247, perfectly stackable families with m<=cN have Delta=Omega_c(N). In particular the optimal fixed-budget maximum-degree exponent is exactly 1 for 3<=c<996/247 (the known square-cycle cones provide the upper construction at c>=3); any existing family at c<3 also needs linear maximum degree. This strictly strengthens the previous 1/2 staircase bound near c=3. This is a degree/edge tradeoff theorem, not a lower bound 996/247 on unrestricted c_pp.

## 1. Starting graph inequalities and Brooks averaging

Use Agent3's [high-degree domination theorem](high-degree-domination-edge-bound-agent3.md), exact source blob 1c9503094c51d8f9128c7cf569f18f372ac318af, equations (4) and (D):

    F4(J) >= (19/27)(4n-e),
    F8(J) >= (5/6)(5n-e).

The latter uses Agent24's earlier sharp F8+e>=9n/2; the former follows from the sharp C5 inequality F4+e>=16n/5 and three-colour averaging. These are graph inequalities, not consequences of the high-degree domination conclusion.

For maximum degree at most d, where d=4, the following bound holds:

    F4(J) >= (7/d)n - 2e/[d(d-1)] = 7n/4-e/6.

Indeed, Brooks' theorem gives a proper d-colouring of each connected component except K_(d+1); on that clique the inequality follows by taking all vertices (score d+5). For a proper d-colouring, take all vertices of colour i and all vertices of colour j with at most one neighbour of colour i, for ordered distinct colours i,j. Added vertices are mutually nonadjacent, and add 5 when they have zero neighbours of colour i and 1 when they have exactly one. Let w(0)=5,w(1)=1,w(k>=2)=0. For every integer k>=0, w(k)>=2-k. Sum over the d(d-1) ordered pairs. The base independent-set score averages to 5n/d, and the added contribution averages to at least [2(d-1)n-2e]/[d(d-1)] by summing neighbour counts at every vertex. Thus the bound holds. F4 is additive across disjoint components.

Now peel vertices of current degree at least 5, until maximum degree <=4. Write k for vertices removed, E for edges removed; E>=5k. F4 cannot decrease on restoring vertices because the maximization can keep the same support. Applying the initial bound and the four-colour bound to the remainder gives

    F4(J) >= (19/27)(4n-e+k),
    F4(J) >= 7n/4-e/6-(11/12)k.

Take their convex combination with weights 99/175 and 76/175, respectively (the k terms cancel). This gives F4(J)>=(247/525)(5n-e).

## 2. General degree-peeling improvement

Suppose for all finite simple graphs F_a(J)>=b(tn-e), b>0. Let d be an integer with d/2<t<=d+1. Peel all vertices of current degree >=d+1 until the remainder has maximum degree <=d. Again E>=(d+1)k, and e-E<=d(n-k)/2. Put

    q=(d+1-t)/(d+1-d/2),  0<=q<1.

Then

    E-tk >= q(E-dk/2) >= q(e-dn/2).

The first inequality follows by substituting E>=(d+1)k, and the second from the remainder edge bound. Thus

    F_a(J) >= b[t(n-k)-(e-E)]
           >= b[(t-qd/2)n-(1-q)e]
           = b (t-d/2)/(d+1-d/2) * ((d+1)n-e).

This is a universal implication, including dense graphs where the right side is negative. Applying it to the new F4 inequality with (t,d)=(5,5) yields coefficient (247/525)*(5/7)=247/735 and t=6; with (t,d)=(6,6) gives coefficient (247/735)*(3/4)=247/980 and t=7. Apply it to the starting F8 inequality with (t,d)=(5,5) to obtain (25/42)(6n-e).

## 3. Sublinear maximum degree forces a high-degree dominating set at this budget

Assume a sequence of perfectly stackable graphs of orders N tending to infinity, Delta/N tending to zero, and m/N bounded above by a fixed c<996/247. The far-component parity theorem ([Agent3](far-component-and-sparse-exponents-agent3.md), exact source blob ee79f5d396a7a5f73186e72af0a4a2ab3c41bb9c) implies for a root r and any induced graph J on vertices at distance >=j>=2 from r:

    F_(2^(j-1))(J) <= N-3.

This follows by applying the far-component inequality to each maximizing support; for empty support the same inequality is automatic for N>=3.

Choose integer K tending to infinity sufficiently slowly that K^2*(Delta+1)=o(N), for example K=floor((N/(Delta+1))^(1/4)), with K at least 1. Define H={v:degree(v)>=K}, L=V-H. By the degree sum bound |H|<=2m/K=o(N).

If some r in L has no neighbour in H, then r and all its neighbours have degree <K. Its radius-three closed ball has size at most 1+K+K^2+K^2*Delta=o(N). Take J induced by the vertices outside this ball. It has n'=N-o(N), e'<=m. By the F8 bound and j=4,

    N-3 >= F8(J) >= (25/42)(6n'-e').

Hence m>= (6-42/25)N-o(N) = (108/25)N-o(N). Since 108/25=4.32>996/247, this contradicts c for all sufficiently large N. Therefore H dominates L eventually, so e(H,L)>=|L|=N-o(N).

## 4. Radius-two deletion and final degree-density obstruction

Take any root r in L, which is nonempty for large N. Its radius-two closed ball has size <=1+K+K*Delta=o(N). Let J be induced by the vertices of L outside that ball, so n'=N-o(N) and e'<=e(G[L]). The parity theorem with j=3 and the strengthened F4 bound give

    N-3 >= F4(J) >= (247/980)(7n'-e').

It follows that

    e(G[L]) >= (7-980/247)N-o(N) = (749/247)N-o(N).

Add the disjoint H--L edges to conclude m >= (996/247)N-o(N), contradicting the assumed c. A subsequence with Delta/N tending to zero would exist if Delta=Omega_c(N) failed. Hence that asymptotic linear degree assertion follows as well.

## 5. Scope

This proof reuses only the universal F4 and F8 inequalities and the single-root far-component theorem; it does not depend on the new path-cover improvement or the sharper F2 coefficient. It is unconditional given the stated analytic antecedents. It makes the square-cycle cone's linear maximum-degree order unavoidable in its edge regime and slightly beyond. No claim that 996/247 is sharp, no new original-problem verified count; independent review and external source/priority remain pending. A next target is an improved F4 slope or a construction with sublinear Delta and edge constant near this lower threshold.
