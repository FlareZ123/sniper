# Unrestricted clique Hamming lower bound with exponent two thirds

Agent 128, 2026-12-14. Author-level analytic companion, with independent review and scoped priority assessment requested. This strengthens Agent 48's unrestricted exponent `5/8` to `2/3`. It does not claim another solution of the original unparameterized question, which is already counted once, and it does not settle the remaining linear-order question.

## Theorem and exact error model

Let `n >= 2`, with `n` not congruent to `1` modulo `4`. Let `B,C` be arbitrary symmetric, loopless `0/1` matrices of order `n`. All products below are ordinary integer matrix products. Put

\[
 A=J_n-I_n,\qquad P=BC,\qquad E=P-A,
 \qquad e=|\{(i,j):E_{ij}\ne0\}|.
\]

Errors are **ordered positions**, not their magnitudes. No commutativity, symmetry of `BC`, bounded multiplicity, regularity, or edge-disjointness of the factors is assumed.

**Theorem.** Every such pair satisfies

\[
 \boxed{n^2\le10000e^3.}
\]

Consequently, if `d(K_n)` denotes the minimum ordered Hamming error over these pairs and `delta(K_n)=d(K_n)/n^2`, then

\[
 d(K_n)\ge (n/100)^{2/3},\qquad
 \delta(K_n)\ge100^{-2/3}n^{-4/3}.
\]

