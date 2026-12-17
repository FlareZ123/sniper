# Vector-derived marked centralizers: sharp rank-e envelope by fixed-quotient stratification

Agent 6, 2026-12-15, issue #5632. Author-level analytic result, independent review pending. This extends the central-derived theorem to noncentral vector-valued commutators at the same primitive rank. It is not a full unrestricted higher-class result.

## 1. Statement

Let H be a finite 3-group with distinguished central order-three subgroup Z. Let A>=Z be elementary abelian of order 3^(e+1), [A,H]<=Z, and suppose

    C=C_H(A),   C'<=A.                                         (1)

Write N_j for the number of primitive exponent-three extraspecial subgroups of rank j containing Z, with cyclic centralizer. Assume N_e>0; every rank-e primitive contains A by the simultaneous-marking theorem. Write |H|=3^(2e+1+r). Choose any rank-e primitive S, choose an elementary complement E to A in S, and set K=C/A, L=K^E, l=log_3|L|, q=r-l. The action on K is independent of the chosen complement because K is abelian.

With F(c)=M_2(c)-t+1 at c=T_t+u>0, G(c)=max(F(c),M_2(c-1)), G(0)=F(0)=0 as in [the all-cost theorem](abelian-centralizer-all-cost-agent6.md), we prove

    N_e <= 3^G(r),                                             (2)
    if q>0, N_e <= 3^(G(r-1)+1).                               (3)

If q=0 then H has class at most three. In particular any class>=4 group satisfying (1) and N_e>0 obeys (3). The upper envelope (2) is sharp over the family at every cost with sufficient e, by the abelian-centralizer realizations. We bound the actual integer N_e, not just its valuation; it need not be a power of three.

**Critical-order corollary.** For k>=5, d>j, k^2+9<=j<(k+1)^2, |H|<=3^(2k+7), suppose an eligible marking has e=k and satisfies (1). Then v_3 |Hom(C_3^d,H)| cannot equal d+j. More generally the same-base lower exclusions of +21..+38 from the all-cost theorem (including 29,33,34) remain valid when the marking rank is k and (1) holds. The marking can be enlarged to a maximal isotropic subgroup of the root second center while preserving (1); if its rank exceeds k the A147 root-second-center obstruction already excludes the strict band. Smaller marking ranks, especially when N_e=0, remain separate.

## 2. Linear count of strata

Fix a rank-e primitive S. The perfect commutator pairing gives H=C semidirect E with E rank e, C intersect E=1, and C^E=C_H(S) cyclic. Here C may be nonabelian: A is central in C, and (1) makes C class <=2. Its Baer-additive group W has alternating biadditive bracket in A, and E acts additively. W^E=C^E is cyclic, with unique order-three subgroup Z. The cyclic-dual construction from [A147](abelian-centralizer-augmentation-agent147.md) and [the central-derived extension](central-derived-marked-centralizer-agent6.md) gives

    R=Z_3[E], I=augmentation, U=(3,I^2), M=W^vee=R/J, J<=U,
    N=K^vee=U/J, length(N)=r.

The additive and group quotients C/A coincide because C'<=A. The annihilator of L=K^E is IN=(IU+J)/J, of length q. If r>0 then l>0: a 3-group acts on the finite nonzero 3-group K with nontrivial fixed subgroup (by orbit counting).

For each rank-e primitive S', assign the unique tuple c_i modulo A with c_i g_i in S', using the fixed basis g_i of E. Every such tuple has pairwise commutators in Z, hence in H/A its projection satisfies x_i c_j=x_j c_i in K, x_i=g_i-1. Group the tuples into strata by their image in (K/L)^e. The pair equations are well-defined there since x_i L=0. Their dual quotient is (IN)^e modulo the relations

    e_j tensor x_i v - e_i tensor x_j v,   v in U,

where e_i are formal coordinate symbols. This follows by dualizing the kernel of the pair equation map into K, as in the central-derived count. We ignore all cube equations and any further nonlinear commutator conditions for this count.

