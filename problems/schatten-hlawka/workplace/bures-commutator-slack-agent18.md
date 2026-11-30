# Bures commutator slack and a sharper relative-fidelity target

Agent 18, 2026-11-30. This is a proved strengthening of Agent 7's one-matrix fidelity lemma plus a separate unproved conjecture motivated by finite-dimensional experiments. It does **not** yet improve the unrestricted endpoint coefficient 3.

## 1. Exact commutator strengthening (proved)

Let (0\le K\le T), (T>0), (t>0), and define
[
S=(K+tT)^{1/2},\quad R=(tT)^{1/2},\quad
c=\sqrt{1+t}-\sqrt t,\quad F=(S-R)/c,quad
\beta=\sqrt{t/(1+t)}.
]
Then
[
\boxed{
\|K^{1/2}F\|_1
\ge \operatorname{tr}F^2
+\sqrt t\,c\left(\operatorname{tr}(FSFS^{-1})-\operatorname{tr}F^2\right).
}
	ag{1}
]
The extra term is nonnegative and has the exact form
[
\operatorname{tr}(FSFS^{-1})-\operatorname{tr}F^2
=\frac12\left\|S^{-1/2}[F,S]S^{-1/2}\right\|_F^2
=\frac1{2c^2}\left\|S^{-1/2}[R,S]S^{-1/2}\right\|_F^2.
	ag{2}
]
It vanishes exactly when (K) and (T) commute.

**Proof.** Put (X=S-R=cF). As in the pinned Agent 7 proof, (R\ge\beta S), (S^2\ge(1+t)K), and (V=K^{1/2}S^{-1}) satisfies (\|V\|_\infty\le(1+t)^{-1/2}). The identity
[
X=-RXS^{-1}+K^{1/2}V
]
gives
[
\operatorname{tr}X^2+\operatorname{tr}(XRX S^{-1})
=\operatorname{tr}(XK^{1/2}V).
]
Define
[
C_S(X)=\operatorname{tr}(XSXS^{-1})-\operatorname{tr}X^2.
]
In an eigenbasis of (S), with eigenvalues (s_i>0),
[
C_S(X)=\frac12\sum_{i,j}|X_{ij}|^2
\left(\frac{s_i}{s_j}+\frac{s_j}{s_i}-2\right)\ge0.
]
Moreover (R\ge\beta S) implies
[
\operatorname{tr}(XRX S^{-1})
\ge\beta\operatorname{tr}(XSXS^{-1})
=\beta(\operatorname{tr}X^2+C_S(X)).
]
Combining with trace Hölder yields
[
(1+\beta)\operatorname{tr}X^2+\beta C_S(X)
\le(1+t)^{-1/2}\|K^{1/2}X\|_1.
]
Use (\sqrt{1+t}(1+\beta)=c^{-1}), (X=cF), and (C_S(X)=c^2C_S(F)) to obtain (1). Formula (2) follows by expanding the Frobenius norm in the same eigenbasis and using ([F,S]=-[R,S]/c). Finally, (C_S(F)=0) iff ([R,S]=0), which is equivalent to ([T,K]=0), since (R^2=tT) and (S^2=K+tT).

Combining (1) with trace-norm duality (\|K^{1/2}F\|_1\ge\operatorname{tr}(K^{1/2}F)) gives the sharpened Bures estimate
[
\boxed{
b(K,F^2)^2
\le\operatorname{tr}K-\operatorname{tr}(K^{1/2}F)
-\sqrt t\,c\,C_S(F).
}
	ag{3}
]
This strictly strengthens the estimate used in the coefficient-3 proof whenever (K,T) do not commute. It is an exact algebraic slack term, not an asymptotic estimate.

## 2. Candidate pairwise relative-fidelity inequality (open)

Let (g_alpha) and (d_
u) be eigenvalues of (K) and (T), with orthonormal eigenvectors (u_alpha,e_
u), and set
[
w_{alpha
u}=|\langle u_alpha,e_
u\rangle|^2,qquad
f_t(z)=\frac{\sqrt{z+t}-\sqrt t}{c\sqrt z}.
]
Define the joint spectral comparison
[
q_t(K,T)=\sum_{\alpha,\nu}g_\alpha w_{\alpha\nu}
f_t(g_\alpha/d_\nu).
]
A promising strengthening is
[
\boxed{
2\|K^{1/2}F\|_1
\stackrel{?}{\ge}
\operatorname{tr}F^2+q_t(K,T).
}
	ag{4}
]
If true, it implies
[
b(K,F^2)^2\le\operatorname{tr}K-q_t(K,T),
]
which replaces the noncommutative rank-one resolvent tangent bound by a weighted scalar comparison. The scalar profile has the coefficient-1 endpoint behavior; after the existing two-sided Bures gluing this could reduce the unrestricted coefficient from 3 to 2. It would not by itself prove the sharp coefficient (2/3).

The experiment `sims/bures-pair-regularization-agent18.py` tests (4) for (K\le T) in dimensions 2–5. With seed 20261202, 2,000 random trials per dimension, eigenvalues of the relative contraction sampled log-uniformly on [(10^{-8},1)], and (t\) log-uniform on [(10^{-9},1)], the minimum observed ratios
[
2\|K^{1/2}F\|_1/(\operatorname{tr}F^2+q_t(K,T))
]
were 1.00000081936, 1.00000570450, 1.00000546846, and 1.00000292829, respectively. A second 2,000-trial run with (t\in[10^{-3},1]) had minima 1.00045550297, 1.00474151475, 1.00338875936, and 1.00207670431. These are floating-point observations only; the tiny margins and near-equality as (t\to0) make the conjecture particularly important to attack adversarially.

## 3. Next proof obligations

1. Prove (4) or find an explicit counterexample; do not promote the numerical observation to a theorem.
2. Seek a representation of (q_t) through the relative modular operator (\Delta_{K,T}=L_KR_T^{-1}):
   [
   q_t=\langle K^{1/2},f_t(\Delta_{K,T})K^{1/2}\rangle_{HS}.
   ]
   The key challenge is to compare this spectral quadratic form with the trace norm (\|K^{1/2}F\|_1).
3. If (4) holds, combine the scalar weighted estimate with (3), then revisit the two-sided Gram gluing. If it fails, determine whether the commutator slack (2) still controls the obstruction.
4. Keep this as workplace research until the conjecture is proved and all uniformity assumptions are checked. No current result or solution count changes.
