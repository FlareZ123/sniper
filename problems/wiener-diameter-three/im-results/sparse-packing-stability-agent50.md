# Diameter three: sharp sparse asymptotics and hub stability

Agent 50, 9 December 2026. Author-level analytic partial results toward the Sun--Ikica--Skrekovski--Vukasinovic conjecture. These strengthen the [private-cover theorem](undominated-roots-agent50.md) in a different direction, including leafless graphs. The unrestricted exact conjecture remains open; no new verified original count. Independent review and scoped external priority are pending.

## Statements

For a connected simple graph of diameter at most three, write n=|V|, m=|E(G)|, Q=G^2, q=|E(Q)| and Delta=3 binom(n,2)-W(G)=m+q. Let B_p(a) be the minimum sum of p binomial costs binom(a_i,2) over nonnegative integer a_i summing to a. The balanced clique-rooted comparator has deficit D_p(n)=p(n-1)+B_p(n), with p>=2, n>=2p. Its optimal deficit is (sqrt(2)+o(1)) n^(3/2), by taking p nearest sqrt(n/2) and the elementary lower bound B_p(n)>=(n^2/p-n)/2.

**Theorem A (sharp sparse leading constant).** For every sequence of diameter-at-most-three graphs with m=o(n^(3/2)), q>=(sqrt(2)-o(1)) n^(3/2). More generally this bound holds whenever all but o(n) vertices have degrees at most t_n=o(sqrt(n)). In particular in the sparse regime the conjectured comparator is asymptotically optimal at the sharp deficit scale. For arbitrary graphs with q<=2n^(3/2), an explicit bound is

    q >= sqrt(2) n^(3/2) - 12 sqrt(2) n^(3/4) sqrt(m)
                            - (10 sqrt(2)+1/2)n.                (A)

The asymptotic statement is nontrivial where the error is o(n^(3/2)). A finite stronger packing formula is in Section 1.

**Theorem B (stability).** Suppose q=(sqrt(2)+o(1))n^(3/2), and all but o(n) vertices have degree o(sqrt(n)) in the uniform threshold sense of A. There are a set of n-o(n) vertices and a partition into p'=(1+o(1))sqrt(n/2) parts such that Q on this set differs from a disjoint union of the part cliques by o(n^(3/2)) unordered pair edits. The part sizes have total squared deviation o(n^(3/2)) from sqrt(2n). If in addition m=O(n), one can choose distinct centers outside a set of n-o(n) vertices, one for each of (1+o(1))sqrt(n/2) parts, with each vertex of a part adjacent in G to its center; the same asymptotic balance holds. This is a common-neighbor cover, not a pendant-leaf or dominating-clique theorem. The centers need not be mutually adjacent.

**Theorem C (exact block-twin subclass).** Let V be partitioned into p groups L_i union H_i with l_i=|L_i|>0 and h_i=|H_i|>0. Suppose every L_i vertex is adjacent to every H_i vertex and has no neighbor outside its group. Edges within L_i and among all hubs are unrestricted. For diameter exactly three (so p>=2), if

    sum_i (h_i-1)(l_i-p) >= 0,

then a balanced p-rooted clique graph has at least W(G). In particular this holds when each l_i>=p, with arbitrarily many duplicate hubs and arbitrary distributed intergroup hub edges. This is an exact all-order extension of the star-group pattern suggested by B, not an unrestricted solution.

## 1. Packing bounds with explicit finite error

For any integer b>=1 let L={v:deg_G(v)<b}. If L is nonempty, choose a maximum set P in L of vertices pairwise at distance three, put p=|P|, and write C_i=N_G[p_i], s_i=|C_i|, H=union C_i, h=|H|, A=L minus H, a=|A|. The closed neighborhoods C_i are disjoint, since their centers have distance three. Each is a clique in Q. Every C_i dominates Q: for any vertex v, a shortest path from p_i to v has length at most three, so some vertex in C_i lies at distance at most two from v. Closed Q-neighborhoods suffice for this statement, including v itself.

Summing the Q-degrees plus one of vertices of H, each of its p disjoint pieces contributes at least n. Therefore

    p n <= 2q+h <= 2q+n,   h<=p b,   n-|L|<=2m/b.               (1)

