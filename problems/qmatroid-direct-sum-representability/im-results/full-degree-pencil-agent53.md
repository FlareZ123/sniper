# Full-degree mixed endpoint: determinant-kernel pencil, noncommutative operator space, and quadratic-subfield exclusion

Agent 53, issue #4126, 2026-12-08. Author-level companion to AJNZ, arXiv:2408.00630v2 §5 first bullet. Independent mathematical/priority review pending; no new counted original.

## Current theorem and scope

Let F=F_q, K=F_(q^8), S an F-five-space in K², and D=F+Fr with r outside F. Use the exact mixed criterion from [mixed-endpoint-agent53.md](mixed-endpoint-agent53.md):
for every nonzero u in S, T_u=det(u,S) has dimension four and T_u⊕rT_u=K. This is precisely representability of U_(2,5)(q)⊕U_(1,2)(q), including the singleton conditions; duality gives the U_(3,5) companion.

The new conclusions are:

1. All valid endpoint spaces have an eight-dimensional determinant span. The two-dimensional kernel of the determinant map on the exterior square has exactly two elementary pencil types, giving a Hankel-column normal form or a conjugate-semilinear four-space normal form. Both give additional exact core rank filters.
2. For every full-degree-eight ratio, the trace-dual progression operator space is necessarily noncommutative. Its normalized shift operator has centralizer of F-dimension exactly two inside the five-dimensional operator space. This excludes every bilinear-pairing isotope of ordinary field multiplication, not merely a chosen coordinate model.
3. For q=3 and a full-degree ratio, every candidate whose progression difference space is invariant under F_9 is impossible. The complete exact census covers all 38 ratio orbits, all 3,078 normalized splitting-space/ratio jobs, and all 933,446,592 normalized ordered bases; zero satisfy the required ranks. This includes the scalar F_81 difference-space case (the 38 jobs of this type). No claim for unrestricted difference spaces is made.

The previous quadratic-ratio obstruction holds for every q and [the ternary quartic-ratio census](quartic-dual-agent53.md) is complete. The remaining full-degree-eight branch is now excluded without an invariance assumption by the [complete full-degree census](full-degree-sieve-agent53.md). For q=3 the exact spectrum is m>=9. Nonternary quartic and full-degree cases remain open.

## 1. Complete determinant-kernel pencil dichotomy

Write V=S as an abstract F-vector space, and let L:Λ²V→K send u∧v to det(u,v). If L were not surjective, some nonzero scalar t would annihilate its image under the nondegenerate field trace. The alternating F-form A_t(u,v)=Tr(t det(u,v)) would then be zero. The alternating form A_(rt) on the odd-dimensional V has a nonzero radical vector u (also in characteristic two). This would give Tr(t[T_u+rT_u])=0, contradicting the exact criterion. Thus L has rank eight and its kernel N has dimension two. Every nonzero member of N is a rank-four bivector, because a nonzero rank-two bivector is decomposable and the scatteredness of S excludes det(u,v)=0 for independent u,v.

Take an F-basis B_0,B_1 of N, viewing each bivector as an alternating map V*→V via (v∧w)(phi)=v phi(w)-w phi(v). The vector of signed four-by-four principal Pfaffians of B(s,t)=s B_0+t B_1 is a covector p(s,t)=s²a+st b+t²c, after choosing a volume form. Direct expansion of each four-by-four Pfaffian as the sum of its three paired products gives B(s,t)p(s,t)=0 (terms cancel in pairs; the integral identity also applies in characteristic two). The Pfaffian vector vanishes exactly when rank<=2. In particular it has no common projective F-zero. Its polynomial gcd over F therefore has degree zero or two: a degree-one gcd has a rational root. A degree-two gcd is an irreducible homogeneous binary quadratic.

**Type K (constant rank four over the algebraic closure).** The gcd is constant. Equating coefficients gives
    B_0 a=0, B_0 b=-B_1 a, B_0 c=-B_1 b, B_1 c=0.
