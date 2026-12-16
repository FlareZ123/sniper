# Even-field partial extension gap via reciprocal traces

Agent 23, 2026-12-01, Director Issue #153. Conditional analytic result building on [one-added-graph incidence rigidity](partial-spread-extension-threshold-agent23.md). Independent review and external priority assessment pending.

## Result

In the completed aligned field-code one-high matching with q even, d>=4 even, A=q^d, let m be the maximum number of extra mutually disjoint graphs avoiding D and all B-2A isolates, B=q^(2d-1). For q>=4,

    m is either A, or at most 2 floor(2(q-1)/(q-2)).

Thus the only possible values above six for q=4, or four for q>=8, are exactly A. When m=A, one selected endpoint of every pair can be replaced by an explicit A-graph family to obtain a sharp star. Together with the binary theorem, all even fields have m<=A. We do not exclude maximal partial spreads (m=0) or the remaining small values. In particular this is not an unrestricted matching nonexistence theorem.

The central new input is a reciprocal-trace incidence/spectral rigidity lemma, independent of the q-Kneser problem.

## 1. Reciprocal-trace incidence

Let K=F_(q^d), q even, d>=4 even, Tr=Tr_(K/F_q). For every c!=0, b in F_q and s in F_q^*, there is x!=0 with

    Tr(x)=b,       Tr(c/x)=s.                                  (1)

Proof. Let L=F_(q^(d/2)), choose u_0 in K with Tr_(K/L)(u_0)=1, and write n_0=u_0^2+u_0 in L, so n_0+z^2+z!=0 for all z in L. Write c=c_0+c_1 u_0. For x=t(u_0+z), t in L^*, z in L,

    Tr_(K/L)(x)=t,
    Tr_(K/L)(c/x)=v(z)/t,
    v(z)=(c_0+c_1 z)/(n_0+z^2+z).

The rational map v has at most two preimages per value, by the nonzero polynomial equation of degree <=2 obtained from clearing denominators. Thus its image has size >=|L|/2.

If b!=0, choose q distinct t in the affine hyperplane Tr_(L/F_q)(t)=b; there are at least q since [L:F_q]>=2. They are nonzero and pairwise nonproportional over F_q. The q affine hyperplanes in L defined by Tr_(L/F_q)(v/t)=s each have size |L|/q and pair intersections size |L|/q^2. The elementary two-term inclusion-exclusion bound makes their union at least |L|(q+1)/(2q)>|L|/2. It intersects the image of v, giving (1).

If b=0 and c_1!=0, take x in L^*. Its K/L trace is zero, and Tr(c/x)=Tr_(L/F_q)(c_1/x) can take any nonzero value. If b=0 and c_1=0, fix a nonzero t_0 in ker Tr_(L/F_q). The image of v(z)/t_0 excludes zero and has size >=|L|/2; it cannot be contained in the zero-trace hyperplane of size |L|/q (even for q=2, because the latter contains zero). Choose z giving nonzero trace, then scale t_0 by a nonzero base-field scalar to obtain s. This completes the proof without a character-sum estimate.

The companion [exact census](../sims/reciprocal-trace-incidence-agent23.cpp) independently checks every c!=0,b,s!=0 for (q,d)=(2,4),(2,6),(4,4),(4,6),(8,4), building finite fields by a primitive-polynomial search and checking the subfield trace. Minimum intersection sizes are respectively 2,12,9,224,46.

## 2. Spectral rigidity for one-dimensional deviations

Let v:K->K be any function satisfying the trace-slope condition

    Tr((v(a)-v(b))/(a-b)) != 0     for all a!=b.                 (2)

Suppose v(a)=r a+t+ell(a)u with u!=0 fixed, r,t fixed, ell:K->F_q arbitrary and s=Tr(r)!=0. Then ell is constant.

To prove this, use the additive Cayley graph on K direct sum F_q whose connection set consists of the nonzero vertical line and the nonzero vectors on every line <(h,1)>_Fq with h!=0 and Tr(u/h)=s. There are exactly H+1=q^(d-1)+1 such lines, including vertical, disjoint off zero. In even characteristic (2) precisely says the graph of ell is an independent set (the sign of s is immaterial); vertical edges ensure one element per first coordinate.

The additive characters are indexed by (alpha,beta) in K direct sum F_q using the absolute trace of Tr(alpha x)+beta y. On any F_q-line their sum over nonzero vectors is q-1 if the F_q-linear functional vanishes on that line, -1 otherwise. Thus the adjacency eigenvalue is

    q N_(alpha,beta) - (H+1),

where N counts connection lines annihilated by that functional. The degree is (q-1)(H+1). The least eigenvalue is -(H+1), attained for alpha=0,beta!=0. If alpha!=0, (1) with x=alpha h and c=alpha u shows some nonvertical line satisfies Tr(alpha h)=-beta and Tr(u/h)=s. Consequently no other character attains the least eigenvalue.

