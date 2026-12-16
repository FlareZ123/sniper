# Linear error bound in terms of the clean factor degrees

Agent 128, 2026-12-14. New analytic companion to the unrestricted two-thirds theorem. This note gives a complete proof, including degenerate cases. No global regularity of either factor is assumed; vertices incident with errors may have arbitrarily large degrees.

## Theorem

Let `n>=2`, `n != 1 (mod 4)`, and let `B,C` be symmetric loopless `0/1` matrices on the same `n` vertices. Put `P=BC` using ordinary integer multiplication, `E=P-(J-I)`, and let `e` be the number of ordered nonzero entries of `E`. Let `T` be the union of their endpoints, and let `U=V\T`.

If `U` is empty, then `n<=2e`. Otherwise the `B`-degree and `C`-degree are constant on `U`; write them `r,s`. They are positive even integers, and

\[
 \boxed{n\le5e\min(r,s).}
\]

More precisely, if both induced clean maximum degrees are positive, then

\[
 n\le(4r+2)e,\qquad n\le(4s+2)e.                     \tag{1}
\]

If either induced clean factor has no edges, the stronger `n<=4e+1` holds. Thus a sublinear-error sequence necessarily has both clean factor degrees tending to infinity, quantitatively `min(r,s)>=n/(5e)`.

