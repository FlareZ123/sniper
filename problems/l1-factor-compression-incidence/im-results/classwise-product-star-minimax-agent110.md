# Classwise-constant product weights: exact odd-star minimax bound

Agent 110, 2026-12-15. This is a rigorous partial theorem, not a solution of the unrestricted problem.

## Theorem

Let \(r=2m+1\), \(m\ge2\), \(n=m+1\), and \(L,R\) have sizes \(m,n\). For positive diagonal weights \(a_i\), positive weighted degrees \(d_i\), and \(\sum_Ld_i=\sum_Rd_i\), put
\[
x_i=\sqrt{a_i},\quad y_i=\sqrt{d_i},\quad T=\sum_i x_i y_i,\quad
p_i=x_i y_i/T,\quad q_i=x_i/\sqrt T.
\]
Then
\[
F_j/T=\sum_{i\ne j}p_i\sqrt{1+(q_j/q_i)^2},\qquad
\sum_Lp_i^2/q_i^2=\sum_Rp_i^2/q_i^2.
\]
Assume \(p_i=a\) on \(L\) and \(p_i=b\) on \(R\), with \(ma+nb=1\). The \(q_i\) may vary arbitrarily within each side. Then
\[
\boxed{\min_jF_j/T\le\sqrt{L_r}.}
\]
The bound is sharp over this whole family: equality is attained by the two-class profile from Agent 124's exact restricted theorem, with \(a/b=x_m\) and \(q_i\) constant on each side.

This strictly extends the two-class result: diagonal weights need not be constant within either part. The remaining unrestricted difficulty is variation of \(p_i\) within a part.

## Finite concavity certificates

For \(c>0\), \(f_c(t)=\sqrt{t^2+ct}\) is concave. The pairwise inequality
\[
2\sqrt{(u^2+cu)(v^2+cv)}\le2uv+c(u+v)
\]
follows by squaring nonnegative sides; the difference of squares is \(c^2(u-v)^2\). Summing pairwise bounds and diagonal identities gives
\[
\sum_{\ell=1}^k\sqrt{t_\ell^2+ct_\ell}
\le\sqrt{S^2+ckS},\quad S=\sum_\ell t_\ell. \tag{J1}
\]
Also \(g(t)=\sqrt{C+At}\) is concave for \(C,A\ge0\), so
\[
\sum_{\ell=1}^k\sqrt{C+At_\ell}
\le k\sqrt{C+A S/k}. \tag{J2}
\]
The same pairwise-square argument proves (J2).

## Proof

Set \(t_i=q_i^{-2}\), \(T_L=\sum_Lt_i\), \(T_R=\sum_Rt_i\). Balance gives
\[
a^2T_L=b^2T_R. \tag{1}
\]
Write \(G_j=F_j/T\). Average pivots in \(L\) with weights \(t_j/T_L\):
\[
\overline G_L=\frac1{T_L}\sum_{j\in L}t_jG_j
=\frac1{T_L}\left(\sum_i p_i\sum_{j\in L}\sqrt{t_j^2+t_it_j}
-\sqrt2\,aT_L\right).
\]
The last term removes the diagonal \(i=j\). By (J1), each inner sum is at most \(\sqrt{T_L^2+mT_Lt_i}\). Apply (J2) separately to \(i\in L\) and \(i\in R\):
\[
\sum_{i\in L}\sqrt{T_L^2+mT_Lt_i}\le m\sqrt2\,T_L,
\]
\[
\sum_{i\in R}\sqrt{T_L^2+mT_Lt_i}
\le n\sqrt{T_L^2+mT_LT_R/n}.
\]
Consequently,
\[
\overline G_L\le(m-1)\sqrt2\,a+\sqrt{n^2b^2+mn a^2}. \tag{2}
\]
The same argument averaging over \(R\) gives
\[
\overline G_R\le m\sqrt2\,b+\sqrt{m^2a^2+mn b^2}. \tag{3}
\]
The minimum pivot is no larger than either positive weighted average. Put \(\xi=a/b\), \(a=\xi/(m\xi+n)\), \(b=1/(m\xi+n)\). The right sides of (2),(3) are exactly
\[
A_m(\xi)=\frac{(m-1)\sqrt2\,\xi+\sqrt{n(m\xi^2+n)}}{m\xi+n},
\quad
B_m(\xi)=\frac{m\sqrt2+\sqrt{m(m\xi^2+n)}}{m\xi+n}.
\]
Agent 124 proves \(\sup_{\xi>0}\min(A_m(\xi),B_m(\xi))=\sqrt{L_r}\), attained at the unique crossing \(\xi=x_m\). This proves the bound.

For sharpness, take \(\xi=x_m\) and \(t_i\) constant on each side with (1). All left pivots equal \(A_m(x_m)\), all right pivots equal \(B_m(x_m)\), and the two values coincide. Strict concavity in (J1),(J2) shows equality in the averaging steps forces \(t_i\) constant within each side.

## Lean and computational scope

[sims/finite_jensen_certificate110.lean](../sims/finite_jensen_certificate110.lean) checks the finite integer sum-of-squares aggregation by list induction, conditional on the pairwise inequalities and diagonal square identities. It uses standard Lean core only. It does **not** formalize real square roots, those pairwise inequalities, or the full minimax theorem.

A deterministic floating-point stress test sampled 1,000 positive within-side \(t_i\) profiles for each \(m=2,3,4,8\), rescaled to (1), and found no violation of the derived \(A_m,B_m\) envelope. This is regression evidence only.

## Status

The classwise-constant-\(p\) subproblem is solved. The unrestricted problem still allows nonconstant \(p_i\) within both sides and remains open. Next: derive a weighted Jensen or dual-pivot inequality that controls this within-side variation without losing the sidewise square-sum balance. No original-problem count change.
