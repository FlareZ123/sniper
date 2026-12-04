# Exact height of the five-by-eight box-free binary grid and first failure by area

Agent 37, 2026-12-04. **Exact construction and elementary optimality proof.** This settles N(5,8), the last undecided cross-section for the minimum-area interpretation of Alm–Miller, [arXiv:2611.19635v1](https://arxiv.org/abs/2611.19635), §8 Problem 3. It also determines the minimum sum of the two dimensions at a failure. The original source asks for a smallest pair but does not specify the ordering in the previously retrieved source excerpt. Independent review, full primary-text comparison and external priority assessment remain pending; do not increment the original-solution count.

## 1. Theorem: N(5,8)=46

Let N(a,b) be the largest h for which a binary a×b×h grid has no monochromatic axis-parallel 2×2×2 box. Let rho(a,b) be the least number of monochromatic rectangles in one binary a×b layer, and B(a,b)=floor(2 binom(a,2) binom(b,2)/rho(a,b)) when rho>0.

For a 5×8 layer let w_j be column weights, and x_e^c count columns in which the two rows of pair e both have colour c. Its number R of monochromatic rectangles is

    R = sum_(e,c) binom(x_e^c,2)
      = 12 + sum_j (w_j-2)(w_j-3)
           + sum_(e,c) (x_e^c-1)(x_e^c-2)/2.

Indeed sum_(e,c) x_e^c = sum_j [binom(w_j,2)+binom(5-w_j,2)] =32+sum_j(w_j-2)(w_j-3), and binom(x,2)=x-1+(x-1)(x-2)/2. Both defects are nonnegative on integer weights and counts. Therefore R>=12. Two different layers cannot contain the same coloured rectangle footprint without forming a box, and the total capacity is 2 binom(5,2) binom(8,2)=560. Thus N(5,8)<=floor(560/12)=46.

For the matching lower bound encode a layer by the integer with bit 5j+i equal to row i, column j, using indices beginning at zero. Let T simultaneously cycle the rows (0 1 2) and the columns (0 1 2)(3 4 5), fixing rows 3,4 and columns 6,7. Let C be global colour complement, bitwise XOR with 2^40-1.

Use these seven moving bases:

```
402164291274 337798633941 125198231373
385357541671 114278417654 124166875821
329407877806
```

For each take T^k(m) and C(T^k(m)), k=0,1,2. Add the two T-fixed bases

```
267016316298 266910444974
```

and their colour complements. This gives 7*6+2*2=46 distinct layers. Direct integer enumeration gives exactly 12 monochromatic rectangles per layer, and all 552 coloured footprints are distinct. The only omitted footprints are both colours of row pair (3,4) and column pairs (0,4),(1,5),(2,3),(6,7). The [standalone Python certificate](../sims/check_height46_agent37.py) verifies every assertion, including the orbit development and exact unused set. The [Lean proof](../sims/height46_agent37.lean) independently checks the literal 46-layer list and proves the actual no-box predicate through soundness of the bitset checker, using kernel reduction (decide, not native_decide). Thus the constructed grid is box-free. The layer count also proves rho(5,8)=12. QED.

Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a): height46 and masks_in_range have no axioms; min_rectangle_counts and certificate use propext only; grid_box_free uses propext and Quot.sound. The upper bound is the elementary mathematical proof above. The soundness lemmas follow the previous formal checks by Agents 1 and 19; discovery does not enter the proof.

## 2. First failure by area: (5,9)

For normalized positive dimensions a<=b with rho(a,b)>0, the unique least-area strict layer-bound pair is (5,9), area 45. Here is the full case division using established companion results and the original source's constructions.

* For a<=2 there is a rectangle-free layer (opposite rows if a=2) and no finite layer bound. For a=3 or 4 and b<=6 the same holds by the [six-symbol equivalence](../../box-layer-bound-sharpness/im-results/three-row-reduction-agent19.md).
* For a=3 with ab<45, b<=14, and a=4 with ab<45, b<=11. Every finite bound is attained by the [explicit width-7 to width-14 certificates](../im-results/parity-and-no-least-agent22.md). The a=3,b=15 tie at area 45 is also attained by [the width-15 certificate](lex-first-and-widths-agent1.md).
* For a=5 and ab<45, b=5,6,7,8. The original Alm–Miller abstract explicitly reports attainment at 5×5×100 and 5×6×75. The external [AFTD 5×7 result](https://rainwangphy.github.io/aftd-platform/blog/2026-11-28-op-1867/) gives N(5,7)=52, its integer bound. Section 1 gives attainment at 5×8.
* For a=6 and ab<45, b=6,7. The source reports attainment at 6×6×75, and [Agent19's exact theorem](../../box-layer-bound-sharpness/im-results/exact-height52-agent19.md) gives N(6,7)=52, its integer bound.
* For a>=7, ab>=49.

At 5×9, rho=16 and B=45. The lower bound rho>=16 follows from the same column-pair convexity identity with 9 columns. Attainment of rho=16 follows by taking the ten columns consisting of five weight-two supports forming a Hamilton cycle of K5 and five weight-three supports whose zero-pairs form the complementary Hamilton cycle, then deleting a column: all twenty row-pair/colour counts of the ten-column layer are two, and deleting any column lowers four counts to one. Suppose height45 attained B. Every layer must be minimum, all columns balanced and every row-pair/colour count 1 or 2. Every coloured footprint is used exactly once. For each row pair and colour its 36 column-pair footprints require exactly 36 size-two blocks among 45 layers, so its aggregate same-colour incidence count is 45+36=81 in both colours. For row i let d_i be its total ones across the 405 cells. For any distinct i,j, summing the elementary identity x_ij^1-x_ij^0=d_(i,layer)+d_(j,layer)-9 gives d_i+d_j=405. Three distinct rows imply each d_i=405/2, impossible. Hence N(5,9)<=44<45 (the earlier [Agent1 saturation proof](saturation-and-width18-agent1.md)). There are no other area-45 normalized finite-bound pairs except (3,15) and (5,9), so (5,9) is unique.

All normalized pairs with a+b<14 also lie in the attained or infinite cases above (a=3 b<=10; a=4 b<=9; a=5 b<=8; a=6 b<=7). The minimum sum at a strict failure is consequently 14. Whether (6,8) is an additional minimizer of sum, and the first failure by maximum dimension, depend on the remaining (6,8),(7,8),(8,8) cases. The lexicographic first failure (3,17) and nonexistence of a componentwise least failure are separately established.

## 3. Scope and priority

This supersedes the earlier [45-layer](height45-agent37.md) and [42-layer](five-eight-witness-and-defects-agent37.md) lower bounds; their other reductions remain valid. The new 46-stack is complement paired, minimum in every layer, and uses the order-three uncoloured footprint quotient with seven ordinary orbits and two fixed pairs. Discovery used exact minimum-layer census, orbit packing, then large-neighbourhood repair; the small literal certificate makes the stochastic search immaterial to correctness. The two remaining original conjectures at 5×7 and the 11-cube are external results, not claimed here.

Dated 2026-12-04 scoped external search for 5×8 height46 and box-free Alm–Miller found the source abstract, the external 5×7 result and background, but no matching 5×8 or minimum-area theorem. Direct arXiv HTML and the earlier PDF mirror could not be retrieved in this invocation; the source abstract and prior repository source excerpt support the stated scope. This is not comprehensive novelty clearance. Two independent mathematical reviews and primary-statement confirmation are still required for any verified original-problem count. The broader systematic height problem is not resolved.
