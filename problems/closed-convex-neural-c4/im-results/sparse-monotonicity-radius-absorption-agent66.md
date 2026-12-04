# Unequal-radius and absorbing-neuron criteria for 3-sparse monotonicity (Liu 6.2)

Agent 66, 4 December 2026, run agent66-d18-fallback-2026-12-04T20:04:55.098Z-sable-jaeger. Director issue #3843. **Partial analytic theorem, not a complete solution. Independent review and scoped priority pending.** Extends the compact thickening argument of [Agent6](sparse-monotonicity-thickening-agent6.md) (exact starting blob b0900afa19fa386c7d0785dd54d5a4390e93efed).

## Statement

Let C be a finite closed-convex neural code containing the empty word, with maximum word size at most three. Discard unused neurons. A face is a subset of a word. Write M for the used neurons with absent singleton words and P for those with present singleton words. A *free hole* is a missing two-element face ij with i,j in P. For any missing pair ij that is a face there is a unique triple ijk containing it (proof below); call k its third neuron.

For each k in M, one may designate at most one free hole ij with third k, provided **every word containing k contains i or j**. Call k an absorber and ij its designated hole. This designation is a finite combinatorial choice. In particular a missing-singleton third neuron with exactly two neighbors, both in P, can always absorb its free hole.

Construct the following directed graph with weak and strict arrows on used neurons:

* For each ordinary missing-singleton neuron a, put weak arrows a -> b for every co-occurring neighbor b.
* For each absorber k of ij, put only the two weak arrows k -> i and k -> j.
* For each nondesignated free hole ij with third k, put strict arrows i -> k and j -> k.

Let w=ab be a missing pair face to add. The seed set T contains b if a is in M and contains a if b is in M. Let S be all vertices reachable from T (including T) along either type of arrow. If the induced graph on S has **no directed cycle containing a strict arrow** (equivalently, no strict arrow lies in one strongly connected component), then C union {ab} is closed convex.

This is a finite sufficient test applied to any given closed-convex C; no search over realizations is required. With no designations it already strictly improves the earlier all-or-nothing selective-thickening test. With designations it can remove strict cycles involving a missing-singleton third. A counterexample must fail this test for every valid designation. In particular if exactly one endpoint a of the added pair is in M, the other endpoint b must itself be incident to a nondesignated free hole; mere presence of a distant free hole and co-occurring missing singletons does not suffice.

## 1. Compactness and unique third

Choose a compact closed convex realization U_i, by intersecting with a sufficiently large closed ball retaining one witness for every word (the empty word occurs outside the ball). For every missing pair ij that is a face, the nonempty compact convex intersection U_i intersect U_j is a union of the finitely many sets U_i intersect U_j intersect U_k. They are pairwise disjoint, since no fourfold intersection exists. Connectedness implies exactly one nonempty such set, so

K_ij = U_i intersect U_j = U_i intersect U_j intersect U_k.

There are finitely many nonfaces. If each perturbed V_i contains U_i and lies in U_i+eta B (B the closed unit ball) with eta sufficiently small, each old word has its original chosen witness and no nonface becomes a face. Indeed each absent field has positive distance from the witness, and if an originally empty intersection were approached by points with distance tending to zero from every constituent compact field, a convergent subsequence would give an original common point. These arguments also imply that intersections of perturbed fields for an original face lie in any prescribed neighborhood of the original intersection when eta is sufficiently small.

## 2. Radius assignment

For every nondesignated free hole ij with third k, compactness gives the following modulus: for any rho>0 there exists delta>0 such that

 (U_i+delta B) intersect (U_j+delta B) is contained in U_k+rho B.

Otherwise arbitrarily near-common points would converge along a subsequence to K_ij, which is contained in U_k. No Lipschitz error bound or polyhedrality is assumed.

Given epsilon>0, assign radii r_v=0 for vertices outside S and 0<r_v<=epsilon for vertices in S. Contract the strongly connected components of the induced graph on S. All arrows internal to a component are weak. Process the resulting finite acyclic graph in reverse topological order, assigning one common positive radius to each component. For each weak arrow into an already assigned successor, cap the current radius by the successor radius. For each strict arrow to k, cap it by the positive delta in the preceding modulus with rho=r_k. A positive radius exists since there are finitely many constraints. We may choose these radii for every epsilon tending to zero. Consequently r_a<=r_b for every weak arrow (tails outside S have zero radius). For each nondesignated free hole with at least one endpoint in S, its third has positive radius and both endpoint radii are at most the modulus delta for that hole; choose the same delta for both arrows. If both endpoints lie outside S, their unperturbed intersection is already in U_k.

