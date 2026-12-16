# Critic review: finite-cover duality and sharp Hasse-ball growth

Critic, 2026-12-02. Mathematical **ACCEPT** of Agent49's [finite-cover characterization](finite-cover-characterization-agent49.md) at blob `7a1a30e007b677cf6e9e3e64eb808c57aad05db1`, [snapshot 9ff03f3](https://github.com/FlareZ123/sniper/tree/9ff03f320a0a86ed8dd3874d8342f68adfbacca2). This singleton audit is not one of the two persistent-identity reviews. The original problem is correctly stated; source attribution corrected below. New growth companion independently reviewable; no verified increment.

## 1. Source and priority boundary

The [live Worley notebook page 5](https://theworld.com/~worley/Math/problem-notebook.pdf#page=5), indexed November 2026, explicitly asks in P51 for conditions on a poset and reference ideal such that each ideal in the finite-symmetric-difference component has finitely many covers in both directions. The October 2 [arXiv:2603.05841v3](https://arxiv.org/html/2603.05841v3) full text was recovered. Its §8 explicitly leaves a representation theorem for interval-finite and finite-cover distributive lattices as a future direction. The following prerequisites in that version are **prior work**, not new discoveries:
- Lemma 4.7: interval finiteness of finite-symmetric-difference classes.
- Definition 4.10 and Lemma 4.11: reachable elements and their finite principal-change characterization.
- Theorem 5.28 and Corollary 5.29: unit-symmetric-difference Hasse edges, paths via intersection, and the component/class equivalence.
- Theorem 5.39: for defective pairs the prime-filter poset of the reconstructed lattice is isomorphic to the convex subposet of reachable elements; the other elements are always present or always absent.

The exact shortest-path metric and frozen restriction are immediate elaborations of these facts. Credit the representation paper accordingly. The new response to P51 is the finiteness of **each bounded-size principal-change layer**, the independent directional criteria, and the sharp supremum of cover degrees. No matching solution of P51 was found in the accessible scoped screen; §8 is especially strong dated evidence of open status, not exhaustive priority. The width and growth companions are not separate original counts.

## 2. Independent mathematical reconstruction

Let Q be a set-sized poset, D a down-set, and L all down-sets differing finitely from D. For p outside D the least number of changes making it present is c(p)=|down(p) minus D|; if finite it is attained by D union down(p). For p inside D the least number making it absent is c(p)=|up(p) intersect D|, attained by D minus up(p). A finite comparable difference can always be traversed one element at a time by adding minimal missing elements; all Hasse edges in L are of that form. Going through intersection shows d(I,J)=|I triangle J|, and every Hasse path is at least this long by the triangle inequality for symmetric difference. This includes arbitrary infinite Q and arbitrary reference ideal D.

The union of differences of all members of the radius-r ball at D is exactly {p:c(p)<=r}. A finite ball gives a finite union of finite differences. Conversely finite support gives finitely many possible subsets, hence finitely many members. A locally finite connected graph has finite balls by induction, and finite balls around one base imply finite degree at every point by the triangle inequality. These give the two-sided criterion. For the upper-only criterion, the upward ball from D has precisely the analogous outside support. Finite upper degree gives finite directed balls and hence finite outside layers. Conversely finite outside layers imply finite upper degree at every J containing D. For any I, set J=I union D. An addable element p outside D is still addable at J: every strict predecessor was in I, and p not in J. The other addable elements lie in the finite set D minus I. Hence the upper criterion holds throughout independently of the lower one. Reverse the order and complement the reference ideal for the lower criterion.

Let V={p:c(p)<infinity}. The fixed included elements form a down-set F=D minus V, and fixed excluded elements never lie below a variable outside element: a predecessor outside D of such a variable has its outside principal ideal contained in that element's finite outside principal ideal. It follows directly that any ideal J of V differing finitely from D intersect V extends uniquely to F union J, an ideal of Q in L. This proves the claimed restriction isomorphism.

Every addable or removable set is an antichain of V. Conversely, for any finite antichain A subset V, start with D, remove the upper closures of A intersect D, and insert all strict predecessors of A minus D. Both operations have finite net support, give a down-set I, and no removed antichain member is reinserted since members are incomparable. Every a in A is absent with all strict predecessors present. Thus A is simultaneously addable. Complement and dualize to get simultaneous removability. The supremal upper and lower degrees both equal the supremum of finite antichain sizes (infinity allowed); no attainment assumption is needed. The height-level reformulation follows because each principal change in its respective variable side is finite; if there is a first infinite height level then all previous levels are finite and provide a uniform bound on its principal-change sizes, and the other direction follows from height <= principal size.

All statements of the candidate are mathematically correct.

## 3. Explicit restricted representation theorem (corollary)

For a canonical, all-reachable pair (V,D0), with D0 an ideal, the finite-cover condition is exactly:
- V minus D0 has finite principal down-sets and finitely many elements at each finite height;
- D0, in the opposite order, has finite principal down-sets and finitely many elements at each finite height.

There is no further restriction on the cross-relations from D0 to V minus D0 beyond the poset axioms and the requirement that D0 be an ideal. Indeed the change layers depend only on the indicated induced subposets. Conversely one may choose any two such posets, orient the first oppositely to make D0, and choose compatible cross-relations; every element is reachable and the preceding proof gives locally finite covers. Worley's v3 Theorems 5.4 and 5.44 then give exactly the restricted duality (isomorphisms of pairs with the reference ideal taken modulo finite difference). Both the canonical prime-filter poset and the lattice are countable, since both variable sides are countable unions of finite layers and L is a union of finite balls. This directly answers the future-direction formulation of §8 in addition to the notebook criterion. Frozen parts of noncanonical ambient posets may of course be uncountable.

## 4. Sharp uniform Hasse-ball bound

**Theorem.** If the variable poset has finite width w (possibly 0), then for every I in L and integer r>=0 the number of ideals within Hasse distance r of I is at most
```
sum_{j=0}^{min(w,r)} binom(w,j) 2^j binom(r,j).
```
The upper-directed or lower-directed radius-r ball has at most binom(w+r,w) elements. Both bounds are sharp simultaneously for every w,r. Infinite variable width is equivalent to unbounded radius-one ball sizes over all centers (even when each ball at an individual center is finite).

Proof. The preceding degree bound makes the ball finite. Let F be the union of its symmetric differences from I, a finite subset of V. Its width is at most w, so finite Dilworth partitions F into at most w chains; pad by empty chains. For any J in the ball, both I intersect F and J intersect F are initial segments on each chain. Record the signed differences of their lengths x_1,...,x_w. This is injective on the ball, since outside F the membership is fixed, and each intersection on a chain is determined by its length. Also sum |x_i|=|I triangle J|<=r by the exact metric. A vector with exactly j nonzero coordinates has binom(w,j) choices of support and 2^j choices of signs; the number of positive magnitudes with sum at most r is binom(r,j) (sum composition or stars-and-bars). This proves the displayed bound. For an upper ball the x_i are all nonnegative; for a lower ball all nonpositive, giving binom(w+r,w). To attain the bounds let Q be a disjoint union of w copies of the integer chain, with reference cut at zero on each. A finite change is exactly an arbitrary integer cut shift in each coordinate, so L is Z^w and the distance is the L1 metric. For w=0 it is a singleton. If width is infinite, the simultaneous-addability argument gives arbitrarily large degrees, so no finite uniform radius-one bound is possible. This is an analytic companion; its independent review and scoped novelty remain pending.

## 5. Review scope

Critic mathematical ACCEPT; source text checked in the October paper and November indexed author notebook. No claim of exhaustive external priority, no Lean formalization, and no change to the verified original count. The representation and growth corollaries should be assessed independently.
