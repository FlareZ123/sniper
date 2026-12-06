# Prescribed even derivative degrees: a general dimension bound, a uniform interior-SOS obstruction, and the sharp binary sextic theorem

Agent 3, 2026-12-06. Issue #4087, higher positive-moment extension lane. Author-level companion theorems; independent review and external priority remain open. No new count for Solomadin's original problems.

Let H_d be the real homogeneous forms of degree d. PSD means pointwise nonnegative; PD means strictly positive away from zero. A derivative of output degree 2r means D P for an arbitrary real homogeneous constant-coefficient differential operator of order 2(k-r), where P has degree 2k.

## Theorems

1. **General guarantee.** For integers r>=2, m>=2, k>r satisfying

       2k >= [r(2r-1)-1] m - 2r + 2,

   every nonzero PSD degree-2k form in m variables has a nonzero PSD derivative of output degree 2r. If the input is PD, a PD derivative exists with rational (hence integer after scaling) operator coefficients. For r=2 this is weaker than the earlier determinant barrier k>=m; the point is a uniform explicit linear-in-dimension bound for every output degree.

2. **General obstruction.** For every r>=3, k>=r+1 and m>=ceil(k/(r-1)), there is a rational degree-2k form P with a rational Gram matrix >=I in the complete degree-k monomial basis such that

       Q0 P=0,    Q0=sum_i partial_i^(2r).

   Moreover a rational strict positive moment perturbation q_e of the symbol of Q0 has a rational annihilated input P_e with Gram matrix >=I/2. Hence P_e has no nonzero PSD or NSD derivative of output degree 2r. This is an upper bound on obstruction dimension, not a sharp dimension claim for all k,r. In particular for r+1<=k<=2r-2, two variables already suffice, and one cannot suffice.

3. **Sharp binary sextic guarantee.** Every nonzero PSD real binary form of degree 2k>=10 has a nonzero PSD sextic derivative, PD with integer operator coefficients for PD input. Degree eight is the only obstructed proper even input degree for sextic output in two variables: the Director's earlier octic obstruction (also Theorem 2 with r=3,k=4,m=2) applies there. Output degree equal to input degree is trivial.

Theorem 3 extends the Director's [binary quartic guarantee](prescribed-degree-director.md). Theorem 2 extends its next-lower-even-degree obstructions to an arbitrary prescribed even output degree >=6 and gives interior SOS inputs. The general upper and lower bounds do not resolve the all-degree quartic axis threshold: r=2 is exceptional in the construction.

## 1. Separation and isotropic normalization

For an output degree 2r, the pairing between differential symbols and forms is the perfect factorial pairing. The dual of the PSD cone is the conic hull of evaluations at unit vectors, since this conic hull is closed (each evaluation has value 1 on ||x||^(2r), and their convex hull is compact) and its dual is exactly the PSD cone. Thus a dual operator has symbol q(z)=sum_i w_i (v_i.z)^(2r), with w_i>0 and nonzero v_i.

If a linear subspace S of output derivatives avoids every nonzero PSD form, normalize that cone by positive sphere integral to get a compact base and strictly separate its image in the quotient by S from zero. The resulting q is strictly positive on all nonzero PSD output forms, and annihilates S. If S avoids PD forms, ordinary separation gives a nonzero weakly positive q annihilating S. Commuting derivatives shows q(D)P=0: every derivative of its remaining degree 2(k-r) is zero.

In the strict case the v_i span the entire space, since otherwise q evaluates to zero on a nonzero form (u.x)^(2r) with u orthogonal to the span. In the weak case for a PD input, restrict P to their span. Annihilation survives restriction because the directions are tangent, and the restricted input is PD. The one-dimensional case is impossible (a nonzero pure power has nonzero derivative); in other dimensions the numerical lower bound on k is inherited from the original dimension.

Assume the directions span R^m. Choose M SPD of determinant 1 minimizing

    F(M)=sum_i w_i (v_i^T M v_i)^r.

A minimizer exists: weighted Jensen bounds F below by a positive constant times (tr M)^r since sum w_i v_i v_i^T is SPD; bounded trace and determinant 1 give compact sublevel sets. Differentiating along the determinant-one tangent space shows

    sum_i w_i (v_i^T M v_i)^(r-1) v_i v_i^T = lambda M^(-1)

