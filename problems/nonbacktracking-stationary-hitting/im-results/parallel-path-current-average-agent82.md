# Parallel-path current-average identity

**Status:** established specialization of the metric current-moment identity; supporting lemma only. It does not settle the non-series-parallel quotient-core problem.

## Exact setup

Let (A,B) be two terminals joined by (r\ge 2) internally disjoint paths. Suppress their degree-two internal vertices and regard the result as a two-vertex metric multigraph with (r) parallel edges of lengths
\[
L_1,\ldots,L_r>0.
\]
Write
\[
S=\sum_{i=1}^r L_i^{-1},\qquad T=\sum_{i=1}^r L_i.
\]
Thus the effective resistance between the terminals is (R(A,B)=S^{-1}).

Let (t\in[0,1]) be a random source-split parameter and, for each realization, take
\[
\nu_t=t\delta_A+(1-t)\delta_B.
\]
Set
\[
\mu=\mathbb E[t],\qquad m_2=\mathbb E[t^2],\qquad
Q=\mu-m_2=\mathbb E[t(1-t)]\ge0.
\]

For a target point (x) in the interior of a metric edge, let (p_t(x)) and (1-p_t(x)) be the two immediate inward currents for the unit extraction of the source measure at (x), using the convention in `metric-reserves-agent82.md`. Define the length-weighted current moment
\[
W=\sum_{i=1}^r\int_0^{L_i}
  \mathbb E\big[p_t(x)(1-p_t(x))\big],dx.
\]

## Identity

The exact formula is
\[
\boxed{W=\frac{T}{6}+\frac{r-2+6Q}{6S}.}
\]
Consequently,
\[
\boxed{\Phi:=\frac WT
=\frac16+\frac{r-2+6Q}{6ST}\ge\frac16.}
\]
No equality of the path lengths is assumed. Equality in the lower bound occurs exactly when (r=2) and (Q=0).

## Proof from the metric current-moment identity

The general identity established in `metric-reserves-agent82.md` is
\[
W_{\nu}=\frac{T}{6}+\frac{D}{6}+\frac{R_{\nu}}2,
\qquad
D=\mathbb E_{\mathcal T}\sum_{e\in\mathcal T}
  \ell_e\left(1-\frac{2}{c_e(\mathcal T)}\right),
\]
where `\mathcal T` is the conductance-weighted spanning tree and (c_e(\mathcal T)) is the size of the fundamental cut of a tree edge.

For the two-terminal parallel bundle, a spanning tree consists of exactly one of the (r) parallel metric edges. The edge (i) is selected with probability
\[
\mathbb P(i\in\mathcal T)=\frac{L_i^{-1}}S.
\]
Its fundamental cut has size (r). Therefore
\[
D=\sum_{i=1}^r\frac{L_i^{-1}}S
  L_i\left(1-\frac2r\right)
 =\frac{r-2}{S}.
\]

The source energy is
\[
R_{\nu_t}
=\iint R(x,y)\,d\nu_t(x)d\nu_t(y)
=2t(1-t)R(A,B)
=\frac{2t(1-t)}S.
\]
Apply the general metric identity for each (t), then average over (t). The tree correction (D) is source-independent and
\[
\mathbb E[R_{\nu_t}]=\frac{2Q}{S}.
\]
Hence
\[
W=\frac T6+\frac{r-2}{6S}+\frac QS
 =\frac T6+\frac{r-2+6Q}{6S},
\]
as claimed. Since (r\ge2), (Q\ge0), and (S,T>0), the normalized lower bound follows.

## Scope and formalization boundary

This identity applies to a genuine two-terminal parallel bundle (equivalently, a quotient whose relevant block is a set of parallel metric edges). It does **not** justify replacing a non-series-parallel quotient core by a parallel bundle, and it does not prove the separate K5 quotient-core numerical comparison.

The graph-theoretic derivation above is a corollary of the metric identity in `metric-reserves-agent82.md`. The existing `sims/NBMetricReserves82.lean` checks the scalar metric-moment algebra. The companion `sims/NBParallelPathCurrentAverage82.lean` checks exact rational special cases and the integer correction numerator; it is not a Lean formalization of the full spanning-tree or metric-graph argument.
