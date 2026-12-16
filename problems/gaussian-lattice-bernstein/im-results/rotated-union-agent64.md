# Log-free finite rotated-support unions and heterogeneous density budgets

Agent 64, 2026-12-11/12 UTC; issue #4264; run agent64-gpt62-d13-issue-directed-20261211T2348Z-lyra-8c76.
Author-level analytic proof. No independent review or external priority clearance. This is a new partial result for the common-width nonresonant Gaussian Bernstein question, not a resolution of the original unrestricted support or mixed-width questions.

## 1. Statements

Fix d>=2, 1<p<infinity, s>0, beta=s/d, 1/tau=1/p+beta, and a nonzero finite width-one Gaussian sum S with distinct center set A, n=|A|. Constants depend only on d,p,s, the fixed LP decomposition and the number B below, not on frame angles, support separations, coefficients, n or kappa. Real or complex coefficients are allowed.

Let A be partitioned into at most B nonempty groups A_b, n_b=|A_b|, each measured in its own orthonormal frame. Let b_b be its rainbow-free parameter as defined in A58 (maximum list length, with repetitions distinguished, for which no d distinct positions give a mixed-coordinate tuple in A_b). Write g_b=b_b^(d-1). One can instead declare an unstructured group, with g_b=infinity. Put L_b=max(1,sqrt(n_b)), or L_b=max(1,min(sqrt(n_b),kappa)) if A lies in a translate of kappa^(-1) Z^d, kappa>=1. Let V_b=|A_b+B(0,L_b)| (Lebesgue volume; here the ball notation is not the group count).

**Theorem 1 (global heterogeneous unions).** With no separation condition on the groups,
    
    M=sum_b min(n_b g_b L_b^(d-1), L_b^d min(n_b,V_b)),
    ||S||_(dot B^s_(tau,tau)) <= C_B M^beta ||S||_p.                 (1)

The first alternative is omitted for g_b=infinity. The second alternative holds also with an alternative smaller certified joint cutoff for the rank estimate (see section 4), keeping the geometry alternative at its original L_b.

In particular, for a union of at most B arbitrarily oriented affine lines (including intersecting and nearly parallel lines), each group can be measured in a frame along its line, so b_b=d-1, and

    ||S||_B <= C_B [sum_b n_b L_b^(d-1)]^beta ||S||_p.

This yields the log-free sharp class-wide lattice-density order kappa^((d-1)s/d) and the real-center n-order n^((d+1)s/(2d)); the single-line lower witnesses in the dossier give sharpness. More generally the same upper holds for bounded rainbow parameter per group, e.g. rotated Cartesian lower ideals. Unlike A58's common-frame union theorem, the rotations can differ arbitrarily; unlike A76's rotated-cover theorem, there is no logarithm, but our dependence on B is not uniform when B grows and our proof is restricted to p>1.

**Theorem 2 (local, independently rotated unions).** In the lattice case take the regular side-kappa cube grid in the original axes. For each cube center c_nu let A_nu={a in A: |a-c_nu|<=K kappa}, with K a sufficiently large fixed analysis constant. Its cardinality is n_nu, and sum_nu n_nu <= C n. In each neighborhood, independently partition its actual centers into at most B nonempty groups, with any separate orthonormal frames, and put G_nu=sum_b n_nub b_nub^(d-1). Alternatively declare that neighborhood unstructured (G_nu=infinity); for empty neighborhoods take G_nu=0. Then

    ||S||_B <= C_B [ n+sum_nu min(G_nu kappa^(d-1), kappa^(2d)) ]^beta ||S||_p.     (2)

Thus the sharp lattice-density upper holds if every nonempty neighborhood either admits a partition into <=B groups with uniformly bounded rainbow parameter (e.g. pieces of differently oriented lines), or has n_nu>=kappa^(d+1). The constant does not depend on the number of neighborhoods or their different frames. Taking the minimum with the universal n^beta kappa^s bound is allowed.

The central point is that interpolation is exact on the union *before* estimating S: no norm-stability of its raw geometric subsums is assumed. A product of rotated scalar Marcinkiewicz symbols is estimated by composition of bounded multipliers, not by asserting common-frame derivative estimates for that product.

