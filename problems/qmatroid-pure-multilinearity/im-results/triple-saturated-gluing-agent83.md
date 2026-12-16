# Triple saturated rank-one flags: exact common-pencil gluing (Agent 83)

**Status:** proved necessary and sufficient bottom-pencil normal form and exact finite classification of the defect parameters. Seven explicit irreducible bottom-only witnesses. This is a partial structural advance on #4353, not an AU representation or a resolution of the original problem.

## Hypotheses and pair restriction

Use the notation of [saturated-pair-rankone-agent83.md](saturated-pair-rankone-agent83.md). Work over F2; P has dimension 4, V dimension 8, W:P -> End(V) is linear, all W_p (p != 0) invertible, and one W_p is the identity. For lambda != 0, K_lambda={v:lambda W_p v=0 for all p} has dimension 4. A saturated flag is a full equal-kernel fiber U of dimension 3, with H=U^perp of dimension 5 and common K of dimension 4. Distinct flags have disjoint K's and disjoint U's. Its row code R(h):K -> P* (h in H*) is h W_p k, with nonzero rank profile (1,0,8,22) when it contains a rank-one word.

For two flags i,j put L=H_i intersection H_j, dimension 2. At every p != 0, W_p K_i and W_p K_j are disjoint 4-spaces, and intersect L in distinct lines (dimension >=1 by the hyperplane bound). For matching h_i,h_j whose restrictions to L are equal and nonzero, glue to the unique lambda in V* on H_i+H_j=V. Then ker R_i(h_i) and ker R_j(h_j) are disjoint subspaces of K_lambda, so rank R_i(h_i)+rank R_j(h_j)>=4. Every nonzero h_i vanishing on L has invertible R_i(h_i): extend h_i by zero on H_j, giving lambda in U_j and K_lambda=K_j. In particular two rank-one row words restrict to distinct nonzero forms on L. Their heavy hyperplanes H_i^0=ker h_i and H_j^0 are disjoint. The latter is also W_p K_i whenever p is in the left kernel of the rank-one row; this follows from W_p K_i being a 4-space in H_i annihilated by h_i.

## Three flags in a common six-space

Suppose U_1,U_2,U_3 lie in U_1+U_2, pairwise disjoint, and each row code has a rank-one word. Then H_i have common pairwise intersection L of dimension 2. Choose p0 != 0 in the three left-kernel hyperplanes (their intersection has dimension at least 1). Normalize W_p by left multiplication with W_p0^{-1}; this changes output coordinates and makes W_p0=I. Now H_i^0=K_i. Each K_i meets L in a distinct line. Write V=K_1 direct sum K_2, and K_3 as the graph of an invertible map K_1 -> K_2. Identify K_2 with K_1 via this map. The two lines K_1 intersection L and K_2 intersection L correspond under the identification, since their span is L and K_3 intersects L in its third line. Thus, writing both copies as K=F2^4 and the line as <ell>, K_3 is diagonal, H_1=K direct sum <ell>, H_2=<ell> direct sum K, and H_3=diag K+L.

The bottom operators have the exact form

    W_p = [ A_p,             ell b(p)g
            ell a(p)f,       A_p+ell(a(p)f+b(p)g+e(p)h) ].

Here a,b,e are nonzero forms on P, f,g,h nonzero forms on K, and A_p is linear in p. Indeed the three rank-one rows give the three indicated rank-one bilinear defects (on K_1,K_2,K_3 respectively), and the quotient rows of the two diagonal blocks agree since W_p K_3 subset H_3. Choose ell as first coordinate. Write the first row of A_p as p^t S, with S a 4x4 binary matrix, and the other rows as p^t R_j (j=1,2,3). These three matrices span a nonsingular pencil B, because they are the row words on H_1 annihilating L, shown invertible above.

For each p != 0 the three rows p^t R_j are independent (a nonzero combination of R_j is invertible). Their common kernel is a unique line <k_p>. The analogous column argument shows p -> k_p is a permutation of the 15 nonzero vectors. Any vector killed by W_p is in span((k_p,0),(0,k_p)), on which the induced map to L is the two-by-two matrix

    [ z, beta; alpha, z+alpha+beta+gamma ],

where alpha=a(p)f(k_p), beta=b(p)g(k_p), gamma=e(p)h(k_p), z=p^t S k_p. Its determinant is z(1+alpha+beta+gamma)+alpha beta. The exact invertibility conditions are: singleton patterns 100,010,001 forbidden; z=0 on 110; z=1 on 000,101,011; z free on 111. These are simultaneous linear constraints on the same 16 bits of S.

Conversely, take a nonsingular B, nonzero forms and S meeting these constraints, and construct the displayed operators. The quotient rows and two-by-two determinant prove invertibility for every p != 0. Normalize at a common nonzero p0 in ker a intersection ker b intersection ker e. Before normalization each K_i has image span exactly H_i: it contains the heavy hyperplane W_p0 K_i, and its nonzero defect supplies the missing direction. Hence all three are full dimension-three equal-kernel fibers, and the indicated row word is rank one. This proves necessity and sufficiency at the bottom-pencil level. Irreducibility is an additional condition, verified below for explicit examples.

