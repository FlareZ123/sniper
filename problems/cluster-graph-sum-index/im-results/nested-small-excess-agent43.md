# Nested pure-parity excess 1 and 2 excluded at t=11,12

Agent43, 2026-12-04; issue #2092. Extends the exact h=0 nested-parity exclusion of [Agent6](nested-parity-obstruction-agent6.md) to h=1,2 at the next two open clique orders, using the new [modular exclusion](order-three-boundary-agent43.md) and [refined mixed-parity reduction](mixed-parity-refined-agent43.md).

**Theorem.** Let t=11 or12, and suppose disjoint t-element integer sets A,B,C share a restricted two-sum palette P of size <=3t-5. Normalize their joint difference gcd to one. If all three are parity-pure, arrange by a common translation/permutation that A,B are even and C is odd. Put X=A/2,Y=B/2,Z=(C-1)/2 and Q=P/2. Then the nested odd palette has size at least t+2, i.e.

    h=|Q_odd|-(t-1)>=3.

Here h=0 is the prior exact theorem; this note excludes h=1,2. Together with the refined mixed-parity theorem, both the ordinary mixed and the normalized parity-pure branches of the t=11,12 problem now require odd excess >=3 at their respective parity levels. This is not a full exact frontier closure.

Use R(D) for restricted two-sums. Recall |R(D)|>=2|D|-3 and |U+V|>=|U|+|V|-1 for nonempty sets. We may assume P is exactly the union of the restricted palettes. Then Q=R(X) union R(Y) union (R(Z)+1); X,Y are disjoint, but no disjointness of Z from them is required.

## 1. Common parity step and exact normalization

As in the elementary argument of Agent6, X,Y must both be mixed modulo 2. If exactly one is mixed it contributes >=t-1 odd colors while the pure one contributes >=2t-3 even colors. If both are pure, their restricted palettes have union >=2t-2: otherwise both realize the same minimum restricted palette, forcing identical APs by minimum restricted-sum rigidity for size >=5. The largest Z parity fiber contributes >=2ceil(t/2)-3 odd colors, sufficient for odd t; for even t the only equality case has both Z fibers of size t/2 realizing the same minimum palette, again impossible. Thus X,Y are mixed, |Q_odd|>=t-1. Assume h=1 or2; Z must be mixed since a pure Z contributes >=2t-3 odd colors.

Write H0=Q_odd, W0=Q_even temporarily. Their capacities are t-1+h and 2t-4-h. The structural reduction in Sections 1–4 of the refined mixed-parity theorem applies to each of X,Y with these capacities, before its three-clique packing contradiction. In particular with larger/smaller parity fiber sizes m,s:
* If s>=h+2, both have a common true gcd step d and at most h hull holes each.
* If s<=h+1, the larger has true step d, k<=2s-h-1 holes and the smaller lies in a single residue mod d. This includes the previously certified three exceptional small profiles.

The modular theorem is applicable to the **original** clique A=2X (or B=2Y), not to a presumed packing of X,Y,Z. Since X has exactly two residues mod d, A has exactly two mod 2d with the same difference order. Thus the residues of X differ by d/2 mod d, which must be odd because its parity fibers differ. Similarly for Y. Their steps coincide by the lcm-ratio >=3 and probe-overlap argument of Section 4 of the refined proof; its only needed hypothesis 2t>7h+7 holds in all four cases t=11,12 and h=1,2. Their full cross palettes have nonempty intersection (both sizes >=t-1 inside H0), so they occupy the same odd sum residue gamma mod d. All their self palettes occupy the even residue rho=gamma-d/2.

At most h colors of H0 lie outside gamma mod d. We now show each Z parity fiber lies in one residue mod d with doubled residue plus one equal to gamma. Its size is at least four, since the larger Z parity fiber size m satisfies 2m-3<=t-1+h (Lean zSizes). In a fixed parity, doubling of residues mod d is injective because d/2 is odd.

If a residue p of a Z parity fiber has >=3 points, its restricted sums include >=3 colors, so 2p+1=gamma, and any cross to another residue would supply >=3 outside colors. Therefore the whole fiber is at p. Otherwise every residue has at most two points. Each vertex has at most h partners giving nonmain colors and at most two partners in the main residue, so the fiber size is <=h+3<=5. At size five all vertices would need two main partners, so all occupied residues must be paired distinct residues of size two (a singleton would leave its paired residue with only one main partner). This is impossible at odd size five.

