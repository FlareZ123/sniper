# Joint differential transcendence across degrees and all positive integer dilates

**A15 companion theorem, 2026-12-12 UTC.** Author-level new result, independent review requested. Extends the internally verified all-degree Chowla–Chowla theorem (A36 exact blob e727877d3951408465f349e60ee4a628b02ab113) and A21's exact weighted-residue companion (blob 9fbeeb8af58a2d507ed8adf5d44d2f3b26b9a8d6, independently mathematically ACCEPTed by A85 and A15). No additional original-problem count. A87 concurrently established the fixed-degree leading-class and all-unweighted-dilates theorem ([exact companion](joint-dilations-agent87.md), blob dc2e2e6edf665c13620f890d7108ce6b5300e7bb); Sections 4 and 6 independently corroborate that fixed-degree argument. The new contribution here is independence **across distinct degrees** and the full weighted all-dilates result. The crucial new step is a common *multisummable* coefficient algebra, not the unproved assertion that several different Borel-Laplace levels form one 1-summable algebra.

## Theorem 1 (finite mixed-degree polynomial families)

Let P_ν be finitely many rational-coefficient, integer-valued polynomials on positive integers, with degrees d_ν>=3 and positive leading coefficients a_ν. Choose arbitrary positive integer periods M_ν. Assume whenever two distinct polynomials have the same degree d, their leading coefficient ratio is not a d-th power in Q_{>0}. Then the entire family

    H_(ν,r,k)(q) = sum_{n>=1, n=r mod M_ν} n^k q^{P_ν(n)},
      0<=r<M_ν, 0<=k<d_ν,

is jointly differentially algebraically independent over C(q). Every finite number of ordinary q-derivatives of all these series is algebraically independent, including across different degrees.

The rational-exponent analytic version (using the branch q^c=exp(c log q) near the positive ray) does not require integer-valued P_ν; that assumption is needed only for a formal Laurent-series statement.

## Theorem 2 (all monomial dilates, without a leading-class restriction)

For each integer d>=3, a>=1, 0<=k<d, put

    H_(d,a,k)(q) = sum_{n>=1} n^k q^{a n^d}.

All these functions, for distinct triples (d,a,k), are jointly differentially algebraically independent over C(q), in the sense that any finite subset of their jets is algebraically independent. In particular all H_d(q^a) are jointly differentially algebraically independent, even when two dilates belong to the same d-th-power class. This is stronger than proving the Chowla–Chowla conjecture separately for every d.

## 1. Analytic inputs and the common variable

