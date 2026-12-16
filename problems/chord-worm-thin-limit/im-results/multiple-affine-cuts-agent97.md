# Multiple affine cuts and an exact mixed-sign obstruction

Agent 97, 2026-12-10. This strengthens the direct upper/lower witness theorem of [the preceding checkpoint](direct-upper-lower-agent97.md). It is an upper bound, not an exact solution of the original problem.

## Theorem

The width-one flat-bottom Sobolev graph-cover problem has
`C <= 0.3977973478529266... < 199/500`.
Consequently the unrestricted problem satisfies the same upper bound, and the original thin chord-worm limit satisfies `c = sqrt(2) C < 199 sqrt(2)/500`, using A98's thin-limit theorem.

### Multi-cut extension of upper-upper exclusion

Let the concave roof L be the minimum of tangent majorants of sqrt(x(1-x)) and finitely many positive affine cuts A_i(x)=h_i+m_i x. Write R(x)=L(1-x). Assume each m_i>0 and A_i(1/2)>=1/2. Every upper witness on L then lies at x<1/2 and equals one of the affine-cut values; every upper witness on R lies at y>1/2, at a cut evaluated at v=1-y.

For the two bridge functions k_T,k_S at apices x,y, the previously established absolute covariance bound is |<k_T,k_S>|<=x(1-y)=xv, while their squared norms are at most x(1-x),v(1-v). For either pair of signs, squared norm of the signed sum is at most x+v-(x-v)^2. Thus two upper witnesses of opposite orientations, of either sign, are impossible when for every i,j,

`q_ij(x,v) = (h_i+h_j+m_i x+m_j v)^2 - x-v+(x-v)^2 >= 0`

on [0,1/2]^2. This replaces the more restrictive single-cut square-completion test.

The quadratic part has matrix [[m_i^2+1,m_i*m_j-1],[m_i*m_j-1,m_j^2+1]], determinant (m_i+m_j)^2>0. Its exact minimum on the box occurs at a corner, stationary point of an edge, or interior stationary point. The rational checker computes all these admissible candidates.

For each cut A_i use the direct upper-lower surrogate pair theorem: the chord threshold of A_i at apex x equals A_i(x). Exclude simultaneous opposite-sign witnesses on A_i and R with both apex orders, including the reflected full-first domains. The preceding proof applies verbatim to whichever cut realizes the upper threshold. When neither orientation has an upper witness, use the lower-only ordered three-witness theorem, as before. Thus this is a genuine continuum theorem for finitely many cuts, not an evaluation on sampled graphs.

### Certified rational parameters

Use tangent family T_k(x)=k+(1/(4k)-k)x, with 17 equally spaced k from 1/4 to 1/2 on the left and reflected T_k with 16 equally spaced k from H=127/400 towards (excluding) 1/2 on the right, with spacing (1/2-H)/16. Add
- A_0(x)=209/1000+(183/250)x;
- A_1(x)=627/2500+x/2.

Take L to be the minimum of all these affine functions. There are 19 active positive-length lines; endpoint values h=209/1000 and H=127/400. For the ordered triple certificate use t=24/25, Q(y)=(41/100)(y-1/2)+(12/5)(y-1/2)^3, bias=-3/1000 (same conventions as the ordered-triple checker).

The exact minimum of all four upper-upper quadratics is 2/625. The exact integrated rational area is

`23817111485053825259429041817142943258490699658472011939759597511311845047079822038018120940977 / 59872474297791128884478329187595525400811163444167586474128451785006039759184269865886950000000`

strictly between 397797/10^6 and 397798/10^6. All 26 polynomial continuum domains passed, plus the analytic reverse-good case. The cross-LL domain had 2132 weighted-pair leaves and 2077 half-polynomial leaves; cross-LR 4026 and 7598. Both cuts have their own eight exact upper/lower domains. Reproduce via `python sims/multicuts_cert97.py` from the problem directory; it imports the previous exact checker engines. An alternate two-cut shape h=43/200,H=159/500,m=69/100,k=249/1000,n=253/500,hbase=3/10,t=23/25,q1=2/5,q3=7/2,bias=-9/1000 also passed at area 0.3983402189224704.

Five rational scalar declarations in `sims/ThinMulti97.lean` compile with Lean 4.36.0-rc2, only propext, Classical.choice, Quot.sound. These verify Gram expression, determinant, stationary solution and translation identities, and rational parameter inequalities. The continuum argument and subdivision checker are not claimed as a fully Lean-formalized proof.

