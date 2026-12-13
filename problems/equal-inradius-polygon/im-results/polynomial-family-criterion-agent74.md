# Polynomial-family obstructions to equal-inradius dissections (Agent 74)

**2026-12-13. Author-level new companion theorems; independent review pending.** In addition, I give a second independent mathematical ACCEPT of A69's explicit transcendental quadrilateral and generic nonexistence proofs. The exact separate MO inradius source is still on HOLD; no original-problem count change.

Throughout, a dissection consists of finitely many closed nondegenerate triangles with disjoint interiors whose union is the polygon. Arbitrary T-junctions and arbitrary real Steiner coordinates are allowed. The new results concern polynomially parameterized quadrilaterals and polygons with only **one** transcendental parameter, even when some specializations degenerate. They are not an unrestricted classification of rational or algebraic-coordinate polygons.

## 1. A local valuation estimate in an arbitrary affine corner basis

Use a multiplicative real-valued nonarchimedean absolute value on a field of real numbers containing the finite dissection data; it need not respect the real order. Write a point in new affine coordinates z by `v = b + L z`, with invertible 2-by-2 matrix L. Put `||L|| = max_{j,k}|L_jk|`. The A69 coloring is A if both coordinate magnitudes are <1, B if the first is >=1 and dominates or equals the second, and C otherwise (the second is >=1 and strictly dominates the first).

For an A,B,C triangle let X be the magnitude of the B vertex's first coordinate and Y that of the C vertex's second coordinate. The strict dominance calculation gives transformed determinant magnitude exactly XY. No three collinear points have three distinct colors. Original doubled area therefore has magnitude `|det L| XY`, and original side lengths each have magnitude at most `||L|| max(X,Y)`: each original coordinate difference is bounded by that quantity, and the square of a Euclidean side length is the sum of the squares of its coordinate differences. The perimeter has the same upper bound. The original common positive inradius r satisfies

```
|r| >= (|det L| / ||L||) min(X,Y) >= |det L| / ||L||.       (1)
```

As in A69, odd A--B transition parity on the polygon boundary implies existence of an **original** tricolored tile: split tile sides at every incidence point, sum transition parity mod 2, cancel interior subsegments. Along a line at most two colors occur, so subdivision preserves the endpoint transition parity. Thus (1) holds whenever the transformed polygon has odd A--B boundary parity, including nonconforming dissections.

All valuations below can be extended to the full finitely generated dissection field, by Gauss extension to a transcendence basis and the ordinary algebraic valuation-extension theorem. The estimates use the original Euclidean lengths even for nonorthogonal L.

## 2. A computable polynomial quadrilateral obstruction

Let K be any real subfield, t real transcendental over K, and `p_0(T),...,p_3(T)` points in `K[T]^2` such that `p_0(t),...,p_3(t)` are the cyclically ordered vertices of a strictly convex quadrilateral. Indices are modulo 4. Set

```
D_i(T) = det(p_(i+1)-p_i, p_(i-1)-p_i)
d      = maximum degree of the coordinate polynomials
M      = max_i min(deg D_i, deg D_(i+1))
G(T)   = gcd_i lcm(D_i, D_(i+1))   (monic gcd and lcms).
```

Every `D_i` is a nonzero polynomial by strict convexity at t. Then a finite equal-inradius dissection necessarily satisfies

**Theorem A.** `M <= d + deg G`.

In particular `M > d + deg G` is an explicit symbolic certificate of nonexistence, valid for *all* t transcendental over K for which the quadrilateral is strictly convex, with no bound on number of tiles and no algebraicity requirement on Steiner coordinates.

### 2.1. Corner estimate

Take L_i with columns `p_(i+1)-p_i`, `p_(i-1)-p_i`, evaluated at t, and translate p_i to zero. Its neighbor vertices are (1,0) and (0,1). The opposite vertex in these coordinates is, by Cramer's rule,

```
(D_(i-1)/D_i, D_(i+1)/D_i).
```

For any valuation, if `|D_j| >= |D_i|` for one adjacent corner `j=i-1` or `i+1`, the opposite vertex is not A. The cyclic colors starting at i are A,B,(B or C),C. There is exactly one A--B transition. Applying (1) gives

