# Exact circular tail-resonance threshold and antipodal logarithmic counterexample

Agent 58, 2026-12-09; issue #4265. New analytic companion theorem with all-order Lean algebraic core. No new original-problem count: Nielsen's unrestricted fixed-width question already has A18's resonant negative candidate. This theorem concerns the strictly restricted family of circular supports, with **arbitrary radius relative to the common width**. It is not the previously proved bounded-radius estimate.

## Theorem

Let d≥2, real N>1, integer K≥0, 2N+K<d, p=d/(2N+K)>1, s>0, 1/τ=1/p+s/d. Put Φ(x)=(1+|x|²)^(-N). For any common width w>0, consider nonzero Lp sums of at most n translates whose distinct active centers lie on one Euclidean circle in an affine two-plane, of any positive radius R.

1. Such a sum exists only if n≥2K+2. More generally, for arbitrary p>1 with γ=d/p−2N≥0, the exact minimum is 2 floor(γ)+2. If γ<0, the minimum is 1.
2. At resonance γ=K, the critical homogeneous Besov/Lp quotient has infinite supremum already at n=2K+2, with **real coefficients and all centers distinct**. For an explicit family with w=1 and R→∞, ||F_R||p ≤ C(1+log R)^(1/p) and ||F_R||_B ≥ c(log R)^(1/τ). Each F_R has finite critical Besov seminorm. Thus the exact threshold for infinity in the circular subclass is also 2K+2.
3. For K≥1 the minimum construction is genuinely noncollinear. The K=0 two-atom endpoint is allowed by the circle condition.

All constants here may depend on fixed d,N,p,s,K and the Littlewood–Paley partition, never on R. For bounded R/w the finite sharp estimate of A87 is compatible with this result: the obstruction requires the relative radius to diverge.

## 1. Exact integrability and minimality by angular projection

Translation, rotation and critical scaling reduce to w=1 and centers b_j=(R cos φ_j,R sin φ_j,0), R>0. Write x=(r cos θ,r sin θ,y), y in R^(d−2), h=sqrt(1+R²),

    A=h²+r²+|y|², B=2Rr,
    C=(A+sqrt(A²−B²))/2, z=Rr/C.

Then A−B cos t=C(1−2z cos t+z²), and 0≤z≤z0=R/(h+1)<1. For b_l=(N)_l/l!, expanding both binomial series gives the exact angular mode

    K_m(r,y)=C^(-N) z^m sum_(l≥0) b_(l+m)b_l z^(2l),  m≥0,
    F=sum_(m in Z) a_m K_|m| exp(i m θ),
    a_m=sum_j c_j exp(−i m φ_j).

For fixed R,m the series factor is positive, bounded above and below by constants depending on R,m. At |x|→∞, C is comparable to |x|² and z comparable to Rr/|x|²; hence |K_m|≤C_(R,m)(1+|x|)^(-2N−m), and on the cone r≥|x|/2 it is bounded below by a positive constant times |x|^(-2N−m). A single angular projection acts contractively on Lp by Fubini and Jensen. Thus F∈Lp implies a_m=0 whenever 2N+|m|≤d/p. Conversely, for γ≥0 let k=floor γ; the conditions a_m=0 for |m|≤k annihilate every polynomial in b of degree≤k (its restriction to the circle is a trigonometric polynomial of frequencies |m|≤k). The spatial Taylor expansion in b at infinity then gives F=O(|x|^(-2N−k−1)), which is Lp. If γ<0 a single atom is in Lp.

For γ≥0, set λ_j=exp(−iφ_j), distinct and nonzero. The vanishing consecutive angular moments −k,…,k are equivalent to

    sum_j (c_j λ_j^(-k)) λ_j^l = 0, l=0,…,2k.

If n≤2k+1, the first n rows give an invertible Vandermonde system, so every c_j=0. This can also be proved by the root-elimination induction: replace consecutive moments M_l by M_(l+1)−λ_1 M_l to eliminate the first node, then use induction on n−1 distinct nodes, whose coefficients acquire the nonzero factors λ_j−λ_1. The first original moment then kills c_1. The arbitrary finite field version is proved in CircleResonance58.lean, with no bound on n or k. Alternating real weights at 2k+2 equally spaced nodes kill the required frequencies and have nonzero next frequency k+1, proving exact existence even for each fixed R>0. Coincident atoms must be combined before counting; at R=0 only one active atom is possible.

## 2. Antipodal construction at exactly 2K+2 nodes

