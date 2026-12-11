# Fixed-parameter normalization check for the adjacent-zero family

**Status:** rigorous rejection of the proposed inference as currently written. This does not resolve the binary closure dichotomy and does not change the verified-solution count.

## Exact rooted-tree normalization

Let \(T\) be a rooted binary tree with root children \(T_1,T_2\), and write
\[
\rho_T(z)=\frac{I(T;z)}{I(T-r;z)}.
\]
Whenever the denominators are nonzero, the root decomposition of the independence polynomial gives
\[
\rho_T(z)=1+\frac{z}{\rho_{T_1}(z)\rho_{T_2}(z)}.
\]
The problem's recursively generated \(K_z\)-value is \(x_T(z)=\rho_T(z)-1\). Consequently its shifted factor is
\[
w_i=1+x_{T_i}(z)=\rho_{T_i}(z),
\]
not \(1+1/\rho_{T_i}(z)\).

Two separate exact conditions must not be conflated:

1. A parent root ratio is zero (equivalently, its \(K_z\)-value is \(-1\)) only if
   \[
   \rho_{T_1}(z)\rho_{T_2}(z)=-z.
   \]
2. The two-letter trace-zero condition used in the issue is \(w_1+w_2=1\), hence in tree-ratio coordinates it is
   \[
   \rho_{T_1}(z)+\rho_{T_2}(z)=1.
   \]

If one introduces reciprocal variables \(a_i=1/(w_i-1)=1/(\rho_{T_i}-1)\), then
\[
a_1+a_2+a_1a_2=0
\quad\Longleftrightarrow\quad
w_1+w_2=1.
\]
This is the only normalization under which the displayed three-term relation gives the stated trace-zero condition.

## Why the proposed adjacent-zero step does not give that condition

The proposed family in issue #4531 defines \(d_k=\rho_{D_k}(z)\) and seeks
\[
d_k+d_{k+1}+d_kd_{k+1}=0.
\]
Algebraically this is equivalent to
\[
(1+d_k)(1+d_{k+1})=1.
\]
It is not the trace-zero condition \(d_k+d_{k+1}=1\) for two actual child factors, and it is not the parent pole condition \(d_kd_{k+1}=-z\). In particular, the candidate's stated scaling has \(d_k,d_{k+1}=O(k^{-7/3})\) at the intermediate point, so \(d_kd_{k+1}\to0\), whereas \(-z\to1\). Thus even treating the \(d_k\) as child ratios cannot satisfy the required parent product relation in that scaling window.

The comment's substitution \(w_i=1+1/a_i\) is compatible with the trace formula only when \(a_i=1/(\rho_{T_i}-1)\). It is not compatible with setting \(a_i=\rho_{D_i}\). The candidate therefore has a reciprocal/shift normalization mismatch at the precise step that claims the trace-zero horn relation.

## Fixed-parameter obstruction

The same construction is evaluated at
\[
z_k=-1+c\,k^{-4/3}.
\]
This is a parameter depending on \(k\) (and is real for the positive-real choice of \(c\)). The binary problem fixes one nonreal \(\lambda\) and asks for a sequence of trees evaluated at that same \(\lambda\). A sequence of real tree zeros \(z_k\to-1\), even if supplemented by nonreal zero branches with \(k\)-dependent parameters, is not a fixed-\(\lambda\) realization of the positive-real horn.

The construction may still establish a separate zero-accumulation statement near \(-1\); the present audit makes no claim against that distinct statement. What it does rule out is using the displayed adjacent-pair equation, with \(d_k=\rho_{D_k}\) and \(z=z_k\), as a completed admissibility or fixed-\(\lambda\) argument for issue #4531.

## Required next step

A valid construction must use actual child factors \(w_{i,n}=\rho_{T_{i,n}}(\lambda)\) at one fixed nonreal \(\lambda\), satisfy the parent product relation \(w_{1,n}w_{2,n}\to-\lambda\), and then establish the relevant trace/angle condition. Alternatively, a proof of impossibility must rule out such fixed-\(\lambda\) sequences. No conclusion about the full dichotomy follows from this normalization check.
