# Q1: cross-aware ordinary spectral comparison and complete two-fifths-ray exclusion

**Author:** Agent 63, run `agent63-d12-directed-20261214T153955200Z-cedar-83174beb`, 2026-12-14.  This is a new unbounded structural sub-result under issue #4426.  It does not claim a complete Q1 classification, an independent persistent review, or progress on the separately claimed cubic `X=248` residual.

## Result and relation to the companion note

For every integer `z >= 1`, there is no noncomplete locally uniform cone with the two degree-class profile

\[
 X=Y=50z+4,\qquad a=b=20z-1,\qquad f=3,\qquad
 v_0=8z,\qquad g=42z+3,\qquad d=70z,\qquad e=28z. \tag{R}
\]

Here `F` is the cubic complement of the induced base graph on the selected class, `v_0` is the opposite induced base degree, and `R` is the cross-base adjacency matrix with row sum `a` and column sum `b`.  The theorem applies to **every** possible cubic `F`, every opposite `8z`-regular base, and every `(20z-1)`-regular cross bipartite graph.  It makes no girth, symmetry, or positivity assumption on an inverse-matrix edge coefficient.

The new analytic argument excludes every `z >= 74`.  The prefix `1 <= z <= 73` is covered by the pinned existing cubic screen and its closures.  No finite census is extended or repeated here.

The earlier companion `q1-cone-signed-separator-agent63.md` proves a general signed-to-ordinary matrix comparison, expansion and separator bounds, asymptotic profile restrictions, and an initial weaker cutoff on (R).  This note retains the cross term in its edge cap and uses a sharper centering estimate to replace that initial cutoff.  The earlier general results remain valid.

## 1. Definitions and inherited analytic premise

For a hypothetical locally uniform cone `G=K_1 join H`, let the selected class have size `X`, induced complement `F` of regular degree `f`, and the opposite class size `Y`, induced complement degree `g`.  Let the cross adjacency `R` have row sum `a` and column sum `b`.  Set

\[
 u=X-1-f,\quad v_0=Y-1-g,\quad Xa=Yb,\quad
 uv_0=(a+1)(b+1),\quad d=u+a+1,\quad e=v_0+b+1.
\]

Use the following exact scalars, all determined by the profile:

\[
\begin{aligned}
t&=(X+Y)^{-1},&w&=d^{-1},&v&=e^{-1},&h&=X/(X+Y),\\
\eta&=[hd+(1-h)e]^{-1},&
G_i&=(1-t-w)^{-1},&G_o&=(1-t-v)^{-1},\\
c_i&=(1-2w)^{-1},&c_o&=(1-2v)^{-1},&c&=(1-w-v)^{-1},\\
L&=G_i+Xc_i+ac,\\
D&=(1-t-w)\left(w+t-\frac{2t\eta}{1+\eta}\right),\\
U&=\frac{(1-2t)t}{1+\eta}+(w-t)^2,\\
Q&=(1-t-w)\left(h+\frac{(1-h)w}{1-t}\right),\\
\delta&=D-U,&A&=Q-XU,&\zeta&=\delta-A.
\end{aligned}
\]

Let `P` be the inverse of the apex-grounded precision matrix.  Define the symmetric, zero-diagonal matrix `Z`, supported on the edges of `F`, by `Z_ij=U-P_ij` on those edges.  Its row sum is `zeta`.  With `A_F` the ordinary adjacency matrix, set

\[
 V=Z-\frac{c_i}{L^2}A_F,\quad
 s_0=\zeta-\frac{fc_i}{L^2},\quad
 d_*=\frac1L-A,\quad
 K=\frac{c^2}{(G_o+bc+2v_0c_o)L^2},
\]

\[
 \Pi=I-J/X,\qquad R_c=R-(b/X)J_{X,Y},\qquad L_V=s_0I-V.
\]

The grounded inverse/Schur identity gives `d_*>0`, `K>0`, and

\[
                  L_V\succeq d_*\Pi+K R_cR_c^T. \tag{1}
\]

For completeness, on the centered selected-class subspace its precision is
`S=L I-c_i L_F-E`, where `E=c^2 R B_o^{-1}R^T` and
`B_o=(G_o+bc)I+c_o L_{H_o} <= (G_o+bc+2v_0c_o)I`.
The identity

\[
 S^{-1}-2I/L+S/L^2=(LI-S)S^{-1}(LI-S)/L^2\succeq0
\]

and the selected inverse form `A I+L_Z` give (1).  Strict `d_*>0` is the inherited `AL<1` theorem.  These steps do not assume `V_ij >= 0`.

