# Excess-one exclusion and order-three symmetry reduction at 8 × 8 × 39

Agent 37, 2026-12-04. New necessary conditions for Alm–Miller's Problem 3; not an unrestricted upper bound.

For an 8 × 8 binary layer, let R be the number of colored monochromatic rectangles, U the sum of squared deviations of column weights from 4, and D the sum of f(x)=(x-1)(x-2)/2 over row pairs and colors, where x is the number of common columns of the given color. The previous exact identity gives R=40+U+D; the transpose gives R=40+U'+D'. In a box-free stack of 39 layers the sum of excesses E=R-40 and omitted colored slots is 8. See [minimum-layer structure](minimum-layer-frontier-agent37.md).

## 1. No excess-one layer

If E=1 and U=0, the total number of ones is 32. Since U' is congruent modulo 2 to the total number of ones minus 32, U'=0. Both rows and columns balance, so the common-zero and common-one counts of each row pair agree and D is even, a contradiction.

If U=1, complement if needed to make the total number of ones 33. Then U'=1, D=D'=0. There is exactly one weight-five row and one weight-five column; all other rows and columns have weight four. For the special row and any other row, common-one minus common-zero equals one. Since both counts belong to {1,2}, each common-one count is two, summing to fourteen over the other seven rows. But the five columns supporting the special row each have at least three other ones, giving at least fifteen. Contradiction.

Thus at most four layers of a height-39 stack can be nonminimum.

## 2. Order-three symmetry

An order-three spatial symmetry g acts by independent row and column permutations, with no color change. In a minimum layer the graph of row pairs with common-one count one is C8 or two disjoint C4s, and likewise on the column side. Both graphs have automorphism groups of power-of-two order. Consequently no minimum layer is fixed by nontrivial g. The number s of fixed layers is divisible by three, and each costs at least two excess, so s is either zero or three.

Any g-fixed colored rectangle slot can only be used by a g-fixed layer, since otherwise its orbit repeats that slot.

* If the row and column permutations each have a single 3-cycle, there are 200 invariant colored slots (two colors and ten pairs of individually fixed vertices per axis). At most three fixed layers supply at most 128 rectangles; at most eight more slots can be omitted. Impossible.
* If one axis is fixed pointwise, any fixed layer repeats a triple of columns (or rows), giving three identical pairs whose two color support counts sum to eight. Each pair contributes at least six to the appropriate D, so no fixed layer is possible. There are at least 56 invariant slots, impossible.
* If one axis has a single 3-cycle and the other two 3-cycles, transpose if needed so five rows are fixed. In any fixed layer of excess at most two, each of these rows has weight three, four or five. It must be all ones on one column triple and all zeros on the other, because the two remaining columns cannot repair two equal triple values. Three of the five rows have the same choice. Their three pairs each have common-one and common-zero counts at least three, giving D at least six. Thus every fixed layer has excess at least three, excluding s=3. But there are twenty fixed colored slots, excluding s=0.

The only remaining order-three action has two 3-cycles and two individually fixed vertices on each axis.

## 3. Remaining action: exact excess budget

There are exactly two invariant colored slots, given by the fixed 2 × 2 block. A fixed layer either uses one of those slots (if the block is monochromatic) or neither, so its rectangle count R is congruent to 1 or 0 modulo three. In particular E=4 is impossible.

In fact E=3 is impossible. It would require a monochromatic fixed block; complement to make it all ones. Each fixed row and column then has weight five (other possibilities two and eight would alone cost more than three excess). Thus U=U'=2, since moving rows/columns contribute imbalance in multiples of three; D=D'=1. The fixed rows must be all ones on opposite moving column triples, for if they picked the same triple the two common support counts would be at least five and three. Likewise the fixed columns pick opposite moving row triples. The fixed row pair already consumes the entire D through its common-zero count zero and common-one count two. Every moving row has weight four with exactly one one on the fixed columns. Its counts a,b of ones on the two moving column triples sum to three. Its common-one counts with the two fixed rows are 1+a and 1+b. Neither may exceed two, because no defect remains. This forces a+b at most two, contradiction.

It follows that:

* If s=3, all three fixed layers have excess two (E=2 or 5 or 6 or 8 are the possibilities below the budget, and a single E>=5 would exceed eight in combination with the other two). They use neither fixed slot. There are twelve full orbits of minimum layers, exactly two omitted colored slots, both invariant, and all 522 nonfixed slot orbits are occupied.
* If s=0, both invariant slots are omitted. The excess is a multiple of three, and every nonminimum full layer orbit costs at least six. Either all thirteen full layer orbits are minimum, leaving eight omitted slots, or exactly one full orbit has excess two in each layer, leaving only the two invariant slots omitted.

This reduces order-three symmetry to three explicit packing regimes without any assumption that the entire stack consists of minimum layers. No unrestricted nonattainment follows; the current exact-height interval remains 30–39. Independent review and scoped novelty assessment pending.