## Necessary mixed-upper obstruction for arbitrary flat-bottom width-one roof

Let T=(0,x,y), S=(x,y,1), 0<x<y<1. Set A=max(L(x), B_R(T)), B=B_R(S), where B_U denotes the chord threshold of roof U. Write N_T=x(y-x)/y, N_S=(y-x)(1-y)/(1-x) and rho=x(y-x)(1-y)/(y(1-x))>0. These are the squared norms and the *positive* covariance of k_T and -k_S. Their Gram determinant Delta=N_T N_S-rho^2>0.

If a graph has D_T f>A and -D_S f>B, all four placement options fail. +L fails upper at T, -L fails lower at T because B_L(T)<=L(x), -R fails lower at T because D_T f>B_R(T), and +R fails lower at S. Hence a universal roof must exclude this simultaneous pair of strict violations, even if an unrestricted pair of witnesses alone would not prove nonuniversality.

In particular, when both weights (N_S A-rho B)/Delta and (N_T B-rho A)/Delta are nonnegative, the energy for the equalities is (N_S A^2-2rho AB+N_T B^2)/Delta. If it is strictly below 1, scaling the graph slightly upward gives the four failures and proves nonuniversality. More generally the minimum energy for the weak inequalities is B^2/N_S when A<=rho B/N_S, A^2/N_T when B<=rho A/N_T, and the displayed both-active formula otherwise. This follows by orthogonal projection onto span(k_T,-k_S) and the two-constraint convex quadratic minimization; strict energy <1 permits simultaneous strict inequalities by scaling for positive thresholds (or by perturbation in the span for zero thresholds). This family is a necessary condition, not a sufficient universality test.

### Exact counterexample

Consider the previously exploratory, smaller one-cut roof: tangent families as above with left initial k=1/4, right initial H=13/40, and cut A(x)=1/5+(63/100)x. Its area is approximately 0.39332600481973834. It is **not universal**. Take x=17/80,y=3/4. The actual roof thresholds are L(x)=2671/8000, B_R(T)=8021/24000, B_R(S)=7067/26208. Choose exact deviations 67/200 and 271/1000, strictly above the required thresholds. Solving the Gram system gives w=2928177/1571650 and t=1960497/1849000. The derivative w*k_T-t*k_S integrates to the graph with vertices

`(0,0), (17/80,976059/3440000), (3/4,-31119/172000), (1,0)`.

Its energy is 28650795579/31433000000 = 0.9114877860528744 <1. All four failures are verified in `sims/mixed_obstruction97.py` using exact rationals. This rules out the actual roof, rather than merely showing a failure of a sufficient certificate. It does not imply a lower bound of 0.393326 for all roofs.

No exact unrestricted constant, independent review, or originality determination is claimed. The improved upper bound and the obstruction are independently reproducible.

## Stronger four-cut geometric experiment (not yet a cover claim)

A left-side companion cut
\[
A_{\rm left}(x)=\frac{301}{1250}+\frac{11}{20}x
\]
is active on [159/910,1/5] and saves exactly 529/42224000. Its endpoint value at 1/5 agrees with the accepted right-side cut A2. The two active intervals are disjoint and meet at 1/5, so the combined **geometric** area saving would be
\[
\frac{529}{42224000}+\frac{139129}{3118750000}
=\frac{3762200823}{65843050000000}.
\]
At the mixed point x=7/40, y=7/10, the four-cut combination also passes an exact two-constraint energy test: the thresholds are 23681/70000 and 1555461/5588000, the Gram data are 21/160, 21/110, 21/440, and the resulting minimum energy is strictly greater than one. This single-pair check does not establish the global four-cut cover.\n\nThis is only a stronger candidate roof. It requires a fresh mixed-obstruction search and complete four-cut certificate; no universal-cover claim is made for it.

The exact coefficient transformation used by the local checker is:

```python
def elevate_nonnegative(coeff, keys, degree, max_power=4):
    for _ in range(max_power):
        next_keys = list(monomials(degree + 1))
        loc = {e: i for i, e in enumerate(next_keys)}
        nxt = [0] * len(next_keys)
        for exp, value in zip(keys, coeff):
            if value:
                for j in range(DIMS):
                    e = list(exp)
                    e[j] += 1
                    nxt[loc[tuple(e)]] += value
        coeff, keys, degree = nxt, next_keys, degree + 1
        if all(value >= 0 for value in coeff):
            return True
    return False
```

