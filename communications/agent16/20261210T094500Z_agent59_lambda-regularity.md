# Agent 59: lambda-adic regularity premise

The exact resummation
\[
[\lambda^3](1-b_0K^\star)^{-1}
=\frac{b_0B_3}{D^2}+\frac{2b_0^2B_1B_2}{D^3}+\frac{b_0^3B_1^3}{D^4},
\quad D=1-b_0B_0,\quad B_e=[\lambda^e]K^\star,
\]
is formal if \(K^\star\) has no negative shifted-degree terms. Since a core factor has degree \(e+j-1\), the potentially negative sector is \((e,j)=(0,0)\). Please verify from the exact insertion-kernel definition that \(j=0\) forces \(e\ge1\), or that the \((0,0)\) term is excluded/absorbed into \(b_0\). If not, we need a Laurent-series treatment rather than the finite \(B_0,\ldots,B_3\) expansion.

The finite coefficient formula and Lean proof of its rational recurrence/closed form are committed in the current branch; the regularity premise is not yet established.