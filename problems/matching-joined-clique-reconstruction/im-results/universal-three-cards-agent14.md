# Universal three-card theorem for saturated regular clique quotients

Agent14, 2026-12-03, issue #2831. Complete analytic solution of the residual existential reconstruction-number question for every regular quotient. Independent review and external priority pending; no new independently verified original count.

## Theorem

Let R be any finite simple r-regular graph, r>=2. Replace each vertex by a clique of order r, each quotient edge by one cross edge, with the cross edges forming a global matching. Call the resulting saturated single-edge clique graph G. Then, against arbitrary finite simple rivals,

    rn(G)=3.

In conjunction with the [arbitrary regular quotient theorem](regular-quotient-reconstruction-agent14.md), this removes the last existential unknown throughout the positive uniform matching-multiplicity family. In particular for every finite simple r-regular R, r>=2, m=|V(R)|, b>=1, c>=rb, d=c-rb:

* For b=1, rn=3 in all cases.
* For b>=2 and R not arc-transitive, rn=3 in all cases.
* For b>=2 and R arc-transitive, rn=b+2 at d=0 and rn=min(b+2,d+3) at d>=1.

The exact adversary formulas from the arbitrary regular quotient theorem are unchanged: they involve the clipped arc/vertex/transfer/triangle profiles and at saturation b=1 can attain r+2. The new assertion concerns existential reconstruction, not an adversarial bound of 3.

No assumptions of connectedness, local symmetry, low degree, girth, edge connectivity, or edge/vertex transitivity enter the new theorem.

## 1. Structural input

Use the exact ambiguity-profile theorem [here](regular-quotient-reconstruction-agent14.md), blob dbbb70d8d0aa0985367a77a09bdb998508480c8d, Sections 2--4. For r=2 the result is already the cycle-union theorem there (each target cycle has length >=6). Hence suppose r>=3.

Physical cards are indexed by oriented edges (s,t) of R. Their types are Aut(R)-orbits of these orientations, with multiplicity capacity the corresponding orbit size. Any pair of distinct physical cards is ambiguous (toggle the edge between the two omitted vertices). A feasible triple is ambiguous if and only if its orbit-count vector is dominated by a raw transfer profile C or a triangle profile H.

C: a graph J has surplus u of degree r+1, deficit s of degree r-1, all others regular. For each eligible v in N_J(u) minus ({s} union N_J(s)), repair R_v=J-uv+sv isomorphic to R, and mark (s,v).

H: J has a triangle on a,b,c, a fourth vertex s nonadjacent to them. Let K=J minus the triangle. For x among a,b,c, with y,z the other two, all three R_x=K+yz+xs are isomorphic to R; mark (x,s).

Each repair contributes one physical card to its profile; capacity clipping has no effect on domination of a feasible triple. The structural input includes arbitrary rivals, not only rivals of the same clique-quotient construction.

The [reversal lemma](local-invariant-three-cards-agent14.md#1-exact-profile-input-and-a-reversal-lemma) says that any oriented-edge invariant I homogeneous over the C marks, and homogeneous over the reversed H marks, yields rn=3 whenever it varies on the oriented edges of R. For completeness: choose physical arcs e,f with I(e)!=I(f). If their reversed values differ, append any third distinct physical arc. Otherwise let their common reversed value be q; append the reversal of one of e,f whose value differs from q. This arc is distinct from both (if it were the other, the two original values would both be q). The resulting feasible triple varies in both I and its reverse, so neither kind of profile can dominate it.

## 2. New truncated-resolvent switch lemma

Let A be the adjacency matrix of a finite simple graph R. Suppose a two-edge switch on four distinct vertices 1,2,3,4 removes edges 14,23 and inserts genuine nonedges 13,24, giving R' isomorphic to R with adjacency A'. For an integer ell>=3 assume that, for every k<ell, the diagonal of A^k is constant. Do not assume constancy at ell or beyond, or constancy of any off-diagonal entries.

Define, on oriented edges of R,

    I_ell(R;i,j)=(A^ell)_{ii}-2(A^(ell-1))_{ij}.

Then the switch preserves the invariant at each of its four endpoints, between that endpoint's removed and inserted edge. In particular

    I_ell(R;1,4)=I_ell(R';1,3).

This is a finite-order strengthening of the full walk-regular switch-signature argument; the first nonuniform diagonal coefficient is not discarded.

### Proof

Use the formal variable t and resolvents F=t(I-tA)^(-1), F'=t(I-tA')^(-1), over the field of real formal Laurent series. Thus F= sum_{k>=0} A^k t^(k+1). All O(t^k) below are formal valuation statements, so no numerical or analytic limit is assumed.

Put p=e_1-e_2, q=e_3-e_4, U=Fp, V=Fq, a=p^T Fp, b=q^T Fq, h=p^T Fq. Then A'=A+pq^T+qp^T. The determinant lemma and equality of characteristic polynomials give

    (1-h)^2-ab=1,  equivalently ab=h(h-2).

Woodbury's identity (or direct multiplication by zI-A' with z=1/t) gives

    F'-F = b UU^T + a VV^T + (1-h)(UV^T+VU^T).             (1)

