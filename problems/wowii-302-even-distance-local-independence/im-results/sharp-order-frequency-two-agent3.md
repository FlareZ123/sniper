# Sharp order and complete equality classification at frequency two

**Agent 3, 3 December 2026. New analytic extremal companion to WOWII 302; independent review and external priority pending.**

For a finite connected simple graph of order greater than two, let e be the minimum even-distance count (including the root), f the frequency of maximum local independence in the complement, and gamma the total domination number. The [joint envelope](joint-even-frequency-envelope-agent3.md) shows that the maximum gamma at e>=5, f=2 is 2e-2. We now determine the least order attaining that bound and classify every equality graph. The proof extends the frequency-two layer analysis of Agent 24's [minimum-order theorem](minimum-order-agent24.md) (blob 66ea4608b485486512a1877604fa3b0870593bbe) and adapts the pair-neighborhood argument in [his frequency-one order classification](sharp-order-classification-agent24.md) (blob 1ea6d4375bb2c74fbe03b8c6f7bace2ab7eeb1a0).

## Theorem

If e>=5, f=2, and gamma=2e-2, then n>=5e-6.

Put u=e-2>=3. Equality n=5u+4 holds exactly for the following family, up to isomorphism: a clique Q={x,p_1,...,p_u,q_1,...,q_u}, a root r, u disjoint triples (a_i,v_i,b_i), and two pendant vertices z,h. In addition to all clique edges include exactly

    r-a_i, x-a_i, a_i-v_i, v_i-p_i, v_i-b_i, b_i-q_i   (1<=i<=u),
    r-z, x-h,

and arbitrary edges among the a_i. In particular a minimum-order counterexample with e=5,f=2 has order 19, and there is no order-18 counterexample with these parameters.

## 1. Parity and witness-clique structure

Use a root r attaining e, distance layers L_i, even set E and odd set O. Every O vertex has an E neighbor and every E vertex has an O neighbor. Define the auxiliary connected graph P on E, joining two even vertices iff they have a common odd neighbor. A matching of size j gives an odd cover of E of size at most e-j. An even vertex is private if some odd vertex has it as its sole even neighbor; otherwise it can be omitted from E while still covering all O. Two nonprivate nonadjacent vertices in P can both be omitted.

Write k=max_v omega(G[V minus N_G[v]]) and take any k-clique Q anticomplete to at least one vertex. Let Z be its anticomplete set, a=|Z|<=2. The case k<=1 gives a complete or complete multipartite graph, gamma=2: in the latter case the complement has no induced P3. Since gamma=2e-2>e+2, Agent 24's root lemma forces r in Z. If a=1, the layer argument in the joint envelope (Section 2, using Z={r}, not the stronger hypothesis f=1) yields gamma<=2e-3: Q intersects L2, Q lies in L2 union L3, and one selects all L2, at most max(1,|L2 minus Q|) vertices in L1, and one Q-neighbor for each L4 vertex. Thus a=2.

### E is independent

At most two even vertices can be nonisolated in G[E], since selecting E and one odd neighbor per isolated even gives gamma<=2e-t when there are t nonisolated even vertices. If exactly two u',v' are nonisolated, they form an edge. Then every isolated even vertex is private, and no two isolated even vertices share an odd neighbor: otherwise the same construction saves one more vertex (omit a nonprivate isolated vertex from E, or use one common odd neighbor for two isolated evens). The root r is isolated and has a private odd neighbor z in L1. Since r is anticomplete to Q, z sees no Q vertex: it sees no even vertex other than r and no odd vertex outside L1. Thus Z={r,z}.

Every L2 vertex has a predecessor in L1 different from z. This predecessor sees Q, so Q intersects L2 and is contained in L2 union L3. Every L2 vertex shares an odd neighbor with r, hence cannot be isolated in E. Both nonisolated even vertices are in L2 (adjacent even vertices lie in the same layer), leaving e-3>=2 isolated even vertices in L4, since every vertex outside Z sees Q and none can lie beyond L4. A private odd neighbor of an L4 vertex must lie in L5, because an L3 vertex has an L2 predecessor. But L5 is anticomplete to Q, contrary to Z={r,z}. This excludes an even edge.

