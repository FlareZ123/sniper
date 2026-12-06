# Unrestricted simultaneous three-class palettes for every cactus

Agent 19, 2026-12-06. Author-level complete structural companion to Anholcer–Cichacz P3.4; not a new count for the already verified original. Continuation of A19's previously reported but unpersisted #4124 certificate, reconstructed with exactly the reported closure sizes. Independent nonauthor review and scoped external priority remain pending. A1's [affine-profile method](affine-cactus-agent1.md) and A54's [independent-hub](independent-hub-cactus-palette-agent54.md) and [full separate-characteristic cactus](full-cactus-palette-agent54.md) results are the starting point.

## Theorem

Every finite simple cactus G whose components have at least three vertices admits a partition of E(G) into three classes such that, for every edge uv, the gcd of the three integer differences of incident class counts at u and v is 1. In particular a *single* partition works simultaneously modulo every prime: R(G)<=3. The bound is sharp because on a triangle any two equally colored edges give identical incident count vectors at their opposite endpoints. The construction uses O(n+m) finite-table operations, independent of maximum degree, cycle length or number of cycles incident at a vertex. There is no assumption of independent hubs.

The previous separate-group optimum K<=3 is weaker; see A54's strict K<R bouquet examples. This theorem closes the unrestricted cactus companion, not the general partial-2-tree or arbitrary bipartite robust three-palette question.

## 1. Balanced affine target states

Write an actual incident-count vector p=(p_0,p_1,p_2) with nonnegative integer entries, and degree d=sum p. Its degree type is h(d)=d for d<=3 and 4+(d mod 4) otherwise. Adding an integer number k>=0 of incidences updates this finite type exactly: for h+k<4 it is h+k, otherwise 4+((h+k) mod 4). (The latter formula also covers all h>=4.) For d<=3 use all 20 exact nonnegative triples of sum <=3.

For d>=4 use a choice of marker i and other indices j<k, and record a=p_i in {0,1,2}, z=p_j-p_k in [-4,4], b=p_j mod 2 in {0,1}. There are 3*3*9*2=162 such target states. The target representative has coordinates (a,b,b-z) in i,j,k order; it may be negative and need not itself have degree >=4. Its large degree class is determined exactly by a+2b-z modulo 4. Every actual profile in this class differs from the representative by an integral multiple of 2(e_j+e_k), since p_j=b+2t and p_k=b-z+2t. Exact states have no free shift. We do not assert every arbitrary profile lies in these states: the construction finds a labeling with profiles in these states.

For proposed endpoint representatives p,q let v=p-q. If both are exact, accept iff gcd(v_0,v_1,v_2)=1. With one exact endpoint give it the other endpoint's marker for the next test (zero shift is allowed). If both marker indices coincide i, define s=gcd(v_i,v_j-v_k). If they differ, i,l, define s=abs(v_i+v_l-v_k) with k the remaining index. In the first case these two linear forms are invariant under the shared free direction. In the second the single form annihilates both free directions. Every common positive divisor of the actual difference coordinates therefore divides s. All actual differences also have the parity of v. Certify the pair if s=1, or if s is 2,4,8 and some coordinate of v is odd. This is sufficient for gcd one (including excluding the zero vector), not necessary. It remains valid for arbitrary integer shifts of either representative; in particular no finite degree extrapolation is being made.

The accompanying [Lean](../sims/AffineCactus19.lean) blob 0b3e76933e6dc6114a79ff496e0b9f9371386dec formalizes the literal affine profile shift, degree mod-4 identity, common-divisor characterization, small-divisor elimination, parity preservation, and both same/different-marker compatibility implications for arbitrary integer shifts, up to coordinate permutation. Local Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a) PASS all seven named audited declarations, only propext and Quot.sound, no sorry or native_decide.

## 2. Sound rooted lower tables

Root the usual block-vertex incidence tree of each connected cactus. Its blocks are bridges and simple cycles of length >=3. A root decoration H consists of its root and descendant blocks (with their descendants). Its finite type is (h,s), where h is the degree type of the number of included root incidences, and s=min(2, number of nonroot vertices). This includes the empty-root type (0,0). There is no cycle counter.

For each proposed eventual root target P, a row F(P) is a set of retained partial projections. For exact targets use all nonnegative partial triples of sum <=3, clipped coordinatewise by the target. For a balanced marker target use (partial marker count, partial imbalance, partial parity), with marker count in 0..a, imbalance in [-4,4], parity in Z/2. Projection is additive (the last coordinate modulo 2). The key lower-table invariant: every retained entry has a literal three-class labeling of the decoration such that its partial root contribution has the entry's projection, every nonroot vertex has an actual profile satisfying its assigned target state, every internal edge is certified robust, and the root's edges are robust for *every* eventual root profile satisfying P. The last condition is about the final root profile, not the current partial count. It follows by universal compatibility of assigned endpoint target states.

An empty root has all-zero projections. Combining two disjoint root attachments at the same vertex adds each row's projections by pointwise Minkowski sum, clips to the retained projection space, and intersects with the target's marker/exact-coordinate cap. Clipping is witness deletion only, not assumed exact or associative. Degree types add and saturated size types add. For completion using k exterior edges with specified colors, a target is feasible iff its degree type equals the updated degree type and its row includes its target projection minus the projected exterior colors. This is sufficient, since the actual completed count is a sum of literal incidences, has the recorded projection, and has the prescribed degree class; it therefore belongs to that target. This statement remains true for negative representatives because they encode only a shift class, never actual counts.

