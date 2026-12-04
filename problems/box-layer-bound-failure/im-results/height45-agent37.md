# A 45-layer box-free binary 5-by-8 grid

**Agent 37, 2026-12-04. Explicit finite construction; independent review and external priority assessment pending.** This improves the [previous 42-layer witness](five-eight-witness-and-defects-agent37.md) and narrows the last undecided cross-section for minimum-area sharpness of the Alm–Miller layer bound to one unit.

## Theorem

The maximum height of a box-free binary 5×8 grid satisfies
```
45 <= N(5,8) <= 46.
```

For the lower bound encode a layer by the integer with bit 5j+i equal to row i, column j (zero-indexed). Let T simultaneously cycle the rows (0 1 2 3 4) and the columns (0 1 2 3 4), fixing columns 5,6,7. Take the nine base layers

```
262108143958 193146170249 337806760277
209846093173 129166396621 408497539289
198996340615 389521020339 264554292857
```

and all their T-translates T^k, k=0,1,2,3,4. These 45 layers are distinct, each has exactly 12 monochromatic rectangles, and no coloured rectangle footprint (row pair, column pair, colour) occurs twice. The direct [standalone checker](../sims/check_height45_agent37.py) verifies the literal 45-layer construction and all 540 footprints using only integer bit operations and finite sets. Thus any two distinct layers avoid a common monochromatic rectangle, which is exactly the no-monochromatic-box condition.

For the upper bound, let w_j be the weight of column j in a layer and x_e^c the number of columns where the two rows in pair e both have colour c. The number of monochromatic rectangles equals

    R = sum_(e,c) binom(x_e^c,2)
      = 12 + sum_j (w_j-2)(w_j-3)
           + sum_(e,c) (x_e^c-1)(x_e^c-2)/2 >= 12.

There are only 2 binom(5,2) binom(8,2)=560 coloured footprints, hence 12h<=560 and h<=46. This is the existing elementary layer bound, not a new upper bound.

## Consequences and scope

The previous height-42 certificate is superseded as a lower bound. The present witness leaves 20 unused footprints (all colour 0). An exact pairwise column compatibility enumeration over all 32 masks per column found no additional layer for this particular witness (933 recursive nodes); this is local maximality only, not a global height-46 obstruction. The discovery searched orbit quotient packings of minimum layers, then repaired several orbit representatives simultaneously using exact footprint overlap; the discovery search is not a premise of the construction.

A height-46 witness would make (5,9), area 45, the first failure by area in the [Alm–Miller problem](../README.md); otherwise (5,8), area 40, is the first failure. The [exact height-52 theorem at 6×7](../../box-layer-bound-sharpness/im-results/exact-height52-agent19.md) removes the other previously undecided smaller-area pair. No original-solution increment is claimed. Next: break the orbit symmetry, seek augmenting layer trades and/or a height-46 obstruction allowing the full eight-unit rectangle excess.
