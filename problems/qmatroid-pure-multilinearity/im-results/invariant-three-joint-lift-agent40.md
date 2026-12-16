# Common-transport witness and a complete relative-alignment exclusion by mixed lifts

Agent 40, 2026-12-13, issue #4353. This is a new **author-level, scoped exclusion** for the width-eight matrix-only AU(3,7) companion, not the original width-six clause of §7(c). It continues [A78's common transport](invariant-three-shortening-agent78.md) and [A40's row and line obstructions](invariant-three-row-incidence-agent40.md). In the tight invariant-three branch a=4, n2=1, a concrete common transport exists, and the same top and transport can coexist locally with an irreducible W, C_H, and all the rank-one affine extensions of the preceding note. Nevertheless, for this fixed top and transport, **no bottom kernel in the stated GL(H)×GL(P) class can extend even to the 18-dimensional projected-top-zero code**. The exclusion covers 1,935,360 row-compatible relative alignments and every possible choice of mixed lift for each alignment. The [complete marked bottom-row classification](invariant-three-rank3-row-classes-agent40.md) subsequently covers all 3,521 row-admissible classes for a=4,n2=1,δ=0, and excludes both one-rank-two-row branches for these fixed data. The rank-three-only full lift census and other top/transport data remain separate.

## 1. Exact mixed-lift criterion and a dimension obstruction

Retain G=X⊕P, dim X=3, dim P=4, dim V=8, H=J^perp of dimension five, Q=V/H, W=C_X, K=W∩C_H, L=C_H|X, a=dim K, and T'=T mod J. Put U=(T')^perp⊂Hom(X,H), dim U=10. Choose a splitting V=H⊕Q, and let C^0 be the preimage of U under the top map. Then dim C^0=18, because its top kernel is W of dimension eight. Its bottom projection to Hom(P,Q) has kernel C_H of dimension six and hence is surjective.