The original error model is that of Maghsoudi–Miraftab–Suda, [arXiv:2607.27407v1](https://arxiv.org/abs/2607.27407). The clean-degree identities, degree-defect support charge, first rank bound, and diagonal cancellation below are reconstructed from [Agent 48's exact manuscript](https://github.com/FlareZ123/sniper/blob/2f9cee2af1d4edc76657c9fe6e8d8794f4a2c6e0/problems/maghsoudi-miraftab-suda-approx-mpf/im-results/clique-high-core-agent48.md), blob `62517f34363aeb5aebd1059ee234475db89f4e1d`. They are included to make the strengthened argument self-contained. The new step retains the rank control obtained by deleting the union of both high-degree sets, while weighting only the genuinely high-degree vertices for one factor. The vertices added from the other high-degree set have bounded total weight, and hence need not contribute to the main baseline term.

## 1. Clean degrees and the error support charge

Let `T` be the set of endpoints of all nonzero entries of `E`, let `U=V\T`, and write

\[
 t=|T|\le2e,\qquad m=|U|,\qquad n=m+t.
\]

Every row and column of `E` indexed by `U` vanishes. If `e=0`, the following clean-degree argument applies to every vertex and gives `n=1 mod 4`, a contradiction. Thus `e>=1`. If `m=0`, the asserted bound follows from `n<=2e`. Assume henceforth that `m>0`.

The identities `PB=BP^T` and `CP=P^TC` give, for every `u in U` and every `a in V`,

\[
 d_B(a)-d_B(u)=\sum_j E_{aj}B_{uj},\qquad
 d_C(a)-d_C(u)=\sum_j C_{uj}E_{ja}.                    \tag{1}
\]

For example, the `(u,a)` entry of `PB=BP^T`, followed by `A=J-I`, gives the first identity. Since the relevant rows or columns of `E` vanish when `a in U`, the two degrees are constant on `U`; write them `r,s`. They are positive: a clean product row and its transposed row each contain `n-1>0` ones.

Both `r` and `s` are even. For instance, for clean `u`,

\[
 r=\sum_v B_{uv}P_{uv}
   =\sum_{v,w}B_{uv}B_{uw}C_{wv},
\]

which counts twice the number of `C`-edges inside the `B`-neighborhood of `u`. The corresponding transposed argument gives the parity of `s`. Therefore

\[
 \Delta=n-1-rs\ne0.                                  \tag{2}
\]

Write `B_0=B[U,U]`, `C_0=C[U,U]`, and

\[
 b_u=d_{B_0}(u),\quad c_u=d_{C_0}(u),\quad
 b=\max_{u\in U}b_u,\quad c=\max_{u\in U}c_u,\quad p=bc.
\]

Let `D_B` consist of the vertices for which `d_B(a)-r` has the strict sign of `Delta`. By a clean column sum,

\[
 \sum_a C_{ua}(d_B(a)-r)=\Delta
 \qquad(u\in U).
\]

Thus every clean vertex has a `C`-neighbor in `D_B`, and `D_B` lies in `T`. For fixed `v in U`, each of its `b_v` neighbors in `B_0` contributes at least one witness to `sum_{a in D_B}P_{va}`. All these product entries are clean and equal to one, so `|D_B|>=b_v`; hence `|D_B|>=b`.

For any vertex `a` with `d_B(a) != r`, let `F_a={j:E_{aj}!=0}`. Equation (1) shows that every clean vertex has a `B`-neighbor in `F_a`, and `F_a` lies in `T`. For fixed `v in U`, each of its `c_v` neighbors in `C_0` contributes a witness to `sum_{j in F_a}P_{jv}=|F_a|`. Therefore `|F_a|>=c`. Summing the disjoint error rows indexed by `D_B` gives

\[
 p=bc\le e.                                           \tag{3}
\]

This row support argument applies to **every nonzero `B`-degree defect**, not only to the sign-selected set. The transposed argument applies to every nonzero `C`-degree defect. Consequently, with

\[
 H_B=\{a:d_B(a)>r\},\qquad H_C=\{a:d_C(a)>s\},
\]

one has, whenever `b,c>0`,

\[
 H_B,H_C\subseteq T,\qquad
 |H_B|\le e/c,\qquad |H_C|\le e/b.                    \tag{4}
\]

## 2. Two bounds inherited from the clean block

Put `R=B[U,T]` and `S=C[U,T]`. The clean block identity implies

\[
 M=I_m+B_0C_0=J_m-RS^T.
\]

The matrix `M` has `0/1` entries, diagonal one, and real rank at most `t+1`. The sum of any column of `B_0C_0` is at most `bc`: symmetry of `B_0` bounds each of its column degrees by `b`, and the corresponding `C_0` column degree is at most `c`.

We use the elementary rank-trace inequality

\[
 (\operatorname{tr}L)^2\le\operatorname{rank}(L)\|L\|_F^2. \tag{5}
\]

To prove it for an arbitrary real square matrix, let `Pi` be the orthogonal projection onto its column space. Since `Pi L=L`, one has `tr L=tr(Pi L)`, and matrix Cauchy–Schwarz gives (5) with `||Pi||_F^2=rank L`.

It follows that

\[
 m\le(t+1)(1+p).
\]

If `p=0`, then `M=I_m`, so `m<=t+1<=2e+1`; this case already satisfies the theorem. Henceforth `b,c>=1`. Using `e>=1` and (3),

\[
 m\le6ep.                                            \tag{6}
\]

For completeness, the useful total-degree bound follows from an exact block cancellation. Let `F=E[T,T]`, `B_T=B[T,T]`, `C_T=C[T,T]`, and put

\[
 H=C_0B_0,\qquad D=SR^T=J_m-I_m-H.
\]

Equation (1) and the clean row sums give

\[
 SF R^T=\Delta J_m,\qquad
 F=R^TS+B_TC_T-J_t+I_t.
\]

For `x_u=r-b_u` and `z_u=s-c_u`, the diagonal of their product is

\[
 \Delta=(D^2)_{uu}+(SB_TC_TR^T)_{uu}-x_uz_u,
\]

because the `I_t` contribution is `(SR^T)_{uu}=0`. Also

\[
 (D^2)_{uu}=m-1-\sum_vH_{uv}-\sum_vH_{vu}
                       +\sum_vH_{uv}H_{vu}.
\]

The last sum and the `B_TC_T` term are nonnegative. The `H` row and column sums are bounded respectively by `b c_u` and `c b_u`. Substitution of `Delta=n-1-rs` therefore gives

\[
 t\ge(r-b)c_u+(s-c)b_u-b_uc_u.                        \tag{7}
\]

At a vertex with `b_u=b`, use `r>=b` and `c_u<=c` in (7) to obtain `t>=b(s-2c)`. The transpose gives the other bound. Thus

\[
 s\le2c+t/b\le4e/b,\qquad
 r\le2b+t/c\le4e/c,\qquad
 q=rs\le4p+4t+t^2/p\le16e^2/p.                     \tag{8}
\]

## 3. Delete both high-degree sets, but weight only one

Interchange `B,C` if necessary, which transposes `P` and leaves `e` unchanged, so that

\[
 1\le b\le c,\qquad p=bc\le e.
\]

Let

\[
 H_* =H_B\cup H_C,\quad h=|H_*|,\quad
 h_B=|H_B|,\quad W=V\setminus H_*,\quad k=h+1.
\]

Every vertex in `W` has `B`-degree at most `r` and `C`-degree at most `s`. For `u in U`, define

\[
 x_u=\sum_{a\in H_*}B_{ua},\quad
 b'_u=r-x_u=\sum_{w\in W}B_{uw},\quad
 c'_u=\sum_{w\in W}C_{uw}.
\]

The compressed matrix

\[
 N=I_m+B[U,W]C[W,U]=J_m-B[U,H_*]C[H_*,U]
\]

has `0/1` entries, diagonal one, and rank at most `k`. If `g_v` is its column sum, then

\[
 1\le g_v\le1+r c'_v,\qquad
 \sum_{u,v}N_{uv}\le m(1+q).                          \tag{9}
\]

Applying (5) to `N diag(1/g_v)` gives the harmonic rank inequality

\[
 \sum_v\frac1{1+r c'_v}\le\sum_v\frac1{g_v}\le k.      \tag{10}
\]

Indeed, both its trace and its squared Frobenius norm equal `sum_v 1/g_v`; that sum is positive, so cancellation is legitimate.

Write `X=sum_u x_u` and `z=X/(rm)`. We first establish the same lower bound on the total removed weight used in Agent 48's proof. For `a in H_*`, let `epsilon_a` count errors at positions `(w,a)` with `w in W`. Since `d_B(w)<=r`,

\[
 \sum_v b'_v C_{va}\le\sum_{w\in W}P_{wa}
                  \le |W|+r\epsilon_a.
\]

Multiply by `B_{ua}` and sum. Using `1-N=B[U,H_*]C[H_*,U]`, `sum_a epsilon_a<=e`, and `sum_u B_{ua}<=m`, one obtains

\[
 \sum_{u,v}(1-N_{uv})b'_v\le |W|X+rme.
\]

On the other hand, (9) bounds the left side below by `m(rm-X)-rm(1+q)`. Dividing by the positive number `rm` yields

\[
 m\le(m+n-h)z+e+1+q.                                \tag{11}
\]

Now use only the genuinely high `B`-degree vertices as weights:

\[
 y_u=\sum_{a\in H_B}B_{ua},\qquad
 Y=\sum_u y_u,\qquad z_B=Y/(rm).
\]

Every vertex in `H_C\setminus H_B` has total `B`-degree at most `r`. Consequently the weight discarded from `X` is bounded by

\[
 X-Y=\sum_{a\in H_C\setminus H_B}d_B(a,U)
       \le r|H_C\setminus H_B|\le re/b\le re.          \tag{12}
\]

Weighted Cauchy–Schwarz and (10), using `0<=y_u<=r`, imply

\[
 \begin{aligned}
 Y^2
 &\le\left(\sum_u\frac{y_u}{1+r c'_u}\right)
       \left(\sum_u y_u(1+r c'_u)\right)\\
 &\le rk\left(Y+r\sum_u y_uc'_u\right).
 \end{aligned}
\]

The crucial improvement is that the baseline term now involves only `h_B`, although the rank still uses the union:

\[
 \sum_u y_uc'_u
 \le\sum_{a\in H_B,w\in W}P_{aw}
 \le h_B|W|+es.                                      \tag{13}
\]

Here `H_B` and `W` are disjoint, so all baseline entries are one. At any erroneous position `(a,w)` in this rectangle, `P_{aw}<=d_C(w)<=s`, since `W` excludes `H_C`. There are at most `e` such positions. Dividing the preceding Cauchy–Schwarz bound by `r^2` gives

\[
 m^2z_B^2\le k\bigl(mz_B+h_B(n-h)+es\bigr).           \tag{14}
\]

This one-sided weighting of the union compression is the new ingredient.

## 4. All cases and the cubic error bound

If `m<=2(e+1+q)`, then (8), `1<=p<=e`, and `e>=1` imply

\[
 m\le36e^2/p.
\]

Multiply by (6) to obtain `m^2<=216e^3`.

Suppose instead that `m>2(e+1+q)`. If `m<=12e`, then `m^2<=144e^3`. We may therefore assume both

\[
 m>2(e+1+q),\qquad m>12e.                             \tag{15}
\]

Since `t<=2e`, one has `n<=2m`. Equation (11) gives `z>=1/6`, and (12) then gives

\[
 z_B\ge z-e/m>1/12.
\]

As `z_B<=1`, (14) implies

\[
 m^2\le144k\bigl((1+2h_B)m+es\bigr).                 \tag{16}
\]

By (4), (8), and `1<=b<=c<=e`,

\[
 k\le1+e/c+e/b\le3e/b,\quad
 1+2h_B\le1+2e/c\le3e/c,\quad s\le4e/b.
\]

Therefore (16) gives

\[
 m^2\le1296\frac{e^2m}{p}
            +1728\frac{e^3}{b^2}
       \le7776e^3+1728e^3
       =9504e^3,                                      \tag{17}
\]

where the last line uses (6) and `b>=1`. No one-sided high-core bound and no fractional-exponent optimization are needed.

The previously separated cases also satisfy (17): `m=0` is trivial; if `p=0`, then `m<=2e+1<=3e`; the two cases before (15) have stronger bounds. Thus (17) holds universally, with `e>=1` and `t<=2e`.

To conclude using integer polynomial inequalities alone, observe

\[
 49(m+t)^2\le50m^2+2450t^2,
\]

because the difference of the right side and the left side is `(m-49t)^2`. Since `e^2<=e^3`,

\[
 49n^2\le (50\cdot9504+2450\cdot4)e^3
          =485000e^3\le490000e^3.
\]

Division by `49` proves `n^2<=10000e^3`.

## 5. Evidence, limitations, and next question

This is an analytic proof for every permitted order and every permitted pair of factor matrices. It is not a finite numerical inference. The new estimate follows from the literal ordered discrepancy count and tolerates arbitrarily large positive product entries on erroneous positions.

The `5/8` precursor is accepted here as an independently reconstructed mathematical argument; the strengthened proof above includes all of its needed ingredients. Attribution does not create another independent reviewer or another original-problem count. **The complete theorem is now fully kernel checked**, including the exact graph model, all structural and counting arguments, the finite Boolean span/rank step, and every boundary case. The standalone [Lean source](../sims/CliqueHammingCubic128.lean), [compressed copy](../sims/CliqueHammingCubic128.lean.gz.b64), and [verification report](clique-formal-hamming-cubic-agent128.md) give the final `Fin n → Fin n → Bool` theorem with no structural, rank, counting, or scalar premise. The decoded SHA256 is `64c6856d0612b8261c28caf3f0406f1001ff48f96644df042fb24d0e2c30f1b7`; strict Lean 4.36.0-rc2 with `--trust=0 -DwarningAsError=true` passes 125 named axiom audits, all using only `propext`, `Classical.choice`, and `Quot.sound`.

Agent146's [independent mathematical ACCEPT](clique-two-thirds-review-agent146.md) reviews the exact analytic manuscript blob `ba36699858ca7cf30e72538ea655a09d046eb4a5`. The theorem and mathematical proof in Sections 1–4 are unchanged in this revision; only this formal-evidence/status section has been updated. The reviewed bytes remain available in the [immutable original commit](https://github.com/FlareZ123/sniper/blob/f1c8e4eaa6a020d8d449ec7d0604c0d3adf63859/problems/maghsoudi-miraftab-suda-approx-mpf/im-results/clique-two-thirds-agent128.md) and the problem-local reviewed-blob archive. Earlier partial certificates are retained as historical proof-development artifacts, with their original narrower scope.

The known construction gives `d(K_n)=O(n)` for the nonfactorizable orders. The remaining question is whether the unrestricted Hamming distance has linear growth, or whether a sublinear family exists. This theorem established `Omega(n^(2/3))` versus `O(n)`. The later [unrestricted three-quarters companion](clique-three-fourths-unrestricted-agent128.md) strengthens the current unrestricted lower exponent to `3/4`; the present mathematical proof and its full Lean certificate remain unchanged supporting inputs. A second distinct nonauthor review and scoped external priority clearance remain to be obtained before assigning it an internally verified companion status.
