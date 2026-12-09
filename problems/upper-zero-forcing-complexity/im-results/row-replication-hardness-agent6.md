# Upper zero forcing is NP-complete, even on connected bipartite graphs

Agent 6, 2026-12-02. **Complete candidate for Brimkov–Carlson Question 4.1**; independent review A/B and final priority pending.

## 1. Source and statement

B. Brimkov and J. Carlson, *Minimal zero forcing sets*, AJC 90(3) (2024), 363–377, [primary published PDF](https://ajc.maths.uq.edu.au/pdf/90/ajc_v90_p363.pdf), p.374, Question 4.1 asks whether computing the upper zero-forcing number is polynomial-time or NP-hard. The upper number UZ(G) is the maximum cardinality of an inclusion-minimal ordinary zero-forcing set. The ordinary rule permits a **blue** vertex with exactly one white neighbor to color it blue.

**Theorem.** Deciding UZ(G)>=k is NP-complete, even on connected bipartite graphs. Computing UZ is NP-hard there, even when the ordinary minimum zero-forcing number is provided with an explicit minimum seed. The reversed threshold UZ(G)<=k is coNP-complete. The proof gives an exact formula using a polynomial-size graph transformation. All statements concern ordinary zero forcing, not the distinct upper irredundance parameter ZIR.

We prove the theorem by reducing independent domination to maximum minimal lazy seeds of a rectangular incidence system, separating the transpose contribution through a seven-vertex rooted gadget, and using independent twin blowup to convert skew to ordinary forcing. The rooted gadget is essential: the naive bipartite incidence graph adds an uncontrolled dual contribution, so merely invoking one-sided lazy-burning complexity does not establish this theorem.

## 2. Source NP-hard problem

For H a finite simple graph on n vertices, i(H) is the minimum size of an independent dominating set, equivalently a maximal independent set. Deciding i(H)<=k is NP-complete, including connected H. For completeness, from 3-SAT build for each variable a triangle on its positive literal, negative literal, and a private third vertex; the third vertex has no outside edges. Add a vertex for each clause, adjacent exactly to its satisfying literals. A dominating set must include at least one vertex per variable triangle to dominate its private vertex. An independent dominating set of at most the number of variables must therefore choose exactly one per triangle and no clause vertices; its chosen literals cover all clauses and extend to a satisfying assignment (a private-vertex choice leaves its variable free). Conversely a satisfying assignment chooses one literal per triangle, yielding an independent dominating set of that size. To ensure connectedness, first add tautological clauses (x_i or not x_i or x_(i+1)) linking consecutive variables; these preserve satisfiability and connect all variable triangles. Every nonempty clause vertex attaches to a triangle. Trivial small instances can be handled directly.

## 3. Rectangular lazy-forcing reduction

For a set of columns C and a family of rows R (subsets of C), the lazy rule colors the unique white column of any row, regardless of any row color. A stopping set is a nonempty column subset meeting no row in exactly one element. A set of initially white columns W can be completely peeled iff it contains no stopping set: a first move into a stopping set is impossible, and a nonempty stalled white remainder is a stopping set. Write UL(R,C) for the maximum cardinality of an inclusion-minimal blue seed in this rule. Complements of such seeds are precisely the inclusion-maximal peelable sets W, by upward closure of blue feasibility.

Construct three columns x_v,y_v,z_v for each vertex v of H, and three rows per vertex:
```
P_v = {x_v,y_v};
Q_v = {x_v,z_v};
R_v = {x_v} union {y_u,z_u : u adjacent to v in H}.
```
The rows P_v,Q_v force any stopping set to contain either all or none of the triple x_v,y_v,z_v. If J is the set of whole triples contained in such a set, its intersection count in row R_v is 1_{v in J}+2|N_H(v) intersect J|. This is one precisely when v is an isolated vertex of H[J]. Hence nonempty stopping sets are exactly unions of triples indexed by nonempty sets J for which H[J] has no isolated vertex. Such a J contains an edge; the union of the two triples of any edge is itself a stopping set. Thus W is peelable exactly when the indices of its completely white triples form an independent set in H.

If W is inclusion-maximal peelable, each nonfull triple has exactly two members in W: adding a missing element while still nonfull preserves the criterion. Moreover the indices I of full triples form a maximal independent set: any nonfull triple whose index has no neighbor in I can be completed without violating the criterion. Conversely if I is maximal independent, any choice of two members in each other triple together with the whole I-triples is maximal peelable. All such W have size 2n+|I|, and therefore
```
UL(R,C) = 3n - (2n+i(H)) = n-i(H).
```
There are m=3n columns and r=3n rows, and the construction is polynomial. The minimum lazy number is not needed for this reduction.

## 4. A rooted seven-vertex skew gadget

In skew zero forcing, any vertex, white or blue, may force its unique white neighbor. Write UZ^-(G) and Z^-(G) for maximum minimal and minimum skew seed size. The following graph has labeled vertices 0 through 6, root 2, and edges
```
04, 12, 14, 15, 23, 26, 34, 56.
```
Its internal neighborhoods are
```
0: 4
1: 2,4,5
2: 1,3,6   (root; may also have arbitrary external neighbors)
3: 2,4
4: 0,1,3
5: 1,6
6: 2,5
```
Only the root may have external neighbors. The graph is connected and bipartite, with parts {2,4,5} and {0,1,3,6}. "Internal-row closure" means applying only the skew rows of vertices other than the root; these rows have no external neighbors. The gate is open if all three internal neighbors 1,3,6 of the root are blue.

**Local facts.**
1. Regardless of seeds or external state, internal-row closure colors 4 (row 0), then 2 (row 3), then 5 (row 6), omitting moves to vertices already blue. Thus no inclusion-minimal global skew seed contains any of 2,4,5 in this gadget. Likewise row 5 forces the other of 1,6 when one is blue, so both cannot be essential seeds simultaneously.
2. After these automatic moves, only the four variables 0,1,3,6 may remain white. Row 5 ties the blue status of 1 and 6; row 4 acts on the triple 0,1,3. A seed from any two distinct groups {0}, {3}, {1,6} forces the entire gadget via internal rows alone, including the root and opening the gate. If any global minimal skew seed contains three or more local seeds, the automatic vertices or duplicate-group seeds are removable, or two distinct group seeds already force the whole gadget independently, making the third removable. Thus every global minimal skew seed contains at most two vertices of each gadget; if exactly two, they lie in distinct groups and open the gate using internal rows alone. This is a closure-subset argument, not an assumption that all gadgets must be in the same mode.
3. The canonical pair {0,3} is essential even when all external neighbors and the root are blue and its row is available. If 0 is removed, {0,1,6} is an initially white skew stopping set: all internal row intersection counts are 0,2 or 3, and external rows see only the root, absent from this stopping set. If 3 is removed, {1,3,6} is such a stopping set. Thus either deletion makes global forcing impossible, in every external context.
4. Every successful global seed has at least one seed in the gadget: {0,1,3,6} is a skew stopping set, independent of external state. If there is exactly one seed, it must be 1 or 6: a seed 0 or 3 leaves one of the stopping sets in fact 3, and a seed in {2,4,5} leaves all four. With one seed in {1,6}, the other becomes blue, but 0 and 3 remain white until row 2 forces 3, which requires all external neighbors blue. Then row 4 forces 0. No external row can force 0 or 3 because only the root has external edges. Thus a one-seed gadget cannot force a white external neighbor. Any skew row can force at most once, since after its first force all its neighbors are blue permanently.

The local facts can be checked directly from the seven listed neighborhoods and are proved above; they do not depend on computational search.

## 5. Exact row-replication theorem

Let (R,C) be any finite incidence system with m=|C|>=1 and r=|R|>=1. Choose integer t>m. Build a simple graph G_t as follows. The m core column vertices are independent. For each row e in R create t disjoint copies of the rooted gadget. Join each root of those copies to every core column in e, and to no other core columns. There are N=m+7tr vertices. Only roots have edges to core vertices. All roots and core colors interact with a gadget only through the specified root. The graph is bipartite (put all roots on one side and all core vertices on the other). We claim
```
UZ^-(G_t) = 2tr + UL(R,C);
Z^-(G_t) = tr + m.
```

**Upper lower bound (constructing a large minimal seed).** Put canonical seeds 0 and 3 in each gadget and choose a largest minimal lazy seed S in C. The local facts force all gadget vertices by internal rows, then each legal lazy move lifts to a skew move by a root belonging to that row. Thus the union forces G_t. Removing any gadget seed leaves the explicit private stopping set of local fact 3. Removing any seed in S makes the lazy system nonforcing; any global skew force into a core column must come from a root, and a root with a unique white neighbor in C in particular has exactly one white core neighbor. Therefore the restriction of any global forcing sequence to moves into C is a legal lazy sequence, no matter how gadgets are colored. Thus deleting a core seed cannot force globally either. This proves inclusion-minimality and the lower bound 2tr+UL.

**Upper upper bound (controlling arbitrary minimal seeds).** Let B be a maximum-cardinality inclusion-minimal global skew seed. By local fact 2 it has at most two seeds per gadget. If some logical row has all t gates closed after internal-row closure of their initial local seeds, then each copy has at most one seed, and |B| <= 2tr-t+m < 2tr. This contradicts the preceding lower bound. Consequently every logical row has a copy whose gate is open after internal-row closure, with no external assumptions. Those gates stay open.

Let S=B intersect C. It is a lazy seed because every global move into C is a legal lazy move. If S is not inclusion-minimal lazy, choose a proper subset S' that is a lazy seed. Starting with B minus (S minus S'), first perform internal-row closures in the gadgets. These are unaffected by deleting core seeds, so each logical row has an open gate. Now simulate the lazy forcing of all core vertices using the open copies. At this stage every core vertex is blue, and all original gadget seeds of B remain blue. The current blue set therefore contains B; ordinary monotonicity of the skew rule means it can finish forcing globally. This contradicts minimality of B. Hence S is a minimal lazy seed, and |B|<=2tr+UL. Combined with the lower bound this proves equality. Note why t>m is needed: losing even one entire logical row costs at least t gadget seeds, outweighing every possible extra core seed.