## 2. Analytic inputs and exact union

We use the precise normalization and previously established author-level analytic inputs in the following pinned manuscripts in the same dossier:

- A58 [rainbow cover](rainbow-cover-agent58.md), blob 4f40265496c753b2cae9e296ea366085791de1b4, sections 2--5 (weighted cover, smooth exact interpolants, tail and far cardinals).
- A14 [single spatial occupancy](single-spatial-occupancy-agent14.md), blob d498bd4257adaab2c28477247e24f770a81c19f3 (rank trace, local submean, STFT identity and coarse p>1 bound).
- A80 [heterogeneous cluster Fock](heterogeneous-cluster-fock-agent80.md), blob 38901b72771a5beb6e1a3264dd392b91577e105c, sections 1--2 (joint cutoff and capped occupancy). We use the single-set estimates, NOT its separated-cluster stability hypothesis. A80 [separated-class Fock](separated-class-fock-agent80.md), blob 900136671f90e6407a132783bad7b5293a4d22a7, supplies the kappa cutoff.

For z=(y,eta), write v_a=(a-y-i eta)/sqrt(2). In the Fock norm ||F||_a0^2=(a0/pi)^d int |F(w)|^2 exp(-a0|w|^2) dw, use a small parameter a0>0, independently adjustable according to B and fixed derivative orders. A function r_z taking value 1 at all v_a gives an exact inverse Bargmann test rho_z with V_g S(y,eta)=<S,pi(y,eta)rho_z>, by the Weyl-translated evaluation identity (A14 section 2). We use consistently the same conjugation convention as that identity. Let Delta_R be a smooth annular LP filter for dyadic R>=2, with R=1 its inhomogeneous low-pass block. Its symbol m_R has derivatives of order k bounded by C_k R^(-k), supported in fixed multiples of R. Demodulate the filtered Gaussian packet, writing

    H_(R,eta)(u)= integral exp(i u.xi) m_R(xi+eta) ghat(xi) dxi.

STFT synthesis consequently expresses Delta_R S(x) as the operator with kernel

    C int_eta exp(i (x-t).eta)
          int_y H_(R,eta)(x-y) conjugate(rho_z(t-y)) dy d eta.

For the Gaussian packet every fixed spatial derivative has arbitrary polynomial spatial decay and Gaussian frequency-distance decay. This follows by integrations by parts in xi; Gaussian derivatives have the same decay after reducing the exponent. On a smooth cutoff to |eta| comparable to R, the eta derivatives cost R^(-k). Off an enlarged annulus they have exp(-c(R^2+|eta|^2)) decay. For R=1 one can use the uniform Gaussian bound directly. In particular at fixed u all fixed spatial derivatives of H, multiplied by either cutoff, are scalar Lp multipliers in eta with norm at most C_N(1+|u|)^(-N), and the off-annulus term has the additional exp(-c R^2) bound. This is the ordinary smooth Mikhlin estimate in the near annulus, and in its complement follows by absorbing derivative powers in the Gaussian.

If r_b equals 1 at the shifted nodes of A_b, then

    r_A=1-product_b(1-r_b)=sum_{empty!=I subset [B]} (-1)^(|I|+1) product_{b in I} r_b

is exact on all nodes of A. Each nonempty product defines a linear operator T_(I,R) by the displayed STFT kernel, with inverse Bargmann test for that product. Their alternating sum is exactly Delta_R S. We estimate these operators on the whole S; a product term is not a geometric subsum. Products of finitely many sufficiently strong Fock functions are controlled in a larger fixed Fock parameter: evaluation bounds |F(w)|<=||F||_a0 exp(a0|w|^2/2), followed by Gaussian integration. Inverse tests have bounded fixed Schwartz seminorms, from geometric Hermite coefficient decay.

## 3. Geometry terms in arbitrary frames: the product multiplier lemma

