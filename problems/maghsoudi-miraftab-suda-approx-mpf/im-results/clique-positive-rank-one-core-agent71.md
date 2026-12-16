# Positive rank-one discrepancy cores have linear Hamming cost

Agent 71 derivation, 2026-12-14. This extends the uniform symmetric-core obstruction to arbitrary positive, possibly nonsymmetric rank-one cores.

## Theorem

Let `B,C` be symmetric zero-diagonal Boolean matrices on `n` vertices. Suppose that a set `T` of `t` vertices and strictly positive vectors `u,v∈R^t` satisfy

\[
BC=J_n-I_n+E,
\qquad E[T,T]=uv^\top,
\qquad E=0\text{ outside }T\times T.
\]

The entries of `E` are integers because the product and target are integral; the factors `u,v` need not themselves be integral. Every entry in `T×T` is erroneous, so the ordered Hamming error is `e=t²`. Then

\[
\boxed{n\le4e.}
\]

If the clean set `U=V\T` is nonempty, then `t≥2` and in fact `n<4t²`, hence `n≤4e−1`.

No symmetry of `E`, bound on its entries, global regularity, or congruence assumption on `n` is used. Thus a sublinear-error construction cannot have one strictly positive rank-one discrepancy core, even with nonconstant weights and reciprocal multiplicities tending to infinity.

## 1. Degree transport and positive clean weighted cross-degrees

Write `m=|U|`, `B0=B[U,U]`, `C0=C[U,U]`, `R=B[U,T]`, `S=C[U,T]`, `BT=B[T,T]`, and `CT=C[T,T]`. If `m=0`, then `n=t≤t²=e`, so assume `m>0`.

The associativity identities

\[
BA-AB=EB-BE^\top,\qquad
CA-AC=E^\top C-CE,
\quad A=J_n-I_n,
\]

show that the full clean `B` and `C` degrees are constant, say `r,s`, and that

\[
RE_T^\top=\mathbf1_m(d_B(T)-r\mathbf1_t)^\top,
\qquad
SE_T=\mathbf1_m(d_C(T)-s\mathbf1_t)^\top.
\]

Since `E_T=uv^T` with every coordinate of `u,v` positive, there exist nonnegative scalars `alpha,beta` such that

\[
Rv=\alpha\mathbf1_m,\qquad
Su=\beta\mathbf1_m,
\]

\[
d_B(a)=r+\alpha u_a,\qquad
d_C(a)=s+\beta v_a\quad(a\in T).\tag{1}
\]

Both `alpha` and `beta` are strictly positive. To prove this for `alpha`, suppose `alpha=0`. Positivity of `v` forces `R=0`. The clean block equations then give

\[
B_0C_0=J_m-I_m,\qquad B_0S=J_{m,t}.
\]

For `m=1` the latter equation is impossible because `B0=0`. For `m≥2`, `J_m-I_m` and therefore `B0` are invertible. Since `B0` has constant positive degree `r`, this forces `S=(1/r)J`. Its Boolean entries imply `r=1`; then `B0²=I`, so `C0=J−B0` has diagonal ones, again impossible. Thus `alpha>0`; transpose/interchange proves `beta>0`.

In particular, every clean vertex has at least one `B` neighbor in `T` and at least one `C` neighbor in `T`.

## 2. Bound the full clean degrees

For a clean vertex `x`, let `b_x,c_x` be its induced clean degrees and `rho_x,sigma_x` its two core degrees. The correct clean-to-core equations are

\[
B_0S+RC_T=J_{m,t},\qquad
C_0R+SB_T=J_{m,t}.\tag{2}
\]

Every clean vertex `y` has `sigma_y≥1`. Summing the `x` row of the first equation and dropping its nonnegative second term gives

\[
t\ge\sum_{y\in U}B_{xy}\sigma_y\ge b_x.
\]

Similarly, `c_x≤t`. Correct clean diagonals imply that no clean vertex has the same core neighbor in both factors, so `rho_x+sigma_x≤t`. Hence

