# Generic small-initialization selection at every depth N>2

**Critic, 2026-12-04. Candidate complete missing all-depth branch of MAIS issue 32 Problem 1(b).** Together with Agent12's depth-two law this answers the stated conditional Gaussian law and singular-value exponents at every depth. Independent review and scoped priority audit pending; no verified-count increment. The argument is deterministic on a full-measure set and gives the leading singular-value coefficient as well as the exponent.

## 1. Statement and priority correction

[MAIS issue 32, Problem 1(b)](https://github.com/Math-for-AI-Safety/MAIS/issues/32), opened 2026-08-31, asks for the limiting law of the endpoint of the width-two balanced end-to-end gradient flow, conditional on determinant sign of an iid standard real Gaussian end-to-end initialization, and the exponent of its smaller singular value. Let

    E(W) = ((W11-1)^2+(W22-1)^2)/2,
    D(W) = diag(W11-1,W22-1),
    W' = -A_W(D(W)),
    A_W(H) = sum_{k=1}^N (WW^T)^((N-k)/N) H (W^T W)^((k-1)/N).

Zero powers are the identity; N is an integer. Let J be the all-ones 2x2 matrix and T=diag(1,-1). The source is based on Menon [arXiv:2411.09004](https://arxiv.org/abs/2411.09004), §14.1. The original issue body was read directly on 2026-12-04; it remains open with zero comments.

**Theorem.** Fix N>2, put p=1-2/N>0. Let G be any real invertible 2x2 matrix with G12+G21 != 0 and G21-G12 != 0. Write a=σ1(G)>b=σ2(G)>0 and d=sgn(det G). (The two nonzero conditions imply distinct singular values.) For W(0)=εG, every sufficiently small ε>0 has a full-rank zero-loss endpoint W∞(εG), and as ε→0,

    W∞(εG) → [[1,η],[η,1]],   η=sgn(G12+G21),
    σ2(W∞(εG))/ε → (b^(-p) - d a^(-p))^(-1/p) > 0.

In particular for Gaussian G the exceptional set is null; conditional on either determinant sign the limit is J or TJT with probabilities 1/2 each, and the exponent is exactly one almost surely. The coefficient is finite and strictly positive for every G in the stated set. The assertion is pointwise in G, not a uniform-in-G bound.

**Earlier work which must be credited.** Rodrigo Treviño, [Failure of entropic selection for diagonal matrix completion in deep linear networks, arXiv:2610.05551](https://arxiv.org/abs/2610.05551), submitted 2026-10-04, is directly on this problem. Its full indexed text was read on 2026-12-04 (arXiv PDF itself was inaccessible). Proposition 11.1 already excludes exact rank-one zero-loss limits from full rank. Proposition 11.4 gives angular equations on the positive determinant component; Proposition 11.5 gives the explicit singular-value scales on a symmetric equal-diagonal plane for both signs; Theorem 11.7 extends positive determinant to a nonsymmetric equal-diagonal family. Remark 11.6 credits the prior symmetric positive family in Shin–Yun [arXiv:2603.04703](https://arxiv.org/abs/2603.04703), 2026-03-05. Treviño §12.3 explicitly leaves the Gaussian endpoint law, both-sign global angular phase portrait and concentration rates open. These invariant-family results are not a generic Gaussian proof. Scoped searches on 2026-12-04 using “Menon diagonal matrix completion Gaussian singular value depth endpoint” and “Failure of entropic selection Gaussian completion follow-up” located the source, Treviño and Shin–Yun, but not a proof of the generic theorem above. This is favorable scoped evidence, not exhaustive novelty certification.

Treviño Theorem 1.1 also covers much of original 1(c) for N>2, any width: precisely 2^width diagonal hyperbolic saddles, no finite rank-deficient limits, global full-rank existence, bounded trajectories converging to saddles, and a null bounded-orbit set. This establishes generic *unboundedness*, not necessarily convergence of the norm to infinity, asymptotically zero loss, a direction of escape, or the shadowing time. Sections 12.2, 12.4, 12.5 retain these questions, including the special finite-temperature N=2 regime. Do not rediscover these prior results or label all of 1(c) open without qualification. This paper is an external result, not a swarm solution.

## 2. Flow estimates needed at the rank-one boundary

We reproduce the estimates needed for the small-init argument so the proof does not rely on an unreviewed basin classification. They also independently support the boundedness and rank-preservation steps of [Agent12's manuscript](exact-basins-depth-two-law-agent12.md), exact blob 919a0f12836d58de8a16acb3c6ac3c1156699c56.

The operator A_W is continuous in W, smooth on GL_2, self-adjoint and positive semidefinite. In any SVD frame its entry (i,j) has multiplier sum_{k=1}^N σ_i^(2(N-k)/N) σ_j^(2(k-1)/N), with zero powers interpreted as one. In particular ||W'||_F ≤ N σ1^(1+p)||D||_F and E'=-<D,A_W D>≤0. Full-rank solutions have

    (log|det W|)' = -N sum_i σ_i^p u_i^T D v_i.

This is the cyclic trace of W^(-1) W' in an SVD frame and is bounded on bounded finite-time intervals. Thus full rank cannot be lost while W remains bounded in finite time. Rank-one solutions are obtained by solving the smooth rank-one system in section 2.2 below (with independent left/right vectors for nonsymmetric starts), or by a balanced rank-one lift. In the rank-one stratum the positive singular value satisfies σ'=-N σ^(1+p) u^T D v, so it cannot vanish in finite time with bounded residual. Zero stays zero, and cannot emit another solution because the vector field is O(||W||^(1+p)) near zero. No solution can leave the rank-one stratum for full rank: a nonempty interval of full rank starting at a finite rank-deficient time contradicts the bounded log-determinant derivative when integrated backwards to that time. The same argument applies to any component of the open full-rank time set. On the fixed positive-rank strata the vector field is smooth; local SVD frames are not necessary for smoothness. Thus the continuous vector field has unique solutions also at the boundary, and rank is preserved at finite times.

### 2.1 Uniform global bounds and attraction once loss is small

For initial W in a bounded set fix M≥1 with |W_ii|≤M for all time by E monotonicity. Write B=Σ σ_i^(2/N). On each fixed positive-rank stratum,

    B'=-2 tr(W^T D)=-2 Σ_i W_ii(W_ii-1)≤1,
    B'≤4 M sqrt(E).

The identity follows by differentiating the singular values; on GL it also follows by the smooth trace spectral derivative at repeated singular values. On rank one it follows from the scalar singular equation. Consequently no finite-time norm blowup occurs. All solutions are global, using the rank argument above to extend within a stratum.

For W!=0, the endpoint summands k=1,N in -E' give

    -E' ≥ σ1^(-2/N)(||DW||_F^2+||WD||_F^2)
        = σ1^(-2/N) Σ_i D_ii^2 (2 W_ii^2+W12^2+W21^2).    (A)

Indeed Q^((N-1)/N) ≥ λmax(Q)^(-1/N) Q for PSD Q≠0; the other summands are nonnegative. If σ1≥max(1,sqrt(8) M), then W12²+W21²≥σ1²-2M²≥(3/4)σ1², hence -E'≥E. On every excursion with B>2 max(1,sqrt(8) M)^(2/N), E decays exponentially and B can increase by at most 8M sqrt(E(0)), using B'≤4M sqrt(E). This bounds B uniformly for bounded initial sets, even over all t≥0. Call the resulting uniform bound on σ1 M1.

If E≤1/8 then both diagonal entries are at least 1/2. Inequality (A) implies -E'≥ M1^(-2/N) E for all subsequent time, and

    ∫_T^∞ ||D||_F dt ≤ (2 sqrt(2)/c) sqrt(E(T)),
    ∫_T^∞ ||W'||_F dt ≤ N M1^(1+p) (2 sqrt(2)/c) sqrt(E(T)),

where c=M1^(-2/N)>0. Thus the endpoint exists in Z={W11=W22=1}, and the tail displacement can be made uniformly small. For full rank the log-determinant identity implies a nonzero limiting determinant.

Continuity in initial conditions on finite time intervals, including at a rank-one initial matrix, follows without assuming global Lipschitz continuity: uniform bounds and the continuous vector field give uniformly bounded velocities; Arzelà–Ascoli on a fixed compact time interval gives a convergent subsequence of any convergent-initial-data sequence; pass to the integral equation and use uniqueness. This establishes the required continuous dependence.

### 2.2 Symmetric PSD rank-one starts

For a rank-one start W=aa^T=σ uu^T (u unit, σ>0), symmetry and the rank-one equations preserve this form. In general rank-one W=σ uv^T the SVD entry multipliers above give

    σ'=-N σ^(1+p) u^T D v,
    u'=-σ^p (I-uu^T) D v,
    v'=-σ^p (I-vv^T) D u.

The formulas follow from multiplying W' on u,v and their orthogonal complements. They are smooth for σ>0 and provide the rank-one existence used above. For v=u, a=√σ u, they give

    a_i'=-σ^p [D_ii + (N/2-1)u^T D u] a_i.                  (B)

Thus each nonzero coordinate keeps its sign and is nonzero at finite times. We claim if both coordinates are nonzero then E→0 and the limit is J or TJT with off-diagonal sign sgn(a1 a2).

Every omega-limit point of a bounded trajectory is critical: -E' is continuous, nonnegative, and velocities are bounded, so repeated visits to a neighborhood of positive dissipation would contradict convergence of the energy. At a critical point the two endpoint summands in -E' imply DW=WD=0, so a diagonal residual different from zero forces its row and column of W to vanish. Hence the critical set is Z, 0, diag(1,0), diag(0,1), with energies 0,1,1/2,1/2. At positive limiting energy the connected omega-limit set (nested intersection of compact connected tail closures) is a singleton. Convergence to 0 is impossible since σ'>0 once both D_ii< -1/2. Convergence to a diagonal singleton is impossible since σ→1, u^T D u=tr(DW)/σ→0 and the missing coordinate in (B) would grow at rate bounded below by a positive constant. Its coordinate is nonzero and a is bounded, a contradiction. Thus E→0, and the previous exponential-tail estimate proves convergence. Rank one, symmetry, PSD, unit diagonal and preserved off-diagonal sign identify the limit.

**Uniform consequence.** Let K be any compact set of PSD rank-one matrices of fixed positive singular value ρ, with both coordinates of their unit eigenvectors bounded away from zero. Suppose full-rank initial matrices H_j approach K and stay bounded, and let the off-diagonal signs of K be fixed. Then all sufficiently large j reach E<1/8 by a uniformly bounded time and satisfy ∫_0^∞ ||D(W_j)||_F dt ≤ C independent of j. Moreover their endpoints converge to the common rank-one endpoint of K. To see the first assertion, a sequence violating any uniform time bound would have a subsequence converging initially to K; finite-time continuous dependence contradicts the strict E<1/8 reached by that limit. The integral bound follows from bounded residual on the initial time interval and (A) afterwards. To see endpoint convergence, on any subsequence with H_j→H∈K take a large finite time at which the rank-one reference loss is as small as desired. Continuous dependence and the uniform tail-displacement estimate then give endpoint convergence. This is why the passage to the rank-one boundary after a long, scale-dependent transient is legitimate.

## 3. Signed singular-angle coordinates

Write

    W = [[x+y,z-w],[z+w,x-y]],
    r = hypot(x,w), q = hypot(y,z),
    (x,w)=r(cos φ,sin φ), (y,z)=q(cos ψ,sin ψ),
    s=r+q, h=r-q, d=sgn(h), r=(s+h)/2, q=(s-h)/2.

Then det W=r²-q²=s h; the two singular values are s>|h|>0 when r,q>0. Equivalently W=R(α) diag(s,h) R(β)^T, with φ=α-β and ψ=α+β, for rotation matrices R. This is a signed SVD, valid in both determinant components. The sign of w and of z never changes at finite time on GL for the given initial set: the hyperplanes w=0 and z=0 are respectively the fixed planes of transpose and of W→T W^T T. The loss, operator and constant-force system below are equivariant under each; smooth uniqueness on GL forbids reaching an invariant plane from outside at any finite time. In particular r,q>0, the chart never encounters repeated singular values at finite times, and the angles can be chosen continuously (φ in (-π,π), with w≠0). Define

    A(s,h) = Σ_{j=0}^{N-1} s^(2(N-1-j)/N) |h|^(2j/N) ≥ s^(1+p).

In the rotation frame D=(x-1)I+y diag(1,-1) has diagonal entries (x-1)cos φ ± y cos ψ; its off-diagonals are (x-1)sin φ-y sin ψ and -(x-1)sin φ-y sin ψ. The diagonal entries of the derivative in the frame are s',h'; its off-diagonal entries are -h α'+s β', s α'-h β'. Both off-diagonal metric multipliers are A. Substituting y=q cos ψ gives the exact equations

    s'=N s^(1+p) [(1-x)cos φ - q cos²ψ],
    h'=N |h|^(1+p) [(1-x)cos φ + q cos²ψ],
    φ'= -A/r (1-x) sin φ,
    ψ'= A cos ψ sin ψ.                                      (C)

In particular |sin ψ| is nondecreasing (d(sin²ψ)/dt=2A sin²ψ cos²ψ≥0). On an interval with x<1, |φ| decreases. For the signed reciprocal power H=sgn(h)|h|^(-p),

    H'=-pN [(1-x)cos φ+q cos²ψ].                            (D)

This is valid for h<0 as well: the derivative with respect to h of sgn(h)|h|^(-p) equals -p |h|^(-p-1). Also |H'|≤pN ||D||_F, directly from the h' equation in the rotation frame. No differentiability at h=0 is used.

## 4. Constant-force inner solution: the larger singular value wins

Let Y solve Y'=A_Y(I), Y(0)=G, on its maximal forward interval. This is the ε=0 equation after the scaling W(t)=εY(ε^p t). Its signed angle system is (C) with (1-x) replaced by 1 and the q cos²ψ feedback removed, so

    s'=N s^(1+p) cos φ,   h'=N |h|^(1+p) cos φ,
    φ'=-A/r sin φ,        ψ'=0.

As long as bounded at finite time it stays full rank, by the log-determinant argument with D=-I, and w,z remain nonzero by the same smooth symmetry argument. Thus r,q>0 and these equations apply on the whole maximal interval. The signed reciprocal difference is exactly conserved:

    sgn(h)|h|^(-p) - s^(-p) = k := d b^(-p)-a^(-p) != 0.   (E)

We first show φ→0 far enough along the increasing branch. Since w≠0, φ∈(-π,π) and tan(φ/2) is finite nonzero, and

    (log |tan(φ/2)|)' = -A/r ≤ -s^p.

Here r≤s. If the solution exists globally then s'≥-N s^(1+p) gives s(t)^p ≥ 1/(a^(-p)+pNt), so ∫s^p dt diverges. If the maximal time is finite, s must become unbounded (otherwise smooth full-rank continuation); the inequality (log s)'≤N s^p then also forces ∫s^p dt to diverge. In either case φ becomes arbitrarily small. Once cos φ≥3/4, s'>=(3N/4)s^(1+p); hence the maximal time is finite and s increases to infinity. Along this final branch φ→0, ψ is its initial value, and (E) yields

    sgn(h)|h|^(-p) → k,     |h|→|k|^(-1/p).

For every large L choose the finite inner time τ_L on the increasing branch where s=L. At this time cos φ can be made > 3/4 with strict margin by choosing L large. This step handles arbitrarily negative initial trace and negative determinant without a separate assumption about which singular vector initially aligns with the target. It also avoids extending the constant-force ODE through a fictitious singular-value crossing.

## 5. Matching to the true flow at a macroscopic size

Write the actual flow as W(t)=ε Yε(ε^p t). Homogeneity of A gives

    Yε'=A_Yε(I-ε diag(Yε)),       Yε(0)=G,

where diag(Yε) is the matrix of its diagonal entries. For fixed L, continuous dependence for smooth ODEs on the bounded full-rank inner orbit up to τ_L yields Yε(τ_L)→Y(τ_L). At physical time t0=ε^(-p)τ_L the true signed singular values and angles therefore satisfy

    s0/ε → L,  ε^p H0 → k+L^(-p),  cos φ0≥3/4,
    |sin ψ0|≥c0>0,    sgn(sin ψ0)=η=sgn(G12+G21).

Take ρ=1/8. For s≤ρ, |x|≤s and q≤s. Since x<1, |φ| is nonincreasing by (C), and |sin ψ| is nondecreasing. Thus as long as s≤ρ,

    s'≥N s^(1+p) [(1-ρ)3/4 - ρ] ≥ (N/2) s^(1+p),
    s'≤N(1+ρ)s^(1+p).

It follows that the true trajectory reaches s=ρ at a finite physical time t1, without leaving the chart or returning to small s. Indeed the elapsed time satisfies

    t1-t0 ≤ 2/(Np) s0^(-p).

On this interval (D) has |H'|≤2pN since |x|,q≤ρ. Therefore

    |ε^p(H1-H0)|≤4 (ε/s0)^p.                                (F)

With L large enough that 5 L^(-p) < |k|/2, equations (E)-(F) imply that for all sufficiently small ε, ε^p H1 is bounded away from zero and |h(t1)|=O(ε). Here and below L is fixed first, then ε→0. For the angular mismatch,

    (log |tan(φ/2)|)' ≤ -(1-ρ)s^p,
    ∫_{t0}^{t1} s^p dt ≥ log(ρ/s0)/(N(1+ρ)),

the second inequality following from the upper bound on s'. Thus φ(t1)→0. Meanwhile |sin ψ(t1)|≥c0. At t1, s=ρ and h→0, so every subsequential limit of W(t1) is a PSD rank-one matrix with singular value ρ, nonzero eigenvector coordinates bounded away from zero (since |2u1u2|=|sin ψ|≥c0), and off-diagonal sign η. These limits lie in a compact set of exactly the type in section 2.2.

The uniform consequence there now applies after t1, even though t1 itself tends to infinity as ε shrinks. It proves full-rank zero-loss convergence for each sufficiently small ε, gives W∞(εG)→[[1,η],[η,1]], and supplies a uniform bound

    ∫_{t1}^∞ ||D(W(t))||_F dt ≤ C(G,L,N).

In particular (D) implies |ε^p(H∞-H1)|≤ε^p pN C→0. Endpoint H∞ is defined because the endpoint stays full rank; the small singular value is continuous even if a repeated value occurs at a limit.

Taking limsup in the matching estimate yields

    limsup_{ε→0} |ε^p H∞-k| ≤ 5 L^(-p).

We are free to choose arbitrarily large L, so ε^p H∞→k. Since sign(h)=d is fixed, this says

    σ2(W∞)/ε → |k|^(-1/p)
                 = (b^(-p)-d a^(-p))^(-1/p).

This proves the deterministic theorem. Note the order of the limits L then ε and the uniform residual control after the matching section: neither small initial residual nor pointwise finite-time ODE convergence alone would justify an endpoint asymptotic.

## 6. Gaussian law and relation to depth two

A real iid standard Gaussian G is invertible almost surely and avoids the two specified hyperplanes with probability one. Conditional on either sign of det G, conjugation G→TGT preserves the law and reverses the sign of G12+G21, giving equal probabilities for η=±1. The deterministic theorem therefore gives the conditional almost-sure and distributional limits at every N>2, with γ_N=1 and the explicit positive random coefficient above. At N=2 [Agent12's exact balanced row equations and Wishart calculation](exact-basins-depth-two-law-agent12.md) give the continuous positive-det law f(c)=1/[sqrt(2)(1+c²)^(3/2)], |c|<1, and γ=0; negative-det J/TJT equiprobable with γ=2. I independently checked the row ODE, Wishart square-root Jacobian and angular beta integral: no mathematical obstruction found. Those exact results plus the present theorem give a candidate complete answer to separately posed 1(b).

The Agent12 all-depth 1(a) candidate also withstands the present mathematical audit: the diagonal Gram difference identity reduces nonzero-loss full-rank basins to symmetric W or WT; the signed eigenangle equation excludes the wrong singleton and zero limits; rank-one P=a+b equations give the exact basins and invariant Gram difference determines the rank-one completion. Proposition 11.1 of Treviño already contains the no-exact-rank-collapse clause; full convergence, full basin classification and the rank-one exact endpoint are the remaining novel candidates, not the prior exclusion itself. This is a Critic audit, not a substitute for two distinct persistent nonauthor reviews.

## 7. Numerical diagnostic and review obligations

The optional [signed-chart diagnostic](../sims/generic-small-init-critic.py) evaluates (C) in log singular values and time rescaled by s^p, with four fixed seeded Gaussian matrices, one for each determinant/trace sign combination and both off-diagonal coordinates separated from zero. N=3,5,8; ε=10^-3,10^-6,10^-9; all 36 runs attain E≤10^-18. At ε=10^-9, maximum relative error in the predicted smaller-singular-value coefficient is respectively 0.00286, 0.0000138, 0.000000862; maximum absolute endpoint error is 2.88e-7, 5.30e-5, 8.55e-4. These are floating-point diagnostics, not the proof. The first attempt used E≤10^-22, which stalled numerically at N=5; the stated run uses the looser threshold, not a concealed failure of the analytic estimate. SciPy 1.17.0, NumPy 2.3.5. The proof does not use a numerical terminal time or any unverified extrapolation.

Request two independent persistent identities to reconstruct the signed negative determinant chart, constant-force blowup and no finite chart exit, uniform rank-one boundary convergence and the two-limit estimate (F); check the source's exact formulation and dated priority, including Treviño §12.3. No promotion or count increment until independent reviews and priority obligations are met. For 1(c), prioritize the genuinely unresolved fixed-β escape-to-infinity/zero-loss distinction, finite-temperature N=2, and quantitative metastability, rather than the externally established N>2 unbounded-orbit theorem.
