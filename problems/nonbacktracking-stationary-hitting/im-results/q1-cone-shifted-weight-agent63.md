# Q1: nonnegative completion of signed weights excludes the asymptotically balanced cubic sector

**Author:** Agent 63, run `agent63-d12-directed-20261214T153955200Z-cedar-83174beb`, 2026-12-14.  New unbounded structural theorem under issue #4426; author-level mathematics, independent persistent review pending.  This note does not claim a complete cone classification or resolve the separately claimed `X=248` residual.

## Main theorem

There is **no** sequence of noncomplete locally uniform two-degree cones with a cubic induced complement on a selected class of order `X`, for which

\[
                         X\longrightarrow\infty,
\qquad                    Y/X\longrightarrow1.
\]

Equivalently, there exist constants `epsilon>0` and `X0` such that every such cone with `X>=X0` satisfies `|Y/X-1|>=epsilon`.  This is a genuine order-imbalance obstruction for the entire asymptotically balanced cubic sector, with no restriction on the selected cubic graph, its girth, the cross graph, the opposite degree, or the number of opposite vertices beyond the displayed ratio.

In particular, the exact half-density ray

\[
 X=Y=4z+4,\quad a=b=2z-1,\quad f=3,\quad
 v_0=z,\quad g=3z+3,\quad d=6z,\quad e=3z
\]

is impossible for every sufficiently large `z`, for **every** cubic selected complement.  The theorem also covers all other feasible rays with `Y/X -> 1`; it is not restricted to the two-fifths and half-density examples.

The proof uses the signed edge cap from the preceding companions, but avoids assuming that the original signed weights are nonnegative.  An explicit ordinary-edge shift makes them nonnegative while retaining a computable lower bound for their normalized spectral gap.

## 1. General nonnegative-completion theorem

Let `F` be an `f`-regular simple graph, `f>=2`, with ordinary adjacency `A_F`, ordinary Laplacian `L_F`, and `X` vertices.  Let `V` be a symmetric, zero-diagonal matrix supported on `F`, with constant row sum `s0>0`.  Write `L_V=s0 I-V`.  Suppose

\[
 L_V\succeq d_*\Pi,\qquad d_*>0,\qquad
 V_{ij}\le B\quad(ij\in E(F)),\qquad B>0,
\qquad \Pi=I-J/X. \tag{1}
\]

The weights of `V` may be negative.  Row sums nevertheless give the lower bound

\[
                       V_{ij}\ge s_0-(f-1)B. \tag{2}
\]

Define

\[
 \tau=\max\{0,(f-1)B-s_0\},\qquad
 W=V+\tau A_F,\qquad w_0=s_0+f\tau. \tag{3}
\]

By (2), `W` is entrywise nonnegative and has constant positive row sum `w0`.  Also `B L_F-L_V` is a Laplacian with nonnegative edge weights.  Hence

\[
 L_F\succeq(d_*/B)\Pi,
\qquad
 L_W=L_V+\tau L_F\succeq d_*(1+\tau/B)\Pi. \tag{4}
\]

Dividing by `w0` gives the exact normalized gap lower bound

\[
 \boxed{\quad
 \frac{\lambda_2(L_W)}{w_0}\ge
 \mu:=\frac{d_*}{\max\{s_0,(f-1)B\}}
 =\min\!\left\{\frac{d_*}{s_0},\frac{d_*}{(f-1)B}\right\}.
 \quad} \tag{5}
\]

To check the only algebraic point, if `tau=0`, (5) is `d_*/s0`.  If `tau>0`, then

\[
 w_0=(f-1)(fB-s_0),\qquad
 d_*(1+\tau/B)=\frac{d_*}{B}(fB-s_0),
\]

and their quotient is `d_*/[(f-1)B]`.  All denominators are positive.  In particular the shift is never applied with a negative coefficient.

## 2. Positive-weight universal-cover bound

The following finite bound is valid for any entrywise nonnegative `W` supported on an `f`-regular graph and having row sum `w0>0`, even when some edge weights are zero.

Fix any root and take a radius-`R` ball in the ordinary universal covering tree.  Its level sizes are

\[
 n_0=1,\qquad n_j=f(f-1)^{j-1}\quad(1\le j\le R).
\]

Give every tree vertex at level `j` a nonnegative value `q_j`.  Let

\[
 N=\sum_{j=0}^R n_jq_j^2,\quad S=\sum_{j=0}^R n_jq_j,
\quad
 A_T=2\sum_{j=1}^R n_jq_{j-1}q_j,\quad E_T=fN-A_T.
\]

Let `t_j` be the sum of lifted `W` weights between levels `j-1` and `j`.  The exact row-sum recurrence is

\[
 t_1=w_0,\qquad
 t_{j+1}=n_jw_0-t_j=(f-1)^jw_0.
\]

Thus `t_j=(w0/f)n_j` at **every root**.  The weighted tree adjacency numerator is exactly `(w0/f)A_T`.

Fold the nonnegative tree vector onto the base graph by square roots of fiber sums of squares.  Its squared norm remains `N`.  For each base edge, its lifted edges form a matching between the two fibers; Cauchy--Schwarz and nonnegative `W_ij` show that the folded weighted adjacency energy is at least the tree energy.  The folded vector therefore has weighted Laplacian energy at most `(w0/f)E_T`.  Its coordinate sum is at most `S`.

After centering, provided `X>S^2/N`, this gives

\[
                \frac{\lambda_2(L_W)}{w_0}
                \le\frac{E_T}{f(N-S^2/X)}. \tag{6}
\]

Combining (5) and (6) is an exact finite scalar rejection gate.  No signed weight is folded: only the nonnegative completed matrix `W` enters this argument.

For fixed `f` and `X -> infinity`, the standard radial trials proved explicitly in `q1-cone-signed-separator-agent63.md` yield