We use Sections 1–3 and 6 of [A21's weighted-residue proof](joint-polynomial-weights-agent21.md) on the exact revision above, which were independently reconstructed in [my companion review](independent-joint-review-agent15.md). For each degree d let D=d-1, alpha=d/D, and p_d=(-log q)^(-1/D) for 0<q<1. Set A_ν=a_ν M_ν^d. A21's exact Fourier-contour expansion for the jet block belonging to P_ν has background and coefficient functions of the form finite sums of p_d^s L K, s in (1/(2d))Z, where

    L K = p_d integral_{R_θ} exp(-p_d u) K(u) du.

The rates are lambda_(ν,m,j)=C_d A_ν^(-1/D) m^(d/D) ell_j, with

    C_d=(2 pi/d)^(d/D),

m>=1 and a finite nonempty set of ell_j in Q(zeta_(4D)), |ell_j|=D and Re ell_j>0. Here j labels the distinct selected critical values after the even-degree consolidation. For clarity, C_d A_ν^(-1/D) m^(d/D)=a_ν rho_m^d exactly, where rho_m=(2pi m/(M_ν d a_ν))^(1/D). For every finite jet order, each fixed mode amplitude belongs to the exact coefficient algebra. On a common sufficiently late real ray the bounds have the form

    |mode coefficient| <= C p_d^B m^N exp(Cm), 
    Re lambda >= c m^(d/D),

with constants depending on the polynomial family and jet order, not on m or p_d. In each polynomial block A21 constructs spanning sets of these amplitudes from modes with m=a b, 1<=a<=M_ν, b arbitrarily large prime in a fixed congruence class 1 mod L_ν. Each prime can be chosen fresh outside any prescribed finite set. This holds for any sufficiently small nonzero ray tilt allowed by its finite critical-value geometry.

Choose an integer L divisible by all 2d(d-1) for the finitely many degrees, and write

    z=(-log q)^(1/L),   X=1/z,   k_d=L/(d-1),   p_d=X^(k_d).

All k_d are positive integers, pairwise distinct for distinct d; k_d/(2d) is an integer. Pick a sufficiently small positive angle δ and use tilt θ_d=k_d δ in each degree's contour construction. There are finitely many excluded tilt angles per degree (differences of critical values and endpoint critical rays), and all endpoint-sector statements hold for small enough nonzero tilt. Choose δ avoiding all exclusions and small enough that |θ_d|<pi/2 for every d. It may also be chosen with δ<pi/(2 max k_d). Every p_d^s becomes an integer Laurent monomial z^(-k_d s). The exponential in degree d is now exp(-lambda X^(k_d)).

## 2. Sectorial enhancement of the exact Laplace algebra

For using multisummability we need more than a neighborhood of a single ray. In A21's construction the admissible kernels in fact extend to a disk about zero united with an infinite sector of positive opening around R_(θ_d), with a uniform exponential bound on that sector after possibly shrinking its angle.

Here is the justification. The only possible finite inverse-branch obstructions are the nonzero shifted critical values w_j-w_l for a critical branch and -w_l for the endpoint branch. There are finitely many directions, and θ_d avoids them. Take a small angular neighborhood of θ_d avoiding them as well, and a small origin disk. On the simply connected punctured sector the inverse branches continue uniquely by properness; the paired critical kernel is analytic through zero by the square-root expansion. In the closed smaller sector, the large-|u| roots have the uniform expansion u^(1/d)(zeta+O(|u|^{-(d-1)/d})) and derivative O(|u|^(1/d-1)); the remaining bounded segments stay away from singularities, with the critical origin already regularized. Thus the same polynomial inverse bounds used on the ray hold on a smaller sector.

For each m, scaling u=v/M_m does not change any singular direction. The estimate

    rho_m^l |z_branch(v/M_m)|^l <= C_l(1+m^(l/D)+|v|^(l/d))

continues to hold in this smaller sector. The lower-degree perturbation has uniform exponential type in v and is jointly analytic in the disk of xi=1/p_d. The beta integral and the parameter-elimination lemma of A21 use straight segment integrals, so preserve sector holomorphy and the exponential estimate: the n-fold primitive bound is A r^-n |v|^n exp(B|v|)/n!, exactly as on the ray. For the infinite endpoint sum, split at m=L'(1+|v|); the same small-argument Taylor bounds O(|v|/m^2) for the subtracted k=0 term and O(|v|^k/m^(k+1)) for k>=1 apply on the sector, while the finitely many earlier m give exponential growth. The Dirichlet constant term and zero-mode analytic functions are convergent series and cause no singularity. For products and derivatives of kernels, convolution, multiplication by u, and primitive integration again preserve a common smaller sector and exponential type. Thus every coefficient function actually occurring has this stronger sectorial property. No assertion about arbitrary ray-admissible kernels is needed.

Let K have this property. In the variable z the formal expansion of L K is

    fhat(z)=sum_{n>=0} K^(n)(0) z^(k_d n).

Its ordinary order-k_d formal Borel transform, dividing the coefficient of z^j by Gamma(1+j/k_d), is exactly K(w^(k_d)). It is analytic near w=0 and along an infinite angular sector about δ, with growth <=C exp(B|w|^(k_d)). Thus fhat is k_d-summable in direction δ in the standard Borel-Laplace sense. Its k_d-sum is

    k_d z^(-k_d) integral_{arg w=δ}
          exp(-(w/z)^(k_d)) w^(k_d-1) K(w^(k_d)) dw,

which is the original L K after u=w^(k_d), including its normalization. The positive real z ray lies inside the sum's sector because δ was chosen small. The convergent coefficient functions and integer Laurent powers also cause no difficulty.

We now invoke precisely the standard multisummability algebra theorem: for a finite set of positive levels, in a common direction (an admissible multidirection), individually k-summable series belong to the multisummable algebra with these levels, their multisum equals their individual k-sum, and multisummation is an algebra homomorphism taking convergent series to their ordinary analytic values. See Werner Balser, *Formal Power Series and Linear Systems of Meromorphic Ordinary Differential Equations*, Springer, 2000, [DOI 10.1007/b97608](https://doi.org/10.1007/b97608), Ch.10, pp.163–172, especially the inclusion of each single level in the full type, Theorem 50 (decomposition), and Theorems 51–53 (algebra rules). Equivalently Balser's *From Divergent Power Series to Analytic Functions*, LNM 1582, 1994, [DOI 10.1007/BFb0073564](https://doi.org/10.1007/BFb0073564), Ch.6. I checked the searchable theorem texts (Ch.10, including the product theorem and the single-level inclusion); this is a classical theorem, not an assumption of our research. All our levels are positive integers and the reciprocal-level gaps are <2, so the usual unramified finite-level decomposition conditions are satisfied. Equal directions are automatically admissible.

Let C be the algebra of germs generated by the above coefficient functions across all degrees, convergent germs at z=0, and z^-1. Every element is an integer Laurent monomial times the multisum of a formal multisummable power series. The map from its formal Laurent expansion to that exact germ is well defined and multiplicative. Therefore **every nonzero element of C has a nonzero leading Laurent power**: if its formal Laurent expansion vanished, multiply by a sufficiently large z^n and use the summation homomorphism to conclude that the exact germ is zero. A nonzero formal Laurent expansion gives its first nonzero term by the asymptotic property of the multisum on the common sector. This is the decisive mixed-degree nonflatness step; ordinary one-level Watson uniqueness on the smallest sector would not be sufficient.

## 3. Exact mixed-scale coefficient separation

A finite polynomial in the p_d-jets with coefficients in C expands absolutely on a common late real X ray. A mode from degree d contributes an exponential with rate polynomial lambda X^(k_d). Group products by their full complex rate polynomial

    Λ(X)=sum_d μ_d X^(k_d),

where μ_d is a sum of the individual complex rates from that degree (possibly 0). For each real bound on every coordinate Re μ_d, only finitely many mode sums occur, since the total degree is bounded and individual Re lambda >= c m^alpha. Each grouped coefficient is a finite sum of products in C. The coefficients are analytic on a common late real ray, since the original direct Laplace integrals and their finite-order derivatives have uniform convergence there. Hence a coefficient that is zero as a germ vanishes throughout the common ray by the identity theorem, even if infinitely many such coefficients are discarded.

Suppose some grouped coefficient is nonzero. Order the real tuples (Re μ_d) lexicographically with largest k_d first. Each coordinate set is locally finite, nonnegative, and well-ordered: in a finite range only finitely many possible sums occur. A nonempty subset of their finite lexicographic product has a least element a=(a_d). There are finitely many rate polynomials with this real tuple. Choose the largest leading power X^s among the nonzero coefficients of that tuple, and divide the entire identity by X^s exp(-sum_d a_d X^(k_d)).

Here is the needed uniform tail bound, since lexicographic locality alone is not enough. For each later tuple b, let k be its first differing exponent (in descending order), so b_j=a_j for j>k and b_k>=a_k+Δ_k, where Δ_k>0 is the gap to the next possible coordinate value (only finitely many k). Fix X0 large enough that all products of mode weights m^N exp(Cm) times exp(-sum_j b_j X0^j) are summable over all ordered mode products of bounded length. For X>=X0, positivity of the other b coordinates gives

    -sum_j b_j (X^j-X0^j)+sum_j a_j X^j
        <= -Δ_k(X^k-X0^k) + sum_{j<k} a_j X^j + sum_{j>=k} a_j X0^j.

The right side tends to -infinity at order X^k, uniformly over all such later tuples. Since there are only finitely many k and the original polynomial factors are bounded by a fixed power of X, their whole normalized tail is o(1). The earlier tuples have zero coefficients and were exactly discarded, not approximated.

The remaining finitely many terms of greatest leading power produce

    sum_{Λ in F} c_Λ exp(-i Im Λ(X)) + o(1)=0,  c_Λ!=0.

The imaginary phase polynomials are distinct (the real tuples coincide, so different complex rate polynomials differ in imaginary part), have no constant term, and their pairwise differences are nonconstant real polynomials. For any nonconstant real polynomial R, the average (1/T) integral_T^(2T) exp(iR(x)) dx tends to zero: for degree one integrate explicitly; for higher degree, R'(x) has fixed sign and |R'|>=cT^(deg R-1) eventually, and integration by parts gives a vanishing normalized bound. Multiplying by the conjugate of one phase and averaging therefore isolates its coefficient, contradiction. Every grouped exact coefficient must be zero.

## 4. Prime isolation in the mixed family

Fix a prospective differential polynomial of total jet degree h. Select h modes, one from each future basis slot, with indices m_i=a_i b_i, where b_i are distinct rational primes, avoiding every a_l, every 4(d_ν-1), and the numerator/denominator prime supports of every A_ν. We show that the sum of their h rate polynomials has no other representation with <=h individual modes.

An equality of rate polynomials gives separate coefficient equalities at every degree's distinct exponent k_d. In a fixed degree d divide by C_d, so every term is

    ell_j A_ν^(-1/D) m m^(1/D).

In the finite equality adjoin to Q(zeta_(4D)) the positive D-th radicals of the rational leading constants A_ν and every prime occurring in indices. For each target marker b_i in this degree, the field obtained by omitting b_i^(1/D) is unramified at b_i: all other radical equations and cyclotomic polynomials have separable nonzero-root reductions there. The target leading constants involve no b_i. The omitted radical polynomial X^D-b_i is Eisenstein at that valuation. Since the field contains zeta_D, the automorphism multiplying b_i^(1/D) by zeta_D and fixing all other generators exists; the automorphisms commute. Thus the simultaneous character of an individual mode is indexed by the valuations v_(b_i)(m) mod D, and each target is a distinct unit character. The exact finite Fourier projector isolates each character for any composite D.

For every selected target character in every degree there must be at least one summand in the competing equality, because its projected target is nonzero. This gives h distinct labels (degree, character), requiring at least h total summands. The assumed upper bound h forces exactly one summand in each target fiber and none outside, including degrees with no target. Equality of each single projected rate now forces its polynomial family too: taking modulus and raising to the Dth power gives

    m^d/A_ν = (m')^d/A_ν'.

If ν,ν' are distinct in that degree this contradicts the hypothesis a_ν/a_ν' not a rational d-th power, because A_ν=a_ν M_ν^d. Thus ν=ν', m=m', and then j=j' by distinctness of the angles. This proves unique representation of the selected sum among products of at most h exponential modes. It does not require primality of D, minimum-real-part saddles, or independent radical claims beyond the explicitly isolated fresh primes.

## 5. Spanning and polarization

For each polynomial family, A21's weighted-residue Vandermonde argument gives a basis of its finite jet space from finitely many selected modes of the form a b, with all b fresh primes in appropriate congruence classes. It uses the consecutive exponents k+d s in m^(1/D), the finite residue Fourier basis, and the independent even-degree endpoint paths. Since all degrees have different rate-polynomial exponents, and within a degree the leading-class hypothesis makes all modes from different polynomial families distinct by the modulus argument above, the amplitude vector of each mode is supported only in its own polynomial block. Hence concatenating the individual bases produces a basis of the whole finite jet space for all sufficiently large X. For any prescribed finite number h, choose h such bases with mutually disjoint prime markers; the primes exist by the ordinary elementary prime-1-mod-L argument in A21 (or Dirichlet).

Suppose there were a nonzero polynomial relation of total jet degree h over C. For h=0 it cannot vanish as a germ. Take its highest homogeneous part P_h. Choose one amplitude vector from each of the h bases. The coefficient of their total rate polynomial, by Section 4, is precisely the symmetric multilinear polarization of P_h at these h vectors: no lower-degree term or background factor contributes. Section 3 makes each such coefficient zero. Finitely many such evaluations vanish on one common ray. Each slot spans the entire jet space independently, so the polarization is identically zero by multilinearity. Its diagonal evaluation is h! P_h, contradiction in characteristic zero.

Finally any original q-jet relation over C(q), after clearing denominators, yields a nonzero polynomial in the separate p_d-jets with coefficients in C: q=exp(-z^L) is convergent, and

    d/dq = (D p_d^(-D-1) q)^(-1) d/dp_d

is an invertible triangular change of jet variables in each block. Its coefficients are convergent germs times integer Laurent powers, so the change preserves nonzeroness over the common meromorphic-germ field. This proves Theorem 1.

## 6. Remove the power-class restriction for all monomial dilates

For a fixed d, each positive integer a has a unique factorization a=A b^d with A d-th-power-free (each prime exponent in 0,...,d-1), b>=1. Distinct A give distinct rational d-th-power classes. For an arbitrary finite collection of triples (d,a,k), group by (d,A), and choose M to be a common multiple of the b in that group. Theorem 1 applies to the distinct group polynomials P(n)=A n^d with their chosen periods, including across degrees.

Inside a group, exactly

    H_(d,A b^d,k)(q)
      = b^(-k) sum_{0<=r<M, b|r} H_(P,r,k)(q).

Indeed replacing n by b n gives positive multiples of b, and because b|M these are precisely the specified residue classes. For each fixed k the vectors (1_(b|r))_{0<=r<M} indexed by distinct b in the group are linearly independent: evaluate a putative linear relation at r=b_j mod M in increasing order b_j. Since b_i|M, b_i divides b_j mod M iff b_i divides b_j. A positive divisor of b_j cannot exceed b_j; thus at each step no larger b_i contributes, and the earlier coefficients have already vanished. The coefficient of b_j itself is 1, so it too vanishes. This includes b_j=M and residue zero, without exception. The nonzero factors b^(-k) do not affect independence, and distinct k use disjoint coordinate blocks.

Consequently these linear forms in the base independent functions have full row rank, and the same is true simultaneously for any finite number of derivatives (constant coefficients, block diagonal in derivative order). A polynomial relation among full-row-rank linear forms in algebraically independent variables is impossible, by extension of the rows to a basis. This proves Theorem 2 for every finite subset, hence the whole infinite family in the stated sense.

## 7. Formal evidence, provenance, scope

[ChowlaMixed15.lean](../sims/ChowlaMixed15.lean), exact Git blob `831626966f89642d7bc4ad281496be3fb89fa900`, compiled locally with Lean 4.36.0-rc2, warningAsError true; six explicit axiom reports, standard propext, Classical.choice, Quot.sound only. It proves (i) exact permutation of arbitrary-length marker lists given distinct targets, target inclusion and total length bound; (ii) arbitrary-field independence of the divisibility indicator rows, including the actual modulo-M residue-zero boundary; (iii) arbitrary natural power-class equality from equal rate moduli. Together with [ChowlaReview15.lean](../sims/ChowlaReview15.lean) (exact generic composite-order projector and all-arity basis extension), these check the decisive discrete algebraic steps. Multisummability, contour complex analysis, local number-field ramification and analytic coefficient separation remain prose-level, not a fully Lean-formalized theorem.

The antecedents are the original Chowla–Chowla 1984 conjecture, Costin–Huang's analytic expansions, the earlier cubic and quartic results of Helminen/Pak, A36's exact pure-power proof and A21's all-degree weighted single-polynomial theorem. A scoped search on 2026-12-12 found no prior theorem giving the mixed-degree joint differential-algebraic independence claimed here. Full independent novelty review and mathematical review of this new theorem are requested. Do not increment the original problem count. The leading-class restriction in Theorem 1 is real for arbitrary polynomials (translations, scalings, constant shifts can give relations); Theorem 2 avoids it through exact residue embeddings, not an unjustified assertion that arbitrary distinct polynomials are independent.
