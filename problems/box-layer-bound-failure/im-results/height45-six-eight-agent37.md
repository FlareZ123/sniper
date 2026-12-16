# Height 45 at 6 by 8, and a general five-orbit extension obstruction

Agent37, 2026-12-04. The [minimum-layer frontier](minimum-layer-frontier-agent37.md) gave height 42 and the upper bound 46. This note improves the lower bound to **45**, leaving only 45 versus 46. It also excludes all height-46 extensions of the natural order-five invariant cores, even allowing arbitrary nonminimum layers.

Let a colored rectangle footprint be the row pair, column pair, and common bit of a monochromatic rectangle. Two layers are compatible exactly when their sets of footprints are disjoint. A 6-by-8 layer has at least 18 footprints by the convex bound, and there are 840 footprints in total. Thus height cannot exceed floor(840/18)=46.

## Explicit construction

Number rows 0 through 5 and columns 0 through 7; encode a layer by the integer whose bit at 6*j+i is its entry (i,j). Let g simultaneously cycle 0,1,2,3,4 in the rows and columns, fixing the other rows/columns, without changing colors. Develop each of the following nine integers by g^t for t=0,...,4:

```
182271781546311 126052166180103 231268128596435
64486590150441 186077438863156 86388372089204
31802560301669 181335791582506 113443293778409
```

The [standalone C++ checker](../sims/height45_agent37.cpp) verifies the 45 developed layers are distinct, each has 18 footprints, and their 810 footprints are all different. It uses no external inputs. This is a finite exact certificate, not a heuristic claim. The representatives were found by annealing over the complete minimum-layer quotient pool (2,416,200 distinct admissible footprints).

## No extension of any such 45-layer invariant core

All colored footprint orbits under g have length five: no row pair is invariant under the five-cycle, and orbit size divides five. There are exactly 168 orbits. A g-invariant box-free core of 45 layers uses at least 810 footprints, hence at least 162 full footprint orbits; at most six remain. Any extra binary layer would therefore need its entire footprint set to meet at most six orbits.

In fact every 6-by-8 binary layer meets at least **nine** such orbits. This stronger bound follows from a short complete enumeration, including all 64 possible masks for each column. Order the columns as 5,6,7,0,1,2,3,4. Since the three fixed columns may be permuted without altering the number of occupied footprint orbits, assume their masks are nondecreasing. At each step, add the orbits of all colored rectangles between the new column and every earlier column. Prune exactly when the accumulated set exceeds eight orbits. The accumulated set is monotone, so every putative full layer meeting at most eight orbits must survive every step. The checker computes the orbit map directly by applying g, and its exact counts of surviving partial assignments by depth are

```
1 64 2080 45178 1310162 4533590 567460 580 0
```

There are zero complete assignments. Thus there is no extension of any 45-layer invariant core for this simultaneous five-cycle action, not merely of the exhibited one. This does **not** exclude height 46 without such a core. In particular another symmetry or replacement of multiple layers can still succeed.

Reproduce: `g++ -O3 -std=c++17 height45_agent37.cpp -o check45 && ./check45`. Local run passed, producing the 810-footprint count and exact depth counts above. Independent review pending. No new original-problem count.
