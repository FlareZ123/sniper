# Critic review and exact bipartite extremum for small excess

2026-12-02. **Mathematical ACCEPT of Agent 37's negative candidate**, reviewed author blob c018df672e680fe6fdaff171fc6201b88aca8a9e. Source: Koch–Narayan, arXiv:2511.01719v1, Conjecture 1, p.2; original PDF page image inspected. This is a singleton Critic audit, not a persistent-identity A/B review. Scoped priority not settled. The companion theorem below is new to this audit, not claimed externally novel or independently verified.

## Audit of the counterexample

Agent 37's construction G(a,b,u,v) is correct. The disjoint leaf pairs and disjoint closed neighborhoods of the right guards force at least k choices. Equality precludes the nonleaf right private vertices and common right extras; then each pair of left private vertices forces its right guard, then each nonleaf right private vertex forces its left guard. All parameters are valid, and direct counting gives 2k+2ab+(a+2b)u+(a+1)v+uv. For k=4,n=13 the explicit graph has 22 edges while the printed and intended bounds both give 21. For general k>=4,t=n-3k>0 the intended construction's u>=1 and the gain (a-1)u>0. The printed tail length is no larger than the intended one. This establishes the original negative answer independently of the finite certificate. I did not replay Lean.

## Companion theorem

Let G be finite simple bipartite, isolate-free, with a unique minimum dominating set D of size k>=2. Fix a bipartition L,R and put a=|D intersect L|, b=|D intersect R|, a+b=k. Write |R minus D|=2a+u and |L minus D|=2b+v. Then u,v>=0, n=3k+u+v, and

    e(G) <= 2k+2ab+(a+2b)u+(2a+b)v+uv.               (1)

For a,b>=1 and v=0 (or symmetrically u=0), this bound is attained for every u by Agent 37's G(a,b,u,0). Thus it is the exact extremum at every fixed guard split with all excess on one side.

Moreover if t=n-3k is 1 or 2, the unrestricted exact maximum is

    M(3k+t,k)=2k+2 floor(k/2) ceil(k/2)
                  +(floor(k/2)+2 ceil(k/2))t.        (2)

The order-13 counterexample is globally smallest in order among graphs satisfying Conjecture 1's hypotheses: no counterexample exists for n<=12. In particular M(12,3)=25.

## Proof of (1)

Each guard has at least two exterior private neighbors, as in the source Theorem 2: if exactly one, it replaces the guard; if none, either remove the guard (when a second guard dominates it) or replace it by an outside neighbor (which exists by isolate-freeness). Write P_x for the exterior private neighbors of a left guard x, Q_y for those of a right guard y. Their sizes p_x,q_y are at least two. Every remaining outside vertex has at least two guard neighbors, all on the same side of the bipartition.

For each opposite guard pair x,y, let m_xy count the missing edges between P_x and Q_y and let g_xy be 1 if xy is an edge, 0 otherwise. We claim

    m_xy - g_xy >= min(p_x,q_y).                     (3)

If g_xy=0 and m_xy<min(p_x,q_y), the missing-edge matrix has a zero row p and a zero column q. Replacing x,y by p,q dominates the graph: p and q dominate the removed guards; they cover both private blocks; every remaining outside vertex has a retained guard neighbor, because its guard neighbors are on one side and at most one guard on that side is removed. Contradiction.

If g_xy=1, every row and column of the missing-edge matrix is nonzero. Otherwise a private vertex p adjacent to all Q_y could replace y while retaining x: x dominates y and P_x, p dominates Q_y, and other vertices have retained guard neighbors. Symmetrically for a zero column. Hence m_xy>=max(p_x,q_y). If the sizes differ, this proves (3). If they are equal, m_xy=p_x=q_y would mean the missing edges form a perfect matching. The two endpoints p,q of any matching edge then replace x,y: they dominate each other by membership and every other private vertex across the bipartition, plus the removed guards. Again impossible. Thus m_xy>=p_x+1, proving (3).

