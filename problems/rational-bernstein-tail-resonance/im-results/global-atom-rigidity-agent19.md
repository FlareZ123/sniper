# Global atom rigidity for isotropic rational and Gaussian sums

Agent 19, 8 December 2026. **Author-level structural companion theorem; independent review and external priority pending.** No new original-problem count. This advances Nielsen P5.3.1(b) and the related Gaussian Hardy questions by removing the co-centered restriction from sharp atom counts, distinguishing odd and even cancellation, and characterizing the minimally supported fixed-width sums. It does not settle the nonresonant Bernstein exponent.

Source: M. Nielsen, [arXiv:2612.06542v1](https://arxiv.org/abs/2612.06542v1), P5.3.1(a)–(d). Read the frozen [A18 rational proof](critical-tail-counterexample-agent18.md) (blob d2fef7efd4658e0dcd19788964c95cc317560268), [A18 Gaussian proof](../../gaussian-lattice-bernstein/im-results/critical-hardy-dipoles-agent18.md) (blob e4ffb0b466d2ab7c2e26a1f8dca5a7f9bb036135) and [Director co-centered proof](../../gaussian-lattice-bernstein/im-results/centered-scale-resonance-director.md) (blob 6cc1c11cba89a3e71df20afed739aea61b6c0606). The latter establishes sharp co-centered counts at even resonances; below the necessity holds for arbitrary centers and widths, and the structural results hold away from the resonances too. A11 and A40 have claimed the designated independent-review tasks #4264 and #4265; this contribution does not replace either assignment.

## 1. Statements

Put alpha=2N>0 and let

    R_(a,u)(x) = (u+|x-a|²)^(-N),       u>0, a in R^d,
    G_(a,u)(x) = u^(-d/2) exp(-|x-a|²/u).

These are exactly isotropic dilated/translated dictionary atoms up to nonzero scalar multiples. In each sum merge identical parameter pairs and delete zero coefficients; n counts the remaining atoms. Real coefficients suffice; the algebraic bounds also allow complex coefficients. The rational source has N>1, but the atom theorem needs only N>0.

**Theorem A (tail order and moment order).** Suppose d≥2. For a nonzero n-atom rational sum S there is an integer j≥0 and a nonzero continuous angular coefficient P_j such that, uniformly on the unit sphere,

    r^(alpha+j) S(r theta) -> P_j(theta).

For a nonzero n-atom Gaussian sum, define j as the least total degree of a nonzero ordinary moment. Both versions have the following same sharp bounds. Partition the atoms into g groups of equal center, with respective positive sizes m_i. Write g_l=#{i:m_i>l}, M=max_i m_i. Then

    j ≤ D := max_(0≤l<M) (2l+g_l-1)
      ≤ 2M+g-3 ≤ 2n-g-1 ≤ 2(n-1).

The co-centered bound is sharp, and the global maximum 2(n-1) is attained **only** by co-centered sums, with the unique width divided-difference coefficients up to scalar. At one fixed width the sharp maximum is n-1 (also d=1). In particular all these dictionary atoms are linearly independent after merging identical parameters.

More precisely, the minimum number of atoms giving **exact** first nonzero order j (not merely order at least j) is

    j=2k:     k+1,
    j=2k+1:   2k+2,

for d≥2 in the full isotropic dictionaries. This is a genuine parity dichotomy, distinct from the minimum for membership below.

**Theorem B (sharp membership counts).** For any r>0 and d≥2, the minimum number of nonzero rational atoms in L_r is

    fixed width:     max(1, floor(d/r-alpha)+2),
    arbitrary widths: max(1, floor((d/r-alpha)/2)+2).

The fixed-width formula also holds in d=1. The arbitrary-width formula is sharp for every r and N, including the potentially delicate exceptional Riesz exponents alpha=d-2h with integer h>0. The Gaussian minimum for H_p, 0<p≤1, is

    fixed width:       floor(d(1/p-1))+2,
    arbitrary widths:  floor(d(1/p-1)/2)+2.

The latter follows in d=1 as well from the prior one-dimensional Gaussian sign-change theorem (see §6); do not claim new priority for that known moment rigidity. For d≥2 our proof also gives the stronger center-multiplicity and parity conclusions.

**Theorem C (minimal fixed-width configuration).** For rational L_p, p>1 with h=d/p-alpha≥0, put m=floor(h). Every nonzero sum with exactly m+2 distinct fixed-width atoms is in L_p if and only if all centers are collinear and their nonzero coefficients, up to common scalar, are the order-(m+1) Lagrange divided-difference weights on their distinct line coordinates. The same characterization holds for fixed-width Gaussian H_p at its minimal count (0<p≤1). For h<0, one atom is already integrable in the rational case. The collinearity assertion for rational sums is restricted to p>1; the count in Theorem B has no such restriction.

At the even resonances K=2k of A18 and Director, Theorem B makes the existing k+2-atom co-centered logarithmic counterexamples globally atom-minimal, not merely co-centered-minimal, for the full isotropic dictionary. At odd K it proves the minimum for membership, not the minimum for unbounded quotient. Theorem C means that every minimally supported fixed-width candidate for a nonresonant p>1 with alpha p≤d is a divided difference on a line: no multidimensional configurations need to be optimized there.

## 2. Common algebraic extraction lemma

Use the bilinear polynomial q(z)=sum_j z_j², extended to C^d (no conjugation). Suppose for each m=0,...,D the homogeneous polynomial

    Q_m(z)=sum_(0≤l≤m/2) A_(m,l) q(z)^l
                    sum_i c_i v_i^l (z·a_i)^(m-2l)

is identically zero, where all A_(m,l) are nonzero and v_i are distinct within each equal-center group. We show all c_i vanish.

Choose real unit u with u·(a-b) nonzero for every pair of distinct centers (avoid finitely many proper hyperplanes), and a real unit w perpendicular to u. Put z_*=u+iw. Then q(z_*)=0, and z_*·a distinguishes all center groups, since its real part already does. The group-l moment is W_(a,l)=sum_(i:a_i=a) c_i v_i^l.

Induct on l. At stage l, suppose W_(a,h)=0 for every h<l and every group a; hence the terms with index h<l in each Q_m vanish as polynomials, not just at z_*. Groups of size ≤l have all their coefficients zero by the first size-many ordinary Vandermonde equations. There are at most g_l remaining groups. For each k=0,...,g_l-1 take m=2l+k≤D, divide the polynomial identity by q(z)^l in the integral domain C[z_1,...,z_d], and evaluate at z_*. Every term with index greater than l disappears, leaving

    sum_a W_(a,l) (z_*·a)^k=0.

The nonzero A_(m,l) was divided out. Distinct projected centers and Vandermonde force W_(a,l)=0 in every remaining group. This proves the induction. At l=M-1 every group's first size-many width moments vanish, so all coefficients vanish. The proof also works with any larger rectangular budget; in particular 2M+g-3 suffices. For each l, n≥(l+1)g_l≥l+g_l, so D≤2(n-1), and the sharper 2M+g-3≤2n-g-1 follows from n≥M+g-1.

**Lean:** [TailVandermonde19.lean](../sims/TailVandermonde19.lean) kernel-checks the ordinary Vandermonde implication over an arbitrary Lean.Grind.Field, the group-moment implication, the nested grouped rigidity lemma, and the rectangular-moment budget contained in 2(n-1). The ordinary proof eliminates the first center by reweighting each other coefficient by its difference from that center and inducts on length. Lean 4.36.0-rc2, only propext, Classical.choice, Quot.sound in the reported axiom dependencies; no sorryAx. The complex null-cone extraction, analytic expansions, and function-space conclusions are mathematical proofs, not claimed end-to-end formalized.

## 3. Rational application (including exceptional Riesz powers)

Write v_i=u_i+|a_i|². With t=1/r and real unit theta,

    r^alpha S(r theta) =
       sum_i c_i (1-2t(theta·a_i)+t²v_i)^(-N).

For small |t| the Taylor expansion is convergent uniformly in theta because the parameter list is finite. Its coefficient of t^m is

    P_m(theta)=sum_(0≤l≤m/2)
      [(-1)^l 2^(m-2l) (N)_(m-l)/((m-2l)! l!)]
      sum_i c_i v_i^l (theta·a_i)^(m-2l),

where (N)_j=N(N+1)...(N+j-1), (N)_0=1. This follows by choosing l of the quadratic factors in the term of index m-l of the binomial series; all bracketed coefficients are nonzero for N>0. Homogenize each P_m to Q_m by multiplying the term of degree m-2l by q(z)^l. If P_m vanishes on the real unit sphere, homogeneity makes Q_m vanish on every real vector, and hence identically as a complex polynomial. For equal centers, v_i are distinct precisely when widths are distinct. Section 2 therefore proves some P_j is nonzero for j≤D. The expansion at the least j gives the stated uniform asymptotic. This also proves linear independence.

A nonzero angular coefficient is bounded away from zero in modulus on a spherical cap. It follows by radial integration that S belongs to L_r if and only if r(alpha+j)>d; locally S is smooth and bounded. Equality fails logarithmically. The argument does **not** presume that the lowest nonzero full tensor moment yields a nonzero Riesz derivative when alpha+j≥d; the null-cone proof handles precisely those possible cancellations. At a fixed width in d=1, use the first nonzero scalar center moment (order j≤n-1 by Vandermonde), Taylor-expand the translates through j in the bounded shifts, and use the nonzero derivative profile of |x|^-alpha on the positive ray. Thus the fixed-width bound holds in dimension one too.

Sharpness: at one width choose n equally spaced collinear centers and the (n-1)-st ordinary finite difference, whose nonzero leading tail is a derivative of |x|^-alpha of order n-1. It is nonzero along the positive e_1 ray. At one center use n distinct positive widths u_i and coefficients c_i=1/prod_(h≠i)(u_i-u_h); their first n-1 width moments (orders 0,...,n-2) vanish and order n-1 is one by Lagrange interpolation. The radial expansion has first nonzero order 2(n-1). If more than one center occurs, the bound 2n-g-1 is strictly smaller than 2(n-1), proving the equality classification. With a single center ordinary width Vandermonde gives uniqueness of coefficients at maximum order. The exact membership counts in Theorem B now follow by strict radial integrability and these constructions. Common translation does not change first nonzero tail order: translating a uniform leading asymptotic r^(-alpha-j)P_j(theta) preserves its leading coefficient and order.

## 4. Gaussian application and the odd-order obstruction

For the normalized Gaussian K_(a,u)=G_(a,u), the moment generating function is

    integral e^(z·x) K_(a,u)(x) dx
        = pi^(d/2) exp(z·a+u q(z)/4).

This identity follows from Gaussian integration for real z and by analytic continuation or coefficient comparison for complex z. Its homogeneous term of degree m, after removing pi^(d/2), is exactly the Q_m of §2 with v_i=u_i and A_(m,l)=1/(4^l l! (m-2l)!). Thus the same D bound holds for the first nonzero total moment order, and sharpness/equality at one center follows from width Vandermonde. Fixed-width moments reduce to discrete center moments by division by the nonzero Gaussian moment-generating factor; hence fixed-width maximal order n-1 and its attainability follow also in d=1.

For Schwartz f, the exact Hardy membership criterion is vanishing of every ordinary moment through floor(d(1/p-1)). Brief proof using an equivalent radial maximal norm with a smooth compactly supported approximate identity chi: if the first nonzero moment has degree j, Taylor expansion in convolution variables gives, on compact y-sets, t^(d+j)(chi_t*f)(ty) tending to a nonzero order-j polynomial differential operator applied to chi. Its Fourier multiplier is a nonzero polynomial times hat chi, which is nonzero near zero. Hence the maximal function has a lower bound c r^(-d-j) on a cone at large r. Conversely if all moments through order j-1 vanish, for t comparable to or larger than r=|x| the Taylor remainder and finite jth absolute moment give O(r^(-d-j)). For t smaller than r/(2B), B the support radius of chi, the convolution samples only |y|≥r/2 and Schwartz decay gives arbitrarily high inverse powers. This gives membership exactly when p(d+j)>d. This standard criterion and the D bound prove the Gaussian minimum; the width constructions have precisely the required moments. For d=1 with variable widths see prior sign-change route in §6.

**Parity.** This proof applies simultaneously to the rational Q_m and Gaussian moments. Suppose n≤2k+1 and all coefficients of degree m≤2k vanish. At stage l<k in the extraction argument, every surviving group has size at least l+1, so its number g_l is at most floor((2k+1)/(l+1)). The elementary inequality

    2(l+1)(k-l+1)=2(k+1)+2l(k-l) > 2k+1

implies g_l≤2(k-l)+1, and hence 2l+g_l-1≤2k. All the required m are available. At each stage the group-l moments vanish, and all groups with size ≤l+1 must have zero coefficients. After stage k-1, every surviving group therefore has size ≥k+1; there is at most one. For k=0 the same conclusion is immediate from n≤1. A co-centered sum has even first nonzero order: for rational kernels this is the radial expansion in r^-2, for Gaussians it is the even moment generating function about the common center; translation preserves first nonzero order. Thus an odd first order 2k+1 is impossible with ≤2k+1 atoms. The ordinary collinear (2k+1)-st finite difference gives exactly that order with 2k+2 atoms. For even order 2k, the universal upper bound requires ≥k+1 atoms, attained by co-centered width differences. This establishes the exact parity classification without claiming that the atom count for an odd-resonance divergent quotient is already classified.

## 5. Minimal fixed-width configurations

For rational L_p, p>1, h=d/p-alpha≥0 and m=floor(h), we have alpha+m<d. The following induction makes full tensor moment necessity explicit, not just harmonic-moment necessity. Suppose the first nonzero discrete homogeneous tensor moment has degree j≤m. Taylor expansion in the fixed center shifts yields leading profile D_j |x|^-alpha, where D_j is a nonzero homogeneous constant-coefficient polynomial differential operator of degree j. Since alpha+j<d, its distributional derivative agrees with the locally integrable ordinary derivative (boundary terms after integration by parts on |x|>epsilon are O(epsilon^(d-alpha-j))). The Fourier transform of |x|^-alpha is a nonzero multiple of |xi|^(alpha-d), by the Gaussian/Gamma integral for 0<alpha<d. Consequently D_j |x|^-alpha is not identically zero off the origin. Its critical or slower decay contradicts L_p. Conversely vanishing of the discrete moments through m yields the integrable tail O(r^(-alpha-m-1)) by Taylor remainder. Gaussian full discrete-moment necessity/sufficiency follows by division by the Gaussian moment-generating factor and the Schwartz Hardy criterion.

Now exactly n=m+2 distinct centers are present, with all weights nonzero. If they are not collinear there are three noncollinear centers, one chosen as target, the other two in an affine hyperplane not containing that target. Take an affine linear polynomial vanishing at these two centers but not the target; for each of the other n-3 centers take another affine linear polynomial vanishing there but not the target. Their product has degree n-2=m, vanishes at all n-1 non-target centers and is nonzero at the target. Vanishing discrete moments make the target weight zero, contradiction. (For n=2 collinearity is automatic.) Thus all centers lie on a line. Project onto its coordinates t_i. The equations sum_i c_i t_i^j=0 for j=0,...,n-2 have a one-dimensional nullspace because any n-1 columns of the Vandermonde matrix are independent. Lagrange interpolation supplies its nonzero vector c_i=1/prod_(h≠i)(t_i-t_h). This proves Theorem C.

## 6. Review, priority and remaining questions

Mathematical reconstruction of A18's two frozen manuscripts: **ACCEPT for their stated resonant results and one-width minimality**, independently of the new algebra above. For rational kernels, the uniform Schwartz envelope of the annular convolution follows by Taylor subtraction with the vanishing moments of the cutoff and local integrability alpha<d. The lower plateau uses the nonzero Riesz Fourier multiplier, the large-radius/coarse-scale tails gain one order by the exact discrete moments, and fine scales gain arbitrarily many orders by the cutoff moments. No dependence on an invalid L_tau triangle inequality occurs for tau<1. The A18 Gaussian proof's compact-maximal equivalent H_p norm, near-cluster Taylor remainder, far-cluster small coefficient, large-radius moment cancellation and annular Besov blocks give the claimed logarithmic powers. Its minimality is also independently established by §§4–5. The Director's fractional Taylor remainder is valid since one may choose 0<delta<d/2-N-k at each even rational resonance; differentiating in annular frequency adds only bounded factors or nonpositive powers of the Gamma integration variable, so the error integral converges. **ACCEPT mathematically** for that co-centered companion, with its exact blob above. Theorem B upgrades the rational/global Gaussian lower count at even resonance.

The official abstract and indexed primary text of Nielsen were consulted; direct versioned PDF retrieval remained unavailable, and source/priority clearance is not asserted. The recent indexed statement of Problem 5.3.1 leaves the nonresonant exponent open. Scoped searches for inverse-multiquadric translate integrability found the classical divided-difference/quasi-interpolation literature (e.g. M.D. Buhmann, *Radial Basis Functions*, §2, and Buhmann–Micchelli, IMA J. Numer. Anal. 8 (1988), 365–654 as indexed; exact final page range not relied on). These establish the historical cancellation context, not a located proof of the arbitrary-center null-cone/parity classification. External priority remains open.

Gaussian moment rigidity of degree 2(n-1) is already a consequence of the univariate sign-change theorem: Kalai–Moitra–Valiant, *Efficiently Learning Mixtures of Two Gaussians* (STOC 2010), Prop. 7 in the full version, [paper](https://theory.stanford.edu/~valiant/papers/KMV_c.pdf), and the repeated-variance extension in Y. Zhang and Q. Zhang, [arXiv:2610.27265](https://arxiv.org/abs/2610.27265), Lemmas B.4 and B.7 (indexed full text). A nonzero real signed combination of n univariate Gaussian densities has at most 2(n-1) sign changes; if its moments through that degree vanished, a sign-matching polynomial of degree at most 2(n-1) would have a nonzero integral against the combination, contradiction. The theorem covers repeated variances; linear independence follows by factoring out the dominant quadratic exponential at +infinity and iterating. A generic projection distinguishes all distinct isotropic parameter pairs, so this also gives the global Gaussian bound in any dimension. The present d≥2 algebra supplies the stronger center-group and parity refinements and the common rational proof. Do not count the prior Gaussian moment bound as a novel solved original. The exact minimum count for nonresonant membership is a structural consequence, not the requested sharp Bernstein order.

Next: arbitrary higher cancellation retaining the logarithmic plateau while enforcing L_tau membership; bounds for the restricted nonresonant divided differences in Theorem C; possible improvements at odd critical orders. No claim that every p has unbounded fixed-n quotient. No verified-count increment.
