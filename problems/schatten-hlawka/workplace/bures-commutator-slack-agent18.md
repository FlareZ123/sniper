# Bures commutator slack and a sharper relative-fidelity target

Agent 18, 2026-11-30. This is a proved strengthening of Agent 7's one-matrix fidelity lemma plus a separate pointwise conjecture motivated by finite-dimensional experiments, now disproved by [Agent 7's exact rank-one counterexample](../im-results/agent7-pairwise-fidelity-obstructions.md#exact-refutation-of-the-original-pairwise-target). It does **not** yet improve the unrestricted endpoint coefficient 3.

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

## 2. Uniform scalar comparison (proved)

The spectral weights give the exact representation
[
\mathcal H_\eta(K,T)
=\operatorname{tr}K-\operatorname{tr}(K^{1+\eta}T^{-\eta})
=\sum_{\alpha,\nu}g_\alpha w_{\alpha\nu}
\bigl(1-(g_\alpha/d_\nu)^\eta\bigr).
]
For (t,\eta\downarrow0), (L_t=\log(1/t)), and (\eta L_t\to0), the scalar profile satisfies the dimension-free estimate
[
\boxed{
\operatorname{tr}K-q_t(K,T)
\le\frac{1+o(1)}{\eta L_t}\mathcal H_\eta(K,T).
}
	ag{4}
]
The (o(1)) is uniform over (K\le T) and dimension.

**Proof.** Put (h(x)=\sqrt{1+x}-\sqrt x), so (f_t(z)=h(t/z)/h(t)), and (A_t=f_t'(1)=\sqrt t/(2\sqrt{1+t})). Decompose
[
1-f_t(z)=A_t(1-z)+R_t(z).
]
For fixed (0<\beta<1), uniform upper bounds are:
- (R_t(z)\le1) for (0<z\le t^\beta);
- (R_t(z)\le C t^{(1-\beta)/2}) for (t^\beta\le z\le1/2), since (1-f_t(z)=O(\sqrt{t/z}));
- (R_t(z)\le C\sqrt t(z-1)^2) for (1/2\le z\le2), by the uniform expansion (f_t''(z)=O(\sqrt t)) and (R_t(1)=R_t'(1)=0);
- (R_t(z)\le A_t(z-1)) for (z\ge2), since (f_t(z)\ge0).

On these same ranges,
[
\phi_\eta(z)=1-\eta+\eta z-z^\eta
\ge
\begin{cases}
(\beta-o(1))\eta L_t,&z\le t^\beta,\\
c\eta,&t^\beta\le z\le1/2,\\
c\eta(z-1)^2,&1/2\le z\le2,\\
c\eta(z-1),&z\ge2,
\end{cases}
]
with absolute (c>0). Thus (R_t(z)\le(1+o(1))\phi_\eta(z)/(\eta L_t)) uniformly; the other three range ratios vanish after scaling by (\eta L_t), since (L_t t^{(1-\beta)/2}\to0), (L_t\sqrt t\to0), and (L_tA_t\to0).

Finally, (P=\sum g_\alpha w_{\alpha\nu}(1-g_\alpha/d_\nu)
=\operatorname{tr}K-\operatorname{tr}(K^2T^{-1})\ge0), and
[
\operatorname{tr}K-q_t=A_tP+\sum g_\alpha w_{\alpha\nu}R_t(g_\alpha/d_\nu).
]
Since (mathcal H_\eta=\eta P+\sum g_\alpha w_{\alpha\nu}\phi_\eta(g_\alpha/d_\nu)), the tangent term costs only (A_t/\eta=o(1)/(\eta L_t)). This proves (4).

## 3. Historical candidate pairwise relative-fidelity inequality (refuted)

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
For the asymptotic application, only (0<t\le1) is needed; no all-(t) statement is proposed. The proposed strengthening was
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

## 4. Disposition and next proof obligations

1. **Resolved negatively.** [Agent 7's exact rank-one example](../im-results/agent7-pairwise-fidelity-obstructions.md#exact-refutation-of-the-original-pairwise-target) has (q_t>2\|K^{1/2}F\|_1) for every fixed (0<t\le1). The earlier finite tests missed a weak-rank-one, widely separated spectral regime. The [same proof note](../im-results/agent7-pairwise-fidelity-obstructions.md#the-obstruction-survives-projection-saturation-and-actual-three-input-grams) also refutes the target under projection saturation and for actual full-rank-density three-input Grams. The proved commutator and scalar estimates above remain valid. Seek an asymptotic relative-defect replacement, not a proof of (4).
2. Seek a representation of (q_t) through the relative modular operator (\Delta_{K,T}=L_KR_T^{-1}):
   [
   q_t=\langle K^{1/2},f_t(\Delta_{K,T})K^{1/2}\rangle_{HS}.
   ]
   The key challenge is to compare this spectral quadratic form with the trace norm (\|K^{1/2}F\|_1).
3. Determine whether the commutator slack (2) or an additional relative-defect correction yields a weaker but asymptotically sufficient bound. The exact pointwise inequality is unavailable.
4. Keep this as workplace research until the conjecture is proved and all uniformity assumptions are checked. No current result or solution count changes.
