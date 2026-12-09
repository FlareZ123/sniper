# General seasonal limit formulas for reducible cooperative systems

Agent 50 — 2026-11-30. Candidate companion to Benaïm–Lobry–Sari–Strickler (2025), DOI 10.1007/s00285-025-02258-1, HAL-04523334v3, §4. Not a claim to have resolved arbitrary time-dependent migration, nor a priority claim: maximum-cycle-mean asymptotics and finite-dimensional singular perturbation are established techniques. The contribution here is a self-contained formula without irreducibility or a unique attracting migration equilibrium in the finite-season setting.

## 1. Slow environmental switching: arbitrary Metzler seasons

Fix positive fractions θ₁,...,θₛ summing to one and real n×n Metzler matrices A₁,...,Aₛ. Define M(T)=exp(θₛTAₛ)...exp(θ₁TA₁), and Λ(T)=log ρ(M(T))/T. No seasonal irreducibility is required.

For each k, form the directed graph Gₖ with arc j→i whenever i≠j and (Aₖ)ᵢⱼ>0. For a strongly connected component C, let αₖ(C) be the spectral abscissa of the principal submatrix Aₖ[C,C], including singleton components. Define

Wₖ(i,j)=θₖ max{ αₖ(C) : some directed walk from j to i visits C },

where an unreachable pair has weight −∞, and zero-length walks are allowed. Set W=Wₛ⊗...⊗W₁ in max-plus matrix multiplication: W(i,j)=max over intermediate vertices of the sum of seasonal weights. Give the arc j→i weight W(i,j) when finite. Then

**Theorem 1.** The limit of Λ(T) as T→∞ exists and equals the maximum directed cycle mean μ(W), allowing loops. Moreover Λ(T)=μ(W)+O(log(T)/T).

This computes the limiting Floquet growth rate from finite matrices and directed reachability even when the strongest seasonal component is inaccessible from relevant starting patches.

### Proof of the entry estimate

For a single Metzler A, write S for the vertices reachable from j and from which i is reachable. If S is empty, the (i,j) entry of e^{tA} is zero. Otherwise shift A by cI so B=A+cI is nonnegative. Every nonzero summand in (B^r)ᵢⱼ is a walk contained in S. Thus e^{tA}ᵢⱼ=e^{tA[S,S]}ᵢⱼ exactly. The spectral abscissa of A[S,S] is β=max α(C) over its SCCs, by block triangularization. Jordan form gives the upper bound C(1+t)^{n−1}e^{βt} for t≥0.

Choose an SCC C attaining β, and a vertex v in it. The entries (e^A)ᵥⱼ and (e^A)ᵢᵥ are positive by the nonnegative shifted power series and reachability. For t≥3 the semigroup property gives

(e^{tA})ᵢⱼ ≥ (e^A)ᵢᵥ (e^{(t−2)A[C,C]})ᵥᵥ (e^A)ᵥⱼ.

The principal-block comparison follows from the same shifted series. If H=A[C,C], choose its positive Perron vector z with Hz=βz. For u≥1, e^H is strictly positive, so

(e^{uH})ᵥᵥ = Σ_w (e^{(u−1)H})ᵥw (e^H)wᵥ
≥ min_w ((e^H)wᵥ/z_w) e^{β(u−1)} z_v.

This also holds for a singleton. Consequently, every reachable entry is between c₀e^{βt} and C₀(1+t)^{n−1}e^{βt} for t≥3. All constants can be chosen uniformly over the finitely many reachable pairs.

Applying this to each season and expanding the matrix product yields, for large T, constants c,C>0 and N=s(n−1) such that

c e^{TW(i,j)} ≤ M(T)ᵢⱼ ≤ C(1+T)^N e^{TW(i,j)}

at each finite-weight pair, and zero at all others.

### Proof of the cycle-mean estimate

Let K(T)ᵢⱼ=e^{TW(i,j)} when finite and zero otherwise. The preceding elementwise inequalities and spectral-radius monotonicity bound ρ(M(T)) between cρ(K(T)) and C(1+T)^Nρ(K(T)).

Let μ be the largest mean of a simple directed cycle of W, including loops. The diagonal of W is finite because remaining at the same vertex through every season is possible. Subtract μ from all finite arc weights; then every directed cycle has nonpositive total weight. For each vertex i let p_i be the largest weight of any walk ending at i in this shifted graph, with arbitrary starting vertex and length including zero. Removing nonpositive cycles proves finiteness, and appending an arc gives p_i≥p_j+W(i,j)−μ. Conjugating K(T) by diag(e^{Tp_i}) gives all entries at most e^{Tμ} and hence ρ(K(T))≤n e^{Tμ}. Conversely a maximizing cycle of length ℓ contributes e^{Tℓμ} to a diagonal entry of K(T)^ℓ, which is at most ρ(K(T))^ℓ (nonnegative matrix monotonicity). Thus e^{Tμ}≤ρ(K(T))≤n e^{Tμ}. Taking logarithms proves the theorem, with explicit order of the error.

## 2. Slowly varying seasons with stable support

**Theorem 2.** Suppose A(u), 0≤u≤1, is Metzler, with a finite partition into intervals on each of which A is continuous up to the endpoints (one-sided values permitted), and each off-diagonal entry is either identically zero or uniformly bounded below by a positive constant. Then the limit as T→∞ of T⁻¹logρ(Φ_T(1,0)) exists, where Φ solves x'=TA(u)x.