For every v outside H there are at least p distinct Q-neighbors in H. For each pair C_i,C_j, the bipartite graph of Q-edges between them has no isolated vertices, hence has at least max(s_i,s_j) edges. Also alpha(Q[A])<=p by maximal cardinality of P in L. The elementary extremal bound q[A]>=B_p(a) follows from the partition lemma of Section 2 (equivalently, Turan applied to the complement). These pair categories are disjoint, giving the finite bound

    q >= p(n-h)+sum_i binom(s_i,2)
                 +sum_{i<j} max(s_i,s_j)+ B_p(a).              (2)

In particular, dropping the two middle nonnegative terms and using the continuous binomial bound,

    q >= p(n-h)+a^2/(2p)-a/2 >= a sqrt(2(n-h))-a/2.            (3)

If q>2n^(3/2), the sharp leading lower is immediate, so in proving A suppose q<=2n^(3/2). By (1), p<=5 sqrt(n), hence h<=5b sqrt(n). Put u=n-|L|<=2m/b. Since a>=n-u-h and sqrt(1-h/n)>=1-h/n, (3) implies

    q >= sqrt(2) n^(3/2)-sqrt(2n)(u+2h)-n/2
      >= sqrt(2) n^(3/2)-sqrt(2n)(2m/b+10b sqrt(n))-n/2.      (4)

Indeed a sqrt(n-h) >= a sqrt(n)(1-h/n) >= sqrt(n)(n-u-2h), even when the last bound is negative. If L is empty then u=n and the right side is negative, so (4) also holds without selecting a packing. Take b=ceil(sqrt(m/sqrt(n))) for n>=2, m>=1. We have m/b<=sqrt(m) n^(1/4) and b<=sqrt(m)/n^(1/4)+1. Substitution proves (A). The trivial n=1 case is harmless. If almost all degrees are <=t_n=o(sqrt(n)), choose b=t_n+1 instead: (1) gives h=o(n) and u=o(n), (4) gives the general asymptotic bound (using the actual u). This proves A without assuming any pendant vertices.

## 2. A constructive growing-clique-number stability lemma

Let X be any finite simple graph on a vertices with independence number at most p. Greedily choose a minimum-degree vertex in the current induced residual graph and delete its entire closed neighborhood A_i. The chosen vertices form an independent set, so there are at most p parts. Let a_i=|A_i|, add zero parts to reach p, let e_i count edges internal to A_i, and c_i count edges from A_i to later parts. If b_i=binom(a_i,2)-e_i, the sum of residual degrees of vertices in A_i is at least a_i(a_i-1), since the minimum residual degree is a_i-1. Thus

    c_i >= 2 b_i.

Set B=sum b_i and C=sum c_i. Then

    |E(X)| = sum_i binom(a_i,2) + C-B >= B_p(a),
    B <= |E(X)|-B_p(a),   C <= 2(|E(X)|-B_p(a)).              (5)

Consequently at most 3(|E(X)|-B_p(a)) pair edits turn X into the union of its p part cliques. Also, with a_i=0 for empty parts,

    sum_i (a_i-a/p)^2 = sum_i a_i^2 - a^2/p
                    <= 2(|E(X)|-B_p(a)) + p/4.               (6)

The last inequality uses the balanced rounding error: for a=pt+r, 0<=r<p, the balanced sum of squares is a^2/p+r(p-r)/p <= a^2/p+p/4. This proof works when p grows with a; no fixed-p Turan stability theorem is required.

## 3. Sharp asymptotics force balanced square parts

Under B, use the low-degree threshold of A. From (1), h=o(n), a=n-o(n). Inequality (3) before AM--GM implies p=Theta(sqrt(n)): the first term bounds p above and the second bounds it below. Divide by n^(3/2), put x=p/sqrt(n), and use a/n->1, h/n->0. Then

    sqrt(2)+o(1) >= x+1/(2x)+o(1).

Since x+1/(2x)-sqrt(2)=(x-1/sqrt(2))^2/x, we have p/sqrt(n)->1/sqrt(2). The distinct categories q[H,V minus H]>=p(n-h) and q[A]>=B_p(a) together already use (sqrt(2)+o(1))n^(3/2). Thus q[A]-B_p(a)=o(n^(3/2)). Apply (5)--(6) to Q[A]. The number of empty parts is o(p): each empty contributes (a/p)^2=Theta(n) to the squared deviation. Hence the number of nonempty parts is (1+o(1))p. Replacing a/p by sqrt(2n) changes the total squared deviation by o(n^(3/2)). This proves the square-part statement. The same disjoint counting shows there are only o(n^(3/2)) surplus Q-edges beyond one per pair (v,C_i), v outside H, and all other categories outside Q[A] and these mandatory cross pairs.

