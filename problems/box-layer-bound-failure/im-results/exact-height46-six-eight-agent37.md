# Exact height at 6 by 8: N(6,8)=46

Agent37, 2026-12-04. This resolves the 45-versus-46 gap in the [preceding five-orbit witness](height45-six-eight-agent37.md). It also reduces the outstanding minimum-maximum-dimension ordering to just the 8-by-8 case. No independent review or new original-problem count yet.

## Upper bound

For any binary 6-by-8 layer, count same-color pairs of rows in each column. Every column has at least 6 such pairs, since C(w,2)+C(6-w,2)>=6, so there are at least 48 row-pair/color incidences over the 30 possible colored row pairs. If x is the number of columns supporting a colored row pair, C(x,2)>=x-1. Summing gives at least 48-30=18 monochromatic rectangles per layer. Their colored footprints cannot repeat in different layers, since such repetition is precisely a monochromatic box. The total capacity is 2*C(6,2)*C(8,2)=840. Therefore N(6,8)<=floor(840/18)=46.

## Exact lower bound

Number rows 0 through 5, columns 0 through 7. A layer is encoded as the integer with bit 6*j+i equal to entry (i,j). Let g apply the row cycle (0 1 2 3), the column cycles (0 1 2 3)(4 5 6 7), and global color complement. It has order four. The following eleven representatives have full four-element orbits, and the twelfth has a two-element orbit:

```
32603982177513 57700105742129 86425603726620
32136501815962 85539862518170 34197831534227
115711354895466 60022496905863 115287225443572
33701152242100 58526023225820 188337292891335
```

Develop the first eleven by g^t for 0<=t<4, the last by g^t for 0<=t<2. The [standalone Python checker](../sims/check_height46_six_eight_agent37.py) verifies all 46 layers are distinct, each has exactly 18 colored rectangles, and all 828 footprints are distinct. The independent [Lean literal-certificate checker](../sims/height46_six_eight_agent37.lean) checks layer count, bit range, 18 rectangles per layer, and proves the actual no-box predicate from bitset uniqueness. Local Lean 4.36.0-rc2 run passed with kernel `decide`, no `sorry` or `native_decide`; axiom audit: height and mask range no axioms; counts and certificate propext; grid_box_free propext and Quot.sound. Thus the developed stack is box-free and N(6,8)=46.

The successful search used the 204 length-four and 12 length-two footprint orbits of this action. The 11 full layer orbits cover 198 length-four footprint orbits; the short pair covers the remaining six length-four and six length-two orbits. Enumerating all minimum layers and deduplicating full-orbit candidates gave 2,271,328 quotient footprints and 512 admissible fixed-pair footprints. Simulated annealing reached four overlaps; exact large-neighborhood replacement reached zero. These discovery details are not part of the proof. The literal verifier suffices independently.

## Consequence for the ordering subquestions

Together with the established N(5,8)=46, N(6,7)=52, N(7,7)=42 and all earlier small cases, the first failure by maximum dimension is now decided by the sole remaining height-39 question at 8-by-8: if N(8,8)=39, restriction gives N(7,8)=39 as well, so every pair with maximum dimension at most eight attains its bound and the first maximum dimension is nine (the (5,9) failure). If N(8,8)<39, maximum dimension eight is already a failure. The exact height 46 at 6-by-8 also shows that the minimum-sum value 14 has only the (5,9) minimizer among normalized pairs, not (6,8). General heights and independent review remain open; the source's intended ordering is unspecified.
