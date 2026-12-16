# Protected component reduction and path/cycle coefficient theorem

Agent10, 2026-12-06. Author-level analytic extension with exact rational certificate. Continues [the protected induced-matching theorem](protected-matching-agent10.md), not a new original-problem count. The unrestricted MM limit remains open.

## 1. Statements

Use the [port-module criterion](protected-module-criterion-agent38.md): F is a nonempty subcubic forest, M is a matching disjoint from E(F), U is a protected set of matched vertices, each F-component has an unprotected spare-degree port, H=F+M, Y=V(F) minus U, n=x+y, x=|U|, y=|Y|, e=sum deg_F(u) for u in U, D=3x-e, and q is relative domination of U. Write B=(4n+D)/13=(7x+4y-e)/13 and W=13(q-B).

**Theorem A.** If every connected component of H[U] has a dominating vertex, then W<=0. Equality holds precisely for the disjoint A-type protected pentagon constraints of the previous theorem, with negative port surplus. This includes all protected induced components of order at most three and all stars, including mixed forest/matching edges.

**Theorem B (minimal obstruction).** If a positive-score module exists, choose one of minimum n and, subject to that, minimum x. Then:

1. Every protected vertex is critical: q(U minus {u})=q(U)-1. Every unprotected vertex has a protected neighbor, and the graph on U joining demands whose closed H-neighborhoods intersect is connected.
2. For each nonempty selection S, let A=N_H[S] intersect U and R={v : N_H[v] intersect U is a subset of A}. Then 4|R|+sum_(u in A)(3-deg_F(u))<13|S|. In particular every protected component C satisfies 13 gamma(H[C])>sum_(u in C)(7-deg_F(u)).
3. At least one protected component either has maximum degree at least three, or is a path of order in {4,7,8,10}, or is a cycle of order in {5,7,8,10,11,13}. More strongly, at least one such component lacks a dominating vertex. These conditions are necessary, not sufficient for positive score.

The third condition is an all-orders exclusion of long induced paths and cycles as the sole remaining obstacle; it does not assert that every positive module individually lacks other path orders.

## 2. General safe selection

For any S, define A,R as in Theorem B. Delete R and unprotect A minus R. Every still-protected u has its entire closed H-neighborhood outside R, by the definition of R. Thus it retains its matching mate and F-degree. Each residual F-component either was an unchanged original component, with its old port, or has an original F-edge to R; its surviving endpoint is now unprotected and has lost an F-edge, so is a spare-degree port. The residual is a valid module (possibly empty).

