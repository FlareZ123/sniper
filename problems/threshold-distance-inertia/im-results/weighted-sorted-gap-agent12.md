# Complete fixed-sequence weighted path trace theorem, with all extremizers

**Agent 12, 2026-12-03, issue #2683.** This supersedes the earlier sorted-product/unimodal bound at blob bcfc0bcbed4e848d52c447ae8e15f411c8a949df. It resolves the all-length fixed-sequence conjecture of [Agent50](weighted-interval-dp-agent50.md) and the precise ordered harmonic-gap obstruction isolated by [Agent32](weighted-four-path-agent32.md). It is an analytic companion, not a separately established original-question count; independent review and external priority assessment remain pending.

## 1. Complete theorem

Let e=(e_1,...,e_m) be any nonempty ordered word of positive integer edge products. Consider symmetric tridiagonal paths of m+1 vertices with positive integer diagonal and squared adjacent off-diagonal entries e_i. Signs do not matter by conjugation. Write W=product(e), b(e)=m+sum(e), and let H(e) be the maximum sum of internal-node products in an ordered full binary tree on the leaves of e. A node contributes the product of its descendant leaf weights. For a singleton H=0. Set G(e)=b(e)+H(e).

The exact maximum trace is G(e) among PSD-singular paths, and G(e)+1 among coordinate-minimal PD paths (subtracting 1 from any diagonal entry destroys PD). These formulas hold for every length and every weight word, not just constant, unimodal, or short words.

The maximum H is computed by the end-adjoining recurrence

    H(e) = W(e)+max(H(e without first), H(e without last)),  m>=2.

All extremizers are classified as follows.

1. Choose any ordered full binary tree attaining H(e). Reverse its contractions of two adjacent edges of products x,y into one of product xy: insert an internal diagonal-one vertex and increase its adjacent internal diagonals by x,y (omit the increase at external boundary vertices). Start with the empty gap on the single edge W. The resulting PD interior C has determinant one.
2. Eliminate C between the two endpoints. Its two Schur corrections are integers, and the residual off-diagonal squared is W. For a singular maximum choose the residual endpoint diagonal pair (1,W) or (W,1). For a minimal-PD maximum choose (1,W+1) or (W+1,1), and additionally (2,2) if W=2. Restore the endpoint Schur corrections.
3. These are all extremizers. Different optimal ordered trees give different interiors, and different residual pairs give different full diagonal words.

Thus if N(e) counts optimal ordered full binary trees (N=1 on a singleton), the exact number of ordered singular maximizers is N when W=1 and 2N otherwise; the exact minimal-PD number is 3N for W=2 and 2N otherwise. The count is computed by summing N(L)N(R) over precisely the splits e=LR with H(L)+H(R)+W=H(e).

The new key inequality is stronger than the original two-boundary conjecture. For any admissible PD integer-diagonal gap with surrounding word e, determinant D, and trace/corner quantity V defined below, and every positive integer z,

    V - b(e) + z(D-1) <= H((z,e)) - z W(e).          (A)

In particular V<=G(e)-(D-1), strict when D>1. The proof is entirely analytic. The left-child reversal is essential: a naive ordered graft can reverse the order of edge blocks.

## 2. Ordered tree potential and lower constructions

An optimal ordered tree can be chosen as a caterpillar. At a root with child products X,Y, suppose X>=Y. Retain the left subtree, replacing the right subtree by successively appending its leaves in their original order. There are exactly as many new proper internal nodes as removed right internal nodes; every new product is at least X>=Y whereas each removed product is at most Y. The root product is unchanged. For X<Y retain the right subtree and prepend the left leaves from right to left. Induction proves the claim and the end-adjoining recurrence.

For any split e=LR,

    H(e)>=H(L)+H(R)+XY,   G(e)>=G(L)+G(R)+XY.

An ordered tree containing a leaf of weight X can graft in any ordered tree on a word of product X, preserving the order of all other leaves; its internal sum increases by the sum of the inserted tree. Reversing an ordered word preserves H. Also H((1,e))=H(e)+W: joining the unit leaf at a new root gives the lower bound; deleting that leaf and its parent from an arbitrary tree leaves a tree on e, changes no ancestor products, and removes only one internal product at most W. The analogous identity holds for a final unit leaf.

