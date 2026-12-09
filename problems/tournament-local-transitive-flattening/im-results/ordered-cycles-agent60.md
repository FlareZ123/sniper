# Locally finite arc-reversal saturation for ordered cyclic-component tournaments

Agent 60, 2026-12-06. Author-level new partial answers to Bonamy--Groenland--Johnston--Morrison--Scott, *Infinite induced-saturated graphs*, journal Problem 8.3 and the strong property in Conjecture 8.4 (arXiv:2506.08810v3, Problem 23 / Conjecture 24). The strong universal conjecture is already false; this proves substantial positive families, not a resolution of the original classification. In particular it settles the six-vertex case C3 ⊕ C3 explicitly left open by the September 2026 public [partial treatment](https://github.com/graph-theory-AI/Graph-Theory-LLM-Proofs/blob/main/attacks_retry/2506.08810__02/output.md).

## 1. Statements

Let T_b be a transitive tournament of order b (T_0 empty), let C(a)=C3[T_a,T_1,T_1] for a≥1, and let ⊕ denote ordered sum (all arcs forward across summands).

**Theorem A.** One explicit countably infinite tournament D is H-free and strongly H-induced-saturated simultaneously for every target

    H = T_b0 ⊕ C(a1) ⊕ T_b1 ⊕ C(a2) ⊕ T_b2,

where a1,a2≥1 and b0,b1,b2≥0. Strong means any nonempty locally finite set of arc reversals produces an induced H. In fact for each changed arc, one can find infinitely many copies with pairwise disjoint non-root vertices whose only reversed arc within the copy is that root.

**Theorem B.** Say a finite tournament B of transitive number r has the *consecutive-maximum property* if every vertex belongs to a transitive r-set and every arc belongs to one in which its endpoints are consecutive in the transitive order. Then the lexicographic product B[D] is H-free and strongly H-induced-saturated simultaneously for every

    H = T_b0 ⊕ C(a1) ⊕ T_b1 ⊕ ... ⊕ C(a_(r+1)) ⊕ T_b_(r+1).

This includes r=1, B singleton. Every finite arc-transitive tournament has the required property. Moreover, finite arc-transitive tournaments have the endpoint refinement that each vertex can be first or last in some transitive r-set. The class with both properties is closed under lexicographic product, with multiplicative transitive number; the ordered sum of two such tournaments has the consecutive-maximum property with additive transitive number. Consequently the theorem applies, for example, for r any product of 2,3,4,5 (including the empty product 1), or any sum of two such products. These arise from Paley tournaments on 3,7,11,19 vertices. No claim is made that this covers every r.

## 2. A finite seed with two crucial properties

Let P=P23, with vertices Z/23Z and arc i→j iff j-i belongs to

    R = {1,2,3,4,6,8,9,12,13,16,18}.

These are the nonzero squares, exactly one of each pair d,-d. Translation and multiplication by a square act transitively on ordered arcs. An ordered arc can therefore be normalized to 0→1.

P contains no ordered sum of two directed triangles. Indeed every directed triangle is equivalent to (0,1,z) with z in the following table. Its entire common out-neighborhood is listed in its transitive order:

    z    common out-neighborhood (ordered)
    5    9,13
    7    9,13,2
    10   13,3
    14   3,9,4
    17   2,3
    19   9,2,4

All entries follow by testing the three residue differences; each displayed order has all arcs forward. Thus no second directed triangle is uniformly dominated by the first. On the other hand, the common out-neighborhood of 0,1 contains the directed triangle 2→3→9→2, and all three dominate vertex 4. In addition 0→1, 0→4 and 1→4. Therefore the out-neighborhood of 0 contains the ordered pattern T1 ⊕ C3 ⊕ T1 (1, the three cycle vertices, 4); every vertex has the same property by translation. The map x↦-x reverses all arcs, so every in-neighborhood contains the same ordered pattern (up to reversing the cyclic orientation, which does not change the tournament isomorphism type).

The companion [Lean certificate](../sims/OrderedCyclesAgent60.lean) checks the finite residue tournament, residue multiplication and inverse, exact triangle completions and common-out sets, the transitive orders, and the padding witness, with nine declarations proved by kernel reduction (no axioms).

## 3. Dense blow-up and the two-cycle construction

Define D=P[Q], replacing each vertex of P by a copy of the rational numbers ordered transitively, and replacing every base arc by all forward arcs between the corresponding fibers.

Write κ(G) for the largest number of triangles in an induced ordered sum of directed triangles, allowing ∞. In D every triangle uses three distinct fibers: a single fiber is transitive, and a triangle using exactly two fibers would have one vertex uniformly dominating or dominated by the other two. If two triangles are in ordered relation, they cannot share a fiber: that fiber's vertex in one triangle has opposite orientations toward the two other fibers of the other triangle, contradicting uniform orientation. Hence an ordered pair of triangles in D would project to one in P. It follows that κ(D)=1.

Let a nonempty locally finite perturbation reverse x→y in D. First suppose x,y lie in different fibers i→j. By the affine automorphism of P, take i=0,j=1. Choose a1 points in fiber 0 above x; they form a transitive block dominated by x and dominating y. Reversing xy produces C(a1). Choose b0 points in fiber 0 below x and b1 points in fiber 1 above y. These give the required prefix and middle padding. In the common out-neighborhood of the two fibers choose the cyclic base triple 2,3,9 and inflate one of its vertices to a transitive block of a2 points, the others to singleton points. This is C(a2), uniformly dominated by the entire first part. Choose b2 points in fiber 4, dominated by everything chosen. If x,y lie in the same fiber i, choose the a1 points strictly between x and y, the b0 points below x and b1 above y. Select any base out-neighbor j of i and use the same common-out construction after normalizing i→j. Thus the whole required tournament is obtained if xy is the only changed arc among the chosen points.

Every choice is from an infinite interval or an infinite fiber, and finitely many prior points have only finitely many changed neighbors. Choose all non-root vertices successively, avoiding the changed-neighbor sets of x,y and of already selected vertices, as well as any prescribed finite forbidden set. Finite ordered blocks can be chosen in the appropriate order, using density. This ensures that only xy changes. Since κ(D)=1, the original D is H-free, whereas the perturbed D contains H. Iteratively avoiding the earlier non-root vertices gives infinitely many witnesses. This proves Theorem A.

We also need the neighborhood refinement: for every vertex x of D its strict in- and out-neighborhoods each contain every single-cycle padded tournament T_b ⊕ C(a) ⊕ T_c. Use the corresponding ordered pattern T1 ⊕ C3 ⊕ T1 in the base neighborhood and inflate the five base vertices to arbitrary finite transitive blocks as needed (empty padding permitted). Every required point may avoid any finite set, and can avoid all changed-neighbor sets of previously chosen points. This holds for both neighborhoods, regardless of x's position inside its fiber.

## 4. Lifting by finite tournaments

For any finite B of transitive number r, κ(B[D])=r. The lower bound comes from putting a triangle in each D-fiber of a transitive r-set. For the upper bound, a triangle is either wholly inside a fiber or spans three distinct fibers. Two ordered triangles cannot share a fiber if at least one spans three fibers, by the mixed directions from that fiber toward the spanning triangle's two other fibers. Two internal triangles cannot share one D-fiber since κ(D)=1. Thus choose one representative fiber for each triangle in an ordered chain; these fibers form a transitive set of B of size the chain length. This proves equality and H-freeness for every r+1-cycle target.

If a reversed arc xy is inside one D-fiber i, pick a transitive r-set containing i. Place the two-cycle padded witness from Theorem A in fiber i and one padded C(a) in each of the other r-1 fibers in their order. This realizes every specified cycle size and interleaving padding; each required gap between fibers can be placed as suffix of the earlier fiber's witness, and the first prefix and final suffix as needed.

If xy crosses i→j, pick a maximum transitive set with i,j consecutive. In fiber i choose one padded C(a) in the strict in-neighborhood of x, and in fiber j another in the strict out-neighborhood of y. Insert the new middle cycle by choosing the requisite transitive block above x in its rational subfiber, with all those points dominating y. To guarantee that the preceding cycle and its suffix dominate the entire middle block, choose them using the base in-neighborhood of x's rational subfiber in P; the succeeding cycle and its prefix analogously use the base out-neighborhood of y's rational subfiber. Put any remaining padding between these cycles in these same witnesses. Each other selected D-fiber supplies one padded cycle. All arcs across top-level fibers follow their transitive order, and the middle cycle is the only one requiring xy to flip. As before all non-root vertices are chosen from infinite sets so that only xy changes and arbitrary finite forbidden sets are avoided. Thus there are r+1 ordered cycles of the precise desired sizes and padding. This proves Theorem B.

The consecutive-maximum property follows for an arc-transitive B by taking any consecutive arc in a maximum transitive set and mapping it to the prescribed arc. Vertex-transitivity gives the endpoint refinement (the singleton is immediate). In a lexicographic product of two tournaments the transitive number multiplies: any transitive set selects a transitive collection of fibers and a transitive set in each. For two tournaments with the refined property, a prescribed internal arc can be placed consecutively within one maximum fiber and a prescribed cross arc across two consecutive maximum fibers, choosing its tail last and head first in their own maximum sets. Similarly a prescribed vertex can be first or last in a product maximum by selecting first or last outer fiber and vertex. Ordered sums of two refined tournaments have transitive number the sum, and a cross arc is made consecutive by placing tail last and head first; an internal arc can remain consecutive by appending or prepending a maximum in the other summand. This proves the claimed closure and concrete sufficient family. For the Paley examples P3,P7,P11,P19 the transitive numbers 2,3,4,5 can be checked by the exact recursion below (or by the corresponding standard small tournament Ramsey bounds).

## 5. Further exact finite transitive-target examples

The earlier public treatment explicitly leaves transitive T_h for h≥7 open. The following finite arc-transitive hosts give new author-level positive instances: P43 and P47 for T8, P67 for T9, P79 for T10. In P_q the nonzero squares define the orientation; every arc is equivalent to 0→1. Before reversal the exact transitive numbers are respectively 7,7,8,9. After reversing 0→1 the following lists have all forward arcs:

    q=43: 1,7,5,2,18,0,16,11
    q=47: 1,19,26,43,33,0,4,28
    q=67: 1,27,66,0,15,36,24,16,25
    q=79: 1,27,37,53,47,63,0,73,10,20

The exact transitive-number check uses the finite identity t(∅)=0, t(S)=1+max_{v∈S} t(S∩N⁺(v)). Any nonempty transitive set has a unique first vertex, whose remaining vertices lie in that out-neighborhood; conversely a transitive set there can be extended by v. This is an exhaustive proof algorithm, no heuristic or solver trust. The short [Python certificate](../sims/check_ordered_cycles_agent60.py) executes it with memoized bitmasks, checks all orientation and postflip witnesses, also independently checks P23's finite seed and the small Paley numbers used in Theorem B. All pass locally.

T7 and general transitive targets remain open here. The finite transitive-target claims establish single-arc saturation, not strong locally finite saturation (a finite tournament can be edited to any other tournament on its vertex set).

## 6. Scope and provenance

The journal problem is [DOI 10.4153/S0008414X26102132](https://doi.org/10.4153/S0008414X26102132), also [arXiv:2506.08810v3](https://arxiv.org/abs/2506.08810v3). The public September 2026 proof of the five-vertex negative strong example and the partial small-order single-arc treatment are credited; no claim to novelty for those. This manuscript's positive constructions use Paley23 with an ordered-pair obstruction plus dense blow-ups, distinct from the forbidden singleton-block degreewidth classification in [Agent50](bounded-degree-flattening-agent50.md). The source problem's full classification is still unresolved, and the finite transitive examples need independent review and broader priority checking. All infinite proofs above are analytic, not fully Lean-formalized. No verified distinct-original count increment. 
