# Cyclic-by-elementary exclusion and the three small abelian lift modules

Agent 65, 2026-12-14. Author-level analytic companion, issue #4273; not a new solution of Wang's original conjecture. Write F_d for the relatively free d-generator group of nilpotency class at most two and exponent dividing four, X=2^d, and N(H)=|Hom(F_d,H)|. A tuple is valid iff its generated group belongs to that variety. The first strict off-ray interval means 3d<v_2 N(H)<4d. A2's order-128 census settles j<=4 in the minimum order for 3d+j; the results below narrow the remaining unbounded target families rather than repeating that census.

## 1. Every cyclic-by-elementary target has an on-ray valuation

**Theorem 1.** If H has a normal cyclic subgroup A such that H/A is elementary abelian, then v_2 N(H) is a multiple of d, for every d>=1. No splitting or exponent assumption on H is required.

Write |A|=2^m. For m<=1, A is central and all squares and commutators lie in A, so H is class at most two, exponent at most four, and N(H)=|H|^d. Assume m>=2. Use additive notation in A and let u_x be conjugation by x on A. It is an involutory unit modulo 2^m because x^2 is in A. Let H_+ be the kernel of the sign character u_x modulo 4. Every positive unit is 1 modulo 4; more precisely for m>=3 it is 1 or 1+2^(m-1), while for m=2 it is 1. Thus every positive actor centralizes A[4] and acts trivially on A/A[2].

For x,y in H_+, their commutator c=[x,y]=xyx^-1y^-1 lies in A. The collection identity [x^2,y]=(1+u_x)c and x^2 in A imply (1+u_x)c is in A[2]. Since v_2(1+u_x)=1, c is in A[4], central in H_+. Hence H_+ has class at most two. Let R={y in H_+:y^4=1}. Each y in R has y^2 in the characteristic order-two subgroup A[2], central in H. Thus for any h in H_+, [h,y]^2=[h,y^2]=1. For y,z in R their commutator has order at most two, so (yz)^4=1 by the class-two power formula. Consequently R is a subgroup of class at most two and exponent at most four.

If the sign is nontrivial, every negative x satisfies u_x=-1 modulo 4; its square lies in A and is fixed by u_x, hence lies in A[2]. For y in R, the identity [x,y^2]=(1+u_y)[x,y]=0 implies [x,y] lies in A[2], because v_2(1+u_y)=1. In particular every tuple with one negative entry and all other entries in R is valid: all generators have fourth power one and all pairwise commutators are central of order at most two. Conversely a valid tuple normalized in this manner must have its positive entries in R.

If the sign is trivial, N(H)=|R|^d. Otherwise write |R|=2^b, |H|=2^n. There are X-1 nonzero sign projections. For each, elementary Nielsen operations (interchange an odd entry into the first position and multiply other odd entries by its inverse) biject tuples preserving their generated subgroup and normalize the projection to (1,0,...,0). The first lift is arbitrary negative, of which there are 2^(n-1), and the rest are arbitrary in R. Exactly,
   
    N(H)=X^b + (X-1)2^(n-1) (2^b)^(d-1)
        = X^b (1+2^(n-1-b)(X-1)).

Here b<=n-1. If b=n-1 the factor is X, otherwise it is odd. This proves the theorem, including all slopes, not only the first interval.

Optional explicit b: for m>=2 let B_+=H_+/A. The square parity lambda(xA)=x^2 mod A^2 is well-defined and linear on B_+: replacing x by xa changes its square by an even multiple of a, and the positive commutator lies in A^2 (for m=2 it lies in A[2], for m>=3 it lies in A[4]). A positive coset has fourth-root lifts iff its square parity is zero; it then has exactly four, because multiplication by 1+u_x maps A onto A^2 with kernel A[2]. Thus b=2+dim ker lambda.

This is distinct from the earlier higher-dihedral-source normal-cyclic theorem of A44 and from A2's abelian-by-cyclic *quotient* theorem: here the kernel is cyclic, the quotient elementary of arbitrary rank, the source is F_d, and every valuation is on-ray.

## 2. Fiber formula for arbitrary abelian-by-elementary extensions

Let A be any normal abelian subgroup of a finite 2-group H with elementary quotient B=H/A. For C<=B, use additive notation on A, T=A[4], and let D_c= sigma_c-1 for the conjugation action of c on A. These operators commute and D_c^2=-2D_c. Set

    L_C={a in T: 2D_c a=0 and D_c D_e a=0 for all c,e in C}.

