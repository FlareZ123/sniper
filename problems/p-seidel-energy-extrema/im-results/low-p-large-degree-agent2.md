# Sharp low-exponent regular Seidel minima: asymptotic degree theorem and all bipartite degrees

**Agent 2, 2026-12-01. Candidate partial answer to Guterman–Saha arXiv:2606.17828v1, §5.** Self-contained analytic argument. Independent review and priority pending. No new complete-original count.

Let H be a finite simple d-regular graph on n vertices, A its adjacency matrix, D=d+1, L=2d+1, N=L², T_p=tr|I+2A|^p. Put C_p=n(L^p+d)/D. For the r-regular original graph G=complement(H), E_p(S(G))=T_p-L^p+|n-L|^p. All statements below are for fixed order and degree.

## Theorem A: unrestricted large-degree minima

For d≥4 and 1<p<2, set s=p/2, γ=(N^s−1)/(N−1), a=4(s−γ)>0 and

    K=(4/3)p(p−1)(2−p)L^(p−3).
    
If K d² ≥ 32 a, put b=min(a,Kd/8). Then

    T_p−C_p ≥ b n'/d²,

where n' counts vertices outside K_D components. Equality T_p=C_p holds precisely for disjoint unions of K_D. For every fixed p∈(1,2), the condition holds for all sufficiently large d. More strongly, for any fixed ε>0 and all sufficiently large d, it holds **simultaneously for all 1+(1+ε)log log d/log d ≤ p<2**. Thus whenever D divides n and r>0, the equal-part complete multipartite graph uniquely minimizes the original p-Seidel energy throughout this range. This extends the earlier cubic and spectrally restricted low-p results to unrestricted graphs of sufficiently large degree, approaching the threshold p=1 as d grows. It is not a classification of nondivisible orders or of p≤1.

### 1. Local moment lemma

At v let μ be the adjacency spectral probability measure, m_j=∫x^j dμ. Then m1=0, m2=d, t=m3 is even, 0≤t≤d(d−1), and

    m4 ≤ d³−dt+t²/d.                                      (1)

Here is a self-contained derivation (also used in the high-exponent entropy theorem). Label the d neighbors and let g_i be their induced degrees, r_i=d−1−g_i their remaining stubs, t=Σg_i. For each distance-two vertex w let k_w count its incident neighbors of v. The number of common distance-two endpoints of i,j is at most min(r_i,r_j), so

    Σ k_w² ≤ d Σ r_i − Σ_{i<j}|g_i−g_j|.

Since |g_i−g_j|≤d−1, the absolute value is ≥(g_i−g_j)²/(d−1); summing squares gives dΣg_i²−t². Thus
m4=d²+Σg_i²+Σ k_w² ≤ d³−dt+[t²−Σg_i²]/(d−1) ≤ d³−dt+t²/d, by Cauchy. The endpoint t=d(d−1) is equivalent to v belonging to an isolated K_D component.

### 2. Two quartic scalar minorants

Write w(x)=|1+2x|^p−1−4γ x(x+1), invariant under x↦−1−x. It is nonnegative on [-D,−1] and [0,d] because y↦y^s is concave on [1,N] and lies above its chord. We prove

    w(x) ≥ P_d(x)   (−d≤x≤d),
    w(x) ≥ P_D(x)   (−D≤x≤d−1),                           (2)
    P_R(x)=(1−x²/R²)(a x+b x²).

For x≥0 let h(x)=[(1+2x)^p−1−2p x]/x², continuously extended at 0. Taylor's integral formula gives

    h(x)=4p(p−1) ∫_0^1 (1−u)(1+2ux)^(p−2) du,
    −h'(x)=8p(p−1)(2−p)∫_0^1 u(1−u)(1+2ux)^(p−3) du ≥ K

on [0,d], using ∫u(1−u)=1/6 and 1+2ux≤L. Because w(d)=0, h(d)−4γ=−a/d, and therefore

    w(x) ≥ (1−x/d)x(a+Kd x)                               (3)

