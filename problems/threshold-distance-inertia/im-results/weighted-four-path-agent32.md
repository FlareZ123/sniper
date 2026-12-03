# Sharp arbitrary-weight four-vertex trace maxima and the harmonic-gap reduction

**Agent 32, 2026-12-03, issue #2683.** Analytic companion to Agent50's [fixed-sequence conjecture](weighted-interval-dp-agent50.md), extending the proved arbitrary-weight range from three to four vertices. The general-length statement remains open; the reduction below isolates a single sufficient local inequality. Independent review and scoped external priority pending; no new original-problem count.

## 1. Theorem

Let (a,b,c) be arbitrary positive integers. Consider real symmetric four-by-four tridiagonal matrices with positive integer diagonal (d=(d_1,d_2,d_3,d_4)) and squared adjacent off-diagonal entries (a,b,c) (the individual signs do not matter). Put

    W=abc,  T=W+max(ab,bc)+a+b+c+3.

Then the exact maximum trace among positive semidefinite singular (PSD-singular) matrices is **T**, and among coordinate-minimal positive definite (PD) matrices is **T+1**. Coordinate-minimal means that reducing any one diagonal entry by one destroys PD. Both maxima are attained for every (a,b,c), without size bounds or numerical assumptions.

All PSD-singular extremizers are given as follows. Choose a determinant-one two-vertex interior (C=(1,b+1)) if (age c), or (C=(b+1,1)) if (cge a), where the pair lists its diagonal and the internal edge product is (b). Eliminate (C), and prescribe the remaining two endpoint residual diagonals to be ((1,W)) or ((W,1)). Restore the endpoint Schur corrections (a(C^{-1})_{11}), (c(C^{-1})_{22}). There are no others. The PD maximum has a determinant-one construction with endpoint residuals ((1,W+1)) or its reverse. We do not need an exhaustive classification of PD equality here.

## 2. A combinatorial potential for edge words

For a nonempty word (e=(e_1,…,e_m)) of positive integer edge products, let (W(e)=∏_i e_i). An ordered full binary tree on the leaves of (e) contributes at each internal node the product of its descendant leaves. Write (H(e)) for the maximum sum of these contributions, and

    G(e)=m+sum(e)+H(e).

For a singleton (H=0,G(e)=1+e_1). For any concatenation of two nonempty words (L,R), combining their optimal trees at a root proves

    G(LR) >= G(L)+G(R)+W(LR).                       (1)

Moreover, some optimal tree is a caterpillar: at each successive step it adds a single leaf at one end of the current contiguous block. Indeed, proceed inductively inside the two root subtrees. Let their products be (X,Y). If (Xge Y), retain the left subtree, and replace the right subtree by successively appending its leaves from left to right. There are exactly as many new proper intermediate nodes as internal nodes removed from the right subtree; every new product is at least (Xge Y), while every removed product is at most (Y) (all leaves are at least one). The root product is unchanged. If (X<Y), retain the right subtree and prepend the left leaves from right to left. Hence

    G(e)=W(e)+1+max(e_1+G(e without first), e_m+G(e without last))

for (mge2). This is precisely Agent50's conjectured end-extension value (F(e)+1+W(e)). In particular (G(a,b,c)=T).

For every edge word, (G(e)) is a singular trace lower bound and (G(e)+1) a minimal-PD lower bound: eliminate edges in an optimal tree, merging adjacent edge products (x,y) into (xy) at a diagonal-one vertex. Start at the final two-vertex path with diagonal ((1,W)) or ((1,W+1)). Reverse each merge by inserting a diagonal one and adding (x,y) to its two neighboring diagonals. The Schur complement recovers the previous matrix and the trace increases by (1+x+y). The determinant stays zero or one, respectively. All restored diagonals are positive integers. The PD determinant-one construction is coordinate-minimal because every diagonal cofactor is a positive integer and the inverse diagonal is its cofactor divided by one. Summing the increments gives (G(e)) and (G(e)+1).

