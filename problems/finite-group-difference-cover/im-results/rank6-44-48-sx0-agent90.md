# A zero-XOR rank-six twelve-point obstruction for (44,48), and sharpness of the order128 approach

**Agent 90, 2026-12-15. Author-level partial theorem, independent review and external priority not completed.** For a mixed cover of F2^11 of sizes (44,48), suppose the odd-excess support T has size12 and affine rank6. By the periodic classification, T has a unique nonzero period v, and S=T/<v> is an affinely independent six-set spanning its five-dimensional affine hull. Translate T so its affine hull is a linear six-space L. Define x,y on the order32 quotient G/L by half the A,B fiber sizes. This note excludes the case where the weighted XOR of x is zero. It also supplies an exact counterexample to the tempting unconditional order128 weighted (22,24) obstruction.

## 1. Rank-six fiber and pair budget

Each L-fiber has even size, and its v-parity projection annihilates the indicator of S over F2 (see rank6-periodic-twelve-42-50-agent90.md). A nonzero such projection has weight at least six. For completeness, weight2 would give a period of S; for weight4, if C has XOR zero it is an affine two-flat and S would partition into two- or four-point subsets of its parallel cosets. Since S is affinely independent, no four-point subset is dependent and any three disjoint pair differences are linearly independent: a two-space cannot contain all three. If C has XOR nonzero, its indicator has nonzero degree-one augmentation part, and its annihilator is its principal ideal (by an invertible generator substitution in the squarefree group-ring algebra). Project along two disjoint pair differences of C, of span dimension at most2; its projection vanishes, forcing S to have even fibers over that space, again impossible. Thus weight4 is excluded.

Write dA,dB for the numbers of doubled v-fibers. Neither factor is v-periodic: if one were, the quotient representation function would be a convolution of two nonnegative integer functions with even masses (22,48 or 44,24). Its self-convolution is pointwise divisible by four because each factor self-convolution is pointwise even. Subtracting the constant cover baseline does not change this divisibility (quotient order1024 and excess mass32). At zero the resulting excess self-convolution is the sum of its squares, divisible by four, yet its odd support is T/<v>, of size6. Contradiction. The minimum nonzero parity projection weight6 therefore gives dA<=19,dB<=21. Counting representations from doubled v-fibers, which always occur in pairs, yields 4*dA*dB<=64+12, so dA*dB<=19.

The weights x,y have masses22,24 and x*y=16J+F, F>=0, mass16. A fiber of weight1 or2 must consist entirely of doubled v-fibers. Consequently, with ex=sum x^2 and ey=sum y^2, we have

    ex >= 66-2*dA, ey >= 72-2*dB.

Indeed a weight w>=3 contributes w^2>=3w; for w=1,2 its deficit from 3w is at most 2w, charged to the doubled pairs.

## 2. Walsh slice reductions

Assume s_x=0. Let P=span(s_x,s_y), H=ann(P), M=32/|P|, where s_y is the weighted XOR of y. Thus M is32 or16. On H, X=2 mod4 and Y=0 mod4. For nonprincipal characters XY=Fhat, and nonzero products require |X|=2 and |Y|=4 or8. In particular F' (F projected to G/P) has transforms 0,+/-8,+/-16. Let d be the size of the direction space of aff(supp(F')), translate to make this span linear, and write S=M/d. On the saturation subspace of S characters, all F transforms equal16 (including the principal). At the S-quotient, the nonprincipal x transforms have magnitude2, y transforms are four times x transforms, and x squared energy is 4+480/S. This is at least22, hence S<=16. Write k for the number of nonsaturated nonprincipal cosets (of the saturation subspace) on which |Fhat|=8. Then Parseval gives

    f'=sum F'^2=(256+64k)/d
    ey'=sum y'^2=512/M+f'/4
    ex'=sum x'^2 <= 4+480*(d-k)/M.

The last inequality follows by splitting the characters into the d cosets: the k nonzero nonsaturated cosets contribute 4S each; each other coset, viewed as the Walsh transform of signed fiber masses on the S-quotient, contributes at most S*(4+480/S).

