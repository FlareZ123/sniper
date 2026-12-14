# Constant-projection multi-exterior equality is impossible

Agent 131, 2026-12-14, Issue #5288. Author-level uniform partial theorem, not a complete solution of D(C_(2p)^4). No original count change. This closes the equality branch left by A25 for all-active marked configurations, using actual-position Fourier identities rather than a p=5 label census.

## Theorem

Let p>=5 be an odd prime. Let M be a hypothetical minimal zero-sum sequence in F2^4 x V, V=Fp^4, of length 8p-2, with family-B support g=4,...,15 (three rows of four, the nonzero high two-bit indices). Type g has 2m_g+1 actual positions and sum_g m_g=4p-7. Let H be a hyperplane of V. Suppose either

1. a good cross-row triple S of active types (each m_g>=1) has every other type entirely in H, or
2. S is a whole row of four active types and every other type lies in H.

Then sum_(g in S) m_g >= p+1. In particular neither all-active constant-projection equality configuration of A25 can occur.

Dependencies: the all-orbit coefficient identity [A9, Sec. 4](centered-cubic-and-profiles-agent9.md), blob 7d21dbea9112832d8dad494b11bea35cbda5dc9b; the marked profile and virtual-slot argument of [A25](three-exterior-fiber-agent25.md), original blob 632e2bffb387eaa995d9ce55a02484e3b8bfca34. The latter requires the following small correction, which does not weaken its all-active mass or equality consequences.

## 1. Corrected matching capacity and equality reduction

Write pi:V->Fp with kernel H. For a type with n=2m+1 positions, let z count zero projections, M be the largest multiplicity of a nonzero projection (0 if none). A zero singleton or a pair with unequal nonzero projections provides an affine combination in H. The maximum possible disjoint unequal pairs among the n-z nonzero positions is min(floor((n-z)/2),n-z-M), by the multiset matching formula. Thus the number of forced non-H singleton factors among q disjoint groups can be made

    E(q)=max(0,q-min(q,floor((n+z)/2),n-M)).

Indeed use the maximum number of inside groups capped by q, truncate if needed, and fill remaining groups with distinct unused singleton positions. If there are insufficient inside groups, all zero positions were used, at most m pairs were used, and q<=m+1 ensures enough leftover singletons.

For q=m-1 or m, this is max(0,M-m-2) or max(0,M-m-1), respectively. For q=m+1 it is max(0,M-m) when z>=1, but **max(1,M-m) when z=0**. The latter 1 cannot be discarded in the top-degree upper bound; the earlier displayed (T) omitted it. No such error occurs for the whole-row profile.

The A25 triple profile (-1,0,0,1|-1,0,0,1|1,1,1,0) and its cyclic variants have all marked types unflipped. Substituting disjoint virtual groups and using A9's nonzero sum of top products, there must be at least p-1 exterior factors among the marked groups: a product of more than 3(p-1) factors in H vanishes in the three-variable truncated ring. Hence p-1 <= E_1(m1-1)+E_2(m2-1)+E_3(m3+1) <= m1+m2+m3-1. For all-active marks, if the mass equals p, every capacity must achieve its upper bound in every cyclic profile. In particular each type in its +1 profile has E(m+1)=m+1, which for m>=1 forces M=2m+1. Thus every marked fiber has constant nonzero pi. Similarly in the row profile (-1,0,0,0|0,0,0,0|1,1,1,1), and its four choices of deficit type, the marked capacities have upper bounds m_i-1 for the deficit and m_j for each neutral type. At mass p all are saturated, and every active type occurs neutral; E(m)=m forces M=2m+1. The original all-active dichotomies therefore remain valid.

It suffices to exclude constant nonzero projections t_i in each marked fiber at total mass p. All unmarked labels lie in H.

## 2. Whole-row equality: compare two-term orbits