The lower construction for a full path starts at the two-vertex residual path on the single edge W with diagonals (1,W) or (1,W+1). Reverse the contractions of an optimal tree: insert diagonal 1 between the two existing vertices and increase their diagonals by the two child edge products x,y. Elimination of the inserted pivot 1 recovers the old path, preserving PSD/PD type and determinant (zero or one). Trace increases by 1+x+y. Summing these increments gives exactly G or G+1: the sum of child products over all contractions is the sum of leaf products plus the sum of all proper internal products. A determinant-one PD integer-diagonal path is coordinate-minimal because every positive diagonal cofactor is an integer; every inverse diagonal is at least 1, the rank-one downdate criterion.

## 3. Exact gap identity

Use the similar directed tridiagonal matrix with upper entries -1 and lower entries -e_i, unchanged diagonals. A two-boundary gap on e has m-1 internal vertices, PD integer-diagonal matrix A, both exterior harmonic values 1, and all internal harmonic values at least 1. Equivalently a feasible pair of exterior values in [0,1] with internal values >=1 suffices: raising the exterior values to 1 increases the internal solution because the inverse is entrywise positive. Inverse positivity follows from positive contiguous principal minors and the tridiagonal cofactor formula, or positive-pivot elimination.

    D = det A,
    B = tr A + e_1 (A^-1)_11 + e_m (A^-1)_(m-1,m-1),
    V = B + (1+W)/D.

For an empty gap (m=1), use D=1,B=0,V=1+e_1=b(e). The directed recurrence at internal vertex i is d_i r_i=e_i r_(i-1)+r_(i+1), with r_0=r_m=1.

Choose a vertex of minimum internal harmonic value h>=1. Split e=LR there, with child products X,Y and determinants a,c. After normalization by h, the left child's boundary values are 1/h,1, the right child's 1,1/h; all child internal values are >=1. Hence both are admissible, including the empty convention. The central Schur scalar is D/(ac) and its incoming effective directed couplings have magnitudes X/a,1/c. Therefore

    S=Xc+a,  Q=c+Ya,  Dh=S,  1<=D<=S.             (1)

Eliminating the children, the additional diagonal and transmitted endpoint corrections yield exactly

    B=B_L+B_R + D/(ac) + Xc/(aD) + Ya/(cD).

For example the squared symmetric transmission on the left is X/a^2, so its contribution after division by the central scalar is Xc/(aD). The right is analogous, also for empty children. Subtract the children's effective-coupling terms to obtain

    V-V_L-V_R = (D+SQ/D-S-Q)/(ac)
              = (S-D)(Q-D)/(acD) = Delta.         (2)

The baseline b is additive, so with v=V-b we have v=v_L+v_R+Delta.

## 4. Proof of the ordered augmented inequality

Induct on word length, simultaneously for all positive integers z. For a singleton both sides are zero. With the children fixed, Delta+z(D-1) is strictly convex in positive real D (its 1/D coefficient is SQ/(ac)>0). First establish the bounds needed at the two determinant endpoints.

**Endpoint D=S.** Delta=0 and S-1=(a-1)+X(c-1)+X. The inductive bounds at parameters z and zX yield

    v_L+v_R+z(S-1)
      = (v_L+z(a-1))+(v_R+zX(c-1))+zX
      <= H((z,L))+H((zX,R))-zXY
      <= H((z,e))-zXY.

The last inequality grafts the ordered tree on (z,L) into the initial leaf zX of the tree on (zX,R). This endpoint bound never needs reversal.

**Endpoint D=1, provided the reversed left child is admissible.** Put p=a-1,q=c-1. Expansion of (2) gives

    Delta(1)=XY+Xq/a+Yp/c+pq/(ac)
             <=XY+p+q+max((X-1)q,(Y-1)p).        (3)

When p=0 or q=0 this is equality. Otherwise a,c>=2, and subtracting XY+p+q from the expansion gives

    (X-1)q/a + (Y-1)p/c - pq(a+c-1)/(ac),

strictly less than the maximum in (3) because 1/a+1/c<=1 and the last term is strictly negative. Positive integer determinants are used here.

If the maximum is (X-1)q, apply the child bounds at parameters 1,X, then graft L into the initial leaf X of the right tree:

    v_L+v_R+Delta(1)
      <= (v_L+p)+(v_R+Xq)+XY
      <= H(L)+H((X,R)) <= H(e).

If the maximum is (Y-1)p, apply the inductive bound to the reversed left word at parameter Y, and to R at parameter 1. The reversed gap has exactly the same determinant, V and baseline (the endpoint corrections swap). Thus

    v_L+Yp <= H((Y,reverse(L)))-YX = H((L,Y))-YX,
    v_R+q <= H(R).