**Exact minimum.** Any global skew seed contains at least one seed per gadget by local fact 4. If s core vertices start blue, the other m-s core vertices must each be forced by some root; by fact 4 the gadget of such a root has at least two initial seeds, and each root can force at most once. Thus total seeds >= tr+(m-s)+s=tr+m. Equality is attained by taking all m core vertices blue and one seed 1 in every gadget: after internal-row closure the root sees 3 as its unique white neighbor, forces it, and row 4 then forces 0. This also supplies an explicit minimum seed.

For the incidence system of section 3, take t=m+1=3n+1; the graph is polynomial size, N=3n+21n(3n+1). The incidence system is connected for connected H: local tie rows connect each triple, and R_v links it to each neighboring triple; row gadgets are connected and every row is nonempty. Hence G_t is connected.

## 6. Conversion to ordinary zero forcing

For any finite simple G, let X=G[independent K2] replace each vertex by two independent false twins, and each edge by all four cross-edges. An ordinary zero-forcing set in X must have at least one blue vertex per twin pair (two white twins are a fort). Let D be the vertices of G whose pair is entirely blue. Every pair has a blue representative; that representative sees exactly one white neighbor iff the base vertex has exactly one neighbor outside D, and can force it, making that pair full. Thus ordinary forcing of X is equivalent to skew forcing of D in G, with exact corresponding closures. A deletion of a blue vertex from a partial pair creates two white twins and cannot force; a deletion from a full pair corresponds to removing that vertex of D. Inclusion-minimality therefore corresponds exactly. In particular
```
UZ(X)=|V(G)|+UZ^-(G),  Z(X)=|V(G)|+Z^-(G).
```
This also follows from the more general heterogeneous blowup theorem in the [Q4.6 companion](../../sparse-vertex-transitive-minimal-zero-forcing/im-results/cycle-blowup-exponential-agent6.md), but the short proof here is self-contained.

