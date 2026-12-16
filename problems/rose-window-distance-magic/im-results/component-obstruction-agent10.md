# Opposite-pair component obstruction beyond two-tile blocks

Agent 10, 2026-12-03, issue #2646. Analytic reductions plus an exact finite symbolic certificate (not a bounded-offset search). This extends [triality and pairs](triality-moments-and-pairs-agent10.md), proof blob a94cc3825ff4d7893262603f5ce3234a874e5456, using Agent6 primitive normalization. All conclusions concern necessary conditions on a possible primitive exceptional signed tiling. No unrestricted solution or verified original increment.

## 1. No nonzero-center tile has two internal magnitude pairs

All four absolute offsets within a tile are distinct and nonzero. An internal opposite-label pair cannot use different quartets, since cancellation of C and -C would require equal absolute offsets. Each quartet can contain at most one internal pair when C!=0 (two would give quartet sum zero rather than +/-4C). If both quartets contain a pair, their offset pairs a,b and c,d satisfy a signed equality +/-a+/-b=+/-c+/-d=2C. Some signed sum of the four offsets is therefore zero. By the two Hadamard half-sign frames in the triality proof, one of the other linked types has a zero offset, forbidden. Thus the sole possible tile with multiple internal pairs is an odd-offset tile at C=0, which has four loops and is an isolated singleton.

In particular every connected two-tile component is either loop-free, or has exactly one internal pair per tile and six cross-tile magnitude edges. Their loop counts agree by degree eight. The mod-16 squared-label sum of a tile is 8 for odd offsets and 0 for even offsets. Since the two tiles in a component have the same six or eight split magnitudes and each internal pair contributes 2 mod16, the two types must have the same parity.

## 2. Analytic exclusion of every same-side two-tile component with loops

Suppose two tiles in the same side form a connected two-tile component with loops. Negate the second tile for comparison. Their common six-element split set S has sum zero, all nonzero distinct magnitudes, and no opposite pair. Orient the first quartet to be the one without the loop. Each representation of S uses a symmetric quartet with center C!=0, and a remaining pair (u,v)=(-2C+P,-2C-P), where +/-P is its internal magnitude pair. Thus u+v=-4C and Q (common squared-offset norm for all three types of one side) equals

    Q = (sum_{x in S} x^2)/2 + P^2 - 4C^2
      = (sum_{x in S} x^2)/2 - uv.

The two omitted pairs have equal product. They cannot coincide or share one label: equality of product and nonzero labels would force the same pair and hence the same internal magnitude, contradicting disjoint tiles. Write the two disjoint pairs as (u,v),(w,x), and the remaining labels as y,z. Set p=u+v, q=w+x, r=y+z, so p+q+r=0 and pq!=0.

The first symmetric quartet is {w,x,y,z}, paired with sum -p/2; the second is {u,v,y,z}, paired with sum -q/2. If both pair w with x and u with v respectively, q=-p/2 and p=-q/2, impossible. If both use cross pairings, rename within pairs so y is paired with w and u, z with x and v. Then u-w=v-x=(p-q)/2=k'. If k'=0 the omitted pairs coincide. Otherwise equality uv=wx gives k'(q+k')=0, hence p=-q and y=-z, impossible in S.

It follows that exactly one uses an internal opposite pairing. Rename the representations so the first pairs w with x, hence p=-2q. For even offsets C is odd, so p and q are both 4 mod8, which contradicts p=-2q. For odd offsets C is even, write q=8k, p=-16k and use global negation to take k>0. Put P=|u-v|/2, R=|w-x|/2; they are odd positive integers and equality of products gives P^2-R^2=48k^2. In particular P>4k and P>R. The first quartet is centered at 4k; its two offsets are R,P because y,z are translated negatives of u,v. Its mixed offsets have absolute values P+4k,P-4k. The second quartet is centered at -2k and its offsets have absolute values P+6k, |P-6k|, while its internal quartet offsets have absolute values |2k+R|,|2k-R|. The largest offset of the second tile is P+6k, strictly exceeding the first tile's maximum P+4k. This excludes the same type.

