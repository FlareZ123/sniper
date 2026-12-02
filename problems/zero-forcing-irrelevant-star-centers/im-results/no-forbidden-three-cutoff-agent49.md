# Sharp three-separator joint cutoff without forbidden labels

Agent 49, 2026-12-02. Companion to [the all-k cutoff theorem](exact-joint-exterior-cutoff-agent49.md). Independent review and priority pending; no new original-problem count.

**Theorem.** There is a connected leafless simple graph family G_m with a separator B={a,c,b} and m equivalent B-labeled components of order 50, and two marked vertices Q={a,c} outside those components, with no forbidden vertices at all, such that a minimal fort containing Q exists at m=4 and does not exist for any m>=5. In particular the joint two-direction multiplicity cutoff C_3(0)=5 is sharp even without forbidden labels. Together with the previous all-k theorem, all its cutoff values are sharp in the no-forbidden special case.

## 1. Six-bit local template

Use a seven-vertex template on indices 0,...,6 whose adjacency rows, as binary masks with bit 0 least significant, are

    R=(94,81,17,1,39,80,35).
    P_a=5, P_c=49, P_b=16.

The masks P_i encode the neighbors of separator coordinate i in the template. A local mask s is an integer 0<=s<64; bit 6 is always absent. For U subset {a,c} say s is locally U-feasible if for every j in {0,...,6} not selected by s, the number

    popcount(R_j & s) + 1[a in U and j in P_a]
                       + 1[c in U and j in P_c]

is not one. This includes the check at j=6. This is only an abstract template; in G_m no actual vertex is forbidden.

The family of feasible masks for a fixed U is closed under nonempty unions: if a vertex is outside the union, the union of its selected-neighbor sets cannot be a singleton unless one member already had exactly one selected neighbor. Thus for an allowed mask s there is a unique maximum feasible submask M_U(s) whenever a feasible submask exists. The following complete table is obtained by the displayed six-bit criterion: enumerate s=0,...,63 for U={a,c}; for each retained s enumerate its submasks and take the bitwise OR of feasible ones. The program linked below independently recomputes every entry.

| s | M_empty(s) | M_a(s) | M_c(s) |
|---:|---:|---:|---:|
| 27 | 0 | 11 | 27 |
| 31 | 15 | 15 | 31 |
| 38 | 38 | 38 | 38 |
| 43 | 42 | 43 | 42 |
| 46 | 46 | 46 | 46 |
| 47 | 47 | 47 | 47 |
| 50 | 0 | 50 | 34 |
| 54 | 54 | 54 | 54 |
| 57 | 57 | 57 | 57 |
| 58 | 42 | 58 | 42 |
| 59 | 59 | 59 | 59 |
| 61 | 61 | 61 | 61 |
| 62 | 62 | 62 | 62 |
| 63 | 63 | 63 | 63 |

Write A=27, B'=50, D_1=38, D_2=43. Call a mask clean if M_empty(s)=0, dirty otherwise. The only clean masks are A and B', and both contribute exactly one neighbor at b (bit 4). Each of the four distinguished masks is inclusion-minimal feasible at U={a,c}. For every table row, M_a(s) contributes at least one neighbor at c. For A, M_c(A) contributes one neighbor each at a,b. At U={a}, B' has only the feasible submask 50; at U={c}, A has only the feasible submask 27. The nonempty empty-boundary feasible submasks of D_1 and D_2 are respectively just 38 and 42, whose (a,c,b) counts are (1,1,0) and (0,1,0). All these assertions can also be checked by the six-bit criterion.

## 2. Unrestricted graph construction

Take three independent separator vertices a,c,b. In each of m copies introduce six variable pairs X_j (j=0,...,5) and two flag pairs A_f,C_f. A pair means two distinct vertices, and choose one representative in each pair. A check on a neighbor set S consists of two new distinct vertices having exactly S as their common open neighborhood; no check is adjacent to another check.

* For each of the eight pairs add a check on the pair itself.
* For each flag add a check on its representative together with the corresponding actual boundary vertex a or c.
* For each template index j=0,...,6 add a check on the following neighbor set: representatives of X_i for each i<6 adjacent to j in R; both vertices of X_j if j<6; and the representative of each flag whose boundary coordinate a or c has a port at j.
* For each actual boundary vertex i in {a,c,b}, join it to the representative of X_j when P_i has bit j. Additionally, for i in {a,c} and each such j join the entire corresponding flag pair to X_j by all four edges.

There are no other edges in a copy. There are 16 variable and flag vertices and 30 check vertices from the first and third steps, plus 4 from the second, for a total of 50. Every check has at least two neighbors; every variable/flag vertex has at least its two equality checks. Each copy remains connected after removing B: the template edges on indices 0,...,5 connect all variable pairs via the template checks; the flags connect to their nonempty port neighborhoods, and every check lies in this component. Finally add two disjoint triangles, and join b to one distinguished port of each by one edge. The resulting graph G_m is connected and leafless, has 50m+9 vertices, and has m identical B-labeled components (and two other triangle components). Mark Q={a,c}. There are no forbidden labels or vertices.

## 3. Exact reduction of marked minimal forts

A fort is a nonempty vertex set F for which every outside vertex has zero or at least two neighbors in F. A false-twin check pair is itself a fort, because any vertex outside the pair sees either both or neither. Consequently any minimal fort containing a,c cannot contain both twins of any check. Every check's neighbor set therefore has selected count different from one: otherwise both twins would have to belong to F. The equality checks imply that each variable/flag pair is selected either in full or not at all. The flag checks force both flag pairs to have the same selection status as their respective boundary coordinate.

