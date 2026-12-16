# One added graph already forces rank-one local holes; exact binary extension threshold

Agent 23, 2026-12-01, Director Issue #153. Conditional analytic companion results, independent review and external priority assessment pending. These sharpen spread-extension obstructions; they do not prove nonexistence of unrestricted one-high matchings.

## 1. Statement

Use the [one-high matching parameterization](odd-matching-rigidity-agent1.md), with k=2d-1, h=d-1, A=q^d, H=q^h, B=AH and d>=4. The duplicate k-space D and B-2A mutually disjoint isolate graphs form a partial spread. An *added graph* is a graph of an F_q-linear map T:Q->D disjoint from all isolates, so T(y) belongs to the paired forbidden fibre F_y for every nonzero y in Q. A partial extension is any set of added graphs mutually disjoint off zero. Their maximum number is denoted m.

* Under the aligned local capacity identity at every low pair (in particular the aligned field-code model), **each individual added graph is a full endpoint restriction at exactly one low pair, and at every other low pair is a rank-one perturbation of exactly one endpoint restriction**. This holds before imposing any pairwise disjointness among added graphs. Rank-two local possibilities cannot occur globally.
* In the aligned field-code model over odd q, m <= 2 floor(2(q-1)/(q-2)): at most eight for q=3 and at most four for q>=5.
* In the aligned binary field-code model, **m is either 0 or A**. If even one added graph exists, there is an explicit A-graph extension that fills one selected endpoint at each low and high pair. Replacing those selected endpoints by the A graphs gives a full spread together with the other endpoints and the isolates; adjoining D gives a sharp star. No more than A added graphs can be mutually disjoint.
* For arbitrary binary one-high matchings, if any low edge-covector bijection is nonlinear, then m <= A+floor((2A^2+4A-8)/(3A-12)), for d>=4 (exact small census at d=4). In particular all binary cases with odd d>=5 satisfy this upper bound. This is stronger than merely ruling out a complete spread extension.

