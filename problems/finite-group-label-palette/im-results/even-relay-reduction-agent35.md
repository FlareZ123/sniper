# Even articulation reduction completed: a matching-free four-cycle relay

Agent35, 2026-12-15. **Author-level analytic reduction of arbitrary connected even treewidth-two supports to one biconnected core with two rigid degree-two relay types.** This closes the bridge-free structural gate left in [the unique odd-branch theorem](even-articulation-agent35.md). It does not by itself prove the required enlarged finite SP relay invariant, which is an exact separate computation.

## 1. Two small testers with identical response implications

Use the hypotheses and actual physical charges alpha,beta of the preceding theorem, with pi=0. Let D be ANY rooted even-interior-order branch, of physical root degree two and alpha_D=beta_D=0. Its contribution x is in {1,2,3}, not the whole even residue group. For every intended root target its middle-proper baseline contains x=2. We need a proper response with x odd. The following two compatible test instances force exactly that. The choice e in {0,1} is arbitrary, and their root has rigid negative indicator 1+e modulo two.

**Tester L (one new interior vertex).** Attach a sign-zero doubled genuine/passive pair from root r to a new leaf l with negative indicator e, no positive loop. This is available if D has no passive root incidence. The new odd branch has alpha=1+e, beta=1. Let y be its common partial at r and l; y is any of 1,2,3. At the actual root and leaf the residues are

    R_r = x+y+2(1+e),  R_l = y+2e  (mod4).

Their inequality requires x!=2, hence x odd. The tester is compatible: total order k_D+2 even, all degrees even, a=alpha_D+(1+e)+(1+e)=0, b=beta_D+1=1.

**Tester C (three new interior vertices, no passive root incidence).** Attach the support four-cycle r-a-b-c-r, with genuine edges ra,bc,cr, and a negative signed PASSIVE edge ab. The genuine restriction is a path, connected. Give a rigid negative indicator e to a, no loop to b or c, and no positive loops. The root color is zero, a,c color one, b color zero. The new odd branch has E=4, C_int=2, passive sign sum 1, N_int=e, so alpha=1+e and beta=1. It uses no matching incidence at r and is allowed even if D already uses one. The total tester order is k_D+4 even, and its root shift 2(1+e) makes a=0,b=1.

Let the bits on ra,cr be u,w, the passive ab bit at a be v (its bit at b is 1-v), and the bc genuine bit be z. The branch root partial is y=1+u+w in {1,2,3}. The interior residues are

    R_a=1+2e+u+v,
    R_b=2-v+z,
    R_c=1+z+w.

The genuine comparison bc is proper iff 1-v-w is nonzero modulo4, equivalently v=w. Under that condition R_a=y+2e. The root-a comparison in the tester is therefore proper iff

    x+y+2(1+e) != y+2e, i.e. x!=2.

Again x must be odd. Conversely for any choice of u,w with y in {1,2,3}, put v=w and choose z to avoid R_c=R_r; its two possible values are consecutive modulo four, so at least one works. Thus the exact feasible partial y of this new branch is precisely the same as in L, with the same restriction x!=2. Unlike L, C uses no root matching incidence. Its support is a cycle, so adjoining it at a root preserves treewidth two.

Both testers are literal normalized instances. The possible preexisting mixed loop inside D stays as prescribed, and the tester itself adds only rigid loops.

## 2. Every cut of a minimum even failure has a small leaf branch

Suppose a compatible minimum-order failure with connected treewidth-two support exists. By [Theorem 1 of the preceding note](even-articulation-agent35.md), at every cut r there is a unique odd-interior-order branch A with beta_A=1, and q>=1 other branches B_i of even interior order, root degree two, beta_i=0. The root has no positive loop,

    sum_i alpha_i = q+1,  N_r=alpha_A+q+1  (mod2).

Choose a bad even branch D with alpha_D=0; one exists. Let e=alpha_A+1 modulo two. Test D by L if it has no passive root incidence, and by C otherwise. In either case any proper tester solution gives a target s at r, D contribution x odd, and tester branch contribution y in {1,2,3}, with

    s=x+y+2(1+e)=x+y+2*alpha_A  (mod4).

It lifts to the ORIGINAL instance. Keep the D assignment and s. Every other even branch has its baseline contribution 2 at s. The actual root shift plus these q-1 branches contributes

    2*N_r+2*(q-1)=2*alpha_A  (mod4).