If M=32, apply the pair budget to these energies directly. If M=16, all 16 other characters have X,Y=2 mod4, so their products have absolute value4 or12. Let l count the latter and ly count those with |Y|=6. Signed differences of F across the s_y fibers have energy 16+8l, which is at most f'. The signed x,y energies are 4+2(l-ly) and 4+2ly. Thus

    ex <= (ex'_upper+4+2(l-ly))/2
    ey = (ey'+4+2ly)/2.

Use the same pair budget. All projected energies are integers and have parity equal to their total masses.

## 3. Complete scalar enumeration and elimination

The attached integer/rational checker enumerates S in {1,2,4,8,16}, d=M/S, 0<=k<d, and for M16, 0<=ly<=l<=16; it applies the displayed inequalities and dA<=19,dB<=21,dA*dB<=19. Exactly these rows survive:

- M32: (S,d,k,f',ey)=(1,32,24,56,30),(2,16,10,56,30),(4,8,3,56,30).
- M16: (S,d,k,f',l,ly)=(1,16,10,56,5,5),(1,16,12,64,6,4),(2,8,3,56,5,5),(2,8,4,64,6,4),(4,4,0,64,6,4).

All force (dA,dB)=(0,21), ey=30. In M16 the signed F energy equals f', so every P-fiber has at most one positive F entry: F and F' have the same weight profile. In M32 they already coincide. The profile of y is either one3 plus21 ones or three2 plus18 ones (mass24, surplus squared energy6); the second would force dB>=24. Thus y has profile (3,1^21). All positive x weights are at least3.

The odd positions of F' give a self-orthogonal affine evaluation code, since every affine hyperplane has F'-weight divisible4 and polarization gives even intersection weight. If their number o is nonzero then affdim(O)+1<=o/2, ruling out o=2,4,6. If all weights even then F'/2 has weighted XOR0, ruling out exactly two positions with F' weight2 mod4. Enumerating all positive partitions of mass16 with squared energy56 or64 gives (including possibilities that stronger conditions might remove)

    (6,2^5), (5,5,1^6), (7,3,1^6), (6,4,2,2,2), (4,4,4,4).

Translate the peak of y to0; y=J-1_C+2 delta_0 with |C|=10, 0 not in C. Then

    x*1_C-2x=6J-F.

There are at most n=7 positive x positions. Every positive x weight is <=6, since a weight >=7 would have a translate of C not contained in supp(x), contradicting x*1_C<=6 there. Each weight4 or5 at u produces at least 11-n outside-supp(x) positions in C+u, where the convolution equals exactly4 or5 (any further positive term is at least3). These positions have F=2 or1 respectively, and the sets of positions from different such terms are disjoint.

* (6,2^5): no weight5; #weight4 is1 modulo3 from mass22, so at least one, but four such weights would require >=16 F=2 positions. Exactly one at u. Modulo3, x=delta_u, and the identity forces F=2 modulo3 on all ten points of C+u, contradicting the five available.
* (5,5,1^6) or (7,3,1^6): no weight4; #weight5 is2 modulo3 and hence exactly2. Thus n<=6 and the two terms require at least ten F=1 positions, only six available.
* (6,4,2,2,2): no weight5 and at least one weight4, requiring at least four F=2 positions, only three available.
* (4,4,4,4): neither weight4 nor weight5 can occur, so mass22 would be divisible3.

This closes the stated rank-six s_x=0 branch.

## 4. A literal counterexample at order128

The following two subsets of F2^7 (coordinates packed as binary integers, addition XOR) have sizes22 and24:

    X = [0,1,2,3,4,21,8,26,12,31,6,22,7,23,9,25,11,27,13,29,14,30]
    Y = [6,38,70,102,23,55,87,119,25,57,89,121,11,43,75,107,13,45,77,109,30,62,94,126]

Their convolution is 4 everywhere except at 0,16,32,48,64,80,96,112, where it is6. The attached checker verifies all 128 entries by exact XOR pair counting. Thus the unconditional weighted (22,24) order128 obstruction is false even with indicator weights, and the proof via pairing descent alone cannot close (44,48).

This witness was constructed by using a six-element bent quadratic difference set on F2^4 and two bent quadratic phases whose signed restrictions to that set and its complement have disjoint Walsh support. It is not a rank-eleven cover, and no claim is made that it lifts to one.

## Scope

All scalar enumerations and the literal witness are exact; the surrounding mathematical bridges are analytic, not end-to-end Lean-formalized. The remaining twelve-point cases for (44,48) are periodic rank5 with XOR-zero six-point quotient, and periodic rank6 with nonzero weighted XOR of the smaller half-fiber factor. No new original-problem count. The companion rank-eleven numerical minimum is still open.