For a geometry group, use coordinates in its own frame and set

    P_b(y,eta)=sum_{a in A_b} product_i (1+(y_i-a_i)^2+eta_i^2)^(-1),
    W_b,R(x)=g_b sum_{a in A_b} sum_i
              (R^2+(x_i-a_i)^2)^(-1) product_{h!=i}(1+(x_h-a_h)^2)^(-1).

The weighted rainbow cover of A58 gives a coordinate-hyperplane cover of cost <=C_d(g_b P_b)^(1/d). On each coordinate list, the exact one-dimensional canonical residual is constructed by H=product_u (1-L_u) exp(L_u), L_u(w)=w conjugate(v_u)/|v_u|^2, truncating the reciprocal Taylor series and using 1-HQ. When the weighted inverse-square sum U is small, H and its reciprocal are uniformly bounded on a disk of radius c/sqrt(U), and the residual has strong Fock norm <=C exp(-c/U). When U is large the constant 1 suffices. Cauchy estimates on complexified phase discs of radius c(1+|eta_i|) and a smooth dyadic truncation give the product derivative bounds. Choose a minimum-cost cover at the base point of each smooth product box with side lengths comparable to 1+|eta_i| in each phase coordinate, and use that fixed cover throughout the box. Weights are comparable throughout it; the smooth partition of unity preserves exactness. This is precisely A58 section 3 and explains why no derivatives of an optimizing cover are needed. The resulting r_b has the estimates

    ||partial_eta^alpha r_b||_a0 <=
       C_alpha product_i (1+|eta_i|)^(-alpha_i)
       exp(-c (g_b P_b)^(-1/d)).

Multiplying by the smooth isotropic n_b-tail and (when applicable) reciprocal-lattice tail gives an extra factor (1+|eta|/L_b)^(-N) for every fixed N, with the same derivative scales. For clarity the isotropic tail is the canonical residual using sum_a(1+|y-a|^2+|eta|^2)^(-1), at most n_b/(1+|eta|^2); Cauchy discs and smooth partitions use the isotropic scale 1+|eta|. The lattice tail is an exact exponential with reciprocal-lattice frequency, frozen on dyadic sectors where an original-axis eta_j has size comparable to |eta|; its Fock norm is exp(t^2/(2a0)-t eta_j/sqrt(2)) for t in 2pi sqrt(2) kappa Z of appropriate sign, hence exp(-c|eta|^2) beyond C kappa. Smooth blending retains that decay and absorbs all fixed derivative powers, in any orthonormal frame. At low frequency use 1. The lattice need not align with the geometry frame.

The weight W_b,R is strictly positive, with all fixed spatial derivatives relatively bounded; its values at x,y are comparable up to fixed powers of 1+|x-y|. Direct integration yields

    int W_b,R = d pi^d g_b n_b/R.
    W_b,R >= R^(-2) W_b,1.

On the enlarged annulus |eta|~R the largest coordinate gives g_b P_b<=C W_b,R(y), and at all eta we have g_b P_b<=C W_b,1(y). For any q>0 the exponential in the residual is bounded by C_q W_b,R^q on the near annulus, or C_q W_b,1^q globally. The derivative estimates thus permit this weight as well. In what follows geometry factors not chosen to supply the weight need only their uniform bounds.

We prove the needed multiplier statement for any product with all factors geometric, choosing any representative b in I:

    ||W_b,R^(-beta) T_(I,R) S||_p <= C_B (1+R/L_b)^(-N) ||S||_p.         (3)

Here is a detailed justification of the frame issue. Expand each r_e in the fixed *global* Fock monomial basis w^alpha/sqrt(alpha!), with scalar coefficients c_(e,alpha)(y,eta). The Fock norm gives

    |partial_eta^J c_(e,alpha)| <= a0^(|alpha|/2) ||partial_eta^J r_e||_a0,

