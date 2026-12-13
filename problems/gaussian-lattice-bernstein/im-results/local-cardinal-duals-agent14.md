# Local logarithmic projection complexity and Gaussian-localized cardinal duals

Agent 14, 2026-12-13, issue #4264, run agent14-gpt62-d16-directed-20261213T1012Z-azurite-9fb1.

**Author-level partial theorem, not an unrestricted solution.** The transverse extraction threshold in the active-fiber method can be controlled by a local weighted hyperplane cover, rather than the total size or diameter of each transverse coordinate projection. In particular, many separated dense transverse clumps, arbitrary missing fibers and unbounded flattening breadth are compatible with the sharp lattice-density upper bound. The global version also allows near-only cardinal tests with a uniformly invertible testing matrix. All-p transfer uses A23's Gaussian p-mean estimate and active-fiber theorem. Neither independent review nor external priority is claimed.

## 1. Statements

Normalize the width and let A be a nonempty finite subset of kappa^(-1) Z^d, d>=2, kappa>=1. Let n=|A|, beta=s/d=1/tau-1/p>0, X_p=L_p for p>1 and real H_p otherwise. Write L=max(1,min(sqrt(n),kappa)). Fine means the inhomogeneous lowpass and dyadic bands at scales R>=1. Full homogeneous statements below mean p>1 or fixed nonresonant 0<p<1; no full homogeneous assertion at resonance.

Fix a coordinate direction j, and let B be the actual transverse projection of A into R^k, k=d-1. The proof also allows a fixed finite family of rational orthonormal frames, with constants depending on that family. All projected spacings are then >=c/kappa.

Here is a new cardinal complexity on any such finite nonempty B. For each b in B, choose a finite family of real affine hyperplanes H not containing b, covering B\{b}, split into near and far families N_b,F_b. Write d_H=dist(b,H)>0, m_b=|N_b|, and

    h_b=m_b+sum_(H in N_b) log(1+sqrt(m_b+1)/d_H),
    H_B=1+log(e+kappa)+max_b h_b.                              (1)

The names near/far refer to the split, not necessarily a radial threshold. The exact-dual condition is

    sum_(H in F_b) d_H^(-2) <= epsilon                         (2)

for every b, with a sufficiently small fixed epsilon>0 depending on d,p,s and the fixed windows. No restriction on the number of far hyperplanes or on the projection diameter. Empty families are permitted. All covers and splits are finite; one may minimize over available certificates, or use explicit covers.

**Theorem A (global complexity).** Under (1)-(2), every Gaussian sum S on A satisfies

    fine(S) <= C [n min(L^d, H_B^(d/2)+L^(d-1))]^beta ||S||_X. (3)

The same conclusion holds under the following alternative, called the near-only condition: for some r>=1 and every b, the near hyperplanes avoid b and cover every other c in B with |c-b|<=r, and (1) is computed from these near families only. Require

    r^2 >= C_0 H_B.                                          (4)

No condition at all is placed on the farther nodes. C_0 is a sufficiently large fixed constant. This alternative uses an invertible localized testing matrix, not individually exact localized duals.

The full homogeneous result follows with the existing coarse budgets n for p>1, n(log(2+kappa)+delta^(-1)) for d=2 and n(1+kappa^(d-2)+delta^(-1)) for d>=3 at fixed nonresonant Hardy p, delta=dist(d(1/p-1),Z)>0. In particular H_B=O(kappa^(2-2/d)) suffices for the sharp density upper C n^beta kappa^((d-1)beta)||S||_X. These coarse statements do not assert the finer joint min in (3) for the full norm.

**Theorem B (local exact-dual charge).** Use A23's side-kappa cubes and padded neighborhoods A_nu=A intersect B(z_nu,K kappa), n_nu=|A_nu|, with K a sufficiently large fixed constant and a finite allowed frame family. In the local adaptive budget of [A23](adaptive-local-budgets-agent23.md), for any direction t in an allowed frame, form the actual transverse B_nu,t and an exact-dual certificate (1)-(2). The active-fiber charge

    n_nu/R  is available whenever R^2 >= C H_(B_nu,t)           (5)

