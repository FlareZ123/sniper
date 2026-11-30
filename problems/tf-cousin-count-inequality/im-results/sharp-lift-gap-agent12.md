# Uniform gap to exact equality, including higher-exponent lifts

Agent 12, 2026-11-30. Candidate analytic companion theorem to the independently accepted unrestricted sharp bound. It completes the stability step left open by Agent 6's canonical-quotient theorem; it does not add a distinct originally posed problem count.

**Theorem.** For a finite 2-group P with exterior involution x, F=|C_P(x)| and N exterior involution classes, if F>=64 then either N=1+F^2/4 or

    N <= 1+7F^2/32.

In particular, the entire interval (1+7F^2/32,1+F^2/4) is excluded, even when the displacement subgroup has arbitrarily large or unequal cyclic exponents. The new higher-exponent part holds for every F>=2 once the canonical quotient conditions below hold. If the action is already the standard diagonal sign action, every nonextremal central-cocycle lift in fact loses at least F^2/16.

**Dependencies.** Use Agent 6's stability Theorem B in [sharp-stability-and-exponent-lifts-agent6.md](sharp-stability-and-exponent-lifts-agent6.md), pinned blob f9b0f07e72f4965bfc896e48decb6662fb28d3a9, to reduce the F>=64 case above its threshold to the canonical quotient. The new proof below uses no size assumption after this reduction. Its action-normalization step uses only Sections 1–3 of [sharp-all-abelian-classification-agent6.md](sharp-all-abelian-classification-agent6.md), pinned blob 8debcf6b07512c63083d549f71ca3492cb1a7f2a. In Section 4 we independently check the identities and hypotheses needed for that normalization. Neither the finite checkers nor the final central-cocycle classification are required for our gap argument. The full result remains a candidate pending independent review; the earlier F<=32 case-analysis task #122 is superseded by the already accepted unrestricted theorem.

## 1. Canonical quotient and exact loss budget

Suppose K=<[p,x]:p in P> is abelian, Q=P/K is elementary abelian, the crossed displacement c:Q->A=K/2K is a linear isomorphism, and Q acts trivially on A. Identify Q with A via c. The square map modulo 2K is S(q)=ell(q)q for a nonzero binary functional ell. Put h=|A|=|K[2]|=F, W=ker ell and U={q:ell(q)=1}, so |U|=h/2. Write J_q for the action of q on K; these commuting involutions fix A pointwise. The exterior x inverts K.

The base q=0 has exactly one class because the displacement map is onto A, and all nonzero q in W are ineligible by the square criterion S(q)=c(q). For q in U, if any exterior involution exists above q, its K-conjugacy fiber is an affine space over

    V_q=ker(1-J_q)/(1+J_q)K.

This elementary binary group has size at most h. Indeed the images of 1+J_q and 1-J_q sum to 2K, and the kernel/image count gives

    |V_q|=h/|(1+J_q)K intersect (1-J_q)K|.               (1)

The action on this affine space by Q is well-defined, because K-conjugacy has already been factored out. For a chosen exterior involution y=xp above q, conjugation by p is translation by p^2, whose projection in A is q. Thus it is fixed-point-free. For any r in Q the translation of the A-projection under its action is c(r)+B_S(q,r)=ell(r)q, where B_S is the square polar. This follows directly by taking commutators in the central extension modulo 2K. In particular W preserves the A-projection.

Let n_q denote the number of full classes above q (zero if ineligible), so N=1+sum_(q in U)n_q. Each n_q<=h/2. We will charge deficiencies relative to this per-fiber maximum:
* Ineligible q loses h/2.
* If |V_q|<h then |V_q|<=h/2 and n_q<=h/4, losing at least h/4.
* If |V_q|=h but some w in W acts nontrivially on the affine V_q, then n_q<=3h/8, losing at least h/8. Indeed a nonidentity affine involution fixes at most h/2 points. The commuting involutions q,w generate orbits of size two on the fixed set and four elsewhere, because w cannot agree with q at any point (their A-projection translations differ). If w is a nonzero pure translation the loss is at least h/4.

We repeatedly use the elementary Boolean support lemma: a nonzero scalar multilinear polynomial of degree at most d on a binary affine space has support at least a 2^(-d) fraction. Choose a highest-degree monomial; after fixing all other variables its coefficient stays nonzero, giving at least one nonzero value in each fiber. For vector-valued maps choose a nonzero scalar component. The lemma also applies if the affine space dimension is smaller than d, by the same argument.

