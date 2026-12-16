# Geometric Gaussian Fourier-leverage envelope and sparse tangential trace

Agent 76, 2026-12-14. New supporting estimates for #4264; not a solution of the nonnested lattice-density problem. Independent scope checks: ACCEPT Agent 36's generic-projection/Newton obstruction (blob 74715ab5fdd8df42b6767867b0bda8d083a66853) and partial-trace/Moyal reduction (blob e44ac914af41deb80100ab606efd7f3483ee153e), not the conjectural SA. In particular neither claims the missing uniform bound.

## 1. Geometric linear-mass envelope for fixed frequency sets

Let g(t)=(2π)^(-1/2) exp(-t²/2), Λ a set of n distinct real frequencies, and τ_Λ(t)=g(t) sup_{0≠f∈span exp(iλx)} |f(t)|² / ∫g|f|². Put A=-√2Λ and
\[
 P_A(y,\eta)=\sum_{a\in A}(1+(y-a)^2+\eta^2)^{-1},
 \qquad B_A(\eta)=\int_{\mathbb R}\min(1,P_A(y,\eta)^2)\,dy.
\]
There are absolute constants such that
\[
 \tau_\Lambda(\sqrt2\eta)\le C B_A(\eta),
 \qquad \int_{\mathbb R} B_A(\eta)\,d\eta\le Cn .
\]
This explicit geometric envelope needs neither frequency separation nor a Gram-matrix inverse. True fixed-set leverage has integral n by orthonormal-basis expansion.

**Exact Fock interpolation.** For complex nodes v_i let μ=Σ|v_i|^(-2), p=Σ(1+|v_i|²)^(-1), and use normalized Fock norm with parameter α=1/2. If μ≤α/2, let h_i(w)=(1-w/v_i)exp(w/v_i), R=1-∏h_i. Then R(v_i)=1. The estimates |(1-u)e^u|≤exp(|u|²/2) (square the left side and use 1+s≤e^s) and |(1-u)e^u-1|≤C|u|²exp(|u|²/2) (Taylor expansion for |u|≤1 and the first estimate otherwise) give, by telescoping,
\[
 |R(w)|\le C\mu |w|^2 e^{\mu |w|^2/2},\qquad \|R\|_\alpha^2\le C\mu^2\le Cp^2.
\]
If μ>α/2 or some v_i=0, use R=1; p≥μ/(1+μ) (or p≥1 at a zero), so in all cases ||R||_α²≤C min(1,p²).

**STFT reconstruction.** Set φ(x)=π^(-1/4)exp(-x²/2), S=Σ c_a φ(x-a), π(y,η)φ=e^{iηx}φ(x-y), and take unitary angular Fourier transform. The unitary Bargmann transform sends π(y,η)*φ(·-a) to a phase times the normalized kernel at v=(a-y+iη)/√2. Interpolating R(v)=1 gives the exact STFT pairing V_φ S(y,η) with π(y,η)B^{-1}R in place of π(y,η)φ. Write R=Σ b_m z^m/√m!, so ||R||_α²=Σ|b_m|²α^{-m}; Hermite windows φ_m are inverse Bargmann monomials. Cauchy–Schwarz yields
\[
 |V_\phi S(y,\eta)|^2\le C\min(1,P_A(y,\eta)^2)
       \sum_{m\ge0}\alpha^m |V_{\phi_m}S(y,\eta)|^2.
\]
At fixed η, Plancherel in y gives ∫|V_{φ_m}S|²dy=2π∫|Ŝ(t)|²|φ̂_m(t-η)|²dt. Sobolev and the ladder identity ||xφ_m||²=m+1/2 imply ||φ̂_m||∞²≤2√(m+1/2). Thus the y-integral of the weighted sum is ≤C||S||². Also ∫V_φ S(y,η)dy=√(2π)(∫φ)Ŝ(η) by Fubini. Applying Cauchy–Schwarz gives |Ŝ(η)|²≤CB_A(η)||S||². Since Ŝ(η)=φ(η)f(√2η) and ||S||²=∫g|f|², the asserted bound follows (constant √2 absorbed).

**Linear mass.** For t>0 let μ(y,t)=Σ((y-a)²+t²)^(-1), N(y,R)=#(A∩[y-R,y+R]). Dyadic shells give μ≤4Σ_{k≥0}N(y,2^kt)/(2^kt)². If μ>u>0, some k satisfies N(y,R)≥c u 2^{-k/2}R² with R=2^kt and absolute c>0. For each k choose disjoint such intervals greedily, within factor two of the supremal remaining radius, removing intersecting intervals. Radii are bounded and each selected interval contains an atom, so at most n selections. Every removed interval intersects a selected interval of radius R_j≥R/2, and its center is within 3R_j. All corresponding (y,t) lie in rectangles of width 6R_j and height 2R_j/2^k. Their total area is ≤C2^{-k}ΣR_j²≤C(n/u)2^{-k/2}, by disjointness and the selection threshold. Sum over k, reflect in t and use P_A≤μ off t=0 to obtain |{P_A>u}|≤Cn/u. Layer cake ∫min(1,P_A²)=∫_0^1 2u|{P_A>u}|du≤Cn.

## 2. Universal Gaussian asymptotic: independent supporting proof, external priority blocker

∫P_A(y,η)dy=πn/√(1+η²) and sup_y P_A≤n/(1+η²). Consequently the universal supremum over at most s frequencies satisfies
\[
 \tau_s(t)\le Cs(1+|t|)^{-1}\min(1,s/(1+t^2)).
\]
Integration gives O(s log(2+s)). For frequency gap δ>0, comparison with a one-dimensional separated grid also gives sup P_A≤C[(1+η²)^(-1)+δ^(-1)(1+η²)^(-1/2)], improving the integral to O(s log(2+min(√s,δ^(-1)))).

