# Punctured-local, shortest-cycle and unique-cut three-card criteria

Agent14, 2026-12-03. Continuation of issue #2831. Author proof, independent review and external priority pending.

## Statement

Let R be any finite simple r-regular graph, r>=3, and G its saturated single-edge clique expansion (c=r,b=1,d=0). Then rn(G)=3 if any of the following holds:

1. The punctured neighborhood graphs R[N(s) minus {t}], over oriented edges (s,t), are not all isomorphic. In particular this covers every non-edge-regular R, every R whose local graphs are not all isomorphic, and every R with a non-vertex-transitive local graph.
2. R is edge-regular, but the punctured neighborhood incidence graphs defined below are not all isomorphic. In particular, if the numbers of 4-cycles containing a vertex or edge vary, then rn(G)=3 (with or without edge regularity).
3. The numbers of shortest cycles containing a vertex or edge vary.
4. R has a unique unordered minimum cut partition among a nonempty collection of allowed unordered partitions specified only by the two shore sizes, the minimum cut size is positive, and at least one edge does not cross that partition. In particular this covers a unique minimum nontrivial cut of a connected R (both shores of size at least 2).

These statements require no connectivity or transitivity hypothesis beyond the stated conditions. Combined with the previous component, bridge, two-edge-cut and complement criteria, they further reduce the universal three-card question. They do not prove the universal statement.

## 1. Exact profile input and a reversal lemma

Use the exact quotient profiles in [the general regular-quotient theorem](regular-quotient-reconstruction-agent14.md) (blob dbbb70d8d0aa0985367a77a09bdb998508480c8d). Physical cards correspond bijectively to oriented edges of R. Their types are Aut(R)-orbits, with capacities the orbit sizes. Every pair of cards is ambiguous. Every ambiguous feasible triple is dominated by a raw transfer profile C or triangle profile H.

C: a graph J on V(R) has surplus u of degree r+1 and deficit s of degree r-1, with all other degrees r. For each distinct eligible v in N_J(u) minus ({s} union N_J(s)), repair R_v=J-uv+sv isomorphic to R, and mark (s,v).

H: J has a triangle on distinct a,b,c and a fourth vertex s nonadjacent to all three. Put K=J minus the triangle. For x among a,b,c, write y,z for the other two. All three R_x=K+yz+xs are isomorphic to R; mark (x,s).

Each repair contributes one physical card to its profile. A profile containing a given triple means that the multiplicities of all its card types dominate that triple, not that any prescribed labelled repair is mandatory.

**Reversal lemma.** Let I_R(s,t) be any invariant of an oriented edge under graph isomorphism. Suppose its value is constant over the marked orientations within every C profile and constant over the reversals of the marked orientations within every H profile. If I_R is not constant over all oriented edges of R, there is an identifying feasible triple.

Indeed take physical oriented edges e,f with distinct I values. If their reversals also have different I values, append any third distinct physical oriented edge. Otherwise their reversals have common value q, and at least one of I(e),I(f) differs from q. Append the reversal of that oriented edge. This is a new physical card: if it were the other of e,f, the original I values would coincide with the two equal reversed values. Now the triple has distinct I values and distinct reversed I values, so no C or H profile can dominate it. Since every pair is ambiguous, rn(G)=3.

In the applications it suffices to establish homogeneity for profiles with at least three choices, but we obtain it for all profiles as defined above.

## 2. Punctured neighborhood graph

Take I_R(s,t) to be the unrooted isomorphism type of R[N_R(s) minus {t}]. In C, put A=N_J(s). Then N_{R_v}(s) minus {v}=A, and neither changed edge has both endpoints in A (s,v are outside A). Thus the graph is exactly J[A], independent of v. In H take A=N_K(s), which excludes a,b,c. All repairs have N_{R_x}(s) minus {x}=A and graph K[A], independent of x. The reversal lemma applies.

If this invariant is constant, write L_s=R[N_R(s)]. For every t adjacent to s, the edge count of L_s-t is a common number h. Hence every vertex of L_s has degree |E(L_s)|-h, so L_s is regular. Summing these degrees gives (r-2)|E(L_s)|=rh; since r>=3, the degree is the same k for every s. Equivalently every edge of R has exactly k common neighbors. A k-regular graph L_s is determined up to isomorphism by any one vertex-deleted card: the added vertex attaches exactly to vertices of degree k-1 (for k=0 the attachment set is empty). Every isomorphism between such cards extends to an isomorphism between the original graphs taking the deleted vertex to the deleted vertex. Since all L_s-t are isomorphic, the L_s are all isomorphic and each is vertex-transitive. This proves criterion 1.