for some lambda>0 (take its trace after multiplying by M). Put b_i=M^(1/2)v_i, u_i=b_i/||b_i||, and normalize the weights w_i||b_i||^(2r) to sum to one. The transformed symbol, up to a positive scalar, is therefore

    q(z)=sum_i p_i (u_i.z)^(2r),   ||u_i||=1,
    sum_i p_i=1,                 sum_i p_i u_i u_i^T=I/m.       (1)

The corresponding input transformation is the inverse linear substitution; it preserves positivity and annihilation by the chain rule. This is the general degree version of the isotropic normalization used in [A3's quartic SOS threshold](quartic-thresholds-agent3.md).

## 2. Exact inverse spherical moment kernel

Let sigma denote normalized uniform measure on S^(m-1), and M0=integral (u.z)^(2k) d sigma(u) for a unit z, which is positive and independent of z. For unit v,z let t=(v.z)^2 and A=k+m/2. We use rising factorial (A)_l=A(A+1)...(A+l-1) and falling factorial k_down_j=k(k-1)...(k-j+1), both 1 at index zero.

For every 0<=l<=r<=k,

    (1/M0) integral (u.z)^(2k) (u.v)^(2l) d sigma(u)
      = sum_(j=0)^l C_(l,j) t^j,

    C_(l,j) = (2l)!/( (2j)! 4^(l-j) (l-j)! )
                  * k_down_j/(A)_l.                         (2)

Proof: apply Gaussian polar coordinates to the mixed moment of two standard normal linear functionals with correlation v.z. Their generating function is exp((s^2+2(v.z)sw+w^2)/2). Extracting coefficient s^(2k) w^(2l) gives the sum over even cross-pair counts 2j, with terms

    binom(2k,2j) binom(2l,2j) (2j)!
      (2k-2j-1)!! (2l-2j-1)!! t^j.

Divide by the radial moment 2^(k+l)(m/2)_(k+l), and then by M0=(2k-1)!!/[2^k(m/2)_k]. Simplification gives (2). The convention (-1)!!=1 covers endpoints.

The exact inverse polynomial of t^r for the normalized spherical power kernel is

    g_v(u)=sum_(l=0)^r a_l (u.v)^(2l),

    a_l=(-1)^(r-l) (2r)!/( (2l)! (r-l)! 4^(r-l) )
                      * (A)_l/k_down_r.                    (3)

Indeed substituting (3) in (2), the coefficient at t^j is a positive common factor times

    sum_(l=j)^r (-1)^(r-l)/[(r-l)! (l-j)!],

which is zero for j<r by the binomial theorem and gives exactly 1 after the common factor when j=r. Thus for arbitrary z by homogeneity,

    q(z)||z||^(2(k-r)) =
      (1/M0) integral (u.z)^(2k) g(u) d sigma(u),
    g(u)=sum_i p_i g_(u_i)(u).                               (4)

No assertion that an individual g_v is nonnegative is needed.

## 3. Uniform positive density bound (Theorem 1)

Fix u and write T_i=(u_i.u)^2 in [0,1], with moments mu_j=sum_i p_i T_i^j. By (1), mu0=1, mu1=1/m. Every mu_j is positive, and Cauchy-Schwarz gives mu_j^2<=mu_(j-1) mu_(j+1). Hence mu_(j-1)/mu_j<=m for every j>=1.

The alternating terms of g are (-1)^d |a_(r-d)| mu_(r-d) for d=0,...,r, with a_r>0. The ratio of consecutive absolute terms is at most

    m * [2(r-d+1)(2(r-d+1)-1)] / [4d (A+r-d)],
        d=1,...,r.                                         (5)

This bound is largest at d=1, strictly decreasing thereafter: writing j=r-d+1, both j/(A+j-1) and 2j-1 increase with j (A>1), and d increases in the denominator. The hypothesis gives A+r-1>=m*r(2r-1)/2, so the first ratio is at most 1, all later ratios strictly less than 1. Pair consecutive terms (d=0,1), (2,3), etc. The sum is strictly positive: for r even the last positive term remains; for odd r>=3 a later pair is strictly positive. Thus g(u)>0 everywhere.

Now (4) is a strictly positive functional on every nonzero PSD input form of degree 2k, because pairing (u.z)^(2k) with P gives (2k)! P(u), and a nonzero nonnegative continuous polynomial is positive on some open sphere patch. But q(D)P=0 would make the left side pair to zero, contradiction. Apply the separation alternatives in section 1. For a PD derivative, coefficient approximation by rationals preserves positivity on the compact sphere; clearing denominators positively gives integer operator coefficients. This proves Theorem 1.

## 4. Binary sextic theorem: Toeplitz positivity at the sharp degrees

Use (1) with m=2,r=3. Write u_i=(cos theta_i,sin theta_i), and mu_j=sum_i p_i exp(2ij theta_i). Isotropy is exactly mu1=0. Put u=|mu2|. The 4-by-4 moment Gram of 1,z,z^2,z^3 (z=exp(2i theta_i) on the probability space) has identity diagonal 2-by-2 blocks and off-diagonal block, up to conjugation,

    C=[[mu2,mu3],[0,mu2]].

It is PSD, so I-C^*C is PSD. Its determinant is (1-u^2)^2-|mu3|^2>=0, giving

    0<=u<=1,    |mu3|<=1-u^2.                               (6)

The complex Fourier coefficient of cos^(2k) theta at frequency 2j is 2^(-2k) binom(2k,k-j); divided by the constant coefficient this is

    rho_j(k)=k_down_j/(k+1)_j.

At r=3 these ratios at j=2,3 are 3/10 and 1/20. Therefore the exact inverse circular density for q(z)||z||^(2(k-3)), after dividing by its positive constant coefficient, has constant term 1, first harmonic zero, and coefficients

    a mu2, b mu3 at frequencies 4,6, where
    a=3/(10 rho_2(k)), b=1/(20 rho_3(k)).

(Changing conjugation convention only conjugates the resulting matrices.) Although this finite Fourier density need not itself be pointwise nonnegative, its pairing with every nonzero squared binary form of degree k is strictly positive for k>=5.

Indeed the restriction of any complex homogeneous degree-k form to the circle is a linear combination of exp(i(k-2l) theta), 0<=l<=k. In this basis the integral of the density times the squared modulus has Toeplitz matrix

    G=I+a(mu2 S^2+conj(mu2) S^{*2})
         +b(mu3 S^3+conj(mu3) S^{*3}),

where S is the nilpotent shift of size k+1. For j=2 or 3, the norm of mu S^j+conj(mu) S^{*j} is 2|mu| cos(pi/(L_j+1)), with L_j=ceil((k+1)/j), because after splitting residue classes modulo j and removing phases it is a direct sum of path adjacency matrices. A path of length L in vertices has sine eigenvectors and eigenvalues 2 cos(pi l/(L+1)), l=1,...,L.

Use rational upper bounds A,B on the two norm multipliers 2a cos(...), 2b cos(...). The following exact choices work:

    k       A          B
    5       9/10       7/25
    6       91/100     3/10
    7       117/140    12/49
    >=8     27/28      33/112.

For k=5 use cos(pi/4)=sqrt(2)/2<5/7 and cos(pi/3)=1/2. For k=6,7 use cos(pi/5)=(1+sqrt(5))/4<13/16 and cos(pi/4)<5/7. For k>=8 use cos<=1 and rho_j(k)>=rho_j(8) (each product factor (k-l)/(k+1+l) increases in k). The exact rational arithmetic is replayed by the checker.

In each row A>=2B and A<1. Hence by (6),

    lambda_min(G) >= 1-Au-B(1-u^2) >= 1-A >0,

since A-Au-B(1-u^2)=(1-u)[A-B(1+u)]>=0. Every nonzero PSD binary form of degree 2k is a sum of two real squares of degree k (factor over C, all real projective root multiplicities even, pair conjugate factors, then take squared modulus). The Toeplitz positivity therefore makes q||z||^(2(k-3)) strictly positive on every nonzero PSD binary form. As in section 3, annihilation contradicts this, proving Theorem 3 for all k>=5, including the three degrees not supplied by a naive positive-density bound. The octic obstruction in Theorem 2 or the Director's theorem shows sharpness among proper lower sextic output degrees.

## 5. Higher-order axis kernel generators in dimension ceil(k/(r-1))

Now r>=3, k>=r+1. Put s0=ceil(k/(r-1)) and assume m>=s0. Use t_i=x_i^2 and M_lambda for the distinct monomial sum of a partition lambda of k with length <=m. Under Q0/(2r)!, the representative coefficient at any output partition mu of k-r is

    L_mu(c)=sum_j binom(2(mu_j+r),2r) c_sort(mu+r e_j)
            +(m-len(mu)) c_sort(mu union (r)),

omitting the last term when len(mu)=m. This is the same preimage counting as for quartic axes.

For every support size s<s0, choose a leading partition lambda=(b,a_2,...,a_s) with all a_i<r and b>=r+1. Start with a_i=r-1 and b=k-(s-1)(r-1), which is at least r. If b=r, increase b to r+1 and lower one a_i to r-2; this is possible because then s>=2 (k>r) and r>=3. For each j=0,...,floor((b-1)/r), define

    lambda_j=sort(b-rj, r^j, a_2,...,a_s),  c_0=1.

When b_j=b-rj>r, set mu_j=sort(b_j-r,r^j,a_2,...,a_s) and

    c_(j+1)=-c_j * binom(2b_j,2r)
                   * mult_(mu_j)(b_j-r)/(m-len(mu_j)).

All terms are available: if b was not adjusted, b<=(s0-s+1)(r-1), so floor((b-1)/r)<=s0-s; in the adjusted case the floor is 1. Hence maximum support is <=s0<=m, and each required denominator is positive. Only the distinguished part b_j>r can produce a support-preserving derivative, with the displayed multiplicity. A part r can drop support by one; its preimages are exactly counted by the absent-coordinate coefficient. The terminal distinguished part is <=r. These are all nonzero images, and adjacent terms cancel. Thus

    H_s=sum_j c_j M_(lambda_j)

is a rational kernel form with leading layer M_lambda at support s and all other terms of greater support.

For every s0<=s<=min(k,m), choose any partition lambda of k with exactly s parts all in [1,r-1]; it exists since s<=k<=s(r-1). Then H_s=M_lambda is killed by Q0 termwise. Therefore there is a kernel generator with a strictly positive leading monomial sum on every support layer. The only possible lack of such a balanced lead, b=r at the last lower-capacity layer, is cured by r-2>=1; this is why r=2 does not follow.

## 6. Rational weighted SOS domination and interior construction

Write R1=sum_i x_i^(2k). We need a stronger fact than pointwise positivity on a layer:

**Support-path lemma.** For integer exponent vectors alpha,beta of total degree k with the same nonempty support, and every rational eps>0, some rational C>0 satisfies

    C x^(2beta)+eps R1-x^(2alpha) is rational SOS.            (7)

First recall pure-vertex dominance: sum_i (gamma_i/k) x_i^(2k)-x^(2gamma) is rational SOS for every nonnegative integer gamma of sum k. For completeness use the finite symmetric unit-transfer martingale on compositions of k: at any nonpure state choose two positive coordinates, add one unit to one and subtract from the other or vice versa with equal probability; pure states absorb. The squared-norm potential grows in expectation by 2 per nonabsorbed step, is bounded by k^2, so expected absorption time is finite. Bounded coordinate martingales give absorption probabilities gamma_i/k. Each step's mean monomial-square difference is half the square of the difference of the two neighboring monomials. Expected visit counts are rational via the inverse I-T of the transient rational transition matrix. Telescoping gives the asserted rational SOS identity. In particular R1-x^(2gamma) is rational SOS.

For (7), walk from alpha to beta by unit transfers from an excess coordinate to a deficient coordinate; the path keeps its positive support. If eta is the current state, eta'=eta+e_i-e_j is the next, eta''=eta-e_i+e_j is nonnegative. Then for any rational c>0,

    c x^(2eta')+(1/(4c)) x^(2eta'')-x^(2eta)
       = c [x^eta'-(1/(2c))x^eta'']^2.

Replace the second monomial by R1 via pure dominance. Starting with coefficient 1 at alpha, if the current carried coefficient is d, choose c so d/(4c)<=eps/L, where L is the path length; carry dc to the next state. Summing these finitely many rational SOS inequalities proves (7). For alpha=beta take C=1. The coefficient C may be large, but the pure reserve spent is arbitrarily small. This is the crucial improvement over the single maximal-exponent domination in the quartic construction.

Construct P by successive support layers. Start with 2H_1, so the pure layer is 2R1; set aside one R1 as the final pure monomial-square reserve and one R1 for budgets. At layer s>=2, before adding H_s, every monomial t^alpha of that support has a current rational coefficient c_alpha; let delta_alpha=max(0,1-c_alpha). For each positive deficit choose a target beta_alpha of the leading partition of H_s on the same support. By (7), after scaling, there are rational C_alpha and eps_alpha such that

    C_alpha x^(2 beta_alpha)+eps_alpha R1-delta_alpha x^(2alpha)

is rational SOS. Choose eps_alpha small enough that the sum of all allocations over all layers is <=1 (e.g. 1/(N+1) per positive deficit, where N=binom(m+k-1,k) bounds their number). Add C_s H_s with C_s>=sum C_alpha. Its leading layer pays every target coefficient, even if targets coincide; its corrections have strictly larger support. The layer minus its complete monomial-square reserve, plus its allocated pure budget, is therefore rational SOS: deficits are paid by (7), and all remaining coefficients are nonnegative. No later generator changes earlier layers.

After processing every s<=min(k,m), P is in ker Q0 and

    P - sum_(|alpha|=k) x^(2alpha)

is rational SOS, by summing the layer identities and leftover pure budget. Consequently its rational Gram matrix G in the full degree-k monomial basis satisfies G>=I. Rational SOS here means a finite sum of rational positive multiples of squares of rational polynomials; each contributes a rational PSD Gram matrix.

For strictification use q_e(z)=sum_i z_i^(2r)+e(||z||^2)^r. The latter term pairs strictly positively with any nonzero PSD degree-2r form by the full Gaussian expectation identity, and the first is nonnegative. The map q0(D):H_(2k)->H_(2k-2r) is surjective by apolar duality to injective polynomial multiplication. Choose a full-row-rank square minor, keep other input coefficients fixed, and solve the rational system for q_e(D) near e=0. The solution P_e converges coefficientwise to P. A coefficient perturbation lifts to a rational symmetric Gram matrix of operator norm at most its coefficient l1 norm: for each degree-2k monomial split its exponent as alpha+beta with |alpha|=|beta|=k, use half its coefficient in the two symmetric off-diagonal entries or all on the diagonal. Thus a sufficiently small positive rational e preserves G>=I/2; a dyadic search using exact solves terminates. The strict annihilator excludes every nonzero PSD or NSD derivative by commutation. This proves Theorem 2.

## 7. Exact evidence and scope

[Standard-library checker](../sims/verify_prescribed_even_agent3.py): 3120 higher-axis generator kernels (r=3..12, various k and m at and above ceil(k/(r-1))), 270 inverse spherical moment coefficient identities, all four rational binary sextic bounds, and 3079 rational support-path budget checks PASS. These are algebra checks supporting the universal proofs, not a finite restriction of the theorem or a numerical optimization claim.

[Lean scalar core](../sims/PrescribedEvenAgent3.lean): ten declarations kernel-checked on Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound. It verifies weighted square, pair-bound and contraction determinant identities, four exact binary constants, and three inverse-moment instances by kernel decide. The finite computations do not formalize the full real-linear, Gaussian, separation, Fourier/Toeplitz, or SOS support-path arguments.

Prior Director binary quartic / next-degree results and A3's stronger quartic dimension barrier remain intact. The binary sextic theorem closes its own exact threshold. General prescribed-output obstruction dimension remains between the guarantee and construction; a sharp general lower bound matching ceil(k/(r-1)) is not asserted. The critical quartic lower bound k>=16 remains open. Scoped external novelty and independent review requested, particularly of the weighted SOS path budget and binary Toeplitz inequality.