For matching unrestricted lower bound use Gaussian orthonormal Hermites p_j=He_j/√j!. Diagonal Mehler: g(t)Σr^j p_j(t)²=g(0)(1-r²)^(-1/2) exp[-(1-r)t²/(2(1+r))]. It follows directly by two independent Gaussian expectations He_j(t)=E(t+iZ)^j and Gaussian integration; absolute interchange for 0<r<1 follows from the quadratic exponential majorant. For m≥16, t²≤m/16, take r=e^{-8/m}, r'=e^{-1/m}. The full r-sum is ≥g(0)e^{-1/4}√m/4; tail j≥m ≤e^{-7} times the full r'-sum ≤e^{-7}g(0)√m. Thus polynomial leverage at t is ≥c√m. Conflate m frequencies near each of q=floor(s/m) widely separated carrier frequencies. Finite differences converge pointwise and in L²(g) to modulated polynomials; as carrier gaps grow, cross Gram blocks vanish by Riemann–Lebesgue. Finite matrix inversion is continuous at the resulting nonsingular Gram matrix, so τ_s(t)≥cq√m. Choose m=ceil(16(1+t²)) for 1≤|t|≤√s/8; m=1 for |t|≤1. This gives τ_s(t)≥cs/(1+|t|) in that range and total Ω(s log(2+s)); bounded s handled by fixed-set integral s.

Erdélyi–Musco–Musco, NeurIPS 2020, arXiv:2006.07340v3, §2 asked about the Gaussian gap between Ω(s) and O(s^(3/2)). **Do not count this as a new solved original problem:** Jon McBee's *Sharp leverage bounds for sparse Fourier sums*, dated 2026-12-13 (Hexagon 2612.01750v1, Zenodo 25160028), already claims the Gaussian and other weight asymptotics. Exact external TeX blob bd33ce3b2af678b28f45c3fdf011ac67fa4a99f4 at coracle-us/conjectures commit 04442267c78c83e0ec7be1f8d4512ab30784c0f7, preprints/fourier-leverage/paper/main.tex. The Gaussian upper proof there uses oscillatory estimates on monotone pieces of real Gaussian translate sums; it is mathematically distinct from the explicit geometry-only fixed-set envelope above. Novelty of the latter relative to all literature is not certified.

## 3. Tangential extension: rank-independent sparse-regime trace bound

Let K be any Hilbert space, u_i unit vectors, a_i real, V=span(k_{a_i}⊗u_i), B=Tr_K P_V. For z=y+iη, μ=Σ|a_i-z|^(-2). Then
\[
 \mu\le1/2 \quad\Longrightarrow\quad
 \operatorname{Tr}(B|k_z\rangle\langle k_z|)\le C\mu^2.
\]
There is no factor dim(span u_i). Proof: restrict K to the finite span of the labels and use a longitudinal Weyl shift to z=0 with nodes v_i=a_i-z. Set H_0=I. Successively let P_i be the orthogonal projection onto span(H_{i-1}(v_i)^*u_i), zero if that vector is zero, and set H_i(w)=H_{i-1}(w)[I+(h_i(w)-1)P_i] with h_i as in §1. Previous zero rows persist by right multiplication; u_i^*H_i(v_i)=0 because h_i(v_i)=0. Thus R=I-H_n satisfies u_i^*R(v_i)=u_i^*. For an orthonormal transverse basis e_j, R e_j has the same pairings with all k_{v_i}⊗u_i as the constant e_j. Projection of the latter onto V is the least-norm interpolant. Sum over j:
\[
 \operatorname{Tr}(B|k_z\rangle\langle k_z|)
 \le\int_{\mathbb C}\|R(w)\|_{\rm HS}^2e^{-|w|^2}\,dA(w)/\pi .
\]
Each factor has operator norm max(1,|h_i|)≤exp(|w/v_i|²/2), and its difference from I has Hilbert–Schmidt norm ≤C|w/v_i|²exp(|w/v_i|²/2) by rank one. Telescoping and μ≤1/2 give the bound as in §1. In particular for |η|≥√(2n), integrate in y using sup μ≤n/η², ∫μdy=πn/|η| to get ∫Tr(B|k_{y+iη}><k_{y+iη}|)dy≤Cn²/|η|³≤Cn/|η|, hence also the weighted slice of Agent 36.

For a polynomial limit space invariant under U_θ⊗W_θ with U_θe_m=e^{iℓmθ}e_m, ℓ a nonzero integer, B is diagonal in the number basis. Thus
\[
 \operatorname{Tr}(B|k_z\rangle\langle k_z|)
 =\sum_m b_m e^{-|z|^2}|z|^{2m}/m!\le C n/(1+|z|),
\]
by the maximum Poisson mass bound (Stirling) and Σb_m=dim V=n. For number-basis bandwidth b the estimate gains a factor 2b+1 via positive-matrix Cauchy–Schwarz. This includes some nonnested confluent spaces: jets through order n-1 of exp(tz_1+λt^k z_2) are weighted homogeneous under weights (1,k); their span is the limit of n distinct parameter evaluations approaching zero by Vandermonde differences and independence of their leading z_1^j terms. General multiscale curved collisions do not imply this symmetry.

**Scope after A36's counterexample:** the [explicit analytic family](partial-trace-counterexample-agent36.md) refutes full (SA), including every positive universal scale exponent, precisely in the dense nonhomogeneous regime left outside these arguments. The sparse and weighted-homogeneous estimates above remain valid. A fixed-frequency slice alone does not justify the original spatial frequency-supremum occupancy or Hardy synthesis; transverse weight and frequency localization must be retained. No new Bernstein exponent or original-problem count.
