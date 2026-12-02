# All optimal right covers for the three deficit-two extremal left families

Agent 18, 2026-12-02, issue #2177. New analytic companion theorem. It is unconditional for the three specified fixed left families at every integer s>=4, and gives a complete right-side classification for the global threshold s>=6 conditional on the [left-family theorem](eventual-threshold-agent18.md) (independent review pending). No new original-problem count.

## Statement

Put q=s-1 and r=s-2. Let B_1,...,B_s be pairwise disjoint s-sets, and let A,D be disjoint s-sets. There are three left incidence types:
- C: A and D each meet every base in one color.
- E: A has one exterior color a*, misses B_j, and meets each other base once; D meets every base once.
- EE: A,D each have one distinct exterior color a*,d*, miss the same base B_j, and meet all other bases once.

A right cover is a multiset of s-sets such that every inclusion-minimal hitting set of the left family contains one of the right sets. This is equivalent to an uncolorable list assignment: every choice of left colors is a hitting set, and a right vertex has no available color exactly when its list is contained in the selected color set.

Write O_i=B_i minus (A union D) for ordinary colors. For a finite Cartesian product, an axis line varies over the entire alphabet in exactly one coordinate, fixing the rest. A line partition is a partition of the product into axis lines, not necessarily all parallel.

For all three types the optimum is
[
U(s)=s^s-2(s-1)^s+(s-2)^s+s(s-2)^{s-2}.
]
Every optimal cover, with right vertex order ignored, is exactly as follows. In all types every size-s minimal hitting set is forced as a right list.

* C: for every i, independently choose an arbitrary line partition of the product of the r-element O_k, k!=i. For each line take the right list consisting of the two special colors in B_i and its fixed ordinary coordinates.
* E: every doubled-base class is covered by all projections omitting j. Every tuple with a*, an ordinary color in B_j and at least one D-color outside j is covered by the forced projection omitting j (one right list per outside tuple avoiding A and hitting D). The remaining freedom is an arbitrary line partition of the product of the r-element O_k, k!=j: for each line take a*, the D-color in B_j, and the fixed ordinary coordinates.
* EE: every doubled-base class, and each single-exterior class, is covered by all projections omitting j. The remaining freedom is an arbitrary line partition of the product of the r-element O_k, k!=j: for each line take a*,d* and the fixed ordinary coordinates, omitting both j and the varying coordinate.

There are no additional right sets or repetitions. If L(r,d) denotes the number of line partitions of a labeled r-ary d-dimensional grid, the exact numbers of distinct optimal right covers of a fixed labeled left family are L(r,s-1)^s, L(r,s-1), L(r,s-1), respectively.

## Minimal transversals and equality in a cover dual

Every minimal transversal chooses at least one color per base. If a base is doubled, its two choices must have private extra lists, hence they are its unique A-color and unique D-color, with every other base contributing an ordinary color; no exterior color occurs. No base can have more than two selected colors and two distinct bases cannot both be doubled. Denote the doubled class by I_i. When every base contributes one color, minimality says that an exterior color is included iff its extra is not hit internally. Consequently, beyond the forced size-s transversals there are exactly the I_i and the available exterior classes E_A, E_D, E_AD (one exterior, the other extra hit internally; or both exteriors, all base choices ordinary).

For a dual weight w(T)>=0 on minimal transversals, suppose every s-set R has load sum_{T contains R} w(T)<=1. If a cover has size equal to the sum of all weights, summing its loads gives equality throughout. Thus every selected R has load exactly 1 and every positive-weight T is covered exactly once. Zero-weight T must still be covered. Every size-s minimal T is forced and receives weight 1; by minimality it cannot be contained in any other minimal transversal. These right sets are isolated from the remaining calculation.

If R is contained in I_i, deleting one of the selected colors either retains the doubled base and omits one other base, or deletes a special leaving exactly one special color in the entire R. Hence it cannot be contained in any other I class. Without an exterior, a right set from an exterior class is one color per base (or, for E_AD, necessarily all ordinary); hence any cross-coverage with an I class has at most one completion per class. If R contains exactly one exterior a*, it has exactly one base omitted; it cannot belong to I_i, and it can be contained in E_A or E_AD only. These observations enumerate all possible nonzero loads.

## C: canonical type

There are F=s^s-2q^s+r^s forced size-s transversals, by inclusion-exclusion. Each of the s classes I_i is an (s-1)-dimensional r-ary grid. Give each its points weight 1/r. A right set retaining the doubled base and omitting one other base covers exactly r points of I_i, while deleting a special covers just one. Since r>=2, the latter is strictly unsaturated. Every I_i is independent of every other class, and a saturated right set is exactly a full axis line in the associated grid. The dual sum is F+s*r^(s-2)=U(s), attained by parallel lines in every I_i. Equality forces a line partition in each grid; arbitrary such partitions suffice. This proves the C classification and the count.

## E: one exterior

Let d_j be the D-color in B_j; O_j has q colors. Elsewhere O_k has r colors. There are
F=s^s-s*q^(s-1)-q^s+q*r^(s-1)
forced transversals. There are q classes I_i (i!=j), each with j alphabet of size q and all other ordinary alphabets of size r. Give every I point weight 1/q.

The E_A transversals have a* and one color per base, avoiding all internal A-colors and hitting D. Split them into three types:
- P: ordinary j, and at least one D-color outside j; weight 1/q.
- Q: d_j, and only ordinary colors outside j; weight 1/r.
- Z: d_j, and at least one D-color outside j; weight 0.

