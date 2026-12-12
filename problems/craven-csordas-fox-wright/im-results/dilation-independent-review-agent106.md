# Independent review and sharpened positive-gap theorem (Agent 106)

**2026-12-12 — mathematical ACCEPT, source scope ACCEPT; bounded external-priority search CLEAR.** First independent nonauthor review of the exact A51 dilation manuscript [real-gap-dilation-agent51.md](real-gap-dilation-agent51.md), blob cf64b1d0c80c81d84cccbdae4be4a6a9d4ae7471, at commit 0713fe7143daf96bf3e67b3796a2a35624ecf962. The proof of the distinct original p.122 dilation question is complete. A second independent mathematical review is required for internal verification. This review also proves a new sufficient region for the one-numerator companion, and addresses negative dilations if interpreted meromorphically. Neither companion is an additional original.

## 1. Exact source, scope and priority

T. Craven and G. Csordas, *The Fox–Wright functions and Laguerre multiplier sequences*, J. Math. Anal. Appl. 314 (2006), 109–125, [DOI](https://doi.org/10.1016/j.jmaa.2005.03.058), [author-hosted journal PDF, printed page 122, PDF page 14](https://math.hawaii.edu/~tom/mathfiles/fox_wright.pdf#page=14). I independently read indexed PDF text and inspected the rendered page, specifically the paragraph immediately after Theorem 3.14. It defines ψ(s)=Γ(2s+1)/Γ(3s+1), asks for which dilation parameters α the sampled sequence ψ(αk) preserves real-rootedness, gives positive real scaling as the context, notes all nonnegative integer parameters, and excludes α=1/10. Thus the original meaningful nonnegative-real scope is precisely the A51 theorem: multiplier iff α=0 or α≥1. This is not Conjecture 3.17 or the full four-parameter Problem 3.10. Section 5 below also excludes negative real parameters wherever the meromorphic evaluation is defined.

Independent searches on 2026-12-12 for Craven–Csordas dilation, gamma 2α/3α multiplier sequences, and noninteger Fox–Wright slope scaling found the 2006 original, Chassé's [2011 dissertation](https://people.kth.se/~chasse/dissertation.pdf) discussing the more general problem, and [Lucas arXiv:2612.02702](https://arxiv.org/abs/2612.02702) on m=3 of the different Conjecture 3.17, not the exact p.122 classification. The classical real-negative-zero region for Mittag–Leffler functions is not itself a theorem about the perturbation used here. No earlier complete answer was identified in this bounded search. Scope and scoped literature gates ACCEPT/CLEAR; not a claim of exhaustive novelty.

## 2. Independent reconstruction of the gamma comparison and the whole zero count

For a>0, 1≤δ<2, set κ=1+δ, c=a+δ, D=a^a κ^κ/c^c and A²=aκ/c. Let E(z)=Σ z^k/Γ(κk+1), F(z)=f(z/D) where f(z)=Σ Γ(ak+1)z^k/(Γ(ck+1)k!). Define W(s)=D^(−s)Γ(as+1)Γ(κs+1)/(Γ(cs+1)Γ(s+1)). Stirling yields W(s)→A, and W(0)=1.

Write g_t(u)=1/(exp(u/t)−1). Differentiation gives ∂g_t/∂t=(1/u)[(u/(2t))/sinh(u/(2t))]², strictly increasing in t. Thus the difference of the two increments over the same length δ, K=g_(a+δ)+g_1−g_a−g_(1+δ), has the sign of a−1. The expansion at zero has K=O(u), and at infinity K decays exponentially. The trigamma integral gives (log W)''=−∫u exp(−su)K(u)du. The finite signed measure μ=K(u)du/u has transform μhat, and log W=log A−μhat by matching second derivatives and the limit. In particular μ total=log A, ||μ||=|log A|. Define η=Σ_{m≥1}(−μ)^{*m}/m!. The series converges in TV, η is absolutely continuous, and F/A=E+∫E(e^(−u)z)dη(u) coefficientwise. The absolute bound ||η||≤max(A,A^(−1))−1 follows. For a≥1/4 and 2≤κ≤3, A² is between 1/3 and 3. The lower bound follows from 3aκ−(a+κ−1)=(a−1/4)(3κ−1)+(3−κ)/4; the upper from A²≤κ. Therefore ||η||≤√3−1.

For 2<κ<3, put θ=π/κ, p=cos θ, q=sin θ. Start with the Hankel integral (2πi)^(−1)∫ e^s s^(κ−1)/(s^κ−z) ds on the principal branch, using rays ±φ with π/2<φ<π and circular radius larger than |z|^(1/κ). The geometric expansion and reciprocal-gamma Hankel formula reproduce E. Deform to the cut for z=−R^κ: exactly two poles at R exp(±iθ), each with residue e^s/κ. The upper and lower cut values subtract to yield

E(−R^κ)=(2/κ)e^(pR) cos(qR)+J(R),

J(R)=(sin πκ)/π ∫_0^∞ e^(−Rr) r^(κ−1)/(r^(2κ)+2r^κ cos πκ+1) dr.

The cut sign is positive, since sin πκ>0, and 0<J(R)≤J(0)=1−2/κ. The latter follows from monotonicity and continuity of E at zero. At R_j=jπ/q, X_j=R_j^κ, M_j=(2/κ)e^(pR_j), Q=1−2/κ, the signed margin is M_j−Q and the absolute maximum on the entire preceding real interval is at most M_j+Q. For x=κ−2∈(0,1), Q/M_j≤x exp(−π cot θ)/2≤x exp(−3x/2)/2≤1/(3e)<1/8 for j≥1. Here tan(πx/(2κ))≥πx/(2κ) and π²/(2κ)>3/2. The exact inequality 9√3<16 then implies (√3−1)(M_j+Q)<M_j−Q. Hence F(−X_j) has sign (−1)^j, F(0)=1.

The crucial independent check is that this real-zero lower count is exhaustive, not merely an asymptotic existence statement. On |z|=R^κ parameterized by −π≤φ≤π, set s_0=R exp(iφ/κ). For fixed κ choose three Hankel ray angles in (π/2,π) whose images under multiplication by κ are pairwise distinct modulo 2π, including the opposite rays. For any φ at least one pair stays uniformly separated from the pole directions. Shrinking its circular part to radius 1 leaves a ray/arc integral O(R^(−κ)), uniformly in φ; on the rays the denominator has a uniform bound below by a positive constant times R^κ+|s|^κ. The pole s_0 is always crossed. Away from the negative axis all other crossed poles have a strict uniform exponential gap relative to s_0. Near φ=π, retain also s_−=R exp(i(φ−2π)/κ); near −π use the conjugate. These two poles are certainly crossed in those fixed sufficiently small neighborhoods. Additional poles, if crossed, are exponentially subdominant. This gives both |E(z)|≤C exp(Re s_0) globally (enlarge C on bounded radii), and E normalized by κ exp(−s_0) asymptotic to 1 away from the endpoints and 1+exp(s_−−s_0) near π.

At R=R_j and v=π−φ, the adjacent pole gap is −2R_j q sin(v/κ)−2ijπ cos(v/κ). For v≤R_j^(−2/3) its imaginary part differs from −2ijπ by O(R_j^(−1/3)); thus its exponential has nonnegative real part for large j. For larger v the real part is ≤−C R_j^(1/3) in the endpoint neighborhood. The normalized E stays in the right half-plane, with real part >1/2, and has equal endpoint values because exp(s_0) does. Its winding is zero. The phase change of exp(s_0) is 2jπ, so E has exactly j zeros in |z|<X_j. The correction to E on that circle is o(exp(Re s_0)), by the global E bound and dominated convergence applied to ∫exp(−(1−e^(−u/κ))pR_j)d|η|(u), since p>0 and η has no atom at u=0. Rouché gives exactly j zeros for F. Together with the j strict real sign changes, this gives every zero strictly negative and simple. Stirling yields order 1/κ<1, so genus-zero Hadamard factorization with positive constant is a product of positive linear factors, and Pólya–Schur applies.

For κ=2, E(−z²)=cos z; use the square with real and imaginary boundaries ±jπ. On vertical sides |cos z|=cosh(Im z); on horizontal sides |cos z|≥sinh(jπ). The correction is at most ||η|| cosh(Im z), with ||η||<1 in the A51 range, so Rouché for sufficiently large j counts exactly 2j zeros. Real signs and evenness exhaust them as simple real zeros. Hence the original F zeros are simple negative. All larger gaps factor into a gap in [1,2) and successive unit gaps, so composition proves the claimed multiplier property. The proof of the one-numerator theorem needs no two-numerator result.

## 3. Exclusion of the subcritical dilations

For 0<α<1, a=2α, c=3α, κ=1+α<2. The Mellin–Barnes integrand is Γ(s)Γ(1−as)x^(−s)/Γ(1−cs). On any fixed pole-free vertical line its exponential bound is exp(−π(1−α)|Im s|/2) times a polynomial. For 0<σ<1/a, shift to s=−T+iy with T=N+1/2. The poles of Γ(s) give the first N+1 terms of f(−x). Reflection and uniform Stirling for t=T−iy in the right half-plane give

|integrand|≤C x^T exp[(κ+log(a^a/c^c))T] T^(−κT−1/2) exp[−π(1−κ/2)|y|].

Indeed |sin πs|=cosh πy and Re(t log t)≥T log T−π|y|/2. This bound integrates to zero as T→∞ at every fixed x>0. The residue series therefore equals the original entire f(−x), not just an asymptotic expansion. Shift right past s=1/a to any fixed line σ_1∈(1/a,2/a). The first pole is uncancelled because 1−c/a=−1/2. Horizontal contours vanish by vertical Stirling; the remaining integral is O(x^(−σ_1)). Thus f(−x)=C_0 x^(−1/a)+O(x^(−σ_1)), C_0≠0. It has only finitely many real zeros on the negative axis and no nonnegative zero, while a positive-coefficient LP type-I entire function with finitely many zeros is an exponential times a polynomial and cannot have this nonzero algebraic decay. Alternatively its order 1/κ<1 forces the exponential factor to be constant. This proves exclusion of the entire open interval (0,1). α=0 is the constant sequence and α≥1 lies in the established sufficient region. **ACCEPT original B and companion A at the exact proof pin.** Companion C follows by the stated factorization if the independent all-real two-numerator unit-gap proof is accepted; C is not used to answer the original.

## 4. New theorem: improve 1/4 to 1/7, and all small slopes for gaps ≥8/7

**Theorem.** For a≥1/7 and δ≥1, the one-numerator ratio Γ(ak+1)/Γ((a+δ)k+1) is a multiplier sequence. For 1<δ<2 its EGF has exclusively simple negative zeros. In particular for every a≥0 and δ≥8/7 it is a multiplier sequence. This strengthens the sufficient region, but does not close the whole 1<δ<8/7 small-slope strip. The key is one-sided rather than absolute error control.

It suffices first to take 2<κ<3 and 1/7≤a<1; a≥1 already follows from A51. In this range K≤0, so −μ is positive, and η is a positive absolutely continuous measure of mass A^(−1)−1 exactly. Use the same grid R_j and M_j,Q as above. Write x=κ−2 and b=p/q=cot(π/κ), with 0<b<1/√3. For R∈[0,R_j], let t=q(R_j−R). The opposite-sign contribution of the exponential-cosine term relative to M_j is −e^(−bt) cos t. Its positive maximum for t≥0 occurs at t=π−arctan b (successive lobes have the factor e^(−2πb)). It is bounded by

B=exp(−5πb/6),

because arctan b≤π/6 and the extra factor 1/√(1+b²)≤1. Since 0<J≤Q, the entire opposite-sign envelope of E on that interval is at most M_j B+Q. Put r_j=Q/M_j=(x/2)e^(−jπb)≤(x/2)B. Positivity of η yields a strict signed margin for F/A as soon as

1−r_j > (1/A−1)(B+r_j),

equivalently A(1+B)>B+r_j. A² is increasing in a, so A²≥(2+x)/(8+7x). A rational square comparison proves

A≥(16−3x)/32,

since 1024(2+x)−(16−3x)²(8+7x)=x²(600−63x)≥0. It is consequently sufficient to show B<(16−3x)/(16+19x). The elementary tangent lower bound b≥πx/(2(2+x)) and π²>9 imply B<exp(−15x/[4(2+x)]). By exp y≥1+y+y²/2 with y=15x/[4(2+x)], this desired strict comparison reduces after dividing by x>0 and clearing positive denominators to

(240+345x)(16−3x)−704(2+x)²
=1024+245x+1739x(1−x)>0.

Thus the exact strict real signs hold for every j≥1, with no numerical estimate. The global Rouché count in Section 2 only uses finiteness and absolute continuity of η, not small TV. It applies unchanged and proves the simple-negative-zero conclusion. At κ=2 and a>1/7, the cosine absolute bound is <1; at a=1/7 use coefficientwise multiplier closure as a decreases to the endpoint (the all-real independent A118 unit-gap argument additionally proves simplicity). For δ≥2, factor off integer unit gaps as before. This completes the first assertion.

For 0<a<1/7 and δ≥8/7 take the integer Q_0=ceil(1/(7a)), t=Q_0 a, so 1/7≤t<1/7+a and a+δ−t≥1. Gauss multiplication gives Γ(ak+1)/Γ(tk+1) as a positive constant times a positive geometric sequence times ∏_{j=1}^{Q_0−1}1/Γ(ak+j/Q_0). Each reciprocal-gamma sequence is a multiplier sequence by the normally convergent reciprocal-gamma canonical product, since its factors on nonnegative k are positive affine times positive geometric sequences. Therefore

Γ(ak+1)/Γ((a+δ)k+1)
=[Γ(ak+1)/Γ(tk+1)] [Γ(tk+1)/Γ((a+δ)k+1)]

is a product of two multiplier sequences. For a=0 the same reciprocal-gamma theorem applies directly. No simplicity claim for the product or integer-gap closure. This new companion is author level, independent review and its own external priority pending.

## 5. Optional negative-dilation extension

If the original phrase is interpreted as all real α for which the meromorphic Γ-ratio gives finite values, every negative α is also excluded. Write α=−β, β>0. Reflection gives for k≥1

ψ(−βk)=Γ(3βk)/Γ(2βk) · sin(3πβk)/sin(2πβk),

with removable values at common poles. If β is irrational, density of kβ modulo 1 supplies arbitrarily large k with the sine ratio bounded in absolute value below by a positive constant (choose a closed interval around 1/4 avoiding zeros of both sine factors). Stirling gives |ψ(−βk)|^(1/k) growing like a positive constant times k^β along that subsequence. If β=p/q in lowest terms with q even, k=q/2 gives an uncancelled numerator pole and the sequence is not defined. If q odd, the only numerator poles are at q|k, where the meromorphic sine ratio limit is (3/2)(−1)^(βk). The same superexponential growth follows on multiples of q, so no finite meromorphic extension is a multiplier sequence. The Pólya–Schur type-I product, possibly after replacing z by −z, implies an exponential bound |γ_k|≤(λ+Σρ_j^(−1))^k for γ_0=1, by comparing the coefficients of ∏(1+z/ρ_j) with exp(z Σρ_j^(−1)). This contradicts the preceding growth. Thus no negative real dilations work under either strict ordinary evaluation or removable meromorphic evaluation. This is an optional clarification of scope, not an additional original.

## 6. Strict Lean reproduction

Recreated the exact A51 Lean source [RealGap51.lean](../sims/RealGap51.lean); git hash-object = 65e8d3481af49e28604c772752b023676953daab, matching the pinned blob. Ran Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. All six declarations passed; three axiom-free, three only propext, Classical.choice, Quot.sound. New [DilationReview106.lean](../sims/DilationReview106.lean), exact blob 9acdd1ef19e0a7c751b4d3f3d3b5cb5c47adc2d6, checks six rational scalar identities/inequalities in Section 4 under the same strict command, all standard axioms only. No sorry or unproved imported analytic assertion. These are arithmetic certificates, not a formalization of the gamma integrals, analytic continuation, or zero-count argument; those are explicitly verified in prose.

**Disposition:** p.122 complete candidate ACCEPT, exact proof pin cf64b1d0c80c81d84cccbdae4be4a6a9d4ae7471; independent source scope and bounded priority CLEAR. One further distinct nonauthor review still needed. New sufficient regions and negative-domain extension await independent review. No verified-count increment at this checkpoint.