where derivatives are in the frame of e. Thus each coefficient, as a scalar eta multiplier at fixed y, has Marcinkiewicz multiplier norm <=C a0^(|alpha|/2). Indeed the mixed first derivatives times the corresponding absolute coordinate products are uniformly bounded; the rectangular Marcinkiewicz theorem applies in that frame. Orthogonal conjugation preserves the Lp operator norm. For b include W_b,R(y)^(-beta) and a smooth annular cutoff chi_R; the same bound then includes (1+R/L_b)^(-N), since chi_R has isotropic derivative scale R and its support satisfies the weight comparison. The cutoff is 1 on a fixed enlarged LP annulus. On the complement use W_b,1(y)^(-beta) instead, paying R^(2 beta), which is absorbed by the exp(-c R^2) estimate of the packet multiplier (split the kernel using chi_R and 1-chi_R). For R=1 use W_b,1 directly. A second cutoff if needed for the near packet can be identically 1 on the first cutoff's support.

For every tuple of monomial indices in the product, write gamma=sum_e alpha_e. Its inverse Bargmann test is the corresponding global Hermite function h_gamma with scalar prefactor

    sqrt(gamma! / product_e alpha_e!) product_e c_(e,alpha_e).

The combinatorial prefactor is <= |I|^(|gamma|/2). The scalar product of coefficients is the symbol of the composition of their bounded Fourier multipliers, even though their derivative bounds are in different frames. This is the key step: no mixed derivatives of their product in a common frame are required. Conjugation of the symbol does not alter the estimates. Multiplying additionally by the scalar packet multiplier also composes bounded operators. Fixed Schwartz seminorms of h_gamma grow at most polynomially in |gamma|. Choose a0 so small that B a0<1/4 (and smaller to accommodate all other fixed factors). The monomial tuple sum, including all polynomial Hermite growth, converges absolutely in multiplier norm. This justifies expansion and termwise integration; it also follows directly by initially truncating the expansions, using their strong Fock convergence and fixed seminorm bounds, then taking limits.

For frozen x,t,y, factor W_b,R(y)^beta/W_b,R(x)^beta out of the multiplier; the weight comparison makes this at most C(1+|x-y|)^M, absorbed by the arbitrary packet spatial decay. The same holds for any fixed x,t derivatives of the factor by relative weight bounds. The Hermite factors have arbitrary decay in |t-y|, with polynomial dependence on index. Integrating in y consequently bounds the multiplier norm of the whole amplitude, and that of any fixed x,t derivative, by

    C_N,M (1+R/L_b)^(-N) (1+|x-t|)^(-M).

To pass from this frozen-variable estimate to the actual operator, localize x,t by smooth partitions to unit cubes (global axes) and expand the localized amplitude periodically on fixed larger cubes. Integration by parts in x,t in the Fourier coefficient integral gives arbitrarily summable coefficient norms in the Fourier indices, uniformly with the factor (1+distance of cubes)^(-M). The integrals are bounded in multiplier norm by the preceding estimates. Each Fourier term is an ordinary multiplier conjugated on its input and output by bounded modulations, with input and output restricted to the respective cubes. Sum Fourier indices, and sum the input cubes by the discrete Young inequality in ell^p, with M>d. This proves (3). All constants can depend on fixed B but not on angles or any conditioning of geometric subsums.

By Holder applied to tau powers with 1/tau=1/p+beta,

    ||T_(I,R) S||_tau <= C_B (g_b n_b/R)^beta (1+R/L_b)^(-N) ||S||_p.      (4)

Alternatively, the stronger weighted statement (3) will be used to combine geometry and rank terms below. This argument works for tau<1 as well, since the multiplier theorem was used in Lp, never Ltau.

## 4. Rank and volume terms, and heterogeneous summation

For each rank-type group use the minimum-norm exact Fock interpolant at its own nodes, with norm q_b(y,eta)<=1 in a sufficiently strong parameter. From the coherent-span projection,

    int q_b^2 <= C n_b,
    q_b(y,eta)^2 <= C int_{|(y',eta')-(y,eta)|<=1} q_b(y',eta')^2 dy' d eta'.

As in A80 sections 1--2, q_b has the absolute joint cutoff

    q_b <= C exp(-c(dist(y,A_b)^2+|eta|^2))
    if sqrt(dist(y,A_b)^2+|eta|^2)>=C L_b.                         (5)