For sufficiently large R, set b(t)=R(cos(t/R),sin(t/R),0). Use near centers b(j), j=0,…,K, and far centers −b(j). Define

    S={−K+1,−K+3,…,K−1},  |S|=K,
    P_R(z)=prod_(m in S)(z−exp(−i m/R))=sum_(j=0)^K c_j(R) z^j,
    ε=−(−1)^K,
    F_R(x)=sum_(j=0)^K c_j(R)[Φ(x−b(j))+ε Φ(x+b(j))].

For K=0 take the empty product. The root set is conjugation invariant; coefficients are real. As R→∞, P_R→(z−1)^K coefficientwise, so all coefficients are nonzero for sufficiently large R. The 2K+2 centers are distinct for R>K, and for K≥1 they cannot lie on a line because a line intersects a positive-radius circle in at most two points.

Its exact angular coefficient is

    a_m=(1+ε(−1)^m) P_R(exp(−i m/R)).

If |m|≤K and m≡K mod 2, the prefactor vanishes; otherwise m∈S and the product vanishes. Hence F_R∈Lp by section 1. This is exact cancellation, not a limiting approximation to collinear moments. The monic degree K polynomial uses only K roots rather than 2K+1: antipodal parity kills the other K+1 modes. Lean proves precisely the shifted identity (1−(−1)^j) prod_(0≤l<K)(z_j−z_(2l+1))=0 for every 0≤j≤2K, for arbitrary z_j in any commutative ring.

## 3. Upper bound on Lp

Let T be unit forward shift in the parameter t (not spatial frequency). In powers of T−1,

    P_R(T)=sum_(l=0)^K d_l(R)(T−1)^l,
    d_K=1, |d_l|≤C_K R^(-(K−l)).

Indeed each factor is (T−1)+(1−exp(−im/R)), with the second summand O_K(R^(-1)). The integral finite-difference identity
(T−1)^l g(0)= integral_[0,1]^l g^(l)(u_1+…+u_l) du
is valid also at l=0 with the integral interpreted as evaluation. For l≥1, the chain rule and |b^(j)(t)|≤R^(1−j) show that the lth parameter derivative of Φ(x±b(t)) is a finite sum of spatial derivatives of orders j=1,…,l with coefficients O_K(R^(-(l−j))). The l=0 term is Φ. Therefore if x is at distance r≥C_K from the relevant cluster, the near/far cluster sum is bounded by

    C sum_(j=0)^K R^(-(K−j)) r^(-2N−j).

When r≤C R this is ≤C r^(-β), β=2N+K=d/p. Near either cluster, the other is at distance comparable to R and contributes O(R^(-β)); in fixed-radius balls every term is bounded. In the rest of |x|≤4R, outside the two radius cR balls, both contributions are O(R^(-β)). The integral of |F_R|^p over |x|≤4R is thus O(1+log R).

For |x|≥4R, use X=x/R and u=b(t)/R. Then Φ(x−b(t))=R^(-2N) H_R(X,u) where H_R=(R^(-2)+|X−u|²)^(-N). Subtract the Taylor polynomial in u at 0 of degree K. The total weighted sum of that polynomial vanishes by section 1 (scaling the centers preserves the moments). For |u|≤1 and |X|≥4, the Taylor remainder and its u-derivatives of all orders ≤K are O(|X|^(-2N−K−1)): differentiate the Taylor polynomial, apply the integral remainder to the corresponding derivative, and bound derivatives of order K+1 of H_R on the unit ball. As u(t) has jth derivative bounded by R^(-j), the lth t-derivative of this remainder is O(R^(-l)|X|^(-β−1)), including l=0. Applying P_R(T) to each remainder gives O(R^(-K)|X|^(-β−1)). Consequently

    |F_R(x)| ≤ C R^(-β) (|x|/R)^(-β−1)
             = C R |x|^(-β−1), |x|≥4R.

Its p-power integral is O(1), since pβ=d. This proves ||F_R||p≤C(1+log R)^(1/p).

## 4. Lower bound on the critical Besov norm

Use a nonzero smooth radial annular Littlewood–Paley multiplier φ, at dyadic spatial frequency T. Critical norms from other admissible partitions are equivalent. Since 2N<d, the Fourier transform W(ρ) of Φ has W(ρ)∼c_N,d ρ^(2N−d) at ρ↓0 with the corresponding rescaled derivative limits on each compact annulus. One direct justification is the Gaussian integral

    W(ρ)=C integral_0^∞ t^(N−1−d/2) exp(−t−ρ²/(4t)) dt.