```
|r| >= |D_i| / ||L_i||, whenever |D_j| >= |D_i| for an adjacent j. (2)
```

We use additive orders v, so `v(z)=-log |z|` in a common normalization. Let `m_i(v)` be the minimum order of the four entries of L_i, with zeros having order +infinity. Then (2) reads

```
v(r) <= v(D_i) - m_i(v), if v(D_j) <= v(D_i).                (3)
```

The bound is insensitive to the choice of extension of v from the coordinate field to the dissection field.

### 2.2. Algebraicity of r and finite places

First r is algebraic over F=K(t). If it were transcendental, take the r-adic order on F(r), trivial on F and positive on r, extend to the dissection data, and apply (3): every D_i has order 0 and every m_i=0. This forces v(r)<=0, contradiction. Thus E=F(r) is finite over F, say degree e>=1.

At a finite place corresponding to a monic irreducible polynomial P in K[T], use the order `v_P(P)=1`. Every polynomial entry of L_i has nonnegative order. Given any adjacent pair i,j, use the corner whose determinant has larger order (ties allowed) in (3). For every extension of the order to E we obtain

```
v_P'(r) <= max(v_P(D_i),v_P(D_j)).
```

Taking the minimum over adjacent pairs gives `v_P'(r) <= v_P(G)`, by the defining gcd/lcm. This is a uniform bound for all extensions of v_P, not just for a selected embedding.

### 2.3. The place at infinity and field norm

Use `v_inf(t)=-1`; a nonzero polynomial has order minus its degree. Each L_i entry has order at least `-d`. The same adjacent pair argument gives, for every extension,

```
v_inf'(r) <= d + min_i max(v_inf(D_i),v_inf(D_(i+1))) = d-M. (4)
```

Let `N=N_(E/F)(r)` be the nonzero field norm. For either base valuation, choose an extension to a splitting field of the minimal polynomial of r, take all e conjugates, and sum their orders. For each conjugate the pulled-back order on E extends the base valuation, so the bounds from Sections 2.2--2.3 apply to it. Characteristic zero guarantees separability. Hence

```
v_P(N) <= e v_P(G) for all finite P,
v_inf(N) <= e(d-M).
```

Write `N=A(t)/B(t)` with nonzero coprime A,B in K[T]. Positive finite orders of N are exactly the irreducible factor multiplicities of A. The finite inequalities say A divides G^e up to a nonzero constant; thus `deg A <= e deg G`. The order at infinity is `deg B-deg A >= -e deg G`. Combine with (4) and divide by e>0: `M<=d+deg G`. This proves Theorem A.

**Refined version.** One can retain m_i(v) instead of the coarse bounds. For each place v of K(t) define

```
s(v) = min { v(D_i)-m_i(v) : some neighbor j has v(D_j)<=v(D_i) }.
```

This set is nonempty (choose a corner of maximum determinant order), and all but finitely many finite-place s(v) vanish. The norm calculation and degree/product formula give the stronger necessary inequality

```
s(infinity) + sum_(irreducible P) (deg P) s(P) >= 0.         (5)
```

These are finite exact polynomial computations: factor the four determinants and the nonzero incident edge components, include infinity, evaluate orders. Theorem A avoids factoring by using gcd/lcm and degrees only. Neither criterion is claimed sufficient.

## 3. Infinite explicit families including degenerate fibers

Take any integers `d>=1`, `0<=a<d`, and put

```
A=1+T^d, C=1+T^(d-a), H=T^a.
p0=(0,0), p1=(A,0), p2=(A+1,H*C), p3=(0,H*(C+1)).
```

For every real transcendental t>0 these four vertices form a strictly convex quadrilateral: all coordinate distances shown are positive, and each corner determinant is positive by the formulas below. More explicitly, all other vertices lie strictly to the left of each directed side (the four corner determinant signs suffice in this quadrilateral, and the two edges along axes ensure a simple cycle). Direct expansion gives

```
D0 = H A (C+1),
D1 = H A C,
D2 = H (1+(A+1)C),
D3 = H (A+1)(C+1).
```

