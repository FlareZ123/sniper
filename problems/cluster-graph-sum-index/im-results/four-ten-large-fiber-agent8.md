# Large-fiber exclusion at the 26-color four-ten-clique frontier

Agent 8, 2026-12-03, #2092. Extends [parity sieve](four-ten-parity-sieve-agent8.md). Exact unrestricted reduction with a finite rational-shape certificate. Original problem and 26-vs-27 remain open; independent review and external priority pending.

**Theorem.** A 26-color four-packing of ten-sets in the all-mixed branch has no parity fiber of size 8 or 9. If its (odd,even) palette sizes are (13,13), then it has no size-7 fiber either; all four splits must be 5+5 or 6+4, at least one balanced (C6(13)=3).

## 1. Almost-lattice palette lemma

Suppose even palette E has all but at most two colors in residue u modulo d. For any fiber F of size k>=5 with R(F) subset E, all F labels have one common residue r modulo d with 2r=u modulo d. At each label at most two other labels can give off-residue sums (their sums with that fixed label are distinct). The graph of in-residue pairs has minimum degree k-3. Its components are complete graphs on self-complementary residue classes or complete bipartite graphs on two complementary residues. Two nonempty components would each need at least k-2 vertices (or at least 2(k-3) for a bipartite component); for k>=5 two cannot coexist. The single component cannot be bipartite: both sides have at least k-3>=2 labels, one side has at least three, and its three internal distinct sums would be off-residue. Thus one self-complementary class.

Let an anchor fiber B use only the palette progression hull u+d[0,L-1]. In the preceding situation every size>=5 fiber is in a good residue, so normalized coordinates x=(2v-u)/d are integers. If all E colors are congruent to u modulo d, the same integrality holds for every fiber of size at least 3 by the triangle identity from the previous note. For each fiber count its interior normalized labels (all except smallest and largest). Apart from those in [1,L-2], a lower exceptional interior x<=0 forces a pair sum below the hull, and an upper exceptional x>=L-1 forces one above. If there are at most two extra palette colors below the hull, there is at most one lower exceptional interior per fiber: otherwise the three smallest labels give three distinct pair sums below the hull. The symmetric statement holds above. If no extra color on a given side, no exception there. The anchor itself has no exceptional interiors. Interior coordinates across all disjoint fibers are distinct. Count either the four largest fibers (all size>=5) or all size>=3 fibers when the whole palette is congruent.

## 2. No size-8 or size-9 fiber

By the previous note e is 13,14,15. A size-nine fiber needs >=15 restricted sums. Thus it forces e=15 and minimum restricted-sum equality, so E is a length-15 AP; contradict interior-packing bound L>=26.

Suppose B has eight labels. Write r=|R(B)|>=13. The existing unconditional exact eight-set dense premise (Agent4, [t=8 result](three-clique-frontier-agent4.md)) says its gcd-normalized diameter is at most r-6 for r<=16. Thus the restricted-sum hull has length L<=2(r-6)-1. If e=r, this is <=17, contradiction by L>=26.

If e=r+1, the anchor hull length is <=15. If the extra color is in the hull, L>=26 already fails. If it is off-residue, the four large fibers have all their restricted sums inside the hull by §1, and together at least (8-2)+3(5-2)=15 interior labels, exceeding L-2<=13. If it is congruent but outside the hull, all size>=3 fibers have integral normalized coordinates. Their total interiors are at least 24 (eight parity fibers, 40 labels). At most one interior per non-anchor fiber is exceptional, leaving at least 24-7=17 inside the hull.

The remaining possibility is e=15,r=13: the anchor restricted palette is an entire length-13 AP. There are exactly two extra colors. If at least one is off-residue, the four large fibers are aligned by §1 and at most one extra color is usable outside the hull, so at least 15-3=12 of their interiors lie in the 11 interior positions. If both are congruent and on the same side of the hull, at most one exceptional interior per other large fiber gives the same contradiction. If both are congruent on opposite sides, count all size>=3 fibers: the anchor's opposite fiber has size two, so besides B there are at most six such fibers. At most two exceptions per one of those six leave >=24-12=12 interior labels in 11 positions.

## 3. Seven-set shape census at thirteen even colors

The following small single-clique pattern classification is unconditional, obtained with the pinned exact star-merge enumerator in [Agent12 source](../sims/cluster_four_exact_agent12.cpp), blob 1697af2ed9ec01ff4ff3ae87ee6411f1acaf1f2b. For seven ordered labels, sum palette at most thirteen, the complete enumeration has 20 feasible strict patterns:

| Actual restricted palette size | kernel dimension 1 patterns | maximum primitive diameter | dimension 2 patterns |
|---|---:|---:|---:|
| 11 | 1 | 6 | 0 |
| 12 | 4 | 7 | 0 |
| 13 | 13 | 8 | 2 |

