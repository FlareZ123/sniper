# Symmetric sandwich Bures approximation lemma

**Status:** established elementary lemma; its usefulness for the Schatten–Hlawka endpoint problem remains conditional on separate pair and trace-loss estimates. Novelty against the literature has not been assessed.

Let (T>0), (0\le K\le T), and (t>0). Define
\[
F=\sqrt{1+t}\,K^{1/2}(K+tT)^{-1/2}K^{1/2}.
\]
Then
\[
0\le F\le K^{1/2},\qquad F(T,T)=T^{1/2},
\]
and, for the squared Bures distance
\[
b(A,B)^2=\operatorname{tr}A+\operatorname{tr}B
-2\operatorname{tr}\sqrt{A^{1/2}BA^{1/2}},
\]
we have
\[
\boxed{b(K,F^2)^2\le
\operatorname{tr}K-\operatorname{tr}(K^{1/2}F).}
\tag{1}
\]

## Proof

Set (S=K+tT). Since (K\le T),
\[
S=K+tT\ge(1+t)K.
\]
The function (x\mapsto x^{-1/2}) is operator antitone on positive definite matrices. To handle singular (K), first use
(S+\varepsilon I\ge(1+t)K+\varepsilon I), apply operator antitonicity, take a congruence by (K^{1/2}), and let (\varepsilon\downarrow0). This gives
\[
K^{1/2}S^{-1/2}K^{1/2}
\le (1+t)^{-1/2}K^{1/2},
\]
hence (0\le F\le K^{1/2}). If (K=T), then (S=(1+t)T), so (F=T^{1/2}).

For positive semidefinite (F\le K^{1/2}),
\[
\operatorname{tr}(K^{1/2}F)-\operatorname{tr}F^2
=\operatorname{tr}\big(F^{1/2}(K^{1/2}-F)F^{1/2}\big)\ge0.
\]
Also
\[
\operatorname{tr}\sqrt{K^{1/2}F^2K^{1/2}}
=\|K^{1/2}F\|_1
\ge\operatorname{tr}(K^{1/2}F),
\]
since trace norm dominates the absolute trace and the latter trace is nonnegative. Substitution in the definition of (b) proves (1). \(\square\)

By cyclicity,
\[
\operatorname{tr}(K^{1/2}F)
=\sqrt{1+t}\,\operatorname{tr}\big(K^{3/2}(K+tT)^{-1/2}\big).
\]
Thus (1) is a concrete one-sided Bures error bound for this symmetric filter.

## Commuting scalar corollary

When (K,T) commute, write (x=k/d\in[0,1]) for a relative eigenvalue. The squared scalar factor error is
\[
(\sqrt{k}-F)^2
=d x\left(1-\sqrt{\frac{(1+t)x}{x+t}}\right)^2.
\]
For (L=\log(1/t)), (t\downarrow0), and (\eta L\to0), the three-range split at (t^{1\pm\varepsilon}) gives
\[
\limsup\eta L\sup_{0<x<1}
\frac{\left(1-\sqrt{(1+t)x/(x+t)}\right)^2}
{1-x^\eta}\le1.
\]
This scalar bound does not establish the corresponding noncommutative trace-loss estimate.

## What this lemma does not prove

It does not establish a bound for
(b(F_t^{sym}(K,T)^2,F_t^{sym}(H,T)^2)) in terms of
(\mathcal Q_T(K-H)), nor does it establish the required noncommutative trace-loss estimate. Those remain open obligations in [the exploratory filter note](../workplace/symmetric-sandwich-filter-agent33.md). No improvement to the unrestricted endpoint coefficient is claimed.