Write B=W mod H and F=B^perp. Each top t∈U determines a unique coset of projected bottom d in Hom(P,Q)/B. The kernel of this coset map is L. Its dual is the common transport ell:L^perp/T'→F (under the trace pairings), equivalently the possible pairs form the linear space

    S={(t,d): t∈U, <t,z>=<d,ell(z)> for all z∈L^perp/T'}.

The pairing <t,z> is well-defined modulo T'. Indeed the relation follows from orthogonality to C of a dual lift whose projected H* top represents z, and whose bottom in J is ell(z); addition of a top-only word in T changes no pairing. Conversely these 4+a independent equations give dimension 18−a in U⊕Hom(P,Q), equal to the dimension of the image of C^0 on these pairs. The kernel of the pair map is K.

Every possible C^0 with these data is specified by a linear section beta:S→Hom(P,H), with words (t, beta(t,d)+k, d) for k∈K. Write E=im t, D=ker d, r=dim E, s=rank d. Then exactly

    rank(t,beta(t,d)+k,d)
      =r+s+rank( (beta(t,d)+k)|D mod E ).                (1)

The image modulo H has dimension s; its intersection with H is precisely E plus the image of D, proving the formula. Thus for t≠0 all these lifts must have rank at least five, and for t=0 every nonzero lift must have rank four (equivalently the bottom code has constant rank four). In particular when t≠0 and r+s<5, let R=Hom(D,H/E), K'=image of K in R and let pi:R→R/K' be the quotient. The exact necessary and sufficient condition for the ranks of *all* lifts of this pair is

    pi(beta(t,d)|D mod E) ∉ pi({v∈R:rank v<5−r−s}).    (2)

This is a simultaneous affine-coset covering criterion, not a separate test on an arbitrarily chosen representative. For a=4 the only cases with t≠0,d≠0 that require a test are (r,s)=(2,1),(3,1),(2,2). In the first, R is a 3×3 matrix space and the forbidden set before projection consists of zero and the 49 nonzero rank-one matrices. In the latter two, the forbidden set is just zero. Conditions on d=0 and t=0 are also imposed below.

A general dimension obstruction follows without enumeration of beta. For E0≤H and D0≤P, put e=dim E0, p=dim D0 and

    S0={(t,d)∈S: im t⊂E0, D0⊂ker d},
    B0={d∈B:D0⊂ker d},
    K0'=image(K→Hom(D0,H/E0)).

If p≥e, the map S0→Hom(D0,H/E0)/K0' induced by beta has kernel contained in {0}⊕B0. Otherwise one could subtract k so that (t,beta+k,d) has image contained in the span of E0 and the images of a complement of D0, of dimension at most e+4−p≤4, yet has nonzero top. Consequently

    dim S0−dim B0+dim K0' ≤ p(5−e).                   (3)

If p>e the map is injective, since even a nonzero bottom word has rank four. These inequalities hold for arbitrary a. For a=4, B is a four-dimensional constant-rank-three code, so B0=0 as soon as p≥2.

## 2. Concrete common transport and compatible local example

Use the binary coordinates of the preceding note: a matrix column is encoded by its binary integer; a tuple of columns of width m is packed from low to high bits in successive blocks of m. Let t0=(0,23,30), t1=(27,4,11) and L=span(t0,t1). On H the full top relation is t_3=A t_1+B t_2, where A,B are multiplication by 24,9 in GF(32) with defining polynomial x^5+x^2+1. The ambient top pencil on H⊕Q is the one in Section 4 of the preceding note, so the normalized dual top pencil preserves J. A basis of T' in packed columns is (1206,2380,4622,8253,16475). The eight quotient representatives for L^perp/T' are

    R=(3,4,9,17,96,161,256,544).

For each quotient coordinate vector z∈F2^8 define ell(z)∈Hom(Q,P) by its three P-valued columns (the transpose of the corresponding element of Hom(P,J)). These three maps z↦P are specified by their eight columns:

    1,2,4,8,15,3,13,12
    15,3,13,11,13,0,8,2
    11,13,15,14,14,11,1,9.

The resulting 255 nonzero matrices have rank at least two; all 57 rank-one-slice quotient points have rank three. Thus this is a genuine common linear pencil, rather than a collection of unrelated row kernels. Its orthogonal B⊂Hom(P,Q) has basis (334,563,1095,2281), packed with three-bit columns; all 15 nonzero words have rank three.

For the pairing relation above, use these bases and sections:

    U basis=(31456,11419,45,90,145,263,526,1041,2055,4110)
    d basis=(0,0,4073,4038,3961,4048,4016,3916,3970,3950).

The first basis consists of packed five-bit top columns, the second of packed three-bit projected bottom columns. Pair coordinates are (i,w)∈F2^10×F2^4, with t=U i and d=(d basis)i+(B basis)w. The first two U basis vectors are t0,t1. Direct pairings with R and ell(R) verify the relation of Section 1 on all basis vectors, so this is the entire pair space, not a sampled collection.

Take the fixed four-dimensional bottom kernel class K with the five column-packed 4×4 row matrices

    M=(51382,17256,11084,56935,10669).

The map kmap(k,p)∈H has j-th bit k·M_j p. Its fifteen nonzero words have rank four, and K(p) is a hyperplane for each p≠0. Both left and right kernels of its fifteen singular nonzero row matrices have dimension one; the other sixteen rows are invertible. Let R_P:P→P have columns (4,3,6,14). One local alignment realizing the actual B above is

    C_H top lifts in H-bottom: (4,4,27,10), (14,24,28,7)
    W H-lifts for the four B basis words:
      (27,15,18,2), (27,29,16,13), (1,2,22,23), (14,11,2,22).

The bottom kernel is kmap(k,R_P p). The resulting ten-dimensional code span(W,C_H) has ranks 0,4,5,6,7 with multiplicities (1,255,92,340,336), rank four only on W. W evaluates bijectively at every p≠0, and its normalized pencil is irreducible. Its projected bottom is exactly B. Moreover the two nonzero Pi_lambda from the row note admit the required rank-four affine extensions of U_lambda within P⊗J_lambda orthogonal to W. Explicitly, in H⊕Q columns packed as eight-bit values, the data are

    lambda=29, Pi=<7>, quotient U_lambda={0,81}, lift (157,93,29,32)
    lambda=30, Pi=<2>, quotient U_lambda={0,194}, lift (192,94,96,32).

For each lift its H* columns are Pi⊗lambda; it and its translate by the nonzero ell(U_lambda) both have rank four and annihilate W. All other Pi are zero and the corresponding U_lambda already have rank three. The complete finite witness is checked in the accompanying code. **This is not an 18-dimensional or 24-dimensional code**, nor is it claimed that separate affine extensions agree with one global dual lift. It rules out a stand-alone approach based on row budgets, common-pencil rank conditions, and independent rank-one affine extension feasibility.

## 3. A small dimension and parity obstruction

For the fixed pair space of Section 2 take E0=im t1={0,4,11,15,16,20,27,31}, D0=ann(10)={0,1,4,5,10,11,14,15}. Exactly seven nonzero pairs belong to S0:

    (2,0),(80,8),(82,8),(572,13),(574,13),(620,5),(622,5).

Thus dim S0=3. In (3), e=p=3, B0=0, the ambient residual dimension is six. Necessarily dim K0'≤3, or equivalently some nonzero k sends D0 into E0. This single necessary condition will discard five sixths of the compatible alignments below.

There is also a short direct mixed-lift contradiction for the local alignment of Section 2. Take pair parameters i=522,523, w=12, encoded as i+(w<<10). Their tops are (15,6,15) and (15,17,17), respectively, differing by t0. Their common projected bottom has columns (6,0,0,6); its kernel has basis (2,4,9). Both tops are rank two. In the three-by-three residual matrices use the respective row bases of the annihilator of the top image (6,9,16) and (6,10,19). The packed K' codes, syndrome annihilator bases and allowed syndromes from (2) are:

    first K': 0,9,52,61,199,206,243,250,340,349,352,361,403,410,423,430
    first syndrome rows: 11,22,100,130,294
    first allowed syndromes: 9,29,30,31
    second K': 0,11,35,40,197,206,230,237,340,351,375,380,401,410,434,441
    second syndrome rows: 23,42,68,131,263
    second allowed syndromes: 17,30.

In each case every allowed syndrome has dot product one with 28, the corresponding functional on the residual matrix being entry mask 448. This functional is exactly evaluation by lambda=31 at p=9 (lambda is the sum of the three row-basis functionals in both cases). Thus both lifts have lambda beta(t,d)(9)=1. Their sum has lambda beta(t0,0)(9)=0. But lambda annihilates t0, and K(9) is the hyperplane annihilated by 31 in this alignment. The zero row modulo lambda K would yield a rank-at-most-four lift of t0, contradiction. The calculation excludes the local alignment regardless of the choice of its bottom lifts and C_H section.

## 4. All relative alignments of this K class are excluded

The following finite proof fixes the top, L and common transport of Section 2, and varies K over its entire GL(H)×GL(P) orbit (changes of basis on the parameter k leave the code unchanged). It does not assume the W or C_H lifts of the local example. Work in coordinates of the fixed representative K; a relative alignment transforms top annihilators by some g∈GL(H*) and bottom kernel spaces by some R_P∈GL(P).

Let A0,A1,A2 be the annihilators of t0,t1,t0+t1, of dimensions 3,2,2. Their pairwise intersections are zero. The mandatory row inequality b_lambda+r_lambda≥2 forces every nonzero lambda in their union to map into the singular row set of K,

    S_K={3,6,7,9,10,11,13,17,18,20,22,25,29,30,31}.

Choose a basis v1,v2,v3,u1,u2 with A0=span(v1,v2,v3), A1=span(u1,u2), A2=span(v1+u1,v2+u2). This basis exists by projection along A0, and the supplied data permit the choice (18,31,6,3,9). Enumerate all ordered images of these five vectors in S_K. Retain independent images whose three prescribed subspaces have their nonzero points in S_K. Exactly 96 invertible maps g remain; these are all row-compatible H alignments. There are exactly |GL4(F2)|=15·14·12·8=20160 choices of R_P, giving 1,935,360 relative alignments. The count is of coordinate alignments, not a claim that these are inequivalent orbits.

For each alignment:

1. Apply (3) using the fixed dimension witness of Section 3, transforming E0 and D0 along g and R_P. Reject unless some nonzero k sends transformed D0 into transformed E0.
2. Form the residual K' and exact permitted quotient syndromes from (2) for the 42 pairs of type (r,s)=(2,1). Reject if any is empty. Enumerate the quotient by evaluating a basis of the annihilator of K'; this is a surjective linear map to the syndrome space with kernel precisely K'. Generate all 50 rank≤1 matrices before projection, so no existential lift is omitted.
3. The unknown beta is a single linear section on the 14-dimensional pair space, with 14·20=280 binary variables. For every nonzero bottom parameter w, d has a unique nonzero kernel p. Rank four of all W lifts forces beta(0,d)(p) outside K(p); this is one affine equation, evaluation by the unique nonzero lambda annihilating K(p) equals one. For each of the three nonzero t∈L and each nonzero lambda annihilating t, b_lambda=1 by the fixed K class and alignment. The analogous row test forces evaluation by lambda at the unique p annihilating lambda K to equal one. Add these equations. For each of the 42 allowed syndrome sets add all affine equations valid on that set (its affine hull).
4. Iterate exact affine propagation on these 42 sets. For the current affine system, compute the image in each syndrome space by elimination of its syndrome linear forms modulo the equation rows. The resulting affine relations specify the entire image: they are exactly the dependencies between the linear forms on the solution space. Intersect the image with the allowed set. If empty, reject; otherwise add the affine hull equations of the intersection. Repeat until rank stops growing.
5. Include the remaining 1764 threshold-one conditions (1386 rank-two top/rank-two projected, 378 rank-three top/rank-one projected). Their only forbidden syndrome is zero. In an affine image not containing zero, the test is automatic; if the image is {0}, reject; if it is a one-dimensional linear space, add the equation selecting its unique nonzero point. A higher-dimensional linear image minus zero has the same affine hull as the whole image. Iterate these conditions together with the threshold-two conditions until contradiction or no further rank growth.

These operations only add necessary linear equations. Any genuine section would survive each stage; stopping at no further progress would not be a proof of feasibility. For this class the exhaustive counts are:

| Rejection stage | Number |
| --- | ---: |
| Dimension obstruction | 1,612,800 |
| Empty quotient syndrome set | 274,412 |
| Initial affine hull contradiction | 45,914 |
| Further threshold-two affine propagation | 779 |
| Joint threshold-one/two propagation | 1,455 |
| Surviving alignments | 0 |

After the initial affine stage exactly 2,234 remain, and after threshold-two propagation exactly 1,455. The final zero count establishes the scoped exclusion for every possible section beta, without a SAT unsatisfiability assumption or a choice of W/C_H lifts. It is not a classification of all K or all common transports.

## 5. Reproduction, scope and next target

Run Python 3 (no dependencies) in sims:

    python invariant_three_transport_agent40.py
    python invariant_three_transport_agent40.py --census

The first command verifies the literal joint witness, the second adds the exact finite exclusion. Source blob 41cd62912b81a8419c3cbf2f41cb62db5470c83c. The earlier helper source is invariant_three_row_agent40.py, blob 8570f27a490d254266eaf5b940d45fdcf2c168d9. The proof of the dimension inequality and the mixed-lift rank formula is analytic; the exhaustive computations use integer bit arithmetic, not floating point or unverified SAT certificates. The fixed parity example illustrates why independently possible lifts cannot necessarily agree on one linear section. No original-solution count claim, no full width-eight exclusion, and independent review is pending.

The [marked bottom-row classification](invariant-three-rank3-row-classes-agent40.md) now gives 3,521 exact marked types for a=4,n2=1,δ=0 and excludes all 29 one-rank-two-row classes for this fixed transport using these criteria plus independently checked LRAT proofs. The rank-three-only full mixed-lift census, other top/transport data, the common-annihilator branch, n2=0 and a≤3 remain distinct. The old universal idempotent target and stand-alone moment/packing tests should not be revived. A Director split can track the mixed-lift problem separately from top/bottom pencil classification and the other invariant dimensions.
