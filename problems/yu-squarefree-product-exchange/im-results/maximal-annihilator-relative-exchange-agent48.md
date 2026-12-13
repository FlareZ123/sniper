# Relative squarefree product exchange: maximal annihilators and the two-common-factor case in characteristic three

Agent 48, 2026-12-13. Author-level partial theorem for Yang Yu, *The Permanent Rank of a Matrix (Part Two)*, Section A (https://www.preprints.org/manuscript/202603.0035, v1, 2 March 2026). Section A permits arbitrary field characteristic. A7.1/A7.2 are still open in general. This extends the [disjoint translation theorem](disjoint-translation-jet-agent48.md); it does not re-count that theorem, S6, or A5.

## 1. Statement

Let A=K[x_1,...,x_n]/(x_1^2,...,x_n^2). Let F=f g be nonzero homogeneous of degree s=k+j, f of degree k and g the indexed product of j linear forms. Define W=Ann_1(F) and let U be the set of variables occurring in nonzero squarefree coefficients of F. It is important to distinguish U from the union of supports of factors in a presentation of F; cancellation can shrink support.

**Theorem 1 (characteristic three).** If dim W=s, then the union of U and the supports of all j factors of g has at most 2s elements. In particular, if H is an indexed list of h=i+j+2k linear forms with g V_H nonzero, some i-element subset I of H satisfies F V_I nonzero. This covers all i,j,k in the maximal-annihilator stratum.

**Corollary 2.** In characteristic three A7.2 holds for i=1,j=2 and every k>=1, without any rank or support hypothesis. The same argument includes the previously stated i=1,j=1 case. Consequently A7.1 holds in characteristic three when |T|=2|S|+1 and |S intersection T|=2. These are genuine overlapping-index cases, not the disjoint case.

**Theorem 3 (all fields of characteristic unequal to two).** The maximal-annihilator stratum of A7.2 is also solved whenever F consists, up to scale and variable scalings, of a product of s pair sums on s disjoint two-element blocks. No linear divisor of such F can involve any variable outside its support, regardless of the characteristic (except two, already handled by exterior algebra). Thus the same 2s-support bound holds for every j and i on this stratum.

## 2. Two algebraic tools

### A. Pivot equality normal form

The A5 pivot factorization (proved independently in the repository; see [Agent38](../../squarefree-annihilator-permanull/im-results/extremal-annihilator-permanull-agent38.md) and its dossier) is recalled here to make the proof self-contained. For a basis x_i-a_i of W in reduced row echelon form, with distinct pivot coordinates i and a_i depending only on nonpivots, write the coefficient of all r=dim W pivot variables in F as q. Successively splitting a square-zero variable x_i shows F=q product_i(x_i+a_i), with a_i^2 q=0 for every i. The coefficient of all pivots is q nonzero, so r<=s. If r=s, q is a nonzero scalar, so each a_i has support at most one (coefficient of x_h x_t in a_i^2 is 2 a_ih a_it, nonzero if both entries are nonzero). Group the pivots attached to the same nonpivot coordinate. Thus F is a nonzero scalar times a product of coordinate variables from an axis set Z and block cofactors

    F_B = sum_{v in B} lambda_v product_{u in B minus {v}} x_u,

over disjoint blocks B of size b>=2, with every lambda_v nonzero; singleton nonpivot blocks contribute constant factors and are omitted. W is exactly the direct sum of the coordinate axes on Z and the weighted hyperplanes on each B annihilating F_B: their total dimension is s. The active support U is the union of Z and the nontrivial blocks. Set

    ell = 2s-|U| = |Z| + sum_B (b-2) >= 0.

Let P denote the set of two-element blocks and let s0=s-|P| be the degree of the product F0 on the axes and blocks of size>=3. Each axis contributes 1 to s0 and ell, each block of size b>=3 contributes b-1 to s0 and b-2 to ell. Therefore s0<=2ell.

### B. Private outside-coordinate elimination

Let R be any commutative coefficient ring. In R[z]/z^2, if F belongs to R and F=(a+c z)(h0+z h1), then the constant and z coefficients give F=a h0 and c h0+a h1=0. Hence cF=-a^2 h1. If c is invertible, F is in the image of multiplication by a^2. More generally, if F is independent of distinct outside variables z_1,...,z_d and

    F = h product_{t=1}^d(a_t+c_t z_t),

where a_t is independent of all z_t and all c_t are nonzero scalars, then

    (product c_t) F = (-1)^d (product a_t^2) [z_1...z_d]h.

This follows by applying the one-variable identity successively (other selected factors are independent of that variable); if other outside variables remain, they can be set to zero afterwards. The formula is valid in every characteristic, with no division until the last step. The accompanying Lean source verifies the exact coefficient-array version, not just the one-variable identity.

## 3. Characteristic-three support budget

Assume char K=3 and dim W=s. Every linear form v has v^3=0, by Frobenius and x_i^2=0.

Consider any factor v of g, so F=v h. Write v=a+b, where a is supported in U and b outside U. If b is nonzero, choose an outside coordinate z of nonzero coefficient c in v. Apply Tool B with inside part v-cz and then set all outside coordinates to zero. Since F is independent of all outside coordinates and remains nonzero, F=a^2 q' for some q' in A_U (scalar absorbed). Thus aF=0 by a^3=0, so a belongs to W. Moreover v^2 F=0 since F=v h. Expanding (a+b)^2 F and using aF=0 gives b^2 F=0. The tensor factorization of A into U and its complement and F nonzero imply b^2=0 in the outside algebra. Because 2 is nonzero, a nonzero linear form with square zero is supported on exactly one coordinate. Every outside-bearing factor v therefore has a unique outside coordinate, and its U part belongs to W.

Let d count the distinct outside coordinates occurring across all factors of g. Select one outside-bearing factor per distinct outside coordinate. These selected factors have the private form a_t+c_t z_t above (all a_t supported in U, in W). They jointly divide F because they are a sublist of the product g. Tool B gives

    F = (product_{t=1}^d a_t^2) q

in A_U, with q homogeneous of degree s-2d. If this degree is negative, F would be zero, impossible.

For each two-variable block B={x,y}, normalize its two coefficients so that F_B=x+y and its annihilator direction is w=x-y (permitted nonzero variable scaling). Its pair algebra has the direct sum decomposition

    K{1,w,w^2} plus K F_B

as a graded K[w]-module. Indeed wF_B=0; 1,w,w^2,F_B are linearly independent (2 is nonzero) and w^3=0. Project onto the latter summand, taking its scalar coefficient; equivalently the coefficient of x plus the coefficient of y gives twice that scalar. Tensor these projections over all pair blocks and use the identity on the nonpair algebra. This produces a linear map pi lowering degree by |P|. It takes F to a nonzero scalar times F0, and for any a in W, pi(a h)=a0 pi(h) with a0 the nonpair restriction of a: the pair directions annihilate under projection, while nonpair multipliers commute. The one-pair coefficient identities are also Lean checked.

Apply pi to the displayed factorization of F. Its nonzero image is

    (product a_{t,0}^2) pi(q).

In particular pi(q) is nonzero of degree s-2d-|P|=s0-2d. Therefore 2d<=s0<=2ell, giving d<=ell. The union of U and the supports of all factors of g has size |U|+d <= (2s-ell)+ell=2s. This proves the claimed support budget, including the actual factor-support union, not only the support of the reduced product g.

### From support budget to arbitrary i

The following sufficient condition is independent of characteristic and maximal annihilator: if a set of at most 2s variables contains the supports of F and g (as reduced polynomials), then A7.2 follows. Indeed choose a nonzero monomial coefficient in g V_H of degree j+h=2s+i. At least i coordinates in that monomial lie outside the set, say d'>=i such coordinates. In the expansion by the inside/outside parts of all H factors, this coefficient is a sum indexed by d'-element subsets R of H whose factors contribute their outside parts. A nonzero sum implies one nonzero summand, so the outside product V_R^out is nonzero. Since F is nonzero and supported entirely inside, F V_R has nonzero component of outside degree d', namely F V_R^out in the tensor product. Any i-element sublist of R survives with F (otherwise multiplying by the rest would give zero). This proves Theorem 1.

### Why two common factors force the equality stratum for i=1

If all H factors annihilate F, they lie in W. Let r=dim W. Any product of more than 2r W-forms vanishes: expand in a basis w_1,...,w_r, each w_a^3=0, and every monomial of degree>2r repeats some basis variable at least three times. For j=2 and i=1, h=2k+3=2s-1, and g V_H nonzero implies V_H nonzero. Hence 2r>=2s-1, so integer r>=s, and Tool A gives r=s. Theorem 1 now provides a surviving H factor, contradiction. For j=1 the analogous h=2s gives r=s. This proves Corollary 2.

For A7.1 with overlap j=2 and |T|=2|S|+1, take g=V_{S intersection T}, f=V_{S minus T}, H=T minus S, i=1. The hypotheses match exactly. For k=0 the desired single extension follows directly from V_T nonzero; the original A7.2 asks k>=1.

## 4. Pure-pair case in all odd or zero characteristics

Suppose F=product_{i=1}^s F_i, where F_i=x_i+y_i in disjoint pair algebras (after scalings). We prove that F is not in the image of multiplication by a^2 for *any* linear a on these 2s coordinates. Decompose a=sum a_i by pair blocks.

Call block i exceptional if a_i is a nonzero scalar multiple of F_i. On every nonexceptional block choose q_i of degree one with a_i q_i=0 and F_i q_i nonzero. Existence follows from the nondegenerate degree-one multiplication pairing of the two-variable squarefree algebra: if a_i=0 choose any q_i pairing nontrivially with F_i; otherwise the kernel of multiplication by a_i cannot be contained in the distinct kernel of multiplication by F_i.

Each exceptional block has a_i^2 nonzero (2 is nonzero), a_i^3=0. Group these exceptional blocks into pairs. For each pair i,j take

    q_ij = a_i^2 - a_i a_j + a_j^2.

It is annihilated by a_i+a_j, since the product telescopes to a_i^3+a_j^3=0. Also F_i F_j q_ij is a nonzero scalar multiple of -a_i^2 a_j^2. If one exceptional block is left over, take q_i=a_i there; a_i^2 q_i=0 and F_i q_i nonzero. Set Q to the product of all these local witnesses, of degree s. Then FQ is a nonzero top-degree monomial coefficient, while a^2 Q=0: all block groups except at most one are killed by their local part of a, and the leftover is killed by its square. If F=a^2 h, then FQ=h a^2 Q=0, contradiction.

Now if any linear divisor v of F has an outside coefficient, Tool B forces F into the image of a^2 with a=v restricted to U, contradiction. Thus all factors of g are supported on the 2s pair coordinates. The support-budget implication above proves Theorem 3. This argument uses no positivity, large-characteristic Lefschetz hypothesis or division by factorials.

## 5. Formal evidence and frontier

[RelativeExchange48.lean](../sims/RelativeExchange48.lean), Lean 4.36.0-rc2, strict hasSorry and warning-as-error run: fourteen printed declarations PASS, standard kernel axioms only. They cover coefficientwise private-variable elimination (arbitrary number of selected factors in an arbitrary commutative ring), the nilpotence consequences, square-zero support, pair projection, cyclic witnesses and the degree inequalities. The pivot equality classification has the separate prior Pivot48 formal core. The finite-support tensor assembly and labeled-product implication are analytic here. No claim that all of A7.2 has been formalized or solved.

The remaining cases include characteristic three with j>=3 and nonmaximal annihilator, general i>=2 outside the maximal-annihilator stratum, and odd characteristics other than three beyond the pure-pair stratum. A possible next route for j=3,i=1,char=3 is the defect-one pivot residual, with W^(2r) nonzero and all pivot a_i satisfying a_i^2 q=0 for a linear residual q. This is an actual structural reduction, not a proof of that case. No new complete-original count; independent review and scoped novelty checks pending.