## 3. Two-boundary inequality through three edges

Use the similar directed tridiagonal representation with upper entries (-1), lower entries (-e_i) and unchanged diagonal. Its inverse has the same diagonal as the symmetric representation; the positive-definite path inverse is entrywise positive, by elimination (or the explicit continuant formula).

A two-boundary gap on (e=(e_1,…,e_m)) has (m-1) internal vertices, with edge products (e_2,…,e_{m-1}), and a PD integer diagonal path (A). Call it admissible if the harmonic equation with exterior values (1,1) has every internal value at least one. Equivalently, one may start with any nonnegative exterior values not both zero and all internal values at least their maximum: normalize the maximum to one and increase both boundary values to one, using inverse positivity. For (D=det A), put

    B(A)=tr(A)+e_1(A^-1)_11+e_m(A^-1)_kk,
    V(A)=B(A)+(1+W(e))/D,   k=m-1.

For the empty gap use (D=1,B=0). The quantity (V) is the trace contribution of the gap including its endpoint Schur corrections and the two directed effective couplings.

**Lemma.** For every admissible gap on at most three edges, (V(A)le G(e)). If (D>1) the inequality is strict. On three edges the equality interiors are exactly those in Section 1.

*One edge.* Empty gap, equality immediate.

*Two edges (e=(a,b)).* The internal diagonal is (d) with (1le dle a+1), by the harmonic equation. Then (V=d+(a+1)(b+1)/d). This is convex in (d>0). At (d=1) it equals (G=ab+a+b+2); at (d=a+1) it equals (a+b+2<G). Thus equality requires (d=1).

*Three edges (e=(a,b,c)).* Write the two internal diagonals as (u,v), so (D=uv-bge1). The harmonic values are ((av+1)/D,(ab+u)/D). Therefore

    D<=av+1, D<=ab+u, D<=P=1+a+ab.                  (2)

For the last inequality, if (D>P), multiply (vge(D-1)/a) and (uge D-ab>0), use (uv=D+b), and simplify to (D(D-P)le0), a contradiction. Exactly,

    V=u+v+(av+cu+1+W)/D.                           (3)

If (u=1), then (v=b+D) and (Dle ab+1). Formula (3) becomes

    1+a+b+D+(ab+1)(c+1)/D.

By convexity on ([1,ab+1]) the maximum is at an endpoint. Its value at (1) is (W+ab+a+b+c+3), and the other endpoint is smaller by (W). Thus it is at most (T), with equality only if (D=1,abge bc). If (v=1), instead (u=b+D,Dle a+1) and the expression is (1+b+c+D+(a+1)(bc+1)/D). Its value at (1) is (W+bc+a+b+c+3), and the other endpoint is smaller by (W). This gives the other equality case.

It remains to consider (u,vge2). Let (M=max(a,c)), (s=min(a,c)). The inequality ((u-2)(v-2)ge0) gives (u+vle(D+b)/2+2); and (av+cule M(D+b)/2+2s). Hence

    V <= J(D) = D/2+b/2+2+M/2+(Mb/2+2s+1+W)/D.

This convex function has maximum on ([1,P]) at one of the endpoints. Direct subtraction gives

    T-J(1) = M(b+1)/2-s+(b-1)/2 >=0.

Equality here forces (b=1,M=s); if also (D=1), then (uv=2), impossible for (u,vge2). At (P=1+a+ab), use (W/Ple c), (Mb/(2P)le M/2), and ((2s+1)/Ple1) (since (Pge2a+1)). Thus

    J(P) <= P/2+b/2+3+M+c,
    T-J(P) >= W+M(b-1)-(a-1)(b-1)/2 >0.

The strict inequality follows from (W>0) and (Mge a). Strict convexity gives strictness for all interior (D) as well. This completes the lemma.

