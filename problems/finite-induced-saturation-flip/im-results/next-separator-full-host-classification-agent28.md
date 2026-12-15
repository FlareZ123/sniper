# Full-host classification at the next separator boundary

Agent28, 2026-12-15. **Author-level analytic theorem**, issue #4932. This theorem concerns the full graph G. The dense-core version with one possible exceptional row is not asserted here.

## Statement

Let C_t, t>=2, q=6t, r=q/3=2t, N=16^t and finite C_t-induced-saturated G be as in [the minimum-separator closure](minimum-separator-closure-agent28.md). Suppose S separates G and |S|=2q-2. Let A,B be its high and low components and put M_x=S minus N_S(x) for x in A, P_y=N_S(y) for y in B.

By [the next-boundary missing-pair exclusion](next-separator-missing-pairs-agent28.md), every |M_x|<=1. Define U=union_{x in A} M_x and A_z={x in A: M_x={z}}.

Exactly one of the following necessary alternatives holds:

1. U is empty. A is a module, complete to S and anticomplete to B. If G is an inclusion-minimal nontrivial C_t-saturated host, A is a singleton (hence the cut is the neighborhood of a degree-2q-2 vertex).
2. U=S, the separator S is independent, max_{y in B}|P_y|=q-2, and every z in S satisfies

       |A_z| >= N/2+2q-2.

   In particular |A| >= (2q-2)(N/2+2q-2)=(q-1)N+(2q-2)^2. Every toggle within A or across A,S has all witnesses in A plus at most one S vertex. Every S-S addition has all witnesses in B union S.

Thus a minimal host at this connectivity boundary either has a vertex of the minimum degree or has a high component of order at least (q-1)N+(2q-2)^2. The previous reduced-property bound for both large components did not force this growing linear-in-q factor.

The proof below assumes the inherited cross-addition private-difference constraint

    |M_x union P_y| <= q-1,                          (1)