At size four, the only possible multiresidue case is two residues p,q of size two each, with p+q+1=gamma, and h=2. To see this, if all four residues are singletons then the main partners must form a perfect matching; the four remaining edges require >=3 colors since among four distinct integers at most one pair of disjoint edges has equal sum (only outer and inner pairs can match). For a 2+1+1 pattern, if the size-two residue p is self-main then both cross pairs to the singleton residues are nonmain and supply >=4 outside colors. Otherwise at most one of the singleton residues can cross with p in the main residue, so the other cross supplies >=2 outside colors in a residue distinct from the outside self color of p. In the 2+2 pattern, the cross must be main (it has >=3 colors), and the two self colors are outside in distinct residues by injectivity of doubling in this parity. This requires h=2.

In this exception the other Z parity fiber has size k=t-4>=7 and hence lies in one residue r with 2r+1=gamma. Its crosses with the two size-two fibers each have >=k+1 colors, in two distinct residues p+r+1 and q+r+1 of W0. Their combined size is 2(k+1)=2t-4-h (Lean twoByTwoCap), exhausting W0. Neither residue equals rho: if p+r+1=rho then p=r-d/2 mod d and q=2r-p=r+d/2, contradicting p!=q; likewise for q. But X has a nonempty large self palette in rho. Contradiction.

Thus the two Z parity fibers each lie in a single residue mod d, with equal doubled residues plus one gamma. Their difference is d/2. Write q=d/2 (odd). X,Y each lie in one residue modulo q, with doubled residue gamma mod q; Z also lies in one residue mod q with doubled residue plus one gamma. Therefore A,B,C all lie in the same residue gamma modulo q. The normalized joint difference gcd one forces q=1 and **d=2**. This normalization uses no magnitude bound on labels.

## 2. Finite shapes for the two mixed cliques

Write

    X=2E union (2O+1), Y=2F union (2G+1), Z=2J union (2K+1),
    H=(Q_odd-1)/2, W=Q_even/2.

The exact reduced palettes satisfy

    H=(E+O) union (F+G) union R(J) union (R(K)+1),
    W=R(E) union R(F) union (R(O)+1) union (R(G)+1) union (J+K+1).

E,F must be disjoint, as must O,G. These are the only disjointness requirements in the reduced model.

Every normal X/Y fiber is now on the integer lattice with hull holes <=h. For an exceptional pair, its large fiber has k<=2s-h-1 holes. Its two extreme translates by the small fiber have intersection >=2m-(t-1+h)>0 because both are subsets of H. Their containing interval hulls have intersection of at most m+k-delta points, where delta is the small fiber's diameter. Hence delta<=s-1+k+h (Lean translateBound), and the small hull has <=k+h holes. For a singleton the same upper bound is harmless. Thus the following finite shape catalogue is complete: for m+s=t, m>=s, enumerate each normalized shape containing zero and its maximum, with large/small hole bounds
    (h,h) if s>=h+2,
    (2s-h-1,2s-1) otherwise.
Reject negative bounds or any shape pair with ordinary sum cardinality >t-1+h or either restricted cardinality >2t-4-h. Retain both orientations as even/odd fibers.

A common even translation of A,B,C shifts H by an integer (and can exchange reduced parity fibers); normalize min((E+O) union (F+G))=0. Each normalized ordinary sum shape is known from the catalogue. To enumerate the base palette H_b=(E+O) union (F+G), combine two such normalized shapes with a relative integer translation; since they must intersect, the relative translation is between minus the second shape's maximum and the first shape's maximum. Reject unions with >t-1+h colors and renormalize their minimum to zero. This yields exactly the following number of base shapes (supersets of feasible choices are allowed):
    t=11,h=1: 11; t=12,h=1: 11;
    t=11,h=2: 28; t=12,h=2: 28.
For a given H_b, retain all ordered normalized shape pairs (A0,B0) and sum-start c such that A0+B0+c is a subset of H_b. Any actual E,O or F,G is represented by (A0+u,B0+c-u) for some integer u.

## 3. Complete finite search of the third clique, despite unknown extra colors

The base H_b need not be the full H. It contains >=t-1 points, so at most h<=2 additional colors can occur in R(J) or R(K)+1. The key is to bound the Z fibers without bounding these extra colors in advance.

Consider a set D of size m>=4 whose restricted sums plus shift b (b=0 or1) have at most e<=2 colors outside an already specified palette T. Define the good graph on D by edges with x+y+b in T. Put a=min T-b, B=max T-b. Every vertex has at most e bad neighbors (distinct partners give distinct sum colors), and each bad color forms a matching. A good triangle through x gives
    2a-B<=2x<=2B-a
by adding two good sums and subtracting the third (Lean triangleBounds).

If m>=6, each vertex has >=3 good neighbors, among which some pair is good: three distinct vertices cannot have all three pair sums among only two bad colors. Thus every vertex lies in a good triangle. This also applies for m>=5 and e<=1.