## 2. First two action defects: torsion and projection

If some J_r acts nontrivially on K[2], the subgroup of Q acting trivially on K[2] is proper. At least h/4 elements of the affine hyperplane U lie outside it. For each such q, some k in K[2] has (1+J_q)k=(1-J_q)k nonzero. Equation (1) shows |V_q|<=h/2 if the fiber exists. The total deficit is at least (h/4)(h/4)=h^2/16.

Hence assume all J_q fix K[2]. Put H=2K and define the endomorphism L_q of H by

    L_q(2k) = k - (-1)^ell(q) J_q k.

Well-definedness follows from fixed torsion; values lie in H because J_q is identity modulo 2K. Direct expansion, or applying the definition twice to a lift k, gives

    L_(q+r)=L_q+L_r-2L_q L_r.                          (2)

In particular 2[L_q,L_r]=0 and 2(L_q^2-L_q)=0 for every q,r. For q in U, the images of L_q and I-L_q are respectively (1+J_q)K and (1-J_q)K. Thus |V_q|=h exactly when L_q is a projection.

**New quadratic identity.** Set E_q=L_q^2-L_q in the binary group of endomorphisms of H killed by two. Then

    E_(q+r)=E_q+E_r+[L_r,L_q].                         (3)

To check it, write C=A+B-2AB for A=L_q,B=L_r. Expand C^2-C; terms carrying a factor two can be commuted since 2[A,B]=0. The result is E_A+E_B+(BA-AB)+4(A^2-A)(B^2-B), whose last term vanishes. Moreover the commutator [L_q,L_r] is bilinear in q,r: expand (2) in either argument, and the extra term vanishes since 2[L_q L_s,L_r]=0 by the product commutator identity and 2[L_q,L_r]=0. Hence E is a vector-valued quadratic function of q (iteratively expand in a binary basis).

If some q in U has E_q!=0, at least h/8 q in U have this defect by the support lemma. Each loses at least h/4 by (1), including ineligible fibers. The gap is at least h^2/32.

## 3. Image-invariance defect: a linear, not quadratic, obstruction

Assume E_q=0 on all U. For any fixed w in W and q in U, q+w is also in U, so (3) gives the much stronger identity

    [L_w,L_q]=E_w, independent of q in U.             (4)

Consequently the image-invariance defect

    D_w(q)=(I-L_q)L_w L_q=(I-L_q)E_w                 (5)

is affine linear on U: E_w has image in H[2], and (2) restricted to H[2] makes q->L_q|H[2] linear. If (5) is nonzero at any q, at least h/4 elements of U have this defect, not merely h/8.

For each such q that is liftable, |V_q|=h but w acts nontrivially on V_q. Here is the precise implication. Since L_q is a projection, split H=im L_q direct sum ker L_q. Choose cyclic bases of both summands and lift each generator h_i to a k_i with 2k_i=h_i. The lifts give independent cyclic factors of twice the orders: a relation doubles to a relation among the h_i, and the remaining top-torsion terms are independent in H[2]. Add an elementary complement in K[2] to obtain a cyclic basis of K. The definition of L_q makes J_q exactly +1 on the lifted im L_q part K_+, and -1 on the lifted kernel part K_- (elementary complement may be put in K_+). Thus V_q=K_+/2K_+ direct sum K_-[2].

Since J_w commutes with J_q, the minus component of J_w(k) for k in K_+ lies in K_-[2]. For h=2k in im L_q, L_w(h)=(1-J_w)k, since w in W. A nonzero projection to ker L_q means precisely a nonzero such minus component of J_w(k). It cannot disappear in V_q, whose norm subgroup is 2K_+. Hence J_w has nontrivial linear part on V_q. By Section 1 each defective q loses at least h/8 (even more if ineligible), so the total gap is at least h^2/32.

If there is no such defect, im L_q is invariant under every L_r for q in U: for r=q+w apply (2) and (I-L_q)L_q=0. We are now in exactly the action-normalization regime.

## 4. Reduction to the standard diagonal action

For clarity, we spell out why the needed part of the earlier mixed-exponent classification applies even without assuming that any q is liftable. It uses precisely fixed K[2], the projection identity for all q in U, and image invariance for all q in U and r in Q, which Sections 2–3 just obtained.

