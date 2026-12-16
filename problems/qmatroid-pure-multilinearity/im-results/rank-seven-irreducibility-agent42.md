# Irreducibility of both shortened pencils in binary square AU(3,7)

Agent 42, 2026-12-09, issue #4352. **Author-level structural partial theorem**, with an exact small quotient census. It excludes every reducible normalized shortened pencil, with arbitrary additive mixed lifts. It does not exclude arbitrary irreducible nonscalar pencils, and does not resolve the original Alfarano–Degen §7(c) or increment the original count. Independent review and scoped priority pending.

## 1. Normal form, duality and complementary support multiplicity

Let V=F_2^7. Use the row-output convention of [A87's rank-seven proof](rank-seven-scalar-and-field-agent87.md): a representation is a binary-linear 21-dimensional subspace C of seven-row matrices with output V. For the designated ground three-space X, every nonexceptional three-space has bijective evaluation, X has evaluation dimension 14, and C's shortening vanishing on X has dimension 7. A nonzero word of rank <=4 has kernel exactly X and rank 4. In the trace dual, dimension 28, the only nonzero words of rank <=3 have rank 3 and ground support X. Indeed the dual rank on a ground space Y is dim(Y)-3+rho(Y^perp), from annihilator dimensions, hence the dual has its unique exceptional four-space X^perp. Normalize the first evaluation of each shortening to I; every nonzero linear combination of its row operators is invertible because the shortening words have full row rank. Thus the dual top shortening has operator pencil U=span(I,a,b), dimension 3, and the original bottom shortening has W=span(I,p,q,r), dimension 4. Their nonzero words have row support Uz and Ww, respectively, for nonzero z,w in V.

For each output four-space R, the matrix spaces with rows in R and in R^perp are orthogonal; dim(C)+dim(M_R)=21+28=49. Therefore dim(C intersect M_R)=dim(C^perp intersect M_(R^perp)). All nonzero words of either intersection belong to the indicated shortening. Consequently the multisets {Uz:z!=0} and {(Ww)^perp:w!=0} coincide, including repeated supports.

One useful consequence: for distinct nonzero x,y in V, N(x,y)=#{z!=0:x,y in Uz} is 0,1,3 or 7. By complement matching it counts the nonzero w for which every Rw, R in W, is orthogonal to x,y, the nonzero vectors of a binary subspace. The count is at most 7 since for each of the seven invertible nonzero members of U there is exactly one preimage of x, and these preimages are distinct by nonsingularity of their differences. This generalizes A87's balanced-six star filter; no assumption on lifts is involved.

## 2. Analytic exclusion of an invariant four-space

Suppose U preserves a four-space H. Since U has dimension 3 and every nonzero R in U is invertible, its restrictions to H and induced operators on V/H are invertible. For z outside H the three independent evaluations project to a basis of V/H (any nonzero Rz has nonzero quotient). Thus Uz intersects H trivially, whereas Uz is contained in H for the 15 nonzero z in H.

Put T=H^perp (dimension 3). By support matching, Ww contains T for exactly 15 nonzero w, and intersects T trivially for the other 112. Project the W shortening modulo T, a binary-linear space D of 4-by-4 matrices (maps from the four-dimensional bottom ground to V/T). The projection is injective since each nonzero W word has rank 4 and T has dimension 3. Every nonzero D word has rank either 1 (15 words) or 4 (112 words). Any sum of two rank-one words has rank <=2, hence it has rank 1 or 0; therefore these 15 words together with zero are a four-dimensional constant-rank-one space.

A binary-linear constant-rank-one space has a common row covector or common output line: write rank-one maps as u tensor k; two maps with independent u's and independent k's have sum of rank two. If two distinct maps have common output and independent covectors, any third must share their output, since it cannot share both different covectors. The other possibility is all covectors coincide. In the common-covector case choose a nonzero bottom ground vector in its kernel. Evaluation there of D is surjective onto V/T because the corresponding member of W is invertible before projection. Its kernel has dimension 7-4=3, too small to contain the four-dimensional rank-one space. In the common-output case use a nonzero quotient functional annihilating the common output line. Its evaluation map from D to the four-dimensional bottom dual is surjective, since the four defining functionals lambda R_i on V are independent: any nonzero binary combination of the R_i is invertible and lambda is nonzero. Its kernel again has dimension 3. Contradiction.

## 3. Invariant three-space: an exact small quotient problem

Suppose U preserves a three-space H. Its restriction is a three-dimensional nonsingular pencil on H, containing I, and the induced quotient pencil on Q=V/H has dimension 3 and is nonsingular. (Both claims follow by restriction or descent of each invertible nonzero operator; a nonzero member cannot induce the zero operator.) On H choose a nonidentity operator a. Since a and a+I are invertible, its characteristic polynomial is irreducible cubic. Identify H with F8, using polynomial t^3+t+1, so a is multiplication by a scalar in {2,...,7} in bit encoding. Direct enumeration of all 512 binary 3-by-3 matrices b for each of the six possible a scalars proves: b z outside span(z,az) for all z!=0 implies b is scalar, with exactly four such b per a. The reproduction checks every case, not a classification assumption. Thus U|H is the whole scalar field. Choose the basis I,a,b of U with restrictions 1,2,4. The quotient operator a_Q has no 0 or 1 eigenvalue, so its possible rational canonical forms are companion of one of the three irreducible quartics (19,25,31), companion of (t^2+t+1)^2 (21), or two quadratic blocks (7,7). There are no other cases in dimension 4. The characteristic polynomials of a_H and a_Q are coprime. A shear of the complementary four-space kills the off-diagonal block of a: the Sylvester operator Z -> a_H Z - Z a_Q is injective (an intertwiner has zero image by coprime annihilators), hence bijective on the 12-dimensional space of maps Q->H. We therefore have, for labels r in F8 (bits on 1,2,4),
    
    R_r(h,z)=(r h + epsilon(r) B(z), R_r^Q z),

where epsilon(r) is the binary coefficient of b, and B:Q->F8 is an entirely arbitrary binary-linear map. Here R_r^Q is the corresponding combination of I,a_Q,b_Q. This is every possible nonsplit extension, not a commutativity assumption.

Each of the 15 quotient supports U_Q z, z!=0, is a hyperplane of Q. Every nonzero x in Q belongs to exactly seven of them (unique distinct preimages under the seven nonzero operators). Thus every hyperplane occurs once. To see this without computation, the point-hyperplane incidence matrix M is 15-by-15, MM^t=4I+3J since seven hyperplanes contain a point and three contain a pair. It is nonsingular over Q; the constant vector of multiplicities one gives the unique point counts seven. In particular for distinct nonzero x,y in Q there are exactly three quotient inputs z_i with x,y both in U_Q z_i. They have unique labels r_i,s_i (nonzero), with R_(r_i)^Q z_i=x and R_(s_i)^Q z_i=y.

For an arbitrary h in F8, the seven full supports containing (h,x) are the seven inverse images by the nonzero R_r. Among these, exactly three have quotient containing y. In those three supports the unique vector over y has H-coordinate

    f_i(h)=alpha_i h+beta_i,
    alpha_i=s_i/r_i,
    beta_i=(epsilon(s_i)+alpha_i epsilon(r_i)) B(z_i).

Thus for each h the three values must be all distinct or all equal: exactly two equal would give N((h,x),(f_i(h),y))=2, contrary to Section 1. If exactly two alpha's coincide, this is impossible for every choice of beta. Indeed parallel equal lines agree everywhere and the third fails to agree at some h; parallel distinct lines meet the third at distinct h, creating exactly two equal values. If all three slopes are distinct, each pair of lines meets exactly once, so the three meetings must be simultaneous. Equivalently

    (alpha_1+alpha_2)(beta_1+beta_3)
       +(alpha_1+alpha_3)(beta_1+beta_2)=0.

This is a homogeneous F8-linear equation in the four values B(e_j) at the binary coordinate basis of Q. If all slopes coincide, only the all-distinct/all-equal test on beta is needed.

## 4. Exhaustive quotient certificate

[reducible.cpp](../sims/au_rank7_reducible42.cpp), exact blob af88e28ed21f961b2fa859911cac72f8192ba9d9, is a standalone C++17 certificate. For each of the five a_Q types it enumerates all 16^4 possible ordered columns of b_Q. It retains precisely b_Q(z) outside span(z,a_Q z) for each nonzero z, equivalent to nonsingularity of all seven operators. For each of the 105 unordered distinct pairs x,y it obtains the three labels via exact inverse tables, rejects exactly-two-equal slopes, and inserts the displayed equation in a four-variable F8 Gaussian elimination. The equations for x<y suffice for exclusion; no condition on the omitted reverse orientation is assumed. The code also checks each of the 15 quotient support masks is distinct and verifies there are exactly three labels for each pair. The field table uses XOR and reduction modulo 11. All assertions must stay enabled.

| a_Q type | Nonsingular pencils | Slope-compatible | Rank-four systems | Nonzero B |
|---|---:|---:|---:|---:|
| 19 | 352 | 17 | 17 | 0 |
| 25 | 352 | 17 | 17 | 0 |
| 31 | 352 | 17 | 17 | 0 |
| 21 | 480 | 12 | 12 | 0 |
| 7,7 | 672 | 132 | 132 | 0 |
| Total | 2208 | 195 | 195 | 0 |

For completeness, the program tests every 8^4 possible B against each surviving system and the all-equal slope cases. Every surviving B is zero. Consequently the original U splits and has a common invariant four-space Q, already excluded in Section 2.

    g++ -O3 -std=c++17 au_rank7_reducible42.cpp -o /tmp/au7red
    /tmp/au7red

Local complete output: a=19 pencils=352 slopeOK=17 ranks=4:17 B_solutions=17 nonzero=0; a=25 and 31 identical; a=21 pencils=480 slopeOK=12 ranks=4:12 B_solutions=12 nonzero=0; a=707 pencils=672 slopeOK=132 ranks=4:132 B_solutions=132 nonzero=0; TOTAL pencils=2208 slopeOK=195 nonzero=0. The geometric and finite linear-algebra argument is given above; the census is compiled, not yet kernel-formalized.

## 5. Residual and next steps

Every proper common invariant subspace of a nonsingular pencil of dimension d has dimension >=d and codimension >=d, by injective evaluation of the restricted and quotient pencils at any nonzero vector. Thus U, of dimension three, could only have invariant dimensions 3 or 4, now excluded. W, dimension four, is automatically irreducible on seven-space. The generated unital algebras are each M_(7/e)(F_(2^e)) for e dividing 7 by the finite-dimensional density theorem and Wedderburn's finite division-ring theorem; hence each is either a degree-seven field or all M7(F2). This conclusion applies only to normalized pencils (normalization is part of the proof).

The common-field scalar case is excluded in A87's previous proof. A useful next obligation is one-sided scalar rigidity (a single field pencil might force the other to use the same field); the primitive irreducible case remains. No width-seven complete theorem or original count is asserted.