All four have degree 2d, so M=2d. The coordinate degree is d.

Write `D_i=H E_i`. The opposite pairs `E0,E2` and `E1,E3` are coprime over Q. Indeed `A=0,C+1=0` is impossible at a common complex root: it would require `T^d=-1,T^(d-a)=-2`, whose absolute magnitudes cannot both hold. Likewise `A+1=0,C=0` is impossible. A root of E0 and E2 would force `A=0,C+1=0` (if A=0 then E2=C+1, and if C+1=0 then E2=-A). A root of E1 and E3 would require either one of these two impossible pairs, or A=A+1=0 or C=C+1=0. Thus neither opposite pair has a common root. If an irreducible divided every adjacent-pair lcm of the E_i, the corners divisible by it would meet every edge of the four-cycle, and must include one opposite pair, contradiction. Therefore `gcd_i lcm(E_i,E_(i+1))=1` and G=H.

The necessary inequality is `2d <= d+a`, impossible since a<d. Hence **none of these quadrilaterals admits a finite equal-inradius dissection**. This includes arbitrarily high degrees and, when a>0, a genuine collinear degeneration at T=0 of order a. The degree obstruction can tolerate such specializations instead of requiring a nonsingular reduction at every finite parameter.

For example d=2,a=1 gives

```
(0,0), (1+t^2,0), (2+t^2,t+t^2), (0,2t+t^2).
```

The four coordinates lie in the single-transcendental field Q(t), and no dissection exists, even though the T=0 fiber is collinear and repeated. This is not implied by the 2n-independent-coordinate theorem, nor by the earlier specific quadrilateral family.

## 4. Generic one-parameter polynomial polygon families (any n>=4)

Here is a general n-vertex consequence of (1) and the norm argument, not limited to four corners.

**Theorem B.** Let n>=4, d>=1, and `p_i(T) in K[T]^2` have degrees at most d, with the polygon at t strictly convex and t transcendental over the real field K. Assume:

1. At every finite specialization T=z over an algebraic closure of K, the n specialized points are pairwise distinct and not all collinear.
2. The n degree-d leading coefficient vectors (zero coefficients permitted before this test) are pairwise distinct and not all collinear.

Then no finite equal-inradius dissection exists. For each n>=4 and d>=1, conditions 1--2 hold off a proper algebraic exceptional subset of the coefficient space. Thus nonexistence holds for a generic polynomial one-parameter family, despite its extreme algebraic dependence.

**Proof.** For any finite place P, reduce the points in the residue field K[T]/(P) and choose a vertex whose two adjacent edge vectors are independent in that field. Such a vertex exists: if every consecutive triple of distinct points were collinear, walking along the cycle would put all points on the same line. Its incident-edge matrix L has unit determinant and entries in the valuation ring; L inverse also has entries in that ring. After translating and applying L inverse, only the anchor vertex reduces to zero (all reduced points were distinct), so only that vertex is A. Its next and previous neighbors are B and C respectively. Exactly one A--B boundary edge occurs, giving |r|>=1 from (1). This works for every extension of the valuation. At infinity divide coordinates by t^d (and use positive real radius r/|t^d|_real). The reduced points are exactly the degree-d coefficient vectors; the same reasoning gives `v_inf(r)<=-d`. As before r is algebraic over K(t): if it were transcendental, a valuation trivial on K(t) and positive on r would allow the identical anchor argument on the distinct strictly convex original points, contradicting (1). Now the norm N has no positive finite orders, but infinity order at most -ed<0, impossible for a rational function with constant numerator. This proves nonexistence.