For distinct odd types on the same side, the second is one of the two half-sign frames of the first. Its maximum must be either M=(3P+R)/2 or M-min(R,P-4k): among sign sums of four positive numbers, the largest absolute halfsum in the parity class containing all-positive signs is their halfsum, while the other class achieves this minus the smallest number. Equality P+6k=M forces P+R=12k and P-R=4k, hence P=8k,R=4k, not odd. Equality with M-R forces P-R=12k and P+R=4k, impossible. Equality with M-(P-4k) forces R=P+4k, also impossible.

Thus EVERY same-side connected two-tile component is loop-free, and by the earlier triality proof is a same-type pair of opposite centers. Every mixed-side two-tile component is same-parity with one loop per tile.

## 3. Complete three-parameter description of mixed even pairs

For a mixed-side even-even component, the six split labels consist of five congruent q_i mod4 and one y=-sum q_i of the other residue. The two symmetric quartets omit different members of the five. Their intersection is a triple x<z'<z, write x=r, z'=r+4a, z=r+4a+4b, with r odd and a,b positive. The possible fourth member completing a symmetric quartet is exactly one of

    u_L=r-4b, u_M=r+4b, u_R=r+8a+4b.

Indeed the three shared members contain one opposite pair; choose it and the fourth is determined. The corresponding centers are

    C_L=r+2a, C_M=r+2a+2b, C_R=r+4a+2b.