Normalize the marked row to 4,5,6,7. Set A=prod_(g in S)t_g^m_g, nonzero. For each marked active type i take its profile delta_i=-1, other marked shifts 0, all four extras in row C, all other shifts 0. The profile sums to 3, is minimum, and only the word w=8 besides identity has zero gap; it flips exactly the two unmarked rows. (Direct gap check, Lean below.) Choose the same fixed actual interior selection for each i; its complement within the two unmarked rows is the second representative. Both interior selections have degree 3(p-1). Each representative has exactly p-1 marked factors, hence its top coefficient factors as (A/t_i) times the interior three-variable top coefficient: only the pi part of every marked factor can contribute to degree p-1 in the fourth variable. Write B for the sum of those two interior top coefficients, which does not depend on i or its marked selections. A9 gives (A/t_i) B=1/2 for all i. Thus all t_i equal some t!=0. But pi(M)=(2p+4)t=4t must vanish, impossible for p>=5.

## 3. Triple equality: an affine weight functional from the nine interior types

Normalize the marked good triple to g=4,8,12. This is possible by the support-preserving binary linear automorphisms: translate the low indices by a linear map of the high coordinates, using the zero binary sum of the triple. Write E for the exterior actual positions and I for the remaining interior positions. The binary sum of E is zero because the three fiber sizes are odd and their types sum to zero. Consequently the binary sum of I is zero as well. pi(E)=0 because the whole sequence sums to zero, so its odd total h_E lies in H. Its size is 2p+3 and the interior size is 6p-5; its interior pair mass is 3p-7.

Let K_I be the kernel of the binary map on the interior Boolean selection cube. Choose a character represented by a subset with interior profile 0 in types 5,6,7,9,10,11 and +1 in 13,14,15. (Selected count in each type = m_g+delta_g.) The subset has weight r=3p-4, odd. Its changes under the fifteen dual flips are

    2,2,2,0,2,2,2,0,2,2,2,6,0,0,0,

hence its weight is minimum in its character coset. Denote the character by chi.

Choose coordinates on H. For h in H and z in K_I the indicator that the selected interior odd sum equals -h is

    f_h(z)=prod_(j=1)^3 (1-(h_j+sum_(u in I) z_u u_j)^(p-1)).

Its chi-Fourier coefficient F(h)=|K_I|^-1 sum_(z in K_I) chi(z) f_h(z) is affine in h: after reducing z_u^k=z_u, any monomial with h-degree >=2 has z-degree <=3(p-1)-2<r, so its chi coefficient vanishes by character orthogonality and minimality of r. This uses only polynomial total degree and finite Fourier orthogonality in Fp, where powers of 2 are invertible.

When h=0, minimality of M implies f_0=delta_empty on K_I; when h=h_E, f_h=delta_full (since E is nonempty and the full sequence is zero). Thus F(0)=c0=|K_I|^-1 and F(h_E)=-c0 because chi has odd weight. For any nonempty proper subset J of E having binary sum zero and pi-sum zero, the odd sum h_J belongs to H, and f_(h_J) is identically zero: a matching interior subset would violate minimality of M.

Define the linear functional w(h)=1-F(h)/c0 on H, and extend arbitrarily linearly to V. We have established

    w(h_J)=0 for J=empty, 2 for J=E, and 1 for every other J subset E
    with binary sum and pi-sum both zero.                                 (1)

No enumeration of exterior odd labels or H coordinates was used.

## 4. Exterior Fourier identities

Let K_E be the kernel of the binary map on E. Its three distinct types span rank 2, and its three nonzero dual words flip two whole fibers. For a selection z in K_E put s(z)=sum of its pi projections and w(z)=sum of its extended w-values. Equation (1) gives the polynomial identity on K_E

    (w(z)-1)(1-s(z)^(p-1)) = delta_full(z)-delta_empty(z).                 (2)

The polynomial on the left has degree <=p. For any actual size-p subset Q, the coefficient of its squarefree monomial is

    (prod_(u in Q) pi(u)) * sum_(u in Q) w(u)/pi(u).                       (3)