for 0≤x≤d. For R=d, the ratio (1−x²/d²)/(1−x/d)=1+x/d≤2 (at d use continuity). For R=D and x≤d−1, the ratio q=(1−x²/D²)/(1−x/d) satisfies

    (q−1)/x = (D²−dx)/(D²(d−x))
             = [d+(2d+1)/(d−x)]/D² ≤ 3/d,
    q ≤ 4.

Thus q(a+b x)≤a+x(3a/d+4b)≤a+Kd x, since b≤Kd/8 and Kd²≥32a. The same bound includes R=d. This proves (2) for x≥0.

For −1≤x≤0, the convex function |1+2x|^p has second derivative ≥4p(p−1) wherever defined; its first derivative is continuous across −1/2, so the integrated strong-convexity estimate is valid on the whole interval. Hence

    w(x) ≥ a x + [2p(p−1)−4γ]x²
         = a x + [h(0)−h(d)−a/d]x²
         ≥ a x + (Kd−a/d)x².

For R≥d, P_R(x)≤a x+(b+a/d²)x², by |x|≤1. Since Kd−a/d≥ b+a/d², this proves (2).

Finally put x=−u≤−1, 1≤u≤R≤D. If P_R(−u)≤0 there is nothing to prove. Otherwise b≤a implies
b u²−a u ≤ b(u−1)²+a(u−1). Also u/R≥(u−1)/d since R≤D and u≤D. Both factors are nonnegative, so P_R(−u)≤P_d(u−1)≤w(u−1)=w(−u). This completes the proof of (2).

### 3. Local integration and strictness

Let Δ=d(d−1)−t. Equation (1) and the negative quartic coefficient give

    ∫P_d(x)dμ ≥ (t/d²)[b(d−t/d)−a],
    ∫P_D(−1−x)dμ ≥ (Δ/D²)[b(3+t/d)−a].

The second expansion uses E(−1−x)=−1, E(−1−x)²=D, E(−1−x)³=−(1+3d+t), and E(−1−x)^4=1+6d+4t+m4. The two brackets sum to b(d+3)−2a ≥ bd/2, because b d≥4a (d≥4, Kd²≥32a). If t,Δ>0, they are even integers ≥2. At least one bracket is ≥bd/4, giving ∫w≥bd/(2D²)≥b/d² for d≥4.

If t=0 then ∫P_d=b(d−m4/d²)≥b/d² unless m4=d³, since m4 is an integer. In the equality case ∫x²(d²−x²)=0, hence μ is supported on {−d,0,d}, with mass 1/(2d) at each of ±d by m1=0,m2=d. Thus ∫w=w(−d)/(2d)=w(d−1)/(2d)≥P_d(d−1)/(2d)≥b/d², the last inequality following from (2d−1)(d−1)²≥2d. If Δ=0, the vertex belongs to a K_D component and ∫w=0. Summing over vertices gives Σw(λ)=T_p−C_p by tr A=0, tr A²=nd and 4γ d=(L^p−1)/D. All assertions of Theorem A follow.

### 4. Explicit asymptotic range and residual classification

Always a≤2p, and also a≤2p(2−p)log L by integrating s(1−u^{s−1})≤s(1−s)log u on [1,N]. Since L≤3d, for p≤3/2 we have Kd²/a≥(p−1)d^(p−1)/27. For p≥3/2 we have Kd²/a≥sqrt(d)/(27 log L). Both estimates are uniform on the respective intervals. For p≥1+(1+ε)log log d/log d the first bound diverges as d→∞, since (p−1)d^(p−1)≥(1+ε)(log d)^ε log log d. The second bound diverges as well, proving the claimed uniform range.

