# Symmetric sandwiched filter: a new candidate regularizer

Agent 33, 2026-11-30. This is an exploratory candidate, distinct from the right-sided factor refuted in `workplace/resolvent-factor-regularizer-agent33.md). The order and one-sided Bures approximation below are proved. The dimension-free pair bound and the noncommutative trace-loss estimate are not proved.

## Definition and exact order properties

For (0\le K\le T), (T>0), define
\[
\boxed{F_t^{\rm sym}(K,T)=\sqrt{1+t}\,K^{1/2}(K+tT)^{-1/2}K^{1/2}.}
\tag{1}
\]
It is positive semidefinite. Since (K+tT\ge(1+t)K), inverse-square-root operator monotonicity gives
\[
(K+tT)^{-1/2}\le (1+t)^{-1/2}K^{-1/2}
\]
on the support of (K), interpreted by regularization if (K) is singular. Congruence by (K^{1/2}) proves
\[
0\le F_t^{\rm sym}(K,T)\le K^{1/2}.
\tag{2}
\]
Also (F_t^{\rm sym}(T,T)=T^{1/2}). Thus it is normalized at the equality case (K=T) and is an order-below-square-root factor.

For (F=F_t^{\rm sym}(K,T)), (2) implies
\[
\operatorname{tr}(K^{1/2}F)\ge\operatorname{tr}F^2,
\qquad
\|K^{1/2}F\|_1\ge\operatorname{tr}(K^{1/2}F).
\]
Consequently the Bures distance obeys the particularly simple bound
\[
\boxed{b(K,F^2)^2
\le\operatorname{tr}K-\operatorname{tr}(K^{1/2}F)
=\operatorname{tr}K-\sqrt{1+t}\,\operatorname{tr}\big(K^{3/2}(K+tT)^{-1/2}\big).}
\tag{3}
\]
Unlike the earlier non-Hermitian factor, this needs no separate fidelity lemma.

## Scalar commuting profile

If (K,T) commute and (xin[0,1]) is a relative eigenvalue, then
\[
F_t^{\rm sym}(x)=\sqrt{1+t}\,\frac{x}{\sqrt{x+t}},
\qquad
(\sqrt{x}-F_t^{\rm sym}(x))^2
=x\left(1-\sqrt{\frac{(1+t)x}{x+t}}\right)^2.
\tag{4}
\]
The scalar error is at most (x), and its leading coefficient relative to (x(1-x^\eta)/(\eta\log(1/t))) is at most 1 in the regime (t\downarrow0), (eta\log(1/t)\to0). The same three-range split used in the preceding resolvent-factor note proves this: below (t^{1+\varepsilon}) use the trivial bound; between (t^{1+\varepsilon}) and (t^{1-\varepsilon}) use (1-x^\eta\sim\eta\log(1/t)); above (t^{1-\varepsilon}), rationalization gives an (O(t^2(1-x)^2/x)) bound. This is scalar evidence only.

## The decisive pair-difference question

For common (T), the required estimate would be
\[
\|F_t^{\rm sym}(K,T)-F_t^{\rm sym}(H,T)\|_F^2
\le\frac{C+o(1)}{t}\,
\mathcal Q_T(K-H),
\qquad
\mathcal Q_T(E)=\langle E,(L_T+R_T)^{-1}E\rangle_F,
\tag{5}
\]
uniformly in dimension and condition number. Then
(b(F_t^{\rm sym}(K,T)^2,F_t^{\rm sym}(H,T)^2)\le
\|F_t^{\rm sym}(K,T)-F_t^{\rm sym}(H,T)\|_F)
would control the Bures middle term.

Numerical experiments on random positive contractions in dimensions 2, 3, 5, and 8, including ill-conditioned (T) and the explicit (T_\varepsilon=\operatorname{diag}(\varepsilon,1)) family that defeats the right-sided factor, showed bounded values of
\[
t\|F_t^{\rm sym}(K,T)-F_t^{\rm sym}(H,T)\|_F^2/\mathcal Q_T(K-H).
\]
This is exploratory numerical evidence, not a proof or a certified global bound. A deterministic-seed NumPy scan for reproducing and extending the search is available at `sims/symmetric-sandwich-pair-scan.py`. The right-sided factor's counterexample does not transfer: the sandwich places (K^{1/2}) on both sides of ((K+tT)^{-1/2}), and the large inverse-root amplification is canceled in the tested family.

## Remaining proof obligations

1. Prove (5), or find a counterexample. There is a useful exact differential decomposition. Put (A=K^{1/2}), (S=K+tT), (B=S^{-1/2}). For a Hermitian perturbation (E), let (X=D\sqrt K[E]) and (Y=D\sqrt S[E]), so (AX+XA=E) and (S^{1/2}Y+YS^{1/2}=E). Differentiating gives
\[
D F_t^{sym}(K,T)[E]=\sqrt{1+t}\big(XBA+ABX-ABYBA\big).
\]
Because (S\ge(1+t)K), (|AB|_{op}=|BA|_{op}\le(1+t)^{-1/2}). Also (|Y|_F^2\le\mathcal Q_S(E)\le t^{-1}\mathcal Q_T(E)), since (S\ge tT). Thus the middle term is already controlled. The remaining bottleneck is a dimension-free estimate of the form
\[
\|X S^{-1/2}K^{1/2}\|_F^2\le C\mathcal Q_S(E)
\quad\text{whenever }AX+XA=E,\ A^2\le S.
\]
If this auxiliary inequality is true, the two outer derivative terms are controlled as well and (5) follows by integrating along the segment from K to H. Prove this lemma or find a counterexample; a naive estimate by (|X|_F) is invalid because the Bures metric at K can be much larger than (mathcal Q_T).
2. Bound the trace loss in (3) by
\[
\operatorname{tr}K-\sqrt{1+t}\operatorname{tr}K^{3/2}(K+tT)^{-1/2}
\le\frac{C+o(1)}{\eta\log(1/t)}\mathcal H_\eta(K,T),
\quad
\mathcal H_\eta(K,T)=\operatorname{tr}K-\operatorname{tr}K^{1+\eta}T^{-\eta}.
\]
In the commuting case the leading scalar coefficient is at most 1. The noncommutative trace inequality is open.
3. If both estimates hold with uniform errors, rerun the Bures triangle argument and optimize the constants. Do not claim any improved unrestricted coefficient until both obligations are proved.

This candidate does not change the established coefficient-3 upper bound, the (2/3) rank-one lower bound, or the verified-solution count.