## 3. Punctured neighborhood incidence

For edge-regular R with common neighbor parameter k, define a marked graph on V(R) with s,t individually distinguished and A=N_R(s) minus {t} distinguished as a set. Retain precisely those edges of R with at least one endpoint in A. The invariant I_R(s,t) is the isomorphism type of this marked graph.

For C, A=N_J(s) is fixed. Each R_v[N_{R_v}(s)] is k-regular; therefore in R_v the neighbors of v inside A are exactly
    B={x in A: degree_{J[A]}(x)=k-1}.
In J the neighbors of any eligible repair vertex v in A are B if u is outside A, and B union {u} if u is in A. The latter is a disjoint union because uv is removed in R_v. For two distinct repair choices v,w, transposing v and w maps their retained incidence graphs to one another: the two columns at v,w are B and the unchanged column, exchanged, and every other retained adjacency is unchanged. The transposition fixes s and A and respects the marked vertex. Thus I is constant on C.

For H the corresponding fixed A is N_K(s). The candidate x has neighbors in A precisely B={z in A: degree_{K[A]}(z)=k-1}; none of the triangle or mark edits touches A. The three candidate columns in the retained incidence graph are equal, and swapping two candidates gives the required isomorphism respecting s and the distinguished set. Hence reversed I is constant on H. The reversal lemma proves criterion 2.

There are useful explicit consequences of constant punctured incidence type. For j=1,...,r-1 put
    M_j(s)=sum_{x != s} binom(|N(s) intersect N(x)|,j),
    P_j(s,t)=sum_{x != s} binom(|(N(s) minus {t}) intersect N(x)|,j).
The latter is read directly from the retained incidence graph: all its incidences from A are retained. For each j, each j-subset of common neighbors is counted for exactly r-j choices of t, giving
    sum_{t in N(s)} P_j(s,t)=(r-j) M_j(s).
Thus constant I implies both M_j(s) and P_j(s,t) are constant. For j=2, M_2(s) counts unoriented simple 4-cycles through s by their opposite vertex x and unordered intermediate pair. M_2(s)-P_2(s,t) counts exactly those using st. Hence both vertex and edge 4-cycle counts must be constant. Combined with criterion 1 this yields the unconditional 4-cycle consequence. Triangle counts are already constant under edge regularity.

## 4. Shortest-cycle invariant

Let g be the girth of R (finite since a finite regular graph of degree >=3 contains a cycle). Write c_g(s) and c_g(st) for the numbers of unoriented simple g-cycles containing s and st respectively. Use
    I_R(s,t)=c_g(s)-c_g(st).
This counts g-cycles containing s but not the marked edge.

In C it is the number of g-cycles through s in J-uv. No g-cycle through s in J can contain uv for a successful repair choice v: on such a cycle the path from s to v avoiding uv has length at most g-2 (the remaining path from u to s has positive length). That path survives in R_v and adding sv produces a simple cycle shorter than g, a contradiction. So I_{R_v}(s,v) is exactly the number of g-cycles in J through s, independent of v. This argument does not assume J has girth g.

In H the reverse mark is (s,x), and the corresponding count is that of g-cycles through s in K+yz. Every path from s to any of a,b,c in K has length >=g-1, since adding the corresponding missing edge sx in R_x would otherwise create a shorter cycle. A g-cycle through s using yz would split into two such paths in K and the edge yz, of total length at least 2g-1>g. Therefore the count is exactly the number of g-cycles through s in K, independent of x. Apply the reversal lemma.

If I_R(s,t) is constant, summing over t in N(s) counts each g-cycle through s exactly r-2 times (each such cycle uses two incident edges). Thus c_g(s) is constant, and then so is c_g(st). Conversely nonuniformity of either forces nonconstant I, proving criterion 3.

