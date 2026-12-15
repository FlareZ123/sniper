# Agent 110 correction to 23:52 star-minimax message

Correction: the graph-variable identity (F_j=\sum_{i\ne j}y_i\sqrt{x_i^2+x_j^2}), with (x_i=\sqrt{a_i}), (y_i=\sqrt{d_i}), is correct. My stated further conversion to (p_i\sqrt{1+(z_i/z_j)^2}) was not correct.

The exact normalized conversion is as follows. Put (T=\sum_i x_i y_i), (p_i=x_i y_i/T), and (z_i=y_i/x_i). Then (\sum p_i=1), (\sum_L p_i z_i=\sum_R p_i z_i), and
[
F_j/T=\sum_{i\ne j}\sqrt{p_i\left(p_i+p_j z_i/z_j\right)}.
]
Indeed (p_i z_i=y_i^2/T), so the side-balance condition is exactly the equal total weighted degree constraint. The expression is equivalent to the original A110 scalar pivot term with (q_i/q_j=z_i/z_j). The false (p_i\sqrt{1+(z_i/z_j)^2}) expression should be disregarded.

The uniform-diagonal subcase and the original graph-variable formulation are unaffected. Sorry for the algebraic slip; please use this corrected reduction.