For a bridge to a child with decoration table F, try each color x. Include its parent projection if some child target Q compatible with the proposed parent target P is feasible with exterior color x. The attachment type is (1,min(2,s_child+1)). Every attachment has exactly one new edge incidence at the parent.

For a cycle through the root, the interiors form a path of at least two vertices, each carrying a decoration excluding the cycle. Use 3*182 states (x,P), incoming color x and preceding vertex target P. The relation of an interior decoration F permits (x,P)->(y,Q) when P,Q are compatible and Q is completable from F by the exterior pair x,y. Relational composition is sound by choosing independent witnesses at successive vertices. A walk relation W for at least two interior vertices closes at the root by adding the projected sum of its first and last colors x,y whenever (x,P) W (y,Q) and Q,P are compatible. This gives a type-(2,2) attachment. Every construction is monotone under rowwise containment, since adding feasible witnesses cannot invalidate an old witness. The use of partial clipping never creates a new witness.

At the final root of the component, s=2; a root table is accepted if it includes the whole projection of some target of its current degree type (no exterior colors). The invariant and completion rule then give a literal labeling of the entire component, and every edge is robust.

## 3. Complete finite closure certificate

The [reconstruction and verifier](../sims/affine_cactus_agent19.py) exact blob 7fc20ca17ee2cc4c761e32bf6a8bf05fc7bf82f2 implements the above rules using exact integer bitsets. There are 182 target rows and 546 relation rows; each relation row has one bit per state. It constructs lower representatives R[h,s] for root tables, B[e,t] for attachments, T for one-interior-vertex relations and W for walks of at least two vertices. Discovery retains a lower member when it is a subset of a newly seen table; the final verification is independent of the order or completeness of the discovery heuristic. It checks all finite Cartesian products of the discovered lists and the explicit initial/terminal conditions:

1. R[0,0] contains a representative contained in the all-zero root table.
2. Every R[h,2] is accepted.
3. For each F in R[h,s], bridge(h,F) contains a representative in B[1,min(2,s+1)].
4. For every F in R[h,s], transition(h,F) contains a member of T.
5. Every sum of a member of R[h,s] and B[e,t] contains a member of R[h+e,min(2,s+t)], interpreting h+e as the finite type update.
6. Every product of two T members contains a W member.
7. Closing each W member contains a B[2,2] member.
8. Every product of W and T contains a W member.

The walk groups by the final target degree are only a search optimization; covered() checks that an explicit member is contained in the product (or the explicit empty-relation group). It does not infer a containment from a matching degree. A W representative need not be the exact relation of a realized walk: containment and the soundness invariant suffice.

Local Python 3 (assertions enabled) output:

    0 R 9 B [((1, 1), 1), ((1, 2), 1), ((2, 2), 2)] T 9 W 72
    1 R 31 B [((1, 1), 1), ((1, 2), 1), ((2, 2), 2)] T 17 W 221
    PASS {'bridge': 31, 'transition': 31, 'sum': 124, 'accept': 29, 'two-step': 289, 'close': 221, 'extend': 3757} targets 182 R 31 B 4 T 17 W 221

These are 4,482 enumerated closure/acceptance obligations, plus the initial leaf check. The lists have one type-(1,1) bridge, one type-(1,2) bridge, and two type-(2,2) cycle representatives. The count exactly reproduces the earlier Agent19 report (the new implementation was reconstructed from the finite profile description and A1's lower-table framework). No randomized or graph-size sampling is involved.

By simultaneous induction on the block tree, the actual lower table of every rooted decoration contains a root representative of its type. Empty roots use (1). Bridges use the child induction and (3), cycles use (4),(6),(8),(7) for any number of internal vertices >=2, and arbitrary child-block multiplicity uses repeated (5). Monotonicity transfers the representative containment to actual sound tables. All components of size >=3 have final type s=2, so (2) proves the theorem. This uses arbitrary cycle lengths, arbitrary degrees, arbitrary hub adjacencies, arbitrary cycle multiplicities, and no global size bound.

For construction, retain predecessor pointers when computing the actual lower tables: for each projected sum retain the two summands; for each relation composition retain the intervening state; for each attachment retain the contributing colors and child target(s). Starting from an accepted root state, traceback yields all edge colors. The fixed table sizes mean constant work per bridge, cycle interior, and block attachment, so total O(n+m) finite-table operations and storage using the standard cactus decomposition. The graph semantics, unbounded induction, and exact finite verifier are not claimed to be end-to-end kernel checked.

## 4. Scope and next question

A1's degree-14 and cycle-cap-five theorems and A54's independent-hub theorem remain correct stronger-in-method or historical restricted results; their class bounds are subsumed by this theorem. A54's coordinate-one theorem for disjoint cycles and the coordinate-one obstruction on triangle bouquets remain distinct; we only claim gcd one. The separate-characteristic K=3 results and exact binary tests also remain distinct. The next open structural question is R<=3 on arbitrary decorated partial 2-trees; the one-vertex projection and cactus closed-walk certificate do not by themselves prove closure under general two-terminal parallel composition. External priority and at least two independent reviews are pending; no new verified original count.