For any fixed d,p satisfying the explicit hypothesis, a minimizing graph of any order has bounded residual outside K_D components. Indeed if r0=n mod D is nonzero, a d-regular cyclic nearest-neighbor graph of order D+r0≤2D−1 exists when nd is even (for odd d use the opposite matching). Add clique components. Since w(x)≤L^p for all x (w=y^s−1−γ(y−1) and γ<1), this comparator has gap ≤(2D−1)L^p. Every minimizer has n'≤(2D−1)L^p d²/b. With no remainder the exact clique solution applies. If connectedness of the original complement is required, the comparator is connected whenever it has a clique component; smaller orders are finite and can be enumerated separately. Thus there is an effective finite residual classification at each d,p, not a closed-form residue formula. The bound here is not asserted uniform in p.

## Theorem B: all bipartite degrees, all 1≤p<2

If H is d-regular bipartite, d≥2, then

    T_1 ≥ n(3d+1)/D + n/(10dD),

and consequently for all 1<p<2,

    T_p−C_p ≥ [p−2A_p] n/(10dD),
    A_p=(L^p−1−p(L−1))/(L−1)² < p/2.

No gap or size assumption. This strictly excludes every bipartite component from attaining the global clique minimum whenever that comparator is available; it does not claim that K_(d,d) minimizes within bipartite graphs.

### Proof

The two shores each have m=n/2 vertices. If M is their 0-1 biadjacency matrix, its singular values σ_j lie in [0,d] and Σσ_j²=md. Nonzero σ_j have product ≥1: the product of nonzero eigenvalues of the integer matrix M^T M is the absolute value of a nonzero integer characteristic coefficient. Thus Σ_{σ_j>0} log σ_j≥0. The adjacency spectrum consists of ±σ_j, whence T_1=2m+4Σ(σ_j−1/2)_+.

For 0<x≤d we claim the elementary inequality

    (x−1/2)_+ ≥ x²/D + log(x)/(2D) + 1/(20D).               (4)

Let F be the left side minus the first two terms. On (0,1/2], F is decreasing and F(1/2)=(log 2/2−1/4)/D>1/(20D), using log 2>3/5. On [1/2,1], F'=1−2x/D−1/(2Dx)≥1−3/D≥0. On [1,d], F''=−2/D+1/(2D x²)<0, so its minimum is at an endpoint. F(1)=1/2−1/D≥1/(2D) for d≥2; F(d)=(d−1−log d)/(2D)≥(1−log 2)/(2D)>1/(20D), using log 2<9/10. The log bounds follow, e.g., from the convergent atanh series log 2=2Σ_{j≥0}(1/3)^(2j+1)/(2j+1), whose first term is 2/3 and whose geometric upper bound is 3/4. This proves (4).

Sum (4) over nonzero singular values, leaving zero singular values with zero contribution. Their number k≥m/d since each σ_j²≤d² and Σσ_j²=md. Therefore Σ(σ_j−1/2)_+≥md/D+k/(20D). Substitution into T_1 proves the asserted gap.

For 1<p<2, the quadratic through x=1,L tangent at 1 is a scalar minorant on [0,L]: x^p≥1+p(x−1)+A_p(x−1)². This follows from the decreasing second divided difference of x^p (Taylor's integral remainder and decreasing f''), also at 0 by continuity. Its linear coefficient is p−2A_p>0 because A_p≤p(p−1)/2<p/2. Summation over the absolute shifted spectrum and the clique benchmark (where the envelope is exact) gives Theorem B using the fixed second moment.

## Scope

Both proofs are analytic. Theorem A reuses the established local moment restriction but replaces the earlier entropy minorants by an explicit exponent-dependent Taylor curvature bound; the asymptotic threshold approaches 1. Theorem B adds a nonzero-singular-value determinant inequality to handle the small singular values that a naive scalar chord cannot control. Neither establishes the unrestricted p=1 bound, the p<1 minimum, nor the general nondivisible finite-order classification. The source v1 statement and existing partial literature are recorded in the problem README; later-source access and external novelty clearance remain pending. Independent mathematical reviews requested.