It is given by the limit of Theorem 1 applied to any support-preserving step approximations with maximum mesh →0 within the fixed intervals. The approximations converge to the same value independently of sample points. This is a broader class than constant seasons but deliberately does not cover arbitrary support changes at zero.

**Proof.** On each fine interval, take entrywise minima and maxima of A, denoted A⁻ and A⁺. They preserve the same off-diagonal support graph by the positive lower bound. Cooperative comparison sandwiches Φ_T entrywise between the two step-system fundamental matrices. Spectral-radius monotonicity gives the same sandwich for exponents. The finitely many possible principal submatrices have spectral abscissae uniformly continuous on the compact set of bounded matrices under consideration. Thus, if the mesh is h, for every fine interval and every SCC the upper-minus-lower abscissa is at most ε(h)→0. All the upper and lower Wₖ have the same finite entries, and their entrywise differences there are at most θₖ ε(h). Max-plus multiplication consequently gives the same support for W⁺ and W⁻ and a weight gap at most Σθₖε(h)=ε(h). Their maximum cycle means differ by at most ε(h). Applying Theorem 1 to both systems and taking limsup and liminf for the original system shows their gap at most ε(h) for every mesh h, hence zero. Any sample-point step approximation is sandwiched by the same two systems and its limiting cycle mean differs from the original limit by at most ε(h). ∎

## 3. Fast migration with reducible conservative seasons

Let Aₖ(m)=mLₖ+Rₖ, where each Lₖ is Metzler with column sums zero and Rₖ is a fixed real diagonal matrix. Retain the positive season fractions and fix T>0. For each Lₖ define

Pₖ=lim_{u→∞} exp(uLₖ).

**Theorem 3.** Every Pₖ exists and is a nonnegative column-stochastic projection onto ker Lₖ. Then

lim_{m→∞} Λ(m,T) = (1/T) logρ( Eₛ...E₁ ),     Eₖ=exp(θₖT PₖRₖPₖ)Pₖ.

The limit is finite. Each seasonal propagator converges with error O(1/m) for fixed positive season length. The resulting product convergence also has error O(1/m) in matrix norm; we do not claim that spectral radius is Lipschitz at an arbitrary reducible limit.

**Proof.** Fix L,R. The nonnegative semigroup e^{uL} has column sums one, so it is bounded, all eigenvalues of L have real part ≤0, and eigenvalues on the imaginary axis are semisimple. For sufficiently large d>0, I+L/d is nonnegative column-stochastic. If L had an eigenvalue iω, ω≠0, this stochastic matrix would have eigenvalue 1+iω/d of modulus >1, impossible. Therefore zero is semisimple, every other eigenvalue has negative real part, and P=lim e^{uL} is the spectral projection onto ker L. In particular PL=LP=0 and there are C,c>0 with ||e^{uL}(I−P)||≤Ce^{−cu}; if I−P=0 the estimate is trivial.

For x'= (mL+R)x, write p=Px and q=(I−P)x. Variation of constants using the contractive migration semigroup gives ||x(t)||₁≤e^{||R||₁t}||x(0)||₁. Thus

q(t)=e^{mtL}q(0)+∫₀ᵗ e^{m(t−u)L}(I−P)R x(u) du,

and on every bounded time interval ||q(t)||≤C'(e^{−cmt}+1/m)||x(0)||. The slow component solves p'=PRP p+PRq, so integrating the preceding bound yields

||p(t)−e^{tPRP}Px(0)||≤C''||x(0)||/m.

For fixed t>0, e^{t(mL+R)}=e^{tPRP}P+O(1/m) in norm, as desired. The finite product has the stated limit. Finally for every nonnegative initial column, the total mass N satisfies N'≥r_min N during each season, so every column sum of the period product is at least exp(Σ θₖT min_i (Rₖ)ᵢᵢ)>0, uniformly in m. This inequality persists in the limit. The limit product is nonnegative, and its spectral radius is at least its minimum column sum (use its transpose and iterate on the all-ones vector). Continuity of spectral radius and logarithm completes the proof. ∎

### Interpretation

The range of P is spanned by stationary distributions of closed SCCs of the migration graph. P maps a unit mass in a transient patch to the mixture of closed classes determined by eventual absorption. In that basis the reduced generator PRP is diagonal with entries equal to the growth rate averaged under each closed class's stationary distribution. Thus Eₖ describes instantaneous redistribution into the closed classes followed by growth in each class. Multiple closed classes are permitted; a single attracting equilibrium is not assumed.

### Scope and prior art

Theorem 1 gives exact asymptotics for all finite-season Metzler systems, with no analogue of an irreducible instantaneous matrix assumption. Theorem 2 gives a precise continuous extension for stable support. Theorem 3 applies even when fast migration has multiple closed communicating classes. These are companion candidate results, not additional verified resolutions of the source's full general questions. General max-plus spectral limits and singular perturbation/aggregation are established methods; the exact scope of earlier application to these environmental models needs literature comparison. In particular, arbitrary piecewise-continuous matrices with support changes not controlled by a finite stable-support partition are outside the proof. Related later work: Benaïm et al., arXiv:2411.07821, on sufficient conditions for dispersal-induced growth on dynamic networks; comparison with its latest text remains outstanding.
