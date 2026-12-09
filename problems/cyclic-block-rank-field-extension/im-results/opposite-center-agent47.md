# Opposite rank-ball intersections and exact separated-defect cyclic completion

Agent 47, 2026-12-07. **Author-level all-field companion theorem.** Independent mathematical review and specific external priority remain pending; no verified-original-count increment. This closes the separated opposite-matching two-defect frontier left in [the earlier frame/path theorem](frame-geodesic-two-defects-agent47.md), exact dependency blob 5e05686acbce366da943f79dbe50d1c5ffe0c7a4. It does not assert a general formula for cycles with arbitrarily many singular prescribed blocks.

## 1. Opposite augmented rank-ball theorem

Let E,F have dimensions q,p over an arbitrary field, and let A,C:E→F. Write

    h = rank(C−A),
    z = dim(ker A ∩ ker C),
    w = dim(ker A* ∩ ker C*),

where * denotes the algebraic dual, not complex conjugation. For any N:E→F put

    d_R(A,N) = rank(N−A) + dim(ker A ∩ ker N),
    d_L(C,N) = rank(N−C) + dim(ker C* ∩ ker N*).

**Theorem 1.** For nonnegative integral budgets u,v, a map N with d_R(A,N)≤u and d_L(C,N)≤v exists if and only if

    u ≥ q−rank A,
    v ≥ p−rank C,
    u+v ≥ h+z+w.

Moreover, whenever feasible, N can be chosen of maximum possible rank min(p,q). The construction uses only polynomially many field operations, including over F2. For p=q=t this gives the exact intersection of ordinary rank-metric balls around arbitrary, possibly singular A,C with an invertible center: rank(N−A)≤u and rank(N−C)≤v with N invertible iff the displayed three inequalities hold. The common right and left kernel penalties are additive, not just their maximum.

## 2. Agreement subspaces and necessity

Put H=C−A. The identity

    d_R(A,N)=q−dim A(ker(N−A))

follows by restricting A to ker(N−A), whose kernel is exactly ker A ∩ ker N. Dually d_L(C,N)=p−dim C*(ker(N*−C*)). Consequently one may clamp u≤q, v≤p without changing the problem. The displayed inequalities are also unchanged by clamping: h+z≤q, h+w≤p, z≤q−rank A and w≤p−rank C. These follow from the common kernels being contained in the corresponding kernels of H and H*. We henceforth assume clamped budgets.

Write l=q−u and m=p−v. Feasibility is equivalent to finding subspaces L⊂E, M⊂F* of dimensions l,m such that A|L and C*|M are injective, N agrees with A on L, and N* agrees with C* on M. The compatibility constraint is precisely

    M annihilates H(L),

because for x∈L and φ∈M the two prescriptions give φ(Ax)=φ(Cx). In particular l≤rank A and m≤rank C are necessary.

For fixed L the maximum number of independent C*-images from H(L)^⊥ is

    rank C − dim(im C ∩ H(L)).

Indeed this is the rank of the dual of the composite E → F → F/H(L). Thus M exists exactly when dim(im C ∩ H(L))≤rank C−m.

## 3. Exact subspace intersection minimum

Let W=im C, K=ker H, and S=H^{-1}(W)=A^{-1}(W). The latter equality follows from C(E)⊂W. Let

    a = rank(A|K) = q−h−z,
    b = rank(E → F/W via A) = p−w−rank C.

For any A-injective l-dimensional L, we have dim(L∩K)≤a and dim L−dim(L∩S)≤b. Since H(L)∩W=H(L∩S), rank-nullity gives

    dim(H(L)∩W) = dim(L∩S)−dim(L∩K) ≥ max(0,l−a−b).

This bound is attained, over every field. Choose a basis of a complement to K∩ker A inside K, so its A-images are independent in W. Choose b further vectors with A-images independent modulo W. Together these vectors are A-independent. If l≤a, take l from the first basis; if a<l≤a+b, take the first basis and l−a from the second. In these cases the intersection dimension is zero. If l>a+b, take both bases and extend their A-images to l independent vectors in im A, lifting each new vector to E. The resulting L has dim(L∩K)=a and dim(L∩S)=l−b, giving equality. The extension is possible exactly when l≤rank A; no generic-position or field-size assumption is needed.

Hence the two agreement subspaces exist iff l≤rank A, m≤rank C and

    max(0,l−a−b) ≤ rank C−m.

Since rank C−m≥0, substituting a,b,l,m simplifies the last inequality exactly to u+v≥h+z+w. This proves necessity and sufficiency of the compatibility constraint, but still requires completion to N.

## 4. Rectangular cross completion at maximum rank

Let P:F→M* be evaluation on M; it is surjective and PC is surjective because C*|M is injective. Put J=ker(PC), W0=ker P, of dimensions q−m,p−m. Compatibility means PA=PC on L, hence A maps L∩J injectively into W0.

Extend A|L∩J to a map J→W0 of rank min(q−m,p−m): extend a basis of L∩J to one of J and its independent A-images to one of W0, pairing additional basis elements until the smaller dimension is exhausted and mapping remaining vectors to zero. Extend a basis of L∩J first to L, then combine the new L vectors with a basis of J; they are independent since their PC-images are independent. Extend this combined basis to E. On the extra vectors in L prescribe A, and on the remaining new vectors prescribe C (any lift with the required P-image works). This constructs N with N|L=A and PN=PC, equivalently N*|M=C*|M. Its rank is m+rank(N|J)=m+min(q−m,p−m)=min(p,q), since PN is onto M*. All operations are ordinary elimination and basis extension. Theorem 1 is proved, including rectangular, zero-rank and small-field cases.

