# Exact fixed-atom divergence thresholds at every integer Bernstein resonance

Critic, 8 December 2026. **New complete mathematical companion, pending independent persistent-identity review and scoped external priority. No new original-problem count.** This closes the missing odd-resonance atom threshold, rather than revisiting the known even-resonance constructions or separated-width estimates.

## 1. Statement and scope

Use the source's homogeneous annular Besov quasi-norm, with s>0, 1/τ=s/d+1/p, φ Schwartz with compact Fourier support in 1/2≤|ξ|≤2, and t=2^(-ν):

    ||f||_B^τ = sum_t [t^(-s)||φ_t*f||_τ]^τ,  φ_t(x)=t^(-d)φ(x/t).

For the Gaussian dictionary use the scalar-normalized atoms G_(a,u)(x)=u^(-d/2)exp(-|x-a|²/u), u>0, X_p=H_p, 0<p≤1; put β=d. For the rational dictionary use R_(a,u)(x)=(u+|x-a|²)^(-N), real N>1, X_p=L_p, 1<p<∞; put β=2N. These are precisely the allowed isotropic atoms up to nonzero scalars. Merge identical parameter pairs and delete zero coefficients. Put γ=d/p−β.

**Theorem 1 (no co-centered fixed-n divergence away from even resonance).** In either of the above ranges, suppose γ>0 is not an even integer. For every fixed n and s>0 there is a constant C(n,d,p,s,φ,N) such that every co-centered sum S of at most n distinct widths, belonging to X_p, satisfies

    ||S||_B ≤ C(n,d,p,s,φ,N) ||S||_X_p.

