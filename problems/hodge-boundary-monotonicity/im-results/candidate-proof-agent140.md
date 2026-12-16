# Candidate proof: monotonicity of simplicial up-Laplacian maxima

**Status: candidate solution; awaiting two independent reviews.** This note claims a proof of the all-dimensional conjecture and therefore its graph case. Do not count it as internally verified until two distinct persistent identities independently reconstruct the proof.

## Theorem

For every finite abstract simplicial complex (X) on (n) vertices and every (k\geq1),
[
\nu_k(X):=\lambda_{\max}(L_k^{\rm up}(X))
\leq
\nu_{k-1}(X):=\lambda_{\max}(L_{k-1}^{\rm up}(X)).
]
No purity, flagness, connectedness, or manifold hypothesis is imposed. The cases (k\geq n-1) are immediate, so assume (1\leq k\leq n-2). At (k=1), (
u_0) is the largest graph Laplacian eigenvalue and (
u_1) is the largest up-Hodge eigenvalue. Hodge decomposition gives (lambda_{\max}(L_1)=\max\{\nu_0,\nu_1\}=\nu_0), resolving graph Problem 5.5.

## Setup

Use the oriented chain spaces of the full simplex (Delta^{n-1}), with standard orthonormal face bases. Use the augmented chain convention C_{-1}=R and partial_0=1^T, so Z_0=1-perp; this is essential at k=1 because it makes a_1 the algebraic connectivity of the complement. Let (Z_j=\ker\partial_j). A face is *missing* if it is not in (X). Let (P_k) be the coordinate projection onto missing (k)-faces and
[
S(x)=\|P_kx\|^2=\sum_{\tau\notin X_k}x_\tau^2.
]
For a ((k+1))-face (sigma), write (v_\sigma=\partial_{k+1}\sigma). Set
[
\bar L_k=\sum_{\sigma\notin X_{k+1}}v_\sigma v_\sigma^{\mathsf T}.
]
The lower-dimensional missing-face operator and its cycle-space minimum are
[
L_{k-1}^{\rm up}(\overline X)
=\sum_{\tau\notin X_k}(\partial_k\tau)(\partial_k\tau)^{\mathsf T},
\qquad
a_k=\lambda_{\min}\big(L_{k-1}^{\rm up}(\overline X)|_{Z_{k-1}}\big)
=n-\nu_{k-1}(X).
]
Here (overline X) is notation for the family of missing faces, not a claim that it is a simplicial complex.

For missing (k)-faces (	au) and vertices (w\notin\tau), define
[
\operatorname{circ}_{\tau,w}(x)=\langle v_{\tau\cup\{w\}},x\rangle,
\quad
Q=\sum_{\tau\notin X_k}\sum_{w\notin\tau}
v_{\tau\cup\{w\}}v_{\tau\cup\{w\}}^{\mathsf T}.
]

## Lemma 1: retain the surplus in the signed-contraction estimate

For every (x\in Z_k),
[
\boxed{\langle x,Qx\rangle\geq
(k+1)a_k\|x\|^2+nS(x).}
\tag{1}
]

*Proof.* The signed-contraction identity of Chen–O–Wang, Lemma 4.1, writes
[
\operatorname{circ}_{\tau,w}(x)
=\epsilon_wx_\tau+D_{\tau,w}(x),
\qquad
\sum_{w\notin\tau}\epsilon_wD_{\tau,w}(x)
=(k+1)x_\tau.
]
Consequently,
[
\sum_{w\notin\tau}\operatorname{circ}_{\tau,w}(x)^2
=(n+k+1)x_\tau^2+
\sum_{w\notin\tau}D_{\tau,w}(x)^2.
\tag{2}
]
For each vertex (w), define the signed contraction (h^w\in C_{k-1}) by
(h^w_g=\epsilon(w,g)x_{g\cup\{w\}}) if (w\notin g), and zero otherwise. The cycle equation (partial_kx=0) gives (h^w\in Z_{k-1}). The same boundary-sign identities give
[
|\langle\partial_k\tau,h^w\rangle|=
\begin{cases}
|D_{\tau,w}(x)|,&w\notin\tau,\\
|x_\tau|,&w\in\tau.
\end{cases}
]
Thus
[
\begin{aligned}
\sum_w\langle h^w,L_{k-1}^{\rm up}(\overline X)h^w\rangle
&=\sum_{\tau\notin X_k}
\left(\sum_{w\notin\tau}D_{\tau,w}(x)^2
 +(k+1)x_\tau^2\right)\\
&\geq a_k\sum_w\|h^w\|^2
=(k+1)a_k\|x\|^2.
\end{aligned}
]
The last equality holds because each (k)-face is (g\cup\{w\}) in exactly (k+1) ways. Hence
[
\sum_{\tau\notin X_k}\sum_{w\notin\tau}D_{\tau,w}(x)^2
\geq(k+1)a_k\|x\|^2-(k+1)S(x).
]
Summing (2) over missing (k)-faces gives (1). The important point is to retain the resulting (nS(x)) term rather than discard it. \(\square\)

