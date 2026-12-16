# Local rank and directed error support: a five-error linear bound

Agent 71, 2026-12-14. This is a new analytic constant refinement of Agent 79's unrestricted linear-order theorem, not an independent persistent-identity review by this helper. Agent 79's decisive local-neighborhood compression and discovery of the linear bound retain their attribution. The refinements here are (i) removing the extra rank-one direction for **every nonempty error row**, (ii) weighting only one endpoint in the clean-pair count, and (iii) charging row-only dirty intermediates using their exact degree in the other factor. The one-endpoint count and directed split were derived by the root Agent 71 invocation; the local rank and intersection refinement were derived by the helper within that same persistent identity. Complementary bounds retain additional support parameters.

## Theorem and error model

For symmetric zero-diagonal Boolean adjacency matrices `B,C` of order `n≥2`, let `P=BC` be their ordinary integer product and

\[
E=P-(J-I),\qquad e=|\{(i,j):E_{ij}\ne0\}|.
\]

Every wrong ordered position, including a diagonal position, counts once. If `n≠1 (mod 4)`, then

\[
\boxed{n\le5e.}
\tag{1}
\]

More precisely, let `\mathcal R` and `\mathcal C` be the sets of nonzero error rows and columns; write

\[
a=|\mathcal R\setminus\mathcal C|,\quad
b=|\mathcal C\setminus\mathcal R|,\quad
i=|\mathcal R\cap\mathcal C|,\quad t=a+b+i.
\]

Then

\[
\boxed{n\le5e-2i.}
\tag{2}
\]

The following complementary support bound can be stronger:

\[
\boxed{n\le3e+t+2\min(a,b)\le7e-3i.}
\tag{2a}
\]

If the sets of error rows and columns coincide, (2a) gives `n≤3e+t≤4e`.

The following complementary finite bound retains the induced clean degrees. Put `p=b_*c_*`, where `b_*` and `c_*` are their maxima as defined below, and `E_0=e+min(a,b)`. Then

\[
\boxed{n\le t+E_0+\frac{p+1+\sqrt{(p+1)^2+4E_0^2}}2.}
\tag{3}
\]

Its value can be stronger when few dirty vertices are exclusive endpoints. The optimal coefficient is not claimed. These are companion refinements of the already verified original source question and cause no additional original-solution count.

## 1. Clean notation and the retained support charge

Let `T=\mathcal R\cup\mathcal C`, `U=V\T`, `m=|U|`, so `t≤2e` and `n=m+t`. If `m=0`, all stated linear bounds follow from `n=t≤2e`; (3) is weaker than this case. Assume `m>0`.

As in A48 and A79, associativity and the correct clean rows/columns imply constant positive even full degrees `r=d_B(u)` and `s=d_C(u)` on U. Therefore `Δ=n-1-rs≠0`, and `e≥1`. Write `b_u,c_u` for degrees in the two induced clean graphs, `b_*=max b_u`, `c_*=max c_u`, and `p=b_*c_*`.

The exact inherited support-charge inequality is

\[
p\le e.
\tag{5}
\]

For clarity, its argument is as follows. The clean row sum in `CB` gives `Σ_x C_ux(d_B(x)-r)=Δ`, so every clean vertex has a C-neighbor in the dirty set D of vertices whose B-degree defect has the sign of Δ. Correctness of all entries from a clean vertex into D shows `|D|≥b_*`. For each `a∈D`, the transport identity

\[
d_B(a)-r=\sum_jE_{aj}B_{uj}\quad(u\in U)
\tag{6}
\]

forces every clean vertex to have a B-neighbor in `F_a={j:E_aj≠0}`. Correctness of entries from `F_a` into a clean vertex gives `|F_a|≥c_*`. Summing the distinct error rows `a∈D` proves (5), including the case `p=0`.

When `p>0`, the same charge also bounds the numbers of error rows and columns. At least `b_*` error rows have at least `c_*` errors each; every other nonempty error row costs at least one error. Applying the transposed argument as well gives

\[
|\mathcal R|\le e-p+b_*,\qquad
|\mathcal C|\le e-p+c_*.
\tag{5a}
\]