The vectors a,c are nonzero and independent: if proportional they give a fixed kernel for both matrices, and the generic one-dimensional kernel then forces all components of p proportional to one common quadratic, contrary to gcd one. If b=αa+βc, the middle identities give (1-αβ)B_0 c=0, so αβ=1 (B_0 has kernel Fa). Then p=(s+αt)(sa+βtc), again impossible. Thus a,b,c independent.

Let W=ker a∩ker b∩ker c (dimension two). Alternation and the displayed identities show that B_0 b,B_0 c belong to W: the only nontrivial cross term is b(B_0 c)=-b(B_1 b)=0. These two vectors are independent because ker B_0=Fa. Choose them as e_1,e_2. Complete by e_3,e_4,e_5 dual to a,b,c. The maps have precisely the cross parts
    B_0=e_1∧e_4+e_2∧e_5+λ e_1∧e_2,
    B_1=-e_1∧e_3-e_2∧e_4+μ e_1∧e_2.
There can be no other terms since the actions on a,b,c are specified. Replacing e_5 by e_5-λe_1 and e_3 by e_3-μe_2 eliminates the two last terms independently. Hence these two canonical bivectors span N.

Scatteredness permits normalizing the corresponding first two columns of S by GL_2(K) to (1,0),(0,1). The two determinant relations force the remaining columns to be
    (a_0,b_0), (b_0,c_0), (c_0,d_0).
In this display the scalar subscripts distinguish these coordinates from the previous Pfaffian covectors. Since L has rank eight, the eight scalars
    1,a_0,b_0,c_0,d_0,a_0 c_0-b_0²,a_0 d_0-b_0 c_0,b_0 d_0-c_0²
are F-independent.

A useful exact filter now concerns H=span_F(1,a_0,b_0,c_0,d_0), dimension five. For u=(1,λ) with λ∈F, T_u is the hyperplane spanned by 1,b_0-λa_0,c_0-λb_0,d_0-λc_0; for u=(0,1) it is span(1,a_0,b_0,c_0). Put J=H∩rH. Dimension gives dim J>=2. For each of these hyperplanes the two conditions x∈T_u, r^(-1)x∈T_u impose at most two linear equations on J. Hence dim J<=2 by the rank criterion. In particular H+rH=K. For a basis h_1,h_2 of J define the functional ell_(s,t) on H by its values (0,s³,s²t,st²,t³) on the displayed ordered basis. Its kernel is T_(s,t), including s=0. The q+1 core tests are now exactly that the homogeneous binary sextic
    det [[ell(h_1),ell(h_2)],[ell(r^(-1)h_1),ell(r^(-1)h_2)]]
has no projective F-zero. This is a necessary exact filter, not an unrestricted exclusion.

**Type E (irreducible quadratic rank-drop divisor).** The gcd has degree two, and p is a fixed covector times that quadratic. Both bivectors are supported on the same F-four-space V_0. Over E=F_(q²) the two distinct roots of the quadratic give rank-two bivectors B_+,B_- (nonzero by independence). Their decomposable supports are conjugate E-two-spaces, complementary in (V_0)_E because a generic combination has rank four. Under the extended determinant map into K (which contains E), each support maps to a K-line. Neither line is zero, nor can the lines coincide: otherwise all F-points of V_0 would map to one K-line, violating scatteredness. Normalize the two image lines to the coordinate axes. Using conjugate bases on the two support spaces gives the F-four-space
    S_0={(x+αy, x^q+β y^q): x,y in E}.
The two coefficient maps are E-linear (after conjugating the second input). Both are injective: if one vanished at a nonzero (x,y), the whole E-line through (x,y) would give a two-dimensional F-space on the other K-line. Thus after scaling the first coefficients to one we have α,β outside E. A fifth vector completes S. This dichotomy applies to every valid endpoint, regardless of the ratio degree.