Pick distinct completions i,j among L,M,R (the two sides may be interchanged). Their five-element sum is Q'=x+z'+z+u_i+u_j. For the tile with completion i, its homogeneous offset quartet is determined by the four differences from C_i, and its mixed offsets are C_i+P_i,C_i-P_i with P_i=(u_j+Q')/2. The second tile uses completion j and actual center -C_j. The opposite homogeneous half-offset parity requirement is C_i-C_j=2 mod4, equivalently b odd for LM, a+b odd for LR, a odd for MR. Nondegeneracy and disjointness are the only other requirements. This describes ALL mixed even components, with no bound on r,a,b.

The union of the eight odd absolute-offset projections on a side is determined by its even vector. If the homogeneous offsets are A,B and mixed offsets C+P,C-P, these projections are the absolute values of C +/- (A+B)/2, C +/- (A-B)/2, P +/- (A+B)/2, P +/- (A-B)/2. The first four are averages of the four nonopposite pairs in the homogeneous quartet. The triple common to both quartets has three pairs, only one opposite in each; the two excluded pairs differ because centers differ. The remaining common pair gives a shared odd offset, namely the THIRD completion center. Direct substitution also gives a second common projection value (possibly equal up to sign):

| Completion choices | Common signed projection values |
|---|---|
| LM | r+4a+2b, 3r+4a+2b |
| LR | r+2a+2b, 3r+10a+2b |
| MR | r+2a, 3r+10a+8b |

Every value must be nonzero by injectivity. Consequently a mixed even component cannot coexist with all four odd types having a zero-center tile: the two sides would duplicate at least one opposite magnitude pair. This is an analytic, unbounded obstruction to the obvious six-tile local seed.

## 4. Exact symbolic noncoexistence of mixed even and mixed odd two-tile components

**Claim:** a mixed even two-tile component and a mixed odd two-tile component cannot occur disjointly in the same primitive tiling. The certificate [rose_symbolic_pairs_agent10.py](../sims/rose_symbolic_pairs_agent10.py) proves the claim over ALL integer r,a,b, not merely a parameter box.

For each of the three completion cases of Section 3, express every offset and label as an integer coefficient vector in (r,a,b). Both sides' even vectors are fixed by the displayed formulas. The only possible linked odd frame shapes arise from all permutations within the two quartets, swapping quartets, and all independent sign choices (global sign is immaterial). Apply the two Hadamard frames exactly and quotient only by sorting types, swapping quartets and taking offset sign/order equivalence. There are exactly two possible full shape variants per side in each case.

For either linked odd type on each side, a tile in a mixed odd two-tile component has exactly one internal pair. Orient its loop-free quartet first. Its center is one of +/- (c+d)/2, +/- (c-d)/2 for its second offset pair c,d; its internal magnitude P is the complementary half-sum/difference. Its six split labels are C +/- a', C +/- b', -2C +/- P, where a',b' are first-quartet offsets. Keep the parity classes of (r,a,b) in which C is even; if two candidate centers have disjoint allowed classes they cannot coexist.

For any pair of candidate odd tiles the six split linear forms S must match the negated six forms T of the other tile as multisets. A bijection imposes six homogeneous linear equations in three variables. The certificate explores matchings with rank zero or one; when rank two is reached, the remaining possible parameter vectors lie on the line generated by the primitive integer cross product of the two equations, so testing equality of the two six-value multisets on that direction is sufficient (possibly overinclusive). Rank three permits only zero parameters. At rank one retain the primitive plane normal. This enumerates every nonzero matching solution subspace, without numerical arithmetic.

Reject any such subspace that forces a repeated signed label among the four actual tiles or a zero/equal absolute offset within any linked type. For a line, check all pairwise linear differences on its primitive direction; any integer point is an integer multiple, and r odd requires that multiple odd. Also a,b>0 requires their direction coordinates to have the same nonzero sign. For a plane, a forced collision is a forbidden linear difference proportional to its normal. If its normal has zero r coefficient and same-sign a,b coefficients (including zero), no positive a,b exist; if no allowed parity class satisfies the normal modulo2, it is impossible. These tests are necessary conditions only, so no surviving subspace establishes the exclusion.

Exact run: 768 center-pair cases with common parity classes; 102 rank-one plane and 2610 rank-two line subspaces (counted by case, no rank-zero cases); 1992 forced collisions, 680 incompatible positive directions, 40 incompatible parity classes, zero survivors. Every calculation uses integer coefficients, gcd, cross products, and dot products. The code asserts the full count vector. There is no cap, sampling, or offset/order cutoff in this certificate.

## 5. Consequences for a full partition

A connected component of k tiles is sign-symmetric and has 4k distinct magnitudes. Its squared-label sum is 8k mod16, since each opposite pair contributes 2 mod16. The sum of tile signatures is 8 times the number of odd-offset tiles, so EVERY component has an even number of even-offset tiles. Since each side has h odd even-type tiles, at least one mixed component must contain an odd number of even-type tiles from EACH side.

Suppose all components have size at most two. The preceding parity observation forces a mixed even pair. Section 4 then excludes mixed odd pairs. By Sections 1–2 and the earlier loop-free classification, all non-singleton odd components must be same-type pairs of opposite centers. Each of the four odd types occurs h times, h odd, so each must have a singleton at C=0. Section 3 excludes these four simultaneous singletons. Contradiction.

**Every primitive exceptional signed interval tiling, at every odd h and unbounded offsets, must contain a connected opposite-magnitude component on at least three tiles.** In particular no construction made solely of opposite-center pairs, isolated zero-center tiles and mixed two-tile trades can work. This is not an unrestricted nonexistence proof. The remaining route requires a genuinely larger sign-symmetric component and an interval completion.

There is also a constraint on the split-minimum S=4 case: by the side residue imbalance 4 mod8 and exactly four split labels, they all have the same mod4 residue on either side. Since every mixed component has at least four split edges (even count by degree parity, and a zero sum of distinct nonzero split magnitudes cannot have one or two terms), S=4 gives exactly one mixed component. It cannot have only one tile on either side: then four split labels leave two internal magnitude pairs in that tile, contrary to Section 1 (a zero-center tile has no split labels). Thus S=4 forces a mixed component of size at least four, with at least two tiles per side.

Independent review and source priority remain pending. The analytic same-side theorem and common-offset obstruction do not depend on the symbolic computation; the all-component-size conclusion uses its exact certificate.