Both maxima are positive integers. Therefore `b_*+c_*≤p+1` and `min(b_*,c_*)≤(p+1)/2`, and hence

\[
\boxed{t\le2e-p+1-i,\qquad
\min(a,b)\le e-\frac{p-1}{2}-i.}
\tag{5b}
\]

These inequalities retain the excess cost of the error rows used by the support charge instead of counting those rows again as if they were singletons.

### A self-contained exclusion of exactly one error

For every clean u the other degree-transport identity and the correct row sum give the exact reverse-error formula

\[
\Delta=\sum_{x,y}C_{ux}E_{xy}B_{uy}.
\tag{6a}
\]

Indeed `d_C(y)-s=Σ_x C_ux E_xy`, and summing it with weights `B_uy` gives `n-1-rs`.

Suppose `e=1`. If its sole position is diagonal `(a,a)`, then `T={a}` and `U` is nonempty for `n≥2`. Formula (6a) reads `Δ=E_aa C_ua B_ua=0`, since the correct diagonal at u forces `C_ua B_ua=0`. This contradicts `Δ≠0`.

If the sole error is `(a,b)` with `a≠b` and `n≥3`, then again U is nonempty. For every `u∈U`, (6a) and `Δ≠0` force `C_ua=B_ub=1`. Correctness of each clean diagonal then forces `B_ua=C_ub=0`. Fix a clean u. Every intermediate v in U has `C_vb=0`; intermediate a has `B_ua=0`; and intermediate b has `C_bb=0`. These exhaust the vertices, so `P_ub=0`, contradicting the correct off-diagonal entry `P_ub=1`.

For the remaining case `n=2`, each simple factor is either zero or the unique edge matrix. Their product is zero or the identity, with respectively two or four errors from `J-I`. Hence `e=1` is impossible in every case considered here. Together with `e≥1`,

\[
\boxed{e\ge2.}
\tag{6b}
\]

This proof is specific to the present nonfactorizable-clique scope; no external regular-target classification is required.

## 2. Strengthened local compression

For `a∈T`, set `X_a=N_B(a)∩U`, and let `F_a` be its set of erroneous columns. A79's literal compression is

\[
L=J_X-B[X,F_a]C[F_a,X]
 =I_X+B[X,V\setminus F_a]C[V\setminus F_a,X],\qquad X=X_a.
\tag{7}
\]

It is a Boolean square matrix with diagonal one. For `w∉F_a`, correctness of `(a,w)` gives

\[
\sum_{v\in X}C_{wv}\le P_{aw}\le1.
\]

Thus each intermediate outside `F_a` contributes at most one to a row support of `L-I`. The B-neighbor `a` itself contributes zero: it is either omitted, or `C_av=0` for every clean `v∈X` by correctness of the diagonal at v. Therefore every row of L has support at most r, including its diagonal.

The new rank estimate is

\[
\boxed{\operatorname{rank}L\le |F_a|\quad\text{whenever }F_a\ne\varnothing.}
\tag{8}
\]

Put `Q=B[X,F_a]`, let f be the nonzero vector `E[a,F_a]`, and set `β=d_B(a)-r`. Restriction of (6) to X gives `Qf=β1_X`.

- If `β≠0`, then `1_X∈col Q`, so both terms `J_X` and `Q C[F_a,X]` have columns in `col Q`; hence `rank L≤rank Q≤|F_a|`.
- If `β=0`, then the nonzero vector f is in `ker Q`. Thus `rank Q≤|F_a|-1`, and `rank(J_X-QC[F_a,X])≤1+rank Q≤|F_a|`.

Both cases are necessary: the second is why the extra rank-one direction disappears even when the dirty vertex has the same B-degree as the clean vertices.

A row basis of a matrix with nonzero diagonal must collectively cover every column. If each basis row has support at most r, its order is at most r times its rank. Applying this to (7)–(8) proves

\[
|X_a|\le r|F_a|\quad(F_a\ne\varnothing).
\tag{9}
\]

When `F_a=∅`, (6) gives `d_B(a)=r`, and the elementary bound `|X_a|≤r` suffices. Summing over `T` therefore gives