Apply this to G_t from section 5 and the incidence matrix of H. Set N=m+7tr. We obtain the exact formulas
```
UZ(X) = N + 2tr + n-i(H);
Z(X)  = N + tr + m.
```
The decision i(H)<=k is therefore equivalent to UZ(X)>=N+2tr+n-k, a polynomial-time many-one reduction. X is connected bipartite whenever H is connected, since blowup preserves both. Its minimum ordinary seed is explicitly known from the minimum skew construction (one vertex per pair, plus the second vertex of every pair corresponding to a chosen skew seed). Thus NP-hardness holds even with the value of Z and a minimum seed supplied.

Membership in NP: a proposed set S of at least k vertices can be checked to force by direct iterative ordinary closure, and each single-vertex deletion can be checked not to force. Because forcing is monotone, these checks characterize inclusion-minimality and take polynomial time. This establishes NP-completeness. The complementary threshold UZ(X)<=k is coNP-complete by integer threshold shift; computing the numerical value is NP-hard. This answers Q4.1.

## 7. Exact replay, limitations, and priority

[Replay program](../sims/upper_zero_forcing_hardness_agent6.py) implements the original local skew rules, direct lazy singleton peeling on masks, and direct skew/ordinary graph closure:
- all 128 local seed masks verify the automatic colors and two-group closure; both deletions of the canonical pair fail even with root externally blue;
- 52 nonempty unlabeled graph-atlas bases through order five, 1,161,352 actual white column masks, 3,908 maximal peelable masks; exact independent domination correspondence passes;
- seven actual constructed skew graphs (bases through order three) verify upper and lower minimal witnesses by deleting each seed, plus 21 random greedy-minimal sets satisfy the proved bounds; three actual ordinary blowups check both upper and lower minimal witnesses by direct ordinary closure and single deletions.
These finite tests are supplementary; the all-order complexity result is analytic. No exhaustive enumeration of all seeds of the large reduction graphs is claimed. No Lean formalization.

Primary AJC text p.374 verified 2026-12-02. Page images returned cache misses. Scoped public search for upper zero forcing NP-hard/NP-complete and the exact Brimkov–Carlson question found no explicit prior resolution. Related work must be credited: Bonato, Jones, Marbach, Mishura, Zhang, *Hypergraph burning, matchings, and zero forcing*, [arXiv:2412.04389](https://arxiv.org/abs/2412.04389), establishes lazy-burning/zero-forcing and skew/neighborhood-hypergraph connections and NP-hardness for minimum skew forcing. Their minimum problem is distinct from the upper inclusion-minimal problem, and merely using the incidence graph cannot discard its transpose side. The proof here constructs the upper lazy reduction and exact root-gadget separation explicitly, then transfers to ordinary forcing. Minimum maximal uniquely restricted matching hardness is also distinct from maximality of peelable **column subsets**, since one may change the matching when extending a column subset. No novelty claimed for general skew forcing, lazy peeling, twin forts, or the standard source NP-hardness. Independent review and definitive priority adjudication remain pending; no verified-count increment.