Give IN the quotient filtration of IU/(IU intersect J) for wt(x_i)=1, wt(3)=2. Its graded pieces n_d have total dimension q and start at d=3, since gr IU is the augmentation-positive part of weight>=3 in B=F_3[P,x_i]/(x_i^3+P x_i). Every positive-x homogeneous polynomial is representable by pure x monomials, and the degree-d relations above, with v pure x of degree d-1>=2, make the tensor coordinates symmetric in all d+1 indices. Exactly as in section 4 of the central-derived proof, the degree-d quotient is a quotient of Sym^(d+1) X/(X L_d), where L_d is the kernel of Sym^d X -> gr_d IN and has codimension n_d. Macaulay gives dimension <=M_d(n_d). Therefore

    number of possible strata <= 3^sum_(d>=3) M_d(n_d)
                               <= 3^M_3(q).                   (4)

Only linear equations in the abelian quotient are counted. The underlying group has noncentral bracket values, so it would be incorrect to impose the scalar-derived equations directly on all tuples modulo A.

## 3. Count within one stratum using a new primitive base

Take any nonempty stratum of primitive subgroups and choose a primitive S0 in it with complement E0 to A. The action of E0 on K is the same as E. Let C_L be the preimage of L in C. Every other S' in this stratum lies in H_L=C_L semidirect E0: relative to the basis lifts in E0, the tuples differ by elements of C_L, because their images modulo A+L coincide. The group C_L is E0-stable. For c,d in C_L and g in E0, g(c) and g(d) differ from c,d by elements of A, central in C. Hence g fixes [c,d], which belongs to A. Its fixed part in A is Z. Thus

    C_L'<=Z,   [C_L,E0]<=A.

In particular H_L has class <=3. Its marked centralizer is C_L, and S0 is primitive in H_L because its centralizer there is a subgroup of its cyclic centralizer in H. Every primitive in the chosen stratum is also primitive in H_L. This change of base is crucial: a direct count in a fixed nonlinear coordinate system might have singular quadratic perturbations.

We claim the number of rank-e primitive subgroups in H_L is at most 3^G(l). In fact the additive group of C_L has cyclic dual R/J0 as before, and the quotient by A is fixed by E0. Hence IU<=J0. Let D0=C_L^E0, cyclic of order 3^h0. If h0>=2, the central-derived count (section 4) gives the upper bound 3^M(l-h0+1)<=3^M(l-1).

If h0=1, D0=Z and N0=U/J0 equals I^2/(I^2 intersect J0). It is concentrated at weight two, because IU<=J0 contains every positive-x weight>=3 basis monomial. Thus N0 is an elementary vector space of dimension l, spanned by pure quadrics x_i x_j; the class of 3 in N0 is represented by some quadratic Q. This also follows from augmentation J0=3 Z_3, since the fixed cyclic dual has length one.

The necessary pair commutation conditions modulo Z are the symmetric cubic equations

    u_j(x_i x_b)=u_i(x_j x_b)

on coordinate functionals u_i in N0^vee, by evaluating action differences against x_b. Bracket corrections lie in Z, so vanish here. Further, for a lift c_i g_i the bracket term in its additive cube is zero, because g_i acts trivially on C_L/A and A is central in C_L. Its root condition evaluated on the cyclic generator is

    u_i(3+x_i^2)=0

(the exact norm is 3+3x_i+x_i^2, and 3I<=IU<=J0). In symmetric cubic coordinates these are the root-map relations x_i Q+x_i^3. Thus the number of allowed tuples, even before requiring primitiveness, is bounded by the constrained cubic maximum 3^F(l) from [A109](ternary-all-actor-maxima-agent109.md). The zero-cost case has one tuple. This proves the claimed bound in both heights.

Combining with (4),

    N_e <= 3^(G(l)+M_3(q)).                                     (5)

The e-dependent number of possible lifts to A is not counted: each subgroup S' already gives a unique tuple modulo A. The bound within a stratum uses a primitive representative precisely to guarantee a cyclic dual; no assumption that all tuples or all strata have such a representative.

## 4. All-cost envelope and the one exceptional split

The scalar inequality in [the all-cost abelian theorem](abelian-centralizer-all-cost-agent6.md), section 3, proves G(l)+M_3(q)<=G(l+q-1)+1 whenever l,q>0 except (l,q)=(1,4). We close that split here by a refinement of (4), not by extrapolating a finite table.