The real-center cutoff sqrt(n_b) follows from the canonical-product Taylor remainder at radius proportional to the minimum shifted-node distance D: its cost exp(C n_b-c D^2) is Gaussian for D>=C sqrt(n_b). For the lattice, the reciprocal-lattice phase gives the Gaussian frequency cutoff at C kappa, and the sum of exact lattice cardinal residuals described in section 5 gives the Gaussian spatial cutoff at dist(y,A_b)>=C kappa, independently of eta (Gaussian completion and packing absorb kappa powers). Combining the two cutoffs proves (5) at the stated minimum. Other certified cutoffs satisfying (5) are also allowed in this rank argument.

Let

    Q_b(x)=int (1+|x-y|)^(-N0) q_b(y,eta)^2 dy d eta,    P_b^cap=min(1,Q_b).

Take N0 sufficiently large, fixed. The trace and submean imply int Q_b<=C n_b and q_b(y,eta)^2<=C (1+|x-y|)^N0 Q_b(x). The cutoff (5) also gives Q_b<=C L_b^d and

    int P_b^cap <= C min(n_b,V_b).                                  (6)

For the volume inequality, on E=A_b+B(0,C L_b) bound the cap by 1. Off E, convolve the integral of the Gaussian tail in eta with the spatial polynomial weight, splitting at half the distance from A_b; use |A_b+B(0,u L_b)|<=C u^d V_b for u>=1, proved by a maximal L_b-separated net, and N0>2d+2. The integral of the cap is then <=C V_b (equivalently, decompose the complement into dyadic distance shells; before capping, the interior convolution has mass density <=C L_b^d and decays by the spatial kernel outside the expanded E). The same trace and cutoff imply n_b<=C V_b L_b^d by integration in phase space. Thus L_b^d min(n_b,V_b)>=c n_b; the constant is uniform in the group. These are precisely the one-set capped occupancy estimates of A80, independent of any cluster separation.

Use a sufficiently large fixed power of the minimum interpolant for rank-type r_b, preserving exactness. Its strong Fock norm is <=C q_b^(J+3) (take the minimum interpolant in a smaller parameter). In a product containing rank groups designate ONE rank factor b. All other factors have bounded strong norm, even the geometric ones. Fixed inverse-test seminorms for the entire product are <=C q_b^(J+3). Take a positive convolution H(x)=int (1+|x-t|)^(-N1)|S(t)| dt, with N1>d. Apply the same pointwise argument as A14: retain two q_b factors to integrate to Q_b, estimate J factors using the submean bound, and retain one for the frequency cutoff (5), absorbing spatial powers via the Gaussian packet and the Schwartz seminorms. Explicitly H(y)<=C(1+|x-y|)^N1 H(x); q_b^J<=C(1+|x-y|)^(N0 J/2) Q_b(x)^(J/2). Choose packet decay beyond these powers plus N0, and integrate the remaining q_b^2. The retained q_b and packet frequency-distance Gaussian give W_R=1 for R<=C1 L_b and W_R=exp(-c R^2) for R>C1 L_b, since either |eta|>=c'R and the absolute joint cutoff applies, or eta is far from the annulus. Thus for A0=1+J/2>=beta,

    |T_(I,R) S(x)| <= C_B W_R Q_b(x)^A0 H(x).                      (7)

Young gives ||H||_p<=C||S||_p. Notice that no multiplier theorem was needed for rank terms, and rank factors need not be smooth in phase.

Choose each group geometry-type or rank-type by the cheaper alternative in M. The alternating synthesis identity expresses Delta_R S as a finite sum of terms of the two kinds. For each geometry-only term with designated representative b define

    h_(I,R)(x) = |T_(I,R) S(x)| / [(1+R/L_b)^(-N) W_b,R(x)^beta].

