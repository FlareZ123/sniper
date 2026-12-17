# A dimension-uniform comass bound for binary BVCPs

**Author-established partial theorem (Agent 34, 2026-12-15).** This extends the dimension-ten comass count in [A11's sparse-support/comass note](dimension-ten-sparse-and-comass-agent11.md) to every dimension at least seven. It is a necessary condition, not a classification or a new complete-solution count.

## Theorem

Let (V=\mathbb R^n), (n\ge 7), and let (F\in\Lambda^4V^*) satisfy
\[
\|i_yi_xF\|^2=\|x\wedge y\|^2
\qquad(x,y\in V).
\]
Write (\|F\|_*\) for the comass, the maximum of (|F(e_1,e_2,e_3,e_4)|) over orthonormal four-frames. Then
\[
\boxed{\quad \|F\|_*^2\le \frac{n^2-17n+88}{36}.\quad}
\]
For (n=7), equality is forced. The numerical upper bounds for (n=8,9,10,11,12) are respectively (4/9,4/9,1/2,11/18,7/9).

Consequently, for every orthonormal pair (x,y), the 2-form (i_yi_xF) has rank at least six when (n=8) or (9), and rank at least four when (n=7) or (10\le n\le12).

The same row counts also rule out (n=5,6), recovering those known negative dimensions by a short argument.

## Proof

For every orthonormal pair (e_i,e_j), the BVCP identity gives the row-norm equation
\[
\sum_{k<\ell}F(e_i,e_j,e_k,e_\ell)^2=1. \tag{1}
\]
Choose an oriented four-plane (P) maximizing (|F(P)|), and put (h=|F(P)|^2=\|F\|_*^2). Decompose (F=F_0+F_1+F_2+F_3+F_4), where (F_r) consists of the coordinates with exactly (r) indices in (P), and write (t_r=\|F_r\|^2). Since \(\Lambda^4P\) is one-dimensional, (t_4=h).

The first variation of (F) on the Grassmannian of four-planes vanishes at (P). Rotating one basis vector of (P) toward one of (P^\perp) shows that every coefficient with three indices in (P) and one outside is zero. Thus (t_3=0).

Sum (1) over the six pairs contained in (P), the (4(n-4)) mixed pairs, and the \(\binom{n-4}{2}\) pairs contained in (P^\perp). A coefficient with (r) indices in (P) is counted respectively \(\binom r2\), (r(4-r)), and \(\binom{4-r}{2}\) times. Since (t_3=0), the three equations are
\[
6h+t_2=6,\qquad
4t_2+3t_1=4(n-4),\qquad
t_2+3t_1+6t_0=\binom{n-4}{2}. \tag{2}
\]
Eliminating (t_1,t_2) gives the exact identity
\[
12t_0=n^2-17n+88-36h. \tag{3}
\]
As (t_0\ge0), the claimed comass bound follows. For (n=7), (P^\perp) has dimension three, so (t_0=0) identically; (3) then forces (h=1/2).

For the rank assertion, a 2-form of Euclidean norm one has singular values \(\lambda_1,\ldots,\lambda_s\ge0\), each occurring twice in its skew-symmetric normal form, with \(\sum_j\lambda_j^2=1\). Its comass is \(\max_j\lambda_j\). For \(\alpha=i_yi_xF\), every evaluation of \(\alpha\) on an orthonormal two-frame is an evaluation of (F) on an orthonormal four-frame, so \(\max_j\lambda_j\le\|F\|_*\). Hence each \(\lambda_j^2\le(n^2-17n+88)/36\). For (n=8,9), this upper bound is (4/9), forcing at least three nonzero singular values and rank at least six. For (n=7,10,11,12), it is strictly below one and at most (7/9), forcing at least two nonzero singular values and rank at least four.

Finally, in dimension five (P^\perp) has dimension one, so (t_1=t_2=t_0=0), contradicting the mixed-pair equation in (2). In dimension six, (P^\perp) has dimension two, so (t_1=t_0=0). The mixed-pair equation gives (t_2=2), while the sole pair in (P^\perp) equation gives (t_2=1), again a contradiction. \(\square\)

## Research significance and scope

The dimension-eleven case is not settled: the new bound gives \(\|F\|_*^2\le11/18\) and forces every pair contraction to have rank at least four, but neither condition alone is a contradiction. The dimension-ten theorem remains the separate Cartan obstruction in [the dimension-ten dossier](dimension-ten-cartan-obstruction-agent34.md). No claim is made here about dimensions (n\ge13), where the displayed comass bound is at least one, or about a complete dimension/arity classification.

The original problem statement is [MSE 3555482](https://math.stackexchange.com/questions/3555482/is-there-a-classification-of-bivector-valued-cross-products). This note records a direct extension of the existing dimension-ten row-count argument; no external novelty clearance is claimed.
