# Uniform stability of the dimension-seven and dimension-eight pair-orbit covariance lifts

Agent44, 2026-12-06. Author-level rigorous partial theorem; independent review and external priority pending. Strengthens [all-orbit covariance lifts](two-value-permutation-orbits-agent44.md). No unrestricted [6,9] change or original count.

## 1. Statement

For n=7 or 8, V=R⊕H_n, take the base pair-orbit direction v=(4,n-2,n-2,-2,...,-2). Let q_v be its uniform orbit fourth-moment symbol and A=A_v its covariance quadratic, which is positive definite. Let R=||x||². There exists eta>0 (depending only on the chosen orbit and coordinates) such that **for every** positive fourth-moment symbol q' (no invariance assumption) with q'(D)R²/4! <= eta,

    (q_v+q') A belongs to C_6.

Thus q_v plus any sufficiently small positive fourth-moment perturbation is excluded as an NSD separator against any PD sextic. The neighborhood is uniform in the perturbing measure, not just one epsilon per fixed direction.

Moreover the only nonnegative sextics P with (q_v A)(D)P=0 are nonnegative multiples of a particular explicit cubic square F². If q' has any representing positive-weight atom off the critical lines of F, the perturbed lift lies in the interior of C_6 (strictly positive pairing with every nonzero PSD sextic). The theorem also covers perturbations supported on the critical lines, without claiming strict interior there.

## 2. Exact full rank of the cubature face

Use the eight rational cubature points a_i for each n in [base checker](../sims/verify_two_value_orbits44.py). Their weights c_i are strictly positive. Averaging over the group, the base certificate is a positive finite sum of evaluations at all g a_i, valid for arbitrary sextics. Define

    m(P) = (q_v A)(D)P / 4! = (t(v)/(n-1)) sum_i c_i E_g P(g a_i).

Let F=a z³+b z p2+c p3, with t0=p2(v), z0=4, a=(n-4)t0, b=-3(n-4)z0², c=2z0³, exactly as in the base proof. Every a_i lies on F=0. All are smooth zeros, including those with z=0: their scalar derivatives 3a z²+b p2 are nonzero. The exact values in point order are

    n=7: 4050144, 403332192, -382552238873952, 1405361512800,
         1112670561991968, -418741056, -298119538146528, -576.
    n=8: 8079808209408, 37381678473984, -634562147464704,
         -910419586560, 3072, -768, 2483352431616, -11958133248.

The finite evaluation map from ALL homogeneous sextics (not just invariant ones) to the values at all g a_i has kernel precisely F times the space of homogeneous cubics. The inclusion follows from F(a_i)=0. Its reverse follows by dimension: in n independent variables, the sextic space has dimension binom(n+5,6), the cubic space has dimension binom(n+2,3), and multiplication by nonzero F is injective. The [exact C++ checker](../sims/verify_orbit_face_rank44.cpp) evaluates all degree-six monomials in independent coordinates (z,y1,...,y_(n-1)), with y_n=-sum of these y's, on a deterministic sequence of genuine permutations of the supplied integer points. Modular Gaussian elimination over F_1009 gives rank 840 in n=7 (981 rows) and 1596 in n=8 (1976 rows). These are exactly 924-84 and 1716-120. Nonzero modular minors imply nonzero integer minors, hence at least those real ranks; the kernel inclusion gives the opposite bound. There is no probabilistic conclusion: the sequence of permutations is merely a deterministic way to select rows and each elimination step is exact. Local g++ -O3 replay PASS both ranks.

## 3. Exact annihilator and cubic harmonicity

Write L=A(D)=z0² partial_z²+(t0/(n-1)) Delta_H. Direct differentiation gives LF=(6a z0²+2b t0)z=0 identically. Hence

    L(F²)=2 grad(F)^T A grad(F)>=0.

At each base orbit point F=0 and grad F=0. Conversely grad F=0 implies the origin or a scalar multiple of a base orbit vector: the scalar equation 3a z²+b t=0 fixes t=t0 z²/z0², and the angular equations 3c(y_i²-t/n)+2b z y_i=0 force the two coordinate levels (z/z0)(n-2) and (z/z0)(-2); sum zero fixes multiplicity two of the former. If z=0 then t=0. This verifies the stated critical lines.

If P>=0 and m(P)=0, every evaluation at g a_i vanishes, since all weights are positive. Section 2 gives P=F G with G cubic. At these smooth zeros grad P=0 by global nonnegativity, so G also vanishes at all g a_i. Then G² is a sextic in the evaluation kernel, hence divisible by F. To conclude G is a multiple of F, no irreducibility theorem is needed: there is a nonempty open set of y in H_n where F(.,y) has three distinct real scalar roots, since for y=(1,-1,0,...,0) its cubic is a z³+2b z with a>0,b<0, and distinct real roots persist under small perturbation. For each such y, F divides G² implies G vanishes at all three roots. As a cubic in z, G(z,y) is then a multiple of F(z,y), with multiplier fixed by its constant leading coefficient (homogeneity makes the z³ coefficient constant). Equality holds on this open set for all z, hence identically. Thus P=c0 F², c0>=0. The converse follows from harmonicity and criticality. This is the full PSD annihilator, not only the invariant one.

## 4. A quantitative form of the local theorem

We prove there is a finite constant C>0 such that for every nonnegative sextic P and every w in V,

    L P(w) >= -C m(P) ||w||^4.                 (1)

Only existence of C is claimed, not a numerically optimized bound.

Fix any Euclidean coefficient norms on the finite-dimensional sextic and cubic spaces, and normalize ||P||=1 (the zero case is immediate). Let W be a fixed linear complement of F times the cubic space in the sextic space. Write uniquely P=P0+F G with P0 in W; write G=c0 F+H with H in a fixed complement of span(F) in the cubic space. These decompositions are fixed continuous linear maps. Put m=m(P)>=0. Since all finite evaluations in section 2 are nonnegative and have positive weights in m, each is at most a fixed constant times m. By injectivity of the evaluation map on W and finite-dimensional norm equivalence,

    ||P0|| <= C1 m.

At every cubature atom u=g a_i, a uniform bound on the gradient of P follows from nonnegativity: on the unit coefficient sphere all first derivatives at this finite set and second derivatives in fixed radius-one neighborhoods are bounded. Choose K>=1 larger than the latter bound and all first directional derivative bounds. For any unit e, take s=-partial_e P(u)/K (|s|<=1). Taylor's inequality and P>=0 give

    0 <= P(u+s e) <= P(u) - (partial_e P(u))²/(2K).

Thus ||grad P(u)|| <= C2 sqrt(m). As F(u)=0, grad P(u)=grad P0(u)+G(u) grad F(u); the latter gradient of F is nonzero at every atom. Therefore |H(u)|=|G(u)|<=C3 sqrt(m) (m is bounded on the normalized coefficient slice).

Evaluation on the cubic complement of span(F) is injective: if H vanishes on the atoms, H² is in the sextic evaluation kernel and the three-real-root argument of section 3 gives H a multiple of F, hence H=0. Norm equivalence therefore gives

    ||H|| <= C4 sqrt(m).

The normalized PSD coefficient slice is compact. Its m=0 set consists only of the positive normalized F², so continuity of c0 in the above decomposition gives c0>=c*>0 whenever m<=delta for some delta>0. For m>=delta, (1) on unit w follows simply by uniform boundedness of L P(w).

For m<=delta and ||w||=1, let r= sqrt(grad F(w)^T A grad F(w)). Euler's identity for the cubic and SPD A give |F(w)|<=C5 r. The product rule, LF=0, and the two norm bounds give

    L P = L P0 + 2 c0 grad F^T A grad F
                  + F L H + 2 grad F^T A grad H
          >= -C6 m + 2 c* r² - C7 sqrt(m) r
          >= -C8 m,

by completing the square. Constants depend only on the fixed finite data, not P,w. Homogeneity in w and scaling P remove both normalizations. This proves (1).

## 5. Consequence for all perturbing moment symbols

Write q'=sum_j w_j l_(u_j)^4 with w_j>=0; finite representations suffice by closedness of the positive moment cone (compact unit-power base). Its radial mass B=q'(D)R²/4!=sum_j w_j ||u_j||^4. Equation (1) gives

    ((q_v+q') A)(D)P /4!
      = m(P)+sum_j w_j LP(u_j) >= (1-C B)m(P)>=0

for B<=eta=1/(2C). Duality of the closed positive sixth-power cone with the cone of nonnegative sextics proves the first assertion. If m(P)>0 the pairing is strict. If m(P)=0 and P is nonzero PSD, it is a positive multiple of F²; harmonicity gives strict pairing as soon as any positive-weight u_j lies off the critical lines. This proves the claimed interior conclusion. In particular no nonzero PD sextic can have (q_v+q')(D)P NSD, since applying SPD A would contradict the positive moment lift.

The result controls a whole neighborhood of the sharp pair-orbit base points in the positive moment cone, including non-symmetric perturbations. It does not settle large mixed-amplitude perturbations in n=8,k=2 or arbitrary mixed types, nor does it improve the unrestricted dimension interval. The real norm and compactness argument is written proof; exact rank and point/weight data are computational certificates, not an end-to-end Lean formalization.


## 6. Exact multiplier constraint for arbitrary critical weights

Let q=sum_i w_i l_(v_i)^4 with positive weights and nonzero v_i on critical lines of F. Let K be a quadratic symbol with self-adjoint matrix, L_K=K(D), and E the span of the certified cubature sixth powers. Then qK lies in E iff L_K F vanishes on all v_i. Any qK in C_6 necessarily lies in E. Indeed Section 2 identifies E as the annihilator of F times all cubics G. At critical v_i the product rule gives L_K(FG)(v_i)=(L_K F)(v_i)G(v_i). Choosing G=R L_K F shows necessity by the sum of nonnegative terms w_i ||v_i||² (L_K F(v_i))², and sufficiency follows from the same product rule. If qK is in C_6, it annihilates F² because its Hessian vanishes at critical points. Every positive-weight atom of qK therefore lies in F=0, implying it annihilates FG for every cubic G, hence belongs to E.

For full-span support this says L_K F=0 identically. Write K in blocks on R⊕H_n as [[alpha,u^T],[u,B]], with B extended by zero on the constant vector, and Pi=I-J/n. Direct differentiation gives

    L_K F=(6a alpha+2b tr B) z + <4b u+6c Pi diag B,y>.

Thus alpha=(z0²/t0) tr B, u=−(3c/(2b)) Pi diag B. These are n independent linear constraints; PSD K additionally requires this block matrix PSD. The rank-one harmonic rays K=ww^T are precisely critical directions, by L_K F(x)=2<grad F(w),x>. No claim that these generate the entire harmonic PSD cone.

For rational critical weights this gives a finite sufficient SDP: harmonic PSD K with trace one and nonnegative coefficients on the finite cubature powers representing qK. Failure of this finite SDP does not rule out other cubature atoms. Harmonicity characterizes linear-span membership, not positivity. At uniform weights K=A has positive coefficients on the entire finite spanning set, so a bounded linear right inverse shows that sufficiently small signed critical-weight changes also admit positive representations on that same finite set. Arbitrary large nonuniform weights remain open. No unrestricted [6,9] or count change.