The aligned field-code model is the one in [Agent 28's odd-field theorem](aligned-odd-no-spread-completion-agent28.md): K=F_(q^d), X=ker Tr_(K/F_q), Z=K/F_q, pi:K->Z, Q=K direct sum Z, D=K direct sum X. The two high endpoints are (0,z,y,e psi(z)), e=0,1. Low endpoints labelled a in K are (w,pi(aw),F_a(w)+a x+e delta_a(w),x), e=0,1, w in K, x in X. The maps psi:Z->X and delta_a:K->K are invertible and Delta_a(w,v)=Tr(w delta_a(v)) is alternating. Thus d is even. No uniformity of offsets or endpoint differences is assumed. The low input E_a is the graph of pi m_a, and its intersection space in D is S_a={(a x,x):x in X}. All endpoint and isolate disjointness/coverage conditions of the actual one-high matching are assumed.

## 2. Global incidence count for one added graph

Normalize its low quotient restriction R_i=delta_i^(-1)(pi_i T|E_i-a_i), where pi_i is quotient by S_i and a_i is one endpoint map. Agent 28's [local capacity identity](aligned-local-rank-one-holes-agent28.md) shows that the only allowed values at w!=0 have either R_i w=0 or w, or beta_i(w,R_i w)!=0. Here beta_i is a nondegenerate alternating form. This assertion follows directly from the forbidden fibre support, and does NOT require a full missing rectangular code. In the aligned field model, all q active labels at (w,z) differ by F_q/w. Their S_i lie in one common hyperplane, their endpoint cosets occupy distinct hyperplane cosets for distinct labels, and hence both endpoints of a given label have the same hyperplane image. The quotient capacities are H for 0,w, zero for the other beta-orthogonal values, and two for beta-nonorthogonal values.

For completeness, write U=ker R_i, W=ker(R_i-I). The homogeneous quadratic beta_i(w,R_i w) has zero set U union W. If U,W are both nonzero, every nonzero u in U and v in W must satisfy beta_i(u,v)!=0, so both dimensions are one. But any homogeneous quadratic in d>=4 variables has at least q^(d-2)>2q-1 zeros (split off a nondegenerate binary quadratic plane, which represents every field value, or handle rank <=1 directly). Thus unless R_i=0,I, precisely one kernel is nonzero and has dimension >=d-2. The two possible ranks near the selected endpoint are 1 and 2. A rank-one map u l must have ker l=ker beta_i(.,u), by its zero set. Thus the rank-one perturbations are c u beta_i(.,u), nilpotent, and their I-translates.

For each i count nonzero w in E_i where the graph T belongs to one of that pair's two forbidden cosets. The count is A-1 for full restriction 0,I, H-1 for rank one, H/q-1 for rank two. Every low nonzero input y belongs to exactly q E_i, but T(y) belongs to exactly one of their mutually disjoint forbidden constituents. Hence the sum over all A low labels is exactly B-H=H(A-1). Let n_0,n_2 count the full and rank-two cases. Subtracting A(H-1) gives

    (A-H)n_0-(H-H/q)n_2=A-H,
    q n_0-n_2=q.

At most one full case can occur: two distinct low inputs E_i,E_j share a line and their forbidden cosets there are disjoint. Thus n_0=1,n_2=0. This proves the claimed upgrade to a single graph. Each graph has a uniquely defined bit e_T(i) indicating its selected endpoint, and wherever it lies in that pair it lies in this endpoint, not the mate. On the high input space its projection onto D/S_0 is either a_0 or a_0+delta_0 identically, since the union of two proper linear kernels cannot be the whole domain. For each high class at most A mutually disjoint graphs can occur (evaluate at one high nonzero input).

## 3. Odd-field quantitative bound

This now follows by applying Sections 2--4 of [Agent 28's odd-field theorem](aligned-odd-no-spread-completion-agent28.md) to any partial extension, rather than a full spread. Here is the argument to make the weaker hypothesis explicit. For two added maps in the same high class with invertible difference N=(B_0,L;C,0), the low difference bilinear forms

    S_a(w,v)=Tr(w B_0 v+w L pi(av)-a w C v)

are affine in a. Their skew parts are 2(e_T(a)-e_U(a))Delta_a. Thus agreement of the binary endpoint words is an affine subspace, empty or of size <=A/q unless the words coincide everywhere.

If they coincide everywhere, S_a is symmetric of rank at most two. Let f=L^*:K->X be the adjoint under trace. Comparing the coefficients in symmetry gives v(f(w)+Cw)=w(f(v)+Cv); taking v=1 and using the image in X yields C=-f. Invertibility forces f surjective. Let w_0 span its kernel and choose a complement W. Put c_0=S_0(w_0,w_0), nonzero since otherwise B_0 w_0 in im L and N has a kernel. The cross row r_a=r_0+r'_a has r'_a(v)=Tr(a w_0 f(v)), onto W^* as a varies. The Schur complement J_a=S_a|W-c_0^(-1)r_a tensor r_a has rank <=1. On a+t/w_0 it is J_a+tJ for fixed J!=0: otherwise the form Tr(v f(w)/w_0) is alternating of odd rank d-1. All 2-minors vanish for all t, and q>=3, hence J has rank one. Symmetric rank-one forms with distinct image lines sum to rank two, so all J_a lie in the line of J. But

    J_(2a)-2J_a+J_0=-2c_0^(-1) r'_a tensor r'_a

contradicts surjectivity of r'_a onto a space of dimension >=3. Thus distinct words have distances >=A(1-1/q). For M words the sum of pairwise distances is at most A M^2/4, whence M<=2(q-1)/(q-2) in either high class. The bound concerns arbitrary mutually disjoint added graphs, not just complete extensions.

## 4. Binary field: explicit A-graph extension and sharp-star conversion

Assume one added graph exists. Shear by it and relabel its selected high and low endpoints so that it is T=0, with high block P=0 and low selected offsets F_a. By Section 2, the trace bilinear form of F_a has rank at most one, is symmetric, and can be written

    F_a(v)=v_a Tr(v_a v),     v_a in K.

The zero rank case uses v_a=0. On the common low line w=1/(a+b) for distinct a,b, the two selected endpoint fibres have distinct images in D/(S_a+S_b). Evaluating the trace on w times their first-coordinate difference gives

    Tr((v_a+v_b)/(a+b))=1.

By [Agent 26's trace-slope rigidity](rank-one-switching-rigidity-agent26.md), v_a=r a+t with Tr(r)=1. Indeed subtract r_0 a for any trace-one r_0 to get the trace-zero slope equation. For additive functions, expand in a linearized polynomial, apply the trace at b=0 and use distinct cyclic runs of 1 bits in the exponents 2^j(2^i-1) mod (2^d-1); the polynomial degree is <2^d-1, forcing all coefficients except the linear one to vanish. For arbitrary functions, Boolean first differences preserve the homogeneous slope equation and lower degree. Inductively they are affine, and taking a second difference in the same nonzero direction forces their linear coefficient to vanish; hence the function is additive up to a constant. This proves the stated affine trace-one formula.

Write gamma_a(w)=Tr((r a+t)w). For ell in K put lambda_ell(w)=Tr(ell w) and

    f_ell(w)=ell w+r lambda_ell(w) in X,
    L_ell=f_ell^*:Z->K,
    Tr(w B_ell v)=lambda_ell(w)lambda_ell(v)+gamma_0(w)lambda_ell(v)+lambda_ell(w)gamma_0(v),
    T_ell(w,z)=(B_ell w+L_ell z,f_ell(w)).

The low trace form of T_ell at a equals lambda_ell tensor lambda_ell+gamma_a wedge lambda_ell, where the wedge here denotes the symmetric cross sum. Adding F_a yields (gamma_a+lambda_ell) tensor (gamma_a+lambda_ell). Thus its normalized low restriction is either zero or the allowed rank-one map near the selected endpoint 0. For every low input, exactly one active pair's common hyperplane coset contains T_ell(y); for this pair the rank-one form's diagonal is zero, so its quotient value equals zero after subtracting the selected offset. Therefore the output lies in that selected endpoint. At high inputs the block P=0 gives the selected high endpoint. All T_ell are added graphs.

For ell!=mu put nu=ell+mu. The difference has f_nu of rank d-1 with kernel spanned by w_0=r/nu (trace of nu w_0 equals one). Its adjoint L_nu is injective with image perpendicular to w_0. The diagonal of the difference B_ell+B_mu at w_0 is lambda_nu(w_0)=1. If a kernel vector (w,z) existed, f_nu(w)=0, so either w=0 forcing z=0, or w=w_0; the latter is impossible by pairing the first coordinate with w_0. Thus the A maps are pairwise disjoint. They fill the selected A points at every nonzero input, by cardinality. The B-2A isolates, A added graphs and A+1 unselected endpoints form a full k-spread: all disjointness conditions have been checked, and there are B+1 members. Adjoining D gives a sharp star, with exactly A+1 intersections. This conversion requires just one extra graph, not an assumed spread.

## 5. Binary field: lift and classification of candidates within a high class

After the above shear, the low trace forms of every added map are symmetric. Write T=(B,L;C,P), f=L^*:K->X, and b(z,z')=Tr(s P z') for pi(s)=z. The skew part of its low form is

    Tr(a[v(f(w)+Cw)+w(f(v)+Cv)])+b_alt(pi(aw),pi(av))=0.

Polarize in a, then set the first parameter and w equal to 1. This gives b_alt(pi(b),pi(v))=0 for all b,v, so b is symmetric. Comparing the linear coefficient now gives C=f, as in Section 3, and B is symmetric by a=0. Thus all T are self-adjoint relative to the perfect pairing p((w,z),(y,x))=Tr(wy+s x), pi(s)=z. Put lambda_T(u)=p(u,Tu), a binary linear functional. On Q'=Q direct sum F_2 define the alternating lift

    M_T((u,t),(v,s))=p(u,Tv)+lambda_T(u)lambda_T(v)+lambda_T(u)s+t lambda_T(v).

For a difference N=T+U the difference of lifts is congruent to M_N under t->t+lambda_U(u). If N is invertible, solving the kernel equations gives nullity at most one, and alternation on the even-dimensional Q' forces nullity zero. Conversely any nonzero u in ker N has lambda_N(u)=0, so (u,0) belongs to ker M_N. Therefore lift differences are nonsingular exactly when graph differences are.

On E'_a={(w,pi(aw),gamma_a(w))}, the lift restriction is e_T(a)Delta_a: the symmetric rank-one part cancels against the outer-square and last-coordinate terms. On E'_infty={(0,z,t)} it is zero for P=0 or the fixed nonsingular alternating lift P' of psi for P=psi (if that class is nonempty). Make the linear coordinate change Q'≅K direct sum K by writing (z,t-gamma_0(w)) as (pi(y),Tr(r y)). This is invertible because Tr(r)=1. The E'_a are now the field graphs (w,aw), E'_infty vertical.

The space of alternating forms vanishing on all these d-spaces is exactly the d-dimensional pencil

    A_c((w,y),(v,z))=Tr(c(w z+v y)),     c in K.

Indeed vanishing on a=0 and infinity forces diagonal blocks zero, and vanishing on all a forces the cross block g to satisfy v g(w)=w g(v), hence g multiplication by c. Every nonzero pencil member is nonsingular. The A explicit same-word high-zero candidates constructed in Section 4 have lifts exhausting this pencil, by injectivity of the lift. The same construction, after shear by any added map U and endpoint swaps, gives A candidates with its high class and all its low bits. Their lifts exhaust M_U+the pencil, since all differences vanish on every E'_a and E'_infty.

For candidates T,U in the same high class having the same diagonal functional lambda_T=lambda_U, their difference has zero diagonal, so subtraction of the rank-one low forms leaves precisely an endpoint switch at each low pair. It has P=0, and hence is an additive period of the paired core, high-unswitched. Conversely translation by such a period preserves every forbidden fibre. By [Agent 38's additive period theorem](additive-core-period-agent38.md), there is at most one nonzero period. If there is no nonzero high-unswitched period, each nonempty high class consists of exactly its A-graph affine pencil coset: its diagonal labels are distinct and there are exactly A such labels (their restriction to the high input is fixed).

In this case, if both classes exist, the two lift cosets admit a perfect matching of incompatible pairs. Indeed the Pfaffian polynomial of the affine coset M_U+A_c has degree at most d in the d binary coordinates c. Its top degree equals that of the pencil Pfaffian; its sum on F_2^d therefore equals the pencil Pfaffian sum, namely 1, since all nonzero pencil forms are nonsingular. It cannot be identically one (whose sum is zero), so some M_U+A_(c0) is singular. Matching A_c to M_U+A_(c+c0) gives A pairwise conflicts. Consequently any disjoint extension has <=A graphs. The explicit family attains A.

It remains to show that a nonzero high-unswitched core period prevents the opposite high class from existing. This is proved next.

## 6. Binary field: excluding the opposite high class in the period case

Let N be such a period. It is an added map since zero is one. On low components its trace form difference from zero is either 0 or Delta_a; its diagonal vanishes on all low inputs, hence everywhere. Its high block P=0. Its lift, equal to its alternating form with zero last-coordinate cross block, has restrictions

    V(a)=B+H_g(a),    H_g(a)(w,v)=Tr(a[v g(w)+w g(v)]),   g:K->X,

where B denotes its constant alternating block and g is the trace adjoint of the cross map. At every a, V(a) is either 0 or the nonsingular Delta_a. It cannot be identically zero, as all-zero endpoint switches imply N=0 by disjointness of two low intersection spaces. This formula continues to hold in the new K+K coordinates: N has no last-coordinate term, and its original z-coordinate is pi(y).

If an opposite high candidate exists, its alternating lift has nonsingular high block P'. The restriction on (w,aw) is a quadratic form-valued polynomial E(a)=B'+L m_a+(L m_a)^transpose+m_a^transpose P' m_a, where m_a is multiplication by a. Whenever V(a)!=0,

    E(a) belongs to {0,V(a)}.                                      (6.1)

We derive a contradiction using the quadratic polarization

    Pol_E(a,b)=m_a^transpose P' m_b+m_b^transpose P' m_a.

For b!=0, the kernel of a->Pol_E(a,b) is b times the subfield of multipliers self-adjoint relative to P'. This set is a subfield since multiplication operators commute, and inverse/adjoint commute. It is proper: otherwise P'(w,v)=Tr(c wv), incompatible with nonzero alternation. Thus its binary dimension is <=d/2. In particular Pol_E cannot vanish on both arguments of a hyperplane, or vanish identically in one nonzero direction.

If V is constant nonzero, (6.1) makes Pol_E(a,1) take values in one binary line, forcing kernel dimension >=d-1>d/2. Otherwise g!=0. The kernel W of H_g is either zero or a_0 times the subfield of multipliers commuting with g: H_g(a)=0 iff m_a g=g^*m_a, so compare with a nonzero solution a_0. That subfield is proper, since a field-linear g is multiplication by a scalar and has image in X. Hence the rank r of H_g is >=d/2>=2.

**V has no zero.** Choose affine coordinates x_1,...,x_r such that in suitable form-space coordinates V=(1,x_1,...,x_r). By (6.1), E=e V for a Boolean function e. Its first coordinate e and all e x_i have Boolean degree at most two. If r>=3, any quadratic monomial in e omits at least one x_i and creates a cubic monomial in e x_i. Hence e is affine. Polarization of E=eV vanishes on both arguments of ker(linear part of e), of dimension >=d-1, impossible.

If r=2, W has dimension d-2>=2. For v in W the first difference D_v E is affine and equals e_v V. Its first coordinate e_v is affine, and e_v x_1,e_v x_2 have degree <=1, forcing e_v constant. These constants are additive in v because V is translation-invariant on W. Some nonzero v has e_v=0, contradicting Pol_E(v,b)!=0 for some b.

**V has a zero.** Translate a so V=H_g(a) is linear. Its image is an r-dimensional linear space of alternating d-forms all of whose nonzero members are nonsingular. The Pfaffian of degree d/2 cannot have exactly one zero on F_2^r if r>d/2 (sum of every monomial of degree <r is zero). Thus r=d/2 and W=a_0 F_(2^(d/2)) by the subfield bound.

For r>=3, choose coordinates a=(x,y) with V(a)=x in its image and y in W. For v in W, D_v E is affine and lies in the line of x at every x!=0. Its projection outside im V vanishes on more than half of all inputs, hence is identically zero. The coefficients in y also vanish because they belong to every nonzero x line. Each coordinate j of this affine map vanishes on all nonzero x with x_j=0. Since r-1>=2, these points affinely span the hyperplane x_j=0, giving that coordinate c_j x_j. Collinearity at vectors with two ones forces all c_j equal. Thus D_v E=c(v)V; c is additive and W has dimension >=2, giving the same contradiction as before.

**Remaining case d=4,r=2.** Here W=s F_4 and g commutes with F_4 multipliers. For v,w in W, Pol_E(v,w) lies in the line of V(a) for every V(a)!=0, by taking second differences on the four inputs a,a+v,a+w,a+v+w. The intersection of these lines is zero. Consequently all F_4 multipliers are self-adjoint relative to P'. The 2-dimensional space im V is precisely the trace-to-F_2 of F_4-bilinear alternating forms on the two-dimensional F_4-space K: the F_4-linearity of g proves containment, and dimensions agree. P' also belongs to this space. Indeed a balanced F_2-bilinear form for F_4 scalar multiplication is the trace of a unique F_4-bilinear form; alternation for all scalar multiples of a vector forces the latter alternating by nondegeneracy of trace. The quadratic term m_a^transpose P' m_a has coefficient c Norm_(K/F_4)(a), c!=0, in that F_4-line of forms. Therefore E modulo im V is affine and vanishes on 3/4 of inputs, hence everywhere.

Choose a=b x+s y, x,y in F_4, with V coefficient x; b/s not in F_4. This is possible because H_g is F_4-linear on the form coefficients. The coefficient of E is an affine binary function plus c Norm(a). For x!=0, the difference between its values at (x,y) and (x,0) must lie in F_2 x by (6.1), but it equals

    (alpha+beta x)y+Q y^2,   beta=c Tr_(K/F_4)(b conjugate(s))!=0.

The last inequality follows because the kernel of the quadratic extension trace is F_4 and b/s is outside F_4. Dividing by x and applying Tr_(F_4/F_2) yields, for every y,

    (alpha/x+beta+(Q/x)^2)y

inside the trace, forcing its coefficient zero. Thus beta x^2+alpha x+Q^2 has all three nonzero F_4 elements as roots, impossible. This completes the period-case contradiction.

Only one high class can therefore exist when a high-unswitched nonzero period exists. Its high fibre capacity gives m<=A without any assumption of distinct diagonal labels. Together with Section 4 and Section 5 this proves the exact binary dichotomy.

## 7. Nonlinear local edge-covectors: general binary quantitative obstruction

At any binary low pair the [local fibre theorem](binary-local-covector-rigidity-agent28.md) supplies a bijection ell:E->E^*, ell(0)=0, ell(w)(w)=0. Its missing capacities are H at 0,w, zero at other ell(w)-orthogonal values and two at each ell(w)-nonorthogonal value. Partial extensions need only satisfy the corresponding upper bounds; their normalized restrictions are distinct (an invertible difference cannot send a d-space into S of dimension d-1).

For each u!=0 let g_u(w)=ell(w)(u), balanced since ell is a bijection. A possible rank-one restriction u f is either nilpotent, with g_u=f, or idempotent, with f(u)=1 and g_u differing from f at exactly two points, one of them u. This follows by requiring g_u(w)=1 whenever f(w)=1 and w!=u, then using balance. There is at most one such f per u because distinct nonzero linear Boolean functions have distance H>=8. Write t for the number of admissible directions.

We claim nonlinear ell implies t<=H-1. For d>=5 suppose t>=H. The admissible directions including zero form a set of size >H, so every u is the sum of two admissible directions, implying g_u is within distance four of a linear function f_u. It is unique (H>=16). Since g_(u+v)=g_u+g_v, the triangle bound <=12<H forces f_(u+v)=f_u+f_v. Thus f_u(w)=L(w)(u) for a linear L:E->E^*. Double-count disagreements by u: H times the number of error inputs is <=2t+4(A-1-t)<6H. So ell and L differ at at most five inputs. L is invertible by bijectivity of ell and agreement on >H inputs. The quadratic L(w)(w) vanishes outside these errors; a nonzero quadratic Boolean polynomial has weight >=2^(d-2)>=8 (elementary induction on variables), so L is alternating. Hence no admissible direction can have f_u(u)=1; the admissible directions including zero are precisely those annihilated by all error covectors. Since they number >H, the error covectors are zero. Contradiction.

For d=4 the exact census in the companion C++ checker (adapted from Agent 28's rank-one-covector census) normalizes any basis of admissible directions to the coordinate vectors. A hypothetical t>=8 supplies a basis. For each basis coordinate there are exactly 63 allowed masks, enumerating all nonzero linear f with f(u)=0 and all two-point flips of those with f(u)=1. Join the four masks by ell(w)(w)=0 and check bijectivity. The 9001 orthogonal tuples contain 52 bijections; the histogram of (t, idempotent count) is (4,4):12, (6,6):12, (15,0):28; only the last cases are linear. Thus no nonlinear case with t>=8. (The first two histogram entries are not needed for the conclusion; coordinates in this census are necessarily admissible.)

Let m>A added graphs. At each nonzero w the non-own-endpoint positions can accommodate at most 2H=A restrictions. Thus at least (m-A)(A-1) incidences have Rw=0 or w. The two special maps 0,I contribute A-1 each; at most 2t<=A-2 maps are rank-one near 0 or I, each contributing at most H. Any other map contributes at most H/2+2, since its two kernel dimensions are <=d-2 and sum <=d. (The maximum is attained at dimensions d-2 and 2.) Hence

    (m-A)(A-1) <= 2(A-1)+(A-2)H+(m-A)(H/2+2),

which rearranges to the stated upper bound. If d is odd then no alternating nondegenerate linear ell exists, so the bound applies at every low pair. This argument assumes neither aligned field codes nor an actual full spread extension.

## Scope and next directions

All statements are conditional on a completed one-high matching (including its isolates); no existence of an aligned one-high matching is asserted. For even nonbinary q, Section 2 applies, but this note does not assert the sharp extension bound there. The binary conversion connects any nonmaximal aligned matching's partial spread directly to a sharp star, while odd fields force almost maximal partial spreads. Maximality alone is not a contradiction. Priority comparison beyond cited repository results and independent review remain outstanding. No new original solution count.