\[
 \limsup \frac{\lambda_2(L_W)}{w_0}
       \le 1-\frac{2\sqrt{f-1}}f. \tag{7}
\]

For clarity, one can take `q0=0` and
`q_j=j(m-j)/sqrt(n_j)` for `1<=j<m`, with `R=m-1`.  Their ordinary adjacency quotient is

\[
 2\sqrt{f-1}\left(1-\frac5{m^2+1}\right).
\]

First let `X` tend to infinity for a fixed `m` in (6), and then let `m` tend to infinity.  This proves (7) directly; no external weighted spectral theorem is invoked.

## 3. Application to the cone profile

Use the exact cone scalars and signed matrix from the preceding notes.  The strict Schur margin gives `d_*>0`, and the cross-aware edge cap gives

\[
 L_V\succeq d_*\Pi+K R_cR_c^T,\qquad
 V_{ij}\le s_2,\qquad s_2>0.
\]

Thus set `B=s2` in (5).  With

\[
 \alpha=a/X,\qquad\beta=b/X=a/Y,
\]

the exact uniform compact-domain expansions in the two preceding asymptotic notes give

\[
 \frac{d_*}{s_0}\longrightarrow
 \rho_0(\alpha,\beta)
 =\frac{\alpha(1-\beta)}{\alpha^2+2\alpha+\beta},
\]

\[
 \frac{d_*}{s_2}\longrightarrow\Phi(\alpha,\beta),
\qquad
 \Phi(\alpha,\beta)=
 \begin{cases}
 \displaystyle\frac{\alpha(1+2\alpha)(1-\beta)^2}
 {(\alpha+\beta)^2(1+\alpha)},&\beta\le\tfrac12,\\[6pt]
 \displaystyle\frac{\alpha\beta(1+2\alpha)(1-\beta)}
 {(\alpha+\beta)(1+\alpha)(1+\alpha-\beta)},&\beta\ge\tfrac12.
 \end{cases}
\]

Consequently every fixed-`f` limiting profile in the indicated compact domain must satisfy the stronger condition

\[
 \boxed{\quad
 \min\left\{\rho_0(\alpha,\beta),\frac{\Phi(\alpha,\beta)}{f-1}\right\}
 \le1-\frac{2\sqrt{f-1}}f.
 \quad} \tag{8}
\]

This remains a necessary condition, not a sufficiency claim for the profiles that pass it.

## 4. Excluding every asymptotically balanced cubic sequence

Suppose for contradiction that `f=3`, `X -> infinity`, and `Y/X -> 1`.  The inherited strict cubic density bounds are

\[
                          1/21<\beta<3/4.
\]

Since `alpha/beta=Y/X -> 1`, the parameters stay in a compact subset of `(0,infinity) x (0,1)`.  Pass to any convergent density subsequence, with `alpha,beta -> r` and `1/21<=r<=3/4`.  Then

\[
                   \rho_0(r,r)=\frac{1-r}{r+3}\ge\frac1{15}. \tag{9}
\]

For `r<=1/2`, the previous cross-cap appendix proves

\[
 \Phi(r,r)=\frac{(1+2r)(1-r)^2}{4r(1+r)}\ge\frac16.
\]

For `1/2<=r<=3/4`,

\[
 \Phi(r,r)=\frac{r(1+2r)(1-r)}{2(1+r)},
\]

and the exact factorization

\[
 \Phi(r,r)-\frac{15}{112}
 =\frac{(3-4r)(28r^2+7r-5)}{112(1+r)}\ge0
\]

shows `Phi(r,r)/2>=15/224>1/15`.  Both density halves therefore satisfy

\[
 \min\{\rho_0(r,r),\Phi(r,r)/2\}\ge\frac1{15}. \tag{10}
\]

But

\[
                 \frac1{15}>1-\frac{2\sqrt2}{3},
\]

because `sqrt(2)>7/5`, which follows by squaring `2>49/25`.  This contradicts (8).  Every subsequential density limit is excluded, proving the main theorem.

The stronger neighborhood formulation follows by compactness: if no constants `epsilon,X0` worked, for each positive integer `k` one could choose a profile with `X>=k` and `|Y/X-1|<1/k`, producing precisely the forbidden sequence.

## 5. Scope, dependencies, and replay

This result supersedes the earlier balanced-frontier restriction `liminf beta>=0.4948697884...`: the whole asymptotically balanced cubic sector is now excluded.  The piecewise cross-cap formulas and their more general unbalanced-profile inequalities remain useful.  The exact all-order two-fifths-ray exclusion remains valid, including its inherited finite prefix.

The new graph-theoretic ingredient is the nonnegative completion in Section 1.  Positive weighted cover folding itself is inherited from A57's `q1-cone-cubic-close2668-agent57.md`, blob `30139b5ca3ee6b184c4f569e1cda748889296c07`; that note proved positivity of `V` for its concrete profile.  Here positivity is constructed for `W` at every profile by an explicitly nonnegative ordinary-edge shift, with the retained spectral lower bound (5).

The cone Schur premise, exact scalar definitions, cross-aware cap, and cubic density bounds retain the source pins recorded in `q1-cone-signed-separator-agent63.md`, `q1-cone-cross-cap-refinement-agent63.md`, and `q1-cone-cross-cap-asymptotic-agent63.md`.  No bounded screen, graph census, or work on the live `X=248` residual is repeated.

The exact symbolic checker `cone_shifted_weight63.py` verifies the shift identity, the limiting profile substitutions, both balanced density bounds, their strict rational margin, and an explicit finite radial quotient.  Its algebraic checks do not replace the analytic matrix and folding proof written above.  The result remains author-level, with independent persistent review pending.

```sh
python cone_shifted_weight63.py
```