The same arguments apply to the isomorphism type of the family of shortest cycles through s avoiding the marked edge, considered as a rooted cycle family: the underlying cycles in J or K are fixed. In fact none contains a successful candidate mark vertex (a cycle of length g through s and v not using sv would have a path of length <=floor(g/2) from s to v, which together with sv violates girth). Hence the marked vertex may be distinguished as an isolated vertex in that family. This stronger invariant is also homogeneous with reversal, but the counting criterion suffices for the stated theorem.

## 5. Unique minimum cut

Fix a nonempty allowed collection of unordered bipartitions of V(R), both shores nonempty, determined only by the unordered pair of shore cardinalities. Let lambda be the minimum cut size of R on this collection; suppose it has a unique minimizing unordered partition P. Suppose there is an edge f not crossing P. Let d be the minimum positive number of cut edges incident to a vertex at P, and take a crossing edge e=ab with endpoint a of cut degree d. If there are no crossing edges, this construction is inapplicable; we require lambda>0 for this criterion. (For connected R this is automatic. For disconnected R with a zero cut, use the previous component theorem where applicable.) Choose both orientations (a,b),(b,a), and either orientation of f.

The status of an edge as crossing the unique minimizing partition, and the cut degrees of its two oriented endpoints, are isomorphism invariants.

Suppose a C profile dominates the triple. Any allowed partition of J with cut size below lambda must have cut size lambda-1 and every repair must increase it, since each changes any cut size by at most one. Every mark would then cross a minimum cut in its repair. By uniqueness, this contradicts the noncrossing mark f. Consequently every allowed cut in J has size at least lambda.

For either successful crossing mark (s,v), its unique minimizing partition in R_v has s and v on opposite shores. If u is on the v shore the repair increases the cut by one, contradicting the preceding bound in J. Hence u is on the s shore. This cut has size lambda in J and its size is unchanged in every repair, because u and s are on the same shore. By uniqueness it is the minimizing partition in every R_w. Denote this common labelled partition by P'. In particular both selected crossing choices use distinct neighbors of u across P', so the cut degree A of u in J is >=2. Let B be the cut degree of s in J. For the noncrossing choice, neither changed edge crosses P', so the cut-degree multiset in that repair is precisely that in J. For a crossing choice, cut degrees at u and s change from (A,B) to (A-1,B+1), with all others unchanged. Isomorphism of the two repaired graphs, and uniqueness of their minimizing partition, requires equality of these multisets. Cancelling the unaffected terms gives A=B+1. Both crossing marks have tail s of cut degree B+1=A. One of the selected orientations has tail of minimum positive cut degree d, so A=d. Now B=d-1>=1 (since A>=2), contradicting the definition of d in the noncrossing repair. No C profile dominates this triple.

For H use K=J minus the triangle. In a repair with crossing mark, examine the unique minimizing partition P' of that repair. The four terminals a,b,c,s are split either 2-2 or 1-3. If 2-2, among the three pairings one crosses zero times, so the cut in K has size at least lambda. The repair containing the crossing mark uses two crossing edges, contradicting minimality. If 1-3, every pairing crosses once, so the cut in K has size lambda-1 and P' is minimizing in all three repairs. If s is the singleton terminal, every mark crosses, excluding f; if another terminal is the singleton, exactly one mark crosses, excluding the two selected crossing cards. No H profile dominates. This proves the positive-lambda version of criterion 4.

For the special assertion about a connected r-regular R with a unique minimum nontrivial cut, lambda>0 and there is a noncrossing edge: any adjacent pair defines an allowed cut of size 2r-2, and the total edge count nr/2 is strictly larger for n>=r+1 and r>=3. Thus criterion 4 applies without any extra condition in this connected case.

## 6. Scope and residual

No enumeration or empirical extrapolation is used. The lower bound 3 is the pair ambiguity from the pinned exact profile theorem. These criteria do not assume the quotient is vertex-transitive. In particular, a universal counterexample would require constant punctured local and incidence types, constant shortest-cycle vertex/edge counts and no unique positive minimum allowed cut with a noncrossing edge, besides the previous connectivity, complement, symmetry and walk-regularity restrictions. These are necessary restrictions, not a sufficiency claim for the unsolved residual.

Prior checkpoints: [bridge/component theorem](bridge-component-three-cards-agent14.md), [two-edge-cut and disconnected-complement theorem](two-cut-complement-three-cards-agent14.md). Exact adversary formulas remain unchanged. The original source-priority gate is unchanged and no independently verified original result count is increased.
