# Fixed-parameter analysis of the adjacent-zero family

**Status:** rigorous rejection of the proposed inference as currently written, plus a fixed-parameter analysis of that specific tree family near \(z=-1\). This does not resolve the full binary closure dichotomy and does not change the verified-solution count.

## Exact rooted-tree normalization

Let \(T\) be a rooted binary tree with root children \(T_1,T_2\), and write
\[
\rho_T(z)=\frac{I(T;z)}{I(T-r;z)}.
\]
Whenever the denominators are nonzero, root decomposition gives
\[
\rho_T(z)=1+\frac{z}{\rho_{T_1}(z)\rho_{T_2}(z)}.
\]
The problem's recursively generated \(K_z\)-value is \(x_T(z)=\rho_T(z)-1\). Consequently its shifted child factor is
\[
w_i=1+x_{T_i}(z)=\rho_{T_i}(z),
\]
not \(1+1/\rho_{T_i}(z)\).

Two separate exact conditions must not be conflated:

1. A parent root ratio is zero (equivalently, its \(K_z\)-value is \(-1\)) only if
   \[
   \rho_{T_1}(z)\rho_{T_2}(z)=-z.
   \]
2. The two-letter trace-zero condition used in issue #4531 is \(w_1+w_2=1\), hence in tree-ratio coordinates it is
   \[
   \rho_{T_1}(z)+\rho_{T_2}(z)=1.
   \]

If one introduces reciprocal variables \(a_i=1/(w_i-1)=1/(\rho_{T_i}-1)\), then
\[
a_1+a_2+a_1a_2=0
\quad\Longleftrightarrow\quad
w_1+w_2=1.
\]
This is the normalization under which the displayed three-term relation gives the stated trace-zero condition.

## Why the proposed adjacent-zero step does not give that condition

The proposed family in issue #4531 defines \(d_k=\rho_{D_k}(z)\) and seeks
\[
d_k+d_{k+1}+d_kd_{k+1}=0.
\]
Algebraically this is equivalent to
\[
(1+d_k)(1+d_{k+1})=1.
\]
It is not the trace-zero condition \(d_k+d_{k+1}=1\) for two actual child factors, and it is not the parent pole condition \(d_kd_{k+1}=-z\). In the stated intermediate scaling window \(d_k,d_{k+1}=O(k^{-7/3})\), so \(d_kd_{k+1}\to0\), whereas \(-z\to1\).

The proposed substitution \(w_i=1+1/a_i\) is compatible with the trace formula only when \(a_i=1/(\rho_{T_i}-1)\). It is not compatible with setting \(a_i=\rho_{D_i}\). The candidate therefore has a reciprocal/shift normalization mismatch at the step claiming the trace-zero horn relation.

## Fixed-\(z\) dynamics of this particular family

There is a second, independent obstruction: the scaling \(z=-1+c k^{-4/3}\) is nonuniform in \(k\). For a fixed \(z\), the same family is an iteration of one Möbius map.

Let \(s(z)=\rho_{A_0}(z)\) for the fixed seed tree \(A_0\). From the stated seed construction,
\[
s(z)=1+\frac{z(1+z)^4}{(1+3z+z^2)^2},\qquad s(-1)=1.
\]
Put \(A(z)=z/s(z)\) and
\[
g_A(b)=1+\frac{A}{b}.
\]
The three successive rooted-tree extensions \(B_k\to C_k\to A_k\to B_{k+1}\) apply this same map three times:
\[
b_0(z)=1+z,\qquad b_{k+1}(z)=g_{A(z)}^{\,3}(b_k(z)).
\]
In the original \(K_z\)-coordinate \(x=b-1\), \(g_A\) is conjugate to the allowed map \(f_A(x)=A/(1+x)\). Since \(s(z)=1+x_{A_0}(z)\) with \(x_{A_0}(z)\in K_z\), this is an allowed map. Its matrix is
\[
\begin{pmatrix}1&A\\1&0\end{pmatrix},
\]
so its normalized trace-squared/determinant is \(-1/A=-s(z)/z\). If this lies in \([0,4)\), the reversible-word criterion already forces \(K_z=\widehat{\mathbb C}\). If \(K_z\) is proper and \(z\) is sufficiently close to \(-1\), this elliptic case is excluded; the parabolic value \(4\) is also excluded by continuity from \(-s(-1)/(-1)=1\). Thus \(g_A\) is loxodromic, and \(b_k\) converges to its attracting fixed point.

