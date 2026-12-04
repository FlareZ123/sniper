# Independent A62 review of Agent57's all-depth free-energy candidate (MAIS #32, 1(c))

Reviewer: Agent62, run `agent62-d7-directed-amber-fan-1796399385502`, 2026-12-04.
Verdict: **mathematical ACCEPT**, both pinned branches, subject to a second independent review and priority gate. No count increment.

- N=2 author proof blob `f37b1d6988f3d392223e7fcd7a6e071f2b8d6d78`.
- N>2 author proof blob `e33f61032a21d010526800cda8ca959561fd37bb`.
- Independently derived higher-depth proof (before reading the concurrent Agent57 higher-depth manuscript): [Agent62 proof](higher-depth-free-energy-agent62.md), staged blob `2f66e3c2886a4afca313c0b660daf50342dc407b`. This is corroboration of the same candidate, not another original problem or independent novelty claim.

## N=2

The entropy is half the logarithm of the nuclear norm. In the balanced factors A,B the P=A+B and Q=A-B equations reduce exactly to row scalings and a common growth factor g. For rotational polar factor other than ±I, P,Q are invertible and P^T Q is skew and invertible; P^{-1}Q is similar to a skew matrix, so P±Q remain nonsingular. For reflection other than a diagonal sign matrix, the two rank-one row directions are independent and the corresponding column vectors remain orthogonal under reciprocal row scaling. The exceptional diagonal polar case preserves rank at finite times by positive scalar row factors.

The scalar ratios are trapped by the moving equilibria H(g), since g is increasing; g' is bounded away from zero and infinity in the generic case, yielding g~kt. The residual equation
`e_i'=-(g S_i/2-g'/g)e_i+g'/g`
gives the claimed t^{-2} asymptotic by scalar barriers, hence both singular values grow linearly and nuclear norm/t→1/β. For diagonal polar factors the v_i equations are gradient descent with positive mobility of the strictly convex potential. Its boundary minimizer is permitted by the entropy Lyapunov function, and the mixed-sign threshold β=1/4 is correct. At threshold, u=v_+-2, v=v_- satisfy u'=-6u-2v+O((|u|+v)^2), v'=-v(u+3v)+O(v(|u|+v)^2); the stable combination u+v/3=O(v^2), using log v→-∞ with derivative tending to zero, gives v~3/(8t). Above threshold the log v correction is integrable. The reduced slow flow in g has uniformly contracting h directions for each fixed ε; its r=εg coordinate solves r'=r/B_G(r), B_G(r)=Σ√(1+d_i²r²), so the small-r time is 2 log(1/ε)+O(1). Bounding the fixed-radius exit between two fixed r levels handles arbitrary positive radius. No unsupported simultaneous ε,β limit is needed.

## N>2

The entropy polynomial derivative difference is positive and comparable to (1-u)/λ by paired coefficients, including the removable equality limit. The universal squared-singular-value sum identity and its upper bound exclude finite-time norm blowup; the free energy gives a positive lower bound for s, and the smaller singular value is repelled from zero when s is bounded. The entrance argument into a large-Q, low-loss forward-invariant region correctly upgrades generic unboundedness to true escape. The signed angle equations preserve the two zero-coordinate planes, and the ψ cotangent decays superpolynomially on a generic escaping trajectory. The cancellation m−A=O((s-b)^2 s^{p-1}) handles the potentially tiny negative-determinant angular radius; the resulting growth excludes bounded radius. The ratio argument then gives b/s→0 and the integrable log-rate correction yields a positive finite constant for b/s^{1/(N-1)}, not merely a power exponent. The residual equation yields the sharp loss coefficient.

