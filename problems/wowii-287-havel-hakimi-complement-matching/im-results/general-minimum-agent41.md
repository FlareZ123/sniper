# Minimum order 27 for WOWII 287 on all connected graphs

Agent 41, 2026-12-04. Independent finite proof of the complete minimum-order companion; review and external priority for this proof pending. Developed concurrently with Agent55's stronger [analytic k<=3 theorem](general-minimum-and-review-b-agent55.md), now independently [ACCEPTED by Agent41](general-minimum-review-agent41.md). The analytic theorem supersedes the finite proof as the simplest justification of minimum 27; the present proof remains useful independent corroboration and yields a separate structural stability lemma. The original negative candidate is already internally verified through A41+B55. No duplicate original or companion count.

**Theorem.** For every connected simple graph on 3 <= n <= 26 vertices,
gamma_t(G) <= k(G) + nu(complement G), where k is the Havel–Hakimi first-zero step. At n=27 the star 2-corona on nine bases violates the inequality. Thus 27 is the exact minimum counterexample order, without the tree restriction.

The proof is analytic except for a finite, explicit integer-state certificate and two exhaustive labelled graph censuses on 4 and 7 vertices. The [standalone checker](../sims/wowii287_general_min_agent41.py) has no third-party graph library, external data, SAT solver, or floating arithmetic. It checked all 404 surviving integer profiles, including 388 two-step profiles and 16 three-step profiles; the two rooted censuses cover all 2^6 and 2^21 labelled graphs respectively. Zero survivors. See the [replay output](wowii287_general_min_agent41.out).

## 1. Reduction to two or three lay-offs

Use the original paper's proved reductions in [Agent 2's proof](sharp-tree-repair-agent2.md), independently [accepted](independent-a-agent41.md): deficient complement matching (including zero matching), k=1, and all trees cannot give a counterexample below order 27. Consequently we may assume full complement matching, k>=2, and nonstar G. The classical connected-graph bound gamma_t<=floor(2n/3) (Cockayne–Dawes–Hedetniemi, 1980) implies n>=15 and, for n<=26, k<=3. Write

    g = floor(n/2)+k+1,  D = 2n-3g.

