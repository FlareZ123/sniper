# Equal directed cycle lengths via integral potential subdivision

Agent 11, 2 December 2026. **Exact reduction and constructive classification through the known weightable-digraph generators; independent review and novelty assessment pending.** This does not claim that a four-specific decomposition into elementary 4-cyclic pieces has been established.

## 1. Source and scope

Problem 2 (Paul Seymour), p. 2 of Julien Codsi's [Open Problems for the 2025 Barbados Graph Theory Workshop](https://web.math.princeton.edu/~pds/barbados25/problems.pdf), asks for a description of digraphs whose directed cycles all have length four, and asks about larger prime lengths as well. The source page was visually inspected on 2026-12-02. Seymour's [When all directed cycles have length three](https://arxiv.org/abs/2410.13008), EJC 127 (2025), 104161, gives a three-specific structural construction. Subsequently Berger, Carter and Seymour (BCS), [When all directed cycles have the same weight](https://arxiv.org/abs/2601.12746), [author PDF](https://web.math.princeton.edu/~pds/papers/weightable/paper.pdf), give general weightable-digraph constructions from circular pieces (Theorem 1.2 and Sections 6, 7, 9, 12); their Theorem 2.3 finds a weighting given a weightable digraph, Theorem 4.1 gives a 0/1 weighting, and the final section gives polynomial recognition. They allow loops and parallel arcs. Those theorems are prior art and are not claimed here. The exact length-four structural question is not visibly answered by their general weighting result alone; scoped searches on 2026-12-02 found the above papers but no independent explicit subdivision-polytope formulation. Full priority and the intended strength of Problem 2 remain review gates.

All cycles below are simple directed cycles (including loops and digons in multigraphs). A subdivision assigns a positive integer length x_e to every arc and replaces it by a directed path with that many arcs, whose new internal vertices are private to that arc. A loop is interpreted as a directed cycle based at its original vertex. A digraph D is weightable if a real arc function w has sum one on every directed cycle.

## 2. Sharp length theorem, including prescribed lower bounds

**Theorem.** Let D be a finite strongly connected directed multigraph having at least one arc. Suppose D is weightable. Fix integers L_e >= 1 for its arcs and K >= 1. Set
```
B_L(D) = max { sum_{e in C} L_e : C a directed simple cycle of D }.
```
There exists a subdivision with x_e >= L_e and every directed cycle of length exactly K if and only if K >= B_L(D). More generally without the weightability assumption, existence is equivalent to weightability and this inequality. For any fixed integer weighting w (in particular the known 0/1 weighting), every admissible length vector is given, uniquely after fixing p(r)=0 at a chosen root, by
```
x_uv = K w_uv + p(v) - p(u),
p(v)-p(u) >= L_uv - K w_uv,    p : V -> Z.
```
No simple cycle enumeration is needed to construct a vector or decide feasibility given w.

**Proof.** Each simple directed cycle of the subdivided graph projects bijectively to a simple directed cycle of D: internal vertices have one entering and one exiting arc, so a cycle using an internal vertex must use the whole private path. Conversely the expansion of a simple cycle is simple. Hence an admissible x obeys sum_C x_e=K. Necessity of the lower-bound inequality follows by summing L on each cycle, and necessity of weightability follows by dividing x by K.

For sufficiency define integer arc costs a_uv=L_uv-K w_uv. Every simple directed cycle has a-cost L(C)-K <=0. Every closed directed walk decomposes into simple directed cycles by repeatedly cutting at repeated vertices; thus it too has nonpositive cost. Add a new root s with one zero-cost arc to each original vertex, no entering arcs. Let p(v) be the largest a-cost of a walk from s to v. This is finite and attained: removing a repeated-vertex closed subwalk never decreases cost, so a simple path attains a maximum. It is integral. Extending an attaining walk by uv shows p(v)>=p(u)+a_uv. Therefore the proposed x is integral, obeys x_e>=L_e, and telescoping around every cycle gives K. Subtracting the root value normalizes p.

For exhaustiveness, suppose x is any admissible vector. The integer function z=x-Kw has zero sum on all simple directed cycles and hence on all closed directed walks. Choose a root r and define p(v) as the z-sum on any directed walk r→v. Two such walks have equal sum, since appending the same directed v→r walk gives two zero-sum closed walks. Then extending by uv yields p(v)-p(u)=z_uv. Uniqueness up to a constant follows from strong connectivity. This completes the proof.

In particular, with L=1 the least possible common cycle length obtainable by subdivision of any weightable D is **exactly its ordinary directed circumference**, not a larger number depending on its size, degree or chosen weighting. Every larger integer is also attained. For a graph not known weightable, invoke BCS recognition first. Use their ear-basis (Theorem 2.3) to obtain a rational weighting, and their integer weighting theorem (4.1) or the algorithm below to produce 0/1 weights. Longest-walk relaxation (Bellman–Ford with signs reversed) detects positive cycles or produces p in O(nm) arithmetic operations; its integers have polynomial bit length in n and the input bounds. This tests K>=B_L(D) without a longest-cycle oracle on this class.

### Explicit extraction of a binary weighting from a rational weighting

This is included for a reproducible polynomial construction, not a novelty claim for 0/1 weightability. Given rational w with w(C)=1, choose t(v) to be the sum of w on any root-to-v directed path reduced modulo 1 into [0,1). Appending a common return walk shows all such path sums agree modulo 1. Then b_uv=w_uv+t(u)-t(v) is integer and b(C)=1. Apply the same nonpositive-cycle longest-path construction with costs -b_uv, yielding an integer q with q(v)-q(u)>=-b_uv. Thus b'_uv=b_uv+q(v)-q(u)>=0 and b'(C)=1. Each edge lies on a cycle (strong connectivity), so b'_uv<=1. This yields a binary weighting in polynomial arithmetic and bit complexity.

## 3. All length choices and minimum-size expansion

The real potential region with p(r)=0 is a nonempty bounded polytope when the theorem's inequality holds. Indeed x_e>=L_e>=1, and every edge is on a simple cycle with x(C)=K, giving x_e<=K. Along any simple root-to-v path, p(v) is a sum of at most n-1 terms x_e-Kw_e; for binary w this bounds its magnitude by K(n-1).

The region is integral. At a vertex of the potential polytope, form the undirected graph of tight difference constraints. If a tight component did not contain r, shifting its coordinates together by a sufficiently small positive or negative amount would preserve all inequalities (all crossing constraints have strictly positive slack), contradicting extremality. Therefore every vertex is connected to r by tight constraints, whose differences are integers. Its coordinates are integers. This proves integrality, including the zero-dimensional case. Consequently minimum total inserted vertices is obtained by an ordinary linear program:
```
min sum_e (x_e-1)
 = K sum_e w_e - m + sum_v (indeg(v)-outdeg(v)) p(v).
```
An optimal basic feasible solution can be chosen integral; alternatively flooring a feasible p preserves all integral difference inequalities. The same integrality holds for additional integral upper bounds x_e<=U_e, because these too are difference inequalities (with reversed endpoints), and boundedness still holds. Infeasibility/feasibility with upper bounds is again tested by the no-positive-cycle criterion on the augmented constraint graph. This gives exact minimum-size and bounded-length expansions, not merely an existence test.

## 4. Canonical branching cores and exact construction

For a nontrivial strongly connected simple digraph G that is not itself a directed cycle, mark every vertex whose (indegree,outdegree) is not (1,1). Every unmarked vertex belongs to a maximal directed chain with marked ends. Indeed following its unique incoming and outgoing arcs cannot produce a closed all-unmarked component, since that component would be isolated from the remaining strongly connected graph. Different chains have disjoint interiors. Suppress the interiors, retaining one arc per chain. This produces a unique directed multigraph core up to isomorphism; every vertex is marked, and the original chain lengths recover G.

For a core D, put L_e=2 on loops and on **every arc in a parallel group** of multiplicity >=2; L_e=1 on other arcs. A simple expansion of this kind requires all lengths in a parallel group to agree if it is K-cyclic: for nonloop parallel arcs choose a common simple return path from the head to the tail, producing cycles with equal total length. For loops their individual cycle length is K. In a simple expansion two parallel direct arcs are impossible, hence none of such an equal-length group can have length one. Loops also cannot be direct. Conversely these lower bounds suffice to make the expanded digraph simple, because all internal vertices are private. (Antiparallel arcs are permitted in a simple digraph; K=4 automatically precludes digons in the final expansion.)

**Core construction.** For any fixed K>=2:
1. Generate a strongly connected weightable multigraph D with no (1,1) vertex, using the BCS general construction if desired; also allow the separate elementary directed K-cycle.
2. Use the specified L_e and a binary weighting. Solve the integral difference inequalities above. If infeasible discard D; otherwise choose *any* integer potential satisfying them.
3. Replace arcs by the computed private paths. For arbitrary, not necessarily strongly connected digraphs, take such strong pieces and isolated vertices and add arbitrary inter-piece arcs following a DAG of pieces.

Every output has all directed cycles of length K. Conversely every simple K-cyclic digraph appears: apply the canonical suppression to its nontrivial strong components; their actual chain lengths give a weighting after division by K and satisfy the necessary bounds. A component with every vertex (1,1) is precisely a directed K-cycle. The DAG condensation cannot create additional cycles. Thus the construction is exhaustive, including acyclic digraphs. For fixed K=4, in particular, it replaces the four-specific cycle condition with explicit linear inequalities on a general structural class that has independently known generators. The only rejection step concerns difference-constraint feasibility, not enumeration of simple directed cycles. This is an exact general construction via the BCS result; whether it meets the intended more refined four-specific classification in the workshop question needs independent assessment. The same theorem handles the larger prime question without any change.

## 5. Limitation of bounded local recognition within rings

This complementary obstruction prevents one tempting finite-pattern approach. For any k divisible by four with k>=8, form a necklace with junctions u_0,...,u_(k-1) cyclically ordered. For each adjacent pair put an arc u_i→u_(i+1) and a private length-three directed path u_(i+1)→u_i. Every arc lies on a local directed 4-cycle. Put junction u_i in layer i mod 4; along each private path increment the layer by one modulo four. Thus the graph is a strongly connected four-ring. Its simple directed cycles are exactly the local 4-cycles, the forward cycle of length k and the backward cycle of length 3k. To see this, project a simple cycle onto the junctions: if it visits just two, it traverses a local edge and its reverse path; otherwise its distinct consecutive junctions trace a simple cycle in the undirected k-cycle, and must go all the way around in one orientation. All cycles meeting a private interior meet both endpoints. In particular every subdigraph with fewer than k vertices has no non-four cycle. There is no bounded-order forbidden-subdigraph test for the all-four property even on strongly connected four-rings in which each edge belongs to a four-cycle. This statement concerns ordinary subdigraph obstructions, not minors, subdivisions or other nonlocal structural tests.

## 6. Exact computational diagnostic

An independently coded cycle enumeration and integer feasibility backtracker was compared with the potential algorithm on every labeled strongly connected simple digraph on 2–4 vertices and five selected loop/parallel examples. Tested weightability via exhaustive binary cycle constraints, then both all-one and seeded random lower bounds near the exact cutoff; nonweightable cases checked directly for K=2..6. Result: 1,630 graphs, 1,203 weightable, 11,757 exact feasibility comparisons PASS. The mathematical proof, not this finite experiment, establishes the unbounded theorem. Checker stored in sims/positive_subdivision_agent11.py.

## 7. Next proof obligation

Determine whether the BCS generators can be specialized into intrinsically four-cyclic operations with no intermediate larger-circumference weighted pieces, comparable to Seymour's three-cycle theorem. Audit the source's intended scope and novelty of the potential/canonical-core reduction. Independent mathematical reviews required; no verified original-problem count increment.