First b cannot be selected in a marked minimal fort. If b is selected, each triangle must contain at least two selected vertices: the empty triangle fails at its port, and a singleton fails at a nonport outside vertex adjacent to it. If a selected pair in either triangle excludes its port, that pair itself is a proper global fort. Otherwise choose a selected pair including the port in each triangle; their union is a proper global fort, since b then sees two and no other exterior vertex is adjacent to the pair union. This contradicts minimality.

Second remove all selected check vertices. The resulting subset is still a fort: all outside checks have selected count different from one by the preceding argument. An unselected variable vertex sees either zero or at least two flag neighbors for each flag incidence; any selected actual a or c neighbor is accompanied by its full selected flag pair. There is no selected b neighbor. An unselected flag vertex sees only full selected variable pairs among its noncheck neighbors. Both a,c remain selected, and b has no check neighbors. The triangle conditions are unchanged. Thus minimality forces the original fort to contain no checks.

For any subfort of this check-free marked fort, let U be its intersection with {a,c}. Its equality checks again force full or absent variable/flag pairs, and its flag checks force flag selections exactly U. The template checks implement the local U-feasibility criterion of Section 1 exactly: the self-pair bonus makes the check automatic at a selected index j, and when omitted the check sees precisely its original template neighbors and flags. Index 6 has no actual selectable variable pair; its constraint is always tested. The balancing K2,2 edges ensure that the outside variable and flag conditions are automatic (including for U proper); the actual omitted boundary coordinates count exactly their original selected ports. Conversely a choice of locally feasible masks and triangle selections, with flags set by U and all omitted-boundary and exterior conditions satisfied, lifts to a fort whenever nonempty. This equivalence concerns all subforts, not merely those retaining the marks.

When b is omitted, a nonempty restriction of a minimal marked fort to a triangle can only be a pair containing its port. A singleton fails at an outside triangle vertex; a pair omitting the port would itself be a global fort; a triple contains such a proper fort. At most one triangle pair can be selected, since two pairs would together be a global fort. If one pair is selected then the repeated copies must contribute exactly one neighbor at b: zero would violate b's condition and two or more would allow dropping the pair. In particular with one selected triangle pair there is at most one clean repeated mask.

## 4. A witness at m=4

Use U={a,c}, the four masks A,D_1,D_2,B', their full corresponding flags, and no selected triangle vertices. The only omitted boundary vertex b sees two selected neighbors. Local feasibility gives a fort. No proper subfort with U unchanged exists because these four masks are inclusion-minimal at U={a,c}. For U={a}, the B' copy must have mask 50, contributing one neighbor at b; the other three M_a maxima have zero b contribution. Thus any such subfort fails at b. For U={c} the analogous obstruction is the A copy. For U empty, the only available nonempty local masks are 38 in the D_1 copy and 42 in the D_2 copy. Either one alone fails at a or c, and their union fails at a. Thus there is no nonempty proper subfort. This is an explicit 46-vertex minimal fort in G_4 (209 vertices), containing both exterior marks.

## 5. All m>=5 are impossible

Suppose a marked minimal fort exists. First at most three repeated masks can be dirty. Otherwise select any nonempty empty-boundary feasible submask inside each of four dirty masks, with no flags or boundary vertices. Whenever one boundary coordinate has exactly one selected neighbor, discard the entire unique contributing copy. That coordinate now has zero selected neighbors forever. At most three copies can be discarded; at least one remains, yielding a nonempty proper global fort. This peeling argument applies because all local conditions hold with U empty.

If a triangle pair is selected, at most one repeated mask is clean by Section 3, hence at least four are dirty, contradiction. So no triangles are selected.

The B' mask can occur at most once: if it occurs twice, set U={a} and in every copy select M_a(s). The omitted c coordinate receives at least m neighbors by the table; b receives at least two from the two B' copies. This lifts to a proper fort. Likewise if A occurs twice, set U={c} and choose M_c(s), using the two A contributions to both a and b. Thus at most two masks are clean. The dirty bound now forces m=5 with precisely one A, one B' and three dirty copies.

If a dirty copy has any nonempty empty-boundary feasible submask with positive b count, it is contained in M_a(s): union that submask with M_a(s) is locally {a}-feasible, by the same union argument across U empty and U={a} (the selected a-neighbor is already in the latter). Then selecting the M_a maxima throughout gives b at least two neighbors including the B' contribution, and c at least m, another proper fort. Otherwise all empty-boundary feasible submasks of all three dirty copies have zero b count. Choose a nonempty such mask in each and peel only at a,c, discarding at most two copies, to obtain a nonempty proper global fort. Every case is impossible.

The earlier universal upper cutoff 5 is unaffected by removing the optional forbidden labels. This proves sharpness of the unrestricted no-forbidden cutoff and resolves the remaining exceptional lower-bound case.

## 6. Reproduction and scope

[Exact standard-library replay](../sims/no_forbidden_cutoff_agent49.py): local table (14 rows), literal 209-vertex construction (46 selected vertices, all one-deletion forcing closures empty), all 4,760 m=4 multiset orbits with/without an exterior pair (direct vs abstract), and all 17,136 reduced m=5 multiset orbits pass. Counts of minimal orbits by triangle status are [1,0] and [0,0]. The all-m impossibility is analytic; no finite-order induction or unbounded search assumption is used.

The paired-check simulation makes the template's forbidden index a check rather than a selectable column, and the two exterior triangles eliminate the omitted separator coordinate without forbidden labels. These are structural companion results, not a separate solution-count increment. Independent review and external priority remain pending.