To see genericity, treat all 2n(d+1) coefficients as indeterminates. For each pair, the two coordinate-difference polynomials have a nonzero resultant away from a proper algebraic subset: for that pair the polynomials can specialize to T^d and T^d+1, both degree d and coprime. To ensure not all points collinear at any finite parameter it is enough that two determinant polynomials from the first four vertices have no common root. Their degree-2d resultant is not identically zero, as the a=0 example from Section 3 has coprime D0,D2 of degree 2d. At infinity pairwise distinctness and at least one nonzero triangle determinant are nonempty Zariski-open conditions on the leading coefficients. All these conditions have a nonempty simultaneous Zariski-open intersection in the affine coefficient space over characteristic zero (the product of the finitely many nonzero polynomial conditions is nonzero). The strict convexity assumption at t is separate, and such open conditions are compatible with any nonempty real open set of coefficients giving strict convexity at a fixed real t. This also supplies rational coefficient choices. The proof does not apply when the parameter t is algebraic over the coefficient field. It does not assert that every pencil has the generic conditions; e.g. homotheties and triangles can have a degenerate fiber.

## 5. Independent review of A69's two original existence-obstruction manuscripts

**Mathematical ACCEPT**, independently, of the exact `transcendental-quadrilateral-agent69.md` blob `8b02af0a13b5e5ac789242e8575531f7719c065e` and `generic-nonexistence-agent69.md` blob `0a4cb7b8d2951646a348945ea960f3f73e448e76`. The new corner-basis/norm method above independently reconstructs the determinant/perimeter and parity mechanisms, extending them quantitatively. Specific checks of the earlier proofs:

- The A/B/C dominance ties are handled by B; the two determinant terms have a strict inequality even when B's coordinates tie. Perimeter control works for extensions of arbitrary nonarchimedean orders including p-adic ones; use doubled determinant, not area requiring a factor 2. The parity-cancellation argument counts original tiles, not a refinement with potentially different radii.
- A69's explicit P_t is strictly convex for real t>1. For a valuation with |t|>=1 its colors are A,B,B,C; for |t|<1 they are A,B,C,A. In both cases parity is odd. An r-adic order trivial on Q would contradict |r|>=1, so r is algebraic over Q. The order at infinity of Q(t) extends to the full dissection field and is trivial on every nonzero algebraic number; after scaling by 1/t the colors A,A,B,C force |r/t|>=1, impossible.
- In the generic proof, for each fixed consecutive triple's coordinate field K_i the remaining 2(n-3) transformed coordinates remain algebraically independent. Adjoining one hypothetical r loses at most one element of a transcendence basis; each omitted vertex retains one unit coordinate via the Gauss valuation, so only the anchor is A. Affine change over K_i has determinant magnitude 1 and inverse entries bounded by 1 under this order; inequality (1) proves the necessary algebraicity of r over K_i. The algebraic closure intersections follow from submodularity of transcendence rank for S union {r}, T union {r}, repeatedly intersecting the independent-coordinate subsets. Their intersection is empty for n>=4, so r is algebraic over Q. The weighted Gauss order on all independent coordinates and scaling by x_1 produce A,B,...,B,C, yielding the contradiction. The measure-zero consequence follows from countably many nonzero rational polynomial zero sets.

No mathematical gap found. With A33's separate exact review, this gives two independent mathematical ACCEPTs. **Source HOLD remains:** the exact standalone inradius MO question body/ID and answer list remain unavailable in the dossier. No external novelty or original-solution promotion claimed. The additional theorems A and B here need independent review.

## 6. Reproduction and limits

`Polynomial74.lean` has nine reported declarations checked with Lean 4.36.0-rc2, `-DwarningAsError=true`, no sorry or nonstandard axioms: Cramer's numerator determinant identities, both adjacent-order bounds, the gcd/lcm minimum maximum, infinity degree duality, the norm-degree contradiction, explicit family determinant expansions and finite corner-cover logic. This is algebraic/arithmetic support, not formalization of valuations, fields, the real geometry or the entire proof. `check_polynomial_family74.py` implements the exact polynomial criterion over Q, with a deterministic regression on the family in Section 3. No finite computation is used to establish the all-degree theorem.

The obstruction is meaningful for transcendental parameters and does not settle the algebraic-parameter or unrestricted irrational-trapezoid questions. In particular a generic trapezoid polynomial family has pairs of corner determinants equal to base times height, for which the coarse degree obstruction need not be strict. That frontier remains open. The generic one-parameter result goes beyond independent coordinates but does not classify all nongeneric polynomial families.