Thus the remaining required A contribution is precisely y. Because x is odd, y mod2 = 1+s mod2, exactly A's baseline parity beta_A+k_A*(s mod2). Since A has positive even root degree, I(d_A) contains {1,2,3} (for degree two equality, for degree >=4 all four residues). The exact rooted baseline theorem realizes y at s. This proves every comparison and the root equality in the original instance. Therefore the tester MUST itself be infeasible, and by minimality cannot have fewer vertices than the original.

If D has no passive root incidence, L adds only one interior vertex. It is smaller unless k_A=1 and q=1 (all other even branches omitted have positive even order). In that exception A is a genuine+passive doubled pendant pair; the preceding bridge theorem proves it is sign zero and both endpoint loops are rigid and complementary. The other branch D has exactly two genuine core incidences at r.

If D uses a passive root incidence, C adds three interior vertices. A cannot use a passive incidence at r, so its physical root degree is positive even, consisting of distinct genuine neighbors. Hence k_A>=3 (odd). C is smaller unless k_A=3 and q=1. In that exception d_A=2. On the four vertices of A plus root, the genuine connected bipartite graph is either a genuine four-cycle or a path of length three with root internal; in the path case the two degree-one endpoints are joined by the passive matching to make the physical support a four-cycle. This exhausts the possibilities: a connected bipartite graph on four vertices has three or four edges, and a star cannot give the root's required genuine degree two. Thus A is a leaf block, with three interior vertices and no further cut inside it.

In the latter exceptional case D has alpha_D=beta_D=0 and the actual N_r=alpha_A. Replace A by the exact Tester C branch with e=alpha_A+1, keeping the actual root and its loop. This preserves order, compatibility (the new branch charges are alpha_A,1), and support treewidth two. Any solution of the replacement lifts by the preceding argument, so the replacement is a minimum failure too. This is an extension-preserving reduction, not a claim that original A's entire response equals the tester response.

**Conclusion.** Every cut vertex of a minimum failure has exactly TWO branches, a small leaf branch of order 1 or 3 excluding its root and one even-interior-order core branch of physical root degree two. In particular every articulation has physical nonloop degree four. In the 3-vertex leaf-block case its core has one genuine and one passive root incidence, necessarily to distinct neighbors: if they were both to one neighbor the corresponding support bridge would not be pendant, contradicting the preceding bridge theorem. The 1-vertex leaf-block case has two distinct genuine core neighbors. This excludes every high-degree articulation, not just those with several odd branches.

The small leaf branches at different cuts have disjoint interiors, containing no cut vertex (each is a leaf block). Remove their interiors. The remainder is connected, and has no cut vertex, since every original cut separated only its own leaf block from the remaining component; removing leaves cannot turn a noncut vertex into a cut vertex. The trivial low-order cases are already solved by the primitive or earlier blockwise theorem. Thus it is a single biconnected core. Replace every 3-vertex leaf branch by its corresponding tester independently: the interiors are disjoint, and the lifting procedure keeps the root target and the required contribution of the rest of the graph. Repeated lifting recovers the original from any solution of the replaced graph. A minimum failure may therefore be assumed to have exactly the two rigid decorations described next.

## 3. A single exact even relay operation handles both decorations

At a decorated core vertex w, the two distinct core incidences have bits z,z', and its rigid negative indicator is nu. In type L the pendant doubled pair has sign zero and the leaf negative indicator 1-nu; in type C the added cycle has e=1-nu, negative passive edge ab, no other interior loops. The actual core partial residue is x=1+z+z' (physical core degree two). By Section 1 the comparison in the decoration is proper iff x!=2, equivalently z=z'. In both cases the independent decoration partial y ranges over {1,2,3}, and for every y the other internal comparisons can be made proper. The exact allowed center targets are

    z=z',     R_w=1+2*z+2*nu+y (mod4), y in {1,2,3}.

This is A85's even relay relation, now with the additional possibility of one passive core incidence. Type L uses the matching at w so it requires zero passive core incidences. Type C leaves that matching free and permits one. The ordinary at-most-one bound therefore covers the union.