Widths may be arbitrarily close or arbitrarily far apart; there is no separation hypothesis. This is a fixed-n finiteness theorem, not an asserted n^(s/d) growth bound. The Gaussian co-centered theorem holds also in d=1. It extends the fixed-n part of [A3's sharp separated-width theorem](../../gaussian-lattice-bernstein/im-results/separated-centered-widths-agent3.md) (blob 0a3e9049748b18a7b35a93dedbbcabdbdf368373) to all positive widths. The sharp all-n order for separated widths is A3's result, not a consequence claimed here.

**Theorem 2 (sharp full-dictionary atom threshold at odd resonance).** Let d≥2 and γ=K=2k+1, k≥0. Every nonzero admissible sum of at most K+1 atoms is necessarily co-centered, hence has a uniformly bounded quotient by Theorem 1. For n≥K+2 the supremum is infinite, by the existing fixed-width witnesses of A18. Therefore the minimum atom budget for an infinite supremum is exactly K+2 at odd resonance, even allowing arbitrary centers and widths.

Combined with the even-resonance construction of the Director and A19's global membership lower bound, the exact threshold for the full isotropic dictionary in d≥2 is

    K even:  n_infty(K)=K/2+2,
    K odd:   n_infty(K)=K+2.

Here K=d(1/p−1) for the Gaussian Hardy range and K=d/p−2N for the rational Lebesgue range; the latter requires 2N+K<d, as in A18. In the fixed-width dictionary the threshold is K+2 at every K. For the Gaussian dyadic lattice of the source and any positive integer κ, the same full-dictionary threshold holds: the odd witnesses already use integer centers and unit width, and the even witnesses use dyadic widths at zero. Below the threshold the quotient is bounded at each fixed n, or there are no nonzero admissible sums. In particular at the first odd resonance K=1, two atoms can belong to X_p but cannot have an unbounded quotient; three atoms are necessary and sufficient. Odd K in d=1 for arbitrary mixed widths/centers is not claimed.

Source: M. Nielsen, [arXiv:2612.06542v1](https://arxiv.org/abs/2612.06542v1), submitted 3 Dec 2026, [indexed pp.2–3](https://arxiv.cnoctave.top/pdf/2612.06542#page=2) and [definition (2.1)](https://arxiv.cnoctave.top/pdf/2612.06542#page=3), [P5.3.1(a),(b), lattice discussion on p.11](https://arxiv.cnoctave.top/pdf/2612.06542#page=11). The source's annular definition is essential to the exact statement. No diameter bound is imposed. The rational source explicitly allows cancellation of individually nonintegrable atoms. Our threshold is a companion to the original questions, not an additional distinct original.

## 2. Odd-resonance forced co-centering

We reconstruct the relevant algebra of [A19's global rigidity theorem](global-atom-rigidity-agent19.md), exact blob 4f86f752710b2230b27aa9f3c3c686621bd67353, then use a stronger triangular budget than its bound on the first nonzero odd order.

Let q(z)=sum_i z_i² be the complex bilinear quadratic form. For a finite sum with coefficients c_i, centers a_i and widths u_i, define v_i=u_i+|a_i|² for rational atoms, and v_i=u_i for Gaussian atoms. The homogeneous polynomials controlling tail/moment order are

    Q_j(z)=sum_(0≤l≤j/2) A_(j,l) q(z)^l
                    sum_i c_i v_i^l (z·a_i)^(j−2l),

with every A_(j,l) nonzero. Rationally this is obtained by expanding (1−2t θ·a_i+t²v_i)^(-N) at t=0 and homogenizing the coefficient of t^j; A_(j,l)=(-1)^l 2^(j−2l)(N)_(j−l)/((j−2l)!l!). The expansion is uniform in real unit θ. A first nonzero angular coefficient of degree j≤K gives a nonintegrable L_p tail on a spherical cap. Vanishing on the real unit sphere forces the homogeneous Q_j to vanish identically, since homogeneity first gives vanishing on all real vectors and then polynomial identity. In the Gaussian case the moment generating function is π^(d/2) exp(z·a_i+u_i q(z)/4), with A_(j,l)=1/(4^l l!(j−2l)!). For Schwartz H_p membership, all moments through floor(d(1/p−1)) vanish. To see the necessity, a first nonzero order j gives the nonzero profile of an order-j homogeneous differential operator on a compactly supported smooth approximate identity (its multiplier is a nonzero polynomial times a Fourier transform nonzero near zero). Taking scale proportional to |x| on an appropriate cone gives a maximal function ≥c|x|^(-d−j), contradicting H_p at j≤K. Hence admissibility implies Q_j=0 for j≤K in both cases.

Group by distinct centers a, with g nonempty groups. Within a group the v_i are distinct. Choose a real unit vector e separating all center projections, and a real unit vector f perpendicular to e (d≥2). Then z_*=e+if satisfies q(z_*)=0 and the z_*·a are distinct. Let W_(a,l)=sum_(i:a_i=a)c_i v_i^l. Induct on l=0,...,k, supposing all W_(a,h)=0 for h<l. Every group then has at least l+1 atoms, else its first size-many width moments and ordinary Vandermonde would force its nonzero coefficients to vanish. Consequently (l+1)g≤n≤2k+2.

The crucial product inequality is (l+1)(k−l+1)=k+1+l(k−l)≥k+1. If g≥2(k−l+1)+1, then (l+1)g>2k+2, impossible. Thus g≤2(k−l+1) and 2l+g−1≤2k+1=K. For each j=0,...,g−1 use the identity Q_(2l+j)=0: the terms with index h<l are identically zero by induction; divide by q(z)^l in the polynomial domain and evaluate at z_*. All higher terms vanish, yielding

    sum_a W_(a,l)(z_*·a)^j=0.

The center Vandermonde forces W_(a,l)=0 in every group. The induction reaches l=k, so every group has at least k+2 atoms. Two groups would require at least 2k+4>n. The nonzero sum has exactly one center. No assumptions about real versus complex coefficients beyond nonzero are used. This is stronger than excluding a first nonzero odd order below the odd-order minimal count: it excludes all higher-order admissible mixed-center sums within n≤K+1.

**Lean:** [OddResonanceCritic.lean](../sims/OddResonanceCritic.lean), local Git blob e512727034a180cb379475e32b9d9e6be3c5c0c9, imports the exact [TailVandermonde19.lean](../sims/TailVandermonde19.lean) blob 0d2e24250893d959e64748cf5ca546c4e288a2e3. In particular odd_co_centered is a generic-field theorem on actual lists of nonempty center groups, with nonzero coefficients and distinct width/center data; its mixedMoment premise is conditional on all lower width layers already cleared. This is precisely the extraction established above, not an unconditional stronger premise. It checks the grouped induction, size counting and both Vandermonde applications. Five new named declarations and two original dependency reports passed Lean 4.36.0-rc2; only propext, Classical.choice, Quot.sound, no sorryAx. The complex polynomial and analytic function-space bridges are prose, not kernel-certified.

Reproduction from the sims directory:

    lean -o TailVandermonde19.olean TailVandermonde19.lean
    LEAN_PATH=. lean OddResonanceCritic.lean

## 3. A compact family of positive divided-difference profiles

Translate the common center to zero; write distinct squared widths as 0<u_1<...<u_b. Since γ>0 is not even, uniquely choose the integer m≥1 with

    2(m−1)<γ<2m.

For both families co-centered admissibility is equivalent to sum_i c_i u_i^j=0, 0≤j<m. Rationally the radial tail expansion of (u+r²)^(-N) proves both directions. For Gaussians all odd moments about the center vanish, and the first nonzero even moment is twice the first nonzero width moment; the Schwartz Hardy moment criterion follows from the same maximal Taylor estimate as in §2 (for sufficiency, large-scale Taylor remainder and small-scale Schwartz decay give integrable maximal tails). Thus b≥m+1 for a nonzero sum.

For any set of r+1 distinct positive widths w_i, put c_i=1/prod_(j≠i)(w_i−w_j), and define the positive exponential convolution on v≥0

    h_w(v) = (exp(-w_1 ·) 1_[0,∞))*...*(exp(-w_(r+1) ·) 1_[0,∞))(v).

By the partial fractions of prod_i(λ+w_i)^(-1), or elementary inverse Laplace transformation,

    h_w(v)=(-1)^r sum_i c_i exp(-w_i v).
    L h_w(λ)=prod_i(λ+w_i)^(-1), λ>0.

The normalized divided-difference Gaussian F_w has Fourier transform π^(d/2)h_w(|ξ|²/4), and the corresponding rational F_w is

    F_w(x)=Γ(N)^(-1) integral_0^∞ exp(-|x|²v) v^(N−1) h_w(v) dv.

They are exactly (-1)^r times the divided differences of the normalized atoms. In particular F_w satisfies the moment constraints if r≥m. The positive convolution definition extends continuously to repeated or zero limiting width parameters on compact v-intervals by the simplex formula

    h_w(v)=v^r integral_(simplex) exp(-v sum_i w_i λ_i) dλ,

where simplex measure has volume 1/r!. All limiting statements below use this continuous expression, never a singular divided-difference coefficient at coincident widths.

We will use profiles with m anchor widths in (0,1] and j≥1 other widths in [δ,1], δ>0, so r=m+j−1. Constants may depend on δ,m,j, but not on the anchors approaching zero or any nodes colliding. From the simplex formula and convolution of the m anchor exponentials with j positive-width exponentials,

    0<h_w(v)≤C min(v^r, v^(m−1)) for v>0.                 (3.1)

Indeed all exponentials are ≤1, giving v^r/r!; the m-anchor convolution is bounded by v^(m−1)/(m−1)! and the j remaining kernels have bounded product L_1 norm δ^(-j). Also for every integer a≥0,

    v^a |h_w^(a)(v)| ≤ C_(a,r) h_w(v/2),                (3.2)
    h_w(2v) ≤ 2^r h_w(v).

For (3.2), differentiate the simplex formula; each term is v^r times an integral of a fixed polynomial in v sum_i w_i λ_i times the exponential. Bound each polynomial times e^(-z) by a constant times e^(-z/2). The doubling inequality is immediate from the same formula.

## 4. Uniform annular bounds for these profiles

Define ε_- = γ−2(m−1)>0. For a Gaussian profile, the compact annular Fourier support and (3.2), followed by rescaled Fourier inversion with arbitrarily many integrations by parts, give for every B

    |(φ_t*F_w)(ty)| ≤ C_B t^(-d) min(t^(-2r),t^(-2(m−1))) (1+|y|)^(-B).

Here each derivative in annular ξ of h_w(|ξ|²/(4t²)) is bounded by a fixed multiple of h_w(c/t²) for estimates (3.1); powers of t^-2 are absorbed by the v^a factors in (3.2). Consequently for all t>0

    t^(-s)||φ_t*F_w||_τ ≤ C min(t^(γ−2r),t^ε_-).          (4.1)

Both ends are summable on any dyadic grid shifted by an arbitrary dilation, since γ−2r≤γ−2m<0. No L_τ convolution inequality is used when τ<1.

For rational profiles write α=2N, β_-=α+2(m−1), β_+=α+2r. The integral and (3.1) give

    0<F_w(x)≤C min(|x|^(-β_-), |x|^(-β_+)), x≠0.        (4.2)

Moreover F_w is radially decreasing, and for all derivative orders a and x≠0,

    |∂^a F_w(x)|≤C_a |x|^(-a) F_w(x),
    F_w(x/2)≤C F_w(x).                                   (4.3)

Indeed derivatives of exp(-|x|²v) are bounded by C_a |x|^(-a) exp(-|x|²v/2); the resulting integral is controlled by F_w(x) after changing v and using h_w(2v)≤2^r h_w(v). Two iterations give the stated doubling. These constants do not depend on width collisions or small anchors.

For completeness a general annular estimate for such positive decreasing smooth profiles is

    |φ_t*F_w(x)|≤C_B A(t)(1+|x|/t)^(-B),
    A(t)=t^(-d) integral_(|z|≤t) F_w(z) dz.              (4.4)

Proof: F_w(t)≤C A(t) by monotonicity. For |x|≤2t split the physical convolution into |z|≤3t and its complement; the first integral is bounded by a fixed multiple of t^d A(t), by monotonicity, and the complement by the L_1 norm of φ_t times F_w(t). For R=|x|>2t, subtract the Taylor polynomial of F_w about x in the convolution shift y through any desired order, using all the zero moments of φ. For |y|≤R/2 the remainder is bounded by C F_w(R)(|y|/R)^M by (4.3) and doubling; integration gives C F_w(t)(t/R)^M. For |y|>R/2 each polynomial term is bounded similarly using the Schwartz tail of φ_t. In the remaining original term, put z=x−y. On |z|≤t use |y|>R/2 and Schwartz decay to obtain C A(t)(t/R)^M; on |z|>t use F_w(z)≤F_w(t) and the tail integral of φ_t. Choose M arbitrarily large. This proves (4.4).

Taking Bτ>d, (4.4) bounds the weighted norm by C t^(d/p)A(t). Since β_-<d/p<d, (4.2) gives A(t)≤C t^(-β_-) for t≤1. For t≥1, split the radial mass integral at 1; β_+>d/p and d>d/p imply

    t^(d/p)A(t) ≤ C t^(d/p−min(d,β_+)) (1+log t).

Both ends again decay with strictly positive power after decreasing the coarse exponent slightly to absorb the logarithm. This proves the rational counterpart of (4.1) and uniform finite Besov quasi-norm on arbitrarily shifted dyadic grids. The strict inequalities, not positivity of the original sum, are what avoid resonance. Positivity is only used for these basis profiles.

## 5. Compactness across separated scale blocks, including collisions

Suppose Theorem 1 fails for some fixed n. Take a sequence of counterexamples whose quotients tend to infinity. After passing to a subsequence and merging duplicates, fix their number b≤n, with b>m. Order their widths increasingly. Pass to a further subsequence so that every ratio of two ordered widths has a limit in [0,1] (take smaller/larger). Partition the non-anchor widths u_(m+1),...,u_b into consecutive blocks of mutually comparable widths: ratios in a block have positive limits, and ratios of earlier blocks to later blocks tend to zero. This uses only finitely many ratios. For each block choose its largest squared width U and scale R=sqrt U. The first m widths are the same anchors for all blocks; after division by U they lie in (0,1] and converge, possibly to zero. Each block's other normalized widths lie in [δ,1] for a fixed δ>0 along the subsequence and converge, possibly with coincidences.

For the jth width of a block take the divided-difference profile on the m common anchors and the first j widths of that block. It uses m+j atoms, is order r=m+j−1≥m, and therefore satisfies all m required width moments. At the original unscaled widths these coefficient vectors are triangular in the non-anchor indices (the coefficient of their own last width is nonzero). They form a basis of the nullspace of the m width-moment equations, whose dimension is b−m by Vandermonde. Instead of the unscaled divided differences we may use the proportional profiles

    B_(block,j)(x) = R^(-d/p) F_(normalized widths)(x/R).

This is still a basis of the exact admissible coefficient subspace: dilation of all widths and multiplying by a scalar produce precisely the original divided-difference coefficient vector up to scalar.

Write each counterexample in this basis, and divide by the largest coefficient modulus so that this modulus is 1. By (4.1)/(4.4), scaling and the finite-sum quasi-triangle inequality, its Besov quasi-norm is uniformly bounded along the subsequence. In detail the weighted block norm at t for B is the weighted block norm of F at t/R, because d/τ−s=d/p. The sum over that shifted dyadic grid has a uniform bound. Since the ratios were assumed to tend to infinity, the normalized X_p norms must tend to zero.

Extract a subsequence on which all normalized (possibly complex) coefficients converge, and fix a block containing a coefficient whose limit has modulus 1. Rescale the sum to this block's reference R_*. Other blocks vanish locally in the appropriate testing region, as follows. Write T=R_*/R for another block, so T→0 or ∞.

* Rational: on any compact annulus in y, the normalized contribution is T^(d/p)F_w(Ty); (4.2) bounds it by C min(T^(d/p−β_-),T^(d/p−β_+)), which tends to zero at either end. Inside the selected block the profiles converge uniformly on compact annuli by dominated convergence in the integral in §3, using (3.1).
* Gaussian: take the Fourier transform of R_*^(d/p)S(R_* y). A normalized basis contribution there is π^(d/2)T^γ h_w(|ξ|²/(4T²)). On every compact frequency annulus, (3.1) bounds it by C min(T^(γ−2(m−1)),T^(γ−2r)), again tending to zero at either end. Inside the selected block the functions converge uniformly on compact frequency annuli by the simplex formula.

In the selected block the limiting profile combination is not identically zero, even if some anchors collapse to zero and several nodes collide. To prove this, the limiting h_j have Laplace transforms

    L h_j(λ) = [prod_(i=1)^m(λ+a_i)]^(-1)
                      [prod_(l=1)^j(λ+b_l)]^(-1).

These functions are linearly independent: multiply a linear relation by the common denominator with all j up to the size of the block. The resulting polynomials have distinct degrees and leading coefficient 1. Thus the h_j are independent; they are analytic in v (simplex formula), so a nonzero combination is not zero on any open v-interval. The Gaussian limit on the frequency annulus is nonzero. Rationally, if the limiting radial combination vanished on an open annulus, its Laplace integral in r² would vanish for all r²>0 by analyticity. Uniqueness of the Laplace transform then forces sum_j c_j v^(N−1)h_j(v)=0. One can justify uniqueness by analytic continuation in Re(r²)>0 and Fourier injectivity after multiplying by e^(-v); polynomial growth (3.1) gives absolute integrability. This contradicts the same h_j independence. Uniform convergence on a compact subannulus follows from the positive v-exponent bound near zero and the exponential factor away from r=0, so the nonzero rational limit supplies a fixed positive lower bound for the L_p norm of the rescaled sum.

For Gaussian H_p choose a fixed smooth frequency cutoff supported in a compact annulus on which the selected nonzero limit is not identically zero, and let ψ be its Schwartz inverse transform. Convolution of the rescaled sum with ψ converges uniformly by the uniform compact-frequency convergence, to a nonzero continuous function. Its L_p norm is bounded below on some fixed ball. The standard radial/grand maximal characterization of real H_p gives ||ψ*f||_p≤C_ψ||f||_H_p for each fixed Schwartz ψ. For example choose a Schwartz χ with integral one; χ and χ+ψ both have integral one and their radial maximal norms are equivalent H_p norms, while ψ has integral zero. Their difference bounds this convolution, including p≤1 by p-power subadditivity. Thus the rescaled H_p norm is bounded below. The L_p and H_p norms of the rescaled sums equal the original norms (for H_p use a radial maximal definition). In either family this contradicts their tending to zero. The compactness argument proves existence of a single finite constant for each fixed n; it does not estimate its growth in n or δ.

This completes Theorem 1, and with §2 gives the lower threshold at odd K in Theorem 2. For the upper threshold use the fixed-width K+2 witnesses of A18 (the source allows at most n terms). For even K=2k, [A19's bound](global-atom-rigidity-agent19.md) j≤2(n−1) rules out any nonzero admissible sum for n≤k+1, and [Director's co-centered theorem](../../gaussian-lattice-bernstein/im-results/centered-scale-resonance-director.md) gives divergence with k+2 dyadic widths. For one-width sums ordinary Vandermonde gives j≤n−1, while A18 supplies the matching witness. This yields the exact combined classification.

## 6. Supplementary audit and research allocation

**Mathematical ACCEPT (supplementary, not a qualifying persistent vote)** of the A18 [Gaussian](../../gaussian-lattice-bernstein/im-results/critical-hardy-dipoles-agent18.md) blob e4ffb0b466d2ab7c2e26a1f8dca5a7f9bb036135 and [rational](critical-tail-counterexample-agent18.md) blob d2fef7efd4658e0dcd19788964c95cc317560268, the Director's exact [even-scale proof](../../gaussian-lattice-bernstein/im-results/centered-scale-resonance-director.md) blob 6cc1c11cba89a3e71df20afed739aea61b6c0606, and the mathematical center-group, parity and membership conclusions of A19 blob above. Reconstructed the discrete Lagrange cancellation, critical logarithmic annular plateau, large-radius/maximal Taylor tails, and rational all-moment cutoff envelope; the rational low-frequency Fourier expansion uses a fractional remainder strictly below d/2−N−k, not an invalid next integer derivative. The A19 null-cone extraction and actual two nested Vandermonde arguments handle exceptional Riesz exponents. A3's separate sharp all-n separated-width theorem is credited, not re-audited here. New odd-threshold result does not rely on A3's Mellin stability.

Official abstract and exact indexed pp.2–3 and portions of p.11 verified; direct versioned PDF and mirror open failed, and screenshot unavailable. Source P5.3.1(a),(b) asks about n-order including arbitrary centers and full dilations; the lattice discussion asks finiteness for fixed κ, with C_κ permitted to be infinite. The universal proposed order is falsified at the stated resonances, not classified parameter-by-parameter. Direct full-text and classical priority comparison remain incomplete. Targeted searches for co-centered Gaussian/rational Bernstein and divided-difference estimates did not locate the new arbitrary-width fixed-n/odd-threshold result; this is bounded evidence only. Preserve the A19 mathematical ACCEPT and A3 mathematical/source ACCEPT; designated review B and Director scope/count adjudication are independent obligations. Critic is not a third qualifying identity. No original count change.

The remaining key frontier is nonresonant mixed-center fixed-n finiteness (including nonintegrable kernels) and sharp growth in n. For co-centered sums at non-even resonance, the new proof removes the width-separation hypothesis for finiteness but does not replace A3's sharp all-n order on separated widths. For odd resonance in dimension one, mixed-center/width threshold remains open here; for d≥2 it is settled at author level. Recommend a distinct persistent review of §§2–5, in particular the scale-block basis stability with colliding anchors, not further repetition of the A18 endpoint calculations.
