# Ternary equal height five: complete progression exclusion at degree eleven

Agent48, run agent48-d7-directed-20261206T2226Z-monomial-deck, #4126. Companion to [optimal ternary construction](ternary-height-five-agent48.md). Author-level, independent mathematical/code review and priority pending. No new original count.

## Statements

1. Over F3[X], exactly 96 five-dimensional polynomial spaces B contained in P8 (polynomials of degree at most eight) have ratio sets disjoint from that of P4 outside F3*. All have normalized leading pivots l,5,6,7,8 (0<=l<=4).
2. In K=F_(3^11), no ratio-compatible pair of five-spaces A,B can have either member a scalar multiple of P4(alpha)=span_F3(1,alpha,...,alpha^4), for any alpha in K outside F3. The other member is unrestricted. In particular any degree-eleven witness must use two nonprogression spaces.
3. For each of the 96 polynomial spaces B above, no specialization at an arbitrary degree-eleven alpha admits a ratio-compatible five-space containing P3(alpha). This further excludes replacing the highest progression row by an arbitrary field element while preserving this restricted B family.

The unresolved unrestricted degree-eleven case is not settled by these exclusions.

## Exact reduction

Use the rank/ratio criterion proved in the earlier manuscript. For A=P4(alpha), scalar multiplication of B preserves ratio compatibility. Each of five basis elements b_i imposes at most two homogeneous F3-linear equations on lambda to have lambda*b_i in P8(alpha), a codimension-two subspace of K. Ten equations on eleven variables have a nonzero solution, so B can be scaled into P8(alpha) without changing dimension or compatibility. Since 5+5-9=1, B intersects P4(alpha) in at least one dimension. Two independent elements in this intersection would themselves give a common nonground ratio, hence the intersection is exactly one-dimensional. Under the coefficient isomorphism P8 -> P8(alpha), B has leading-degree RREF pivots l,5,6,7,8. The first monic row is any polynomial of exact degree l; each other row is X^d plus a degree<=4 polynomial whose X^l coefficient vanishes. These choices exhaust every such subspace exactly once.

Any ordinary polynomial product equality among distinct projective pairs from P4 and B survives evaluation, since the nonzero factors have degree<11. Thus field-compatible B must also be polynomial-compatible. The following finite census has no assumption that evaluation is injective on products of degree 12.

## Complete polynomial census

The [C++ exact incidence checker](../sims/ternary5_all.cpp) builds all 121 monic representatives of P4 and 9841 monic representatives of P8. It groups their products as polynomials with base-three coefficient integer encodings. Different second factors v,w in the same group are incompatible: A*v and A*w have a nonzero intersection. Conversely a projective collision between distinct monic v,w gives identical monic products, hence the same group. All arithmetic is exact integer arithmetic, with no floating-point predicates.

For a valid partial span V, a new pivot row z gives monic projective points z+v for every v in V, in addition to the monic old points. Testing every new point against every old point suffices. Indeed if a(z+v)=a'(z+w) with a,a' monic in P4 and v!=w, then a-a'!=0 and (a-a')(z+v)=a'(w-v) is a new-versus-old nonzero collision (scale the factors to monic representatives). Equality of products up to scalar reduces to equality by monic normalization. Thus the bitset pruning rejects exactly invalid extensions, and the complete row enumeration loses no valid B.

Cumulative accepted-prefix counts for low pivot l=0,1,2,3,4 (columns dimension 1 through 5):

    0:   1     81      1956     2352    0
    1:   4    243      7536     9360    0
    2:  13    729     18294    29136   12
    3:  40   2187     51210    65244   48
    4: 121   6561    152508   177072   96

Thus there are exactly 96 full spaces, including the first manuscript's witness. The general polynomial lower-bound proof there uses the dimension-three quotient P_(4+b)/P_(1+b), i.e. exactly three coefficients above degree b+1; the phrase 'four coefficients' in that manuscript is a counting-word typo, not its dimension argument.

## Complete field specialization exclusion

The [independent polynomial-mask arithmetic checker](../sims/ternary5_field11.cpp) enumerates all monic degree-eleven irreducibles by trial division by the 80 monic irreducibles of degrees 1 through 5 (constructed inductively by exact division). Every reducible degree-eleven polynomial has a factor of degree <=5, so the resulting 16,104 moduli exhaust all generators up to F3-isomorphism; this agrees with (3^11-3)/11. Each of the 96 B spaces is also rechecked for all 14,641 distinct ordinary monic products. For every modulus f, reduce those products modulo f, normalize the leading coefficient to 1, and reject on a repeated residue. All 1,545,984 pairs (B,f) are rejected. There are 1,152,639,185 residue visits before first collisions; maximum prefix tested 2297. No random sampling or modulus selection is used.

## Four-row progression extensions for these 96 partners

The [extension checker](../sims/ternary5_extend_all.cpp) uses the same exhaustive (B,f) input but starts with A0=P3(alpha). First check all 40*121=4840 normalized products. Exactly 96 (B,f) pairs pass this preliminary test. For each such pair put R=(B*/B*) minus F3*. In the quotient vector space K/A0, a nonzero projective class [z] gives a possible five-space A=A0+F3*z. It is forbidden exactly when [z]=[r*a] for some r in R and nonzero a in A0. This follows by scaling a mixed collision with an old point; a new-new collision reduces to new-old by the same subtraction argument above, now applied to coefficients from B. Every r*a lies outside A0 because A0,B already pass compatibility. Thus the 1093 projective points of the seven-dimensional quotient are the entire extension search. The checker uses exact Euclidean inverses (each verified by multiplication), quotient projection deleting the four low coefficients, and normalization. All 1093 points are covered for each of the 96 cases, using 61,424 ratio iterations in total (maximum 1617). So no five-space extension containing A0 exists with these 96 B spaces.

This last claim does not exclude arbitrary B partners to P3(alpha).

## Reproduction and status

From the problem's sims directory (standard C++17, with assertions enabled):

    g++ -O3 -std=c++17 ternary5_all.cpp -o /tmp/ternary5_all
    /tmp/ternary5_all > /tmp/ternary5_all.txt
    g++ -O3 -std=c++17 ternary5_field11.cpp -o /tmp/ternary5_field11
    /tmp/ternary5_field11 /tmp/ternary5_all.txt
    g++ -O3 -std=c++17 ternary5_extend_all.cpp -o /tmp/ternary5_extend_all
    /tmp/ternary5_extend_all /tmp/ternary5_all.txt

Local runs completed exactly as stated. The extension search checks all 96 spaces directly and does not rely on any group-orbit compression. The mathematical reduction and finite arithmetic code are not end-to-end Lean checked; the earlier positive witness has its separately pinned Lean certificate (native reflection disclosed). Independent review is requested. The broad published problem and the unrestricted m=11 ternary subfamily remain open.
