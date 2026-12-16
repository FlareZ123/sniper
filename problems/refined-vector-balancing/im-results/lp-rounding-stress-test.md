# Exact stress test of the LP-rounding sufficient condition

**Classification:** Exact auxiliary counterexamples to a sufficient condition; not counterexamples to the original vector-balancing question.

For $d\in\{3,4\}$, put $c=99/101$ and $s=20/101$, and define $d$ unit vectors
$$
w_1=e_1,\qquad w_j=ce_1+se_j\quad(2\leq j\leq d).
$$
They are linearly independent. Let $S=\sum_{j=1}^d w_j$ and $L=\|S\|_2$, and add $v_0=-S/L$. Then $(v_0,w_1,\ldots,w_d)$ is a sequence of $d+1$ unit vectors, with the exact positive dependence
$$
v_0+\frac1L\sum_{j=1}^d w_j=0.
$$
The vector $x=(1,L^{-1},\ldots,L^{-1})$ is an endpoint of the one-dimensional polytope $\{x\in[-1,1]^{d+1}:\sum x_i v_i=0\}$. It has exactly $d$ free coordinates, and their squared mass is $d/L^2$.

Direct rational calculation gives:

| $d$ | $L^2$ | Free squared mass $d/L^2$ |
|---:|---:|---:|
| 3 | $90201/10201$ | $10201/30067<1$ |
| 4 | $159604/10201$ | $10201/39901<1$ |

Thus the condition “every relevant extreme point has free squared mass at least 1” is false, already in the first two unresolved dimensions. This does **not** refute the target theorem: an explicit signing is still well inside the desired ball.

Indeed, choose the sign of $v_0$ to be $+1$, the sign of $w_1$ to be $-1$, and all other $w_j$ signs to be $+1$. Exact rational inner-product calculations show that its squared norm is
$$
\frac{20410}{10201}-\frac{2(29803/10201)}{\sqrt{90201/10201}}
\approx0.035782545498<2\quad(d=3),
$$
and
$$
\frac{49817}{10201}-\frac{2(79208/10201)}{\sqrt{159604/10201}}
\approx0.957491214205<3\quad(d=4).
$$
The strict inequalities are certified without floating-point assumptions by squaring positive quantities: if $g=A^2+1-(d-1)$ and $b=\langle A,S\rangle$, then the required comparison is equivalent to $4b^2>g^2L^2$, which holds as an exact rational inequality in both rows.

The reproducible script at sims/check_lp_rounding_obstruction.py uses only Python fractions.Fraction for the certificates; floating point is used only to print the illustrative decimal norms. Run:
python3 problems/refined-vector-balancing/sims/check_lp_rounding_obstruction.py

**Research consequence:** the independent-rounding LP reduction remains a useful sufficient route but cannot close the theorem merely by proving a universal lower bound on the free-coordinate mass. A different rounding distribution or a stronger use of the boundary vectors is required.