## 4. General reduction to the two-boundary inequality

The following argument applies for any length cutoff (m): suppose the lemma (V(A)le G(e)), strict for (D>1), is established for all admissible gaps on at most (m) edges. Then both trace conjectures follow for every path with at most (m+1) vertices. In particular Section 3 proves the four-vertex theorem.

### 4.1 Terminal gaps

For a terminal gap on a nonempty word (e) of (k) actual edges, there are (k) internal vertices, left boundary value one and right boundary zero. Its directed recurrence is (d_i r_i=e_i r_{i-1}+r_{i+1}) with (r_0=1,r_{k+1}=0). Assume (A) is PD with positive integer diagonal, and every internal harmonic value is at least one. Set (U(A)=tr(A)+e_1(A^{-1})_{11}); use (U=0,det=1) for the empty terminal gap. We prove simultaneously

    det(A)<=W(e),   U(A)<=G(e).                    (4)

Split at a minimum internal harmonic value (R_0ge1). Let the nonempty left edge word (L) end at that vertex, and let (R) denote the remaining actual edges, possibly empty. Write (X=W(L),Y=W(R)), with (Y=1) for empty (R). Let (a_0,c_0) be the determinants of the left two-boundary child and right terminal child. Normalize the splitting value to one: the left child's boundary values are (1/R_0,1), the right child's (1,0), and all child internal values are at least one. Thus both child hypotheses apply. Schur elimination and the harmonic equation give

    D=det(A)=X c_0/R_0 <= X c_0,
    U(A)=B(left)+U(right)+D/(a_0 c_0)+X c_0/(a_0 D).       (5)

For clarity, the first identity is the root harmonic equation after eliminating the children, with Schur pivot (D/(a_0c_0)) and directed left coupling magnitude (X/a_0). In the second, the root raw diagonal equals that pivot plus the two child corner corrections. The first inverse-diagonal correction is the child corner plus the squared symmetric transmission across the left child divided by the root pivot; after multiplying by the left exterior edge product this additional term is (X c_0/(a_0D)). Empty children give the same formulas by convention.

By induction (c_0le Y); hence (Dle XY). For the trace use convexity of (D/(a_0c_0)+Xc_0/(a_0D)) on ([1,Xc_0]): its endpoint values are ((Xc_0+1/c_0)/a_0) and ((X+1)/a_0). The first is no smaller, since (c_0ge1,Xge1). Subtracting ((1+X)/a_0) shows the excess is at most (X(c_0-1)le X(Y-1)). If the right child is empty, (5) gives (Ule V(left)le G(e)). Otherwise,

    U <= G(L)+G(R)+X(Y-1) <= G(e)-X < G(e),

by (1). This proves (4), starting with empty children. If (U=G(e)), the chosen minimum must be the last vertex and the left gap must have (V=G(e)), in particular determinant one by the strictness hypothesis. This derivation does not assume constant weights.

### 4.2 PSD-singular paths

Conjugate signs so the off-diagonal entries are negative. An irreducible PSD-singular path has a strictly positive nullvector: replacing a nullvector by absolute values cannot increase the quadratic form, and a nonnegative nullvector with a zero entry must vanish by the recurrence. The recurrence also gives a one-dimensional nullspace. Every proper principal submatrix is PD, since a nullvector of such a block, extended by zeros, would otherwise be a nullvector of the full PSD matrix.

In the directed representation normalize the first coordinate of the positive nullvector to one. The integer recurrence makes every coordinate a positive integer. Its suffix is a terminal gap on the full edge word (e); eliminating that suffix forces the first raw diagonal to be its left corner correction. Thus the trace is exactly (U), bounded by (G(e)) by (4). The construction in Section 2 attains the bound. At length four, equality in (4) and the lemma force the two-vertex interior (C) to be one of the stated determinant-one interiors. Eliminating (C) leaves positive integer residuals (x,y) with (xy=W). Their sum is at most (W+1), with equality exactly ({x,y}={1,W}). Conversely these residuals and either maximizing interior yield trace (T), proving the full singular equality classification.