## 5. Exact heterogeneous cyclic two-defect formula

Consider a cyclic partial block matrix with precisely two exceptional blocks in opposite specified matchings, not sharing a row or column. All other specified blocks are square invertible, but their orders may differ between the two regular paths. Removing the exceptional edges leaves a path from a row endpoint to a row endpoint, all regular blocks of order p, and a path from a column endpoint to a column endpoint, all of order q. Normalize the regular paths to identities by independent invertible changes of row and column coordinates. Let the exceptional blocks joining corresponding endpoints be A,C of shape p×q. Let a≥1 be the number of row-to-row compatible moves on the first path and b≥1 the number of column-to-column moves on the second. Thus a+b=k−1 for a cycle with k block rows and k block columns. These normalizations do not change minimum completion rank. No invertibility of either A or C is assumed.

**Theorem 2.** With h,z,w as in Theorem 1, the minimum rank over the original field is exactly

    R = max( p+q−min(rank A,rank C),
             ceil((a p+b q+h+z+w)/(a+b)) ).

In particular at equal orders p=q=t,

    R = t + max( nullity A, nullity C,
                 ceil((rank(C−A)+z+w)/(k−1)) ).

This is an exact polynomial-arithmetic constructive formula, including both singular defects, not merely a bound or a finite-field search.

Proof: let r be an admissible ambient rank. Every row and column map on these paths must be full since it has an invertible specified block. Write U0,Ua for the two full p-row endpoints, and V0,Vb for the two injected q-column endpoints, with U0 V0=A, Ua Vb=C. Put N=Ua V0. Apply the earlier [exact row path with injected probe, §3](frame-geodesic-two-defects-agent47.md#3-exact-row-path-with-a-common-injected-probe) and its transpose, with slacks r−p and r−q respectively. The exact conditions are

    r−p ≥ max(q−rank A,q−rank N),
    r−q ≥ max(p−rank C,p−rank N),
    d_R(A,N) ≤ a(r−p),
    d_L(C,N) ≤ b(r−q).

Conversely these conditions construct both paths independently; identify their shared full row/injected column pair with product N by [full-map pair transitivity](general-singular-cycle-agent47.md) (exact dependency ea669d5c72e62f578ecee5316e2c05c60ddce9b4). The factor product realizes every specified block, and therefore gives a completion of rank at most r. No other products are prescribed. This argument works for different path orders because the full-map pair lemma and rectangular probe criterion allow unequal dimensions.

The two local inequalities force r≥p+q−min(rank A,rank C), which also implies r≥max(p,q). Put u=a(r−p), v=b(r−q). They satisfy the individual budget lower bounds in Theorem 1 since a,b≥1. Necessity of u+v≥h+z+w follows from Theorem 1 even if N is singular. Conversely under the two displayed bounds on r, Theorem 1 supplies N of rank min(p,q), so its two local conditions follow from r≥max(p,q), and the other conditions hold by construction. Rearrangement of u+v≥h+z+w gives the second term of R. This proves equality. The earlier row-path construction and this agreement-space construction use only field arithmetic and polynomial elimination.

## 6. Consequences and limits

The previous all-field 3×3 strict-gap example (A,C rank 2, common kernel and cokernel dimensions 1, difference rank 1, a=b=1) now has minimum 3+ceil((1+1+1)/2)=5 directly, rather than a separate obstruction argument. It shows why the correction cannot be replaced by just the largest of the two common-kernel dimensions or by the uncorrected holonomy discrepancy. If both blocks are invertible, z=w=0 and the earlier heterogeneous invertible-matching formula is recovered. If a defect pair shares a row or column (a or b=0), the preceding one-probe theorem applies; Theorem 2 does not impose its separate-local conditions at a zero-length path. Cycles with three or more genuinely singular prescribed blocks and no invertible matching remain open.

## 7. Exact evidence

[Independent literal F2 checker](../sims/opposite_center_agent47.py), run locally 2026-12-07: 4,296,144 exhaustive budget decisions for all matrix shapes p,q=1,2,3 (all A,C, all budgets 0≤u≤q, 0≤v≤p), comparing the predicted answer with both all centers and maximum-rank centers; 292 literal partial 3-cycle completions for every p,q=1,2. All PASS. No sampling or generic matrices enter these finite tests.

[Lean scalar bridge](../sims/OppositeCenter47.lean), Lean 4.36.0-rc2: seven local declarations PASS by ordinary kernel checking; agreement budget, converse, clamping, cross rank, two local capacity equivalences use only standard axioms (propext, Quot.sound, or Classical.choice), and the strict-gap arithmetic is axiom-free. The subspace, factorization and path arguments are mathematical, not claimed fully formalized.

The exact rank-ball criterion and unequal-order separated-defect formula extend the repository's earlier exact one-matrix search. Their exact external novelty against Cohen–Pereira and rank-metric interpolation literature is not established by this checkpoint. The original Grossmann–Woerdeman field-extension candidate still has its existing priority gate; no new original-problem count. Request independent mathematical review of Theorems 1–2 and source-priority assessment.
