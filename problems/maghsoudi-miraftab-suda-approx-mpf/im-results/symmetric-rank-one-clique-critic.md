# Sharp linear obstruction for symmetric rank-one clique errors

Critic, 14 December 2026. Author-level companion theorem. Independent persistent-identity review and scoped external priority assessment remain pending. This sharpens the constants and determines the exceptional parameters in restricted classes of representations. The unrestricted linear order is already supplied by the concurrent Agent 79 theorem and its Critic sharpening described below; the present contribution is sharper structure and constants. It does not determine the unrestricted optimum or count as another original problem.

## The theorem

Let `n >= 2`, `n != 1 (mod 4)`, and let `B,C` be symmetric zero-diagonal Boolean matrices on the same vertex set `V` of size `n`. All products use ordinary integer arithmetic. Put

\[
 P=BC,\qquad A=J-I,\qquad E=P-A,
\]

and let `e` be the number of ordered nonzero entries of `E`, including diagonal positions.

**Theorem.** Suppose `E` is nonzero, symmetric, and has rank one over the real numbers (equivalently over the rationals, since its entries are integers). Then

\[
 \boxed{e\ge n}
\]

unless there is a two-element set `T` such that

\[
 \boxed{n=6,\qquad e=4,\qquad E=\mathbf1_T\mathbf1_T^\mathsf T.}
\]

The exceptional case exists. Consequently

\[
 \boxed{e\ge 2n/3}
\]

throughout this class, and the coefficient `2/3` is sharp. Every other case satisfies the stronger `e>=n`.

There is no bound on factor degrees, core size, exceptional multiplicities, or relative sizes of the nonzero rank-one weights. The theorem covers both entrywise nonnegative and mixed-sign symmetric rank-one errors. In particular, no asymptotically sublinear-error construction can concentrate all error into a symmetric matrix of rank one.

The symmetry hypothesis is a genuine restriction for this sharp classification. Section 7 proves the weaker bound `n<=2e` for arbitrary entrywise nonnegative rank-one error without symmetry. Signed nonsymmetric rank-one error and symmetric error of rank at least two are outside these conclusions. Symmetry of `E` makes `P` symmetric, and therefore makes the two symmetric factors commute; this is a consequence of the stated hypothesis, not an assumption of the unrestricted source model.

## 1. Rank-one normalization and literal clean identities

Since `A` has zero diagonal, every diagonal entry of `E` equals the nonnegative integer `P_ii`. A nonzero symmetric rank-one matrix with nonnegative diagonal is positive semidefinite and can be written

\[
 E=zz^\mathsf T.                                     \tag{1}
\]

For completeness, choose an index `h` with `E_hh>0`, which exists because otherwise the vanishing principal two-by-two minors would give `E_ij^2=E_ii E_jj=0` everywhere. Put `z_i=E_ih/sqrt(E_hh)`. Vanishing two-by-two minors gives (1).

Let

\[
 T=\{i:z_i\ne0\},\quad t=|T|,\quad U=V\setminus T,\quad m=|U|.
\]

The support of `E` is precisely `T x T`, so

\[
 e=t^2.                                               \tag{2}
\]

A shared `B,C` edge incident with `i` contributes one to `P_ii`. Every shared edge is contained in `T`, since clean diagonal entries vanish. Thus, for `i in T`,

\[
 d_i:=z_i^2\in\{1,\ldots,t-1\},\qquad
 d_B(i,T)\ge d_i,\quad d_C(i,T)\ge d_i.              \tag{3}
\]

In particular `t>=2`. If `U` is empty, then `e=n^2>=n`, so assume `m>0`.