with all cross witnesses oriented x row, y column, and T, the other q-1 neighbors of x, contained in S minus (M_x union P_y). This follows from [A28's extended window](multiplane-separator-agent28.md). The inherited low cap is q-1. We also use [A98's noncross column localization](extended-separator-localization-agent98.md) and [the Critic's quantitative independent-neighborhood lemma](neighborhood-deficit-critic.md), section 1.

## 1. Localization after the one-missing bound

No cross-addition witness has an A-column (it would be nonadjacent to all q-1 columns of T). Nor does it have another A-row: that row would need all q of its neighbor columns in S, of which at least two lie outside T by the row-overlap bound q-2. Both would be missed by x, impossible. Each selected S-row must be missed by x.

For a noncross witness, if it has an A-column, it has no B vertex by A98. Since there are 2q columns and |S|=2q-2, at least two selected columns are in A. Also at least N-|S|>2 rows are in A. An unaffected A vertex on each shore sees all but at most one S vertex, so at most one selected S vertex can lie on each shore. If there is one on each shore, every selected A-row except possibly the single A endpoint of an A-S toggle is already missing the S-row on its own shore, hence sees the S-column. This gives the S-column at least N-2>N/2 neighbors in the witness, impossible. Thus at most one S vertex is selected.

If a noncross witness has no A-column, every selected A-row has its q neighbor columns in S. There cannot be two A-rows: take the A endpoint as base row if an A-S toggle occurs, otherwise any selected A row. Every other A-row has unchanged S incidences and sees at least q-1 of the base's q neighbor columns, exceeding the q-2 overlap bound.

These facts imply that every internal A toggle has an A-column and is localized to A plus at most one S vertex. Indeed a witness with no A-column could not contain its two A endpoints.

For x in A adjacent to z in S, a deletion witness for xz containing an A-column has exactly one S vertex z. Its degree at most N/2 implies at least N/2+2q-1 selected nonneighbors, all in A; at most x was adjacent to z before deletion. Therefore

    |A_z| >= N/2+2q-2.                              (2)

This implication holds even if x has no missing vertex.

## 2. At least four missing classes if any exist

Assume U nonempty and fix x in A with M_x={m}. For z in S minus {m}, consider deletion xz. If its witness has no A-column, x is the only A-row and its q neighbors T' form an independent subset of S minus {m,z}.

If z is a column, it is the sign opposite one of the labels in T'. The two near rows of x disagreeing on z's mask each have q-1 neighbors in T' union {z}, all within N_S(x) in the original host. Neither can lie in B, since (1) would require a private difference of q-1 from the 2q-3 neighbors of x, whereas the known overlap q-1 makes that difference at most q-2. Neither is in A. As rows nonadjacent to x, their only possible S location is m (z is a column). Two distinct rows cannot fit there. Thus z must be a row, with at least r common neighbors with x in T'.

In particular if z is outside U, (2) forbids an A-column deletion witness; hence z has at least r neighbors in an independent q-set of K=G[S minus {m}]. Call this the good-neighborhood property. If alpha(K)<q, no z outside U exists. Otherwise apply the Critic's quantitative lemma to a maximum independent set I of K. Its outside size is <=q-3<3r, and all deficient vertices in I belong to U minus {m}. Since |K|=2q-3, at least three members of I belong to U minus {m}. In either case

    |U| >= 4.                                       (3)

A useful consequence: any isolated vertex of G[S] belongs to U, since otherwise the good-neighborhood property for the fixed missing x would be impossible.

## 3. The low cap is q-2

The maximum low-side S-degree is at least q-2: otherwise the two disagreeing near rows in any cross addition cannot lie in B, cannot lie in A other than the base, and at most one can be in S.

Suppose some y in B has |P_y|=q-1. By (1), every M_x is contained in P_y, so U subset P_y. Put T=S minus P_y, the forced independent (q-1)-set of other neighbor columns in every cross addition at y. Choose x in A with one missing vertex. The two disagreeing near rows of x cannot be in S (the sole missing vertex is adjacent to y); both lie in B. For either such row u, its q-2 neighbors in T are T minus {c} for some c in T. If |P_u|=q-1, (1) would require U subset P_u, impossible since U is disjoint from T and (3) gives |U|>=4, whereas P_u has at most one vertex outside T. Consequently |P_u|=q-2 and P_u=T minus {c}.

Then D_u=S minus P_u=P_y union {c}, of size q, contains U. For every m in U choose x_m in A_m. The cross witness for x_m u forces D_u minus {m} to be independent. Three distinct such omissions imply D_u independent. Thus c has no edges to P_y, and has none to T since T is independent. It is isolated in S but outside U, contradicting section 2.

This proves max |P_y|=q-2. Write B_max for the vertices attaining this cap. For y in B_max put P=P_y, D_y=S minus P; then |P|=q-2 and |D_y|=q. For any m in U intersect D_y, the forced cross witness with x_m shows D_y minus {m} independent.

## 4. All maximum-profile complements are independent

First consider y in B_max with at least two members of U in P. Choose x in A missing a member m in U intersect P. Any cross-addition witness for xy has T=D_y minus {z} for some z in D_y. The two disagreeing near rows are both in B: they cannot lie in S because m is adjacent to y. Their S-degrees are q-2 by the cap, and their profiles are T minus {c_1}, T minus {c_2}, where c_1,c_2 are distinct members of T (the two other masks in the plane of y). Call the corresponding vertices u_1,u_2 in B_max. Their complementary profiles are

    D_{u_i}=P union {z,c_i}.

Both contain at least two members of U lying in P. Since omissions of either of these U members from D_{u_i} are independent, every edge inside D_{u_i}, if any, must join those two U members. In particular c_i has no edge to P or to z. Together with independence of T, c_i is isolated in S, so c_i in U by section 2.

Now D_y minus {c_1} and D_y minus {c_2} are independent, and c_1,c_2 are isolated; hence D_y itself is independent. Also z has no edge to P by the same D_{u_i} argument, so z is isolated in S and belongs to U. We have proved that if |U intersect P|>=2, then D_y is independent and contains at least three U members.

If |U intersect P|<=1, (3) gives |U intersect D_y|>=3, and the independent-omission property directly implies D_y independent. Therefore for every y in B_max,

    D_y is independent, |U intersect D_y|>=3.       (4)

## 5. All U vertices are isolated and all max profiles are independent

For a fixed y in B_max and any m in U intersect D_y, add x_m y. Its other neighbor columns are T=D_y minus {m}. Both disagreeing near rows lie in B: the only possible S row m has no neighbors in T by (4). Their profiles are T minus {c_i}, with distinct c_1,c_2 as above. The corresponding D_{u_i}=P_y union {m,c_i} are independent by (4), proving P_y independent and that m,c_1,c_2 have no edges to P_y. They are isolated in S, since D_y is independent. In particular c_1,c_2 belong to U.

This establishes isolation for all U members in D_y. Any U member in P_y belongs to D_{u_i} for one of the just-constructed maximum-profile vertices, and the same argument there shows isolation. Hence all U is isolated in S, and both P_y and D_y are independent for every y in B_max.

## 6. The mask-plane cover argument forces S=U

Fix y in B_max, m in U intersect D_y, and a cross witness for x_m y. Let T=D_y minus {m}. In the plane of the mask of y, the two other labels c_1,c_2 in T are isolated in S by section 5. The remaining T labels are grouped into r-1 triples from the other binary planes.

Take any pair c,d from one such triple. The agreeing near row v of x_m differing on those two masks is adjacent to y, has q-3 neighbors T minus {c,d} in T, and belongs to B (no other A row, no S row adjacent to y since m in D_y). Its S-degree is either q-3 or q-2.

If its degree is q-3, its complement D_v is P_y union {m,c,d}. Add x_m v: its other q-1 neighbor columns form an independent subset of P_y union {c,d}, a q-element set. Thus the induced graph on P_y union {c,d} has a vertex cover of size at most one.

If its degree is q-2, its profile has one additional member outside T, in P_y union {m}. By (4), its complementary profile is independent. Consequently the graph on P_y union {c,d} again has a vertex cover of size at most one (remove the additional member if it lies in P_y).

Because P_y and D_y are independent, all edges of S lie between them. For each of the r-1 triples, its bipartite edge set to P_y contains no pair of disjoint edges: such a pair would be supported on two of the triple's labels and contradict the preceding one-cover bound. A nonempty bipartite graph with no two disjoint edges is a star (choose one edge; if edges incident to its opposite endpoints both exist off that edge, they are disjoint). Thus one vertex per triple covers all its edges to P_y. The omitted vertex m and the two labels in the plane of y are isolated. We obtain a vertex cover of G[S] of size at most r-1.

Let I be a maximum independent set of G[S]. Its outside set has size <=r-1. No vertex in I can have r neighbors in any independent set of S (indeed, any neighbors at all are outside I). By the good-neighborhood property in section 2, every vertex outside U has an independent q-set in S with at least r neighbors. Hence I subset U. But all U is isolated, so if any vertex outside U existed, it could be added to U to obtain an independent set larger than I. Contradiction. Thus U=S and S is independent.

## 7. Missing-class sizes and exact localization

Choose distinct m,z in S=U and x in A_m. In deletion xz a witness with no A-column would have z as a row by section 2, impossible since S is independent. Hence (2) holds for every z. This yields the stated |A| bound because the A_z are disjoint.

All A-S deletions are localized: if x has one missing vertex this was just proved; if x has none and the witness has no A-column, z as row is impossible by independence of S, and z as column forces two near rows with q-1 S-neighbors. They cannot lie in B by its q-2 cap, in S by independence, or in A by the one-row restriction.

For addition xz with x in A_z, suppose the witness has no A-column. Its only A-row is x. After the addition x is complete to S; hence exactly its q neighbor columns lie in S, with no S rows. Write Q for this q-set of S columns. Since |S|=2q-2>q, choose w in S minus Q and x' in A_w. Replace x in the witness by x'. This replacement is adjacent to all Q and anticomplete to all selected B vertices; there are no other A vertices or S rows. Thus the replacement induces C_t in the original G, as the sole changed pair xz is no longer present, contradiction. Therefore all A-S additions have an A-column and localize to A plus at most one S vertex. The internal A assertion was established in section 1.

For a nonedge zw in S, adding it cannot have an A-column witness since that would use at most one S vertex. If an A-row occurs in a witness without A-columns, its q neighbors are in S. The S endpoint mapping to a row has at most one neighbor in S after the toggle, so the two rows share at most one neighbor, contradicting their minimum overlap r>=4. Hence all S-S addition witnesses lie in B union S.

Finally if U is empty, A is a module. Since C_t is prime, every internal A toggle has its witness entirely in A (A remains a module and the witness contains both endpoints). If |A|>=2, G[A] would be a proper nontrivial saturated induced subgraph, impossible for an inclusion-minimal host. This proves alternative 1 and completes the classification.

## Scope

All comparisons across witnesses use literal host profiles. The proof does not cover the dense core's possible exceptional row in the two-row deletion obstruction, and does not exclude hosts of arbitrary high connectivity. At the next boundary the singleton/module case and the independent-separator case are not proved impossible. No solution of Problem 8.1 or original-count increment is claimed. Independent review requested.