The metadata of the two operations agrees modulo the even ambient order modulus. Type L finalizes the center and one leaf (two vertices, their genuine color sum one), adds two physical nonloop edges, zero passive sign, one negative loop and no F. Type C finalizes center and three cycle interiors (four vertices, their genuine color sum even), adds four physical edges, passive sign one, one negative loop and no F. In either case added alpha=0, beta=1; no new F, even added interior order. If A and B are the left and right core fragments joined at w, their adjacent ends each have exactly one physical incidence (p=q=1 there, half-contributions z,z' in {0,1}). The output key is the ordinary series key except

    k'=k_A+k_B+2 mod2,
    a'=a_A+a_B+c_A*k_B mod2,
    b'=b_A+b_B+c_A*k_B+1 mod2,
    f'=f_A or f_B.

Color shift of the newly finalized decoration is even, accounting for the difference from ordinary series. The usual connectivity guard g_A or g_B holds (the decoration's genuine graph including w is connected), and the genuine-connected flag is g_A and g_B. Both actual decorations have no extra external incidences, so the existential response join using the displayed target relation is exact. The type-dependent matching usage at the forgotten center is fully checked on actual graphs; for a covering certificate it suffices to check all core pairs whose matching sum is <=1, a safe superset.

## 4. Finite induction obligation for all connected treewidth-two supports

The [full alternating S/P grammar](full-sp-agent35.md) covers every biconnected partial 2-tree with arbitrary physical degrees. Choose both final poles undecorated as follows. Begin with a TTSP decomposition rooted at any core edge st, retaining that edge as a primitive factor of the root parallel node. Flatten equal adjacent operations. If the root parallel node has at least three factors, both st poles have at least three distinct support neighbors, hence are undecorated. Otherwise, a noncycle core must contain a proper nontrivial parallel node: if the only parallel node were the two-factor root (one factor is the edge st), its other factor would be a series of primitives, giving a cycle.

For any proper subexpression N with poles a,b, the complementary edges of the whole graph are a TTSP network on a,b. To see this, induct down the expression tree, starting with the children of the root parallel node, whose complements are the parallel sums of the remaining children. Given the parent's complementary network E, if the parent is parallel, the child's complement is E in parallel with all its siblings. If the parent is series, the child's complement is the series chain from a BACK along preceding factors to the parent's first pole, then E to the parent's second pole, then BACK along succeeding factors to b (omit empty chains). All interiors are disjoint, and reversals of TTSP networks are allowed. Thus the complement is nonempty and contains an a-b path exterior to N. Reroot at the poles of a proper nontrivial parallel node N: put N and its complementary network in parallel. Each pole has at least three distinct support neighbors, one from each of two factors of N and one from the exterior network. Genuine simplicity of the underlying support and disjoint edge sets guarantee distinctness (a doubled physical pair was one support primitive). Both poles are undecorated. This is a complete rerooting argument with no assumption that two hubs are adjacent. For a cycle core, the graph with these decorations is blockwise pathwidth two, already covered by A20 (all actual added four-cycles are separate leaf blocks).

At every interior decorated center, the joined fragments in the chosen TTSP expression have exactly one physical incidence each at the center (its core degree is two), and no other core incidences remain. Use the exact relay series operation instead of an ordinary loop-finalized series join there. In a flattened multiway series node, the first pair is P-P -> S, subsequent pairs S-P -> S; relay replaces either kind of join. All parallel operations and all undecorated series joins are unchanged. The two terminal loops are actual ordinary loops. Thus an inductive certificate closed under the two extra thin-middle series joins (both nu values, core matching sum<=1) proves all connected even treewidth-two instances, with no arbitrary rooted-attachment operation needed.

For odd parity, [A49](odd-articulation-reduction-agent49.md) already gives the same single-core reduction with genuine pendant leaves. Its relay exact center targets are 1+2*z+2*nu+{0,1}, equal core bits; metadata b addition zero and interior order +2 modulo4, all other formulas the same. Therefore the connected odd and even residuals reduce to parallel finite obligations of the same form.

At the current checkpoint ordinary odd S/P closure has a completed independent checker. The enlarged relay invariant is not yet verified (an existing-family odd check has been launched); ordinary even S/P closure is still running. This note completes the analytic structural reduction in both parity lanes, but does NOT assert the all-connected finite theorem until the exact relay obligations pass.
