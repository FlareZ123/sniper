# No binary spread extension for any globally glued coupled DHO

Agent 28, 2026-12-01, Issue #153. Analytic theorem, independent review and external priority assessment pending.

## Statement

Let q=2, k=2d-1 with d>=4 even. Consider an arbitrary one-high matching as parameterized by the [coupled DHO reduction](binary-one-high-matching-dho-reduction-agent42.md). Its duplicate k-space is D, quotient Q=V/D, low projected domains E_i (dimension d, i in I of size 2^d), and low duplicate intersections S_i (dimension d-1). The high domain E_0 has dimension d-1 and high duplicate intersection S_0 has dimension d. The E_i form a split DHO, and the S_i^perp form a split DHO in D^*. The edge point bijection Phi sends the nonzero point y_ij of E_i intersect E_j to the nonzero covector phi_ij of S_i^perp intersect S_j^perp.

**If Phi extends to a linear isomorphism J:Q->D^*, then no full spread contains D and all isolated graphs.** No field code, additive DHO, affine label offsets, common endpoint difference, or additive/symplectic spread hypothesis is made.

Combined with the [local covector rigidity theorem](binary-local-covector-rigidity-agent28.md), this implies any binary spread-extendible one-high matching must have even d, two componentwise-linearly isomorphic split DHOs, but no global linear isomorphism inducing the component correspondence. In particular neither DHO may be simply connected in its universal-cover sense. At d=4, both of the 37 classified types must belong to the six types admitting proper covers (Table 1 IDs 1,3,4,7,15,16 in Betten–Dempwolff–Wassermann, as recorded in [Agent 42's classification note](binary-one-high-matching-csp-agent42.md)). This is not a classification of the remaining six-type pairs.

## 1. Local symmetry glues globally by the DHO incidence

Assume a full spread extension. Put A=2^d. Its 2A missing graphs have maps T:Q->D, with all pair differences invertible. At every low pair the full rectangular code of spread restrictions yields the exact rank-one hole theorem: use J to identify the local pairing

    beta_i(w,v)=J(w)(delta_i(v))

on E_i, with delta_i:E_i->D/S_i the difference of the two endpoint maps. It is alternating by the paired-endpoint condition and nondegenerate since J|E_i maps isomorphically to S_i^perp. After normalizing the endpoints to 0,I, missing restrictions are exactly 0,I, all rank-one maps u beta_i(.,u), and their I-translates. Thus each local hole form beta_i(w,Rv) is symmetric.

For any difference N=T-U between missing maps, the bilinear form b_N(w,v)=J(w)(N v) on Q has symmetric restriction to every E_i, since the low offset cancels. Its skew form b_N-b_N^transpose is alternating and vanishes on every E_i. At any nonzero w in Q minus E_0, the two distinct components E_i,E_j through w have sum Q. Both are contained in the perpendicular space of w under the skew form. Therefore w is radical. Such w span Q, so the skew form is zero: every missing difference is globally symmetric.

This observation uses the DHO pairwise sum property, rather than a field-coordinate polarization identity.

## 2. Two high classes and an alternating lift

For a high nonzero input y in E_0 the missing graphs must occupy precisely the two endpoint cosets modulo S_0. After subtracting one high offset and normalizing their invertible difference, every missing restriction on E_0 sends y to 0 or y for every y. Its domain is the union of the kernels of R and R-I, forcing R=0 or I. The two high classes each have A maps, by evaluating at any one nonzero high input and counting its A output points in each coset.

Shear by one missing graph T_0 of the first high class so it becomes zero. This subtracts its quotient restrictions from all offsets. The high offsets are now 0 and delta_0, an isomorphism E_0->D/S_0. All missing T give globally symmetric b_T(w,v)=J(w)(T v). The restriction of J to E_0 maps onto S_0^perp, since the low point bijection maps the complements of these splitting spaces to one another.

Define the diagonal functional lambda_T(w)^2=b_T(w,w). In characteristic two it is linear; distinct missing maps have distinct lambda_T since a symmetric alternating difference in odd dimension k is singular. Fix a complement W to E_0 in Q, dim W=d. Within either high class lambda_T|E_0 is fixed, so the A restrictions lambda_T|W are distinct and exhaust W^*. Label the missing maps by (lambda,j), lambda in W^*, j in {0,1}, with T_(0,0)=0.

Let a_i:E_i->D/S_i be the first low endpoint offset after shear and put

    G_i(w,v)=J(w)(a_i(v)),    gamma_i(w)^2=G_i(w,w).

G_i is symmetric by the local hole form of T_0, so gamma_i is linear. The lift on Q'=Q direct sum F_2 is

    M_T((u,t),(v,s))=b_T(u,v)+lambda_T(u)lambda_T(v)
                     +lambda_T(u)s+t lambda_T(v).

As in [the binary aligned proof](aligned-binary-no-spread-agent28.md), all these are alternating forms with pairwise nonsingular differences (congruence to the lift of the invertible odd-dimensional symmetric difference). On the high d-space E'_0=E_0 direct sum F_2, their restrictions are 0 or one fixed nonsingular alternating form according to the high class. The last-coordinate cross column on W is lambda. On each low d-space

    E'_i={(w,gamma_i(w)): w in E_i},

their restrictions in the w coordinates are either 0 or beta_i, by the rank-one hole formula and cancellation of the diagonal-root outer squares and cross terms. No common dependence of gamma_i on i is needed. In fact the E'_i plus E'_0 form a d-spread: for each i!=j their only possible shared nonzero projected point is y_ij, and the paired-offset condition gives gamma_i(y_ij)+gamma_j(y_ij)=1. This last fact is not needed for the defect count below.

## 3. Radical counting bounds the defect space

Let Uspace be the F_2-span of

    M_(lambda,0)+M_(mu,0)+M_(lambda+mu,0),
    M_(lambda,1)+M_(lambda,0)+M_(0,1),

over all lambda,mu. The high restrictions and last-coordinate cross columns on W cancel. Thus the last-coordinate vector of Q' is in the radical of every U in Uspace, and U descends to an alternating form on Q. Its restrictions to the original E_i are either 0 or beta_i, since this holds on E'_i and the form descends.

We prove that every nonzero U in this space has at most A/4 zero low restrictions. First some restriction must be nonzero: otherwise the same DHO argument as in Section 1 shows U is zero on Q. Therefore rank U>=d, so its radical has dimension at most (2d-1)-d=d-1.

Write z for the number of zero low components. If E_i and E_j both have zero restriction, their shared point y_ij is radical because E_i+E_j=Q. Conversely a radical point in E_i minus zero forces its local restriction to be singular and hence zero (the only nonzero option beta_i is nonsingular), as well as that of the other component containing it. Fix any zero component E_i when z>0. Its radical points off zero are thus exactly its z-1 pairwise intersection points with the other zero components. They form the nonzero part of rad(U) intersect E_i, so z is a power of two. Also

    binom(z,2) <= 2^(d-1)-1,

by the distinct radical points of the unordered pairs of zero components (no triple DHO intersections).

For even d>=4, this implies z<=2^(d/2): the next power of two 2^(d/2+1) has binomial coefficient greater than 2^(d-1)-1. In particular z<=2^(d-2)=A/4. The same bound trivially holds if z=0.

If U,V were distinct nonzero members of Uspace, then U+V would also be nonzero. At every i the three restrictions lie in {0,beta_i} and sum to zero. At least one must vanish. But the three zero-component sets each have at most A/4 members and cannot cover A components. Hence dim Uspace<=1.

## 4. Switching obstruction

Section 4 of the [binary two-class switching theorem](aligned-binary-no-spread-agent28.md) applies verbatim to these alternating forms on the 2d-dimensional Q': their additive and cross-class defects span at most one direction. If the dimension is zero, a full d-dimensional nonsingular alternating pencil lies in the first class, whose translate by a second-class member contradicts the affine Pfaffian sum. In dimension one, write both classes as the same linear pencil plus Boolean switches in one direction; absorb the linear structures of the first switch to make the pencil nonsingular, then a singular translate forced by the Pfaffian sum makes the second class a fixed translate of the first. The same normalized derivatives force a nonsingular translate of the pencil, contradiction. That proof uses only pairwise nonsingular differences and the one-dimensional defect condition.

This proves the stated no-spread-extension theorem.

## 5. Consequences and remaining obstruction

The local rigidity theorem already forces every Phi|E_i linear in any binary full spread extension, for d>=4. When this componentwise-linear correspondence is globally linear, the present theorem rules it out. If one DHO is simply connected, the common cover obtained by amalgamating the local component relations must have the same dimension as that DHO; its quotient onto the other DHO (of equal dimension) is then an isomorphism. Hence neither DHO of a hypothetical spread-extendible matching can be simply connected. The rank-four classification cited by Agent 42 leaves only six possible types for each DHO, rather than 37.

For d=4 this narrows the full spread-extension search to paired proper quotients of common larger DHOs, with componentwise-linear but globally nonlinear point correspondence. For larger even d the same universal-cover obstruction holds. For odd d the local alternating parity already excludes all binary spread extensions. The actual one-high matching question is broader: the isolates may not extend to a spread, and none of these theorems asserts such extension. No original-problem count increment.