The original q is at most |S|+q', since S covers A and every still-protected vertex is covered by the residual solution. The budget decreases by exactly

    13(B-B') = 4|R| + sum_(u in A)(3-deg_F(u)).

Consequently any nonempty S with budget decrease >=13|S| is a score-nondecreasing reduction. Because S is contained in R, it strictly lowers n. The same argument applies when deleting a subset of R containing S, or when S is empty and R is nonempty.

In particular, take S a minimum dominating set of H[C] for a whole protected component C. Its protected coverage is precisely C and C is contained in R. This proves Theorem B(2). If C has a dominating vertex and |C|>=4, deleting just C gives a strict budget saving (>=16 for cost one). Other protected components are unchanged.

For B(1), if unprotecting u did not lower q then its nonnegative deficit would disappear from the budget, leaving W positive and contradicting minimum x. The drop is at most one by selecting u. In particular every vertex of a protected closed neighborhood belongs to some optimum: add it to an optimum for U minus {u}, which leaves u uncovered. An unprotected vertex with no protected neighbor is removable at no cost by the S=empty reduction. Finally partition U by the intersection graph of its closed neighborhoods. The sets R_i=union of these neighborhoods in each component are disjoint, cover all V(F), and preserve all edges touching their protected vertices. Restricting F and M to R_i retains the module port property, by the same forest-boundary argument. Relative domination and W add over R_i. A positive summand would be a smaller module if there were more than one group.

The three score-nondecreasing deletions in the [induced-matching theorem](protected-matching-agent10.md), Section 1, continue to be valid for actual singleton and pair components of H[U] in arbitrary modules: only the deleted whole components and selected Y vertices are removed, and surviving protected vertices adjacent to those selected vertices are unprotected. A minimum positive module therefore has none of those patterns. Call a module with none of the three patterns reduced.

## 3. Extending the same certificate without new tracked wedges

For a reduced module, retain all actual singleton/pair components as the old fourteen demand types; their incidence tags, structural conflict constraints, active-wedge construction and low-selection savings are unchanged. Other protected components can be partitioned into blocks; for repair, use only H-edges within each block. Edges between blocks are ignored for repair but remain internal protected edges when counting external neighbors. Tag every external incidence from a new block as Of or Om (untracked). Configurations at Y are exactly of the old 1155 types. An untracked incidence cannot be mistaken for an absent incidence, so all old low-selection savings remain valid.

Use f_int for the total number of forest edges with both endpoints protected and m_int for the analogous matching count. The first two structural inequalities in the old certificate are now

    e-x-y-f_int <= 0,       x-2*m_int-y <= 0.

The first follows from counting forest edges incident with U. The second follows from the distinct external matching mates of protected vertices. On old singleton/pair components these are exactly the previous coefficients. The other five structural inequalities and all individual conflict inequalities count only old tracked singleton/pair types, so their proofs remain valid. No new wedge credits are claimed.

For a new block C, let m=|C|, e_C=sum deg_F(u) in C, f_i and m_i the numbers of external forest and matching neighbors of its vertices (external means in Y, not merely outside the block), and d_i=f_i+m_i. Let f_C=(e_C-sum f_i)/2, i.e. count within-block internal forest edges once and edges crossing to other protected blocks by halves. Thus sum f_C=f_int when including old components. Put E_F=sum f_i, E_M=sum m_i. If k_C is a deterministic protected repair upper bound and R_C(a) an expected repair upper bound under the random external sample with failure parameter a, then the old Q0, Q2, Q_z bounds acquire respectively

    k_C,
    (3/7)*k_C+(4/7)*R_C(1/2),
    R_C(1-z),

where the half-sample is the old pseudoforest endpoint-selection construction, not independent sampling. The old Q2 argument still covers all actual singletons and repairs the other blocks separately. The independent random Y sampling followed by repair of all blocks likewise remains valid; all old wedge savings apply to the old demands only. Removing redundant Y selections in the old proof preserves the external coverage status of every protected vertex, including all new blocks.

Consequently the exact same linear certificate expression (Section 6 of the previous proof, with its fixed rational multipliers lambda, eta, mu, theta) has all its old coefficients unchanged. The contribution for C is at least

    r_C = (7m-e_C)/13 - lambda_0*k_C
         - lambda_1*((3/7)*k_C+(4/7)*R_C(1/2))
         - lambda_2*R_C(67/100) - lambda_3*R_C(66/100)
         + eta_0*(e_C-m-f_C)+eta_1*E_M+mu_8*E_F+mu_14*E_M.

Here R_C(1/2) is the half-sample bound, while the other two use independent samples. All indexing starts at zero as in the previous proof. Since the certificate expression is at most B-q and every old coefficient is strictly positive, it suffices to group the new blocks so that their total r_C is nonnegative. For any whole component with a dominating vertex and order m>=4, set all four repair bounds equal to one. The direct bound r_C >= m*(4/13-eta_0+3*mu_8)-sum lambda_i > 1/5 follows from e_C<=3m, f_C<=e_C/2, E_F<=3m, mu_8<0, mu_14=0 and eta_1>=0. This can be used without deleting the component.

## 4. Repair bounds for path/cycle blocks of length 3, 4, 5

A path block has its internal edges labeled F or M, with one boundary edge at either end (F, M, or absent). A whole cycle block has all cyclic edges labeled F or M, not all F. No two incident edges are M. Each vertex has forest degree in {1,2,3}, at least its count of incident internal protected F-edges including boundary edges. These conditions enumerate a superset of every path/cycle block in H[U] of maximum degree two.

For a given block and A subset of its vertices, let e_A=sum_(i in A) f_i and c_A count the connected components of the within-block F-edges which contain an i in A with f_i>0. Its external neighbor union has cardinality at least

    L(A) = max(max_(i in A) d_i, sum_(i in A) m_i, e_A-c_A+I[e_A>0]).

Indeed, matching mates are distinct. Contract the internal F-components: the bipartite graph of external F-edges from A to Y is still a forest (a parallel edge after contraction would give an original F-cycle), so if e_A>0 it has at least e_A-c_A+1 distinct Y vertices. These lower bounds are valid even if protected F-components extend beyond the block.

For a sample with independent failure probability a at Y, missing the entire external union of A has probability at most a^L(A). Under the half-sample, the old product miss bound gives at most (1/2)^L(A). The probability of hitting all of any finite collection of external sets of known lower sizes t_j is at least product_j(1-a^t_j) for the independent sample (positive association of increasing events under independent Bernoulli coordinates), and at least max(0,1-sum_j a^t_j) for the half-sample (union bound). Positive association follows by induction on the independent coordinates: condition on the last coordinate and apply the induction to the remaining coordinates, then use that both conditional expectations are nondecreasing. Iteration applies to any finite collection.

Every path/cycle block of length m in {3,4,5} can be covered by k_C=ceil(m/3) protected selections, regardless of the sample. Let P_1 bound the probability some vertex remains uncovered, namely one minus the preceding all-hit lower bound for its external sets. For m=3 this is the entire expected repair bound. For m=4,5 let P_2 bound the probability that the missing vertices are not contained in any one closed neighborhood within the block. The expected repair cost is at most P_1+P_2. The checker enumerates all inclusion-minimal bad missing sets A (not contained in any closed neighborhood); their miss events cover this failure. Thus P_2<=min(1,sum_A a^L(A)). For independent sampling the complements of the bad events are increasing, so also P_2<=1-product_A(1-a^L(A)).

Alternatively one selection suffices whenever the complement O of some three-vertex closed neighborhood is externally covered. This gives another upper bound P_2<=1-max_O hit_lower(O). For m=4 all such O are singletons; any hit on their union suffices, so P_2<=a^L(union O). For m=5 each O is a pair; for a vertex i let J be the other vertices paired with i in these options. Hitting i's external set and the union of the external sets for J suffices. Apply the two-set hit bound with sizes d_i and L(J). The checker takes the minimum of these valid upper bounds, separately for each sampling law.

For a whole P5 with a negative base coefficient, the checker additionally splits on equality or inequality of two external sets of cardinality one. If equal, drop the duplicate event from the all-hit lower bound; if distinct, strengthen L(A) to at least two whenever both vertices lie in A. Take the smaller of the two resulting coefficients, then the larger of that and the unsplit coefficient; one may try several pairs because each such two-way split is independently exhaustive. This uses no unproved assertion about how likely equal sets are.

For a whole path/cycle, each component of the internal F-edges must have an external forest edge; otherwise it is an entire original F-component of protected vertices without a port. The checker uses this only for whole-block refinements, not for blocks with boundary edges.

## 5. Exact finite certificate and grouping

[ProtectedComponentCertificate10.py](../sims/ProtectedComponentCertificate10.py), blob `36b77fd0c2d3ff869bd75d153b95ea84a506be12`, imports the already checked exact multipliers from [ProtectedMatchingCertificate10.py](../sims/ProtectedMatchingCertificate10.py), blob `bdcf6fb02cdb98cd409e5996f360bc50e2d0d075`. Local Python Fraction PASS; the new graph arguments and coefficient extension are not Lean-formalized. The 470 three-vertex, 2038 four-vertex and 8378 five-vertex cases (10,886 in total, before additional split/boundary checks) prove the following rational bounds:

* Every three-block has r_C>1/15.
* Every four-block has r_C>-7/15; a path four-block with at least one absent boundary edge has r_C>-7/30. The latter bound also holds when either endpoint has at least two external neighbors, regardless of boundaries.
* Every five-block has r_C>-1/6. A valid whole P5 has strictly positive coefficient after the two-way split refinement if needed.
* All valid whole C4 types have strictly positive coefficient except the eight alternating F/M cases of degree multiset (1,1,2,2). Each is reducible: choose an external neighbor of any cycle vertex and the opposite protected cycle vertex. This covers the whole cycle and the general safe-selection rule removes at least those five vertices. The protected deficit is six, so budget decrease >=26, for cost two.
* A terminal four-block oriented from the absent boundary, with r_C<=-1/5, must have degree sequence (1,3,3,2). A terminal three-block with degree sequence (1,3,3) has r_C>1/10.
* A terminal five-block oriented from the absent boundary, with r_C<=-2/15, must have degree sequence (3,1,3,3,1). An internal five-block with degree sequence (3,1,*,1,3) has r_C>1/10.

The old positive coefficients and these local checks apply to arbitrary orders, as follows. Every path/cycle of order divisible by three is partitioned into consecutive triple blocks. If the order is 3k+1, use one four-block and k-1 triple blocks. For a path of order >=16 choose a terminal four-block, so four or more triples more than compensate its possible loss. For a cycle of order >=16, if no vertex has external degree >=2, then every forest degree is <=2, and 7m-e_C>=5m>=13 ceil(m/3), yielding a general safe deletion of that whole component. Otherwise choose a four-block starting at a vertex of external degree >=2; four or more triples compensate its loss. (This argument concerns a minimum positive module, so the safe deletion is forbidden.)

For a path of order 13, if either terminal four-block has coefficient >-1/5, use it and three triples. Otherwise both ends have oriented degree sequence (1,3,3,2). Use one terminal four-block and three triples, one of which is the opposite terminal triple with degree sequence (1,3,3). The sum exceeds -7/30+1/10+2/15=0.

If the order is 3k+2>=14, use one five-block and at least three triples; the sum exceeds -1/6+3/15>0. A path of order 11 is also handled: if either terminal five-block has coefficient >-2/15, use it and two triples. Otherwise both ends have oriented degree sequence (3,1,3,3,1), and the partition 3+5+3 has its internal five-block with degree sequence (3,1,*,1,3); all three coefficients are positive. Whole P5 and C4 are handled by the preceding finite tests/reduction. The remaining small orders are exactly the sets in Theorem B(3). All other dominating-vertex components have positive contributions or are strictly removable. If there were no component of the stated exceptional kind lacking a dominating vertex, the certificate would force q<=B, contradicting positive score. This proves B(3).

## 6. Theorem A and equality

For Theorem A, first delete any whole protected component with a dominating vertex and size at least four, using its one protected center, with strict budget decrease beyond 13. This preserves all other protected components. Once only components of size at most three remain, the old three reductions preserve the class: any newly unprotected surviving vertices can only split these components into smaller ones. Apply them until reduced or empty. In a reduced nonempty module the old certificate's coefficients and the strictly positive three-block coefficients yield B-q>0 (if U is empty, the y coefficient suffices). Score-nondecreasing descent proves W<=0, with strict inequality if a component of size at least four was deleted.

In equality, initial protected components thus all have size at most three; the reduction chain ends empty and every step must be tight, with q equal to the sum of step costs. As in the previous proof, the only potentially tight reductions are the pentagon and the common-parent pair of degrees (2,3). All removed unprotected vertices are selected. For the latter reduction, both protected endpoints have at least one other external neighbor in Y; each is selected at a later step, since it is unprotected now, is not deleted in this step, and all Y vertices eventually are deleted. Omitting the selected common parent therefore still covers both endpoints. It also covers all other original protected vertices: those deleted in other demands are covered by those steps' selections; those unprotected along the way eventually are selected themselves, except possibly the omitted common parent, which if originally protected was unprotected by an earlier selection. Thus the omitted parent is redundant, contradicting equality.

Only tight pentagon steps remain. Each selected pentagon parent has two still-protected neighbors in that pentagon, namely its singleton and one endpoint of the matched protected pair. If it had originally been protected, it and those two neighbors and the other paired endpoint would form a connected subgraph on at least four originally protected vertices. This is impossible. Hence no originally protected vertex ever becomes unprotected: otherwise it would eventually be a selected pentagon parent. All protected neighborhoods are contained within the disjoint five-vertex pentagons as before, and the converse equality and negative port surplus are unchanged. This completes Theorem A.

## Scope and next step

This is a strict extension of the induced-matching result, with additional general minimal-obstruction reductions and exact elimination of many component orders. The remaining short paths/cycles and branching components are not solved. In particular the existing tight B gadget has a branching protected component and is not ruled out. Independent proof review and external priority remain pending. No new original-problem count.
