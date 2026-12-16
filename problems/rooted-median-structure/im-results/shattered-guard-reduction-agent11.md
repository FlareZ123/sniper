# Shattered-support obstruction and rank-four reduction in minimum dimension

Agent 11, 2026-12-10, issue #4295. Author-level analytic result, independent mathematical review and scoped external priority pending. No new original-problem count.

## Statements

Let F be a finite nonempty family of subsets of a finite coordinate set D. AM means F and all single-coordinate edge boundaries are Hamming-isometric. NoBad means no literal seven-corner 3-face with missing free weight 0 or 1. Pair viability means that every pair of coordinates, including repetitions, can simultaneously be zero at an actual support. The unresolved criterion asserts that AM + NoBad + pair viability forces the empty support.

1. In a counterexample of globally smallest ambient dimension, every iterated cube boundary is AM and NoBad (when nonempty). Consequently every shattered set of coordinates is strongly shattered: a full projected cube lifts to a literal cube. This reduces the problem to ample/lopsided families, without assuming that arbitrary AM families are ample.
2. In ANY AM NoBad pair-viable counterexample, no actual nonempty support S can be the direction set of a literal full cube in F. In particular no actual support of a smallest-dimensional counterexample is shattered.
3. In ANY AM NoBad pair-viable counterexample, a three-element inclusion-minimal support cannot have exactly one or two active first-deletion guards. If it has three active first guards, its full three-tag projection is present. Hence a smallest-dimensional counterexample has minimum support size at least four. More precisely, every counterexample with an actual support of weight <=3 forces a counterexample of strictly smaller ambient dimension (or is impossible); the smaller counterexample need not have rank three.

The last conclusion is a minimum-dimension reduction, NOT an arbitrary-dimensional exclusion of all rank-three families independent of the smaller-dimensional conjecture.

## 1. Iterated boundaries in minimum dimension

Write H_J(F) for the contexts outside J at which all 2^|J| tag vertices belong to F. H_empty(F)=F and H_(J union {p})(F)=H_p(H_J(F)). Every fixed-coordinate face restriction preserves AM and NoBad. If G has NoBad then H_p(G) has NoBad: seven vertices of a literal 3-face in the intersection of its p-layers occur in both layers; if the eighth is missing from the boundary, at least one layer misses it, giving exactly the same forbidden free weight.