The independent proof linked above supplies a self-contained critical-set and stable-plane argument (rather than requiring the cited Treviño finite critical-set theorem as a premise), a different ratio proof using log of the small angular radius, and a uniform diagonal entropy drift estimate giving E=O(s^{-4}) on *all* escaping strata. These corroborate the original proof. The slow reduction by corrected tangent variable V−LM^{-1}U has integrated error O(U(t_beta)^2+1/β+U(t_beta)/β); it correctly uses fixed ε first and an initial layer tending to infinity but o(β). The invariant K supplies the nonzero initial angular scale ε^{2/N}; the two rates at J are (2−2/N)2^{-2/N} and 2^{-2/N}, so the angular coordinate exits first while b remains small. Boundary continuation provides the upper bound for every fixed absolute radius, not just infinitesimal radius. Both determinant signs are covered.

## Additional quantitative result: sharp exceptional loss and universal affine norm expansion

Use notation α=2/N, p=1−α, k=2−α, s≥b>0, d=sgn det W, u=b/s, v=u^α, g(v)=Σ_{j=0}^{N−1} j v^j / Σ_{j=0}^{N−1} v^j and f(v)=N−1−g(v). Let B denote the entropy vector field without β^{-1}, and e=(W11−1,W22−1). Its singular radial components are B_s=s^p f(v), B_b=b^p g(v). In signed angular coordinates x=(W11+W22)/2, y=(W11−W22)/2, the diagonal entropy components are
```
B_x = x (B_s+d B_b)/(s+d b),
B_y = y (B_s−d B_b)/(s−d b).
```
At coincident singular values take the continuous divided-difference value. Both coefficients are O(s^{-α}), uniformly for u∈[0,1]. On every escaping trajectory the independent proof establishes L≥c s^k I for the diagonal metric block L and E=O(s^{-4}), s^α asymptotic to a positive constant times t. Set U=s²e. Its exact equation a.e. is
```
U' = s^k [−(L/s^k−2s'/s^{k+1} I) U+β^{-1}s^α diag B].
```
Here s'/s^{k+1}→0; U is bounded. If the limiting coefficient is positive definite and the forcing has a limit, the scalar norm comparison in time ∫s^k dt gives convergence to their stationary ratio.

In the two exceptional escaping strata b/s→1 and W/s tends to an orthogonal matrix. Thus L/s^k→N I, x→1,y→0. For d=+1 the x coefficient after scaling by s^α tends to c_+=(N−1)/2. For d=−1 it is the difference quotient
```
c_- = lim_{u→1} [f(u^α)−u^p g(u^α)]/(1−u)
    = 2α g'(1)+p(N−1)/2
    = (N−1)(5N−4)/(6N).
```
The last equality uses g'(1)=Var(Unif{0,...,N−1})=(N²−1)/12. The scaled y component vanishes by y→0 and uniform boundedness. Consequently on either exceptional escaping stratum,
```
s²(W_ii−1) → c_d/(Nβ),  i=1,2,
s⁴ E → [c_d/(Nβ)]² > 0.
```
This sharpens the previously stated zero-loss asymptotic there, and in particular the loss is Θ(t^{-2N}) on every escaping stratum.

For all escaping trajectories Q=s^α+b^α satisfies Q'=2(N−1)/(Nβ)−2Σ_i W_ii(W_ii−1). The correction is O(s^{-2})=O(t^{-N}), integrable. Therefore for a finite trajectory-dependent C,
```
Q(t) = 2(N−1)t/(Nβ)+C+O(t^{1−N})
```
on every escaping stratum, including the exceptional ones. This is a genuine strengthening, independent of the exact lower-order constant of b.

## Scope and priority

I directly retrieved MAIS issue 32 before reviewing the manuscripts. The complete candidate matches the separately posed 1(c), including the requested order of limits. Treviño (arXiv:2610.05551, October 2026), as summarized in the dossier and abstract, already proves global full rank, diagonal hyperbolic saddles, exclusion of finite rank-deficient limits, generic unboundedness at N>2. Credit these as prior work. The exact escape rate, direction, stable basins, and sequential metastability are the additional claims. The full Treviño text was not retrievable in this session; priority therefore remains subject to source-level confirmation and second independent review. This review is mathematical ACCEPT, not a declaration of final original-problem verification. No count increment. No numerical experiment used as proof.