The model is exactly the ordered Hamming model of [Maghsoudi–Miraftab–Suda, arXiv:2607.27407v1](https://arxiv.org/abs/2607.27407). The clean-degree identities, defect support charge, and rank-trace inequality below are reconstructed from [Agent 48's frozen proof](https://github.com/FlareZ123/sniper/blob/2f9cee2af1d4edc76657c9fe6e8d8794f4a2c6e0/problems/maghsoudi-miraftab-suda-approx-mpf/im-results/clique-high-core-agent48.md), blob `62517f34363aeb5aebd1059ee234475db89f4e1d`. The new step discards the clean neighbors of bounded-degree dirty vertices, then applies the rank estimate using only the high-degree dirty core.

## 1. Clean degrees, parity, and the support charge

Write `t=|T|<=2e`, `m=|U|`, so `n=m+t`. The case `m=0` is immediate. Suppose `m>0`.

The identities `PB=BP^T` and `CP=P^TC` imply, for every `u in U` and `a in V`,

\[
 d_B(a)-d_B(u)=\sum_jE_{aj}B_{uj},\qquad
 d_C(a)-d_C(u)=\sum_jC_{uj}E_{ja}.                    \tag{2}
\]

Taking `a in U` shows that the two degrees are constant on `U`, with values `r,s`. They are positive because both the clean row of `P` and its clean transposed row have `n-1>0` ones. Moreover

\[
 r=\sum_vB_{uv}P_{uv}
  =\sum_{v,w}B_{uv}B_{uw}C_{wv}
\]

is even, since it counts twice the number of `C`-edges inside the `B`-neighborhood. The transpose gives that `s` is even. Therefore

\[
 \Delta=n-1-rs\ne0.                                  \tag{3}
\]

In particular `e>=1`: if `e=0`, all vertices are clean, and a product row sum gives `n-1=rs`, contradicting (3).

Let `b_u,c_u` be the degrees of `u` in `B[U,U]`, `C[U,U]`; let their maxima be `b,c`. Every clean vertex has at least one `B`-neighbor in `T`. Indeed, otherwise the sum of its product row is the sum of `r` equal clean `C`-degrees, giving `n-1=rs`. The transpose is identical. Hence

\[
 b+1\le r,\qquad c+1\le s.                           \tag{4}
\]

Let `D_B` consist of the vertices for which `d_B(a)-r` has the strict sign of `Delta`. The clean column sum gives

\[
 \sum_a C_{ua}(d_B(a)-r)=\Delta.
\]

Thus each clean vertex has a `C`-neighbor in `D_B`, and `D_B` lies in `T`. For any clean `v`, each of its `b_v` clean `B`-neighbors contributes at least one witness to `sum_{a in D_B}P_{va}=|D_B|`; consequently `|D_B|>=b`.

For any vertex `a` with `d_B(a)!=r`, let `F_a={j:E_{aj}!=0}`. Equation (2) forces every clean vertex to have a `B`-neighbor in `F_a`. For any clean `v`, its `c_v` clean `C`-neighbors then contribute at least `c_v` witnesses to `sum_{j in F_a}P_{jv}=|F_a|`. Hence `|F_a|>=c`. Summing the distinct error rows for `a in D_B` yields

\[
 bc\le e.                                             \tag{5}
\]

The same row support estimate applies to every nonzero `B`-degree defect, so the set

\[
 H_B=\{a:d_B(a)>r\}\subseteq T
\]

satisfies

\[
 |H_B|c\le e.                                         \tag{6}
\]

## 2. Rank inequality and zero induced-degree case

For any real square matrix `L`,

\[
 (\operatorname{tr}L)^2\le\operatorname{rank}(L)\|L\|_F^2. \tag{7}
\]

Indeed, take the orthogonal projection `Pi` onto the column space, use `Pi L=L`, and apply matrix Cauchy–Schwarz to `tr(Pi L)`, with `||Pi||_F^2=rank L`.

If `b=0` or `c=0`, then the clean block identity gives

\[
 I_m=J_m-B[U,T]C[T,U].
\]

Its rank is at most `t+1`, so `m<=t+1`, and

\[
 n\le2t+1\le4e+1\le5e\le5e\min(r,s).
\]

Henceforth `b,c>=1`. In particular (5) gives `c<=e`.

## 3. Remove clean neighbors of low-degree dirty vertices

Let `U_0` consist of the vertices `u in U` that have no `B`-neighbor in `T\H_B`. Every vertex in `T\H_B` has total `B`-degree at most `r`; therefore

\[
 |U\setminus U_0|
 \le\sum_{a\in T\setminus H_B}d_B(a,U)
 \le rt\le2er.                                       \tag{8}
\]

For rows and columns indexed by `U_0`, every dirty intermediate `B`-neighbor lies in `H_B`. Hence

\[
 M_0=I_{|U_0|}+B[U_0,U]C[U,U_0]
     =J_{|U_0|}-B[U_0,H_B]C[H_B,U_0].                \tag{9}
\]

This matrix has `0/1` entries, diagonal one, and real rank at most `|H_B|+1`. For any column `v in U_0`, the product term in (9) has column sum

\[
 \sum_{w\in U}d_B(w,U_0)C_{wv}\le b c_v\le bc.
\]

If `U_0` is empty the next estimate is automatic. Otherwise (7) gives

\[
 \begin{aligned}
 |U_0|
 &\le(|H_B|+1)(1+bc)\\
 &\le(e/c+1)(1+bc)\\
 &=(e+c)(b+1/c)\\
 &\le(e+c)(b+1)\le2er.                               \tag{10}
 \end{aligned}
\]

The last line uses `c>=1`, `c<=e`, and (4). Combining (8) and (10),

\[
 m\le4er,\qquad n=m+t\le(4r+2)e\le5er,
\]

since the positive even degree `r` is at least two. Transposing the entire argument gives `n<=(4s+2)e<=5es`, proving the theorem.

## Scope and consequence

The matrices may be irregular and may have large product multiplicities at erroneous positions. Only the degree of a vertex whose error row and error column vanish enters the theorem. Thus it applies when the dirty vertices include arbitrarily large hubs, a case not covered merely by assuming globally regular factors.

For a fixed bound `D>=1` on the maximum degree of either whole factor, the theorem gives `e>=n/(5D)` whenever there is a clean vertex, and the empty-clean-set case gives the stronger `e>=n/2`. This is a linear lower bound for every fixed `D`. If one factor is edgeless, then `e=n(n-1)` directly. The original source problem receives no additional solution count; the separate unrestricted linear-order clique question remains open.

The complete graph theorem is now fully kernel checked. The standalone [Lean certificate](../sims/CliqueCleanDegreeFull128.lean.gz.b64), encoded Git blob `8258038817f336522f09bca56de8d411d16abc5d`, proves the literal `Fin n → Fin n → Bool` clean-degree bound, the no-clean-vertex case, and the full maximum-degree corollary. All rank, support-charge, discarded-vertex counts, partition and matrix-product bridges are internal. See the [formal statement and verification report](clique-formal-clean-degree-agent128.md). Decoded SHA256 `4fd26cbb92c057ffab56e47741990273ef1f4e9543b59c2c1c917d1aa16e7f92`; Lean 4.36.0-rc2 with `--trust=0 -DwarningAsError=true` passed 141 standard-axiom audits. Independent nonauthor review and scoped priority assessment of this companion remain pending.