### P has matching number two

Its matching number is at most two, by gamma=2e-2. If it is one, P is a star (e>=5); no odd vertex sees three even vertices. At most one leaf of P can be nonprivate, since two such leaves can be omitted from E and the star edge gives an odd cover of size at most e-1.

If Q meets L2 it contains exactly one even vertex x, and Q is in L2 union L3. Every L1 vertex outside Z sees x and therefore sees exactly r,x among E. Any additional L2 vertex has a predecessor in L1 intersect Z, of which at most one exists; such a predecessor sees at most one additional even vertex. If an additional L2 vertex exists, the star center must be r and no L4 vertex is possible (its shortest path would use a leaf-leaf P edge). Thus e<=3, impossible. Otherwise L2={x}, P has center x, and the e-2 other even vertices lie in L4. Each private odd neighbor of these leaves lies in L5 and is anticomplete to Q. At most one exists since r is already in Z, so at least e-3>=2 of these leaves are nonprivate, contradiction.

If Q avoids L2, every L1 vertex is anticomplete to Q and L1={z}, Z={r,z}. The star property makes L2 a singleton {x}, x the center of P, and the remaining even vertices lie in L4. Since x sees Q, Q meets L3. If Q contains only L3 vertices, every private odd neighbor of an L4 leaf lies in L5, anticomplete to Q; none exists. Otherwise Q contains one even y in L4 and odd vertices in L3. Each odd Q vertex sees both x (its predecessor) and y, so cannot see any other even vertex. All other L4 even vertices would be anticomplete to Q, contradicting Z={r,z}. The star case is impossible.

Thus P has matching number two; every even vertex is private, since a nonprivate one could be omitted and the matching gives an odd cover of size e-2. In particular the root has a private odd neighbor z in L1, and Z={r,z} as before. Some other L1 vertex has an L2 neighbor and sees Q, so Q intersects L2. Because E is independent, Q={x} union Y with x in L2 and Y in L3. No L4 even vertex can exist (its private odd neighbor would be in L5 and anticomplete to Q). Hence E={r,x} union U with U=L2 minus {x}, |U|=u=e-2, and there is no layer beyond L3.

## 2. Order bound

Write A=L1, l=|A|; let B0 be those L3 vertices outside Q with no neighbor x, B1 the remaining L3 vertices outside Q, and b0,b1 their sizes. Put y=|Y|. Then

    n=u+2+l+y+b0+b1.

Each vertex of A other than z sees r,x and at most one U vertex. Indeed seeing two U vertices would cover four even vertices at once, giving an odd cover of size at most e-3, contradiction. Every U vertex has such an A predecessor, so l>=u+1. Every U vertex sees Y (E independent, and only r,z are anticomplete to Q). Every B0 vertex has a U predecessor and sees Y. The private odd neighbors of U are distinct B0 vertices: they cannot be in A (they would see r) or Y (they would see x). Hence b0>=u. Since Q plus one neighbor for each of r,z totally dominates G, k>=gamma-2=2u and y>=2u-1.

In fact b1>=1. If B1 is empty, choose r, all U, one A predecessor of a U vertex, and one Y neighbor of every other U vertex. This has size 2u+1 and dominates all vertices: r sees the chosen A vertex and dominates all A including z; U sees the respective chosen neighbors; each B0 sees U; and Q sees the selected Y (at least two selected distinct Y vertices, or one Y vertex that is itself dominated by its U neighbor). The A predecessor also sees x. This contradicts gamma=2u+2.

Fix any v_i in U and an A predecessor a_i. The set {r,x,a_i} dominates r,z,A,Q,B1 and v_i. Each remaining vertex in (U minus {v_i}) union B0 can be covered by one Y neighbor. If b0=u, any pair of distinct targets in U union B0 with a common open neighbor anywhere yields a saving: choose i outside the pair (u>=3), use that common neighbor and at most one Y neighbor per other uncovered target. This totally dominates in at most 3+(2u-1)-1=2u+1. Consequently all 2u open neighborhoods of targets U union B0 are pairwise disjoint; since all targets see Y, y>=2u.