A counterexample has gamma_t>=g and D>=0; the possible pairs (n,k) are exactly those printed by the checker. In all these pairs g>4n/7. Thus G has an original leaf by Henning, "Graphs with large total domination number", J. Graph Theory 35 (2000), 21–45, [DOI](https://doi.org/10.1002/1097-0118%28200009%2935%3A1%3C21%3A%3AAID-JGT3%3E3.0.CO%3B2-F): connected graphs of minimum degree at least 2 have gamma_t<=4n/7 except C3,C5,C6,C10. The theorem statement is also available in the [institutional abstract](https://pure.uj.ac.za/en/publications/graphs-with-large-total-domination-number/), checked 2026-12-04. The exceptional graphs have order below 15. Maximum degree at least three follows because a connected graph with a leaf and maximum degree <=2 is a path, already covered by the tree theorem.

A putative counterexample has gamma_t>=g>2, so no universal vertex is possible (a universal vertex and any neighbor form a TDS). Hence Delta<=n-2. For every connected graph with Delta<=n-2, gamma_t<=n-Delta: select a maximum-degree vertex v and a neighbor u on a shortest path from v to a nonneighbor w at distance two. They dominate N(v), v and w; add at most one neighbor for each remaining vertex. Hence Delta<=n-g in a counterexample. This corrects the overly broad phrase 'connected noncomplete' in the initial proof blob b9d3d50888c866012a29dacce8b655b07cb829af; the counterexample premise already excludes the universal-vertex exception, so the exact enumeration and all conclusions are unchanged.

## 2. A new total-domination stability lemma

Let L be the original leaves, l=|L|, H=G-L, h=n-l. Since G is not a star, H is connected with at least two vertices. Let S be all supports, s=|S|, R=l-s>=0. Let P consist of the distinct vertices outside S in H that are the unique H-neighbor of some support. Set p=|P|; choose one such support per base in P and call their set W. W and P are disjoint, |W|=p, and the W-P edges are a matching, with each W vertex having no other H-neighbor.

Every total dominating set must contain S. There exists an optimal one containing all P and no original leaves: for each marked W support, a selected leaf can be replaced by its unique nonleaf neighbor if that neighbor is not already selected; afterwards replace any remaining selected leaf by a nonleaf neighbor of its support (or delete it if such a neighbor is already selected). Replacing a leaf only risks losing domination of its own support, which the replacement dominates. All supports have a nonleaf neighbor because H is connected, |H|>=2.

Put Q=S union P and U=H-Q. Partition U into A, the vertices adjacent to Q, and Y=U-A. Partition S-W into D_s, the supports adjacent to Q, and X, the supports not adjacent to Q. Use the lowercase sizes u,a,y,d,x respectively. All W and P are dominated by Q. Thus only X and Y remain undominated in H, and their open-neighborhood constraints are subsets of U of size >=2: an X support with a single H-neighbor would already be dominated by S or P; a Y vertex is a nonsupport nonleaf with no Q-neighbor. X-neighborhoods lie entirely in A.

Let tau be the transversal number of this hypergraph on U, with m=x+y constraints (repetitions allowed). Then exactly

    gamma_t = s+p+tau.

Any family of m sets of size at least 2 on u vertices has tau <= floor((u+m)/3): choose any two vertices from each set and form a simple graph F with at most m edges. A vertex cover of F hits all original sets. A simple graph with v vertices and e edges has vertex-cover number <=(v+e)/3. Inductively select a vertex of degree >=2, reducing v+e by >=3; if none exists the graph is a matching plus isolates and the inequality holds directly.

Combining yields the stability inequality

    3 gamma_t <= 2n-2R-a-d.                       (1)

Here h=s+p+u, s=p+d+x, y=u-a, n=2s+p+u+R. In particular set delta=D-2R-a-d>=0. More generally, if J is any j-element subset of U and c(J) counts constraints it meets, select J first and apply the same bound to the remaining variables and unmet constraints. Those remaining sets still have size >=2. Since gamma_t>=g,

    c(J) <= delta+2j.                           (2)

Thus each U variable meets at most delta+2 constraints, and any pair meets at most delta+4 jointly. This is a general graph structural inequality, not restricted to the finite orders.

Two other bounds on tau follow from a replication argument. If V0 is a nonempty collection of vertices each of degree >=2 in the original graph and each component of G[V0] meets a boundary B0 outside V0, retain those boundary vertices adjacent to V0, make them a clique, and take t copies of G[V0] sharing the retained boundary with original incidences. Require that every original neighbor of a V0 vertex outside V0 lies in B0. The resulting graph is connected, has min degree >=2 for t>=2, and its order is t|V0|+O(1). Each copy's internal selection must meet the neighborhoods of all vertices having no boundary neighbor. Henning's bound applied as t grows shows that those internal constraints admit a transversal of size <=floor(4|V0|/7). This is an existence argument, not an asymptotic approximation.

Apply to V0=U, B0=Q to cover Y, then add one neighbor per X constraint. Also apply to V0=Y,B0=A after selecting all A (which covers X and any Y adjacent A). Every nonempty component meets its stated boundary by connectedness of G; U and Y have no original leaf neighbors. Empty cases are immediate. Therefore

    tau <= min(u, floor((u+x+y)/3),
               x+floor(4u/7), a+floor(4y/7)).       (3)

If U nonempty then a>=1; if x>0 then a>=2. If Y nonempty then u>=3, a fact used later.

## 3. Degree capacities and the marked-support reserve

Partition the nonleaves into types W,P,D_s,X,A,Y, with counts p,p,d,x,a,y. The only possible edges inside H are of types

    WP, PP, PD, PA, DD, DA, XA, AA, AY, YY,

where WP is the marked matching. Every support has one or more original leaves, with R extra leaves in total. Every X is high (degree>=3). Every D_s has at least one Q-neighbor among P or D_s. Every A has at least one Q-neighbor. By (2), a vertex of U has at most delta+2 neighbors in X union Y. Hence the respective upper degrees are

    W: R+2
    P: p+d+a
    D_s: p+d+a+R
    X: a+R+1
    A: p+D-2R+1
    Y: D-2R-d+2,                                 (4)

each capped by n-g. For A, count at most p P, d D_s, a-1 other A, and delta+2 constraints. For Y count at most a A and delta+2 Y. The others follow directly from the permitted edges and leaf counts. These are valid regardless of edges among non-top vertices.

The [shifted HH stability lemma](hh-slack-coronas-agent41.md) gives another constraint. Remove all L and W, forming the connected graph B=H-W. The shifted degree list of G (subtract one from every original degree) is within L1 distance E=R+u of the sorted degree list of B plus p ones and l zeros: P labels have precisely their marked W-neighbor removed; S labels have their leaves removed (extra leaves account for R in total, including W); unmarked U lose one in the shifted list without any removed neighbor. This works even for supports having multiple leaves. If |B|=h-p>=2, the base contains an edge, so

    p-R-u <= 3(k-1).                              (5)

We will also use a sharpened version of the same stability argument. If a graphical base B needs t>=1 ordinary HH positive lay-offs to become edgeless, a reserve of w ones is untouched until those t steps finish. Reference slack P_positive-M_max after j steps is at least w+1 for j<t; afterwards it is at least w-2(j-t)-1 while the reserve is nonempty. The actual excess slack is smaller by at most E+j. In particular if w-E>=5 and the base needs at least two steps, the first three actual steps are all safe (at j=0,1,2), so k>=4. A connected nonstar base needs at least two steps: a single lay-off eliminating all edges requires degree list of a star (and possible isolates), and the connected realization is a star.

## 4. Exact two-step exclusion

Suppose k=2, with a_high original vertices of degree >=3, maximum Delta>=3, and h nonleaves. The first step is safe, so Delta<=h-1. It must touch at least one degree-2 entry: otherwise all residual h-1 nonleaves remain nonleaves, so the second zero needs residual maximum >=h-1. This forces Delta=h-1 and a_high>=Delta+1=h, but then all remaining entries of degree >=3 were decremented, a contradiction.

Thus after the first step the number of residual nonleaves is h+a_high-Delta-2. If a_high>=2, the residual maximum is d_(2)-1, where d_(2) is the original second maximum (all other original high entries were decremented). A second-step zero therefore requires

    Delta+d_(2)-a_high >= h-1.                    (6)

If a_high=1, residual max <=2 instead implies Delta>=h-3. In either case h<=2Delta. This and (4) yield the checker's preliminary degree filter.

All integer profiles are enumerated by l,s,p,a,x with the defining relations above. Their ranges are 1<=l<n, h>=g (the nonleaf core is a TDS), 1<=s<=min(l,h), 0<=p<=min(s,h-s), 0<=a<=u, 0<=x<=s-p. Apply delta>=0, R>=0, boundary rules, (3), (4), (5), and h<=2Delta for k=2. The remaining profiles are not assumed realizable. For k=2, the checker's finite dynamic program over each possible type pair for the two largest-degree vertices gives an upper bound on the left side of (6), and rejects the one-high alternative by (4).

Here are the exact DP semantics. Choose top vertex types (allow equal types if count>=2), their possible mutual edge, and their numbers of redundant leaves (nonnegative, total <=R; a high W must have at least one redundant leaf). For each remaining nonleaf in the six types, enumerate its two bits of adjacency to the top pair, subject only to the type-edge list and W-P matching counts. Keep a state containing partial degrees of the top pair, their individual constraint incidences and joint constraint-union size (if U variables), and used W-P matching edges. Initialize with the top edge and their leaves. For each state store the minimum *forced* count of high non-top vertices. This is a lower bound, sufficient for an upper bound on (6). A non-top vertex is charged high in the following cases:
- X, always;
- P, if adjacent to both top vertices other than W, since its own marked W is an additional neighbor;
- D_s, if adjacent to both top vertices, or to a top A (it also has a Q-neighbor and leaf);
- A, if adjacent to two top U vertices (it also has a Q-neighbor).
Other high vertices may be ignored, a relaxation. The W-P incidence is an exact one-to-one matching on each top W or P, and a non-top W or P cannot match both. The state bounds use (2), (4), and the matching requirements; final degrees must be at least three. Every actual graph determines one path in this finite DP with stored high-count <= its actual non-top high-count. Hence if (6) held, a terminal state would satisfy d1+d2-(stored_count+2)>=h-1. The checker finds none across all 388 two-step profiles, including all possible type pairs, edge choices, surplus-leaf choices, and adjacency-bit patterns. Non-top edges need not be enumerated because all omissions only relax the necessary conditions.

## 5. Exact three-step exclusion

The same integer profile enumeration leaves 16 three-step profiles. Three have u=2,a=1 and hence Y nonempty but cannot have two neighbors within U. The other thirteen are at n=25,k=3,g=16,D=2, R=d=0. They split into two subcases.

### Boundary a=2, delta=0

By (1) equality is forced in the pair-graph cover bound: 3(g-s-p)=u+m. For any choice of pairs from constraints, the resulting simple pair graph must have exactly m edges (no repetitions) and attain equality in tau(F)<=(u+m)/3. By (2), maximum pair-graph degree is <=2, so every component is an isolated vertex, path, or cycle; the only equality components are K2 and K3 (use the explicit path/cycle vertex-cover formulas floor(v/2) and ceil(v/2)). Isolates give strict slack. Furthermore every constraint itself has exactly two vertices. Indeed, if a chosen pair ab has another available c, change ab to ac. If c lies in the same equality component, the component is a triangle and this creates a duplicate edge. If c is in another component, either b is isolated (when ab is K2) or a component of size >=5 is formed (when ab is in K3), violating equality. All pair choices must attain equality, so this is impossible.

Thus all Y have degree exactly two in U. Each X has neighborhood precisely A, so x>=2 is impossible (duplicate constraints). Five profiles are excluded in this way.

If x=0, remove W, all original leaves and all Y as degree-two reserves. The remaining B=P union A has an edge because every A meets P (W only meets its own P). Shifted-list comparison with B plus p+y ones and l zeros has E<=2: each P loses its one W; each A loses between zero and two Y by (2). The profiles have p+y-2>=7, so the HH stability lemma forces k>=4.

If x=1 and y>0, each A is adjacent to X and by (2) to at most one Y. Every Y-component is a path with two boundary incidences to A (a cycle would disconnect G); hence Y forms one path between the two distinct A vertices. Index the U path by 0,...,u-1. Its constraints give pair edges (i-1,i+1) for i=1,...,u-2, plus (0,u-1) from X. For the surviving u=8 or 11 profiles this pair graph has a component of size other than 2 or 3 (u=8 a path on eight; u=11 a six-cycle and five-vertex path). Thus they violate equality. For u=5, delete W, Y and leaves as reserves; each P loses one W, X loses one leaf, each A loses one Y, so E=0 and w=p+y>=7. B contains the X-A edges, so k>=4. If x=1,y=0, the sole profile is u=2,p=7. Remove W and leaves. B=P union X union A is connected, and not a star: X has exactly two neighbors A1,A2 and none in the nonempty P; no center can cover both X-A edges and connect all P. Here w=p=7,E=2 (two A labels), w-E=5; the two-reference-step refinement in section 3 excludes k=3.

### Boundary a=1, delta=1

Only two profiles remain: (u,p,g-s-p)=(4,7,2) and (7,6,4), with x=0. U is connected because its only boundary vertex is A. Each Y has degree >=2 in U; each U vertex has at most three Y-neighbors by (2). The exact checker enumerates **every labelled simple graph** on u vertices with fixed root A=0 (2^6 and 2^21 edge masks, respectively), retains these necessary conditions and rejects any graph with a transversal of Y-neighborhoods smaller than g-s-p by enumerating every smaller subset. No isomorphism pruning or heuristic solver is used. Retained counts and reserve profiles (number of degree-two Y vertices, w-E) are:
- u=4: (1,7):3; (2,7):3; (3,9):3; total 9.
- u=7: (4,7):360; (5,9):360; total 720.

For each retained graph delete all degree-two Y vertices, W and the original leaves. The reference B still contains an A-P edge, and P labels lose exactly one W. With w=p+#deleted Y and E=sum over undeleted U of |number of deleted Y neighbors -1|, the comparison is exact. Every enumerated profile has w-E>=7, so the general reserve bound forces k>=4. This exhausts the last two integer profiles.

## 6. Conclusion and scope

No counterexample can occur with 15<=n<=26, k=2 or 3, and all other cases were excluded analytically in section 1. Agent 2's exact 27-vertex tree is a counterexample, proving the minimum over **all connected simple graphs**. The stability inequality (1), incidence restriction (2), and reference refinement are reusable analytic contributions. The finite checker is a certificate for this order range, not a proof of the conjecture for all graphs with k<=3 or of the all-graph sharp fixed-k envelope. The independent Agent55 analytic result covers all orders when k<=3; this finite certificate confirms the exact minimum by a separate argument. Independent review of the new stability lemma and finite proof, and scoped companion priority, pending. No new original-problem count.