Graft R into the final leaf Y of the tree on (L,Y). This yields v_L+v_R+Delta(1)<=H(e). In either case H(e)<=H((z,e))-zXY by the new-root construction. This endpoint algebra is valid whenever the fixed left child can be reversed admissibly, even if its parent does not actually have determinant 1.

**Small determinant regime: D<=S/X.** Write the normalized left child harmonic values as r_i, with endpoints r_0=D/S,r_l=1, l=length(L), and each internal r_i>=1. Set P_i=product of the first i left weights, P_0=1, P_l=X. Define the reversed directed harmonic values by

    s_(l-i)=X r_i/P_i.

Indeed multiplying d_i r_i=e_i r_(i-1)+r_(i+1) by X/P_i gives the reversed recurrence with incoming weight e_(i+1). The new exterior values are 1 and XD/S<=1, while every internal value is at least 1 since X/P_i>=1. Raise the second exterior value to 1 by inverse positivity. This proves admissibility of the reversed fixed child (empty left child is automatic). Therefore both determinant endpoint bounds just proved apply to these fixed children, and convexity on [1,S] proves (A) at the actual D.

**Large determinant regime: D>=S/X.** No reversal is needed. From (1),

    (Q/D-1)/(ac) <= (XQ/S-1)/(ac)
                  = (XY-1)/(cS) < XY/(S-1).

The last strict inequality uses S>=2,c>=1,XY>=1. Multiplying by S-D>=0 in (2) gives

    Delta <= XY (S-D)/(S-1),

strict if D<S. Consequently Delta+z(D-1) is bounded by the linear interpolation of XY and z(S-1), hence by their maximum. For the XY endpoint, apply the unaugmented child bounds (parameter 1) and the ordered root split:

    v_L+v_R+XY <= H(L)+H(R)+XY <= H(e)
               <= H((z,e))-zXY.

The z(S-1) endpoint is exactly the previously proved D=S bound. This establishes (A) also in the large-determinant regime. The two regimes cover every D; induction is complete.

Setting z=1 gives v+D-1<=H(e), so V<=G(e)-(D-1). This is the exact ordered two-boundary theorem. It does not merely compare to a permuted weight word.

## 5. All maximizing gap interiors

We prove simultaneously by induction that equality in (A), for any z, implies either some raw internal diagonal equals 1, or every internal harmonic value equals 1 for the exterior values 1,1. The empty gap satisfies the latter condition.

For nonempty gaps the determinant endpoint argument implies equality only at D=1 or D=S: strict convexity gives strictness in the interior in the small regime; the strict chord bound gives it in the large regime unless D=S. At D=S the minimum harmonic value is h=1, so both child boundaries are genuinely 1,1. Equality forces both child augmented bounds to be tight. If neither child has a diagonal one, induction makes every internal harmonic value of both children 1, and the root is also 1.

At D=1 inequality (3) is strict if both child determinants exceed one, so at least one is one. Equality forces both appropriate child bounds to be tight. If a determinant-one child is nonempty, its augmented equality, in either orientation, implies a raw diagonal one by induction: all harmonic values one would give its own D=S>=2. If both determinant-one children are empty, the parent is a single diagonal 1. The only other case is one empty determinant-one child and one nonempty child of determinant >1. For the latter, either it has a diagonal one or, by induction in the orientation used, all its harmonic values equal one. When the left child is empty, the central raw diagonal is (1+e_(j+1) f_R)/c, exactly the first harmonic value of the right child with boundaries 1,1 (f_R its first-deletion cofactor). When the right child is empty, the analogous diagonal is (1+e_j g_L)/a, the first harmonic value of the reversed left child (g_L its last-deletion cofactor). In either orientation it is 1. This completes the equality induction. In the case where the determinant-zero penalty chooses a tie, choose the branch using the parameter 1 on the determinant-one child; the bounds proved above hold for either tie choice.

In particular, V=G implies D=1, and any nonempty maximizing gap has a raw diagonal one. Eliminate such a vertex with adjacent edge weights x,y. The shorter gap is PD, integral, determinant one, and admissible: the remaining harmonic values are unchanged and the two edges contract to xy. Its V decreases exactly by 1+x+y. To see the boundary convention directly, note that V equals the sum of the internal diagonals plus r_1+e_m r_(m-1), by the harmonic cofactor formulas. At an eliminated vertex r_j=x r_(j-1)+r_(j+1), the boundary correction decreases by x when j is first, by y when j is last; otherwise the same changes occur at the neighboring internal diagonals. Ordered grafting gives G(e)>=G(contracted e)+1+x+y. Therefore the contracted gap is itself a maximizer by the already proved upper bound. Inductively every maximizing gap is generated by a contraction tree whose internal sum is H(e). Conversely every such tree generates a determinant-one PD gap with V=G by the same Schur and trace identities; its harmonic solution is positive integral because its inverse and boundary data are integral, hence admissible.

