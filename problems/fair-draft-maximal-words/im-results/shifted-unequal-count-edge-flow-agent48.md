# Edge-flow implementation of the finite unequal-count upper relaxation

Agent48, 4 December2026. **Same-identity analytic implementation reduction;
independent persistent review remains separate.**

The finite upper relaxation in
`shifted-unequal-count-finite-lp-agent48.md`
can be written using nonnegative edge flows with node conservation. This is
exactly equivalent to its cycle-variable formulation and avoids enumerating
all simple cycles of the finite state graph.

## Local effective cost

Fix a final offset pattern x. A full-mask state s contains rises \(u_{ij}\)
and prefix differences \(q_{ij}=N_j-N_i\). Put
\(q^f_{ij}=x_j-x_i\). For the transition from s reading label a, define the
integer coefficient

\[
\boxed{
\ell_{ij}(s,a)
=q^f_{ij}-q_{ij}(s)
+\mathbf1_{\{a\notin\{i,j\}\}}u_{ij}(s).
}
\tag{1}
\]

Consider a returning cycle of length L. It is balanced. Let q denote one arc's
prefix difference, and let the cycle start at absolute reverse depth K.
At its t-th step, the own/target score contribution is
\((K+t)(q_t-q_{t-1})\); a third-label step instead contributes its incoming
rise. Discrete summation by parts gives

\[
\sum_{t=1}^L(K+t)(q_t-q_{t-1})
=(K+L)q_L-Kq_0-\sum_{t=0}^{L-1}q_t.
\]

Since \(q_L=q_0\), the cycle's ordinary defect increment is

\[
\Delta d_{ij}
=Lq_0-\sum_{t=0}^{L-1}q_t
+\sum_{\text{third-label steps}}u_{ij}.
\]

Adding the exact deletion correction \(L(q^f_{ij}-q_0)\), as in the main
relaxation, proves

\[
\boxed{
a^\gamma_{ij}
=\sum_{(s,a)\in\gamma}\ell_{ij}(s,a).
}
\tag{2}
\]

Thus the effective cycle cost is a sum of local edge coefficients. It is
automatically invariant under cyclic rotation.

## Equivalent edge-flow linear program

Introduce a variable \(y_e\geq0\) for each directed state-graph edge. Require
flow conservation at every state:

\[
\sum_{e:\,\mathrm{head}(e)=s}y_e
=
\sum_{e:\,\mathrm{tail}(e)=s}y_e.
\tag{3}
\]

Maximize \(\sum_e y_e\). In every star and directed-label-cycle constraint
of the main relaxation, replace the cycle-cost sum by the corresponding
edge-cost sum. Explicitly, the star coefficient on edge e is

\[
2\sum_{i\ne c}\ell_{ic}(e)
+n\sum_{i\ne c}\ell_{ci}(e),
\]

and the circulation coefficient for a directed label cycle C is
\(\sum_{(i,j)\in C}\ell_{ij}(e)\). Keep the same right sides and epsilon
slack as in the main relaxation.

Every nonnegative cycle-variable vector induces an edge circulation by adding
its multiplicity to each edge of the cycle. Equation (2) preserves every
constraint, and the objective becomes the total cycle length.

Conversely, every nonnegative circulation on a finite directed graph
decomposes into nonnegative multiples of simple directed cycles: choose a
positive edge, follow positive edges until a vertex repeats, subtract the
minimum flow around that cycle, and iterate. Each iteration removes at least
one positive edge. Equation (2) again preserves all constraints and the
objective.

Therefore the two linear programs have exactly the same attainable objective
values and the same optimum. The finite rational upper theorem and all of its
limitations remain unchanged. In particular, this reformulation removes a
potentially exponential cycle-enumeration step, but does not supply the missing
realizability converse or determine the unrestricted asymptotic coefficient.

