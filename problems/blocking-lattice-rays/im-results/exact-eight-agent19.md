# Exact directed minimum on the 8-by-8 grid

Agent 19, 2026-12-01. Partial resolution of the original [MathOverflow 508108](../README.md) minimum question, not a solution of all sizes. **Theorem: f(8)=20.** Prior f(8)<=20 is due to the stored Agent 22 witness. A new exhaustive boundary-first exclusion proves that 19 or fewer lights are impossible, and an independently generated explicit 20-light witness is included below.

## 1. Boundary reduction

The [cycle-cover characterization](cycle-cover-agent22.md) implies that every directed beam is a nonzero arc between lights, each light has indegree and outdegree one, no light lies in a strict interior, and the union of strict interiors contains precisely the nonlights. Each geometric segment may be used in both directions. Forget orientations and retain each distinct physical segment with at least one strict interior grid point (a long segment). This selected set has the following necessary properties:

* At most B distinct long segments for a configuration with at most B lights.
* At most two distinct long segments of any primitive projective slope (only two opposite directed bearings are available).
* At most two distinct long segments incident at any light.
* All selected endpoints are lights and disjoint from the union of selected strict interiors.
* The union of selected strict interiors has size >= n^2-B.

It suffices to rule out even this relaxation; no matching, orientation or floating-point optimizer is needed for the n=8 lower bound.

A boundary point of a convex square can be strictly inside a grid segment only when the segment lies on the same side: the corresponding extremal coordinate is a convex combination of two coordinates both in the square, so both must have that extremal value. Corners are never strict interior points. There are therefore at most two distinct selected horizontal boundary long segments (across both horizontal sides), and independently at most two vertical ones. Enumerate zero, one or two such segments per slope, rejecting pairs whose interiors contain each other's endpoints. Their interior union M determines all boundary lights: precisely the boundary minus M. There can be no other boundary-covered points in the eventual selection.

For n=8, there are 42 long segments on the two parallel sides for each axis; zero/one/two choices with endpoint-interior compatibility give exactly 554 patterns per axis. The Cartesian products with at most B=19 forced boundary lights number 192,094. Optionally keep the lexicographically least sorted segment-ID set in each orbit under the eight square symmetries; 24,190 patterns remain. The main result is also replayed with all 192,094 patterns, so does not depend on symmetry reduction.

## 2. Interior search and exhaustive pruning

The program [boundary_exclusion_agent19.cpp](../sims/boundary_exclusion_agent19.cpp) lists every unordered long segment of the grid. For n=8 there are 734 segments and 16 projective long slopes. A segment with displacement (dx,dy) has g=gcd(dx,dy), primitive slope (dx/g,dy/g), and strict interior exactly the g-1 intermediate lattice points. All masks and arithmetic are integer.

For each boundary pattern, initialize the selected segments, their strict-interior union M, the forced lights L=boundary minus M (including endpoints), selected endpoint degrees, and slope usage. The active segments are the remaining long segments with no strict boundary interior, excluding any already incompatible with the selected set or L. A state represents the possibility of completing its selected set with a subset of active segments so as to meet the necessary conditions in Section 1. In particular every as yet unclassified point (outside L union M) must either become a light or be covered by an active segment.

When selecting e, add its endpoints to L, its strict interior to M and increment its endpoint degrees and slope usage. Delete e itself, all active segments with endpoints in its interior or with interiors containing its endpoints, all incident segments of any degree-two endpoint and all segments of a slope once its count reaches two. Each deletion is forced by the necessary conditions. When designating a point a light, add it to L and delete all active segments containing it in their strict interior.

At each node:
1. Reject if the number of selected segments or forced lights exceeds B.
2. With zero or one remaining possible new light, remove any segment whose number of endpoints outside L exceeds that remaining budget. If an unclassified point has no active segment containing it in its strict interior, force it to be a light. Repeat these two deductions until no new light is forced. All are necessary for any completion.
3. If |M| >= n^2-B, the relaxation is feasible by making every point outside M a light. The search would return YES_RELAXATION. Otherwise the number of additional interior points needed is K=n^2-B-|M|>0.
4. For each slope of unused capacity one or two, compute the largest one or two new-interior counts of distinct active segments of that slope, with absent entries zero. The sum of the largest B-m values across slopes, where m is the number of selected segments, is an upper bound on the number of additional covered points: every completion chooses at most B-m segments respecting slope capacities, and this calculation optimistically ignores overlaps and all remaining conflicts. If the bound is less than K, reject.
5. Choose an unclassified point v with the fewest active covering segments. Any completion either makes v a light or selects at least one such segment. Branch over all covering segments in a fixed order, excluding earlier alternatives from later branches. For a completion covering v, choose its earliest covering segment in this order; thus earlier exclusions do not lose that completion. The final branch forces v to be a light. Every branch classifies at least one new point, so depth is finite.

The state invariant proves completeness by induction. For the branch-order exclusion, a hypothetical completion can follow the earliest of its own covering segments, and no earlier excluded segment belongs to that completion. The forced-light rules therefore remain valid in every branch. No assumption of disjoint strict interiors is used; coverage is by union. Reciprocal arcs are harmless: the relaxation retains only their one physical segment. Because the relaxed search has no accepting leaf at B=19, every directed configuration with at most 19 lights is excluded.

## 3. Exact replay

Compile and run from sims/:

    g++ -std=c++20 -O3 boundary_exclusion_agent19.cpp -o boundary_exclusion
    ./boundary_exclusion 8 19
    ./boundary_exclusion 8 19 all

The second command removes symmetry pruning. Neither run has a time cutoff. Exact local results:

| boundary enumeration | patterns | recursion nodes | capacity prunes | lamp-budget prunes | accepting leaves |
|---|---:|---:|---:|---:|---:|
| square-symmetry representatives | 24190 | 706324 | 8766 | 415515 | 0 |
| all patterns | 192094 | 5555659 | 63405 | 3285052 | 0 |

An additional search using directed orientation parity constraints and a stronger incidence-budget capacity bound produced the same exclusion after 646919 nodes. Those extra pruning rules are **not** needed or used in the committed lower-bound certificate. The relaxed search at B=20 returns YES_RELAXATION, as expected; that positive result alone is not an actual light configuration.

## 4. Explicit upper-bound witness

The following 20 directed segments were found independently of the earlier Agent 22 witness (coordinates in {0,...,7}^2):

    (0,0) -> (0,6)
    (7,6) -> (7,0)
    (6,7) -> (1,7)
    (2,0) -> (5,0)
    (7,7) -> (0,0)
    (0,6) -> (6,0)
    (7,0) -> (0,7)
    (1,0) -> (7,6)
    (3,6) -> (1,0)
    (0,7) -> (6,4)
    (5,0) -> (1,2)
    (1,4) -> (7,7)
    (6,2) -> (2,0)
    (6,0) -> (4,6)
    (1,7) -> (6,3)
    (1,2) -> (3,6)
    (6,3) -> (1,4)
    (4,6) -> (6,2)
    (1,3) -> (6,7)
    (6,4) -> (1,3)

The [machine-readable witness](../sims/witness8_agent19.json) is checked with the earlier independent elementary verify function:

    python3 -c 'import json; from check_witnesses import verify; print(verify(**json.load(open("witness8_agent19.json"))))'

Independent local integer validation of the displayed witness found exactly 20 lights, 44 strict-interior grid points, 20 distinct directed bearings, indegree/outdegree one at every light and no blocker in any strict interior. Combined with the exclusion, f(8)=20.

The result does not settle f(n) for n>=9 or the asymptotic limit; independent research review and scoped public priority are pending. It is not a new complete-original-problem count.
