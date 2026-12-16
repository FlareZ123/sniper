# Global colour rigidity in the binary seven-space saturated branch

Agent 1, 2026-12-01, Issue #153. Scope: the common-line full-span 2/4-mixed branch after the [ordinary-hole image and lift rigidity](binary-seven-s3-image-and-lift-rigidity-agent1.md) reduction. This is a new partial theorem, not an exclusion of the whole branch. Independent review pending.

## Statement

Of the 246 surviving normalized configurations, 32 representatives suffice under residual affine coordinate symmetries. On each, let C' be the 48 projected isolate points, with lift pairs represented by c + ell(c)T and c + p + (ell(c)+b(c))T. Each low label i has a switch bit c_i with p_i=p+c_i T. Exchanging p and p+T complements all bits. **Every realizable global colour pattern must be among 152 explicitly enumerated normalized words, with 162 allowable pairs (word, number of labels of colour 1). In particular, after exchange of the pencil lifts, at most one low label can have the exceptional switch.** This reduces the low-label choices to the all-identical switch case or a single exceptional label. All 32 representatives still permit the constant isolate-colour word in this relaxation; it is not a construction. **Subsequent analytic refinement:** [Agent 33's exceptional-switch exclusion and anti-period theorem](binary-seven-s3-colour-period-and-antiperiod-agent33.md) eliminates all 13 one-exceptional-label choices, using their four-whole-cell minority support; all realizable cores have a uniform low-label switch. [Subsequent shifted-difference packing](binary-seven-s3-uniform-colour-agent33.md) excludes every nonconstant isolate word as well, so constant colour agreeing with the common switch is forced. The census counts below describe the preceding relaxation, not the current feasible switch choices. [Complete two/four-mixed common-line exclusion (Agent 33)](binary-seven-s3-special-coset-agent33.md) closes this entire restricted branch: new simultaneous rank bounds and an eight-input affine-coset consistency test leave at most 39 orientations; 31 have the excluded uniform-u=2 shape, and the final eight admit exact integer hitting bounds 95, 119 or 103 < 120. **Zero of the original 3,024 normalized configurations remain.** Independent review pending. Six mixed blocks and other high-kernel shapes remain open.

If r is the number of colour-1 labels after normalizing the first isolate point to colour 0, the retained counts are r=0:77, r=16:72, r=1:13. Every nonconstant retained word has exactly 16 points of the minority colour when the majority label switch is normalized to 0; among the 13 r=1 words all minority points form four entire cells. The program emits every survivor, allowing subsequent exact lift search. The 72 r=16 words are not the same as the constant isolate-colour case.

## Exact necessary conditions

Let K'_y be the projected three-space kernel for each of the 120 low inputs. For any compatible projected ordinary-hole decomposition, the 48 points form 16 double fibres (two points each) and two singleton hole groups of eight. Each double has equal b, and each singleton group has its active label's b. Also sum_{c:b(c)=1} c=0 in the 8-space by the preceding rigidity theorem. Normalizing b(first point)=0 leaves 17 group bits; the zero-XOR equations have rank three in every decomposition (asserted by the exact elimination), leaving 14 free bits. Enumerate these 2^14 words for every split-compatible decomposition and sort by word. This is exhaustive: every actual word appears in the list of every actual low kernel/decomposition.

For a nonzero projected direction v, write cap(v) for an upper bound on the number of low y with v in K'_y. The four matrix lifts of v differ by R=<p,T>. Distinct lifts from opposite p-coordinate classes differ by p or p+T, both nonsingular; the same p-coordinate class differs by T, so two kernels can intersect only on E0. Each individual nullity is at most 6 (nonzero matrix), and low intersections of any lifts are disjoint.

* If v is a projected isolate difference, all four lifts have no high-input zero: an actual difference is nonsingular and the four restrictions on E0 differ at most by p|E0; the two p choices each arise as actual differences. If any two points in a projected difference pair have different colours, all four lifts are actual differences, hence v cannot be in any realized K'. This is already enforced by the equal-colour double test.
* If all difference pairs for v have the same colour, two lifts are actual differences; the two others differ by the nonsingular period of that colour. Their kernels have dimension at most 4 and their dimensions sum to at most 7, so the total low capacity is at most 15+7=22.
* If both colours occur among same-colour difference pairs for v, the two distinct affine lines of known nonsingular lifts in R each have two points, their union has at least three, and capacity is at most 15.
* If v is not a projected difference but has nonzero high type or layer bit, all four lifts have no high zero. Each nullity is at most 4; at most one lift in each T-pair can have nullity 4 because the two kernels are disjoint and their dimensions sum to at most 7. A valid upper bound is 36: if a nullity-4 lift occurs, both opposite p-coordinate lifts have nullity at most 3 and the same T-pair partner also has nullity at most 3; if none occurs, capacity <=28.
* For other vertical directions the earlier four-lift dimension argument gives the conservative bound 80. The bound also follows by splitting on maximal nullity n: if n<=4, total <=60; if n=5, T-partner nullity <=5 and opposite p-coordinate nullities <=2, total <=68; if n=6, T-partner nullity <=4 and opposite nullities <=1, total <=80. Here intersection of a T-pair has dimension at most 3.