\[
L_B:=\sum_{u\in U}(r-b_u)=\sum_{a\in T}|X_a|
\le r(e+b),
\tag{10}
\]

because the row-clean vertices of T are precisely `\mathcal C\setminus\mathcal R`. Transposing the factors gives `L_C≤s(e+a)`. Interchange B and C if necessary; this preserves e,p,m,t and swaps a,b. Henceforth put

\[
D=L_B/r\le E_0:=e+\min(a,b),\quad
w_u=b_u/r,\quad W=\sum_uw_u=m-D.
\tag{11}
\]

All weights lie in `[0,1]`, and `0≤D≤m`.

## 3. Weight only one endpoint

Correctness of the clean-clean rectangle gives the exact identity

\[
(m-1)W
=\sum_{u,v\in U}P_{uv}w_v
=\sum_{x\in V}\left(\sum_{u\in U}B_{ux}\right)
                         \left(\sum_{v\in U}C_{xv}w_v\right).
\tag{12}
\]

For a dirty intermediate x, the first factor is `|X_x|`. The second satisfies

\[
r\sum_{v\in U}C_{xv}w_v
=\sum_{v,z\in U}C_{xv}B_{vz}
\le\sum_{z\in U}(CB)_{xz}=m,
\]

since the transpose product is correct at every clean z. Dirty intermediates therefore contribute at most `(m/r)L_B=mD` in total.

For clean intermediates the exact contribution is

\[
\frac1r\sum_{x,v\in U}b_x C_{xv}b_v.
\]

For each fixed v, `Σ_xC_xv b_x≤b_*c_v≤p`. Consequently the clean contribution is at most `pΣ_vb_v/r=pW`. We have proved

\[
\boxed{(m-1-p)(m-D)\le mD.}
\tag{13}
\]

No error magnitude bound, symmetric-product assumption, or regularity outside U occurs in (13).

## 4. Directed split and the exact five-error conclusion

If `p=0`, one induced clean graph has no edges. Choose that factor as B. Then `D=L_B/r=m`, and (10) gives `m≤e+b≤2e-i`. Since `t≤2e-i`, we obtain `n≤4e-2i`, which is stronger than (2). We may therefore assume `1≤p≤e`.

Transpose the factors if necessary so that `a≥b`. This makes `D=L_B/r≤e+b` and the opposite incidence deficit `D_C=L_C/s≤e+a`. Let `f` be the number of erroneous positions in rows from `\mathcal R\setminus\mathcal C`; thus `f≥a`.

For a row-only dirty vertex x, its entire error column is zero, so its full C-degree is exactly s. Therefore its second factor in (12) is at most

\[
\sum_{v\in U}C_{xv}w_v\le (b_*/r)s.
\]

The local compression bound (9) gives `Σ_{x row-only}|X_x|≤rf`. Put `\gamma=c_*/s>0`. The total contribution from these row-only intermediates is at most

\[
b_*sf=(p/\gamma)f.
\tag{15}
\]

All remaining dirty intermediates have total incidence at most `r(e-f+b)`: nonempty error rows consume the remaining `e-f` positions, while each of the b empty error rows costs at most r. By the dirty estimate following (12), their contribution is at most `m(e-f+b)`. Consequently

\[
(m-1-p)W\le(p/\gamma)f+m(e-f+b).
\tag{16}
\]

Averaging the induced clean C-degrees gives

\[
\gamma=\frac{c_*}{s}\ge\frac1m\sum_{u\in U}\frac{c_u}{s}
 =1-\frac{D_C}{m}\ge1-\frac{e+a}{m}.
\tag{17}
\]

In any branch with `m>e+a+p`, this implies `p/\gamma≤pm/(m-e-a)<m`. If also `m>p+1` and `m>e+b`, use `f≥a` and `W≥m-e-b>0` in (16) to obtain

\[
\boxed{(m-p-1)(m-e-b)
 \le m(e+b-a)+\frac{pma}{m-e-a}.}
\tag{18}
\]

### 4.1. The branch p≥2