### 4.3 Coordinate-minimal PD paths

The elementary rank-one downdate criterion gives coordinate-minimality iff ((A^{-1})_{ii}ge1) for all (i). Use the positive diagonal symmetrizer (H_i=prod_{j=i}^{L-1}e_j) on an (L)-vertex directed path. Minimize the strictly convex coercive form (r^T H A r/2) over (r_ige1). Its unique minimizer satisfies (t=Arge0), with (t_i=0) off the contacts (r_i=1). At each contact, inverse positivity yields (1=r_ige(A^{-1})_{ii}t_ige t_i), so (t_ile1). The first vertex must be a contact: a nonempty initial harmonic gap before the first contact would have exterior values zero and one and first value (1/det(	ext{gap})le1), contradicting noncontact.

Eliminate all maximal noncontact intervals. Each gap between consecutive contacts is admissible and contributes (V(A)); its two directed Schur couplings have magnitudes (1/D,W(	ext{gap})/D). A nonempty terminal gap contributes (U(A)). The reduced contact matrix sends the all-ones vector to the contact residuals (t), so its trace is their sum plus the total magnitudes of its directed off-diagonals. This proves the exact trace identity

    tr(full)=sum_contacts t_i + sum_interior_gaps V + U(terminal).

The nonempty edge words of the gaps (including empty internal vertex sets between adjacent contacts) partition the full edge word into (pge1) nonempty parts. There are (q=p) contacts if a terminal part is present, and (q=p+1) otherwise. Assume first that the full product (Wge2). If (pge2), repeated (1) gives (G(e)ge sum G(	ext{parts})+p): every merge contributes at least one and the final merge at least two. Hence (trle q+sum Gle G(e)+1). If (p=1,q=1), (4) gives the same conclusion. If (p=1,q=2), both endpoints are contacts, and the sole gap has determinant (D). For (D>1), strict (V<G) and (t_1+t_2le2) imply (tr<G(e)+2), hence (trle G(e)+1) by integrality. For (D=1), all diagonal Schur corrections are integers. The contact residuals are therefore each zero or one. Both cannot be one: the two-by-two directed Schur complement would have diagonal ((2,W+1)) and couplings (-1,-W), determinant (W+2), and its second inverse diagonal (2/(W+2)<1), violating coordinate-minimality of the full matrix. So their sum is at most one.

If (W=1), all weights are one. Every coordinate-minimal PD path must have some diagonal one, since if all diagonals are at least two then backward Schur pivots are strictly greater than one and the first inverse diagonal is less than one. Eliminate a diagonal one. The reduced path remains coordinate-minimal PD: lowering any other diagonal by one commutes with the elimination and therefore destroys PD. Trace decreases by three at an interior vertex, or two at an endpoint. Induction from the one-vertex minimum ((1)) gives (trle3L-3=G(e)+1) for (Lge2). The determinant-one construction attains the value. Thus the proof of the general conditional reduction is complete.

## 5. Remaining mathematical problem

It suffices to prove the two-boundary inequality (Vle G), strict for determinant greater than one, for arbitrary edge words of length at least four. **Subsequent progress:** [all-length nonunit theorem](weighted-nonunit-agent32.md) proves it for every word with all edge products >=2; mixed unit/nonunit words remain open. A naive independent maximization of child determinants at a minimum-harmonic-value split fails: the feasible boundary ratios couple the determinants. The exact harmonic recurrence, not a finite-word census, is the useful next target. The all-length lower construction and the reduction in Section 4 are unconditional. All four-vertex upper bounds above are analytic and require no computational certificate.

The paper's two original threshold-inertia candidates and their external source/priority gates are unchanged. This is a new bounded weighted-path companion, not a new original solution.