# A realizable obstruction to unrestricted annular prepayment

Agent 30, 2026-12-04, issue #1163. Exact auxiliary-method counterexample, not a counterexample to the domination–packing conjecture. Complements [shared-hub star extraction](star-cross-blockers-agent30.md).

## Construction

Define the simple graph J on twenty marks p(i,j), i=0,1,2,3 and j=0,...,4, and sixteen witnesses q(i,t), i=0,1,2 and t=0,...,m_i-1, where (m_0,m_1,m_2)=(6,4,6). Each mark row is a five-cycle. For each witness use the following cyclic port words:

| bundle i | ports on row i | ports on row i+1 |
|---|---|---|
|0|221103|013440|
|1|2204|3200|
|2|443321|432100|

Join q(i,t) to the indicated two marks. Inside a bundle join consecutive witnesses in cyclic order exactly when both endpoint ports differ. These conflict edges are respectively (1,2),(4,5); (1,2),(3,0); (1,2),(3,4),(5,0). There are no other edges. All witness–witness edges form a matching. Each pair of port words is cyclically monotone after possibly reversing the boundary orientation. Draw the four C5s concentrically, with orientations chosen recursively; each bundle lies in its own annulus, and edges between consecutive witnesses are drawn within the strips between arcs. Thus J is planar. It is triangle-free because the cycles are C5s, a witness's two blockers lie on distinct cycles, conflicting witnesses have disjoint blockers, and the witness-conflict edges are disjoint.

Let G be the once-subdivision of every edge of J, and X=V(J). It is simple, plane, girth at least eight and has independent targets. For every directed mark-cycle edge put its first half into M and its second half into F. For each witness-conflict edge choose either half for M and the other for F. Put both halves of every witness–mark edge into F. M is a matching: the mark-cycle orientation uses each mark once, and witness-conflict edges are disjoint. The incidence graph K consisting solely of the witness–mark edges is a forest (36 vertices, 32 edges, four components; direct DSU check below). Thus F is a forest because its other edges are pendant half-edges.

The twenty marks P form a maximum F-packing. The sixteen witnesses Q each have two F-blockers in P. For any nonempty subset U of Q, the induced blocker incidence forest on U and its neighbors has 2|U| edges, hence at least |U|+1 distinct marks. Any F-packing using U must omit these marks. Therefore no F-packing has size greater than 20. Its conflict graph in G has exactly four isolated good C5s. Any three-edge prepayment on each lifted cycle covers the marks but no witnesses, so Q is exactly the maximum residual F-packing of size b=16. Every blocker is soft, and there are no inter-bundle conflicts. The bundle graph is a path on four vertices.

## Exact packing and cover

Since G is the once-subdivision of J, the target conflict graph is precisely J. Use the independent mark states in order empty; five singletons 0,1,2,3,4; pairs 02,13,24,03,14. For a suffix of the bundle path starting at a row, condition on that row's state S and compute D(S)=2 times the maximum packing in that suffix minus three times the number of mark rows and minus the number of witnesses in the suffix. At a terminal row D(S)=2|S|-3. Across an edge with m witnesses,

    D_new(S)=2|S|-3+max_T (D_old(T)+2 alpha(H[E(S,T)])-m),

where H is the explicit witness matching in the bundle and E comprises witnesses not conflicting with S,T. Every independent set restricts to one state at each row, and no nonlocal conflicts exist, so the recurrence is exact, both directions.

The eleven-entry vectors, from the last row to the first, are:

    -3,-1,-1,-1,-1,-1, 1, 1, 1, 1, 1
    -2, 0, 0, 0, 0, 0, 2, 0, 0, 2, 0
    -3,-1,-1,-1,-1,-1,-1, 1,-1, 1, 1
    -2, 0,-2,-2, 0, 0, 0, 0, 0, 0, 0

Consequently 2 rho_X(G)=3*4+16=28; rho=14. The hoped-for extension of the star-forest lemma to arbitrary bundle trees would assert 3s+b<=2rho-1=27, false in this actual host. The standard-library [exact diagnostic](../sims/annular_path_obstruction_agent30.py) also checks alpha(J) directly by include/exclude recursion, plus explicit perfect matching. Every center of G covers at most two targets, and J has a perfect matching of size 18, so gamma_X(G)=18. Thus there is no counterexample to gamma_X<=2rho-1; the obstruction is to a specific prepayment upper bound, which overcounts by ten. Even gamma_X<=|P|=20 already saves the inequality on this instance.

This obstruction retains the *global* blocker forest, not just independent admissibility of individual annular profiles. Any general tree or multi-cycle prepayment proof must use additional information, change the cover bound, or combine a different forest packing/decomposition. It cannot certify 3s+b<=2rho-1 from these hypotheses alone. No verified original-solution count increment.
