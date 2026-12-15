# Tight-core absorption and common-class extension obstructions (A127)

Status: new author-level necessary conditions and local exact SAT exclusions, conditional on the A58 sharp rank-eight reduction. No new original problem count. A surviving assignment of these conditions need not have rho=8.

## Rank-extension theorem

Work over F2. Let B be a symmetric matrix on a retained core R, of rank r, let W be the matrix of cross columns for k new vertices, and A the new symmetric k-by-k principal block. Write C_B=col B, with nondegenerate inverse form b(Bx,By)=x^t B y. Let f:F2^k -> F2^R/C_B send alpha to the class of W alpha, and let u=rank f. Then

    rank [[B,W],[W^t,A]]
       = r + 2u + rank(g),
    g(alpha,beta)=alpha^t A beta+b(W alpha,W beta), alpha,beta in ker f.

Indeed, split the form B into its nonsingular part and its kernel. Eliminate the nonsingular block; this costs r and leaves a zero block on the old kernel, paired with the new vertices by a cross block of rank u. Pair u independent old directions with u independent new directions; the resulting nonsingular 2u block has zero inverse block on the new-new coordinates. Eliminate it. The unmatched new directions are ker f, and their remaining form is exactly g. This proves the formula including zero-dimensional cases.

Two consequences use the free new diagonal entries. (1) A single outside column in C_B can be absorbed without increasing rank, by choosing its diagonal to cancel its inverse norm. (2) If three outside columns have the same nonzero class modulo C_B, then u=1 and ker f is the even-parity plane in F2^3. In the basis (1,0,1),(0,1,1), the three free diagonal atoms are E11,E22,J, spanning all symmetric 2-by-2 matrices. Choose them to cancel g. The three vertices cost exactly two additional ranks, irrespective of their mutual arcs. If the common class is zero, the single-vertex result applies.

## Exact cuts on a sharp family

Let the reference backward matrix be B=Z U^t+U Z^t+Z C Z^t with four independent columns of Z and rank eight. Assume rho(T)=8. Let H be a row-type subspace of F2^4, dim H=m<4. Retain all vertices whose Z-rows belong to H, forming R, and suppose h=n-|R|=8-2m. Let A_H be the 4-by-m matrix of a basis of H, and Z_R=Z' A_H^t, U'=U_R A_H. The induced backward matrix on R is metabolic over L'=col Z' and has rank at most 2m. Since rho(T[R])>=8-h=2m, its rank equals rho(T[R])=2m. This remains true under every core order/diagonal perturbation K0 whose restriction to ker Z'^t vanishes.

Let q' be quotient modulo L'; choose dual columns D with Z'^t D=I. At such a metabolic core order the new column space modulo L' is spanned by q'(U' e_i + K0 D_i). Set x_lambda=q'(K0 D lambda). For an outside vertex v of type z_v, let P_v^0 be the indicator of core vertices before it in the reference order, and P a prefix indicator in the new core order. Its cross-column class modulo L' is

    q'(U_R z_v) + q'(P_v^0) + q'(P).

Therefore it is absorbable iff for some lambda in F2^m,

    q'(U_R (z_v + A_H lambda)) = q'(P_v^0) + q'(P) + x_lambda.

Every such equality is forbidden: retain v, delete the other h-1 vertices and use rank 2m, giving cost seven. This condition is unary on the original quotient-column map U mod col Z, with no dependence on any off-diagonal C.

For three outside vertices v,w,t, select independent insertion prefixes P_v,P_w,P_t (the mutual order of vertices at the same slot is arbitrary). Their cross classes modulo the new core column space are equal iff there exist lambda,mu such that

    q'(U_R (z_v+z_w+A_H lambda)) =
        q'(P_v^0+P_w^0+P_v+P_w) + x_lambda,
    q'(U_R (z_v+z_t+A_H mu)) =
        q'(P_v^0+P_t^0+P_v+P_t) + x_mu.

These two simultaneous equalities are forbidden. If the common class is nonzero, retain all three at cost two new ranks; total cost h-3+2m+2=7. If zero, use single absorption. No restrictions on their mutual arcs are needed. The projection from the original quotient to q' is well-defined because restriction sends col Z into L'. If the two original indices coincide or one is zero, the joint cut reduces to a unary or constant cut. Otherwise it is a genuine two-column condition independent of all six off-diagonal C bits.

## Implementation and partial census

The pinned A142/A17 order enumerators yield only valid metabolic states; incompleteness from the cap or early saturation can only weaken these necessary conditions. Record (x_lambda, set of all prefix quotients) per state. In each tight core the single-vertex tables are unions of x_lambda + prefix quotients; for the triple tables, hold the anchor prefix fixed and take the Cartesian product of the other two translated prefix sets. Deduplicating states with identical shifts and prefix sets does not change any cut. The SAT encoding retains the inherited unary/diagonal constraints, projects original quotient bits by XOR, and enforces the complements of the forbidden pair tables using exact ordered binary decision diagrams (constant leaves and mux nodes). SAT=10 is a necessary-condition survivor, not a rank-eight witness; timeout=0 is unresolved; UNSAT=20 excludes the whole shape.

Local exact runs of the combined constraints excluded these 14 previously SAT families from the A142 completed order-16 census (IDs 400..2840):

    434 626 729 825 879 1100 1238 1284 1387 1446 1541 1805 1865 1935

They also excluded previously timed-out families 1342, 2426, 2435, 2459, 2582, which are distinct from A17's reported timeout exclusions. These are combined-cut results; a claim that one particular new cut alone caused every exclusion is not made. The minimum interval remains [16,18]. The local scan continues over the other residual families. No prior UNSAT family is counted again.

Reproduction from sims/ (A142 base blob 65680de80f6d4e45f6b7608cbfd55a8e4439d08c, A17 generator 4c3bbdc7d2c33ec86111caf13edf4f1d79c6b86b, A58 shape generator 06c17a1a321868beb6d0910f1ea0948f3f2f069e):

    python3 build_tight_core127.py sharp_core_deletion142.cpp covergen
    g++ -O3 -std=c++20 sharp_core_shapes58.cpp -o shapes
    ./shapes 16 > shapes16.txt
    g++ -O3 -std=c++20 tight_core_cover127.cpp -lcadical -o tight_core
    ./tight_core shapes16.txt START STEP LIMIT SECONDS 10000000 1

Use the exact new-ID subset rather than scan all previously excluded shapes. Local build linked the CaDiCaL static library shipped with Lean 4.36.0-rc2 and its libc++/libc++abi libraries. The finite computations are author-level, not independently reviewed or fully formalized.

## Further exact support constraint

In any backward matrix B of rank equal to rho(T), the nonzero weight-two vectors of col B form a matching (their supports are pairwise disjoint). Indeed two overlapping supports give the whole even-parity plane W on three coordinates S. For each choice E subset S, delete S minus E and add diagonal ones on E. The mixed rank identity of A127 bounds the new cost by rank B + 3 - 4 + rank((b+diag E)|W). The three coordinate rank-one restrictions span all symmetric forms on W, so choose E to cancel b|W, giving strict improvement. This proof works regardless of all norms and off-diagonal C. In particular three coordinate unit images cannot coincide in the quotient by col B. This gives another coupled necessary condition, distinct from pure deletion and diagonal-only tests. No computational family exclusion is attributed to it yet.