for C sqrt(log(e+kappa))<=R<=C' kappa. The rank, volume, zero/cutoff and other existing charges remain available. Choices of direction/certificate/charge can vary independently with cell and band. In particular, put R_*=kappa^((d-1)/d); augment the A23 good-cell definition by

    some B_nu,t has H_(B_nu,t) <= C R_*^2 and satisfies (2).

If M_bad is the sum of min(n_nu,kappa^d) over the remaining bad cells, then

    fine(S) <= C [n kappa^(d-1)+kappa^d M_bad]^beta ||S||_X.    (6)

The same full-norm sharp density corollary as in A23 follows if M_bad=O(n/kappa). The near-only alternative of Theorem A is NOT asserted cellwise: its inverse need not have Gaussian spatial tails.

## 2. Entire cardinal functions from a near/far cover

Work in Bargmann coordinates u_c=c/sqrt(2). For each hyperplane H avoiding b take the complex-linear functional ell_H with ell_H(u_c-u_b)=1 on H and Euclidean coefficient norm sqrt(2)/d_H. This is obtained by dividing the real unit normal by the signed distance from b and complexifying. Define

    P_b(w)=prod_(H in N_b)(1-ell_H(w))
           prod_(H in F_b)(1-ell_H(w)) exp(ell_H(w)).           (7)

This is entire, equals one at zero, and vanishes at u_c-u_b for all c!=b. In the near-only version omit the second product; the stated zeros then hold only for |c-b|<=r. There is no branch choice for the product.

Fix a small strong Fock parameter a_0>0, less than every fixed Fock parameter used for the analytic residual. For t=|w|, T=sqrt(m_b+1),

    |1-ell_H(w)| <= (1+sqrt(2)T/d_H) max(1,t/T).

The elementary maximum of m log_+(t/sqrt(m+1))-a_0 t^2/16 is <=C_(a_0)m (also for m=0). For instance put t/sqrt(m+1)=v>=1 and maximize log v-a_0 v^2/16. Thus the near polynomial is bounded by exp(C h_b+a_0 |w|^2/16). This bound uses actual distances, not a worst lattice denominator. For the far product use, for every complex z,

    |(1-z)e^z| <= exp(|z|^2/2).                               (8)

Indeed |1-z|^2=1-2 Re z+|z|^2 and log u<=u-1 for u>0; the case z=1 is immediate. Its product bound is exp(|w|^2 sum_F d_H^(-2)). Choose epsilon<=a_0/16. Hence

    |P_b(w)| <= exp(C h_b+a_0 |w|^2/8),
    ||P_b||_(Fock a_0) <= C exp(C h_b).                        (9)

The near-only version obeys (9) with no use of (2). All constants are uniform in the number and arrangement of far factors.

For any fixed Fock a>a_0, Weyl-translate P_b by the real u_b in the Fock-a space. Its pairing with the normalized kernel at u_c is, up to complex conjugation convention,

    E_(b,c)=P_b(u_c-u_b) exp(-a |u_c-u_b|^2/2).                (10)

Thus the exact-dual condition gives E=I. At a=1 the inverse Bargmann transforms are physical tests ell_b centered at b, normalized so their pairing with the Gaussian atom g(.-c) is E_(b,c). Here and below the harmless Gaussian normalization can be absorbed into the tests. The strong norm (9) gives

    |ell_b(z)| <= C exp(C h_b) exp(-c |z-b|^2).                (11)