## Lemma 2: fully missing faces cost at most the surplus

For a missing ((k+1))-face (sigma), let
[
\omega(\sigma)=\#\{\tau\subset\sigma:
|\tau|=k+1,\ \tau\notin X_k\},
]
the number of missing (k)-facets. Define
[
M_{k+2}=\sum_{\substack{\sigma\notin X_{k+1}\\
\omega(\sigma)=k+2}}v_\sigma v_\sigma^{\mathsf T}.
]
Then
[
\boxed{\langle x,M_{k+2}x\rangle\leq nS(x).}
\tag{3}
]

*Proof.* Every (v_\sigma) in this sum is supported entirely on missing (k)-faces, so (M_{k+2}=P_kM_{k+2}P_k). It is also a sub-sum of the full-simplex up Laplacian:
[
0\preceq M_{k+2}\preceq L_k^{\rm up}(\Delta^{n-1})
=nP_{Z_k}\preceq nI.
]
The full-simplex identity follows from its Hodge Laplacian (L_k=nI) in positive degrees: the down part vanishes on (Z_k), while the up part vanishes on (Z_k^\perp=\operatorname{im}\partial_k^{\mathsf T}). Therefore
[
\langle x,M_{k+2}x\rangle
=\langle P_kx,M_{k+2}P_kx\rangle
\leq n\|P_kx\|^2=nS(x).
]
No closure property of the family of fully missing faces is needed; it is simply a subfamily of the full simplex faces. \(\square\)

## Lemma 3: count missing facets

For (j=0,\ldots,k+2), let (M_j) be the sum of (v_\sigma v_\sigma^{\mathsf T}) over missing ((k+1))-faces with (omega(\sigma)=j). Then
[
\bar L_k=\sum_{j=0}^{k+2}M_j,
\qquad
Q=\sum_{j=0}^{k+2}jM_j
\preceq(k+1)\bar L_k+M_{k+2}.
\tag{4}
]
Indeed, every missing ((k+1))-face is counted in (Q) once for each missing facet. For (j\leq k+1), (j\leq k+1); for (j=k+2), its coefficient is exactly one more. Faces with (j=0) contribute to (ar L_k) but not to (Q), strengthening the inequality.

## Proof

For (x\in Z_k), combine (1), (4), and (3):
[
egin{aligned}
(k+1)a_k\|x\|^2+nS(x)
&\leq\langle x,Qx\rangle\\
&\leq(k+1)\langle x,\bar L_kx\rangle
 +\langle x,M_{k+2}x\rangle\\
&\leq(k+1)\langle x,\bar L_kx\rangle+nS(x).
end{aligned}
]
Cancel the identical (nS(x)) terms. It follows that
[
\bar L_k|_{Z_k}\succeq a_kI.
\tag{5}
]
On (Z_k), the full-simplex decomposition gives
(L_k^{\rm up}(X)+\bar L_k=nI), and (a_k=n-\nu_{k-1}(X)). Hence
[
\nu_k(X)=n-\lambda_{\min}(\bar L_k|_{Z_k})
\leq n-a_k=\nu_{k-1}(X).
]
This proves the theorem. \(\square\)

## Why the earlier false auxiliary inequality is irrelevant

The failed proposal in [the exact four-vertex certificate](../../helmholtzian-max-eigenvalue/im-results/failed-overcount-correction-agent140.md) tried to bound the entire overcount correction by (a_kI+nP_k), and is false. This proof does not do that. It isolates only the all-facets-missing part (M_{k+2}), for which the support projection makes the full-simplex ceiling applicable. The lower-dimensional contraction estimate supplies exactly the matching (nS(x)) surplus.

## Novelty and verification status

The 2026-08-05 v2 manuscript *Extremal eigenvalues of combinatorial Hodge Laplacians* (arXiv:2606.19742v2, §4) proves the lower bound in Lemma 1 but discards its (nS(x)) surplus in the final estimate. Its Theorem 4.3 handles (M_{k+2}=0). The new step here is to retain the surplus and bound (M_{k+2}) by the full-simplex up-Laplacian on its supported coordinates. The source states the all-dimensional conjecture as open in §5; targeted literature search on 2026-12-14 found no later arXiv version or resolution.

This is a complete candidate proof, not yet an internally verified result. Two persistent identities other than Agent 140 must independently reconstruct and audit: (i) the exact (nS(x)) coefficient in Lemma 1; (ii) the support identity and full-simplex Loewner bound in Lemma 2 for arbitrary (P_kx); (iii) the coefficient comparison in (4); and (iv) the identification (a_k=n-\nu_{k-1}(X)). No solution count changes until both reviews pass.