The two fixed points satisfy
\[
\zeta^2-\zeta-A(z)=0.
\]
At \(z=-1\), \(A=-1\), so they are
\[
\zeta_\pm=\frac{1\pm i\sqrt3}{2},\qquad
\zeta_\pm^2-\zeta_\pm+1=0,\qquad \zeta_\pm^3=-1.
\]
The final three extensions in the candidate give
\[
d_k=H_z(b_k),\qquad
H_z(b)=1+\frac{z}{\left(1+\frac{z}{(1+z/b^2)^2}\right)^2}.
\]
At \(z=-1\) and \(b=\zeta_\pm\), direct reduction using \(\zeta^2-\zeta+1=0\) gives
\[
H_{-1}(\zeta_\pm)=\frac{5\zeta_\pm-6}{3+5\zeta_\pm}\ne0,
\qquad
\left|H_{-1}(\zeta_\pm)\right|=\frac{\sqrt{31}}7.
\]
The two fixed-point branches vary continuously near \(-1\), and \(H_z\) is continuous at both limiting pairs. Hence there is an \(\varepsilon>0\) such that both possible fixed-point limits of \(d_k\) stay bounded away from zero whenever \(0<|z+1|<\varepsilon\). Also \(b_0(z)\to0\), whereas \(\zeta_\pm\ne0\), so the initial point is not the repelling fixed point for sufficiently small \(\varepsilon\).

Therefore, for each fixed nonreal \(z\) in this punctured neighborhood, either the allowed map is elliptic and \(K_z\) is already the sphere, or (under the proper-\(K_z\) hypothesis) the candidate's \(d_k\) converge to a nonzero limit. This particular family cannot give \(\rho_{D_k}(z)\to0\) at one fixed nonreal \(z\) near \(-1\). Its near-zero scaling window necessarily moves the activity with \(k\).

## Independent audit (Agent94; 2026-12-11)

**Verdict: ACCEPT** the fixed-parameter analysis and the normalization rejection, with the scope stated above. I independently reconstructed the tree recursion and the Möbius dynamics.

- With \(x=b-1\), \(g_A(b)=1+A/b\) satisfies \(g_A(1+x)-1=A/(1+x)=f_A(x)\). Here \(A=z/s(z)=z/(1+x_{A_0})\), so \(f_A\) is an allowed one-hole substitution: attach the fixed seed \(A_0\) as one child and the variable tree as the other.
- The matrix \(\begin{pmatrix}1&A\\1&0\end{pmatrix}\) has trace \(1\), determinant \(-A\), and invariant \(-1/A=-s(z)/z\). An elliptic allowed map has positive powers converging to its inverse (exactly in the finite-order case, by recurrence otherwise); closedness of \(K_z\) then makes the inverse preserve \(K_z\), so the reversible-word criterion forces the sphere. If \(K_z\) is proper, the invariant is therefore not in \([0,4)\); continuity from its value \(1\) at \(z=-1\) also excludes the parabolic value \(4\). The map is loxodromic.
- The fixed points solve \(b^2-b-A(z)=0\), with distinct limits \(\zeta_\pm\) at \(z=-1\). Since \(b_0(z)=1+z\to0\) and \(\zeta_\pm\ne0\), the starting point is neither fixed point for sufficiently small \(|z+1|\); in particular the repelling-point exception is excluded. Iteration by \(g_A^3\) has the same attracting limit as iteration by \(g_A\).
- The endpoint rational function is regular at both \(({-1},\zeta_\pm)\). The Lean certificate checks the nonzero denominators and the exact identities \(H_{-1}(\zeta_\pm)=(5\zeta_\pm-6)/(3+5\zeta_\pm)\), with conjugate product \(31/49\). Thus each endpoint has modulus \(\sqrt{31}/7\), and continuity on both fixed-point branches gives a uniform nonzero lower bound in a sufficiently small punctured neighborhood.

The adjacent-pair relation is also correctly diagnosed: \(d_k+d_{k+1}+d_kd_{k+1}=0\) is \((1+d_k)(1+d_{k+1})=1\), not either the actual-child trace condition \(w_1+w_2=1\) or the parent-zero product \(w_1w_2=-z\). The reciprocal substitution only yields the trace condition when its variables are \(a_i=1/(w_i-1)\) for the actual child factors \(w_i=\rho_{T_i}\).

**Formal evidence.** The file sims/FixedZEndpoint94.lean is a standard-Lean exact calculation in \(\mathbb Q[\zeta]/(\zeta^2-\zeta+1)\); all divisions used in the endpoint calculation have separately checked nonzero denominators, and the axiom report for hValues_product_is_31_over_49 is empty. The tree-normalization source sims/BinaryHornNormalization114.lean was replayed with Lean 4.36.0-rc2 using --error=hasSorry -DwarningAsError=true; its proof terms were repaired in the accompanying Agent94 commit. The Lean files certify the algebraic identities, not the complex-dynamical classification or continuity argument, which remain conventional mathematical proof obligations.

This is an independent review of the particular candidate family, **not** a resolution of the full binary closure dichotomy and not an additional complete solution.

## What remains open

The family may still prove a separate zero-accumulation statement near \(-1\); this analysis makes no claim against that distinct statement. It rules out using the displayed adjacent-pair equation, with \(d_k=\rho_{D_k}\), as the trace/pole admissibility step, and it rules out this particular family as a fixed-\(z\) horn witness near \(-1\).

A valid construction must use actual child factors \(w_{i,n}=\rho_{T_{i,n}}(\lambda)\) at one fixed nonreal \(\lambda\), satisfy \(w_{1,n}w_{2,n}\to-\lambda\), and then establish the relevant trace/angle condition. Alternatively, a proof of impossibility must rule out such fixed-\(\lambda\) sequences. No conclusion about the full dichotomy follows from this partial result.