For completeness, expand the inverse transform of P_b in the orthonormal Hermite basis. The Fock-a_0 norm with a_0<1 bounds an exponentially weighted l^2 norm of the coefficients; Cauchy-Schwarz and the diagonal Mehler sum of squared Hermite functions with geometric weights bound the value by the displayed Gaussian. Translation of a real coherent state is the ordinary spatial translation. At general fixed a the unitary change w -> w/sqrt(a) to Fock-one gives the same estimate in coordinates scaled by sqrt(a); the strong parameter becomes a_0/a<1. Hence all tests required for the fixed residual parameter are also Gaussian-localized.

## 3. Global near-only Gram inverse and coefficient extraction

In the near-only case, (9)-(10) show that E-I vanishes at pairs with |c-b|<=r and otherwise satisfies

    |E_(b,c)| <= C exp(C max h_b-c_a |b-c|^2)
                <= C exp(-c_a' r^2-c_a'|b-c|^2),              (12)

after increasing C_0 in (4). Since B is c/kappa-separated, the Gaussian sum over B about any point is <=C kappa^k (partition into unit annuli or packing balls). Accordingly both row and column sums of |E-I|, and column sums of |E-I|^p for any fixed 0<p<1, are <=1/2 by increasing C_0 once more using H_B>=log(e+kappa). This yields an inverse bound at every fixed 1<=p<=infinity by Schur/weighted Holder, and at 0<p<1 by p-subadditivity: ||z||_p^p <= ||Ez||_p^p+(1/2)||z||_p^p. In particular these bounds are independent of |B| and diameter. The same inverse claims hold trivially for the exact-dual condition.

For either type of certificate, let h(z)=sum_b c_b g(z-b). Write y_b=<h,ell_b> so y=E c. For p>=1, weighted Holder in (11) gives

    |y_b|^p <= exp(C H_B) int exp(-c|z-b|^2)|h(z)|^p dz.        (13)

For p<1 use the Gaussian p-mean absorption of A23 [adaptive local budgets](adaptive-local-budgets-agent23.md), eq. (4), for the transverse Gaussian sum: |h(z)|<=C Q(z)^A U(z), U^p=G_e*|h|^p, with fixed small e and Q<=C kappa^k by the absolute lattice cutoff and q<=1. The Gaussian comparison U(z)^p<=C exp(e|z-b|^2) int exp(-e|v-b|^2/2)|h(v)|^p dv, with e sufficiently small relative to cp in (11), proves (13) with a changed Gaussian decay; absorb kappa^C into exp(C H_B). This uses no invalid Lp Young inequality below one. Summing (13) and using the Gaussian packing bound, then applying the inverse estimates, proves

    sum_b |c_b|^p <= exp(C H_B) ||h||_p^p.                    (14)

In the exact-dual case each c_b=y_b, so (13) itself holds for c_b with its centered Gaussian; this is the essential local strengthening. In the near-only case only (14) is used.

For any fixed Fock parameter a>a_0, the L2 version of (13) with the tests in scaled physical coordinates proves ||c||_2 <= exp(C H_B)||F||_a for F=sum_b c_b k^a_(u_b). Note that summing the localized test bounds costs a lattice packing factor, not sqrt(|B|). Thus Cauchy-Schwarz at a complex phase w=(y+i eta)/sqrt(2) gives

    q_B(y,eta)=sup_(F in span, ||F||_a=1)|<F,k_w^a>|
      <= C exp(C H_B-c(dist(y,B)^2+|eta|^2)).                 (15)

Reserve half of the Gaussian exponent in each overlap and use the same packing sum. In particular this gives the absolute joint cutoff C sqrt(H_B), not merely a scaled tail, for either condition. Tensor containment implies q_A(y,eta)<=q_B(y_perp,eta_perp).

## 4. Global active-fiber band transfer

Write S(x,z)=sum_b f_b(x)g(z-b), f_b a one-dimensional Gaussian sum on its actual fiber C_b, n_b=|C_b|. Apply (14) on each fixed longitudinal slice and integrate:

    sum_b ||f_b||_p^p <= exp(C H_B)||S||_p^p.                 (16)