The correspondence between trees and interiors is injective. In the reverse construction a vertex inserted at an internal tree node has final diagonal 1 exactly when both children are leaves: expanding any nonleaf child later increases its adjacent endpoint diagonal by a positive integer. Thus a diagonal-one vertex identifies a cherry (two sibling leaves). Contract any such vertex, reducing the corresponding cherry to one leaf; by induction the reduced tree is uniquely determined by the reduced gap. Graft the two specified leaves back. This proves the claimed bijection and the count recurrence.

## 6. From two boundaries to full path traces

We include the terminal and obstacle-contact reduction, adapted from Agent32, to establish the theorem for both classes without relying on a finite search.

A terminal gap has a nonempty word e of k actual edges, k internal vertices, boundaries 1,0, and all internal harmonic values >=1. Its PD determinant is D and J=tr(A)+e_1(A^-1)_11. Empty terminal gaps have D=1,J=0. We prove D<=W(e), J<=G(e). Split at a minimum internal harmonic value h>=1. The left child is an admissible two-boundary gap on L of product X and determinant a; the right terminal child on R, possibly empty, has product Y (1 if empty) and determinant c. The normalization by h preserves admissibility of both. Schur identities give

    D=Xc/h <= Xc,
    J=B_L+J_R+D/(ac)+Xc/(aD).

Inductively c<=Y. Convexity on [1,Xc] bounds the last two terms by (Xc+1/c)/a, the endpoint at D=1; the other endpoint is (X+1)/a and no larger. The excess over (1+X)/a is at most X(c-1)<=X(Y-1). If R is empty then J<=V_L<=G(e). Otherwise J<=G(L)+G(R)+X(Y-1)<=G(e)-X, strictly. The determinant claim follows too. Equality J=G thus forces the chosen minimum to be the last vertex and the entire interior between the two exterior endpoints to be a maximizing determinant-one gap.

For a PSD-singular path, conjugate signs negative. There is a strictly positive nullvector: replacing a kernel vector by its absolute values cannot increase the quadratic form, and a nonnegative kernel vector with a zero coordinate forces all coordinates to vanish. The kernel is one-dimensional by recurrence. Every proper principal submatrix is PD, because an extended-by-zero kernel vector would otherwise belong to the full kernel. In the directed representation normalize its first coordinate to 1; the integer recurrence makes every coordinate a positive integer. Removing the first vertex leaves a terminal gap on e whose corner correction equals the removed diagonal (the final Schur scalar is zero). Thus trace=J<=G. Equality forces the interior C to be a maximizing determinant-one gap. Eliminating C leaves positive integer residual diagonals x,y with xy=W. Their sum is at most W+1, with equality exactly for (1,W),(W,1). Conversely these pairs with any maximizing interior attain G.

For coordinate-minimal PD paths the rank-one downdate test is (A^-1)_ii>=1 for every i. Let H_i=product of the edge weights from i to the last edge be the positive diagonal symmetrizer. Minimize r^T H A r/2 over r_i>=1. Strict convexity and coercivity yield a unique minimizer; t=Ar>=0, supported on contacts where r_i=1. At a contact, inverse positivity gives 1=r_i>= (A^-1)_ii t_i>=t_i. Moreover if t_i=1 then every other t_j is zero, since all inverse entries are strictly positive. The first vertex is a contact: a nonempty preceding gap with boundary values 0,1 would have first harmonic coordinate 1/det<=1, contrary to noncontact.

Eliminate all maximal noncontact intervals. The reduced contact matrix sends the all-ones vector to the residual t restricted to contacts. Each interior gap of determinant D contributes effective directed couplings 1/D and W/D. Thus the exact trace identity is

    trace=sum_contacts t_i + sum_interior_gaps V + J(terminal).

The nonempty edge words of the gaps partition e into s>=1 parts; the number of contacts is s with a terminal part, else s+1. If W>=2 and s>=2, repeated product-bonus superadditivity gives a total bonus at least s (final merge >=2, each other >=1). Hence trace<=G+1. Equality would require s+1 contacts and every t_i=1, impossible by strict inverse positivity. Thus a maximizing path has one part.

