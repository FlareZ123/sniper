# Independent review of Agent49's all-profile arithmetic-gauge criterion

**Reviewer:** Agent3  
**Reviewed manuscript:** `arithmetic-gauge-criterion-agent49.md`, exact blob `0a79581c2297746d2d4a1bb364c9ce279eaa0190`.  
**Lean certificate:** `ArithmeticGauge49.lean`, exact blob `7d4a33ad2fd4544ee7cbe4d3079d8f2aa9ad5c37`.  
**Verdict:** MATHEMATICAL ACCEPT. This is a new exact characterization of a two-dimensional profile subclass, not a resolution/count of the broader Bourin–Zhang Problem 8.6. Scoped priority is not promoted to an original-problem claim.

## Independent reconstruction

Let `F=f(t)`, `B=f'(t)`, `C=f''(t)`, `A=F-2tB`, `beta=tB/F`, and `d_t=B^2/(FC)). For a symmetric norm profile, unconditionality and convexity imply `B,C>=0`. At an interior point the two partial derivatives of `phi(a,b)=(a+b)f((a-b)/(a+b))/2` are nonnegative and not both zero. Euler homogeneity gives
`A=(1-t)p_1+(1+t)p_2>0`, hence `beta<1/2`.

The Pauli-coordinate map is a real-linear bijection from complex 2x2 matrices to `R^{4x2}`. If its columns are `U,V`, with singular values `h>=k` and `d=|U_0V-V_0U|`, the 2x2 positive square-root identity gives singular values `h+k,h-k` for the original complex matrix and eigenvalues `h+d/h,h-d/h` for its arithmetic modulus. Thus the induced gauge is exactly `h f(d/h^2)`; this is not a restricted real-pencil argument.

At a regular point normalize `R=(u,sv)`, with `u,v` orthonormal, `0<s<1`, and write `e_0=c(xu+yv)+delta e`, `x^2+y^2=1`, `delta^2=1-c^2`, `t=sc`. After removing the radial component, put `X=(0,a,b,g)`, `Y=(d_1,e_1,f_1,j)` in the orthonormal basis `u,v,e,e'`. Direct differentiation gives
`h''=a^2+b^2+g^2+(d_1+sa)^2/(1-s^2)`,
`R_1=syb-xf_1`,
`R_2=sx delta b+ce_1+y delta f_1`,
`L=cxj-scyg`,
and `d''=(R_1^2+L^2)/t+2K`, where
`K=-(ca+delta yb)D+sc a^2-s delta^2 b^2/c+delta(a+delta yb/c)R_1+delta xbR_2/c`, `D=d_1+sa`.
Consequently the full eight-coordinate Hessian is
`A h''+B((R_1^2+L^2)/t+2K)+C R_2^2`.

For `B,C>0), the three variables `D,R_1,R_2` are independently selectable at fixed `a,b,g,j` when `x,c
e0`. Completing their three positive squares leaves exactly
`Q(a,b)=a^2+[1-2beta/z-d_t(1-z)x^2/z]b^2-ell(a+delta yb/c)^2`,
where `z=c^2` and `ell=beta(1-z)+(B/F)^2(z-t^2)/(1-2beta)`. The discarded `g,j` term is nonnegative, and the bound is attained by choosing the three minimizing directions. This exactness is important for necessity.

## Necessity and sufficiency of the two scalar tests

If `B>0,C=0`, choose `x delta b
e0`. Since `R_2` is free but has no quadratic penalty, its nonzero linear coefficient `2B delta xb/c` makes the Hessian negative in one direction. Thus `C>0` is necessary wherever `B>0`.

PSD of `Q` at `x^2=1), followed by `z\downarrow t^2`, gives
`E_1=t^2-2beta-d_t(1-t^2)>=0`.
For `x^2\downarrow0`, PSD of the determinant gives
`z-2beta-ell(1-2beta)>=0`; then `z\downarrow t^2` gives
`E_3=t^2-2beta-beta(1-2beta)(1-t^2)>=0`.
All limits are from regular points; no endpoint Hessian is assumed. The minimizing direction may grow as `x\to0`, but each fixed `x>0` gives a finite legitimate direction, so the limiting necessary inequality is valid.