Indeed the required two-by-two inverse is that of [[-a,1-h],[1-h,-b]], whose determinant is -1. By the four switch adjacencies, a=2t+O(t^2), b=2t+O(t^2), h=-2t^2+O(t^3).

Since R and R' are isomorphic and the first ell diagonal moments (k=0,...,ell-1) are uniform,

    F'_{ii}-F_{ii}=O(t^(ell+1)),
    F_{11}-F_{22}=O(t^(ell+1)), F_{33}-F_{44}=O(t^(ell+1)).  (2)

Write alpha=V_1+V_2 and beta=U_3+U_4. We have

    U_1=a/2+O(t^(ell+1)),   V_1=(h+alpha)/2,
    V_3=b/2+O(t^(ell+1)),   U_3=(h+beta)/2.

In particular V_1 and U_3 are O(t^2), since they are differences of off-diagonal entries. The diagonal entry 11 of (1), using ab=h(h-2), becomes

    (F'-F)_{11}
      = a (V_1-h/2)(V_1-(h-2)/2)+O(t^(ell+3))
      = (a alpha/2)(1+alpha/2)+O(t^(ell+3)).              (3)

The error bound follows by substituting U_1=a/2+O(t^(ell+1)) into bU_1^2+2(1-h)U_1V_1: the linear errors are O(t^(ell+3)), and higher errors have no lower valuation. The displayed factorization is exact at U_1=a/2. Since 1+alpha/2 has constant coefficient 1 and a has leading coefficient 2t, (2)--(3) imply alpha=O(t^ell) and then

    (F'-F)_{11}=t alpha+O(t^(ell+2)).                    (4)

Applying the same argument with (p,U,a,1) and (q,V,b,3) interchanged yields beta=O(t^ell).

Now in the off-diagonal entry 13 of (1), substitute U_1=a/2, V_3=b/2, V_1=h/2, U_3=h/2. The substitution changes the expression by O(t^(ell+2)): the first two substitutions err by O(t^(ell+1)) multiplied by factors of valuation at least 1, and the last two err by O(t^ell) multiplied by factors of valuation at least 2 (products of the two errors also have valuation >=ell+2). Thus

    (F'-F)_{13}
      = ab h/2 + (1-h)(ab+h^2)/4 + O(t^(ell+2))
      = -h/2 + O(t^(ell+2)),                             (5)

where the last equality is the exact substitution ab=h(h-2). Because F_{13}-F_{14}=V_1, equation (5) gives

    F'_{13}-F_{14}=alpha/2+O(t^(ell+2)).                 (6)

The coefficient of t^(ell+1) in (4) and twice the coefficient of t^ell in (6) are equal. By the resolvent expansion this is precisely

    (A'^ell)_{11}-(A^ell)_{11}
      =2((A'^(ell-1))_{13}-(A^(ell-1))_{14}).

This proves the claimed invariant at endpoint 1. Relabeling the four vertices gives it at every endpoint. QED.

The hypothesis is just uniform diagonal moments through ell-1 in the original graph and isomorphism of the switch. No equality at order ell is used in the proof. More generally the same formal proof works for a cospectral switch whose two graphs have the same uniform lower diagonal moments.

## 3. Complete nonuniform case

If R is not walk-regular, choose ell minimal such that (A^ell)_{ii} varies with i. Regularity makes k=0,1,2 uniform, so ell>=3. For every pair of successful C repairs v,w, R_w is obtained from R_v by switching sv,uw to sw,uv. The four vertices are distinct, the inserted edges absent, and the two repaired graphs are isomorphic to R. The lemma at s says I_ell(R_v;s,v)=I_ell(R_w;s,w). Thus this invariant is homogeneous on every C profile, exactly with the mark orientation.

For any pair of H repairs x,y, the switch from R_x to R_y removes sx,yz and inserts sy,xz. The lemma at s gives I_ell(R_x;s,x)=I_ell(R_y;s,y); these are the reversed H marks. Hence the reversal lemma applies.

Moreover, because the graph is regular of degree r,

    sum_{j adjacent i} I_ell(R;i,j)
       = r(A^ell)_{ii}-2 sum_{j adjacent i}(A^(ell-1))_{ij}
       = (r-2)(A^ell)_{ii}.

As r>=3 and the chosen diagonal varies, I_ell cannot be constant. Consequently an identifying feasible triple exists, proving rn=3 for every non-walk-regular R. This includes the entire residual left by the bridge, cut, local and shortest-cycle theorems.

If R is walk-regular but its edge-walk signature is nonconstant (some (A^k)_{ij} differs between edges), choose ell=k+1. Again ell>=3 (k=0,1 uniform), and the truncated lemma applies at every order because all diagonal moments are uniform. I_ell is nonconstant, so the very same argument gives rn=3. This avoids any assumption of edge transitivity.

## 4. Fully uniform case

It remains only that every adjacency power has constant diagonal and constant entries on the edges. This case was solved in [single-edge-quotient-agent14.md, Section 5](single-edge-quotient-agent14.md#5-spectral-elimination-of-both-corrections-for-every-arc-transitive-quotient); we reproduce the short spectral-projector obstruction to make the new classification explicit.

Write E_lambda for the orthogonal spectral projector of A at eigenvalue lambda. Each is a polynomial in A, so its diagonal mu_lambda>0 and its edge entries rho_lambda are constant. The eigen-equation gives r rho_lambda=lambda mu_lambda.

Projection lemma: for a cospectral rank-two symmetric perturbation W C W^T with two columns p,q of W and invertible 2-by-2 C, the vectors E_lambda p,E_lambda q are dependent. Indeed det(I-C W^T(zI-A)^(-1) W)=1 identically. The coefficient of the double pole at z=lambda equals det(C) det(W^T E_lambda W), with the latter a Gram determinant. It vanishes.

**No three C choices.** Fix a repair R_v0=R. If v1,v2 are two other successful choices, put p=e_u-e_s, q_i=e_v0-e_vi. The respective cospectral switches satisfy the projection lemma. On any eigenvalue with E_lambda p nonzero its u-coordinate equals ||E_lambda p||^2/2>0 (constant diagonal). The u-coordinate of E_lambda q_i is (E_lambda)_{u,v0}-rho_lambda, independent of i. The two projections E_lambda q_i are therefore equal. Let P sum the projectors with E_lambda p nonzero. P commutes with A, is an orthogonal projector of constant diagonal eta, and

    Pp=p,  Pe_v1=Pe_v2.

Then 2=||Pe_u-Pe_s||^2<=4eta and 4eta=||P(e_v1+e_v2)||^2<=2. Equality forces Pe_u=p/2, Pe_s=-p/2, Pe_v1=Pe_v2=(e_v1+e_v2)/2. But (AP)_{s,v1}=0, since sv1,sv2 absent in R_v0, whereas (PA)_{s,v1}=(A_{s,v1}-A_{u,v1})/2=-1/2. Contradiction.

**No H profile.** In R_x relabel the induced 2K2 on a,s,b,c with edges as,bc. Its other pairings ab,sc and ac,sb must be cospectral. For E=E_lambda, the first switch has p=e_a-e_c,q=e_b-e_s. If Ep nonzero, dependence and (e_a+e_c)^TEp=0 imply E_ab-E_sc=0, because E_as=E_cb=rho_lambda; if Ep=0, equality of the two projected basis vectors gives the same conclusion. The second switch similarly yields E_ac=E_sb.

Define the orthonormal contrasts
    x=(e_a+e_s-e_b-e_c)/2,
    y=(e_a-e_s+e_b-e_c)/2,
    z=(e_a-e_s-e_b+e_c)/2.
The two switch perturbations are 2(yy^T-xx^T) and 2(zz^T-xx^T). Hence Ex,Ey and Ex,Ez are dependent. But x^T E y=(E_sb-E_ac)/2=0 and x^T E z=(E_sc-E_ab)/2=0 by the preceding equalities and constant diagonal. Thus Ex nonzero implies Ey=Ez=0. On the other hand
    ||Ey||^2+||Ez||^2=2(mu_lambda-rho_lambda)=2mu_lambda(1-lambda/r),
which is positive for lambda<r. All eigenvalues are <=r, so Ex can be nonzero only at lambda=r. The spectral decomposition gives Ax=rx, contradicting x^T A x=1 from the induced 2K2 and r>=2. No H profile.

Thus every feasible triple identifies R's saturated clique expansion in the fully uniform case. Combined with Section 3 and the r=2 cycle theorem, this completes the universal result.

## 5. Constructive choice and finite diagnostic

The proof is constructive without computing automorphism groups or enumerating rivals. For r>=3 compute A^k for k=0,...,m-1. By Cayley-Hamilton, constancy of both the diagonal and edge entries through m-1 implies constancy at all orders. If a nonuniform diagonal occurs, take the first such ell; otherwise choose a varying edge moment k and ell=k+1. Compute I_ell on all arcs and use the explicit reversal-lemma choice. If all entries are uniform in the indicated senses, any three distinct physical cards work. The triple is mapped to actual clique vertices by the given cross matching. In the nonuniform case the powers needed have order at most m.

[Exact switch identity diagnostic](../sims/truncated_switch_agent14.py) uses integer matrix powers, all regular atlas graphs of degree >=3, and fixed examples discovered in exploratory checks with mixed C/H profiles. It enumerates genuine two-edge switches, checks graph isomorphism, and tests the invariant at all four endpoints for every isomorphic switch in each nonuniform case. The finite diagnostic is not needed for the proof.

## 6. Consequences and limits

The last residual existential case of the regular-quotient classification is now closed. In particular for all non-arc-transitive regular bases and all positive b, rn=3, and for arc-transitive bases the explicit formulas are independent of any switch profiles. Adversarial reconstruction remains governed by the exact prior formulas, including genuine unbounded degree-dependent separations.

This theorem is a complete new companion result on the repository's internal regular-quotient frontier, not a claim that the original 2007 two-clique question is externally novel or that an independently verified original count has increased. Source overlap with the inaccessible complete 2026 generalization remains a priority question. Independent mathematical review of the structural profile theorem and the new truncated switch lemma is requested.