## Exact finite reduction and classification

Use column-packed binary 4x4 matrices; I=33825. The seven left-right classes of nonsingular 3-pencils have bases (I,D,F) below (the seven-class result is not claimed new). Independent exhaustive normalization: any pencil may contain I after right multiplication; select A with A and A+I nonsingular; rational canonical types are the three irreducible quartics, cyclic square of the irreducible quadratic, and two quadratic blocks (representatives 14402,38978,63554,22594,51250). Test every third matrix against all four coset words. The normalized union has 552 elements up to the canonicalization used in the checker. For a pencil containing I, equivalence to another normalized pencil is exactly conjugation after right multiplication by m^{-1} for one of its seven nonzero m. The checker exhausts these transformations for seven representatives; their disjoint orbit sizes in the union are 87,93,144,3,108,27,90, summing to 552.

For each B compute the linear image E={ (p^t S k_p)_{p != 0}: S arbitrary }, from the sixteen coordinate matrices. Evaluate all 225 nonzero rank-one matrices a f^t, recording multiplicities of their fifteen-bit masks. For masks A,B',C of alpha,beta,gamma, the no-singleton constraint is A xor B' subset C subset A union B'. Free mask F'=A intersection B' intersection C; known mask J=all15 xor F'; required known bits are J xor (A intersection B' minus C). Feasible iff this vector belongs to the projection of E onto J. Enumerating all ordered masks and all actual factor choices is exhaustive, without sampling.

| Type | (D,F) | dim E | distinct defect masks | local triples | feasible mask triples | feasible ordered factor triples |
|---|---|---:|---:|---:|---:|---:|
|0|(4698,9135)|11|189|8253|693|1809|
|1|(4698,9149)|13|225|7485|2877|2877|
|2|(4698,9644)|12|213|8301|1545|2253|
|3|(4698,10141)|10|141|7197|364|2107|
|4|(4698,10158)|12|210|7692|1932|2829|
|5|(4699,9189)|13|225|7245|2205|2205|
|6|(4699,9686)|13|225|8520|1764|1764|

Here local means satisfying no-singleton only. Factor triples are ordered, with repetitions allowed. A rank signature is (dim span(a,b,e),dim span(f,g,h)). The exact nonzero counts, by signature, are:

- 0: (1,1)225; (1,2)432; (2,1)432; (2,2)720.
- 1: (1,1)225; (1,2)1152; (2,1)1152; (2,2)324; (3,3)24.
- 2: (1,1)225; (1,2)630; (2,1)630; (2,2)552; (2,3)96; (3,2)96; (3,3)24.
- 3: (1,1)49; (1,2)294; (2,1)294; (2,2)126; (2,3)672; (3,2)672.
- 4: (1,1)225; (1,2)828; (2,1)828; (2,2)372; (2,3)288; (3,2)288.
- 5: (1,1)225; (1,2)810; (2,1)810; (2,2)180; (3,3)180.
- 6: (1,1)168; (1,2)735; (2,1)735; (2,3)42; (3,2)42; (3,3)42.

Thus independent triples on both sides are impossible for types 0,3,4; rank signatures (1,3),(3,1) are impossible throughout. These restrictions use common actual operators, not independent quotient witness selection.

## Explicit irreducible bottom-only witnesses

The following data (a,f,b,g,e,h,S,p0) construct seven examples; each has exactly three saturated flags, all with rank profile (1,0,8,22). The witness checker explicitly tests all 15 invertible operators, computes the normalized invariant span generated by every one of the 255 nonzero vectors (dimension 8 each time), and computes all 255 equal-kernel fibers. Fiber counts by dimensions 1,2,3,4 are also given.

|Type|parameters|fiber counts|
|---|---|---|
|0|(6,14,6,14,6,14,2392,1)|(228,2,3,0)|
|1|(10,10,5,5,3,3,19300,15)|(222,4,3,0)|
|2|(7,12,13,9,2,6,2660,5)|(234,0,3,0)|
|3|(3,4,7,15,4,12,18741,3)|(234,0,3,0)|
|4|(11,3,7,12,4,15,19010,3)|(219,5,3,0)|
|5|(14,8,6,13,7,15,2808,6)|(192,14,3,0)|
|6|(10,6,2,10,12,5,20418,1)|(234,0,3,0)|

This disproves any proposed obstruction based solely on irreducibility of W and this triple configuration. It does NOT supply a compatible top T or full primal C. The next obligation is to constrain a common top-dual lift on the three eight-dimensional bottom dual spaces; they have linked diagonal geometry, not independent lift parameters.

Reproduction: [pencil classes](../sims/pencil_types83.cpp), [exact defect census and witnesses](../sims/triple_glue83.py). Independent review and priority check pending. No new original problem count.