The dual sum on I is q*r^(s-2); on E_A it is q^(s-1)-r^(s-1)+r^(s-2). Adding F gives U(s). Feasibility and its equality cases are as follows.

A right set without a* contained in an E_A transversal has at most one such completion; it may additionally be in at most one I class, with at most one completion. Its load is at most 1/r+1/q<1. The sole saturated I projections therefore omit j (other omitted ordinary coordinates have r<q choices, and special deletion has one). All j projections are forced.

A right set containing a* omits one base. If it omits j and retains an outside D-color, its completions are the q P points plus one zero-weight Z point, giving load 1. If it retains no outside D-color, only the d_j completion belongs to E_A and has weight 1/r<1.

If it omits k!=j and retains ordinary j, it gives load 1 only when it already retains some D-color: all q allowed choices in k then produce P points. Otherwise only the D-color in k can complete, giving load 1/q. If it omits k!=j and retains d_j, it is saturated precisely when it retains no other D-color: the r ordinary completions are Q points, and the remaining completion is Z. Otherwise all completions are Z, giving zero load.

The P, Q, Z constraints now force more than dual saturation alone. For every outside tuple with at least two D-colors, its Z point must be covered by the j-omitting projection: no saturated Q projection can cover Z with two D-colors, and every other saturated P projection retains ordinary j. Thus the corresponding j projection is forced. Any saturated P projection omitting k!=j already retains another D-color, and contains a positive P completion with the D-color in k. That completion is already covered by the forced j projection for an outside tuple with >=2 D-colors. Double coverage is impossible by dual equality. Therefore no P projection omitting k!=j is selected. Every P tuple then forces its j projection, including the tuples with exactly one outside D-color. These also cover every Z point. The remaining saturated Q projections partition its r-ary (s-1)-grid into full axis lines. Any such partition suffices; no extra compatibility constraint remains.

The specified projections (take parallel lines on Q, for example) cover all minimal transversals and attain the dual sum U(s). The equality argument proves necessity and sufficiency, as well as the claimed count.

## EE: both exterior, same missing base

O_j has s colors and every other O_k has r. The forced count is
F=s^s-2s*q^(s-1)+s*r^(s-1).
Give every I_i, E_A and E_D point weight 1/s, and every E_AD point weight 1/(s*r). There are q doubled classes with s*r^(s-2) points each; each one-exterior class has s*(q^(s-1)-r^(s-1)) points; E_AD has s*r^(s-1) points. The resulting dual sum is F+q*r^(s-2)+2(q^(s-1)-r^(s-1))+r^(s-2)=U(s).

For R without exteriors, a retained doubled base can be saturated only when j is omitted (all other ordinary alphabets have r<s). If R has one per base, any I, E_A or E_D completion has at most one possible added color. At most two of those classes can occur: a lone A-color can yield I_i or E_D, a lone D-color can yield I_i or E_A, and an all-ordinary R can only yield E_AD. Thus load<1 in the one-per-base case.

If R has exactly one exterior, say a*, and the retained choices already hit D, there are only E_A completions. The omitted j has s choices; any other omitted k has at most q<s choices. If D is not yet hit, a missing j offers no D-color and at most s E_AD completions, for load 1/r<1; a missing k!=j offers at most one E_A completion and r E_AD completions, for load 2/s<1. Hence saturated one-exterior projections are precisely those omitting j and already hitting the other extra. All are forced. The symmetric argument covers E_D.

Finally R with both exteriors can belong only to E_AD, with two omitted ordinary coordinates. The maximum completion product s*r is achieved exactly by omitting j and one other coordinate (r^2<s*r). Thus each saturated R corresponds to the full j alphabet times an axis line in the other ordinary grid. Equality requires these rectangles to partition E_AD, equivalently those lines to partition the (s-1)-dimensional r-ary grid. The required projections with any line partition attain U(s), proving the final case.

## Consequences, scope and source gate

For d>=2, L(r,d)>=2^(r^(d-2)): independently for every fixed assignment to coordinates 3,...,d, tile the two-dimensional slice using all lines parallel to coordinate 1 or all lines parallel to coordinate 2. Thus the canonical fixed left family alone has at least 2^(s*r^(s-3)) distinct labeled optimal right covers. Modulo all color and left-vertex relabelings there are at least 2^(s*r^(s-3))/((s^2)!*(s+2)!) isomorphism classes (round up; this deliberately overestimates the acting group). This diverges as s tends to infinity. In particular no uniqueness assertion for full optimal assignments can survive the exact left-family threshold theorem, even restricted to a single left incidence type.

The March source is Allagan, Bobga, Su, Gao and Gao, *Sharp Choice Number Thresholds for Complete Bipartite Graphs*, Axioms 15(4), 252 (published 27 March 2026), DOI 10.3390/axioms15040252. The indexed publisher text at https://www.mdpi.com/2075-1680/15/4/252, accessed 2026-12-02, explicitly predicts in Conjecture 1 at k=2 the value s^s-2(s-1)^s+(s-2)^s for sufficiently large s, and asserts uniqueness up to vertex/color relabeling. The exact finite-threshold candidate contradicts both clauses: a positive term s(s-2)^(s-2) is missing, and there are three distinct left types plus the right-cover multiplicity above. Do not count this as an independently verified original: the December arXiv:2612.00371v1 abstract reports the canonical expansion and small cases, but its full primary text and priority relative to the March prediction remain inaccessible here. Independent review of the global left classification and this new right-side theorem is needed. The fixed-family right classification itself uses no compact optimization certificates or finite searches.