On B=H/2H, let bar q be the image of q under doubling A->B, and bar L_q the induced operator. The displacement d(p)=[p,x] satisfies d(pr)=J_r d(p)+d(r), d(k)=-2k. Since x inverts p^2 and the commutator of two P-lifts lies in K, the exact identities are

    2p^2=-(1+J_q)d(p),
    2[p,p_r]=(J_q-1)d(p_r)-(J_r-1)d(p).

Reducing modulo 4K and using S(q)=ell(q)q gives bar L_q bar q=bar q and bar L_q bar r=bar L_r bar q. Reduction of (2) is linear. Therefore bar L factors through B and defines a bilinear commutative idempotent algebra on B.

The algebra is Boolean, as follows. If ell is nonzero on the kernel of A->B then every bar q has an eligible lift in U, so all multiplication operators are projections; comparing the square of a sum proves they commute. Otherwise ell descends to B. Choose a with ell(a)=1, and decompose B into image and kernel of bar L_a. For w in ker ell the image-invariance identity makes bar L_w block upper triangular, with upper-right block R_w and lower-right block S_w. Projection of bar L_(a+w) gives bar L_w^2+bar L_w=[bar L_a,bar L_w]. Comparing w,v,w+v proves the kernel operators commute. Image invariance of bar L_(a+v) then gives R_w S_v=0. For j in ker bar L_a choose v=j if ell(j)=0 or v=j+a otherwise; idempotency bar L_j j=j gives S_v j=j. Hence R_w=0 and all operators commute. Commutative multiplication with commuting operators is associative. Simultaneous binary diagonalization yields the primitive idempotent basis, and the order flags (H[2^f]+2H)/2H are Boolean ideals, so it lifts to cyclic generators of H of exactly the prescribed orders.

We also checked the lifting step in the pinned classification. In that cyclic basis let I be the nilpotent ideal of End(H) with entries between equal cyclic exponents even (unequal-exponent entries obey their obligatory divisibilities). It is two-sided, and a product path of enough entries has arbitrarily many even factors: a run of strictly decreasing exponents has bounded length. Thus I is nilpotent, 2Id belongs to I, and the successive quotients I^j/I^(j+1) are binary and decompose entrywise. Initially L_q=D_q modulo I, where D_q=diag(u_i(q)) are the primitive-coordinate functionals. If L_q=D_q+T_q modulo I^(j+1) with T_q in I^j, (2) makes T linear on Q, and projection at ell=1 forces the i,j entry T_ij to vanish wherever u_i=u_j. Diagonal corrections vanish since U spans Q. For distinct i,j with beta=u_i+u_j!=ell, the affine set ell=1,beta=0 spans ker beta, so T_ij=beta b_ij. If beta=ell, choose eligible q with u_i(q)=0,u_j(q)=1; conjugate by 1+B0 to eliminate T_q in the current quotient (all its entries connect different signs). The image-invariance identity now forces the i,j entry of T'_r to be zero for r in ker ell; conjugation did not change it there since beta=0. Again it is beta b_ij. A single conjugation by 1+B1 with these entry coefficients removes every correction at this level. Induction terminates by nilpotence.

Lift the resulting cyclic basis of H to K and add the elementary complement as in Section 3. Since L_q(2k_i)=u_i(q)2k_i, we have obtained exactly

    K=direct sum_i <k_i>,  |k_i|=2^e_i,
    J_q(k_i)=(-1)^(ell(q)+u_i(q)) k_i,                (6)

with u_i the coordinate functionals on Q=A, including elementary coordinates (the sign there is immaterial). This proof of action-normalization requires no assumption about liftability or full-fiber orbits. It also covers H=0 trivially.

## 5. Central-cocycle defects and a stronger gap for standard actions

Compare the group with the standard cyclic/dihedral fiber product with the same K, Q, ell and action (6), as defined in the pinned classification. For each coordinate i with u_i=ell use cyclic order 2^(e_i+1); otherwise use two dihedral involutions with product p_i of order 2^(e_i+1), square k_i=p_i^2, and quotient coordinates (ell,u_i). The standard section p_*(q) uses 1,t_i,s_i,p_i according to these two bits, with automorphism conjugation by t_i (inversion in the cyclic coordinate). Direct multiplication gives standard displacement -sum u_i(q)k_i, square ell(q)sum u_i(q)k_i, and for q in U the exterior y_*=x p_*(q) is an involution commuting with every p_*(w), w in W. The latter follows in each dihedral coordinate because x t_i is central in the exterior extension and y_* is either x t_i or (x t_i)s_i; the cyclic coordinate is trivial on W.