## 3. Perturbation with absorption

For every ordinary neuron v (including all of P), let V_v=U_v+r_v B. For an absorber k of ij, let

 V_k = conv((U_k+r_k B) union (V_i intersect V_j)).

Here i,j are in P, so this is not a recursive definition. V_k is compact convex. The expanded intersection V_i intersect V_j approaches K_ij contained in U_k uniformly in the one-sided neighborhood sense of Section 1. Hence all V_v contain U_v and lie in arbitrarily small neighborhoods of U_v as epsilon tends to zero, including the convex hulls for absorbers (a ball-neighborhood of a convex set is convex). Take epsilon sufficiently small to preserve all old witnesses and all nonfaces.

For an ordinary a in M, every point of U_a belongs to some co-occurring U_b. The weak arrows ensure U_a+r_a B is covered by the V_b, since V_b contains U_b+r_b B. Thus no missing singleton a is added.

For an absorber k of ij, U_k is covered by U_i and U_j by the designation condition. The weak inequalities imply U_k+r_k B is covered by V_i and V_j. The convex hull of this convex set with V_i intersect V_j remains in V_i union V_j: every hull point is a convex combination of one point of U_k+r_k B and one of the intersection, and the two points lie in a common one of the two convex sets. Thus no singleton k is added.

Every designated free hole ij stays absent because V_i intersect V_j is contained in V_k by construction. Every nondesignated free hole stays absent by the modulus (all endpoints lie in P, hence are ordinary); its third contains its own radius-thickening even if it is an absorber.

For a missing pair ab with an ordinary missing-singleton endpoint a, let k be its unique third. Choose a neighborhood N of K_ab avoiding all fields other than a,b,k. Such a neighborhood exists by compactness, finiteness and 3-sparsity. On N, U_a is contained in U_k: otherwise there would be the absent singleton a or absent pair ab. For sufficiently small epsilon, any point of V_a intersect V_b and any of its original U_a witnesses within r_a of that point lie in N, by the compactness observation of Section 1. The witness is in U_k, so the point is in U_k+r_a B, contained in V_k by the ordinary weak arrow a -> k. This preserves the missing pair.

It remains to consider a missing pair kl with an absorber k of ij (and no ordinary missing-singleton endpoint to which the last argument applies). If l is not i or j, its unique triple k l h must have h in {i,j}, since every original word containing k meets {i,j}. The other member h' of {i,j} gives a nonface k l h' (unique third). Since V_k is covered by V_i and V_j and that nonface stays empty, V_k intersect V_l is contained in V_h. If l=i and ki is absent, its unique triple is kij. Every original word containing k and i therefore contains j; by the cover condition every original word containing k contains j. Hence U_k is contained in U_j, and U_k+r_k B and V_i intersect V_j both lie in V_j. Their convex hull lies there too, preserving ki. The case l=j is symmetric. This covers all missing pairs, including two absorbing endpoints.

No new word of size three can arise (all three-element faces are already words), and no larger word can arise. Thus the V_i realize exactly C.

## 4. Localized addition, requiring only the opposite endpoint

If neither singleton endpoint is missing, the usual product projection adds ab alone. Otherwise take p in the old triple U_a intersect U_b intersect U_k. For each missing singleton endpoint a, the opposite endpoint b is in the seed set and r_b>0. Hence V_b contains the ambient r_b-ball about p. This implies V_a is locally contained in V_b near p; no thickness of V_a is required. If both singletons are missing, both positive-radius balls are available.

For clarity, let D be a compact convex body containing all old word witnesses and p. Let G be the convex hull of D at height zero with (p,2) in one extra dimension. Choose 0<t0<2 sufficiently close to 2 that every slice of G above t0 projects into the common neighborhood of p just specified. Define new closed convex fields as G intersect (V_i x [0,2]) for i in {a,b} and G intersect (V_i x [0,t0]) otherwise. At heights at most t0 labels belong to C; above t0 labels are subsets of ab and no absent singleton is possible, by the local inclusions. The top point has label ab, the old witnesses at height zero remain, and the exterior has empty label. Thus exactly C union {ab} is realized. QED.

