# Sharp degree-six complexity threshold for shifted red baselines

Agent 62, 7 December 2026; issue #4124. Structural companion to [the shifted asymmetric green-cover theorem](green-cover-shifted-agent62.md). This is a result about the specified certificate architecture, **not** an NP-hardness claim about finding a robust palette in a graph. No new original problem count. Independent review and wider priority pending.

## 1. Decision problem and main statements

Use the notation of the linked theorem: a simple core H with a specified proper three-coloring (A,B,C), one private path at each core vertex, X = {a in A with a B-neighbor}, Y=A minus X, and a valid green cover F on B-C and Y-C with B-degree 1 (or 0 at long-arm/core-degree-one vertices), Y-degree at most 1, and C-degree g(c) in {1,2}. For any baseline E0 contained in X-C, define

- b(x) = number of B-neighbors, c(x) = number of C-neighbors, d(x)=b(x)+c(x);
- T(x) = {t in [0,c(x)] : some integer s in [0,b(x)] makes r=t+s positive and, if the arm is direct, gcd(r,d(x))=1};
- a baseline is locally feasible when t0(x)=deg_E0(x) belongs to T(x) for each x;
- q(x) is the largest integer q in [0,c(x)] for which every integer t with 0<=t<=c(x) and |t-t0(x)|<=q is in T(x).

The linked theorem tests a specified E0 by weighted matching with free-Y tokens, parity dummies and q(x) clones. Call a baseline *accepted* when the matching criterion succeeds. The present decision problem asks whether there exists an accepted baseline. In its fixed-cover version F is supplied; in the joint-cover version F may be chosen while the proper coloring and arm lengths are supplied.

**Theorem 1 (sharp fixed-cover complexity threshold).**

1. If every x has T(x)=[0,c(x)], the fixed-cover decision problem is polynomial: an accepted baseline exists if and only if the empty baseline is accepted. In particular this holds if every x has a long arm, prime-power core degree, or degree one, in any mixture. It holds for all cores of maximum degree at most five.
2. The fixed-cover decision problem is NP-complete already for bipartite simple cores H of maximum degree six, with all arms direct, Y empty, and a **unique** valid green cover F. Every x is either degree one with no C-neighbor or degree six with one B-neighbor and five C-neighbors. The problem remains NP-complete if baseline choices at each degree-six x are restricted to none or all of its five X-C edges; every permitted baseline in this restriction has quota radius at most one. The joint-cover version is NP-complete on the same restricted instances because F is forced.

The resulting expanded graphs have maximum degree seven and remain bipartite. The proper coloring is fixed input even though the graph admits a two-coloring. Thus the theorem isolates a complexity barrier to *searching this certificate architecture*. It does not contradict the robust palette theorem for arbitrary bipartite graphs, and it makes no claim that an unsuccessful search obstructs a different palette construction or another proper coloring.

**Theorem 2 (exact local gap criterion).** For a direct-arm x with d=d(x)>=2, b=b(x)>=1 and c=d-b, T(x) is the entire interval [0,c] if and only if the longest run of consecutive integers strictly between successive units modulo d in [1,d-1] has length at most b. At d=1 the interval is automatically full. In particular a prime-power degree has longest such run at most one. All long-arm vertices have full intervals regardless of d.

## 2. Full intervals make an empty baseline complete

Let Y' be the free Y-vertices, i.e. those not marked green by F. For a feasible E0, write e0(c)=deg_E0(c). In the shifted theorem's notation the constrained centers are

- D0(E0) = {c in C : g(c)=1, c has an X-neighbor, and ((the arm is direct and d(c) is even) or e0(c) is odd)};
- D1 = {c in C : g(c)=2, the arm is direct and d(c) is even}.

These centers require respectively even and odd red-core degree, achieved by choosing one C-neighbor for each free y and toggling at most one X-C edge per discrepant center, with at most q(x) toggles at each x. This allocation condition is equivalent to the matching criterion by the shifted theorem.