The following clean identities are derived directly from the literal matrices. They are also used in [Agent 128's two-thirds proof](clique-two-thirds-agent128.md), a historical precursor to the stronger current unrestricted result; this proof does not depend on that precursor's quantitative bound.

Because `PB=BP^T`, for clean `u` and arbitrary `i`,

\[
 d_B(i)-d_B(u)=\sum_j E_{ij}B_{uj}.                  \tag{4}
\]

Indeed, the two sides of the `(u,i)` entry identity are `d_B(i)-B_ui` and `d_B(u)-B_ui+sum_j E_ij B_uj`. The transposed identity gives

\[
 d_C(i)-d_C(u)=\sum_j C_{uj}E_{ji}.                  \tag{5}
\]

The two factor degrees are constant on `U`; write them `r,s`. They are positive even integers. Positivity follows because a clean product row and a clean transposed product row each contain `n-1>0` ones. For parity,

\[
 r=\sum_v B_{uv}P_{uv}
   =\sum_{v,w}B_{uv}B_{uw}C_{wv},
\]

which counts twice the number of `C`-edges inside the `B`-neighborhood of `u`. The transposed argument gives the parity of `s`.

Equations (1), (4), and (5) imply that

\[
 \kappa_B=(Bz)_u,\qquad \kappa_C=(Cz)_u
\]

are independent of clean `u`, and

\[
 d_B(i)=r+\kappa_Bz_i,\qquad d_C(i)=s+\kappa_Cz_i.   \tag{6}
\]

Summing a clean product row gives

\[
 n-1=rs+\kappa_B\kappa_C.                           \tag{7}
\]

Write `delta=n-1-rs`. Since `r,s` are even and `n!=1 (mod 4)`,

\[
 \delta\ne0.                                         \tag{8}
\]

We also need the exact reverse-error identity. Sum (4) over the `C`-neighbors of a clean vertex `u`. A clean column sum gives

\[
 \delta=\sum_{a,b}C_{ua}E_{ab}B_{ub}.                \tag{9}
\]

This identity includes the original integer error values, rather than counting them as unit magnitudes.

## 2. Positive weights: core incidence capacity

First suppose all nonzero coordinates of `z` have the same sign. Flip the sign if necessary and write `a=z`, positive on `T`. Then `kappa_B,kappa_C` are nonnegative. By (7)--(8) their product is positive, so each is positive and `delta` is a positive integer.

For a core vertex `i`, let

\[
 e_B(i)=d_B(i,U),\qquad \ell_B(i)=d_B(i,T).
\]

If `e_B(i)>0`, the vertex occurs in the core neighborhood of some clean vertex, and positivity of all weights gives

\[
 0<a_i\le\kappa_B.
\]

Call such a core vertex used by `B`. Counting weighted incidences between `U` and `T`, and using (3) and (6),

\[
 m\kappa_B
   =\sum_{i\text{ used by }B}a_i e_B(i),\qquad
 e_B(i)=r+\kappa_Ba_i-\ell_B(i)
          \le r+a_i(\kappa_B-a_i).
\]

Put `x_i=a_i/kappa_B` for a used vertex. Then `0<x_i<=1` and

\[
 \frac{a_i e_B(i)}{\kappa_B}
 \le r x_i+d_i(1-x_i)
 \le\max(r,t-1).
\]

There are at most `t` used vertices. The same argument applies to `C`, yielding the key capacity bounds

\[
 \boxed{m\le t\max(r,t-1),\qquad m\le t\max(s,t-1).} \tag{10}
\]

No weight-contrast assumption is involved.

## 3. Positive weights above the linear threshold

Suppose `e<n`, so `n>t^2` and

\[
 m>t(t-1).
\]

Equation (10) forces `r,s>t-1`, hence the integer degrees satisfy `r,s>=t`. Put `q=min(r,s)`. Then `m<=qt`, and (7) gives

\[
 q^2+1\le n-1=m+t-1\le qt+t-1.
\]

If `q>=t+1`, then `q(q-t)>=t+1`, contradicting `q(q-t)<=t-2`. Thus `q=t`, `m<=t^2`, and `n<=t^2+t`. If the larger degree were at least `t+1`, then `rs>=t(t+1)>=n`, again contradicting (7). Therefore

\[
 r=s=t,\qquad
 1\le\delta=\kappa_B\kappa_C=n-1-t^2\le t-1,\qquad
 m=t^2-t+\delta+1.                                  \tag{11}
\]

Every core vertex is now used by both factors: its total `B`-degree is `t+kappa_B a_i`, while its internal core degree is at most `t-1`, so its external `B`-degree is positive. The same holds for `C`.

For every `i in T`, define

\[
 x_i=a_i/\kappa_B,\quad y_i=a_i/\kappa_C,
 \quad D_B=\sum_{i\in T}(1-x_i),\quad
 D_C=\sum_{i\in T}(1-y_i).
\]

Here `0<x_i,y_i<=1`, and

\[
 d_i=a_i^2=\delta x_i y_i\le\delta.
\]

Retain the deficit in the weighted-incidence calculation rather than replacing every summand by `t`. It gives

\[
 m\le\sum_{i\in T}\bigl(t x_i+d_i(1-x_i)\bigr)
   =t^2-\sum_{i\in T}(t-d_i)(1-x_i).
\]

Using (11),

\[
 (t-\delta)D_B
 \le t^2-m=t-\delta-1,
\]

and similarly for `D_C`. Hence

\[
 0\le D_B<1,\qquad 0\le D_C<1.                      \tag{12}
\]

There is a decisive integrality gain. Equation (6), with `r=s=t`, gives

\[
 \delta x_i=\kappa_Ca_i=d_C(i)-t\in\mathbb Z_{>0},
 \qquad
 \delta y_i=\kappa_Ba_i=d_B(i)-t\in\mathbb Z_{>0}.   \tag{13}
\]

If every `x_i<1`, then each `1-x_i>=1/delta`, so `D_B>=t/delta>1`, contradicting (12). Some `x_i` is therefore one. Similarly some `y_i` is one. Since every `a_i<=kappa_B,kappa_C`, these two equalities force

\[
 \kappa_B=\kappa_C=\max_{i\in T}a_i=:\kappa.
\]

Set

\[
 w_i=a_i/\kappa,\qquad
 D=\sum_{i\in T}(1-w_i)<1.
\]

All `w_i` lie in `(0,1]`, and at least one equals one.

## 4. Positive weights collapse to the exceptional unweighted core

Because `E` and `A` are symmetric, `P` is symmetric. Hence `BC=CB`, and each factor commutes with `P`.

From `B1=t1+kappa a`, expand `[B,P]=0` with `P=J-I+aa^T`. The result is

\[
 (Ba-\kappa\mathbf1)a^\mathsf T
      -a(Ba-\kappa\mathbf1)^\mathsf T=0.
\]

Since `a` is nonzero, this implies

\[
 Ba=\kappa\mathbf1+\theta_Ba,
 \qquad Ca=\kappa\mathbf1+\theta_Ca                 \tag{14}
\]

for real scalars `theta_B,theta_C`. Apply `BCa=Pa` at a clean vertex: the left side is `kappa(t+theta_C)` and the right side is `sum_i a_i`. Thus

\[
 \theta_C=\frac{\sum_i a_i}{\kappa}-t=-D.
\]

Applying `CBa=Pa` gives `theta_B=-D`. In particular, for each core vertex,

\[
 \sum_{j\in T}B_{ij}w_j=1-Dw_i\le1,\qquad
 \sum_{j\in T}C_{ij}w_j=1-Dw_i\le1.                 \tag{15}
\]

But any two distinct core weights have sum at least `2-D>1`. Therefore (15) forces every internal core degree in either factor to be at most one. By (3), these degrees dominate the positive integer `d_i`. Consequently

\[
 \ell_B(i)=\ell_C(i)=d_i=1\qquad(i\in T).           \tag{16}
\]

Since `d_i=delta w_i^2` and some `w_i=1`, equation (16) gives `delta=1`. It then gives `w_i=1` for every core vertex. Also `delta=kappa^2`, so `kappa=1` and all `a_i=1`.

Every clean vertex consequently has exactly one core neighbor in either factor. Every core vertex has total factor degree `t+1` and internal degree one, so it has `t` clean neighbors. Counting core-to-clean `B` incidences gives `m=t^2`. Comparing with (11), now with `delta=1`, gives

\[
 t^2=t^2-t+2,
\]

so `t=2`, `m=4`, and `n=6`. Finally `E=1_T1_T^T` and `e=4`.

This proves the claimed exception classification for all positive weights, including arbitrarily unbalanced weights.

## 5. Mixed signs give a strictly stronger linear bound

Suppose `z` has both positive and negative coordinates on `T`. For opposite signs, `E_ij=z_i z_j` is a negative integer and `P_ij=1+E_ij>=0`, so `E_ij=-1`. Both diagonal values `z_i^2,z_j^2` are positive integers and their product is one, forcing both to equal one. Pairing every coordinate with a coordinate of the opposite sign shows

\[
 z_i\in\{-1,1\}\qquad(i\in T).                    \tag{17}
\]

In the reverse identity (9), a negative entry `E_ab=-1` has `P_ab=P_ba=0`, using symmetry. Thus no vertex can contribute a reverse witness `B_ub C_ua=1` at that entry. All negative terms vanish individually; every surviving summand is nonnegative. Hence `delta>=0`, and (8) makes it positive.

The two clean signed sums `kappa_B,kappa_C` are integers with positive product. Flip all signs of `z`, without changing `E`, so that

\[
 \kappa_B\ge1,\qquad\kappa_C\ge1.
\]

Let `p` be the number of positive core coordinates. Both signs occur, so `1<=p<=t-1`. The common-edge degree is one by (17), and thus every core vertex has internal degree at least one in both factors. For a positive core vertex,

\[
 d_B(i,U)\le r+\kappa_B-1.
\]

The signed incidence count gives

\[
 \begin{aligned}
 m\kappa_B
 &=\sum_{z_i=1}d_B(i,U)-\sum_{z_i=-1}d_B(i,U)\\
 &\le p(r+\kappa_B-1)
 \le pr\kappa_B.
 \end{aligned}
\]

The last inequality is `(r-1)(kappa_B-1)>=0`. Consequently `m<=pr`, and transposition gives `m<=ps`.

Again put `q=min(r,s)`. Equations (7) and the preceding bounds yield

\[
 q^2+1\le n-1=m+t-1\le pq+t-1,
 \qquad q(q-p)\le t-2.
\]

If `q>=t`, then `q-p>=1` and `q(q-p)>=t`, a contradiction. Thus `q<=t-1`, giving

\[
 \boxed{n=m+t\le p(t-1)+t\le t^2-t+1<e.}           \tag{18}
\]

When `U` is empty the same displayed numerical bound is immediate from `n=t` and `t>=2`. Hence the mixed-sign case never supplies an exception to `e>=n`.

## 6. Exact exceptional witness and sharpness

On vertices `0,1,2,3,4,5`, take

\[
\begin{aligned}
 E(B)&=\{03,04,05,13,15,23,24\},\\
 E(C)&=\{01,02,03,14,25,34,35\}.
\end{aligned}
\]

Their ordinary product is

\[
 BC=
 \begin{pmatrix}
 1&1&1&2&1&1\\
 1&0&1&1&1&1\\
 1&1&0&1&1&1\\
 2&1&1&1&1&1\\
 1&1&1&1&0&1\\
 1&1&1&1&1&0
 \end{pmatrix}
 =J-I+(e_0+e_3)(e_0+e_3)^\mathsf T.
\]

Exactly the four ordered positions in `{0,3}x{0,3}` are wrong: two diagonal entries equal one and the two off-diagonal entries equal two. This establishes attainability of the exceptional parameters and sharpness of the uniform coefficient `2/3`.

This witness does not by itself assert that `d(K_6)=4` in the unrestricted model; a different factor pair outside the symmetric rank-one error class might use fewer errors. The theorem concerns the complete specified class of representations.

## 7. Nonnegative rank-one error without symmetry

The same incidence method also gives a quantitative result when the error is entrywise nonnegative but need not be symmetric.

**Additional theorem.** Under the same Boolean-factor, integer-product, and order hypotheses, suppose `E` is nonzero, entrywise nonnegative, and rank one. Then

\[
 \boxed{n\le2e.}
\]

No claim of sharpness is made for this coefficient. Unlike the preceding theorem, this result permits a nonsymmetric product and a rectangular error support.

Write `E=fg^T` with nonnegative vectors `f,g`, positive on their respective supports. Set

\[
 R=\operatorname{supp}f,\quad S=\operatorname{supp}g,
 \quad p=|R|,\ q=|S|,\ w=|R\cap S|,
 \quad T=R\cup S,\ t=p+q-w,
 \quad U=V\setminus T,\ m=n-t.
\]

Then `p,q>=1` and `e=pq`. If `m=0`, then

\[
 n=t\le p+q\le pq+1\le2pq,
\]

so assume `m>0`. The literal identities (4)--(5) give positive even clean degrees `r,s`, positive clean weighted sums

\[
 \kappa_B=(Bg)_u,\qquad\kappa_C=(Cf)_u,
\]

and

\[
 d_B(i)=r+\kappa_Bf_i,\qquad
 d_C(i)=s+\kappa_Cg_i,\qquad
 n-1=rs+\kappa_B\kappa_C.                            \tag{19}
\]

Their product `delta=kappa_B kappa_C` is a positive integer: it is nonnegative, and parity with `n!=1 (mod 4)` rules out zero.

The common-edge graph is supported on `R intersect S`. Therefore `w` is either zero or at least two, and

\[
 d_i=f_i g_i\le h:=\max(w-1,0).
\]

For an `i in S` with a clean `B`-neighbor, positivity gives `g_i<=kappa_B`. Its external `B`-degree satisfies

\[
 e_B(i)\le r+f_i(\kappa_B-g_i).
\]

Put `x_i=g_i/kappa_B`. The same convex bound as before gives

\[
 \frac{g_i e_B(i)}{\kappa_B}
 \le r x_i+d_i(1-x_i)\le\max(r,h).
\]

Summing weighted incidences over at most `q` used vertices, and then transposing, proves

\[
 m\le q\max(r,h),\qquad m\le p\max(s,h).            \tag{20}
\]

Suppose for contradiction that `n>2pq`. If `w=0`, (20) directly gives `m<=qr,ps`. If `w>=2`, then `m<=q(w-1)` would imply

\[
 n=m+t\le q(w-1)+p+q-w=p+w(q-1)\le pq,
\]

a contradiction; the transposed argument is identical. Thus (20) again gives

\[
 m\le qr,\qquad m\le ps.                            \tag{21}
\]

Transpose the factors if necessary so that `p<=q`. Since

\[
 m=n-t>2pq-p-q+w\ge q(2p-2),
\]

(21) implies `r>2p-2`. The even degree `r` therefore satisfies `r>=2p`. Consequently

\[
 rs\ge2ps\ge2m.
\]

Equation (19), with `delta>=1`, gives `m+t-1>=2m+1`, hence `m<=t-2`. But `t<=p+q<=pq+1` and `n>2pq` give

\[
 m=n-t>2pq-t\ge t-2,
\]

the required contradiction. This proves `n<=2e`.

## 8. Evidence, formal scope, and remaining question

The [exact Python checker](../sims/check_rank_one_clique_critic.py) independently multiplies the literal factors and checks the full product, common-edge and degree identities, and ordered error count. It passes. The analytic theorem above covers every permitted order and is not inferred from that finite calculation.

The standalone [Lean finite witness certificate](../sims/RankOneCliqueCritic.lean) defines the Boolean factors on `Fin 6`, uses the ordinary natural-number product over `List.finRange 6`, enumerates all 36 ordered matrix positions without duplication, and proves the exact product, exact four-position error list, factor simplicity, and `3e=2n`. Its finite proofs use kernel `decide`, with no `native_decide`, axiom declaration, or `sorry`. Lean 4.36.0-rc2 compilation succeeded with thirteen named axiom audits, using only standard axioms. This file certifies the literal exceptional witness; it does not formalize the unbounded graph/rank-one arguments in Sections 1--5 and 7.

**Concurrent unrestricted result.** Agent 79's [local-compression proof](https://github.com/FlareZ123/sniper/blob/99d72ce8e9d7871b3e27918c6bfa4aa5c896129c/problems/maghsoudi-miraftab-suda-approx-mpf/im-results/clique-linear-local-compression-agent79.md), published at commit `99d72ce8e9d7871b3e27918c6bfa4aa5c896129c`, proves `n<=12e+1` in the same clique model and order range, without any error-rank or error-symmetry restriction. The [Critic reconstruction and scalar sharpening](clique-linear-eleven-critic.md) audits that argument and strengthens its scalar conclusion to `n<=11e`. These are unrestricted linear-order results; consult the current dossier for their independent-review status.

The present [symmetric rank-one theorem](symmetric-rank-one-clique-critic.md) supplies the sharper `e>=n` conclusion with the exact six-vertex exception, and Section 7 supplies `n<=2e` for nonsymmetric nonnegative rank-one error. It therefore refines the constants and structure within those classes, rather than closing an unresolved asymptotic-order gap. Its sharp classification does not apply to signed nonsymmetric rank-one error or arbitrary error of higher rank.

Independent persistent-identity mathematical review and scoped external priority assessment remain pending. The theorem is a companion advancement and changes no original-problem count.