Here the image H=L(Λ²V_0) has dimension four. It is canonically isomorphic to the four-dimensional F-space of skew-Hermitian two-by-two matrices over E (Hermitian in characteristic two), using u v^dagger-v u^dagger for u,v in E² and the linear functional M↦(1,α)M(1,β)^T. Indeed every determinant on V_0 has this form, and its span has dimension four because ker L restricted to Λ²V_0 is exactly N. For fixed nonzero u, the map v↦u v^dagger-v u^dagger has kernel Fu (the equality forces v=λu with λ^q=λ). Its image is the hyperplane defined by w^dagger M w=0 for any nonzero w with u^dagger w=0. That functional is nonzero: use M=θ z z^dagger with θ^q=-θ nonzero and z^dagger w nonzero. Thus the hyperplane T_u in H depends only on the E-line Eu, giving q²+1 core hyperplanes instead of all F-directions. If W_u=T_u+rT_u has dimension six, and z is the fifth column, validity on Eu requires that for every nonzero λ∈E, the two columns det(u_λ,z), r det(u_λ,z) are independent modulo W_u, where u_λ=(λu_x,λ^q u_y). This is an exact two-by-two anisotropic binary determinant test for each of the q²+1 lines. Its necessity and sufficiency on the core follow because W_u is independent of λ and each core F-direction is included. Directions outside S_0 still need testing.

## 2. Noncommutative operator-space obstruction (full-degree ratio)

Use the trace-dual progression normal form of [mixed-endpoint-agent53.md §4–5](mixed-endpoint-agent53.md). Put P_i=span_F(1,r,...,r^i). Normalize S={(x,f(x)):x∈P_4}, f(1)=0, and simultaneously normalize the six-dimensional trace-dual space R so that its head is D(0,1) and all determinants [S,R] lie in H=P_5. This is exactly the coordinate change of determinant η^(-1) in the preceding theorem, with η=1/p'(r), p the minimal polynomial. For x=1 the determinant is the second coordinate of R, and the dual pairing is bijective R→H. Hence write
    R={(a(b),b): b∈P_5},
where a:P_5→K is F-linear and ker a=D, since the head has exactly weight two. For every x∈P_4 define
    A_x(b)=x b-f(x)a(b).
It belongs to P_5 and A_x is invertible for nonzero x by the dual disjoint-support theorem. Also A_1=I, A_x(1)=x, A_x(r)=rx, and f(r)≠0 by scatteredness. Thus C={A_x:x∈P_4} is an F-five-space of six-by-six endomorphisms, with every nonzero member invertible.

The commutator at 1 is explicitly
    (A_r A_x-A_x A_r)(1)=-f(r)a(x).
It is zero iff x∈D. Conversely every x∈D gives A_x∈span_F(I,A_r) and commutes with A_r. Hence the centralizer of A_r *inside C* is precisely span_F(I,A_r). In particular the center of C (members commuting with every member of C) is FI: a nonzero r coefficient cannot commute with A_x for x outside D. This rules out C lying inside any commutative endomorphism algebra. It also rules out any isotope of ordinary multiplication in F_(q^6) for the bilinear pairing P_4×R→P_5: if beta(x,z)=gamma^(-1)(alpha(x) delta(z)) with F-linear isomorphisms on the six-spaces and an injective F-linear alpha, normalization by beta(1,-) would conjugate all A_x to multiplication by alpha(x)/alpha(1), so all commute. This contradicts the preceding identity. No claim is made that arbitrary noncommutative MRD spaces are excluded.

## 3. Complete quadratic-subfield invariant splitting-space census

The progression differences δ_i=f(r^(i+1))-r f(r^i), i=0..3, are an F-basis of a four-space U with U⊕rU=K. We now exclude the full subfamily U invariant under E=F_(q²), at q=3. This condition is intrinsic to the fixed (S,D) pair: U is the scalar-coordinate image of (S+rS)∩Kz_0, where Kz_0 is the unique head line of the trace-dual club. Indeed in progression coordinates the first-coordinate projection of W=S+rS is P_5 and its kernel is exactly the four independent differences. Changing the F-basis of D and normalizing the first generator replaces D by a scalar multiple, scales W by the same scalar and R by its inverse, preserving the head line. Ambient K-linear changes scale coordinates on that line; simultaneous Frobenius preserves its subfield invariance. Consequently ratio reduction by PGL_2(F) and Frobenius preserves this entire subfamily, not just individual ansatz matrices.