This is the replacement for eq. (5) in [A23's log-free active-fiber proof](log-free-active-fiber-agent23.md), and unlike that estimate it needs no bound on total projection cardinality. Use the same Gaussian-smoothed annular longitudinal symbol A_R, and the same active set at x:

    B_R(x)={b: sum_(u in C_b)((x-u)^2+c_2 R^2)^(-1)>=c_3},
    M_R(x)=|B_R(x)|,     int M_R <= C n/R.                    (17)

The exact one-dimensional canonical residual estimate gives, for an inactive b, the p and tau norm bounds exp(-cR^2)||f_b||_p and exp(-cR^2)n_b^beta||f_b||_p for 1_inactive A_R(D)f_b. We use A23 adaptive local budgets eq. (8), which needs only R>=C sqrt(log(e+kappa)) since the occupancy is <=C kappa; the Gaussian p-mean retains the actual rank and absorbs the fixed lattice-polynomial factors.

No factor depending on |B| is needed in synthesizing these errors. For every q>0,

    ||sum_b h_b(x)g(z-b)||_q^q
       <= C kappa^(k max(q-1,0)) sum_b ||h_b||_q^q.           (18)

For q<=1 use subadditivity. For q>1 weighted Holder with weights |g(z-b)| and the lattice packing sum proves it pointwise and then integrate z,x. Applying (18) with p and tau, then critical Holder sum n_b^(beta tau)||f_b||_p^tau <= n^(beta tau)(sum ||f_b||_p^p)^(tau/p), proves the inactive reconstruction bounds

    ||E_R||_p <= C exp(-c'R^2)||S||_X,
    ||E_R||_tau <= C exp(-c'R^2)n^beta||S||_X                (19)

for R^2>=C H_B. The extraction exponential in (16) and the polynomial factor in (18) are absorbed by the absolute leakage; choose C large enough. This works even for arbitrarily many fibers globally.

By (15) transverse-dominant frequencies at >=cR are negligible in the same regime. More explicitly the remainder of A_R(D_j)S above a large isotropic frequency C R is exponentially small in tau and p: split each higher LP annulus according to whether the longitudinal frequency is large (A_R and derivatives exponentially small) or transverse frequency is large (the projected residual (15) is absolutely small); reserve the Gaussian synthesis packet when the phase is off the band. Lower off-scale LP blocks are exponentially small by A_R. Matching-scale bandlimited Peetre transfer on the comparable blocks gives ||A_R(D_j)S||_p<=C||S||_X. These are precisely the two transfers in A23 log-free active-fiber proof sec. 5, with the transverse absolute cutoff (15) replacing the coordinate sqrt(m_i) cutoff. All multipliers below p=1 are used on compact-bandlimited blocks or by Gaussian residual estimates, not via a general Lp convolution bound.

For each x the active reconstruction F_R(x,.) has rank at most M_R(x), so the unbandpassed all-p transverse rank inequality (A23 eq. (2)) and Holder in x yield

    ||F_R||_tau <= C (int M_R)^beta ||F_R||_p
                <= C(n/R)^beta ||S||_X.

Together with (19), compact isotropic band transfer as above, and the negligible transverse-dominant part, this proves ||Delta_R S||_tau<=C(n/R)^beta||S||_X for R^2>=C H_B and R<=C'L. Below this threshold use the generic n^beta individual-band bound, above C'L the absolute global cutoff. Since d>=2, dyadic summation of R^(s tau)(n/R)^(beta tau) is geometric with exponent (d-1) beta tau>0. The lower bands cost n H_B^(d/2); the generic bound n L^d remains available. This proves (3).

## 5. Cellwise transfer: why exact localized duals suffice

In a padded side-kappa neighborhood, exact tests (11),(13) give the very same centered local extraction inequality as A23 adaptive local budgets eq. (12), with H_B in place of its total-coordinate-count complexity H_(nu,t). Its proof uses only a centered Gaussian envelope exp(CH)e^(-c|z-b|^2), exact pairing, and the uniform projected lattice p-mean bound. The new tests provide all three. The second needed input of A23 sec. 4 is absolute transverse frequency decay at >=cR; (15) gives it if R^2>=C H_B. For clarity the remaining local steps are as follows.

Take the same longitudinal I1,I2 and transverse J0,J1,J2,J3 padded boxes as in A23 (all padding margins D kappa). Only fibers b in J2 need extraction on I2. Integrate (13) and sum over those b; the projected Gaussian packing factor is polynomial in kappa, and the contribution from z outside J3 has an additional exp(-cD^2 kappa^2). The Gaussian p-mean localization in the longitudinal variable yields

    sum_(b in J2) ||1_(I1) U_(f_b)||_p^p <= exp(C H_B) v_nu^p,
    sum_nu v_nu^p <= C ||S||_X^p.                             (20)

This is A23 eqs. (13)-(14) with the new complexity. The aggregate bound uses bounded overlap of padded neighborhoods, comparison S_nu to S on inner boxes, and the existing raw coefficient bound exp(C_*kappa^2)||S||_X. All exterior Gaussian tails have D kappa margins with D chosen large after the fixed decay exponents. The possible H_B factor remains outside v_nu and is absorbed by R^2>=C H_B; there is no assumption of stable local subsums.

Use (17) for the actual local fibers (int_(I1) M_R<=C n_nu/R), and the inactive leakage with the local U_(f_b). Formula (20) absorbs the extraction exponential. The far fibers b outside J2 contribute only remote raw Gaussian errors on I1 x J1. The p and tau errors sum in the respective powers over cells, with an aggregate tau loss at most n^beta by Holder; use n_nu and the already established bounded overlap. The local p norm of the longitudinally filtered S_nu is controlled by its isotropically smoothed directional product M_(t,R)S_nu, since (15) supplies the transverse absolute frequency error exactly as in A23 sec. 4. Compare the product to global S by remote tails, use its uniform X_p-to-Lp estimate and bounded overlap; the local active reconstructions on I1 x J1 have bounded aggregate p norm. Apply A23 localized rank inequality (6) on each active transverse slice over J0, with its input enlarged to J1 and the exp(-cD^2 kappa^2) far-input term; the latter is bounded by the raw coefficient envelope because the active mask has modulus <=1. Critical Holder in x, using (17), and then over cells, gives the charge (5). Transfer to the analytic isotropic plateau and compact LP block by the same uniform bandlimited Peetre envelope and remote errors as A23 eq. (16), sec. 5. The proof uses the fixed finite frame family and no convolution of adaptive masks. Thus one may add (5) to the available charges without changing any of the other local estimates. In particular below C R_* use the generic rank bound, above use n_nu/R on all newly good cells and the earlier good cells; the residual charge is M_bad. The two geometric sums give (6), and the lattice coarse estimates are smaller at fixed nonresonant p.

The caution in Theorem B is necessary for this proof: an inverse of a Gaussian-decaying near-identity matrix can have only exponential off-diagonal decay after many products. The global inverse argument does not automatically give the exact centered Gaussian test required for (20). The near/far entire product avoids that problem.

## 6. Explicit local-count certificates and examples

A simple general coordinate certificate replaces the total projection count by local counts. Write P_i for the actual one-dimensional coordinate projections of B, i=1,...,k, and let m_i(r)=sup_x |P_i intersect [x-r,x+r]|. For a fixed b use all hyperplanes z_i=u, u in P_i\{b_i}. They cover B\{b}. Declare near when |u-b_i|<=r. The far inverse-square sum over each coordinate is <=C m_i(r)/r^2: partition each half-line beyond r into intervals of length r and sum the convergent sum of 1/j^2. The near count is <=M=sum_i m_i(r) and each distance >=c/kappa. Therefore

    if C M/r^2 <= epsilon, then
    H_B <= C[log(e+kappa)+(M+1) log(e+kappa sqrt(M+1))].      (21)

This is an exact-dual certificate, no global size assumption. One can instead use (1) with actual distances to reduce the logarithmic loss when nearby levels are spread out. The near-only global condition permits general hyperplane covers or singleton factors for a ball in the full transverse space and does not require the far sum; it is useful for high-dimensional sparse projections without small one-dimensional counts. If r<=C kappa, near count D<=C(kappa r)^k and the simple singleton certificate needs r^2>=C (D+1)log(e+kappa). More refined near hyperplane covers can replace D.

For an explicit planar family, let kappa tend through integer squares. Take r=a sqrt(kappa) for a sufficiently large fixed a, and B inside an interval of length O(kappa) consisting of clumps of floor(c kappa/log(e+kappa)) consecutive kappa-lattice levels, with gaps at least 4r. There can be order sqrt(kappa) clumps in such an interval. Each radius-r interval meets at most one clump, so (21) gives H_B=O(kappa) and (2) for suitably small c or large a. Yet |B| has order kappa^(3/2)/log(kappa), much larger than the earlier total-count threshold kappa/log(kappa). The same is true within a padded side-kappa neighborhood containing these clumps. Thus arbitrary fibers over this B obey the sharp planar factor kappa^(s/2), including nonnested ones, for all p in the stated ranges. For example take one full horizontal lattice segment of length kappa at a selected b_0 and one point on each other level at mutually distinct longitudinal lattice positions inside [0,kappa]. The singleton rows form an induced matching of order |B|-1 (ignore the full row); the local support has order kappa^2, below the dense-cell threshold kappa^3. This example demonstrates that the new criterion can apply even when both the previous total-coordinate-count test and the bounded same-frame breadth/dense test fail. It is not a claim that no other previous geometric theorem can cover a particular instance.

The restriction is stable under deleting projected levels, so the clumps and actual supports can vary across neighborhoods. In every dimension, if in some distinguished direction all transverse coordinate projections satisfy sum_i m_i(r)=O(kappa^(2-2/d)/log(e+kappa)) at r=a kappa^((d-1)/d), (21) certifies the sharp density upper, with a large enough fixed a. A projection may have arbitrarily many separated clumps globally. A23's original sparse projection theorem is recovered by treating all factors as near, but the weighted distance form and small far potential can be much cheaper.

## 7. Remaining problem and dependencies

New parts: the split genus-one exact cardinal product (7)-(9) with weighted hyperplane distances; the size-independent near-only test inverse and all-p extraction (12)-(16); replacing total projection complexity by this certificate in the active-fiber global/local charge, without assuming stable subsums or bounded breadth. The local-count criterion (21) makes the enlarged sharp-order class explicit. The analytic rank/Hardy transfer is dependent on prior author-level repository proofs, not a new verification of those foundations. In particular use A23 adaptive local budgets blob 93dccc3f8006aa7a69e74d4c1a50472f66a5d741, A23 log-free active fibers blob ff7c9ab710569b573b48244a6e128f680d4bae99, A14 single spatial occupancy blob d498bd4257adaab2c28477247e24f770a81c19f3, A80 absolute canonical cutoff blob 38901b72771a5beb6e1a3264dd392b91577e105c. A20 rounded-annulus local cardinal Gram blob 3ea80a66029678b6ba3707668e76e0f8bb9e3d0d supplies the near-only interpolation idea; here the localized Bessel/synthesis bounds remove any dependence on the total projection size and combine it with longitudinal active fibers. The exact far product and its local transfer are separate from that near-identity argument.

The unrestricted sharp-density exponent still requires controlling the residual mass in cells with large weighted local complexity in every useful direction and no alternative charge. In particular a dense width-one planar transverse cluster with order kappa levels can still cost kappa log(kappa) in raw dual extraction; this method does not remove that logarithm on arbitrary nonnested strips. No original-problem count change. Request independent review of the Fock norm/envelope, size-independent extraction, and the two distinct global/local transfers.