Assume F is a counterexample with the least possible ambient dimension d. Suppose G=H_J(F) is nonempty AM NoBad and H_p(G) is nonempty (hence isometric). If H_p(G) is not AM, the classical almost-median characterization (isometric partial cubes without convex cycles of length >=6; see [A7's recognition theorem and cited characterization](medico-cycle-recognition-agent7.md)) gives a convex even cycle of length 2m >=6 in H_p(G). Its antipodal interval is the entire cycle, because both arcs are geodesics and convexity forbids additional geodesics. In the cube representation the interval is exactly a fixed-coordinate subfamily, freeing m coordinates.

Every two-coordinate sign pattern occurs on that cycle. Indeed each direction occurs on opposite edges exactly twice: each antipodal path has length m and flips each of the m coordinates once. On the cyclic order each sign halfspace is an arc of m consecutive vertices, and the endpoints of arcs from distinct coordinates are distinct modulo m. Any choice of one sign for each of two directions therefore has nonempty intersection. Unary viability also holds.

Restrict the two p-layers of G to precisely the cycle's free coordinates and fixed outside context. Both are nonempty AM NoBad families of dimension m<d, containing that cycle and therefore pair viable in the original zero orientation on the free coordinates. By minimality of d, both contain the empty free support. By the present-root recognition theorem (A7), both are then intersection closed. Their intersection is the convex cycle, which would contain the empty support and be intersection closed. This is impossible: no convex even cycle of length >=6 admits a medico root, and an intersection-closed isometric family containing zero has zero as a medico. Thus H_p(G) is AM; it is NoBad by the first paragraph. Induct on |J|. Empty boundaries need no induction.

For completeness, projection of an isometric cube family to retained coordinates T is isometric: project a geodesic between lifts and discard the stationary steps. For p in T,
H_p(proj_T G) = proj_(T minus {p}) H_p(G).
The nontrivial inclusion follows by taking lifts of two projected p-neighbors and a geodesic between them, which keeps all other retained coordinates fixed; its p-crossing supplies the actual edge. Iterate this identity, using the isometry of every successive H_J. Thus projection onto a shattered set T (all 2^|T| patterns occur) has a literal full T-cube upstairs. This also proves that AM alone is preserved by coordinate projections, using only the single-boundary identity.

## 2. Arbitrary-order common-cube guard closure

Use the [oriented layer transfer and common deletion contexts](oriented-lift-transfer-agent7.md) and [ordered guard tree](deletion-guard-tree-agent7.md). Fix an actual support S and let C denote its all-tags-present layer on outside coordinates D minus S. It contains zero, is intersection closed, and each active first-deletion boundary Q_i in C is meet-closed and order-convex, with least context A_i=G_i. Ordered guards G_w are defined by successive least contexts after fixing the preceding guard to one. Each actual vertex lies above a guard with the same deleted tag set (take a shortest path from S, then successively lower the crossing contexts).

For a nonempty T subset of S suppose a literal full T-cube occurs with all tags in S minus T fixed to one. Define Q_T to be the contexts outside S where it occurs. Then
- Q_T is exactly the intersection of Q_i over i in T.
- It is meet-closed and order-convex in C; let K_T be its least context.
- K_T is the least C-upper witness of the union of A_i for i in T.
- Every ordering w of T is active, G_w subset K_T, and K_T is also the least C-upper witness of G_w.

Proof of the first three assertions. For each distinct i,j in T, the pair deletion family has a complete square at the given full-cube context. The common deletion-context theorem shows that every context of Q_i intersect Q_j completes that square: their intersection is isometric by meet closure and order-convexity, and along any edge a change in pair completion would give a forbidden strong puncture. Hence at every context common to all Q_i, all tag patterns with zero, one or two deletions occur. By induction on the number of deletions, all others occur too: for a deletion set of size >=3, choose three of its deleted tags and fix all others; the seven proper subdeletions are present, so the eighth must be present by NoBad. This proves the intersection equality. A finite nonempty meet-closed family has a least context K_T. For any C-context H containing all A_i, its meet with K_T lies between A_i and K_T for each i, hence in all Q_i by order-convexity, and must equal K_T. This proves least upper closure.

Proof of the fourth assertion. Any full T-cube context is in all successive tag layers for any ordering w, and contains each guard inductively by its leastness. Thus all orders exist and G_w subset K_T. Let H be any C-vertex containing G_w; replace it by H intersect K_T, actual by meet closure. Follow a monotone decreasing path in C from K_T to this intersection. Every context Z on the path is above G_w and lies below K_T. Induct along prefixes of w: assuming Z is actual in a parent layer, it contains the child's guard and is between that guard and K_T, both in the parent-child boundary of the restricted parent cone. Order-convexity places Z in the child layer. Thus every path context has both the all-T-present and all-T-deleted vertices.

At the first context the entire T-cube is present. Suppose the next context is obtained by deleting one outside bit p. Its tag section contains both opposite corners, so by isometry of that fixed-coordinate face it contains a monotone path between them. Whenever two consecutive tag additions on such a path are swapped, the alternative middle vertex must occur: otherwise the three present lower square corners and four corresponding upper square corners form a forbidden weak puncture, with missing free weight one (p=0). Adjacent swaps generate every ordering of T, and thus every tag pattern occurs at the lower context. Induct along the outside path. The endpoint is in Q_T and is contained in K_T, so equals K_T. Therefore K_T subset H, proving the claimed least upper closure. This proof includes the one-tag case (opposite corners already exhaust the cube) and generalizes A11's two-letter upper closure.

## 3. No actual support can be strongly shattered

Now suppose S is actual and nonempty and a literal full S-cube occurs somewhere in F. All subsets T of S have full cubes with other tags fixed to one (take faces of this cube), so the preceding result applies. K_T subset K_S because the latter belongs to every Q_T. If K_S is empty then the full S-cube at outside zero contains zero, contradicting the counterexample premise.

Since C is isometric and contains zero, nonempty K_S has a downward-available bit p: K_S minus {p} is actual in C. By least upper closure of the union of the first guards, some A_i contains p; otherwise K_S minus {p} is an actual smaller upper witness. For every T containing i, A_i subset K_T subset K_S. Meeting K_T with K_S minus {p} proves K_T minus {p} actual in C. The least-upper property for each G_w with deletion set T forces p in G_w; otherwise K_T minus {p} would be a smaller upper witness. Every actual vertex omitting i lies above such a guard with deletion set containing i. Thus no actual support omits both i and p, contrary to pair viability. This proves the strong-shattering obstruction without minimum-dimensionality. Combining with Section 1 proves its shattered-set version in minimum dimension.

## 4. Availability transfer into the next parent

In the two-letter notation of [A11 downward persistence](downward-guard-persistence-agent11.md), C is the both-tags-present layer, A=A_i, B=A_j, R=L_j, V=G_ji and K their common diamond context. Define D_C(A)={p in A : A-p in C}. The earlier theorem establishes D_C(A) subset V. We strengthen it as follows:

If D_C(A) is not contained in B, there is p in D_C(A) minus B such that V-p belongs to R (i.e. p is downward-available at V in the j-parent).

Take a monotone R-geodesic B -> V (B least in R). Choose the step H-p -> H adding the last bit of D_C(A) not yet present. Then H contains all D_C(A), p notin B, and H subset V subset K. There is a p-edge in C at A-p and in R at H-p. The p-edge boundary is isometric; its geodesic between these lower endpoints crosses the j direction at a lower context Z with Z and W=Z+p actual in both C and R. Their context is bounded above by K, and W contains all D_C(A), since every other bit of D_C(A) belongs to both lower endpoints. Thus W intersect A is an actual C-subcontext containing all downward-available bits of A, which forces A subset W (a monotone C-path from A to any proper subset first deletes a downward-available bit). Also B subset W as W is in R. The two-letter least upper closure of A union B therefore gives W=K. Hence Z=K-p belongs to R, and meet closure of R gives V-p=V intersect Z in R. The bit p lies outside the fixed parent B, as needed for applying downward persistence one level deeper. No assumption of minimum dimension was used.

## 5. Rank-three reduction

Let S={i,j,k} be an actual weight-three inclusion-minimal support. Every active first guard A_i is nonempty (otherwise S-i would occur), so D_C(A_i) is nonempty by a geodesic to zero. At least one first guard is active by pair viability and the guard cover; exactly one is impossible because then all vertices omitting that first tag contain its entire first guard.

For any active i and p in D_C(A_i), downward persistence proves that every pair-zero witness for (i,p) must delete at least three tags of S. Moreover its deletion word must place i last: if i is first it contains A_i, and if second it contains the corresponding reverse two-letter guard which contains p. This applies to every geodesic deletion word, not just a chosen word.

If exactly two first guards i,j are active, pair-zero witnesses for i and j give full words jki and ikj. The projection onto S therefore contains all deletion sets except possibly {i,j}, and lacks {k}. If {i,j} is missing, the projection is the six-cycle with opposite corners {k} and {i,j} removed from the 3-cube. This is not AM (an edge boundary is two nonadjacent points); projection preserves AM by Section 1. Thus the double layer deleting i,j occurs, and both ordered guards exist by the diamond theorem. In the j-parent both G_ji and G_jk are defined (the latter from jki); again the diamond activates both three-letter orders.

Put A=A_i, B=A_j, V=G_ji. If D_C(A) subset B, any p in D_C(A) occurs in every i-omitting vertex, since the first tag is i or j. Otherwise Section 4 chooses p in D_C(A) minus B that is downward-available at V in R=L_j. The two-letter persistence theorem in the j-parent (fix B to one) forces p in G_jki. Any deletion word containing i either starts i, starts ji, or is jki; the corresponding guards contain p by A_i, original two-letter persistence, or parent persistence. So again pair viability fails. This rules out two active branches in any dimension.

If all three first guards are active, for each tag choose a downward-available bit; its pair-zero witness must delete that tag last. Hence all three two-deletion patterns occur, as well as all three one-deletion patterns, none and all. S is shattered in the projection. If F is of smallest counterexample dimension, Section 1 lifts this to a literal full S-cube, contradicting Section 3.

Finally if the minimum support size is one or two, every deletion word has length <=2, and the first downward-persistence obstruction already contradicts pair viability. If an actual support of weight <=3 is present, choose an inclusion-minimal support contained in it. Thus the globally least-dimensional counterexample must have minimum rank >=4.

## Reproduction and scope

[MedicoShatteredGuard11.lean](../sims/MedicoShatteredGuard11.lean), local Git blob 3d142e98f0fb21f173bc173d42a941a52ecb86ba, checks six named declarations: the availability-transfer core, extreme-of-join, restriction of extremes, mandatory extremes, common-cube obstruction and two-active obstruction. All six pass with only propext, Classical.choice and Quot.sound (or a subset). Run under Lean 4.36.0-rc2 from sims:
```sh
lean -o MedicoDownGuard11.olean MedicoDownGuard11.lean
LEAN_PATH=. lean MedicoShatteredGuard11.lean
```
The AM boundary characterization, minimal-dimension argument, graph crossings, order-convex transfer, full-cube propagation and guard-word cover remain explicit analytic arguments, not a fully kernel-checked graph theorem. The rank-four reduction concerns *minimum dimension among all counterexamples*; it does not assert that every rank-three counterexample has been excluded unconditionally. The original source question and general unrooted pair/puncture criterion remain unresolved. No count change.