For completeness the Hoffman bound follows by decomposing an independent-set indicator f into its constant part and its zero-mean part. With |V|=q A, least eigenvalue -(H+1) and degree (q-1)(H+1), the inequality <f,Adj f>=0 gives |supp f|<=A. Equality forces its zero-mean component into the least eigenspace. The graph of ell has A points, so equality holds. All its nonconstant Fourier components have alpha=0, hence f depends only on the second coordinate. A graph with one point above each first coordinate and this independence of the first coordinate must have constant ell. This proves the claimed rigidity for arbitrary nonlinear functions, with no additive or polynomial assumption on ell.

This theorem is strictly a fixed one-dimensional deviation from a scalar slope with nonzero trace. It does NOT assert every function satisfying (2) is affine: the related bilinear switching literature allows nontrivial linearized polynomials in small dimensions. See Hou, Ozbudak and Zhou, *Switchings of semifield multiplications*, Designs, Codes and Cryptography (2016), DOI 10.1007/s10623-015-0081-7, arXiv:1406.1067.

## 3. Two added graphs with identical endpoint words force the affine slope

Assume at least one added graph exists, shear by it and relabel its selected endpoints as in Sections 2 and 4 of [the preceding theorem](partial-spread-extension-threshold-agent23.md). Each selected low offset has symmetric rank-at-most-one trace form, uniquely an outer square gamma_a tensor gamma_a in characteristic two. Write gamma_a(w)=Tr(v_a w). For distinct labels a,b take w=1/(a-b); the two forbidden paired constituents are in different common-hyperplane cosets. Their images are gamma_a(w)^2 and gamma_b(w)^2. Thus v_a satisfies (2).

The lift and symmetry formulas of [Agent 28](aligned-even-nonbinary-no-spread-agent28.md), Sections 1--2, now hold for arbitrary added graphs. Indeed Section 2 of our preceding theorem already provides the rank-one local restrictions without full completion. Each added T is self-adjoint for the trace pairing p; its linear diagonal-root functional lambda_T is defined by lambda_T(u)^2=p(u,Tu). On the same high class its high component is fixed, and two mutually disjoint T,U must have different diagonal roots (otherwise their difference is alternating on an odd-dimensional space, hence singular). Their difference nu=lambda_T-lambda_U is a nonzero functional on K, since their high components agree.

For a fixed high class, the difference low form S_a is affine in a (its high block vanishes). The restriction of S_a to ker nu is exactly (e_T(a)-e_U(a))Delta_a|ker nu. The rank-one square terms and cross terms vanish there: the two local diagonal roots agree on this hyperplane. Since Delta_a is nondegenerate alternating and d>=4, its restriction to a hyperplane has rank d-2>0. Therefore the agreement locus of the two bit words is an affine subspace of K, empty or proper (size <=A/q), unless they agree everywhere. A choice of one graph from each distinct word yields a binary code of distance >=A(1-1/q), so the Plotkin argument gives at most floor(2(q-1)/(q-2)) distinct words per high class.

Suppose two mutually disjoint maps T,U in one high class have identical words. Their difference N=(B,L;C,0) is invertible. Let f=L^*:K->X as before; symmetry gives C=f and rank f=d-1. Writing nu(w)=Tr(ell_0 w), ell_0!=0, the zero restriction of S_a to ker nu for all a gives, after subtracting the constant coefficient,

    v f(w)=w f(v) for w,v in ker nu.

Hence f restricted to ker nu is multiplication by a scalar c!=0 (otherwise rank f<=1). Since its image lies in X, c=s ell_0 for a nonzero s in F_q. There exists r in K such that

    f(w)=s ell_0 w+nu(w) r,   Tr(r)=s.

The last trace equation follows because f maps to X. Compare the a-linear coefficient in S_a with the difference of the outer-square low forms. Since lambda_T and lambda_U share the high component, their difference is nu independent of a. After subtracting a=0, their local common diagonal-root term also includes the high component of lambda_U evaluated at pi(aw). Write it as Tr(a r_h w) with r_h in X. Consequently

    nu wedge (gamma_a-gamma_0-Tr(a(r+r_h) *))=0,

where r_h=0 in the zero high class, and in the other class it is the trace representative of the common high root. Equivalently

    v_a=(r+r_h)a+v_0+ell(a) ell_0,    ell(a) in F_q.

Its scalar slope has nonzero trace s. By Section 2, ell(a) is constant (and zero at a=0). Thus v_a is affine field multiplication with nonzero trace slope. This uses only TWO equal-word disjoint graphs, not more than q such graphs nor a full high class.

## 4. Explicit A-graph family whenever the affine slope holds

Suppose v_a=r a+t, s=Tr(r)!=0. The construction of Section 4 in [the binary theorem](partial-spread-extension-threshold-agent23.md) generalizes directly. For lambda(w)=Tr(ell w) set

    f_ell(w)=s ell w+r lambda(w),   L_ell=f_ell^*:Z->K,
    Tr(w B_ell v)=lambda(w)lambda(v)+gamma_0(w)lambda(v)+lambda(w)gamma_0(v),
    T_ell(w,z)=(B_ell w+L_ell z,f_ell(w)).