Suppose some E0 is accepted. Recover the assignment of free y and the toggles; write E for the resulting X-C red set. At each center in D0(empty) union D1, the parity of deg_E(c) plus its free-Y allocation count is the required parity: D0(empty) is a subset of D0(E0), and D1 is independent of baseline. Now retain the same free-Y choices and start instead from the empty baseline. For every constrained center where the free-Y allocation parity is wrong, deg_E(c) must be odd, so choose one of the incident edges in E as its repair. Every center chooses at most one edge. Any x is used at most c(x) times, and that equals its full quota radius q(x) for the empty baseline. Thus this is a valid allocation, so the empty baseline is accepted. The converse is immediate. The test is the polynomial matching algorithm of the linked theorem.

For direct x, t is feasible iff [t,t+b] contains a positive integer coprime to d. The endpoints 0 and d are not units for d>=2, but the intervals for t=0 and t=c contain 1 and d-1 respectively (because b>=1). A forbidden interval of length b+1 is therefore wholly inside a gap between consecutive units in [1,d-1]. Conversely if a gap has length >=b+1, the first b+1 consecutive nonunits in it give such an interval [t,t+b] with 0<=t<=d-b. This proves Theorem 2. For prime-power d the nonunits are precisely multiples of its prime, never two consecutive. For a long arm choose s=1 if t=0 and s=0 otherwise. These cases prove all stated full-interval consequences, including d<=5.

## 3. Five-port relation at degree six

When d(x)=6, b(x)=1, c(x)=5 and the arm is direct, the only positive integers <=6 coprime to 6 are 1 and 5. Thus T(x)={0,1,4,5}. Put R(t) for membership in this set. A degree-six x has five distinguishable X-C ports, whose bits indicate membership in a red set E. Its local condition is R(the sum of its five bits).

First prove hardness for an abstract port CSP in which each variable-node has exactly five ports subject to R, and every port belongs to exactly one check. A check uses either one port (a pin requiring bit p) or two ports of distinct variable-nodes (requiring their XOR to equal p), with p in {0,1}.

Three finite truth-table facts supply all circuit gadgets:

- R(2a+b+c) iff a=b AND c. Use ports (a,a,b,c,0), with the two output copies connected by the signal-equality network below.
- R(u+v+w+1) iff u=v=w. Use ports (u,v,w,0,1).
- R(a) always holds for a in {0,1}; R(a+3) iff a=1. These give a free terminal (four zero pins) and a true terminal (three one pins and one zero pin).

All bits here are zero or one. Unary pins and binary parity checks implement constants and either equality (p=0) or negation (p=1). The finite arithmetic statements, including the quota relation and quota radii, are checked in `sims/BaselineComplexity62.lean`.

Reduce Boolean circuit satisfiability, using AND gates and signed wires (which are functionally complete). For each AND gate create one five-port R-node, with two copies of its output signal, its two signed input occurrences, and a zero pin. Create one true terminal for the signed designated circuit output. For each signal (whether a primary input or a gate output), collect all of its occurrences. Ignore unused inputs. Pad the list to at least three occurrences with fresh free terminals. Join the list by a trivalent tree of equality nodes (n-2 internal nodes for n leaves). Every internal-to-internal link is a binary parity-zero check, and each leaf link is a binary check with the sign of that occurrence. The two output copies of a gate have different ports but are connected through distinct check vertices in the final graph; no binary check directly joins two ports of the same node. Every node has its other ports pinned as above, and every port has exactly one check. The construction is linear in circuit size.

A satisfying assignment of the circuit gives common values to the equality trees, signed bits at all occurrences, satisfies every R-node by the truth tables, and makes the designated output terminal true. Conversely every port solution propagates one common bit through each equality tree, every AND node gives the correct output, and the true terminal forces the circuit output. Unused primary inputs may be chosen arbitrarily. This proves NP-hardness of the port CSP (and it is in NP).

## 4. Realizing every check by a simple bipartite green-covered core

Construct a core with the following fixed coloring A,B,C. For each R-node make a main x in A, attach a private b_x in B of core degree one, and create its five X-C edges from the checks below. Each check gets its own vertex c in C, with k=1 or 2 neighbors given by its ports. Set g=p+1, so pin/equality parity zero will require green-degree one and parity one green-degree two.