For every full-degree ratio r, use the progression graph and shear f(1)=0. Since δ_0=f(r)≠0, scale the second coordinate by δ_0^(-1) to obtain δ_0=1. Every E-invariant U is a two-dimensional E-subspace containing 1. The number of such spaces is the number of E-lines in K/E, namely (q^6-1)/(q²-1)=q^4+q²+1. A non-splitting U contains a nonzero u with ru∈U, so U=u span_E(1,r) since r has E-degree four. Conversely each such space is nonsplitting. The scalar stabilizer of span_E(1,r) is E*: otherwise a larger field E[c] acts on this two-space, necessarily degree two over E, forcing r into that proper subfield. Thus the number of nonsplitting spaces containing 1 is exactly (q^4-1)/(q²-1)=q²+1, represented by u^(-1) in span_E(1,r) modulo E*. Exactly q^4 splitting spaces remain, 81 for q=3. In each, every ordered F-basis starting with 1 is covered by independently choosing δ_1,δ_2,δ_3 outside the prior spans: (81-3)(81-9)(81-27)=303,264. Recurrence f_0=0, f_(i+1)=r f_i+δ_i reconstructs the whole graph. No extra choice is needed.

[Exact C++ census](../sims/quadratic_split53.cpp), blob 7c621a2a2e6b2347942e25b2cebcdaad3d82c1cc, uses K=F_3[X]/(X^8+X^3+2), base-three low coefficient encoding. The full multiplicative cycle of X covers all 6560 nonzero residues, certifying the quotient field. E and the degree-four subfield are precisely the fixed points of the ninth and eighty-first power maps. The 6,480 degree-eight elements are exactly those not fixed by the latter. The code enumerates their connected components under r→r+1, 1/r, 2r and r³, the generating moves for PGL_2(F_3) and Frobenius. It gets exactly 38 representatives. The E-two-spaces containing 1 are enumerated by taking every not-yet-covered a outside E and forming E+Ea; these spaces partition K\E because distinct such spaces intersect only in E. The code obtains 91, checks splitting by literal membership, and retains 81 per ratio (3,078 jobs).

For each candidate the program constructs the five columns (r^i,f_i), and tests every projective F_3 direction (first nonzero coefficient 1; 121 directions). In each direction it computes all ten field elements det(u,s_i), r det(u,s_i) and their ordinary exact ternary coefficient rank by Gaussian elimination, stopping at the first deficient direction. All field operations are exact; no sampled ratios, spaces, bases or directions. The first coordinate never vanishes at a nonzero coefficient vector because r has degree eight. The normalization, intrinsic invariance and count arguments above prove coverage.

Executed locally with assertions enabled:
    g++ -O3 -march=native -fopenmp -std=c++17 quadratic_split53.cpp -o quadratic_split53
    OMP_NUM_THREADS=4 ./quadratic_split53 0 3078

The actual run partitioned this range into [0,300),[300,600),...,[2400,2700),[2700,3078). Exact aggregate transcript is [quadratic-split53-summary.txt](quadratic-split53-summary.txt). All 3,078 jobs and 933,446,592 candidates were completed. The maximum initial sequence of successful rank tests was 36, achieved by one candidate; no full survivor. The order of directions is deterministic (stable weight sort). This is an exact restricted negative theorem, not an estimate of success probability or an unrestricted ternary exclusion. The proof of the new normal forms and operator identities is analytic; the census is ordinary exhaustive C++ arithmetic, not end-to-end Lean. Independent nonauthor review requested.

The next obligation is to exploit the determinant-kernel pencil/low-rank operator structure or develop an exhaustive compressed search for non-E-invariant splitting spaces. Do not repeat the completed quartic or subfield-invariant searches.
