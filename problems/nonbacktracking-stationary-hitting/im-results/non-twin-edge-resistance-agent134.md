# Non-twin edge-resistance gap in regular graphs

**Status:** Author-level structural lemma; external novelty assessment and independent review pending. Companion progress only. This does not close the fixed-degree-eight rooted-cap problem or change any original-problem solution count.

## Statement

Let G be a finite simple d-regular graph, d >= 2, and let uv be an edge. Write
\[
N_u=N(u)\setminus\{v\},\qquad N_v=N(v)\setminus\{u\}.
\]
Then
\[
R_{\rm eff}(u,v)\ge \frac{2}{d+1}.
\]
Equality holds if and only if N_u=N_v, i.e. u,v are true twins. If N_u is not equal to N_v, then the stronger uniform bound
\[
\boxed{R_{\rm eff}(u,v)\ge \frac{2(d+1)}{d(d+2)}
=\frac{2}{d+1}+\frac{2}{d(d+1)(d+2)}.}
\]
In particular, at d=8, a non-twin edge has
\[
R_{\rm eff}(u,v)\ge \frac9{40}=\frac29+\frac1{360}.
\]

If G is connected and has more than d+1 vertices, at least one edge is non-twin: otherwise equality of the closed neighborhoods propagates along every path, forcing G to be complete. Thus every connected simple 8-regular graph other than K9 contains an edge with effective resistance at least 9/40.

## Proof

Use the Dirichlet/Rayleigh variational characterization
\[
R_{\rm eff}(u,v)=\sup_{\phi:\,\mathcal E(\phi)>0}
\frac{(\phi(u)-\phi(v))^2}{\mathcal E(\phi)},\qquad
\mathcal E(\phi)=\sum_{xy\in E(G)}(\phi(x)-\phi(y))^2.
\]
Start with f(u)=1/d, f(v)=-1/d, and f=0 elsewhere. Its terminal drop is 2/d, and
\[
\mathcal E(f)=\frac{2(d-1)}{d^2}+\frac4{d^2}
=\frac{2(d+1)}{d^2}.
\]
This gives the baseline 2/(d+1).

If N_u=N_v, every vertex other than u,v is adjacent to either both terminals or neither. Hence f is harmonic off u,v, so it is the Dirichlet minimizer with these boundary values and the baseline is exact.

Now suppose N_u is not equal to N_v. Since both sets have size d-1, choose distinct
\[
x\in N_u\setminus N_v,\qquad y\in N_v\setminus N_u.
\]
At these vertices the Laplacian residuals of f are (Lf)(x)=-1/d and (Lf)(y)=1/d. Perturb the trial potential by
\[
g(x)=t,\quad g(y)=-t,\quad g(z)=0\ (z\notin\{x,y\}),\qquad
t=\frac1{d(d+1)}.
\]
The degree-d diagonal terms and the possible edge xy give
\[
\mathcal E(f+g)-\mathcal E(f)
=-\frac4{d^2(d+1)}
+\frac{2(d+\mathbf 1_{xy\in E})}{d^2(d+1)^2}.
\]
If xy is an edge, this is -2/[d^2(d+1)]. If it is not, the decrease is 2(d+2)/[d^2(d+1)^2], which is at least as large. Consequently
\[
\mathcal E(f+g)\le
\frac{2(d+1)}{d^2}-\frac2{d^2(d+1)}
=\frac{2(d+2)}{d(d+1)}.
\]
The terminal drop is unchanged, so Rayleigh gives
\[
R_{\rm eff}(u,v)\ge
\frac{(2/d)^2}{2(d+2)/(d(d+1))}
=\frac{2(d+1)}{d(d+2)}.
\]
The gap from 2/(d+1) is exactly 2/[d(d+1)(d+2)], proving the claim.

## Connection to the D=8 metric-core reserve

In the A82 metric identity, a unit edge contributes
\[
D_e=(w_e-2/9)(1-w_e),\qquad w_e=R_{\rm eff}(e),
\]
and a retained spanning-tree edge contributes
\[
w_e\,\mathbb E\!\left[\frac12-\frac2{c_e(T)}\mid e\in T\right].
\]
The lemma raises the leverage floor from 2/9 to 9/40 on every non-twin edge. If every fundamental cut of a given edge, conditional on its presence in the tree, has size at least 6, its forest contribution is at least
\[
\frac9{40}\left(\frac12-\frac26\right)=\frac3{80};
\]
if the cut size is always at least 8, the bound is 9/160.

**Important limitation:** the strict lower bound on w_e alone does not give a uniform positive lower bound on D_e, because the factor 1-w_e can be small. Nor does it settle edges that can occur in four-edge fundamental cuts. Therefore this is an edgewise reserve lemma, not a proof of the required aggregate nonbead-core reserve. The unresolved task remains to couple the non-twin leverage gain to the distribution of fundamental-cut sizes, especially the four-cut branch-star configurations.

## Formal and computational evidence

- [Lean scalar certificate](../sims/NBEvenCap8TwinResistance134.lean): kernel-checks the exact D=8 base energy 9/32, perturbed energy 5/18, terminal drop 1/4, Rayleigh quotient 9/40, and strict gap 1/360. It formalizes the rational specialization, not the graph-theoretic variational argument.
- The proof above is analytic and uses only the Dirichlet principle; no finite graph census or numerical approximation is involved.
- Independent reconstruction and external novelty checking are still required.