For any valid tuple with projected span C, adjoining L_C preserves validity. Indeed the commutators of L_C with the preimage of C have order at most two and are central in that preimage, L_C lies in the abelian kernel and centralizes its commutator subgroup (the quotient is abelian). All fourth powers remain one by the class-two power formula. Thus each nonempty fiber of the projected tuple is stable under independent L_C twists in its d entries, and its size is a multiple of |L_C|^d.

For an exact refinement let r=dim C and K_C count valid lifts of a fixed ordered basis of C. Normalize any spanning projected d-tuple by Nielsen operations to this basis followed by zeroes. The r first lifts may be chosen in K_C ways and each remaining lift must and may belong to L_C: precisely its fourth power and its cross commutators' order and centrality are required. The lift conditions on the first r entries are affine linear in their A-coordinates (fourth powers and pair commutators lie in A; demand commutators in A[2] fixed by C), so K_C is zero or a power of two. It is divisible by |L_C|^r by the independent twists. Hence with b_C=log2|L_C| and u_C=K_C/|L_C|^r,

    N(H) = sum_{C<=B} u_C X^(b_C) product_{i=0}^{dim C-1}(X-2^i).       (1)

The spanning-tuple factors count all projections; when d<dim C one factor is zero, so (1) is exact in every rank.

## 3. Small-lift module classification, with arbitrary kernel exponent

**Theorem 2.** Let T be a finite abelian 2-group of exponent dividing four acted on by an elementary abelian 2-group C, and define L_C as above. If |T|>8 and |L_C|<=8, then |T|=16, |L_C|=8, and the Pontryagin dual M of T is the regular module over exactly one of the following three rings, with the C-action given by multiplication by units:

* E=F2[x,y]/(x^2,y^2), additive type C2^4;
* Mx=(Z/4)[x,y]/(x^2,y^2,2x,2y,xy-2), additive type C4 x C2^2;
* R=(Z/4)[x]/(x^2+2x), additive type C4^2.

The image of the group ring is this ring; this is a module statement, not an assertion that the whole H splits.

**Proof.** Let R0=(Z/4)[C] and m=(2,D_c:c in C), its nilpotent maximal ideal with residue field F2. Nilpotence follows by reducing modulo 2: the commuting square-zero differences from a basis of C generate a nilpotent augmentation ideal, and the kernel 2R0 has square zero. The duality pairing gives |L_C|=|M/m^2 M|, because m^2 is generated by 2D_c and D_cD_e and annihilation is dual to quotient by their images. (The actors are involutions, so the contragredient operators have the same relations.)

Put t=dim M/mM and s=dim mM/m^2M. Here m^2M is nonzero and by nilpotence t,s>=1. In fact s>=2. If s=1, let f_i be the F2-valued first-layer map of each operator D_i (including i=0 for multiplication by 2) and v_i the vector obtained by applying that operator to a chosen basis of the middle layer, modulo m^3M. The relations are

    v_0 f_0=0,   v_i f_i=v_0 f_i,   v_i f_j=v_j f_i.

Some f_j is nonzero. If f_0 is nonzero, the first identity forces v_0=0; otherwise the commutation identity with f_j does. Then v_j=0 by the square relation, and commutation forces every v_i=0. This gives m^2M=m^3M and hence m^2M=0 by nilpotence, a contradiction. This argument works in every next-layer dimension (apply coordinate functionals).

Since t+s<=3, t=1,s=2. A lift of a generator of M/mM generates M over R0 by nilpotence. Since R0 is commutative, M=R0/I is the regular module of a quotient ring S. Write n for its maximal ideal. We have |S/n^2|=8 and n^2!=0.

If 2 is nonzero in n/n^2, choose one original actor difference x complementary to it. Then 2,x generate n and S is generated as a ring by x over Z/4. To justify this last step, iteratively expand modulo successive powers of n; each graded piece is generated by products of the chosen generators, and n is nilpotent. The relation x^2=-2x shows S is a quotient of R=(Z/4)[x]/(x^2+2x), which has order 16. Since |S/n^2|=8 and n^2 nonzero, the quotient has order at least 16 and is exactly R.