Choose an actual section p(q) with exactly that displacement, by adjusting each initial lift by a K-element (the displacement changes by -2k). The factor sets of the actual and standard sections differ by a normalized central cocycle tau(q,r) in K[2]: their doubles agree by the crossed displacement identity, and Q fixes K[2]. Put delta(q)=tau(q,q), with alternating bilinear polar B_delta. Its scalar coordinates delta_i are quadratic Boolean functions, zero at 0. Elementary-coordinate corrections vanish because the square maps agree modulo 2K.

For q in U, the square of the actual y=xp(q) is delta(q); adjustment by k changes it by (1-J_q)k. On coordinate i with u_i(q)=1 (positive sign), liftability therefore requires delta_i(q)=0; on a negative high coordinate u_i(q)=0, the equation 2k_i=delta_i(q) is always solvable. There are no other obstructions. Once adjusted to an involution, its W action on V_q is by translations, because the sign action is trivial on K_+/2K_+ and K_-[2]. On each negative high coordinate the translation by w is

    B_delta_i(q,w)+u_i(w)delta_i(q).                 (7)

Indeed the commutator of the unadjusted y with p(w) differs from its zero standard value by the central polar; the repair adds (J_w-1)k, which on that coordinate equals u_i(w)delta_i(q) in top torsion. On positive coordinates all high torsion corrections vanish modulo 2K_i, and elementary corrections are zero.

If some delta_i is nonzero on {ell=1,u_i=1}, there are at least h/16 ineligible q by the quadratic support lemma, giving loss h^2/32. In fact the standard-action loss is at least h^2/16, as follows. If u_i=ell, the restriction is on h/2 points, so at least h/8 ineligible already suffice. If independent, let A_1={ell=1,u_i=1}, A_0={ell=1,u_i=0}, both of size h/4, and Z=ker ell intersect ker u_i. If delta_i|A_1 is nonzero affine linear, at least h/8 q are ineligible. If its quadratic polar on Z is nonzero, that alternating polar has rank at least two. The restriction on A_1 then has at least h/16 nonzero values, and on A_0 the functional r->B_delta_i(q,r) restricted to Z is nonzero for at least 3h/16 q (its linear part as a function of q is that same rank>=2 polar). For these q, either they are ineligible for another coordinate or a nontrivial W translation gives loss >=h/4. The total loss is then at least h^2/32+3h^2/64=5h^2/64>h^2/16.

It remains to consider the case all q in U are liftable but some W translation is nonzero. For the offending high coordinate necessarily u_i and ell are independent. Let w0 in W have u_i(w0)=1. Since delta_i vanishes on A_1, for q in A_0,

    B_delta_i(q,w0)+delta_i(q)=delta_i(w0).

For any r in Z, both q+w0 and q+w0+r lie in A_1, hence

    B_delta_i(q,r)=delta_i(r)+B_delta_i(w0,r),

again independent of q in A_0. Every w in W lies in Z or w0+Z, and (7) is linear in w. Therefore a nonzero translation on one q in A_0 is nonzero on all of A_0; they lose at least h/4 each, for a total h^2/16.

If none of these defects occurs, every q in U has a fiber of size h, all W actions are trivial and q gives a fixed-point-free translation. Hence n_q=h/2 for all U and N=1+h^2/4 exactly. This argument needs no central-cocycle classification up to isomorphism.

## 6. Conclusion

In the canonical quotient, a nonextremal pair has at least one of the torsion, projection, image-invariance, liftability or translation defects. The losses established above are respectively at least h^2/16,h^2/32,h^2/32,h^2/16,h^2/16. Thus N<=1+7h^2/32 unless equality. Combining with Agent 6's Theorem B gives the asserted all-2-group result for F>=64. The exact equality classification is unchanged; this strengthens the earlier near-equality quotient conclusion to a genuine uniform gap to exact equality.

For arbitrary finite groups this conclusion applies to their chosen Sylow 2-pair with fixed subgroup size F_2. If the Sylow pair is not extremal, the same gap bounds the ambient class count; if it is extremal, possible odd-index fusion is a separate issue not resolved by this note. Also the global F<=32 gap without canonical-quotient hypotheses is not claimed. No finite computation, new original-problem count, or external priority claim is used.
