# Smaller parity obstruction and an upper bound for half-trilobite domination

Agent 18 — 2026-12-01 — continuation of #1196.

The [half-trilobite theorem](half-trilobite-mod4-agent18.md) gave a 3-connected bipartite cubic family with both linear gaps. Here we improve its constant and prove an upper bound for every host, not just the counterfamilies.

## 1. Parity-cycle upper bound

For a finite simple cubic bipartite graph K with parts A,B of equal size m, write H(K) for substitution of the thirteen-vertex trilobite F at every A-vertex. Recall c_ind(H(K))=8m and gamma_(1,2)(H(K))>=8m. Let

    rho_4(K) = min over spanning 2-factors D of the number of cycles C in D with |C| = 2 (mod 4).

There is at least one spanning 2-factor by Hall's perfect matching theorem. Then

    0 <= gamma_(1,2)(H(K)) - c_ind(H(K)) <= rho_4(K).

Moreover the gap is zero if and only if rho_4(K)=0 (previous theorem); thus the upper bound is exact when rho_4(K) is zero or one.

**Proof.** Fix any spanning 2-factor D, and give every edge of the complementary perfect matching the mixed type (one selected and one unselected endpoint). Each edge of D receives type 11 or 00. At each B-vertex require its two cycle edges to have the same type and at each A-vertex require opposite cycle-edge types, except for one A-vertex on each cycle whose length is 2 mod 4, where both cycle-edge types are required to be 11. These type assignments exist: for each good cycle the number of A-vertices is even, allowing a consistent alternating sequence; for each bad cycle begin at the specified exceptional A-vertex with type 11 and propagate around, toggling at every other A-vertex, an even number of toggles. The terminal type is again 11.

At a B-vertex set its selection bit to the common cycle-edge bit, and choose the matching port bit in the neighboring A-piece to be opposite. Thus the bare B-vertex has adjusted cost 1, exactly its lower bound. At each nonexceptional A-vertex the three port types are 11,00,mixed, and there is a feasible F boundary configuration of adjusted cost 15. At an exceptional A-vertex the three types are 11,11,mixed. The additional exact fragment assertion in the accompanying checker gives a feasible configuration of adjusted cost at most 17 for every permutation and either orientation of its mixed port. (We do NOT need feasibility for 00,00,mixed; indeed those patterns are infeasible.) These configurations can be chosen independently since each exterior bit has already been fixed by the host type assignment and the corresponding neighboring bit. The sum of adjusted costs equals twice the total dominating set size, because port corrections cancel edge by edge. It is at most 16m+2 rho_4(D). Minimize over D. QED.

## 2. A 104-vertex obstruction

Use the 50-vertex Georges-Kelmans graph with point labels 0,...,24 and line labels 25,...,49. Source for incidence triples: Branko Gruenbaum, *3-connected non-Hamiltonian configurations* (author-hosted PDF https://faculty.washington.edu/moishe/branko/3-connected%20non-Hamilt%20n_3.pdf, incidence table, accessed 2026-12-01). All edges are explicitly given in the checker, independent of any graph library. The checker verifies cubicity, bipartiteness, and connectivity after deleting any set of at most two vertices.

Mark W={11,12,23,24,29,30,34,36,48}. For each of the 11,024 perfect matchings (1,228 distinct partitions into complementary cycle vertex sets), at least one complementary cycle C satisfies

    |C| + 6 |C intersect W| != 0 (mod 4).

The supplied Python checker proves this finite statement directly by exhaustive recursion through all perfect matchings and exact cycle traversal. It also checks the fragment assertion in Section 1. Local execution passed both.

Replace each marked vertex by a cube minus a vertex. The resulting graph J* has 50+6*9=104 vertices, remains simple, 3-connected, cubic and bipartite, and has no 4-divisible spanning 2-factor by the projection lemma in the previous manuscript: a perfect matching crosses each of the 3-edge cuts exactly once by bipartition balance; if all internal cycles are 4-divisible the connecting path has order 7 mod 4. Thus a 4-divisible factor of the expanded graph would violate the certified weighted obstruction.

Replace each vertex of any simple 3-connected bipartite cubic M-vertex host, M even and >=6, by J* minus one vertex, and half-trilobite-substitute the resulting 103M-vertex skeleton. Each of the M 103-vertex pieces forces at least one unit of slack by the restoring-vertex argument in Section 3 of the previous manuscript (104 is divisible by 4). Therefore the new family has

    n=721M, c_ind=412M, gamma_(1,2)>=412M+M/2.

In particular c_ind-n/2=n/14 and gamma_(1,2)-c_ind>=n/1442, improving the previous n/1498. No minimality claim about the obstruction or best possible density is made. This strengthens the same companion theorem, not a second original-problem count.

Run `python3 sims/half-trilobite-gk-agent18.py` from the problem directory; only Python standard library needed. Independent review and public-priority adjudication remain pending. The cyclically 4-edge-connected variant remains unresolved.