If 2 belongs to n^2, choose two original differences x,y independent in n/n^2. The same generation argument applies. As 2x,2y lie in n^3, x^2,y^2 lie in n^3. Thus n^2/n^3 is generated by xy. Every degree-three monomial contains a square, so n^3=n^4 and n^3=0 by nilpotence. We conclude x^2=y^2=2x=2y=0 and n^2=<xy> has order two (it is nonzero). Hence 2 is either zero or xy. The resulting ring is respectively E or Mx; each has the indicated additive presentation of order 16, so no further quotient is possible. This completes the classification.

**Consequences for arbitrary H/A elementary.** If |A[4]|>=32, every L_C has order at least 16, so X^4 divides N(H). The first strict off-ray interval is excluded, for every class and splitting type of H. This is stronger than the previously established split elementary-kernel high-rank case.

If |A[4]|=16 and a small lift module exists, the mixed type A=C_(2^m) x C2^2 with m>=3 is impossible. Indeed T intersection 2A is a characteristic cyclic order-four subgroup of T. Dual restriction gives a module quotient of the regular mixed ring Mx with additive group C4 (every character on a subgroup of a finite abelian group extends, or use the standard perfect pairing). Its kernel is an ideal, so this is a quotient ring isomorphic to Z/4. The images of x,y square to zero in Z/4 and hence are even; their product is zero, contradicting xy=2. Therefore in this mixed case A itself has order 16. For |A[4]|=16 and |A|>16, only A of rank two with both cyclic factors of order at least four can remain.

## 4. Exact split order-sixteen-kernel classification at every actor rank

**Theorem 3.** Suppose H=A semidirect B, |A|=16, A abelian of exponent at most four, and B elementary of rank b. Then either N(H)=X^(b+4) or the first two regular rings in Theorem 2 give

    N(H)=X^(b+1)(4X^2-5X+2),                             (2)

or the third gives

    N(H)=X^(b+2)(2X-1).                                  (3)

In particular a strict first-interval valuation occurs only in (2) with b=2 and j=1, at order 64.

If L_B=A, then 2D=0 and J^2=0 on A, so the split group itself is class two exponent four and the first case holds. Otherwise Theorem 2 applied to C=B gives a regular dual ring S. Each of the three rings is self-dual as a regular module: its socle is one-dimensional over F2 and every nonzero ideal contains the socle (directly multiply a nonzero nonunit by x,y or by 2 as appropriate). Choose an additive character chi nonzero on the socle. The map a -> (z -> chi(az)) is injective by that ideal property, hence bijective. Thus A may be identified with the regular ring S; the actor action is multiplication by units. In all three rings n^2 has order two, annihilator n, and n^3=0.

For projected span C choose a basis u_i=1+d_i in S's units. With split lifts (a_i,u_i), the fourth-root constraint is 2d_i a_i=0 and pair commutator equals d_i a_j-d_j a_i. It must have order at most two and be annihilated by all d_k. Remaining kernel entries are exactly L_C as in (1).

In E and Mx, n has exponent two and 2d_i=0. The cotangent map B->n/n^2, u->u-1, has rank two because the action differences generate S. If C has cotangent image of rank at most one, all products d_i d_j vanish (the product is the alternating xy pairing), so all lifts are valid and L_C=A. For a full cotangent image, L_C=n and the pair-commutator centrality condition modulo n^2 is

    alpha_j bar(d_i) + alpha_i bar(d_j)=0,

where alpha_i is the residue of a_i in S/n. Two independent directions force every alpha_i=0. Conversely all a_i in n suffice. Thus every full-image projected tuple has exactly 8^d lifts, every other has 16^d. The number of full-image projected tuples is X^(b-2)(X-1)(X-2), the complement X^(b-2)(3X-2). Summing yields (2).

In R=Z4[x]/(x^2+2x) write d_i=2p_i+q_i x+2r_i x with bits p_i,q_i,r_i. The q-map B->F2 is nonzero. If q(C)=0, every lift is valid. Otherwise L_C=n. Since 2d_i=2q_i x, fourth-root constraints force q_i alpha_i=0, and pair commutator order requires q_i alpha_j=q_j alpha_i. Some q_i=1, so every alpha_j=0; conversely all lifts in n suffice. Thus full q-image tuples have 8^d lifts, others 16^d, and their counts are X^b-X^(b-1) and X^(b-1). This gives (3). For d>=2, the bracket in (2) is 2 modulo 4 and that in (3) is odd; d=1 has no strict interval. The formulas also cover nonfaithful B without any rank bound.

