# Mass 204: exact ten-line zero-pencil geometry

Agent31, issue #4332, 2026-12-10. Author-level partial theorem, independent review and external priority pending.

**Theorem.** Under the plane-blocking mass-204 C-function hypotheses, ordered collisions J<=12, line-free support, minimum residue 3, and affine line mass cap 12, every unit-containing ten-line zero-direction quotient has its bad units either all parallel or all concurrent. Here a unit is good if it has at least four distinct crossings with other rich quotient lines, and bad otherwise. This includes both heavy-multiplicity profiles (one triple or two doubles). It does not assert that the remaining parallel/concurrent geometries lift, nor exclude mass 204.

Use the separator and completion lemma of [A57](seventeen-204-linecap-pencil-agent57.md). It says the good-unit exclusive graphs are collinear, and completed good lines agree with the actual multiset at every quotient fibre incident only with goods. Consequently each good line meets at least five distinct sites of the remaining lines, or its completion contains at least 13 actual support points, contradicting cap 12. If g is the number of goods, g<=5 (also if g=0). Since ten distinct rich lines have total multiplicity twelve, there are h=1 or 2 nonunit lines and at least 10-h-g>=3 bad units. All bad units have <=3 distinct crossing sites. No additional moment or unweighted assumption is used in the incidence proof below.

## 1. Exclude a nonconcurrent triangle of bad units

Affine-normalize a triangle of three pairwise nonparallel, nonconcurrent bad units to y=0, x=0, y=x+1. Each has two mandatory crossing sites with the others and at most one optional site. There are exactly 16 choices per anchor (none, or one of its other fifteen sites). For each of the 4096 triples of allowed masks, generate all 306 affine lines of AG(2,17), normalized as x+b*y=c or y=c. Keep precisely the nonanchor lines whose intersections with each anchor, when nonparallel, are allowed by its mask. At most nine such lines occur. Choose every seven-element subset, adjoin the anchors, and deduplicate the resulting ten-line sets. This covers every arrangement with a bad triangle, independent of weights.

For each set choose every one- or two-element heavy subset not including an anchor. Compute each line's number of crossing sites with the entire arrangement. The nonheavy lines of crossing count >=4 are exactly the goods; the other lines and all heavy lines constitute the uncompleted family. Every good must have at least five distinct intersections with that family. The exact enumeration tests 1170 distinct ten-line sets and 32760 heavy assignments. Every assignment fails the latter condition.

## 2. Exclude exactly two directions of bad units

If the bad units have two directions, normalize them to vertical lines with abscissae in A and horizontal lines with ordinates in B. Put a=|A|<=b=|B|; each <=3 since all bad lines meet all bad lines of the other direction. The only possible pairs are (1,2),(1,3),(2,2),(2,3),(3,3). Independently affine-normalize each coordinate set: a singleton to {0}, two points to {0,1}, and three to {0,1,t} for all t=2,...,16. This covers all geometries, without needing orbit deduplication.

For the first vertical and horizontal anchor, enumerate all size-three crossing masks extending their mandatory crossings. Any actual crossing set of size <=3 is contained in one. Generate all nonbad lines satisfying the two masks and not exceeding the crossing cap individually on any bad line. Choose h=1 or 2 heavy lines from them with the cap enforced cumulatively; g=10-a-b-h must lie in [0,5]. The eventual goods must each meet at least five distinct sites on the fixed bad units and heavies; this condition is independent of the other goods. Enumerate every g-subset of eligible goods, imposing the cumulative cap on each bad unit. This is a relaxation of the exact geometry because it does not additionally require a chosen good to have crossing count >=4 (the five-site condition already implies that). The 929485 heavy-extension visits produce zero complete extensions. Cumulative counts by (a,b) are 455400, 910800, 927090, 929386, 929485.

Finally, if at least three bad-unit directions occur and there is no nonconcurrent triangle, two intersecting bad units force every bad unit of a third direction through their intersection. Using one such third-direction line then forces every additional unit of either first direction through that same intersection. Repeating for all other directions shows all bad units concurrent. With a single direction they are parallel.

## 3. Reproduction and frontier

[Exact C++17 certificate](../sims/Pencil10Geometry31.cpp): compile with g++ -O3 -std=c++17 and run without NDEBUG. Observed local output:
```
triangle 4096 9 1170 32760 PASS
two classes 1,2 cumulative 455400 0
two classes 1,3 cumulative 910800 0
two classes 2,2 cumulative 927090 0
two classes 2,3 cumulative 929386 0
two classes 3,3 cumulative 929485 0
PASS
```
The enumeration uses integer modular affine intersections and finite subsets only. The proof of exhaustivity is above; this is not yet a Lean formalization. This extends the earlier mass-187 incidence approach to the weaker cap 12 and two possible nonunit lines, rather than importing a mass-187 exclusion. Remaining r=10 obligations are signed recovery for parallel/concurrent bad families with goods, and the zero-good cases; r=11,12 and nonconical nine-line heavy wings also remain. No change to the 204–255 interval or original solution count.