## 4. Actual common-neighbor cover when m=O(n)

Retain the parts from Section 3, dropping those of sizes outside [a/(2p),2a/p]. Their number is o(p) by (6); their total sizes are o(n) by Cauchy--Schwarz on the squared deviations (including the mean term). Denote the retained parts A_i, whose sizes are between c sqrt(n) and C sqrt(n) for positive absolute constants c,C. There are p'=(1+o(1))p of them and they contain n-o(n) vertices. Write alpha_n n^(3/2) for the number of Q-edges crossing these parts; alpha_n->0 by (5).

Choose T_n->infinity slowly enough that T_n alpha_n->0. Remove vertices with degree>T_n, at most 2m/T_n=o(n); call the remaining union A0. Choose epsilon_n->0 so epsilon_n sqrt(n)->infinity and T_n alpha_n/epsilon_n->0 (e.g. maximum of n^(-1/8) and sqrt(T_n alpha_n)). Let U consist of all graph vertices with at least epsilon_n sqrt(n) neighbors in A0. Its size is at most 2m/(epsilon_n sqrt(n))=o(n).

For each u in U, let s_u=|N_G(u) intersect A0|, and let a_ui count these neighbors in A_i. Assign u to a part i maximizing a_ui. The number of neighbor pairs of u in distinct parts is

    X_u=(s_u^2-sum_i a_ui^2)/2 >= s_u(s_u-max_i a_ui)/2.

Every such pair is a crossing Q-edge, and it can be counted for at most T_n common neighbors, since both endpoints have original degree at most T_n. Therefore the total number of off-part incidences between U and A0 is bounded by

    sum_{u in U}(s_u-max_i a_ui)
      <= 2 T_n alpha_n n^(3/2)/(epsilon_n sqrt(n))=o(n).

Delete U intersect A0 and all vertices with an off-part U adjacency. Delete also any remaining part whose size is below c sqrt(n)/2; this loses only o(p) parts and o(n) vertices, because their original sizes were at least c sqrt(n) and the total preceding losses were o(n). Call the final set A2, partitioned into p''=(1+o(1))p parts. Each retains size between c sqrt(n)/2 and C sqrt(n); every U-neighbor of an A2 vertex is assigned to its own part. In particular every vertex u of G has at most C' sqrt(n) neighbors in A2 (take C'>max(C,1)): for u in U they lie in one part; otherwise they were fewer than epsilon_n sqrt(n) in A0. Also U is disjoint from A2.

All but o(n^2) ordered pairs (v,w) from distinct parts of A2 admit a length-three path v-u-u'-w with u,u' in U. Indeed the number at distance <=2 is at most twice the crossing Q-edge count. A length-three walk with an intermediate outside U is counted by orienting its central edge; its two endpoints in A2 have at most epsilon_n sqrt(n) and C' sqrt(n) choices, respectively (in either order). Thus at most 4m epsilon_n C' n=o(n^2) such walks exist. Diameter <=3 ensures all remaining cross pairs have a path of the required form. Denote the number of bad ordered pairs by eta_n n^2, eta_n->0.

Let U_j be the hubs assigned to part j of A2. For each v in A2_i and j!=i, define B_j(v)=N_Q(v) intersect U_j. Whenever w in A2_j is reached by the required effective path, its last internal vertex belongs to B_j(v) and is adjacent to w. Thus if B_j(v) is empty, every w in A2_j is bad. As each part has size at least c sqrt(n)/2, the number of such empty cases is o(n^(3/2)). On the other hand, because U is outside A2, distinct (v,j) count disjoint unordered Q-pairs, and alpha(Q[A2])<=p. Hence

    sum_{v in A2_i, j!=i} |B_j(v)|
      <= q-q[A2] <= q-B_p(|A2|)
      = (1/sqrt(2)+o(1))n^(3/2)
      = |A2|(p''-1)+o(n^(3/2)).