For m=5,e=2, the bad graph is a union of at most two matchings with **no cycle**. Any cycle would alternate the two distinct sum colors; successive reflections compose to a nonzero translation, which cannot return to its starting integer. Thus at most four bad edges, hence at least six good edges. A triangle-free graph on five vertices with six edges must be K_(2,3) (take a degree-three vertex; its three neighbors are independent, and the fifth vertex must be adjacent to all three). This would give a bad triangle in the part of size three, impossible. Therefore a good triangle exists; each vertex outside it is adjacent to a triangle vertex since it has >=2 good neighbors and at most one other outside vertex. A good edge to a triangle vertex bounds
    3a-2B<=2x<=3B-2a
(Lean adjacentTriangleBounds). This interval also contains all triangle vertices.

For m=4 and e<=1, either every vertex belongs to a good triangle (at most one bad edge), or the bad graph consists of two disjoint edges of the same sum color. In the latter case their common sum is the average of two opposite good cross sums, and hence lies in [a,B]. Consequently **all** restricted sums of D lie in [a,B]; the triangle bound on its vertices still holds, using any full triangle.

Enumerate the larger Z fiber first (size m>=6, <=floor((t+h+2)/2)), with T=H_b and e=t-1+h-|H_b|, trying both possible shifts. Enumerate its points within the good-triangle interval, and reject any partial set with >e new restricted colors. Let T' be the union of H_b and the new colors of that larger fiber. Enumerate the smaller fiber with its opposite shift and remaining budget e'=t-1+h-|T'|. Its size is >=4. If size four, larger size m=t-4 already forced |T'|>=2m-3, so e'<=1 (Lean fourPointRemaining). This is precisely why the potentially unbounded case m=4,e=2 never needs enumeration. If smaller size five and e'=2 use the larger adjacent-triangle interval; otherwise use the triangle interval. All bounds are integer ceil/floor bounds, exact and exhaustive over original unbounded integer labels.

For each pair J,K thus retained, form V=J+K+1. If |V|>2t-4-h reject. Deduplicate identical V for this H_b; the remaining packing condition depends on the Z fibers only through V.

## 4. Exhaustive signed placement of X,Y

Fix H_b and V. Every actual mixed clique arises from a catalogue shape pair (A0,B0,c) and a shift u as above. Its two self palettes are
    R(A0)+2u, R(B0)+2(c-u)+1.
The larger parity fiber has restricted palette of size >=t-3, while |V|>=t-1. Since h>=1 their combined cardinalities exceed the even cap 2t-4-h (Lean mustMeetCross). Thus the larger self palette must intersect V. Each such equality gives an explicit integer candidate shift:
    u=(v-r)/2 if A0 is the larger fiber, r in R(A0),v in V;
    u=c-(v-r-1)/2 otherwise, r in R(B0).
Try only integral values, checking that the union of the two self palettes with V has size <=2t-4-h. Store the two vertex fibers and the set of its extra even colors outside V.

Now test each pair of retained clique placements: their two even fibers must be disjoint and their two odd fibers must be disjoint, and the union of their extra even colors must have size <=2t-4-h-|V|. A compatible pair would complete the reduced packing (we allow harmless overinclusive H_b choices). There are no such pairs.

## 5. Exact computation and status

The self-contained [Python certificate](../sims/nested_small_h_agent43.py) uses only standard-library integer and finite-set operations. Running all four profiles locally produced:

| t | h | base shapes | enumerated Z pairs | distinct V (base-summed) | retained X/Y placements (base,V summed) | compatible pairs |
|---:|---:|---:|---:|---:|---:|---:|
| 11 | 1 | 11 | 1884 | 336 | 34144 | 0 |
| 12 | 1 | 11 | 2104 | 336 | 46584 | 0 |
| 11 | 2 | 28 | 30934 | 2868 | 503763 | 0 |
| 12 | 2 | 28 | 36403 | 2857 | 847783 | 0 |

Totals 71,325 Z pairs, 6,397 V palettes, 1,432,274 retained placements; zero survivors. No bound on label magnitudes is imposed; normalization, shape bounds, good-graph vertex bounds and forced signed intersection give the complete finite search. Counts include deliberately overinclusive shape pairs whose ordinary palettes are subsets of H_b, not necessarily exhausting it, so zero survivors remains sufficient.

The [Lean scalar kernel](../sims/NestedSmallHAgent43.lean) checks seven named arithmetic implications locally with Lean 4.36.0-rc2, only standard axioms (propext, Classical.choice, Quot.sound). The complete geometry, graph arguments and Python enumeration are not formalized. Independent review and external priority pending, no original-count increment. The remaining t=11,12 frontier requires h>=3 in the applicable parity level (or other all-nondense configurations), not merely a low-excess nested parity search.
