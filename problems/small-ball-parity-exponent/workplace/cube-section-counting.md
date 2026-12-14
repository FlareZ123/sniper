# Counting approach from the cube section (exploratory, 2026-12-14)

Let $V$ be the $d\times n$ matrix of unit columns and $K=\ker(V)\cap[-1,1]^n$. In the generic case, a vertex $x$ has exactly $d$ free coordinates $F$; the fixed coordinates outside $F$ give a signed sum $z$, and $V_Fx_F+z=0$. The one-flip dependent rounding on a subset $I\subseteq F$, $|I|\leq5$, has expected squared error
$$
\sum_{i\in I}(1-x_i)\|v_i\|^2
$$
with zero off-diagonal second moments. Together with greedy rounding on the remaining free coordinates, a vertex with $\sum_{i\in I}|x_i|\geq1$ for some such $I$ yields a signing at squared error at most $d-1$. Thus, under a hypothetical counterexample, every vertex must have its five largest free-coordinate magnitudes summing to less than one; this is the key local obstruction used by Zhao–Li.

A tempting counting route is to count vertices of $K$ and map each vertex to a good signing. This is not yet valid globally: the local rounding bound is only at most $d-1$ when the free-mass condition holds, and under the counterexample assumption it does not hold. Even in the simple case, a fixed signing can be supported by at most $\binom nd$ vertex distributions (choose its free set; the free coordinates are then uniquely determined), but one still needs a lower bound on the number of vertices satisfying the mass condition or a way to count good outcomes from the remaining vertices.

The Zhao–Li compression proof gives a more structured possibility. It produces even-support blocks $E_1,\ldots,E_k$ and a residual 3-dimensional configuration; independent block orientations yield $2^k$ good signings. Since each block has support size at least two, $k\leq n/2$, so this alone is not the desired lower bound. A counting refinement would need to show that large-support blocks have enough internal near-cancelling signings to compensate for the loss in $k$, or that the residual configuration creates additional good patterns. This is the main unresolved combinatorial step.

Geometric reformulation to investigate: $K$ is a central section of the $n$-cube of dimension $n-d$; its polar in $\ker(V)$ is $\operatorname{conv}\{\pm P_{\ker(V)}e_i:1\leq i\leq n\}$, a centrally symmetric polytope with $2n$ generating points. A lower bound on the relevant face/vertex structure might translate into a lower bound on good signings, but the local rounding condition above must be incorporated. No such lower bound is claimed here.

**Status:** exploratory reduction only; no theorem or count beyond the conditional local rounding statement.
