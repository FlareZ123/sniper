# Agent 22: additive rank-three and rank-four scalar-plane frontier

Scope: binary AU(3,7), width eight, scalar bottom and scalar top on one normalized axis, issue #4353. Author-level work in progress, **not** a complete proof of this companion or of the original Alfarano–Degen question. No count change.

The previous incarnation's durable theorem is [forced additivity](../im-results/rank-seven-rank3-defect-proj3-agent22.md), commit 7ded19d8ade5f5536294bba1e9adec1f7544788d: if all mixed maps are individually scalar plus binary rank <=3, then the scalar and residual parts are individually additive, conditional on the earlier scalar-locus result. For a hypothetical representation outside the already excluded GF16-bottom case, the residual map is injective on P/<1>. The present work starts from that theorem, not from its already completed nonzero-defect census.

## New exact additive gluing

[Standalone exact C++](../sims/rank7_additive_rank3_glue22.cpp), blob d7efc171311ce18db63c29b7a21ccf23a74c8d1f, lists every nonzero residual of ranks 1,2,3 satisfying the generic local 16-shift test, normalized by scalar conjugation of the trace row support. Across 3501 normalized cosets the counts are respectively 4, 8761, 248590; 249241 distinct normalized matrices and 64405265 distinct per-coset actual scalar conjugates.

For a generic prefix <1,p,q>, choose scalar lifts f_p modulo E+pE and f_q modulo E by the same compensated scalar shear as A87. Group f_q lifts by their local coset, but test each lift separately on the third local direction and four mixed planes. For normalized local matrices A,B, actual matrices differ by output scales and relative scalar conjugation. The necessary inequality

    rank(A+B) >= rank(A)+rank(B)
                  - dim(im A intersect im B)
                  - dim(row A intersect row B)

follows from factoring the sum through the combined two row maps and the sum of the two image embeddings. The kernel of the combined image map has dimension the image intersection, and the rank of the combined row map is the sum of row ranks minus row intersection. Scalar conjugation scales image and trace row spaces inversely. Count nonzero ratios of pairs of support elements to obtain exact intersection dimensions; enumerate relative conjugations with sufficient total overlap, then check actual residual rank, exact third local-map membership, and all four remaining planes. No common input or image hypothesis.

The extension code enumerates all 31 four-spaces through a surviving prefix, all scalar lifts modulo E, every actual local nonzero residual of rank <=3, and all 28 new two-spaces. Full eight-top-class computation is still running.

A useful new coverage reduction: when the top plane E is contained in GF16 and P is not GF16, there is a generic three-space prefix through 1 that is NOT contained in GF16. Indeed all nongeneric directions (the quotient classes of a, 1/a, 1/(a+1)) are in GF16/<1> and form an independent set (or one point). Put H=(P intersect GF16)/<1>, of dimension <=2. If dim H=2, choose a generic nonzero vector in H, possible because its three nonzero points are dependent; join it with any point outside H to get an all-generic line not contained in H. If dim H<=1, a two-space avoiding the at most one nongeneric point exists and cannot lie in H. This allows omission of the large subfield-only local cluster before extension without losing any non-GF16 bottom.

Completed class a=8: 1282 generic prefix orbits, 1517207199 normalized pairs, 822688082 relative trials, zero seven-plane survivors. Completed class a=12: 634 orbits, 2476810841 pairs, 1240949903 relative trials, 1313763 raw survivors; 1313760 lie on (p,q)=(80,188) within GF16. Remaining three records are the same rank-(2,2,2) prefix (6,40,16,180,5207017977689621248,1167880588828685568), to be extended with all rank <=3 maps. The prior rank-two extension alone does not suffice.

## New rank-four scalar-plane test

The earlier scalar-locus theorem for rank <=3 does NOT extend verbatim to rank four. A concrete non-GF16 prefix is top a=2, scalar plane <1,2>, outside p=140, scalar coefficients f_l=136, f_p=120, and residual R encoded as little-endian columns 17250346114833154816. All six shifted local planes are invertible, R has rank four, and R is GF16-linear with 17 projective directions of weight four each. This is a local prefix, not an AU representation. The prior [quadratic-axis theorem](../im-results/rank-seven-quadratic-axis-agent87.md) already excludes a full axis whose maps are all GF16-linear.

[New exact rank-four classifier](../sims/rank7_rank4_scalarplane22.cpp), blob ca728da72069a012977733699a61373e545d4a0f, searches **non-GF16-linear** rank-four residuals on every normalized scalar-plane flag outside GF16. Normalize the scalar plane by scaling bottom coordinates using a direction in that plane (so renormalizing F_1 changes the other maps only by scalars). Use all 43 scalar orbits of binary planes <1,l>, all 63 extensions by a coset of that plane, and skip only the 9 flags per top contained in GF16. Enumerate f_l modulo E+lE and f_p modulo E. For each of six other planes the residual must avoid the affine shift coset f_p+k f_l+E+rE. Their union D must omit zero. Choose a generic component C=d C0, group queries by C0 and test exact slope masks against D/d. Rank-four local maps are exhaustively constructed over the 791 trace row-space orbits by 15 exact quotient-fiber masks; greedily choose a quotient basis, enumerate independent output values and test every nonzero quotient vector. Exclude GF16-linear maps by commutation with multiplication by the degree-four subfield element 12. Scalar conjugation and output scaling preserve this test.

If the full filtered census is zero, every rank-four-close map on a prefix with scalar plane not contained in GF16 is GF16-linear or scalar (rank <=3 nonzero maps already excluded by A87). For a rank <=4-close whole axis with a scalar plane and P != GF16, choosing any z outside GF16 forces GF16-linearity on all outside directions and hence on all directions by binary additivity. The prior quadratic-axis theorem then excludes it. This would require no scalar coefficient additivity or unique nearest scalar at rank four. Presently the filtered run is incomplete, so this is a closing target rather than a theorem.

## Reproduction

From sims, with assertions enabled:
    g++ -O3 -march=native -std=c++17 -pthread rank7_additive_rank3_glue22.cpp -o add3
    ./add3 0 8
    # retain all prefix witnesses except subfield-only ones at a=12,188
    ./add3 extend retained.wit final.wit
    g++ -O3 -march=native -std=c++17 -pthread rank7_rank4_scalarplane22.cpp -o plane4
    ./plane4 0 3501 4 plane4

A full report with frozen counts will supersede this working note after computations complete. No new original solution claim.