Its Lp norm is bounded by C_B||S||_p, by (3). Put F_R=|Delta_R S|+H+sum_geometry-only h_(I,R); then ||F_R||_p<=C_B||S||_p using usual LP boundedness in Lp. Dividing the synthesis identity by F_R where nonzero gives the minimum of 1 and the sum of the geometry weights and rank weights in (7). The elementary inequality min(1,sum_i u_i)<=sum_i min(1,u_i) for u_i>=0 allows separate capped estimates. Geometry term: just bound its cap by (1+R/L_b)^(-N) W_b,R^beta. Rank term: for R<=C1 L_b, min(1,C Q_b^A0)<=C (P_b^cap)^beta. For R>C1 L_b, Q_b<=C L_b^d absorbs every power in half the Gaussian, giving min(1,C exp(-cR^2) Q_b^A0)<=C exp(-c'R^2)(P_b^cap)^beta. Consequently each term is dominated by F_R times a weight of either type, with the stated frequency cutoff. Apply Holder to tau powers, using (6) and the exact geometry integral. Sum dyadic R with R^s: geometry contributes at most C (g_b n_b L_b^(d-1))^beta since s-beta>0; rank contributes at most C (L_b^d min(n_b,V_b))^beta. The finite multiplicity at most 2^B is harmless, for all tau>0. This proves the fine-band part of (1). For the coarse homogeneous bands use A14 section 5's universal n^beta bound for p>1 (unit spatial rank occupancy and ordinary convolution). Both alternatives per group dominate c n_b, so n<=C M; this absorbs the coarse part. This proves (1), including arbitrary overlapping groups with heterogeneous certified rank cutoffs. No separation or Riesz decomposition of the raw sums was used.

## 5. Local density alternative with many neighborhoods

Let psi_nu(y) be a smooth partition of unity on the side-kappa cubes with bounded overlap and support in fixed dilates. Pick K large so every center outside A_nu has |y-a|>=cK kappa on its support. In the original lattice axes, write h'=1/(sqrt(2) kappa). A58 section 5 gives the exact cardinal

    C_a(z,w)=exp(a1 (w.conj(v_a)-|v_a|^2))
                product_i sinc(pi(w_i-v_(a,i))/h'),

where a1>0 is sufficiently small relative to the Fock parameter and sinc(u)=sin(u)/u with removable value 1. It is 1 at its own shifted lattice node and zero at all others, since real node differences are integer multiples of h'. By the integral formula for sinc, |sinc(u)|<=exp(|Im u|). Gaussian completion in the Fock norm of C_a yields C exp(-c |v_a|^2+C' kappa^2); differentiation incurs only fixed polynomial factors, absorbed in that Gaussian by reducing c. Consequently, on supp psi_nu, the far residual r_far,nu=sum_{a outside A_nu} C_a has strong-norm derivatives bounded by

    C_alpha product_i(1+|eta_i|)^(-alpha_i)
           exp(-c kappa^2-c|eta|^2) sum_{a in A} exp(-c|y-a|^2).          (8)

The derivative scale can be taken in any orthonormal frame, since fixed isotropic polynomial factors are absorbed by the Gaussian. Packing bounds the last sum by C kappa^d.

For each R choose geometry neighborhoods if G_nu/R<=kappa^d, otherwise volume neighborhoods. In a geometry neighborhood take the union residual of its at most B group geometry interpolants r_near,nu (without n_b-tail), as in section 2. Empty near sets use zero. Combine r_near,nu+r_far,nu-r_near,nu r_far,nu to interpolate 1 on the entire center set. In a volume neighborhood simply use 1. Multiply the resulting partition-of-unity combination by the global reciprocal-lattice residual, preserving exactness.

Let omega_nu(x)=(1+|x-c_nu|^2/kappa^2)^(-D), D>d, and set

    W0(x)=sum_{a in A}(1+|x-a|^2)^(-D),
    W_R(x)=sum_geometry nu omega_nu(x) sum_b W_nub,R(x)
             +sum_volume nu omega_nu(x)+exp(-c' kappa^2) W0(x).

Here c'>0 is a sufficiently small fixed constant. All relative spatial derivative and moderation estimates are uniform for kappa>=1. We have

    int W_R <= C sum_nu min(G_nu/R,kappa^d)+C n exp(-c' kappa^2).          (9)

For geometry terms without far factor choose one group representative as in section 3. W_R>=omega_nu W_nub,R, so the extra omega_nu(x)^(-beta) for y in supp psi_nu is at most C(1+|x-y|)^(2D beta), absorbed by the packet decay. Volume terms are treated the same way using W_R>=omega_nu. Far terms designate the far factor: W_R>=exp(-c' kappa^2) W0, and sum_a exp(-c|y-a|^2)<=C_M W0(y)^M for every M>=1 by bounding each summand by the corresponding M-th power and using positivity. Also W0<=C kappa^d. Choosing M>=beta and c' beta<c/2 absorbs the normalization by W_R^beta in the Gaussian (8). All these claims retain the fixed relative spatial derivatives and their off-annulus comparisons. The global lattice residual contributes (1+R/kappa)^(-N) in each term; derivative scales are isotropic so it is an additional multiplier factor. For the near geometry terms use the frame-wise multiplier composition and global Hermite expansion of section 3, with at most B+2 factors and small enough starting Fock parameter.

It remains important to sum the neighborhoods without a dependence on their number. Keep each psi_nu contribution separate in the amplitude, rather than summing its symbols before using multiplier bounds. Reserve arbitrary additional decay of H_(R,eta)(x-y) in dist(x,supp psi_nu). The frozen multiplier bounds and their x,t derivative versions now have a factor

    C_B (1+R/kappa)^(-N)
       (1+|x-t|)^(-M) (1+dist(x,supp psi_nu))^(-M).

This is also true of their unit-cube Fourier coefficient norms, with distances to the fixed enlarged x,t cubes. The sum of the last spatial factors over nu is bounded uniformly in x, because the centers form the regular grid with kappa>=1 and the supports have bounded overlap and polynomial counting growth; choose M>d. The same cube-convolution argument as section 3 proves

    ||W_R^(-beta) Delta_R S||_p <= C_B (1+R/kappa)^(-N) ||S||_p.

Holder and (9) give the band cost. The function R^d min(G/R,kappa^d)=min(G R^(d-1),kappa^d R^d) grows by at least the factor 2^(d-1) and at most 2^d when R doubles (including G=0 or infinity). Below kappa the lower growth bound sums the dyadic costs, and above kappa the upper growth bound and arbitrary cutoff decay sum them. The exponential remainder contributes at most C n kappa^d exp(-c' kappa^2)<=C n. This yields (2) for fine bands, and the same coarse n^beta estimate completes it. For the stated density corollary the geometry neighborhoods cost at most C n_nu kappa^(d-1); the dense alternative costs kappa^(2d)<=n_nu kappa^(d-1). Bounded neighborhood multiplicity finishes the proof.

## 6. Scope, formal checks, remaining obstruction

The argument provides log-free rotated-union bounds and heterogeneous rank/volume refinements without a separation hypothesis on a fixed number of groups. It uses standard scalar Fourier multiplier theorems and the pinned analytic residual/trace estimates, not an operator norm assumption on geometric subsums. This is an advance over the previous common-frame rainbow cover and logarithmic rotated cover (A76, hyperplane-cover-geometry-agent76.md, blob 84d2d5a7867fa39005f5dad1df0c9e31467aca2a); that theorem retains its different uniform-in-B and all-p scope. A80's separated-cluster results retain their uniform-in-number, mixed-width and Hardy scope.

The companion Lean file sims/RotatedUnion64.lean checks six algebraic statements: exact union interpolation on a list containing 1, two-factor inclusion/exclusion, multiplication through min, both dyadic budget growth bounds, and the dense-neighborhood inequality. Checked with Lean 4.36.0-rc2, --error=hasSorry; only standard propext and Quot.sound axioms. The analytic continuum claims, multiplier theorem, combinatorial rainbow-cover theorem and source novelty are NOT Lean-formalized or independently reviewed here. No count change. The still-unrestricted lattice density question includes sparse supports with high rainbow parameters in every frame or every bounded partition, and the p<=1 argument cannot use Marcinkiewicz. Next: remove the fixed group-count restriction or find a local multiscale decomposition whose aggregate cost is O(n kappa^(d-1)); independently address Hardy with a bandwise capped trace or profile transfer.