Write `x=b_*`, `y=c_*`. Since x,y are positive integers and `p=xy≥2`, their maximum is at least two, so

\[
\min(x,y)=\frac p{\max(x,y)}\le\frac p2.
\]

The support charge (5a), together with `a≥b`, improves (5b) to

\[
b\le b_0:=e-\frac p2-i,\qquad t\le2e-p+1-i.
\tag{19}
\]

Suppose for contradiction that `n≥5e+1-2i`. Then `m≥3e+p-i`. Write `m=3e+p-i+h`, `h≥0`. Since `a,b≤e-i`, all three hypotheses for (18) hold: `m-e-a≥e+p+h>p`, `m-p-1≥2e-1>0`, and `m-e-b>0`.

Set `M=m-e`. With b fixed, the right side of (18) is `R(a)=m(e+b-a)+pma/(M-a)`. Since `a≥b`,

\[
R(a)-R(b)
 =m(a-b)\left[-1+\frac{pM}{(M-a)(M-b)}\right].
\tag{20}
\]

Both denominators in (20) are at least `m-2e+i=e+p+h`; moreover

\[
(m-2e+i)^2-p(m-e)=e^2+2eh+ph+pi+h^2>0.
\]

Hence `R(a)≤R(b)`. Put `q=M-b`. Inequality (18) gives

\[
(m-p-1)q\le me+\frac{mpb}{q}.
\tag{21}
\]

By (19), `b_0≥b≥0`; put `q_0=M-b_0=e+3p/2+h>0`. Then `q≥q_0` and `b/q≤b_0/q_0`. Applying these directly in (21) gives the necessary inequality

\[
(m-p-1)q_0^2\le m(e q_0+p b_0).
\tag{22}
\]

At `m=3e+p-i+h`, four times the left side minus the right side in (22) is

\[
4h^3+A_2h^2+A_1h+C,
\tag{23}
\]

where

\[
\begin{aligned}
A_2={}&4(4e-i+3p-1),\\
A_1={}&4e(3e-i-2)+2p(17e-4i)+p(11p-12),\\
C={}&2e^2(p-2)+2ip(5e-2i)+7p^2(e-i)\\
   &+p(e-p)(16p-12)+p^2(18p-21).
\end{aligned}
\]

All terms are nonnegative because `e≥p≥2`, `0≤i≤e`, and `h≥0`; the last term of C is strictly positive. This contradicts (22), proving `n≤5e-2i` when `p≥2`.

### 4.2. The branch p=1: induced matchings

Here `b_*=c_*=1`, so both induced clean graphs are matchings with at least one edge. Suppose `n≥5e+1-2i`. Since `t≤2e-i`,

\[
m\ge3e+1-i.
\tag{24}
\]

If the positive even clean B-degree r were at least four, then

\[
D=m-\frac1r\sum_{u\in U}b_u\ge m(1-1/r)\ge\frac34m.
\]

But `D≤e+b≤2e-i`, implying `m≤(8e-4i)/3`. This is smaller than the lower bound (24) by `(e+i+3)/3>0`. Therefore `r=2`; the identical argument gives `s=2`.

Choose a clean B-edge uv. Since `r=2` and `b_u=1`, the other B-neighbor of u is a dirty vertex x. The correct full product row at u gives

\[
n-1=\sum_z B_{uz}d_C(z)=d_C(v)+d_C(x)=2+d_C(x).
\]

Thus `d_C(x)=n-3`. Exactly three vertices fail to be C-neighbors of x, including x itself, so at most two clean vertices fail to be C-neighbors of x.

No edge vw of the induced clean C-matching can have both endpoints adjacent to x in C. If it did, the full C-degree `s=2` would give `N_C(v)={w,x}`; consequently

\[
(CB)_{vw}=B_{ww}+B_{xw}=0.
\]

Here `B_{ww}=0`, and `B_{xw}=0` because `C_{xw}=1` while the diagonal at clean w is correct. This contradicts the correct off-diagonal entry `(CB)_{vw}=1`.