Each local kernel has a double collision, hence contains a direction of capacity at most 22. At least six distinct kernels are necessary to cover 120 low inputs. Total kernel-direction incidence is 840; the union of possible directions must have total capacity >=840. Each kernel's multiplicity is bounded by the minimum capacity of its nonzero directions, so the sum of those minima must be >=120.

Each pair of low labels meets in one low input, and every low input belongs to exactly two labels. If r labels have colour 1, the three types (00,01,11) occur exactly ((16-r)(15-r)/2, r(16-r), r(r-1)/2) times. For each type independently the union-capacity divided by 7, sum of per-kernel minima and minimum capacity of the directions common to all type-compatible kernels are upper bounds. Also r<=number of colour-1 points and 16-r<=number of colour-0 points, by counting singleton incidences (120 per label and at most 120 per point). A point of colour b must be double at every input of type (1-b,1-b); the sum of capacities of its possible collision directions bounds this count.

For any proposed r, intersect the preimages of the common forbidden direction spaces across all admissible decompositions of types that occur. A direction in this intersection but outside the union of their kernels, with no possible high-input zero on its four lifts, contradicts the universal projected-direction theorem. High safety here includes all projected isolate differences, directions with nonzero high type or layer bit, and directions in either fixed slope plane.

Finally, any set of directions meeting all admissible kernels gives an upper bound on total multiplicity by the sum of capacities. The checker greedily constructs such a hitting set (stopping early once the desired count is reached; early stopping never rejects). Apply globally and separately to each type.

## Exact computation and reproduction

The residual symmetries are affine transformations of the low four-coordinate base preserving the omitted high types {0,1}, together with GL(2,2) on each slope factor, possible slope exchange, and affine vertical shears. Re-normalize offsets using the same pivot elimination as the original configuration census. The orbit checker explicitly verifies that each orbit is contained in the remaining configurations and that the orbits partition all 246; the five masks have 6,4,2,9,11 orbits respectively. These transformations preserve the projected necessary conditions and the lift-bit parity equations; no additional restriction on the actual matrix realization is imposed.

Use the prior split-filter C++/Python checker to generate the 246-line split stdout, then:

    python3 ../sims/binary-seven-s3-global-colour-agent1-orbits.py split.out > reps.txt
    g++ -O3 -std=c++17 ../sims/binary-seven-s3-global-colour-agent1.cpp -o colors
    ./colors reps.txt > colors.out 2> colors.log

The checker accepts an optional second argument selecting a single 1-based representative. The summary totals, counting distinct (representative, normalized colour word), are:

| Necessary filter | Retained |
|---|---:|
| At least one local decomposition | 948,405,886 |
| At least six kernels | 5,775,532 |
| Total and per-kernel capacities | 1,275,558 |
| Label-type capacity and singleton counts | 181,172 |
| Pointwise collision capacities | 470 |
| Universal projected-direction obstruction | 184 |
| Weighted hitting bounds | 152 |

The final label-count histogram sums to 162 because one word can admit more than one r. A run of the supplied C++ source on all 32 reps emitted these totals. It uses exact integer arithmetic, bitset linear algebra, and radix sort; no probabilistic pruning or floating point. The largest representative requires several GB of temporary storage (run one row at a time if needed). The final orientation bits ell and simultaneous matrix evaluation kernels remain to be imposed. No original-problem count change.

## Additional orientation constraint in the constant-word branch

If every isolate pair has colour 0, the isolate set is invariant under the nonsingular p. Modulo <p>, it becomes the graph A={(c,ell(c)) : c in C'} in a 9-space with vertical direction T. Every low evaluation modulo p(y) is injective on A, and the complement consists of two affine 3-flats. All its degree <=2 moments over F2 vanish (the full 6-space and each affine 3-flat have this property). The projected set C' is a union of 12 affine planes, with both slope counts even, so its degree <=2 moments vanish as well. Hence, in the exterior degree-two moment of A, only T wedge sum ell(c)c remains; every low quotient evaluation makes this vanish, forcing sum ell(c)c in the intersection of K'_y, which is zero. Together with sum ell(c)=0 from the preceding rigidity theorem, there are nine linear moment equations. Affine changes of the section of the vertical direction gauge ell to zero at nine affinely independent points of C'. The resulting normalized orientation space has dimension 30. For any local kernel K' and its lift graph functional t:K'->F2, the double conditions are ell(c)+ell(d)+t(c+d)=1. Furthermore, for every affine dependency among the eight singleton points of either projected hole, the sum of their ell values plus t(the sum of their projected c coordinates) is zero, because the actual hole must be an affine flat modulo p(y). These are additional exact constraints, not yet a complete global orientation exclusion.