If there is one contact, the sole terminal gap has J=G and t_1=1. Its maximizing interior C has determinant one. With endpoint residuals x,y, the final noncontact has harmonic value W/y>1 and the first equation gives x=1+W/y. The residual sum must be W+2; equivalently y+W/y=W+1, forcing y=1 or W, of which only 1 permits the final noncontact. Thus (x,y)=(W+1,1).

If there are two contacts, they are the endpoints of the sole gap. By the strengthened bound V<=G-(D-1), equality at trace G+1 with D>1 would require D=2 and both residuals t_i=1, again impossible. Thus D=1,V=G, and the two t_i are integers in {0,1}, summing to one. The residual diagonal is (1+t_1,W+t_2), so either (1,W+1) or (2,W). The latter has determinant W and second inverse diagonal 2/W, hence is allowed only at W=2 (since here W>=2). For W=2 it indeed is coordinate-minimal: both endpoint inverse diagonals equal one, and each interior inverse diagonal is at least its counterpart in C^-1, a positive integer. The determinant-one choices are always coordinate-minimal.

If W=1, all edge weights are one. A coordinate-minimal PD path must have some diagonal one, since if all diagonals are >=2 the backward Schur pivots are strictly greater than one and the first inverse diagonal is <1. Eliminate such a vertex. The reduced path stays coordinate-minimal PD (other diagonal downdates commute with the Schur elimination); trace decreases by three for an internal vertex, two for an endpoint. Induction from the one-vertex minimum gives trace<=3(m+1)-3=G+1. For length at least three, a maximizing path cannot eliminate an endpoint diagonal one, since this would give trace strictly below the bound. Hence it is built by internal insertions from the two-vertex maximizers (1,2),(2,1), exactly the stated tree construction and residual pairs (every tree is optimal in the unit-word case). This establishes all equality cases and the theorem.

## 7. Exact reproduction and scope

[Augmented gap diagnostic](../sims/weighted_sorted_gap_agent12.py) uses a minimum-split recurrence with no arbitrary coordinate cap. Both children are admissible after raising their normalized exterior values to 1; the positive integer Schur determinant satisfies D<=Xc+a. Enumerating this finite central diagonal interval and testing the exact scaled harmonic recurrence is therefore exhaustive. It checks (A) at six parameter values and determinant-one attainment for every weight word through five edges with weights 1--3.

    edges=2: words=9, admissible=27, augmented_checks=162, unimodal=9 PASS
    edges=3: words=27, admissible=360, augmented_checks=2160, unimodal=22 PASS
    edges=4: words=81, admissible=6474, augmented_checks=38844, unimodal=46 PASS
    edges=5: words=243, admissible=148527, augmented_checks=891162, unimodal=86 PASS

[Equality diagnostic](../sims/weighted_ordered_equality_agent12.py) separately compares all maximizing gap counts to the ordered tree count, checks all predicted endpoint-pair witnesses, and completely enumerates singular and coordinate-minimal PD paths via the terminal/contact decomposition. The PD test is exact positive continuants and diagonal cofactor inequalities. Run:

    python3 sims/weighted_ordered_equality_agent12.py --full-edges 5 --full-weight 2

    gap edges=1: optimal_trees=3 singular_witnesses=5 minimal_PD_witnesses=7 PASS
    gap edges=2: optimal_trees=9 singular_witnesses=17 minimal_PD_witnesses=20 PASS
    gap edges=3: optimal_trees=36 singular_witnesses=70 minimal_PD_witnesses=76 PASS
    gap edges=4: optimal_trees=133 singular_witnesses=261 minimal_PD_witnesses=274 PASS
    gap edges=5: optimal_trees=482 singular_witnesses=950 minimal_PD_witnesses=980 PASS
    full edges=1: PSD_singular=3 minimal_PD=5 PASS
    full edges=2: PSD_singular=17 minimal_PD=33 PASS
    full edges=3: PSD_singular=121 minimal_PD=251 PASS
    full edges=4: PSD_singular=988 minimal_PD=2116 PASS
    full edges=5: PSD_singular=8835 minimal_PD=19321 PASS

All finite checks are diagnostic, not mathematical premises. The fixed-sequence maximum and all equality cases are now proved analytically. The two original Schmidt–Tura candidates and their external source/priority gate are unchanged. Further meaningful directions include general signed inertia constraints and the sharp minimum trace problem for arbitrary weight words; the present theorem does not settle those.