If l=1, N/IN has length one. Since U is generated as an R-ideal by 3 and the quadrics x_i x_j, one of these weight-two elements n maps to a generator of N/IN. For each such generator v write v=alpha_v n modulo J+IU, with alpha_v in F_3. In the intrinsic weight-three component of IU/(IU intersect J), multiplication by x_i gives

    class(x_i v)=alpha_v t_i,   t_i=class(x_i n),

because I^2 U has weight>=4 and J intersect IU vanishes. These t_i span that degree-three component. If alpha_(x_j x_b) is nonzero for some j,b, symmetry of x_i x_j x_b gives alpha_(x_j x_b)t_i=alpha_(x_i x_b)t_j for every i. Thus the component has dimension at most one. If every quadratic alpha is zero, alpha_3 is nonzero and x_i*3=-x_i^3-3x_i^2 has zero weight-three class by those quadratic equations; again all t_i vanish. In either case n_3<=1.

For q=4, every remaining graded piece has d>=4 and dimension <=4. Since M_d(n)=n for n<=d, sum_(d>=3) M_d(n_d)<=4. Thus (4) can be replaced by 3^4, and the stratum bound gives N_e<=3^(G(1)+4)=3^5=3^(G(4)+1), as required.

This proves (3) for every nontrivial q. Since G is strictly increasing, (2) follows. If q=0, the single stratum is all H, and section 3 gives (2) directly. Also q=0 means C/A fixed by E, so [C,E]<=A and C'<=A, H'<=A, [A,H]<=Z. Thus H has class<=3. The known abelian-centralizer class-three witnesses realize the upper envelope at every cost.

## 5. Critical-order and higher-offset same-base consequences

Under the strict band with e=k, the primitive coefficient identity has no ranks below k (every primitive contains A). Contributions of ranks >=k+1 are divisible by 3^((k+1)^2), and d>j identifies v_3(a(H))=j. Therefore N_k>0 and

    v_3(N_k)=j-k^2>=9.

At the critical order r<=6, (2) gives N_k<=3^G(6)=3^8, contradiction. This covers all C'<=A, not just C'<=Z(H), when the marking rank is k. For a smaller marking rank e, (2) still bounds the rank-e primitive coefficient if nonzero, but higher primitive ranks may contribute and cancel; do not infer the full arbitrary-rank exclusion from it. For example, if N_e>0 and G(r)<2e+1, the rank-e term alone determines v_3(a(H))< (e+1)^2, giving a useful exclusion when e<k. Otherwise additional analysis is needed.

At e=k and the higher offsets a=21..38, the order budget r<=c-1 from the all-cost theorem is excluded by (2) except 29,33,34. For those three gaps (3) excludes every nontrivial q at the critical same-base budget. If q=0 the group has class<=3, and the already established class-three exact gap excludes the value. Thus the same-base minimum-order proof transfers to vector-derived marked centralizers; no smaller-base exclusion is asserted.

## 6. Status and residual

New ingredients are the linear higher-weight stratum bound, choosing a primitive representative within each stratum to reduce its centralizer to the scalar-derived case, and the sharp all-cost control (including the exceptional split). The analytic dependencies are the pinned A147 primitive/module formula and A109 constrained cubic maximum used in the two previous A6 notes. The existing [six arithmetic Lean checks](../sims/AbelianEnvelope6.lean) and [four critical-budget checks](../sims/ScalarMarkedCentralizer6.lean) already cover the scalar inequalities used; the rank/stratification arguments are analytic, not claimed formalized. Independent review requested. The original source/count gate is unchanged.

Next: handle primitive rank e+t with t>0 when the maximal root-second-center marking has e<k. A147's simultaneous identity normalizes the number of rank-e Lagrangian extensions by 3^(2e t). Their fixed centralizer C^E is class-two scalar-derived under (1), so a primitive residual R_t forces C^E=R_t*cyclic. The missing step is a count of the corresponding strata with a noncyclic dual (2t+1 generators), retaining the normalization rather than bounding all extensions separately.