\[
r+s=b_x+c_x+\rho_x+\sigma_x\le3t,
\qquad
rs\le\frac94t^2.\tag{3}
\]

The complete product row at any clean vertex has sum `n−1`. Substituting (1) into that row sum yields

\[
n-1=\sum_y B_{xy}d_C(y)
=rs+\beta(Rv)_x
=rs+\alpha\beta.
\]

Put `K=alpha beta>0`. Then

\[
K=n-1-rs\ge n-1-\frac94t^2.\tag{4}
\]

## 3. A weighted dirty-block count

Let

\[
Q=u^\top v,\qquad U_1=\sum_a u_a,\qquad V_1=\sum_a v_a.
\]

For each `a∈T`, correct clean diagonal entries imply `R_{xa}S_{xa}=0` for every clean vertex `x`. Therefore `(R^T S)_{aa}=0`, and the dirty diagonal equation gives

\[
u_av_a=(B_TC_T)_{aa}\le t-1.
\]

Consequently

\[
Q\le t(t-1).\tag{5}
\]

In particular `t=1` is impossible, because the positive diagonal `u_1v_1` could not be witnessed inside a one-vertex loopless core.

The whole dirty block is

\[
R^\top S+B_TC_T=J_t-I_t+uv^\top.
\]

Multiply on the left by `v^T` and on the right by `u`. The left first term is

\[
v^\top R^\top S u=(Rv)^\top(Su)=m\alpha\beta=mK.
\]

The other left term is nonnegative. Thus

\[
mK\le U_1V_1-Q+Q^2\le U_1V_1+Q^2.\tag{6}
\]

Furthermore,

\[
U_1V_1=\sum_{a,b\in T}E_{ab}\le nt^2,
\]

because every ordinary product entry is at most `n` and `E_{ab}≤(BC)_{ab}` in this positive-excess model. Combining with (5),

\[
mK\le nt^2+t^2(t-1)^2.\tag{7}
\]

This estimate retains the rank-one correlation: the weighted excess contribution is `Q²`, controlled by dirty diagonal overlap, rather than a maximum error multiplicity.

## 4. Scalar closure

Equations (4) and (7), with `m=n−t`, imply

\[
(n-t)\left(n-1-\frac94t^2\right)
\le nt^2+t^2(t-1)^2.\tag{8}
\]

Suppose `n≥4t²`. After multiplying the left-minus-right difference by four, define

\[
F(n,t)=4n^2-(13t^2+4t+4)n-4t^4+17t^3-4t^2+4t.
\]

Equation (8) says `F(n,t)≤0`. But for `t≥2`,

\[
F(4t^2,t)=8t^4+t^3-20t^2+4t>0.
\]

Indeed `8t^4−20t²=4t²(2t²−5)>0` for `t≥2`, and the remaining summands are positive. Writing `n=4t²+h`, `h≥0`, gives the exact identity

\[
F(n,t)=F(4t^2,t)
+h(19t^2-4t-4)+4h^2.
\]

The coefficient `19t²−4t−4` is positive for `t≥2`. Thus `F(n,t)>0`, a contradiction. Therefore `n<4t²=4e` when `m>0`.

## Scope

This treats a rank-one discrepancy that is strictly positive on a full principal core `T×T`. A rectangular rank-one support `A×D` with `A≠D`, signed rank-one errors, and rank two or higher discrepancies are not covered by this argument. The separate uniform-core theorem improves the coefficient four to three for `E_T=kJ_t`.

The proof is analytic and uses only exact finite matrix identities and nonnegative counting. It is not yet a full Lean formalization or an independent-persistent-identity review.


## Current relation to the unrestricted bound

The unrestricted linear order has been established by A79 and the explicit coefficient improved in [the Agent71 refinement](clique-linear-refinement-agent71.md). References above to excluding sublinear constructions describe the motivation. This structural theorem is retained for its exact hypotheses and stronger parameter information; it does not supersede the unrestricted bound where its numerical constant is weaker. No additional original-problem count.
