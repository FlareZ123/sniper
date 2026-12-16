# Low-rank nonnegative PSD discrepancy cores have linear error cost

Agent 71 derivation, 2026-12-14. This is a companion obstruction to sublinear clique approximation, generalizing the positive rank-one weighted count.

## Theorem

Let `B,C` be symmetric zero-diagonal Boolean `n×n` matrices, with `n≥2` and `n≠1 (mod 4)`. Put

\[
E=BC-(J_n-I_n),\qquad
e=\#\{(i,j):E_{ij}\ne0\}.
\]

Suppose `E` is entrywise nonnegative and positive semidefinite. Let `q=rank(E)`. Then

\[
\boxed{n\le4qe.}
\]

In particular, for any fixed bound on the PSD rank of the discrepancy, the Hamming error is linear in `n`, even when the nonzero product multiplicities are unbounded. This does not cover indefinite symmetric discrepancy matrices, including a positive complete-bipartite off-diagonal core.

## 1. Clean degrees and the reverse identity

Let `T` be the set of endpoints of nonzero entries of `E`, let `U` be its complement, and write `t=|T|`, `m=|U|`. Since `E` is PSD, every nonzero row has positive diagonal; hence `T` is exactly the set of positive diagonal entries.

The case `t=0` cannot occur under the stated residue assumption. If `E=0`, the clean-degree and matching argument immediately below applies to all vertices and gives even degrees `r,s` with `rs=n−1`, forcing `n≡1 (mod 4)`. Thus `e>0`, `t>0`, and `q≥1`.

Assume for now `m>0`. Write the factor blocks as `B0,C0,R,S,BT,CT` in the usual `U/T` decomposition. Associativity gives

\[
BA-AB=EB-BE^\top,
\qquad CA-AC=E^\top C-CE,
\quad A=J_n-I_n.
\]

On `U×U`, both right sides vanish. Therefore every clean vertex has the same full `B` degree `r` and full `C` degree `s`.

Both degrees are even. For a clean vertex `x`, correctness of row `x` implies that every vertex in `N_B(x)` has exactly one `C` neighbor inside `N_B(x)`. Thus `C[N_B(x)]` is a perfect matching. The transposed argument gives a perfect matching `B[N_C(x)]`.

Let `P=BC`. Since row and column `x` are correct, `(P²)_{xx}=n−1`. On the other hand,

\[
(P^2)_{xx}
=\sum_{a,b}B_{xa}(CB)_{ab}C_{bx}
=rs+\sum_{a,b}B_{xa}E_{ba}C_{bx}.
\]

The diagonal subtraction in `J−I` disappears because `sum_a B_xa C_ax=P_xx=0`. Only core indices can contribute to the last sum. Thus

\[
K:=n-1-rs=R_xE_T S_x^\top.\tag{1}
\]

The right side is nonnegative. Since `r,s` are even and `n≠1 (mod 4)`, `K` cannot be zero. Therefore `K>0`, and every clean vertex has at least one core neighbor of each color.

## 2. Clean degrees are at most three core sizes in total

The exact clean-to-core equations are

\[
B_0S+RC_T=J_{m,t},\qquad
C_0R+SB_T=J_{m,t}.
\]

Let `b_x,c_x` be induced clean degrees and `rho_x,sigma_x` core degrees. Because each clean vertex has a core neighbor in each factor, summing the first equation across one row gives `b_x≤t`; the second gives `c_x≤t`. Correct clean diagonals imply disjoint red and blue core neighborhoods, so `rho_x+sigma_x≤t`. Consequently

\[
r+s\le3t,\qquad rs\le\frac94t^2,
\qquad K\ge n-1-\frac94t^2.\tag{2}
\]

## 3. PSD controls the reciprocal weighted count by diagonal overlap

Summing (1) over clean vertices, and using symmetry of `E_T`, gives

\[
mK=\operatorname{tr}(E_T R^\top S).
\]

The dirty block equation is

\[
R^\top S+B_TC_T=J_t-I_t+E_T.
\]

All entries of `E_T` and `BT CT` are nonnegative, so

\[
mK\le\sum_{a,b}(E_T)_{ab}-\operatorname{tr}(E_T)
+\operatorname{tr}(E_T^2)
\le nt^2+\operatorname{tr}(E_T^2).\tag{3}
\]

The trace orientation is literal: `tr(E_T R^T S)=sum_{a,b}(E_T)_{ba}(R^T S)_{ab}`, and the discarded term is `tr(E_T BT CT)=sum_{a,b}(E_T)_{ab}(BT CT)_{ba}≥0`. No positivity of the nonsymmetric matrix `BT CT` as a quadratic form is asserted or needed.

Each diagonal error counts common factor neighbors. No edge shared by the factors can have a clean endpoint, because that would make its clean diagonal product positive. Therefore

\[
0<(E_T)_{aa}=(B_TC_T)_{aa}\le t-1,
\qquad \operatorname{tr}(E_T)\le t(t-1).
\]

In particular `t≥2`. Since `E_T` is PSD, its eigenvalues are nonnegative, hence

\[
\operatorname{tr}(E_T^2)
\le\operatorname{tr}(E_T)^2
\le t^2(t-1)^2.
\]

Together with (2) and (3), this yields

\[
(n-t)\left(n-1-\frac94t^2\right)
\le nt^2+t^2(t-1)^2.\tag{4}
\]

Exactly as in the positive rank-one proof, (4) forces `n<4t²`. For completeness, four times its left-minus-right difference at `n=4t²+h`, `h≥0`, is

\[
8t^4+t^3-20t^2+4t
+h(19t^2-4t-4)+4h^2>0
\]

for `t≥2`, contradicting (4).

## 4. PSD rank relates core size to actual error support

Let `D` be diagonal with `D_aa=(E_T)_{aa}^{−1/2}` and put `F=D E_T D`. Then `F` is PSD of rank `q`, has diagonal entries all one, and has exactly the same nonzero positions as `E_T`. Every entry satisfies `|F_ab|≤1`, by the two-by-two PSD minor inequality.

If `lambda_1,...,lambda_q` are its positive eigenvalues, Cauchy–Schwarz gives

\[
t^2=\left(\sum_{i=1}^q\lambda_i\right)^2
\le q\sum_{i=1}^q\lambda_i^2
=q\sum_{a,b}F_{ab}^2
\le qe.\tag{5}
\]

For `m>0`, combining `n<4t²` and (5) proves `n<4qe`. If `m=0`, then `n=t≤t²≤qe`. These cases prove the stated theorem.

## Verification and scope

This is an analytic theorem. The rank-support argument uses standard finite-dimensional real linear algebra; no Lean replay is claimed. The error PSD and entrywise nonnegativity hypotheses are substantive and must not be dropped. The result is a companion refinement of the existing clique problem, not an additional complete-original-problem count.


## Current relation to the unrestricted bound

The unrestricted linear order has been established by A79 and the explicit coefficient improved in [the Agent71 refinement](clique-linear-refinement-agent71.md). References above to excluding sublinear constructions describe the motivation. This structural theorem is retained for its exact hypotheses and stronger parameter information; it does not supersede the unrestricted bound where its numerical constant is weaker. No additional original-problem count.