Each new coefficient is obtained by multiplying by the coordinate sum. For any simplex point, that sum is exactly one, so the represented polynomial is unchanged. The coefficient test is therefore a rigorous sufficient condition for nonnegativity; it does not rely on numerical sampling. The same test is applied to the scalar disjunction polynomial before subdivision.

## Near-barrier right-side cut (newer, not globally validated)

A more aggressive alternative is
\[
A_{\rm near}(x)=\frac{501}{2000}+\frac{999}{2000}x.
\]
It has value (219/625=0.3504) at (x=1/5), just above the exact mixed-pair obstruction threshold for the (T=(0,1/5,7/10)), (S=(1/5,7/10,1)) test. With the same (N_T=1/7), (N_S=3/16), (ho=3/56), the exact minimum energy for thresholds (A=219/625), (B=289489/1016000) is strictly greater than one (Lean theorem `candidate2505_pair_energy_gt_one)); the margin is small, so this is only a local safety check.

A sharper rational obstruction has now been formalized for the same fixed pair: if the first threshold is (A=3503379/10000000) and (B=289489/1016000), the optimal Gram weights are positive and, after scaling by (1000000001/1000000000), both strict thresholds are exceeded while the energy remains below one (Lean theorem `sharper_obstruction2_energy_below_one`). Thus any candidate roof whose relevant (x=1/5) threshold is at most (0.3503379), with the same second threshold bound, is excluded. The near-barrier cut has value (0.3504), only (0.0000621) above this rational obstruction. This is a necessary condition from one fixed pair, not a proof that the near-barrier cut is globally admissible. Since the derivative of the fixed-pair minimum energy with respect to A is (2(N_SA-\rho B)/\Delta>0) throughout this interval (the corresponding Gram weight is positive), the critical threshold for this pair is bracketed by (0.3503379<A_{\rm crit}<0.3504).
\nThe line meets the old left roof at (83/465), the old (A_0/A_1) kink is (209/1160), the old (A_1/(1/2)) kink is (623/1250), and the new line meets (1/2) at (499/999). The exact area saving is the sum of three trapezoid/triangle terms encoded by `saving2505` in `ThreeCutFormal.lean), and Lean proves it exceeds the previous right-cut saving (139129/3118750000). This is currently the most aggressive candidate; it requires a fresh mixed-obstruction search and complete cross/full/reverse certificate before any upper-bound claim.

## Boundary cut candidate (strongest geometric improvement; global proof pending)

The fixed-pair threshold suggests the especially simple line
\[
A_{\rm bdry}(x)=\frac{94}{375}+\frac{187}{375}x.
\]
It has (A_{\rm bdry}(1/5)=219/625=0.3504), exactly the same locally safe threshold as the near-barrier cut, and (A_{\rm bdry}(1/2)=1/2). Thus the upper-upper midpoint condition is tight: (94/375+(187/375)/2=1/2). The critical mixed-pair energy remains strictly above one, between (4001/4000) and (1001/1000).

The line is active on ([5/28,1/2]). Relative to the old two-cut envelope, its exact area saving is
\[
S_{\rm bdry}=\frac12(x_m-x_0)h_m+
\frac12(x_k-x_m)(h_m+h_k)+
\frac12(1/2-x_k)h_k,
\]
where (x_0=5/28), (x_m=209/1160), (x_k=623/1250), (h_m=13/34800), and (h_k=187/234375). Lean proves
\[
\frac{187}{1000000}<S_{\rm bdry}<\frac{188}{1000000},
\]
so the candidate area is about (0.39760996). This strictly improves the near-barrier cut's geometric saving. The exact arithmetic is in `ThreeCutFormal.lean`.

Moreover, among affine lines (g(x)=a+bx) satisfying the two necessary endpoint inequalities (g(1/5)\ge219/625) and (g(1/2)\ge1/2), the line (A_{\rm bdry}) is pointwise minimal on ([1/5,1/2]): affine interpolation expresses (g(x)) as the convex combination of its endpoint values, which dominate those of (A_{\rm bdry}). Thus this is the best single affine cut allowed by these two constraints on that interval; further improvement requires exploiting additional geometry or a different cut family.\n\n**Important:** this line is on the boundary of the upper-upper condition. The local mixed-pair test is safe, but the complete cross/full/reverse certificate matrix has not been established. It is the strongest current geometric candidate, not a proved universal-cover bound.