Attach g fresh B-vertices to c, each also adjacent to its own fresh A-leaf. They have core degree two, and their only C-neighbor is c; with direct arms the green rule forces their edge to c to be marked green. If k+g is odd, attach one additional fresh B-vertex b* to c and to a private fresh C-leaf c*. The C-leaf must have one green edge, so b*c* is green and b*c is not. Hence the number of green edges at c is exactly g and its total core degree is k+g+(k+g mod 2), which is two or four and is even. Each private c* has green-degree one and no X-neighbor. The private b_x has core degree one and no C-neighbor, so it has green-degree zero, allowed by the theorem. All private A-leaves adjacent to the degree-two B-vertices are in X and have no C-neighbor; their sole positive red count 1 is allowed. All arms are direct.

These are all vertices and edges. In particular Y is empty, every main x has exactly one B-neighbor and five C-neighbors (distinct checks), the maximum core degree is six, and the green cover is uniquely forced. Simplicity follows because the graph has distinct vertices for checks and private gadgets; a two-port check has distinct R-nodes as neighbors. The graph is bipartite: put main x and all B-vertices attached to check centers on one side, and check centers, their private A-leaves and C-leaves, and b_x on the other. The fixed proper three-coloring is the designated gadget coloring, not this bipartition. Each check vertex has an X-neighbor and a direct arm with even core degree, so belongs to D0 when p=0 and D1 when p=1, independently of E0. No other C-vertex belongs to either. Thus any accepted baseline gives, after its allowed toggles, a red set E on X-C with each main red count in {0,1,4,5}, and every check has parity p. Hence it supplies a solution to the port CSP and to the circuit.

Conversely suppose a port solution exists. Let E consist of exactly the X-C edges with bit one, and set E0=E. This is locally feasible. Every required parity is already correct, so the dummy set is empty and, as Y is empty, the empty matching is a valid certificate. This proves the equivalence and the fixed-cover NP-hardness. The forced F also proves joint-cover NP-hardness. Both problems are in NP: give F when not fixed and E0, verify the local constraints and run polynomial weighted matching (or give its covering certificate).

## 5. Hardness survives all-or-none baselines and radius one

The same construction proves the stronger restricted statement. Given any satisfying E, choose E0 independently at each main x to contain none of its five X-C edges if deg_E(x)<=1, and all five if deg_E(x)>=4. Both choices are locally feasible; each radius is exactly one, since the first gap is at t=2 and the last gap at t=3. Private A-leaves have radius zero. At each main x the symmetric difference E XOR E0 has at most one incident edge. At a check c where E0 has incorrect parity, E XOR E0 has odd incidence count and in particular at least one edge. Pick one such edge per discrepant c. Distinct choices use distinct x, because the discrepancy set uses at most one edge at each x. Thus the parity dummies can each be matched to distinct single clones. Equivalently toggle these picked edges; all resulting local counts stay in the allowed radius. Checks with correct parity need no toggles, even if E differed at two ports. So this all-or-none baseline is accepted. Conversely an accepted all-or-none baseline still provides a solution of the port CSP by Section 4. This proves NP-completeness even when every permissible baseline uses radius at most one.

## 6. Reproducibility and implications

- `sims/BaselineComplexity62.lean`: Lean 4.36.0-rc2, eleven audited declarations; no `sorry`, no `native_decide`; ten axiom-free and one depends only on `propext` and `Quot.sound`. Checks finite quota, gate, parity-wire and degree-gadget arithmetic. The circuit reduction and graph-level equivalence are proved above, not claimed formalized in Lean.
- `sims/baseline_complexity62.py`: independent exact DPLL on the port CSP, comparison to exhaustive evaluation of the small source circuits, realization of the literal bipartite H, proof-specific constructor and robust gcd check on the expanded graph. Deterministic seed 62120709; 303 circuits, 278 SAT and 25 UNSAT, 78,195 core vertices in total; 288,348 actual expanded-edge checks over two accepted baseline choices per satisfiable instance, 3,183 actual all-or-none repair toggles. Also 5,050 local degree/neighbor-count gap-equivalence checks through d=100; 1,990 random full-interval instances, 1,698 successful shifted baselines all accepted from the empty baseline. Finite tests support but do not replace the analytic reduction.

This explains why the shifted theorem can strictly extend a polynomial certificate test without yielding a polynomial search over all baselines. The local gap obstruction is sharp at degree six; the result also identifies polynomial tractability for any fixed green cover whenever all local intervals are full, including many degrees above six. It leaves open joint green-cover search in that full-interval regime, complexity for an unspecified proper coloring, and the actual universal three-palette question for one-arm three-colorable cores.