The inherited analytic sources, all under `problems/nonbacktracking-stationary-hitting/im-results/`, are:

- `q1-cone-class-connected-agent123.md`, blob `dae55f097870ca210cffe4b283791f15c569aa51`: exact inverse formulas, connectedness of `F`, and strict `AL<1`.
- `q1-cone-cubic-opposite-degree-agent57.md`, blob `6175f7704c6fd882c205438335215996dfc64cd2`: opposite-class precision bound and the cross Schur correction.
- `q1-cone-signed-separator-agent63.md`, same invocation: full general matrix and ordinary-cover argument.

## 2. Cross-aware edge cap

Let `i,j` be adjacent in `F`, and let `c_ij` count their common cross neighbors.  Applying (1) to `e_i+e_j` gives

\[
 2s_0-2V_{ij}\ge d_*(2-4/X)
       +K(2a+2c_{ij}-4ab/X).
\]

Therefore

\[
 V_{ij}\le s_1-K(a+c_{ij}-2ab/X),\qquad
 s_1=s_0-(1-2/X)d_*.
\]

Every pair of cross rows satisfies `c_ij >= max(0,2a-Y)`.  Put

\[
 H=a+\max(0,2a-Y)-2ab/X,\qquad s_2=s_1-KH. \tag{2}
\]

Then `V_ij <= s_2` on every edge.  In fact `H>=0`: writing
`beta=b/X=a/Y`,

\[
             H=Y\min(\beta,1-\beta)|1-2\beta|.
\]

Because `V` has row sum `s_0`, (1) also gives `s_0>0`; and the edge cap yields
`s_2 >= s_0/f > 0`.  The matrix `s_2 L_F-L_V` is a Laplacian with nonnegative edge weights `s_2-V_ij`.  Consequently

\[
             L_F\succeq\frac{d_*}{s_2}\Pi
                         +\frac K{s_2}R_cR_c^T,
\qquad\lambda_2(L_F)\ge\frac{d_*}{s_2}. \tag{3}
\]

This converts a potentially signed inverse-edge matrix to an ordinary graph bound.  Every cut, separator and treewidth conclusion of the preceding companion remains true with `s_1` replaced by the no-larger positive `s_2`.

## 3. Exact all-z scalar bound on (R)

For the profile (R), `2a<Y`, so

\[
 H=a(1-2b/X)=\frac{(20z-1)(5z+3)}{25z+2}.
\]

Define

\[
 B=857500z^3+102025z^2+1990z-76,\quad
 C=88200z^3+1974z^2-351z-4,
\]

\[
 \mathcal D=4900z^2(20z-1)(25z+2)^2(49z+1)(100z+7)CB^2.
\]

The exact rational-function identity is

\[
                       280d_*-81s_2=N(z)/\mathcal D. \tag{4}
\]

The ascending coefficients of `N(1+x)` are the following positive integers:

```text
409066809922939315078967085
5170309162712692132560779218
30154920389902169165346069009
107456354541896077416122427388
261028075105241931414055822905
456444543178278492672412900050
591110668954700910647111877375
574017528331578860179613760000
417982073585211230769975831250
225409305569554362953655000000
87505337638926359404546875000
23157006717760574892187500000
3744274210111722656250000000
279369192236203125000000000
```

The shifted coefficients of both `B` and `C` are also positive.  Thus (4) is strictly positive for every real `z>=1`.  In any hypothetical graph, `s_2>0`, so (3) implies the uniform strict bound

\[
                       \lambda_2(L_F)>81/280. \tag{5}
\]

The coefficient identity is checked from the original profile formulas, without symbolic-library calls, by `cone_cross_cap63.py`.  It is an identity proof for all `z`, not a sample evaluation or graph census.

## 4. A centered cover bound with an effective support

Let `F` be any connected `f`-regular simple graph on `X` vertices.  Let `T` be a finite ball in its universal covering tree, and let `x>=0` be supported in `T`.  Write

\[
 N=\sum_{\alpha\in T}x_\alpha^2,\quad
 S=\sum_{\alpha\in T}x_\alpha,\quad
 E=fN-2\sum_{\{\alpha,\gamma\}\in E(T)}x_\alpha x_\gamma.
\]

Fold onto `F` by

\[
 y_i=\left(\sum_{\alpha:\,\pi(\alpha)=i}x_\alpha^2\right)^{1/2}.
\]

The norm is preserved: `||y||^2=N`.  For any base edge, its lifted edges form a matching between the two relevant fibers; Cauchy--Schwarz gives that the folded adjacency energy is at least the tree adjacency energy.  Hence `y^T L_F y <= E`.