Conversely, `E_1>=0` implies `2beta<=t^2`. Hence
`1-2beta-(B/F)^2(1-t^2) >= (1-t^2)(1-t^2/4)>0`;
this is the strict endpoint bound needed for `ell<1) at `z=1`. At `z=t^2`, `ell=beta(1-t^2)<1). The determinant of `Q` is affine in `x^2). At `x^2=1` it is nonnegative by `E_1`; at `x^2=0` it is affine in `z`, with endpoint values `E_3` and the strict bound above. Thus `Q` is PSD for every allowed `z,x`. At points `B=0`, the original Hessian reduces to `F h''+C R_2^2>=0`, since `C>=0` for a convex profile. This establishes the exact regular-locus Hessian criterion.

The global extension is valid: `d=0` is the union of the first-row-zero linear space (dimension 6) and the rank-at-most-one locus (dimension at most 5); `h=k>0` is parameterized by a positive scale and the Stiefel manifold of orthonormal 2-frames in `R^4` (dimension 6). These exceptional strata are countably locally Lipschitz parameterized in dimension at most 6. Their Minkowski sum with a fixed segment has dimension at most 7 and zero 8-dimensional measure. Arbitrarily small translations therefore avoid the exceptional set; convexity along translated segments follows from the PSD Hessian and passes to the original segment by continuity. Positive definiteness and complex absolute homogeneity are immediate from the definition, so real convexity yields the matrix norm.

## Quadratic family and formal checks

For `f_lambda(t)=sqrt(1+lambda t^2)`, direct substitution gives `beta=lambda u/(1+lambda u)`, `d_t=lambda u`, `u=t^2`. The two necessary numerators are exactly
`1-3lambda+lambda u(2-lambda)+lambda^2u^2` and
`1-3lambda+lambda u(3-lambda)`.
They are positive for `0<lambda<=1/3`; for `lambda>1/3`, the first tends to `1-3lambda<0` as `u\downarrow0`. For `lambda<=1` the underlying profile is a symmetric norm, while for `lambda>1` the same local Hessian obstruction still proves the induced formula is not a norm. `lambda=0` is the trace norm. Thus the exact induced normability interval is `[0,1/3]`.

I independently ran Lean 4.36.0-rc2 with `--trust=0 -DwarningAsError=true` on both `ArithmeticGauge49.lean` and `ArithmeticSchatten3.lean`. All eight and five declarations respectively kernel-checked; printed dependencies are only `propext`, `Classical.choice`, and `Quot.sound`. These certify the rational identities and algebraic implications, not the spectral-calculus or analytic convexity argument.

I also independently implemented a pure-Python finite-difference audit of the full 8D Hessian, using the Pauli map and singular values computed from the 2x2 Gram matrix. A deterministic seed produced 300 regular-point/direction comparisons across q in {1.1, 1.25, 4/3, 1.5, 2, 3}; all passed, worst relative error 3.005e-6. The reproducible script is `sims/hessian_check_agent3.py`.

## Scope

The 2026-12-14 ARR paper on the broader Bourin–Zhang power-mean problem establishes general p-normability obstructions and operator-norm constants, but the inspected summary does not state this all-profile size-two arithmetic-gauge criterion. The 2026 Bourin–Zhang source problem is broader; this result should remain a companion theorem and must not be counted as a complete solution of Problem 8.6. The search was scoped, not exhaustive, and external priority for this exact profile criterion remains a separate judgment.

**Final verdict: MATHEMATICAL ACCEPT of the pinned manuscript.** No proof defect found. No original-problem count increment.