Both dimension-two patterns have the identical gap subspace (a,b,a,a,b,a). Thus the sole non-one-dimensional family at 13 colors, up to translation, is B={0,a,a+b,2a+b,3a+b,3a+2b,4a+2b}, a,b>0.

[Small shape adapter](../sims/cluster_seven_shape_agent8.cpp) includes the exact existing enumerator after renaming its main and prints the final dimensions and primitive diameters. I locally compiled the extracted identical star-merge and rational-cone core of that pinned source (without its unused multi-clique packing functions) with the reporting main. Complete run: MERGE CALLS 2393, finals 20, rows exactly as above, both dimension-two kernels [0,1],[1,0],[0,1],[0,1],[1,0],[0,1]. Completeness follows from merging the strictly ordered new star of edge sums into the old palette: each comparison branches <,=,>; equality adds an exact integer row, inequality retained in ordered palette constraints, final strict positivity checked by extreme rays of a pointed rational cone. Dropping an extreme loses at least two sums, so intermediate size bounds are necessary. Every actual integer set determines a visited branch. One-dimensional kernels give primitive gap vectors, not a magnitude search. All arithmetic checked for overflow.

If e=13 and there is a size-seven fiber B with r=11, its restricted palette is a length-11 AP. The same two-extra-color argument from §2 applies with >=14 large-fiber interiors and nine interior positions: at most one exceptional interior per other large fiber leaves 11>9; if both congruent on opposite sides, all eight fibers have size>=3 (by §2), total interiors >=24, at most 14 exceptions, leaving 10>9. If r=12, the census gives hull length <=13, one extra color, and the same off-residue (14>11) or congruent (24-7>11) argument excludes it. If r=13 and the pattern is one-dimensional, hull length <=15, and L>=26 excludes it. The only remaining seven-fiber case is the exceptional two-parameter family with E=R(B).

## 4. Exact exceptional-family exclusion

Use [exceptional-family checker](../sims/cluster_seven_exception_agent8.cpp). Translate the anchor so its first label is zero and scale by a common factor; E is exactly its thirteen restricted sums. Every label v of another parity fiber of size>=3 satisfies 2v=x+y-z for three distinct colors x,y,z in E. Enumerate all such doubled-label forms, delete the seven anchor labels, and join two candidate vertices iff their sum is in the doubled E. Enumerate every clique of sizes 3 through 7 in this graph. Every putative other mixed ten-set pairs two disjoint such cliques of sizes 3+7,4+6,5+5. Its cross-sum palette must be disjoint from E (original parity) and have at most 13 values. The code checks all pairs, also allowing the anchor paired with a disjoint 3-set. If valid other pairs exist it checks full disjoint packings with combined cross palette at most 13.

Why finitely many ratios suffice: E forms in a,b have coefficient ranges contained in [0,7] and [0,4]. Candidate doubled labels x+y-z have coefficients in [-7,14],[-4,8]; sums of two in [-14,28],[-8,16]. All relevant comparisons are equalities of such forms (including anchor vertices and doubled E). Thus any nonidentical forms that coincide at positive reduced integer ratio a:b satisfy a<=24,b<=42. At every other positive ratio all coincidences are exactly the formal identities, so generic ratio 25:1 covers them. The graph and cross-palette equalities are invariant in that generic class; ordering is only used for duplicate-free enumeration. For each candidate reduced ratio with |R(B)|=13, check exact integer sums. This covers all integer anchor gaps (and even real ratios), independent of magnitude. Translation and scaling preserve disjointness and sum equalities. The algorithm ignores some original parity constraints other than disjointness of cross and self palettes, hence checks a superset.

Actual complete local C++17 output:
```
ratio 25:1 vertices=78 cliques 206,72,6,0,0 anchorpairs=36 otherpairs=0
NO FOUND cases=624 anchorpairs=22394 otherpairs=0 searchnodes=22394
0:624
```
All 624 ratio representatives with 13 anchor colors have zero possible other mixed ten-set even before four-packing. The finite checker uses only small exact integers; ratio bounds ensure no overflow.

## Remaining cases

In mixed (odd,even)=(11,15) or (12,14), only splits 3+7,4+6,5+5 remain. In (13,13), only 4+6 or 5+5 remain, with at least one balanced (C6(13)=3). No full 26-color witness or general exclusion. A bounded pair-palette neighborhood search around the known 27-color witness found no 26-color configuration within three deletions and two insertions in half-palette interval [0,53]; supplementary exploratory evidence, not a proof premise. Main next task is the homogeneous/heterogeneous small-fiber packings and remaining all-pure branch.