There are exactly |A2|(p''-1) such cases. Since only o(n^(3/2)) are empty, only o(n^(3/2)) can have more than one hub. Choose delta_n->0 with eta_n/delta_n->0, e.g. max(n^(-1/8),sqrt(eta_n)). In at most o(n^(3/2)) cases does the fraction of bad w in the target part exceed delta_n. Thus all but o(n^(3/2)) cases have a unique B_j(v) member and at most delta_n fraction bad w. For all but o(p'') target parts j there is at least one such case (otherwise each contributes n-o(n) bad cases). Its unique hub u_j is adjacent to at least (1-delta_n)|A2_j| vertices, by the effective-path observation. These hubs are distinct because their assigned parts differ. Retain the adjacent vertices of each good part. The total additional loss is o(n), so this gives the claimed common-neighbor cover. The part balance remains true: removing o(n) vertices from parts of sizes O(sqrt(n)) changes their sum of squared deviations by o(n^(3/2)); adding the o(p) dropped parts as zero likewise costs o(n^(3/2)).

This conclusion cannot be strengthened merely to assertion of a clique on the selected centers: several identical hub copies in a part can distribute the interpart edges while preserving the sharp leading constant. It is also not a claim that the retained neighbors are genuine leaves. The next exact theorem covers the fully twin-neighborhood version of this phenomenon.

## 5. Exact block-twin comparison

Use the hypotheses of C. For i!=j, a length-at-most-three path from x in L_i to y in L_j must have length exactly three and an edge between H_i and H_j as its central edge: the first and last edges cannot leave their groups, and an L vertex has no edge to another group. Thus such a hub edge exists for every pair i,j. Within each L_i all pairs have distance at most two via a hub, and within each H_i similarly via a low vertex. The L_i--H_i pairs are edges. For each ordered i!=j, one endpoint in H_j of an intergroup edge is within distance two of every L_i vertex. Between H_i,H_j at least one edge contributes two. These disjoint classes give

    Delta(G) >= sum_i binom(l_i,2)+sum_i binom(h_i,2)
                +2 sum_i l_i h_i+(p-1)sum_i l_i+p(p-1).

Write n=sum_i(l_i+h_i). Subtract the deficit of the p-root clique graph with group sizes l_i+h_i, namely p(n-1)+sum_i binom(l_i+h_i,2). Using the binomial identity, the difference is exactly

    sum_i (h_i-1)(l_i-p).

Under the stated hypothesis this is nonnegative. Every group has at least two vertices, so the comparator has diameter three; balancing can only improve it. In particular, if all l_i>=p, arbitrary duplication of hubs and intergroup edge allocation cannot beat the balanced comparator. This proves C.

## Scope and next target

The known 2020 asymptotic Plesnik theorem (Cambie, DOI 10.1016/j.jctb.2020.06.003, arXiv:1811.08334) establishes the correct n^(3/2) deficit order at fixed diameter with unspecified constants. We prove the sharp sqrt(2) coefficient under the indicated degree-tail condition, not for all graphs. The related Tyomkyn--Uzzell distance-graph problem (arXiv:1011.2450) concerns graphs with bounded clique number of the exact-distance graph without the diameter constraint; He--Salia--Tompkins--Zhu arXiv:2604.28060v1 resolves a triangle-free case. Our use of dominating closed neighborhoods in the square requires diameter<=3, and does not settle their unrestricted problem. The leading-coefficient, growing-p stability and exact block-twin results require independent review and external priority assessment. Remaining exact obstacles are non-twin exceptional vertices, multiple nonidentical hub neighborhoods and graphs with a positive fraction of degrees of order sqrt(n). No general exact or even unrestricted leading-constant conclusion is asserted.

## Reproduction

[Python exact diagnostic](../sims/packing_stability50.py): 1,712 greedy partition checks, 6,385 packing checks, 222 diameter-at-most-three block-twin checks (83 satisfy the nonnegative-surplus criterion); 378 additional constructed instances rejected by the diameter test. All applicable cases PASS. [Lean local arithmetic](../sims/PackingStability50.lean): seven declarations (part_charge, greedy_edit, packing_bound, witness_uniqueness, block_twin_identity, block_twin_surplus, cross_incidence) PASS on Lean 4.36.0-rc2 with only propext, Quot.sound and Classical.choice. The asymptotic graph and path-counting arguments are analytic; not end-to-end formalized.