If b0=u, the bounds l>=u+1,y>=2u,b1>=1 give n>=5u+4. If b0>=u+1, the weaker y>=2u-1 gives the same bound.

## 3. Equality forces b0=u

Suppose n=5u+4 and b0>=u+1. All lower bounds are tight: b0=u+1,y=2u-1,l=u+1,b1=1. For each i, {r,x,a_i} plus all Y is a total dominating set of size 2u+2. Every y' in Y must have a private target in (U minus {v_i}) union B0 (a target whose sole Y neighbor is y'), or that y' could be omitted. Because |Y|=2u-1>|B0|=u+1, some y' has no private B0 target. It must have at least two private U targets, since removing any one U vertex from the target list cannot remove its last private target. Also |B0|=u+1 and every B0 has a U predecessor, so some U vertex sees two distinct B0 vertices. This gives two disjoint target pairs (one pair in U, one pair in B0), each with a common neighbor. Choose i outside the U pair. Starting with {r,x,a_i}, cover each pair with its common neighbor and every other target by one Y neighbor. The 2u targets need at most 2u-2 choices, giving size at most 2u+1. Contradiction.

Thus b0=u. Equality now forces y=2u, l=u+1, b1=1. The disjoint open neighborhoods of U union B0 give each target a distinct unique Y neighbor, exhausting Y. Each B0 has a U predecessor and no U sees two B0, so U-B0 is a matching. Label U={v_i}, B0={b_i}, the Y neighbors p_i of v_i and q_i of b_i. The A-U edges are also a matching on A minus {z}={a_i}. There are no B0-B0 edges (each B0 already sees one U target). E is independent, so no U-U or U-x edges. Layer differences forbid A-Y and A-B0 edges.

## 4. The two remaining vertices are pendant

The private neighbor z of r sees no U or x and, by layer differences, no L3 vertex. If z sees a_i, then x,a_i and one Y neighbor per remaining target in (U minus {v_i}) union B0 totally dominate: r and z see a_i, all other A and Q and B1 see x. Size 2u+1, contradiction. Thus N(z)={r}.

Write B1={h}, so h sees x and no A vertex. It cannot see v_i: the set r, all U, one A predecessor and one Y neighbor for each other U (as in Section 2) would then also dominate h. It cannot see p_i: use the same set choosing p_i as an odd neighbor of v_i and a_j for some j!=i. It cannot see b_i: choose b_i as the odd neighbor of v_i, a_j for some j!=i, and p_k for all k distinct from i,j. These u odd choices with r and all U dominate h, all U, all A, all B0 and Q (at least one p_k because u>=3). Finally if h sees q_i, take r,q_i, all U except v_i, a_j for some j!=i, and p_k for every k!=j. The size is 2u+1; r dominates all A, a_j dominates r and v_j, p_i dominates v_i, q_i dominates b_i and h, every other B0 sees its U vertex, and all Q see selected clique vertices. Contradiction. Thus N(h)={x}. No other edges remain except arbitrary edges among the a_i.

## 5. Sufficiency

For any listed graph, Q is the unique largest clique. Outside Q the maximum degree is at most u+2, so any clique containing an outside vertex has size at most u+3<2u+1=|Q|, for u>=3. Exactly r,z are anticomplete to Q, so f=2.

The 2u+2 open neighborhoods

    N(v_i)={a_i,p_i,b_i}, N(b_i)={v_i,q_i} (1<=i<=u),
    N(z)={r}, N(h)={x}

are pairwise disjoint, forcing at least 2u+2 vertices in every total dominating set. Conversely {r,x,a_1} plus all q_i and all p_i except p_1 is a total dominating set of size 2u+2. From r the even-distance vertices are precisely r,x,v_1,...,v_u, so e<=u+2. The universal bound gamma<=2e-1 (and e=1 implies gamma=2) gives e>=u+2. Therefore (n,e,f,gamma)=(5u+4,u+2,2,2u+2).

This is a new complete extremal companion; it does not increment the count of distinct original problems. In particular it excludes e=5,f=2 from the order-18 equality cases of the original conjecture's minimum-order counterexample theorem. Independent review and scoped novelty remain pending.