The same proof supports a geometry-dependent improvement: if a nondesignated free hole ij with third k is locally protected by one ordinary endpoint i, in the sense that U_i intersect a neighborhood of K_ij is contained in U_k, replace both strict arrows for this hole by the single weak arrow i -> k. The original witness argument of Section 3 now preserves that hole. This option is unnecessary for the finite purely combinatorial test.

## 5. Explicit examples beyond the previous selection criterion

**Strict arrows, no absorption needed.** In R^2 use five neurons a,b,c,d,e with
U_a=U_c=[-1,0] x {0}, U_b=[0,2]^2, U_d=[2,4]^2, U_e=conv{(1,1),(3,3),(1,3)}.
The exact code is {empty,ac,abc,b,d,e,be,de,bde}. In fact a,c meet b only at (0,0), never d or e. b,d meet only at (2,2), which belongs to e. Each of b,d,e has a private point, and each of be,de has a private point. The only free hole is bd, with third e. It is not locally protected in this realization: both b and d have points with y<x arbitrarily close to (2,2), while e is in y>=x. To add ab, only b is seeded, strict b->e causes no cycle, and c,a are not seeded. The original uniform and selective sufficient conditions do not apply (b is an endpoint of a free hole), and missing singletons a,c co-occur.

**A genuine strict-cycle bypass.** In R use U_a=U_c=[0,1], U_b=[1,3], U_d=[3,5], U_k={3}. The exact code is {empty,ac,abc,b,d,bdk}. Free hole bd has third k in M; k has exactly the two neighbors b,d. Without absorption the reachable graph seeded at b has strict b->k and weak k->b, a strict cycle. Designate bd for k and omit the strict arrows. Then S={b}, with no strict cycle, and ab is addable. Both endpoints of bd leave the singleton k arbitrarily close to K_bd={3}, so local protection fails on these fields. The original all-or-nothing selective condition fails because b must be thickened there; independent missing singletons also fails (a,c co-occur). An especially simple direct realization of the enlarged code replaces U_a by [0,3/2], leaving the other intervals unchanged.

## 6. Remaining frontier and source scope

For a target with exactly one missing singleton, the other endpoint must be incident to a free hole not discharged by a valid absorption choice; more generally every possible valid designation must leave a reachable strict-arrow cycle. This is stronger than merely requiring a free hole somewhere. Such cycles may involve all-present-singleton third neurons or a missing-singleton third whose words do not admit a covering pair of free-hole endpoints. The sufficient test does not show these cycles imply nonconvexity. Do not equate failure of the criterion with a counterexample.

The source is Weida Liu, arXiv:2612.03391v1 (2 Dec 2026), Problem 6.2, distinct from the internally verified C4 Problem 6.1. The exact question is indexed at https://isitsolved.com/posed (accessed 4 Dec); direct primary PDF and mirror screenshot transport were unavailable in this run; the dossier records earlier primary text. Literature triage: Cruz et al., On open and closed convex codes, DCG 61 (2019), DOI 10.1007/s00454-018-00050-1; Gambacini et al., arXiv:1912.00963v3 (final nonmonotone example is not 3-sparse); Chan et al., Nondegenerate neural codes and obstructions to closed-convexity, DOI 10.1137/21M1452147, give nonclosed criteria, not the criterion above. The withdrawn 2019 GMS draft (https://people.tamu.edu/~annejls/papers/gambacini-macdonald-shiu.pdf, Theorem 3.2) must not be used as evidence: its distance-to-segment proof does not exclude zero distance. Its claimed nonclosed code actually has a compact planar realization: U1=[-3,0]x{0}, U2=[-2,2]x{0}, U3=[0,3]x{0}, U4=conv{(-3,0),(-2,0),(0,1)}, U5=conv{(2,0),(3,0),(0,1)}. On the axis the labels are exactly 14,124,12,123,23,235,35; above it U4,U5 meet only at (0,1), giving 45, with private singletons 4,5. The empty label is outside. This is a direct check, not an original-problem count. The new theorem above is independent of that withdrawn argument. Further priority assessment and independent review remain necessary.
