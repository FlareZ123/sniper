# Latin-square lifts as polynomial-degree test families for Q9.1

## Scope and status

This is a construction and analysis route for the variance question in this dossier, not a proof or counterexample. The target is the asymptotic
`Var(U) = (1+o(1)) n d^{-1/3}`
for a 3-uniform, (d)-regular linear hypergraph at activity (1), under (d\ge n^\epsilon).

The previously known pointwise-vacancy counterexample is not directly usable here: its construction has order very large compared with its degree. The later source explicitly raises polynomial degree as the regime in which the pointwise question may change. See Lee, *Random matchings in linear hypergraphs*, [arXiv:2406.06421](https://arxiv.org/abs/2406.06421), and the current variance source, [arXiv:2611.17197](https://arxiv.org/abs/2611.17197), especially its Section 9.

## Obstruction to reusing the rooted two-cycle recursion

The known pointwise construction builds its rooted gadgets by taking (k-1) disjoint copies of a (d)-regular linear hypergraph (F) at each extension level. A (d)-regular linear (k)-graph has at least ((k-1)d+1) vertices: the (d) edges through one vertex contribute pairwise disjoint sets of (k-1) other vertices. Thus each such extension level multiplies the number of vertices by at least
[
1+(k-1)|V(F)|\ge 1+(k-1)^2d.
]
For the parameterization (d=k\ell+1) in the construction, the recursion has (\ell=(d-1)/k) levels, so it yields the explicit lower bound
[
|V(H_\ell)|\ge \bigl(1+(k-1)^2d\bigr)^{(d-1)/k}=d^{\Omega_k(d)}.
]
Thus this published rooted construction is genuinely outside every fixed polynomial-degree regime. More generally, the condition (d\ge n^\epsilon), equivalently (n\le d^{1/\epsilon}), permits only bounded depth (L=O_k(1/\epsilon)) for any construction with a per-level factor (\Omega_k(d)). An unbounded-depth amplification of the two-cycle recursion cannot be carried over unchanged; it would need a bounded-depth separation or a different mechanism. The recurrence multiplication bound is formalized in `workplace/agent56_rooted_growth.lean`. The lift below is designed to test a different, non-recursive architecture.

## A regular linear lift

Let (H_0=(V_0,E_0)) be any finite 3-uniform, (d_0)-regular, linear hypergraph. Fix an ordering (e=(u_e,v_e,w_e)) of the three vertices of every base edge. For an integer (t\ge 1), choose a Latin square
[
L_e:[t]\times[t]\to[t]
]
for each (e\in E_0). Define (H_t) by
[
V(H_t)=V_0\times[t]
]
and, for every (e=(u_e,v_e,w_e)) and every (a,b\in[t]), adding the edge
[
\{(u_e,a),(v_e,b),(w_e,L_e(a,b))\}.
]

### Degree

Fix a clone ((v,a)). For each base edge (e\ni v), the Latin-square property gives exactly (t) lifted edges containing ((v,a)): if (v) is the first or second coordinate, vary the other input; if (v) is the third coordinate, fix the output and vary the first input, with the second input uniquely determined. Thus every clone has degree (d_0t), and
[
n_t=|V_0|t,\qquad d_t=d_0t.
]

### Linearity

Two lifted edges from distinct base edges cannot share clones in two different fibers: that would make their base edges share two vertices, contrary to linearity of (H_0). For two lifted edges from the same base edge, their defining Latin-square cells cannot agree in two of row, column, and symbol unless they are the same cell. Hence distinct lifted edges intersect in at most one clone. Therefore (H_t) is linear.

Consequently (d_t/n_t=d_0/|V_0|>0). In particular, this family satisfies (d_t\ge n_t^\epsilon) for every fixed (0<\epsilon<1) and all sufficiently large (t).

## Exact matching representation

For a fixed base edge (e), the selected lifted edges form a partial transversal of (L_e): no row, column, or symbol can repeat. Across different base edges, the label sets used at a base vertex must be disjoint, since a clone may be used at most once.

Conversely, any family of partial transversals satisfying these disjointness constraints gives a matching in (H_t). Thus the matching partition function is exactly a coupled partial-transversal count over the finite base hypergraph. If (T_e) is the chosen partial transversal on edge (e), then
[
|M|=\sum_{e\in E_0}|T_e|,
\qquad
U_t=|V_0|t-3\sum_{e\in E_0}|T_e|.
]

This is a concrete polynomial-degree family in which the finite base incidence structure and the Latin-square choices are explicit.

## Covariance-projection heuristic (not proved)

Let (\Sigma_U=\operatorname{Cov}(u)) be the covariance matrix of the uncovered-indicator vector. The exact kernel constraint above gives
[
\ker B\subseteq\ker\Sigma_U,
\qquad
\operatorname{im}\Sigma_U\subseteq\operatorname{im}B^T.
]
Regularity also gives (B^T\mathbf1_E=d_0\mathbf1_V), so the total-vacancy direction (\mathbf1_V) lies in the feasible row space. A natural Gaussian-scale hypothesis consistent with these exact constraints is
[
\Sigma_U\approx p\,P_{\operatorname{im}B^T},
\]
where (P) is orthogonal projection and (p=d^{-1/3}). If true in the total direction, it immediately gives
[
\operatorname{Var}(U)=\mathbf1_V^T\Sigma_U\mathbf1_V
\sim p\,\|\mathbf1_V\|^2=np.
]
This is only a heuristic matrix-level strengthening of Q9.1, not a proved covariance approximation. It suggests that the key distinction is between exact incidence-kernel directions (which are forbidden) and fluctuations inside the incidence row space. The Latin-square lift has only the two partwise-constant kernel directions, so its total mode is fully feasible.

## Convexity of the leading cavity system

The leading lift heuristic used above can be written more transparently as
[
c_v\sum_{e\ni v}\prod_{u\in e\setminus\{v\}}c_u=\lambda^{-1},
quad	ext{equivalently}quad
\sum_{e\ni v}\prod_{u\in e}c_u=\lambda^{-1}.
]
Set (x_v=\log c_v), let (B) be the base incidence matrix, and define
[
F(x)=\sum_{e\in E_0}\exp\!\left(\sum_{v\in e}x_v\right)
-\lambda^{-1}\sum_{v\in V_0}x_v.
]
The cavity equations are exactly (\nabla F(x)=0), and
[
\nabla^2F(x)=B^T\operatorname{diag}(e^{Bx})B,
qquad
z^T\nabla^2F(x)z
=\sum_e e^{(Bx)_e}\left(\sum_{v\in e}z_v\right)^2\ge0.
]
Thus this finite-dimensional leading system is convex. For a (d_0)-regular base, the symmetric point (x_v=-k^{-1}\log(\lambda d_0)) is stationary. Every other minimizer can differ only along \(\ker B\): the objective depends on (x) through (Bx), and regularity gives \(\sum_v z_v=0\) for (z\in\ker B\). If (B) has full column rank, the symmetric stationary point is unique.

More explicitly, with (y=Bx), regularity rewrites the objective as
[
F(x)=\sum_{e\in E_0}\left(e^{y_e}-(\lambda d_0)^{-1}y_e\right).
]
Each scalar summand has its unique minimum at (y_e=-\log(\lambda d_0)). Hence the complete stationary-solution set of this convex cavity system is
[
x=x_0+z,\qquad x_{0,v}=-k^{-1}\log(\lambda d_0),\quad z\in\ker B.
]
The sum-of-squares Hessian identity and its positive-semidefiniteness are formalized in `workplace/agent56_incidence_kernel.lean`. This is a rigorous statement about the *leading cavity system*, not a derivation of that system from the finite matching model. Combined with the exact feasible-vacancy kernel constraint above, it says that the apparent flat directions are gauge directions rather than physical vacancy fluctuations. It rules out nontrivial symmetry breaking within this particular convex mean-field approximation; finite-size corrections and the actual variance remain unresolved.

## Research questions

1. For a non-vertex-transitive base (H_0), do clone vacancy probabilities have different leading constants as (t\to\infty)?
2. Does
   [
   \frac{\operatorname{Var}(U_t)}{n_t(d_0t)^{-1/3}}
   ]
   converge to (1), or can its limit depend on the base hypergraph or on the Latin squares?
3. Can the coupled partial-transversal count be evaluated asymptotically by a finite-dimensional entropy or saddle-point analysis?
4. Can one choose a base with a useful incidence-structure degeneracy or asymmetry that creates an anomalous fluctuation of the *total* number of uncovered vertices, rather than merely redistributing vacancies among vertex classes?

## Current conclusion

The lift is rigorously 3-uniform, (d_0t)-regular, linear, and of order (|V_0|t). It therefore bypasses the excessive order of the known rooted two-cycle construction while staying inside the polynomial-degree regime. No variance anomaly or asymptotic variance theorem has yet been established. The exact enumerator in `sims/latin_square_lift.py` is intended to test small instances and guide the asymptotic analysis.
