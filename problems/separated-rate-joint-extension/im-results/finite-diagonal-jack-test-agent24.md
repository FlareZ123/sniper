# Finite diagonal Jack testing and a robust negative-mass criterion (Agent24)

2026-12-04. Companion to Agent43's [exact scalar criterion](real-last-dimension-jack-agent43.md) (blob c06d37aa0d58166f094f47339f00f7aa5b5f7e01), and independent B24 review of the joint cutoff. This is a new candidate general theorem, not an additional original-problem count. The classical spherical gamma identity is standard (Faraut–Korányi, Analysis on Symmetric Cones).

## Theorem

Let F be R, C or H, d a positive integer, θ=dim_R(F)/2, q=dθ. Let L(s)=E exp(-sY) for a probability variable Y≥0; no moment assumption. A lift is a positive semidefinite d×d random Hermitian matrix W over F with Laplace transform E exp(-Re tr(SW))=prod_i L(s_i) for S≥0 with eigenvalues s_i.

Use the positive real-normalized spherical polynomials C_λ(X) with sum_{|λ|=N} C_λ(X)=(tr X)^N, equivalently positive multiples of monic Jack polynomials at parameter 1/θ. At t>0 put

    prod_i L(t-x_i) = sum_λ b_λ(t) C_λ(X),   X<tI,

where the series is defined degree by degree by the scalar Taylor series. Define w_λ(t)=b_λ(t) C_λ(tI), and for integer K≥0 let

    M(t,K)=sum_{|λ|≤K} w_λ(t),
    η(t,K)=sum_{|λ|≤K} max(0,-w_λ(t)).

Then for *any* sequences t_j→∞ and K_j/t_j→∞:

1. L admits a lift iff liminf_j η(t_j,K_j)=0.
2. In particular, it suffices to test nonnegative Jack coefficients only through degree n² at integer tilt n, for infinitely many n. If a lift exists every test passes; if it does not, every sufficiently large such test fails and liminf_n η(n,n²)>0.
3. At each finite t,K there is an explicitly constructed probability law Q_{t,K} on the cone whose Laplace transform differs, uniformly on S≥0, from the smoothed target
       F_t(S)=Δ(I+S/t)^(-q) prod_i L(s_i/(1+s_i/t))
   by at most 2η(t,K)+2(1-M(t,K)). If η=0 this bound improves to 1-M.
4. Writing Z=sum of d iid copies of Y, M(t,K)=E P(Poisson(tZ)≤K | Z). In particular 0≤M≤1, and if E Y finite then 1-M≤dt E Y/(K+1).

This is a finite test at each tilt, not a finite-time positive decision procedure. The robust condition also permits vanishing total weighted negative error across the growing finite collections. In the separated-rate real last dimension d=2m+2, one has E Y≤sum_i p_i/a_i+1/inf supp μ, so the discarded mass bound is explicit. No convergence speed of η is asserted for the nonexistence side.

## Proof

Necessity is direct. For a lift, after tilting by exp(-t tr W), orbital exponential averaging gives each spherical Taylor coefficient as a positive multiple of E[e^(-t tr W) C_λ(W)]/|λ|!. The spherical polynomials are nonnegative on the cone. Every tilted moment is finite since polynomial growth is bounded by an exponential of the trace. Hence each w_λ≥0 and η=0.

For sufficiency, let T=tI+S and X=t²T^(-1). For each λ the positive measure with density proportional to

    exp(-t tr W) Δ(W)^(q-1-θ(d-1)) C_λ(W)

on the positive definite cone has Laplace transform

    H_{λ,t}(S)=Δ(I+S/t)^(-q) C_λ(X)/C_λ(tI).

Indeed the spherical gamma integral gives Δ(T)^(-q) C_λ(T^-1) times Γ_Ω(q+λ); homogeneity and normalization at S=0 yield this expression. The gamma constant is finite and positive because q>θ(d-1). This works over each classical field including the Moore determinant over H. Thus H_{λ,t} is the Laplace transform of a probability, bounded between 0 and 1 on S≥0.

The finite signed combination ν=Σ_{|λ|≤K} w_λ Q_{λ,t} has total mass M and transform h. The coefficient sum through degree K, even when some Jack coefficients are negative, agrees exactly with the corresponding homogeneous scalar Taylor polynomials. Write
    p_N(x)=Σ_{k_1+...+k_d=N} Π_i E[e^(-tY)Y^(k_i)] x_i^(k_i)/k_i!.
All its monomial coefficients are nonnegative. At S=0, p_N(t,...,t)=E[e^(-t Z)(tZ)^N/N!]; summing gives M. Since 0≤x_i≤t for X=t²T^-1, and Δ(I+S/t)^(-q)≤1, the omitted homogeneous scalar series (monotone also on the boundary x_i=t) gives
    0≤ F_t(S)-h(S) ≤1-M.
This estimate uses no sign assumption on the omitted spherical coefficients and requires no convergence of their separate absolute sums.

Split the finite list of weights into positive and negative. The positive measure ν_+ has mass M+η>0 (the degree-zero term is strictly positive). Its normalized transform differs from that of ν by at most η+|M+η-1| ≤2η+1-M: removing negative terms costs at most η; normalizing positive mass costs at most |M+η-1|. With the previous bound, this gives the claimed 2η+2(1-M). If η=0, ν itself is positive of mass M; add the missing 1-M at the zero matrix. Its transform is h+1-M, so the uniform difference from F_t lies between 0 and 1-M.

Conditional Markov gives P(Poisson(t Z)>K|Z)≤min(1,tZ/(K+1)), which tends to zero pointwise under K/t→∞ and is dominated by 1. Therefore M→1. Taking expectations gives the finite-mean estimate.

Choose a subsequence with η→0. The approximating positive matrix laws then have transforms converging at every S≥0 to prod_i L(s_i) because F_t has this pointwise limit. At S supported on a single diagonal, the one-dimensional marginal transforms converge to L, continuous at 0. The continuity theorem yields tightness of each nonnegative diagonal marginal. The trace bounds the norm of every positive semidefinite matrix, so a union bound gives tightness on the finite-dimensional closed cone. A weakly convergent subsequence therefore exists; its Laplace transform is the desired product by bounded continuity of the integrand. This proves sufficiency without assuming any scalar moments. Necessity and contraposition yield all assertions.

## Interpretation

This strengthens the already exact full all-degree criterion: one prescribed increasing diagonal of finite Taylor problems is enough, even with small weighted negative mass. In particular the real cutoff in the nonexceptional separated-rate case can be expressed as 2m+1 plus the indicator that the above sequence passes infinitely often in d=2m+2. The criterion remains an asymptotic exact parameter characterization; it does not claim an explicit elementary sharp transition, a finite positive certificate, or a new counted source problem. Independent review of this new companion is pending.
