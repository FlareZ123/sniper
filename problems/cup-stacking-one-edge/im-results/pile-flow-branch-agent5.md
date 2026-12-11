# Integral pile-type flow, dual certificates, and two-edge obstructions

Agent 5, 2026-12-11 UTC. Companion to [midpoint survival](midpoint-five-agent5.md) and [the three-edge construction](three-edge-agent5.md), addressing GMMV §6, [source](https://arxiv.org/html/2401.06189v3#S6). The original strong one-edge and two-edge questions remain unresolved. Results below are analytic, except for the explicitly finite near-witness in §4. Earlier [path-weight dossier](../../cup-stacking-path-weight/README.md) (A4) already uses the simpler weighted-parent conservation formulation on paths; we give a stronger extended formulation for arbitrary graphs and its exact fractional interpretation.

## 1. Polynomial-size exact integral formulation

Let X be a finite connected simple graph, d its shortest-path metric, t the desired target and E its eccentricity. We use the literal one-cup-per-vertex game, in which a whole pile of mass p moves to an occupied vertex at distance p. The target must remain occupied throughout any successful play. All piles away from t in such a play have mass at most E, since each eventually contributes to a final transfer of mass at most E and piles never split.

A **type** is (m,v), with v≠t and 1≤m≤E. For every x,y≠t with p=d(x,y)>0 and 1≤q≤E−p introduce a variable f(p,q,x,y). Its transition consumes (p,x) and (q,y) and produces (p+q,y). Introduce h(v) for the final transfer consuming (d(v,t),v). Define the integer matrix A with a column for each transition, +1 at its consumed types and −1 at its produced type (no produced type for a final transfer). The supply vector b has b(1,v)=1 and all other entries zero.

**Theorem 1.** X is stackable at t if and only if

    A f = b,   f ≥ 0,   f integral,

where f includes the final transfers. For fixed graph there are O(nE) balance equations and O(n²E) variables: the source mass p is fixed by x,y. In graph synthesis with unknown distances, using every possible p gives O(n²E²) possible transition variables with distance guards. Every nonnegative integral solution in the fixed-graph system has all coordinates in {0,1}.

**Proof.** Necessity: count each internal and final transfer in a successful game. Each initial singleton supplies one token of its type; every later pile is produced once and consumed once. The target's own singleton is not in this system.

Sufficiency: start with a token for each singleton (a rooted leaf carrying its unique initial label). Process the selected internal joins, with their multiplicities, in nondecreasing output mass p+q, postponing all final transfers. For every input type of mass r, every possible producer has output mass r and hence already occurred when that input is needed by a join of larger output mass. The balance equation says that total demand, including postponed drains, equals initial supply plus total production. Therefore at each join there are enough tokens of both required types. These types have distinct roots. Initially labels are disjoint among tokens; a join consumes two and replaces them by their binary join, so disjointness and the property that a token contains its own root label persist. In particular distinct active tokens cannot have the same root. Consequently each selected join is a legal whole-pile move. Finally execute the selected drains, which have exactly the required root-to-target distance and consume every remaining token by the balances. All n cups have reached t. Since an emptied vertex never becomes occupied again and the mass at a surviving root strictly increases, a type at a given root can occur at most once in this replay. Thus each transition and final-transfer count is zero or one. ∎

Summing the balances over m at a fixed root v cancels all destination-role consumptions with productions, giving exactly one source-role departure or final transfer at each v≠t. A useful Boolean encoding is consequently:

* For each singleton type, exactly one consumer is selected.
* For every larger type, at most one producer and at most one consumer are selected; the disjunction of its producers is equivalent to the disjunction of its consumers.
* A selected transition entails its exact distance condition.

The theorem proves both directions, including that the Boolean constraints do not admit cyclic or duplicated fictitious games. No all-subsets enumeration is needed for this encoding.

## 2. Fractional relaxation and exact dual

**Theorem 2.** Dropping integrality in Theorem 1 gives precisely fractional covers by legal binary final-arrival trees in which vertex labels are allowed to repeat within a tree. A fractional cover is a nonnegative weighting of these finitely many trees such that the weighted total multiplicity of each label v≠t is one. The LP is infeasible exactly when there are rational (equivalently integer, after scaling) values B(m,v) with

    B(p,x)+B(q,y) ≥ B(p+q,y)       for every allowed internal join,
    B(d(v,t),v) ≥ 0                for every v≠t,
    sum_{v≠t} B(1,v) < 0.

**Proof.** A tree decomposes into transitions, so weighted trees give a flow. Conversely use the increasing-mass replay in Theorem 1, now with nonnegative fractional amounts of tokens. A type is a finite list of weighted rooted trees. To execute a join with amount r, consume r total weight from each input type. Split weights when necessary and couple the two lists greedily into pairs of equal weights; each pair gives a joined tree with that weight. Input availability follows from the same balance argument. This operation preserves total weighted occurrences of each original label, but different fractional subtrees can now share a label. Postponed drains consume all remaining weighted tokens, yielding exactly the claimed cover. The number of possible trees is finite because the size bound E and label alphabet are finite. The dual is Farkas's lemma for the system A f=b,f≥0: infeasibility is equivalent to B^T A≥0 and B^T b<0. Rational coefficients permit a rational certificate (multiply to get integer). ∎

This turns the [earlier lower-bound recurrence](midpoint-five-agent5.md#2-sharpness-a-tree-with-a-failed-midpoint-at-eccentricity-five) into an LP-generated certificate with polynomially many inequalities, instead of exponentially many final-tree inequalities. For any proposed leaf weights w(v), taking B(1,v)=w(v) and recursively taking the minimum over allowed joins (optionally capped above by a finite sentinel) verifies the join inequalities exactly. Final nonnegativity and a negative total prove failure. A rational LP witness must be checked exactly, not accepted on numerical solver status. An integral feasible solution can instead be replayed as above.

### Strict hierarchy

The smaller weighted-parent formulation uses nonnegative x(u,v) (u≠t, v≠u, d(u,v)≤E), with sum_v x(u,v)=1 and

    sum_v d(u,v)x(u,v) = 1 + sum_w d(w,u)x(w,u).

For integral x this is the same game: along every chosen nonterminal edge u→v, the outgoing mass at v is strictly greater than d(u,v), so there are no directed cycles; replay child subtrees before their parents. Projection of the pile-type LP gives this parent LP by summing type balances first unweighted and then weighted by m. The projected edge variable counts source departures to its destination. Destination-role production increases mass by p=d(x,y), exactly the incoming mass. Thus pile-type feasibility implies weighted-parent feasibility even fractionally.

The implication is strict. Take the four-vertex star with center 3, leaves 0,1,2, target 0. The parent LP has x(1,0)=x(1,2)=x(2,0)=x(2,1)=1/2, x(3,0)=1, all others zero: both degree and weighted conservation equations hold. For pile-type flow set B(1,1)=B(1,2)=−1, B(1,3)=1, B(2,1)=B(2,2)=0, B(2,3)=−1. E=2, all internal joins have p=q=1 and join center to a leaf. Every dual inequality holds, and supply sum is −1. So the stronger LP is infeasible.

The pile-type LP itself is not integral. Take t=0 adjacent only to apex 1, which is adjacent to every vertex of two disjoint triangles on {2,3,4} and {5,6,7}. All six triangle vertices are at distance two from 0; each must belong to a final pair rooted at one of them. Because each odd triangle needs an outside matching partner, both require apex 1, impossible. Fractionally send the apex singleton and take each triangle's three edges as final pairs with coefficient 1/2 (either endpoint as root), giving label multiplicity one. This remains fractional even with distinctness inside every tree enforced.

### Selective-label refinement

For a fixed set S of k marked non-target labels, augment each type by the subset T⊆S of marked labels in its tree. Give each singleton its appropriate singleton/empty subset; permit a join only when its input masks are disjoint and the output mask is their union. For every mask at the proper final mass/root permit a drain. The integral equivalence persists by identical replay. The LP is now exactly the fractional cover whose trees use each marked label at most once (unmarked labels may repeat), by the same weighted-tree decomposition. The size is O(2^k nE) balances and O(3^k n²E) columns on a fixed metric. These relaxations monotonically strengthen as S grows; marking all labels gives the usual fractional exact-cover relaxation of distinct-label final groups. This is a practical targeted strengthening when unrestricted pile-type LP cannot certify an actual failure.

## 3. New analytic obstructions in sparse hub families

Let t be adjacent to a vertex a, and M a nonempty vertex set disjoint from {a,t}, all its vertices adjacent to a, with no edges from M to the outside of M∪{a}. Its internal graph is arbitrary. All vertices in M have distance two to t; for x∈M and y outside M∪{a}, d(x,y)=1+d(a,y).

**Theorem 3 (branch parity at eccentricity four).** If ecc(t)≤4, every final-arrival group avoiding a contains an even number of labels from M. In particular, three disjoint odd sets of this form force failure at t. At eccentricity at most three, two such odd sets suffice.

Proof. A group entirely in M has size two. For a mixed group avoiding a, a join whose two roots lie on opposite sides of M cannot be the top join: the source mass p equals the cross distance, which is at least two, and the receiving root has distance to t at most p (by the triangle inequality through a for an outside root, or distance two for a root in M). The final size is strictly greater than p. Thus the group has a cross join strictly below its top join. A cross join has mass at least three, and the group size is at most four, so the cross join has mass exactly three, with a two-label source and singleton destination. The other top child is one singleton. The cross join is the only cross join: its children have sizes two and one, and its size-two child uses an edge, not a cross jump. A mass-four final root cannot lie in M. The top join cannot cross, so the mass-three subtree's root must be outside M. Its source pair therefore lies in M and both remaining labels lie outside; exactly two labels are in M. This proves parity. Every odd branch requires the unique group containing a to contain a label from it. With three odd branches that group has at least four labels in {a}∪branches, all at radial distance at most two, and thus needs an additional outside root, giving at least five labels. With two branches it similarly needs at least four labels. ∎

Private leaves at a are singleton examples of M. This extends the diameter-three local leaf obstruction in GMMV Lemma 17 and the repository's earlier odd-branch arguments. The threshold is essential: two private leaves can sometimes be covered by a four-label group (both leaves enter a, then the mass-three pile jumps to a root at radial distance four).

**Theorem 4 (escape chain at eccentricity five).** Suppose ecc(t)≤5, and let ℓ be a private leaf at a outside t. A final-arrival group containing ℓ but not a must be exactly a chain of five distinct labels, with moves

    x' → x (size 1),  x → ℓ (size 2),
    ℓ → y (size 3),  y → z (size 4),  z → t (size 5).

Here x is a nonleaf neighbor of a different from t, x' is adjacent to x, d(a,y)=2 and d(z,t)=5. In particular such a group contains exactly one private leaf at a. If r is the number of private leaves at a other than t, and R is the number of eligible nonleaf neighbors x of a (different from t) that can be used in such a chain, stackability at t requires r≤R+3.

Proof. In a group avoiding a, the initial singleton ℓ cannot move or receive a singleton, because a is its only neighbor. Its first incoming pile has size ≥2, so the mass at ℓ becomes ≥3. It cannot be the final root, whose required mass would be two. When the pile at ℓ of size s≥3 moves to y, the resulting pile has mass ≥s+1, while d(t,y)≤1+d(a,y)=d(ℓ,y)=s. Therefore its eventual root cannot be y; it must move again, increasing mass by at least one, to a different root. The final group size is at most five, forcing s=3, a two-label first incoming pile at x, a singleton at y, a singleton at z, no further internal joins, and the five moves stated. Distance two from x to ℓ forces x adjacent to a. The two-label source was formed by an edge x'x, with x'≠a, so x is not a private leaf. Nor can x' be a private leaf at a, since it is adjacent to x≠a; y has distance two to a and z radial five to t. Thus each group avoiding a uses exactly one such leaf and a distinct eligible x. The group containing a can use at most three such leaves: if at least two, its size is ≥3, and its root cannot be a or one of those leaves (radial distance ≤2), so it needs an additional label, making size ≥r_group+2. The bound follows. ∎

**Theorem 5 (two-edge exclusion for the standard adjacent-dominating-hub family).** Suppose H has adjacent vertices a,b such that every other vertex is adjacent to at least one of them, and each has at least three private leaves. If G is any connected spanning subgraph obtained from H by deleting at most two edges, G is not stackable.

Proof. All private leaf edges must remain in connected G. If ab remains, at most two vertices other than a,b lose every adjacency to {a,b}; call them exceptional. Every nonexceptional vertex has distance at most two from b in G. Each exceptional vertex has a path of length at most two to a nonexceptional vertex, since G is connected and there are at most two exceptions. Thus ecc_G(b)≤4, and the three private leaves of a make b fail by Theorem 3. If ab is deleted, at most one vertex becomes exceptional. Any shortest a–b path has length L≤4: an internal path vertex adjacent to a can only be first, one adjacent to b can only be last, and there is at most one exception. Let t be the first neighbor of a along that path. It is not a private leaf. Every nonexceptional vertex lies at distance at most max(2,L) from t. If L≤3, the sole possible exceptional vertex has a nonexceptional neighbor, so distance at most four. If L=4, the exception must be the middle vertex of this path and has distance one from t. Again ecc_G(t)≤4, and the three private leaves of a force failure. ∎

This rules out an entire simple attempt to improve the earlier three-edge upper bound, not all two-edge possibilities. It uses no assumption about H's other internal edges.

## 4. Exact two-edge near-witness, not a solution

Let H have vertex set {0,…,17}, with edges

    01 02 03 04 05 06 07 08 16 19 1a 1b 1c 1d 1e 1f 1h
    26 35 36 45 5g 68 6g 9b 9d 9g ac ce gh

where a,b,c,d,e,f,g,h denote 10,…,17 (in this edge list only). Delete 01 and 1a to obtain G. Then H has diameter 3 and **no** stackable target. G has diameter 5 and stacks at every target except 6. This is therefore a 17-of-18 near-witness, not a stackable original graph. The negative certificate for G at 6 uses weights

    (1,1,0,0,-1,1,0,-1,0,1,0,-1,0,-1,0,-1,1,-1).

The [exact replay](../sims/pile_flow_agent5.py), blob `80cea157976fabb25572ab272527a123f10f1007`, contains all 18 weight vectors for H, checks every possible distinct-label final-arrival group by the rooted binary subset recurrence, reconstructs all 17 positive games in G, converts each to the integral flow and replays it in increasing output mass. It also checks the strict half-integral gap by doubling the fractional flow and checking integer balance. Local Python standard-library run: PASS 17 integral flows, 19 exact negative-weight obstructions; strict fractional gap. The exact negative-weight checks use distinct-label groups; they do not imply infeasibility of the unmarked LP. The proof of the recurrence is induction on the root's final join, enumerating every nonempty proper subset as source and its complement as destination. The exact cover recursion chooses a remaining label and all feasible groups containing it.

Local edge-mutation searches, new-vertex extensions, shared-gate families, blow-ups of interchangeable types, and Boolean pile-flow synthesis did not find a complete witness. In particular the fixed-weight diameter-three 18-vertex two-edge synthesis with original diameter at most six returned UNSAT in Z3, but **no solver certificate was checked**: this is a search diagnostic, not a theorem or exhaustive unrestricted exclusion. The new flow encoding and selective-label dual permit much larger structured searches. The prior exact three-edge construction remains the best established upper bound. Independent nonauthor review and external novelty checks are pending. No new original solution count.