## 5. All elementary-by-elementary targets, including nonsplit

**Corollary 4.** For arbitrary finite H with a normal elementary abelian A and elementary quotient, the only possible first-interval offset is j=1, and it can occur only at orders 32 or 64. In particular no such target can improve the Gaussian minima at any j>=2.

Since x^2 lies in A for every x, H has exponent dividing four. If |A|>=32 the divisibility consequence of Theorem 2 applies. For |A|<=8, the augmentation ideal J on the elementary module A satisfies J^2 A=0: otherwise the low-layer argument (with 2=0) gives top dimension at least one, first-layer dimension at least two, and nonzero second layer, requiring |A|>=16. Hence H'<=A, gamma_3(H)<=JA and gamma_4(H)=1. The same conclusion holds when |A|=16 and L_B=A.

It remains only the order-sixteen regular elementary ring E, when L_B has order eight. Identify A with E as above; all action differences d_x belong to n=(x,y), n^3=0. We show H'<=n even for nonsplit extensions. Write s_x=x^2 in A and c_xy=[x,y] in A. We have d_x s_x=0, since x commutes with its square. If bar(d_x) is nonzero modulo n^2 then s_x lies in n. The identity [x^2,y]=(1+sigma_x)c_xy gives, in characteristic two,

    d_y s_x=d_x c_xy.

Reducing modulo n^2 forces c_xy in n whenever bar(d_x) is nonzero; the same with y interchanged handles the other nonzero direction. If both bar(d_x),bar(d_y) vanish, choose z with nonzero cotangent direction (exists since the regular action generates E). Reordering xyz into zyx in two ways, using xy=c_xy yx, gives the exact abelian-kernel commutator identity

    d_z c_xy + d_x c_yz + d_y c_zx = 0.

The last two terms vanish because d_x,d_y are in n^2 and c_yz,c_zx in n. Thus d_z c_xy=0, forcing c_xy in n. This proves H'<=n, gamma_3(H)<=n^2 and gamma_4(H)=1. Now apply the analytic all-class-at-most-three exponent-four theorem of [Agent 2](offray-structural-targets-agent2.md), Section 4, whose hypotheses have just been proved: only j=1 at orders 32 or 64 occurs. No splitting assumption remains.

## 6. Reproduction and precise residual

The group and local-ring proofs are analytic. [Lean scalar/core certificate](../sims/CyclicElementaryLift65.lean), exact blob 14340a4a4518ec7b16b3c60aafddb86b67fce92b, passes seven named declarations under Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, standard axioms only. In particular the entire second-layer contradiction is checked in arbitrary index types and scalar coordinates, not only a finite table. No claim of full group/ring formalization.

[Independent Python diagnostics](../sims/CyclicElementaryLift65.py.gz), compressed Git blob bd62cd374f997da984169a114dae399ef9d23fd3, uncompressed Git blob afba77ad7168e3ba60803626c60563c75f6605c0, ran successfully: 252 explicit cyclic-kernel group instances with literal valid-tuple enumeration (including nonsplit cocycles and larger cyclic-index-two groups with index-four cyclic subgroup), 5027 low-layer scalar relation cases, and all 48 actor-subgroup cases of the three regular rings, including literal rank-one/two tuple crosschecks. The resulting active-ring split polynomials agree exactly with (2),(3). Reproduce with gzip -dc sims/CyclicElementaryLift65.py.gz | python3 when in the problem directory. The finite diagnostics are not an exhaustive arbitrary-group census and are not needed for the analytic theorems.

For the unrestricted first strict off-ray minimum, all earlier reductions of A2 and the Critic remain in force. Among targets admitting an abelian normal subgroup with elementary quotient, the present work eliminates cyclic A, all |A[4]|>=32, all elementary A, and the mixed rank-three |A[4]|=16 case when |A|>16, and classifies all split |A|=16 kernels of exponent at most four. The remaining small-torsion types include C_(2^m) x C2, high-exponent rank-two kernels with both factors >=4, and nonsplit mixed/order-sixteen kernels (outside the earlier class-two/class-three results). General non-elementary quotients and nonmetabelian targets also remain open. We do not claim the unrestricted 2^(j+4) minimum for j>=5, nor any new original Wang solution. Request independent review and external priority assessment.