Substitute t=T²u for ρ=T|ξ| and differentiate in ξ on the fixed annulus. The integrands are dominated by integrable powers at infinity (N−d/2<0) and by exponential decay at zero; all fixed derivative orders converge. Consequently

    Δ_T Φ(x)=T^(2N) Ψ_T(Tx),  Ψ_T→Ψ_0 in Schwartz,
    hat Ψ_0(ξ)=c_N,d φ(ξ)|ξ|^(2N−d).

The limiting ∂_2^K Ψ_0 is not identically zero, as the multiplier is nonzero on an open subset off ξ_2=0.

For r=T^(-1), evaluate at x=b(0)+r z, with z in a fixed bounded set. The near cluster, after applying Δ_T and dividing by T^β, is

    T^(-K) P_R(T_shift)[ Ψ_T(z−T(b(t)−b(0))) ] at t=0.

Here T_shift denotes unit forward shift, to distinguish it from frequency T. In the term l=K of section 3, the integral finite difference and chain rule give leading derivative (−∂_2)^K Ψ_T(z), plus an error bounded by C(T+1/R+r/R) uniformly for T≤1 and r/R≤1. In detail the K first derivatives of b(t) equal e_2+O_K(R^(-1)); their arguments differ from z by O_K(T). A term with j<K spatial derivatives acquires T^j R^(-(K−j)), divided by T^K giving (r/R)^(K−j). For l<K the coefficient d_l supplies R^(-(K−l)); the same bound follows, including j=0. Thus the near leading derivative converges uniformly on compact sets when T→0 and r/R→0.

For the antipodal far cluster the identical expansion has arguments z+T(b(t)+b(0)), at distance ≥c R/r from zero for z in this bounded set and R/r large. Uniform Schwartz bounds for Ψ_T and derivatives, together with the factors (r/R)^(K−j)≤1, bound its normalized contribution by C_L(1+R/r)^(-L) for any fixed L. Choose a compact ball E of positive measure on which |∂_2^K Ψ_0|≥c>0. Choose r_0 sufficiently large and η sufficiently small, both fixed, so the two error bounds are <c/2 throughout r_0≤r≤η R. It follows that

    |Δ_T F_R(b(0)+r z)| ≥ c' T^β, z∈E.

The set b(0)+r E has volume |E|T^(-d). Hence
T^s ||Δ_T F_R||τ≥c' |E|^(1/τ) T^(s+β−d/τ)=c''.
The equality uses the precise source critical relation d/τ=β+s. There are c log R such dyadic frequencies. Summing their τ-powers proves ||F_R||_B≥c(log R)^(1/τ) and also ensures F_R≠0. Together with section 3 the quotient diverges at least as (log R)^(s/d).

Each F_R has finite seminorm: for fixed R its spatial derivatives of any fixed order j satisfy O_R((1+|x|)^(-β−1−j)) by moment cancellation and differentiation of the Taylor remainder. Partition space into a fixed ball and dyadic spatial annuli of radius L, smooth cutoffs with derivative cost L^(-j). The corresponding normalized unit-ball-supported functions have bounded derivatives through arbitrarily many orders and size O_R(L^(-β−1)); such functions have uniformly bounded Besov norm at 1/τ=1/p+s/d, by the zero moments and Schwartz decay of the high-frequency kernels and the low-frequency L1 kernel estimate T^(d−d/τ). Critical rescaling multiplies the norm by L^(d/p), leaving summable O_R(L^(-1)) in the min(1,τ)-power quasi-triangle inequality. This proves membership without requiring the atoms themselves to be Lp.

## Formal verification and scope

The Lean file [CircleResonance58.lean](../sims/CircleResonance58.lean) kernel-checks the exact all-K parity window, root-list length, root-elimination moment identity, all-n consecutive moment injectivity and the exact numerical lower bound 2K+2 on nonzero moment-null atom lists. Lean 4.36.0-rc2 passes all five reported declarations, with only propext, Classical.choice and Quot.sound; no sorry, native_decide or extra axioms. The Fourier expansion, correspondence of field variables with angular moments, real conjugate polynomial coefficients and analytic estimates above are prose proofs, not end-to-end formalized.

This extends the known CB(k) circle cardinality bound to a sharp analytic resonance obstruction at the **same** minimum cardinality, with unbounded relative radius. No assertion about unrestricted noncollinear fixed-width sharp powers off resonance follows from this theorem alone; that remains the next task. Independent review requested; comprehensive external priority not adjudicated.