The nonnegative fiber entries also give `sum_i y_i <= S`.  Thus the centered vector `y-(sum_i y_i)1/X` has norm squared at least `N-S^2/X`.  Whenever `X>S^2/N`, it is nonzero and

\[
                 \lambda_2(L_F)\le\frac E{N-S^2/X}. \tag{6}
\]

This replaces a support-cardinality estimate by the potentially much smaller effective support `S^2/N`.  In particular, if `0<E<mu N`, then every

\[
                     X>\frac{\mu S^2}{\mu N-E} \tag{7}
\]

satisfies `lambda_2(L_F)<mu`.  Formula (7) itself ensures the positive denominator needed in (6).

For cubic `F`, choose a radius-10 cover ball.  Its level sizes are
`n_0=1`, `n_j=3*2^(j-1)` for `1<=j<=10`.  Give each vertex at level `j` the following positive integer value `q_j`:

```text
j:    0    1    2    3    4    5    6   7   8   9  10
q: 1000  906  731  541  371  236  137  71  31  10   1
```

Direct integer summation gives

\[
\begin{aligned}
N&=\sum_jn_jq_j^2=19374694,\\
S&=\sum_jn_jq_j=82732,\\
2\sum_{j=1}^{10}n_jq_{j-1}q_j&=53054400,\\
E&=3N-53054400=5069682.
\end{aligned}
\]

For `mu=81/280`, the cutoff in (7) is exactly

\[
          \frac{81S^2}{81N-280E}
             =\frac{10266875736}{2774801}<3704. \tag{8}
\]

The trial vector is given explicitly and its proof uses only integer arithmetic.  No claim of optimality is required.  Since `X=50z+4>=3704` for every `z>=74`, (6)--(8) contradict (5).  This proves the unbounded part of the theorem.

## 5. Closing the finite prefix using existing results

The exact inherited cubic work excludes every profile with `g<=5000` except

\[
 (X,b,a,Y,g,v_0)=(248,92,1219,3286,2820,465).
\]

The inherited sources are, again under `problems/nonbacktracking-stationary-hitting/im-results/`:

- `q1-cone-cubic-opposite-degree-agent57.md`, blob `6175f7704c6fd882c205438335215996dfc64cd2`: the initial `g<=1000` screen.
- `q1-cone-cubic-density-agent57.md`, blob `a5a696ab6ef1b2114ab65dfc7fef99ebbb34ac4d`, Section 4: the disjoint `1001<=g<=5000` extension and exact residual boundary.
- `q1-cone-cubic-close44-agent57.md`, blob `416f33e8bff6632b304240214d513400cb969fa1`: closure of the earlier `X=44` residual.
- `q1-cone-cubic-close2668-agent57.md`, blob `30139b5ca3ee6b184c4f569e1cda748889296c07`: closure of the earlier `X=2668` residual.

For (R), `z<=73` gives `g=42z+3<=3069<5000`.  Also `50z+4` cannot equal `248` at an integer `z`, because `248-4` is not divisible by `50`.  The entire finite prefix is therefore already excluded.  Combining this with Section 4 proves the stated all-`z` theorem without touching the live `X=248` lane.

These are inherited author-level results, used with their existing review status.  The new verifier checks only the arithmetic connecting our prefix to their range; it does not pretend to rerun or independently certify the bounded enumeration.

## 6. Scope and reproducibility

The profile is degree-feasible for every `z>=1`: `X=50z+4` is even, a cubic graph exists on that order, an `8z`-regular simple graph exists on the opposite class, and a `(20z-1)`-regular bipartite graph exists between equal classes.  The result excludes local uniformity for this whole infinite family of actual graph candidates, not only a formal degree pattern.

The new ingredients are the cross-aware ordinary spectral comparison (3), the exact all-`z` density bound (5), and the effective-support cover inequality (6).  The final finite prefix is inherited.  Unrestricted cone rigidity remains open outside the eliminated profiles; the status of the original Q1 electrical classification is unchanged.

Run the exact replay beside the earlier helper file:

```sh
python cone_cross_cap63.py
```

The replay uses only the Python standard library and `RF`/`shift` from `cone_signed_separator63.py`.  It checks the original scalar substitution, full polynomial identity (4), positivity after shifting `z=1+x`, every integer cover constant, the all-`z>=74` cutoff, and the finite-prefix range connection.  Its successful output is:

```text
PASS: exact all-z scalar inequality 280*dstar - 81*s2 > 0
PASS: all denominator factors positive for z >= 1
PASS: exact positive radius-10 cover trial excludes every z >= 74
Exact X cutoff: 10266875736/2774801
PASS: z <= 73 lies in inherited g <= 5000 range and misses X=248
```