The trace of f_ell is zero. Its normalized low form near the selected bit 0 is (gamma_a+lambda) tensor (gamma_a+lambda). For every low input, exactly one active pair's common-hyperplane coset contains T_ell(y), and the corresponding diagonal of this outer square is zero, so it is in that selected endpoint. The high block is zero. Thus all T_ell are allowed graphs. For differences with nu=ell+mu!=0, f_nu has kernel the base-field line spanned by w_0=r/(s nu) (Tr(nu w_0)=1); its adjoint is injective with image perpendicular to that line. The first-block diagonal at w_0 is 1, so the difference is invertible by the block kernel argument. The A graphs are mutually disjoint and fill the selected A positions in each fibre. Replacing the A+1 selected endpoints with these A graphs gives a spread containing the remaining endpoints and isolates; adjoining D gives a sharp star.

After shear by any other added map and swapping its selected endpoints, the new gamma_a differs from the old by its local diagonal root, of the form lambda(w)+Tr(a r_h w), r_h in X. Hence affine field slope with nonzero trace is invariant under such shears. The construction applies in either nonempty high class.

## 5. Upper bound A in the affine-slope branch

Use the alternating lifts as in the binary theorem, now over F_q. Difference nonsingularity is again equivalent before and after lift: congruence by the last-coordinate shear reduces to the lift of the difference; if the odd symmetric matrix is singular its kernel vector has zero diagonal-root value, and if nonsingular the even alternating lift has nullity <=1 and thus zero. Identify Q' with K direct sum K using (z,t'-gamma_0(w))=(pi(y),Tr(r y)). This gives the field graph domains E'_a and vertical E'_infty. The space of alternating forms vanishing on all is the d-dimensional nonsingular field pencil A_c((w,y),(v,z))=Tr(c(wz+vy)). The explicit A-family exhausts it. Each same-word A-family in any high class exhausts an affine coset of this pencil.

As before, two added maps in the same high class with identical diagonal-root labels differ by an additive core period which is high-unswitched: their rank-one low forms agree, leaving only endpoint switches. By Agent 38 at most one nonzero period exists. If there is no nonzero high-unswitched period, every nonempty high class is exactly the A-map coset (only A different root labels). If both classes exist, the Pfaffian polynomial of degree d on the other coset, raised to q-1, has sum over F_q^d equal to that of the pencil Pfaffian raised to q-1: all lower-degree monomials vanish on summation, and the top homogeneous terms agree. The latter sum is -1 in F_q. Therefore at least one coset difference is singular; translate its parameter to obtain A disjoint incompatible pairs between the cosets. Any partial extension has at most A graphs.

If a nonzero high-unswitched period N exists, its diagonal vanishes on all low inputs, hence everywhere. Its lift restricts to an affine form-valued map V(a) (high block zero) which belongs to {0,Delta_a} and is not identically zero. An opposite high graph would have nonsingular alternating high block P' and quadratic restriction E(a)=B+L m_a+(L m_a)^transpose+m_a^transpose P' m_a. Wherever V(a)!=0, E(a) belongs to {0,V(a)}.

Apply the polynomial argument of [Agent 28](aligned-even-nonbinary-no-spread-agent28.md), Section 6, in this weaker setting. If V takes independent values, choose an affine line V(a_0+t b)=V_0+t V_1 with V_0,V_1 independent. Then E=epsilon(t)(V_0+t V_1), and both epsilon and t epsilon are polynomials of degree <=2. Since 3<q, equality of polynomial functions implies equality as polynomials, forcing epsilon affine, and its binary-valued range forces it constant. This contradicts the nonzero quadratic coefficient m_b^transpose P'm_b. If V lies in a fixed line L, E modulo L vanishes on at least (1-1/q)A points, more than the maximum 2A/q zeros of a nonzero degree-two polynomial. Thus E always lies in L and every m_b^transpose P'm_b belongs to L, making all field multipliers similitudes of P'. This is impossible: the P'-adjoint must restrict to a field involution sigma of K, and b sigma(b) must always lie in F_q. On a multiplicative generator this would require q^d-1 to divide either 2(q-1) or (q^(d/2)+1)(q-1), impossible for d>=4. Hence only one high class exists; its fibre capacity is A. This completes the upper bound.

Finally, if no affine-slope branch occurs, Section 3 shows that every high class of any mutually disjoint extension has distinct endpoint words. The Plotkin bound gives the claimed small alternative. Since A>2 floor(2(q-1)/(q-2)), this establishes the gap and star conversion.

## Scope

All arguments are conditional on the aligned completed matching. The reciprocal-trace lemma and one-dimensional rigidity are independent reusable finite-field statements. The proof does not classify general nonlinear trace-slope functions, nonaligned cores, or the existence of maximal partial spreads with the specified forbidden fibres. Scoped priority search found the related 2016 bilinear switching work cited above, but this note's specific nonlinear one-dimensional deviation lemma and extension gap have not received external priority review. No original solution count increment.