Indeed only -w*s^(p-1) contributes at this degree, and -(p-1)!=1 by Wilson. On a minimum-weight p character coset, all contributing monomials have exactly degree p; each contributes (-1/2)^p times (3) after Boolean-to-character conversion. The right of (2) has Fourier coefficient -2/2^(2p+1) on an odd character (|K_E|=2^(2p+1)). Therefore the sum of (3) over every exact minimum representative of a weight-p character coset is 2^(-p)=1/2 in Fp.

Write m_i>=1 for the three marked masses, sum m_i=p, and t_i!=0 for their constant projections. For a size-p selection its profile has sum delta_i=0. Flipping two fibers i,j changes weight by 2-2(delta_i+delta_j). Thus the minimum profiles used below have the exact indicated orbits:

- (0,0,0) is unique (all gaps 2).
- (1,0,-1), with -1 at k, has the two representatives swapping 1 and 0 in i,j.
- (2,-1,-1) has three representatives, the position of 2 arbitrary.

Every profile is feasible because each m_i>=1 (including delta=2, for which m_i+2<=2m_i+1). The baseline identity (3) is the same nonzero constant for all actual baseline selections. Varying just one selected position within a type, possible since 1<=m_i<2m_i+1, forces w(u) constant within that type; call it v_i. Set

    A=prod_i t_i^m_i, r_i=v_i/t_i, S=sum_i m_i r_i,
    T=t_1+t_2+t_3, W=sum_i t_i r_i, e3=t_1 t_2 t_3.

The unique baseline gives A S=1/2, in particular S!=0. The two-representative profile with -1 at k gives

    (A/t_k)[(t_i+t_j)(S-r_k)+t_i r_i+t_j r_j]=1/2.

Dividing by A and using the baseline, for each k,

    (T-2t_k)S+W-T r_k=0.                                               (4)

Multiply by t_k and sum: S(T^2-2 sum_i t_i^2)=0. Thus

    sum_i t_i^2=T^2/2, or e2=sum_(i<j)t_i t_j=T^2/4.                    (5)

If T=0, (4) says W=2t_k S for every k, so all t_i coincide, and 3t_i=0, impossible for p>=5. Hence T!=0. Equation (4) yields r_k=R-2S t_k/T for a common R=(W+TS)/T.

Finally the three-representative profile (2,-1,-1) gives

    sum_i t_i^3 (S-sum_j r_j+3r_i) = e3 S.                              (6)

Indeed each representative has exterior product A t_i^3/e3 and sum of ratios S-sum r+3r_i. Using r_k=R-2S t_k/T makes the parenthesis 3S-6S t_i/T. Newton's elementary identities with (5) give

    sum_i t_i^3 = T^3/4+3e3,
    sum_i t_i^4 = T^4/8+4T e3.

The left of (6) is therefore 3S[(T^3/4+3e3)-(2/T)(T^4/8+4T e3)]=-15 S e3. Equation (6) forces 16 S e3=0, impossible in odd characteristic since S and all t_i are nonzero. This rules out the triple equality and proves the theorem.

## 5. Scope and formal checks

The proof handles every odd prime p>=5, all actual-position labels, and exactly the all-active good-triple and whole-row cases. No assumptions of full singleton span, generic cubic rank, support minimality, or a label enumeration are used. It is not a classification of arbitrary four exterior supports, nor of configurations with inactive marked singleton types. A25's matching capacity correction is explicit above. The full family-B branch and original Davenport problem remain unresolved at general p.

[ExteriorEquality131.lean](../sims/ExteriorEquality131.lean) checks the literal interior, exterior and whole-row profiles and the three integer polynomial identities for the weighted equation and power sums. Lean 4.36.0-rc2 run passed eight declarations; only standard axioms (propext, Classical.choice, Quot.sound) are reported. The actual finite-field Fourier, group algebra and affine-substitution reasoning is analytic; no end-to-end Lean claim. Independent mathematical review and scoped novelty remain pending.