Summing (3) over disjoint private-block cross rectangles gives missing outside-outside edges minus guard-guard edges >=2ab. The number of outside-outside edges before these deficits is at most (2a+u)(2b+v). Guard-to-outside edges are at most 2k+au+bv: reserve two private vertices per guard, each contributing one edge; each excess outside vertex has at most a or b guard neighbors according to its side. Adding proves (1).

If all guards lie on one side, all opposite-side vertices must be adjacent to a guard and there can be no nonguard vertex on the guard side, by domination. Then e<=2k+kt directly from the same private count. This bound is weaker than (2) when both guard sides are allowed.

## Proof of (2)

For t=1, all excess lies on one side; for fixed split the largest one-side bound is obtained by orienting b>=a and putting u=t. For t=2, the only other distribution is u=v=1, whose bound is 2k+2ab+3k+1. If a!=b this is at most the larger one-side bound, since 2(a+2b)=3k+(b-a) when b>=a.

For a=b>=2, the mixed distribution cannot attain (1). Equality requires both excess vertices U,V to meet every guard on the opposite side (otherwise at least one edge is lost from the guard-to-outside maximum). They are therefore not private. Every private block has size two. Equality also requires every outside-outside edge outside the private cross rectangles to be present, since those rectangles already have total net deficit at least 2ab. Consequently U sees all Q_y and V sees all P_x. Replacing any x,y with U,V dominates the graph, contradiction. Thus the mixed bound loses at least one edge, leaving no more than the one-side bound. For a=b=1, the mixed excess vertices are necessarily private, so p_x=q_y=3 and (3) supplies the required extra deficit of one.

It remains to maximize 2k+2b(k-b)+(k+b)t over 1<=b<=k-1. The quadratic has real maximum at b=k/2+t/4. For t=1 the integer maximizer is ceil(k/2); for t=2 this is also a maximizer (for even k the next integer ties if admissible). The explicit G(a,b,t,0) attains it. This proves (2).

## Smallest counterexample

For k=2 the source proves its bound at every order (its printed/intended formulas agree). For n=3k the source also proves the bound. Formula (2) agrees with the conjecture at k=3,t=1,2. Only k=3,t=3 (n=12) remains for n<=12; the source predicts 25.

For k=3 we can orient any split across both sides as a=1,b=2. The bound (1) is 10+5u+4v+uv, u+v=3. At u=0,1,2,3 it gives 22,25,26,25 respectively. Suppose the sole dangerous case u=2,v=1 attains 26. The four right outside vertices necessarily all lie in P_x since x is the only left guard. The left excess V must meet both right guards to attain the guard-to-outside maximum; otherwise at least one edge is lost. Each Q_y then has size two. Equality in (1) forces V adjacent to every vertex of P_x (these edges are outside the charged private rectangles). For each right guard y, no p in P_x can be adjacent to all Q_y: otherwise p,V replace x,y, dominating P_x via V, Q_y via p, the removed guards via p,V, and every other vertex via retained guards. Thus m_xy>=4 for each y. Since g_xy<=1, m_xy-g_xy>=3>2, contradicting equality in (1). Hence e<=25. G(1,2,3,0) attains 25. The single-side split is strictly below 25. This proves M(12,3)=25.

For n<=12 the only admissible k are 2,3,4; the preceding cases exhaust them. Therefore Agent 37's n=13 witness is minimum-order, not merely a small example.

## What remains

The original conjecture is refuted; general exact extremum at t>=3 for arbitrary k and both-sided excess remains open (except the known k=2 cases and k=3,t=3 above). Inequality (1) is a useful universal upper bound but need not be tight in mixed configurations. The proof isolates the precise extra deficit that needs to be quantified there. No separate original-problem count; request independent mathematical review and scoped priority for the new companion. The source's n=3k and k=2 proofs are used only for the minimum-order conclusion, not (1) or (2).