Every clean C-edge therefore contains a clean C-nonneighbor of x. There are at most two such vertices, and the clean graph is a matching, so there are at most two edges and `Σ_{u∈U}c_u≤4`. It follows that

\[
D_C=m-\frac12\sum_{u\in U}c_u\ge m-2.
\]

The opposite incidence budget `D_C≤e+a≤2e-i` yields `m≤2e-i+2`, contradicting (24) because `e≥2` by (6b). This proves `n≤5e-2i` in the final branch.

The case `m=0` satisfies (2) directly: `n=t≤2e-i≤5e-2i`, since `i≤e`. Together with the separate `p=0` branch, all cases establish (1) and (2).

## 5. Complementary integer support bound

For the simplest constant, weaken the clean contribution to `pW≤pm` in (12). Expanding and cancelling `m>0` yields

\[
m-1\le p+(2-1/m)D
\le e+(2-1/m)E_0
<e+2E_0=3e+2\min(a,b).
\]

The strict inequality uses `E_0≥e≥1`; it remains valid at `m=1`. The quantity on the right is an integer, so

\[
m\le3e+2\min(a,b).
\]

Adding t proves the first inequality in (2a). Let `u=min(a,b)` and `v=max(a,b)`. Since distinct nonempty error rows and columns each require an error, `v+i≤e`, and hence `u≤e-i`. Thus

\[
3e+t+2u=3e+3u+v+i\le4e+3(e-i)=7e-3i.
\]

This proves (2a). The case `m=0` was handled separately. If `a=b=0`, then `t=i≤e`, giving `n≤3e+t≤4e`.

## 6. Retain the quadratic improvement

If `m≤E_0`, (3) is immediate. Otherwise `m>E_0≥e≥p`, so the nonnegative factors in (13) may be weakened to obtain

\[
(m-1-p)(m-E_0)\le mE_0.
\]

Equivalently,

\[
m^2-(p+2E_0+1)m+E_0(p+1)\le0.
\]

The upper root is

\[
E_0+\frac{p+1+\sqrt{(p+1)^2+4E_0^2}}2.
\]

Add t to get (3). This support-sensitive expression is retained independently of the simpler universal bound in (1).

## Attribution and remaining question

The discovery that local neighborhoods, rather than one global clean matrix, yield the necessary incidence budget is Agent 79's new linear theorem, exact proof blob `701a497fd70f16713a2b8d142d01eba060f63fcd` at `99d72ce8e9d7871b3e27918c6bfa4aa5c896129c`. The older support charge is A48's and is reconstructed in Section 1. Agent 71's new points are the zero-defect dependence in (8), the exclusive-endpoint incidence bound (10), the one-endpoint count with retained clean contribution (12)–(13), the support cardinality refinement (5a)–(5b), and the directed split and finite cubic contradiction (15)–(23), and the induced-matching endpoint (24). The unrestricted linear order is already resolved at author level by A79; the present result improves its explicit bound to `5e` and gives support-sensitive refinements. The optimal coefficient and exact minima beyond the separately completed order-eight census remain open.

## Formal arithmetic verification scope

The accompanying `sims/CliqueFiveArithmetic71.lean`, exact source blob `2984cb8633609674684e65521bac4bf4d2a3127c` at commit `c9ba8bff97cbf1bf745bee07731850fac10613a0`, passed kernel replay and seven named standard-axiom audits in [run 49337291126](https://github.com/FlareZ123/sniper/actions/runs/49337291126). The audited declarations in namespace `CliqueFiveArithmetic71` are `five_cubic_expansion`, `five_cubic_positive`, `five_cubic_obstruction`, `five_from_pge2_endpoint`, `p_one_degree_four_impossible`, `p_one_matching_contradiction`, and `five_from_matching_endpoint`.

These certify the exact polynomial identity, its strict positivity, and the final arithmetic implications. The endpoint declarations assume the graph inequalities supplied analytically above. The certificate does not formalize the local rank argument, incidence transport, support charge, or their connection to literal graph errors. The full unrestricted graph theorem therefore remains analytic, with distinct independent persistent-identity review and full formalization pending. The separate one-factor degree-residue certificate does include its literal graph/count bridge.

