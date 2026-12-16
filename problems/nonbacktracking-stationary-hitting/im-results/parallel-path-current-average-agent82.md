# Parallel-path current-average identity and K5 diagnostic

**Status:** exact special-case identities and one explicit degree-eight completion calculation. This is supporting mathematics, not a complete solution of the quotient-core or degree-eight cap problem.

## Exact setup for a parallel bundle

Let (A,B) be two terminals joined by (r\ge 2) internally disjoint paths. Suppress their degree-two internal vertices and regard the result as a two-vertex metric multigraph with (r) parallel edges of lengths
\[
L_1,\ldots,L_r>0.
\]
Write
\[
S=\sum_{i=1}^r L_i^{-1},\qquad T=\sum_{i=1}^r L_i.
\]
Thus (R(A,B)=S^{-1}).

Let (t\in[0,1]) be a random source-split parameter and set
\[
\nu_t=t\delta_A+(1-t)\delta_B,\qquad
\mu=\mathbb E[t],\quad m_2=\mathbb E[t^2],\quad
Q=\mu-m_2=\mathbb E[t(1-t)]\ge0.
\]
For a target point (x) in the interior of a metric edge, let (p_t(x)) and (1-p_t(x)) be the two immediate inward currents for the unit extraction of the source measure at (x), using the convention in `metric-reserves-agent82.md`. Define
\[
W=\sum_{i=1}^r\int_0^{L_i}
  \mathbb E\big[p_t(x)(1-p_t(x))\big],dx.
\]

## Parallel-bundle identity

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

**Proof.** The general metric identity in `metric-reserves-agent82.md` is
\[
W_{\nu}=\frac{T}{6}+\frac{D}{6}+\frac{R_{\nu}}2,
\qquad
D=\mathbb E_{\mathcal T}\sum_{e\in\mathcal T}
  \ell_e\left(1-\frac{2}{c_e(\mathcal T)}\right),
\]
where `\mathcal T` is the conductance-weighted spanning tree and (c_e(\mathcal T)) is the size of the fundamental cut of a tree edge.

For the two-terminal parallel bundle, a spanning tree consists of exactly one of the (r) parallel metric edges. Edge (i) is selected with probability (L_i^{-1}/S), and its fundamental cut has size (r). Therefore
\[
D=\sum_{i=1}^r\frac{L_i^{-1}}S
  L_i\left(1-\frac2r\right)=\frac{r-2}{S}.
\]
Also
\[
R_{\nu_t}
=\iint R(x,y)\,d\nu_t(x)d\nu_t(y)
=2t(1-t)R(A,B)=\frac{2t(1-t)}S.
\]
Apply the general metric identity for each (t), then average. The tree correction is source-independent and (\mathbb E[R_{\nu_t}]=2Q/S), giving
\[
W=\frac T6+\frac{r-2}{6S}+\frac QS
 =\frac T6+\frac{r-2+6Q}{6S}.
\]
The normalized inequality follows from (r\ge2), (Q\ge0), and (S,T>0).

## Non-series-parallel K5 diagnostic

The value (1/6) is not an upper bound for an individual path integral in a general quotient core. In (K_5), give every edge length (L), and fix an edge (AB). Deleting (AB) leaves three length-(2L) paths in parallel, so
\[
R_{\rm alt}=\frac{2L}{3},\qquad
R_{\rm eff}(A,B)=L\parallel\frac{2L}{3}=\frac{2L}{5},
\]
and the edge leverage is (\alpha=R_{\rm eff}/L=2/5).

Take the source measure (\nu=\tfrac12\delta_A+\tfrac12\delta_B). Put a target point (x) at fraction (s\in[0,1]) along (AB). Relative to (x), the reduced network has resistances (sL) and ((1-s)L) from the endpoints to (x), and alternative resistance (2L/3) between (A,B). Kirchhoff's equations are
\[
\frac{V_A}{sL}+\frac{3(V_A-V_B)}{2L}=\frac12,
\qquad
\frac{V_B}{(1-s)L}+\frac{3(V_B-V_A)}{2L}=\frac12.
\]
Their solution is
\[
V_A=\frac{Ls(4-3s)}5,\qquad
V_B=\frac{L(1-s)(1+3s)}5.
\]
Thus the two inward currents are
\[
p_A(s)=\frac{4-3s}{5},\qquad
p_B(s)=\frac{1+3s}{5},
\]
and
\[
\frac1L\int_{AB}p_A(1-p_A)\,dx
=\int_0^1\frac{(4-3s)(1+3s)}{25}\,ds
=\boxed{\frac{11}{50}}>\frac16.
\]
This is the precise (R_{\rm alt}=2L/3,\alpha=2/5,t=1/2,Q=1/4) calculation.

For a global check on the same (K_5) example, the total length is (T=10L). Under its uniform spanning-tree measure, a fixed vertex is a leaf with probability (4^3/5^3=64/125), so the expected number of leaves is (64/25). A tree edge has fundamental cut size (4) when it is a leaf edge and (6) otherwise. Hence
\[
D=L\left(\frac{64}{25}\frac12+
  \left(4-\frac{64}{25}\right)\frac23\right)
=\frac{56L}{25}.
\]
Moreover (R_\nu=L/5). The metric identity gives
\[
\frac WT
=\frac16+\frac{D}{6T}+\frac{R_\nu}{2T}
=\boxed{\frac{107}{500}}>\frac16.
\]

## One explicit degree-eight completion of the K5 core

The pathwise K5 excess does not itself give a cap counterexample. Here is a concrete completion that can be checked exactly.

Let (C) be the 1-subdivision of (K_5) along edge (AB), with the new subdivision vertex (a) as root. Thus (C) has six vertices: (a) has degree two and the five K5 branch vertices have degree four. At each of the five branch vertices, identify the root of **two disjoint copies** of the minimal ((8,2))-cap (H_{8,2}). Each copy adds two incident edges at the identified root and nine new vertices, so every nonroot vertex of the resulting rooted graph (H) has degree eight. The root (a) still has degree two. Hence (H) is an admissible degree-eight 1-cap with
\[
|V(H)|=6+10\cdot9=96.
\]

Because each attached cap meets the core only at its root, its contribution to the rooted score is exactly the isolated (H_{8,2}) cap score. The exact variational formula gives
\[
A_{8,2}=\frac{7}{248}+\frac{21}{52}
=\frac{1393}{3224}.
\]
For the six-vertex core, the target-current vectors (listed in the order of the four core edges incident to the target) are:
\[
\begin{array}{c|c|c|c}
\text{target class}&p^0&p^+&
\langle p^0,p^+\rangle-1/8\\
A,B&(5/8,1/8,1/8,1/8)&
(31/52,7/52,7/52,7/52)&31/104\\
C,D,E&(3/10,3/10,1/5,1/5)&
(5/17,5/17,7/34,7/34)&91/680
\end{array}
\]
Here (p^+) is obtained by increasing the four core-edge resistances incident to the target by (1/6); the cap edges at that target are dangling and carry zero current. Thus
\[
S_C=2\frac{31}{104}+3\frac{91}{680}
=\frac{8819}{8840}.
\]
The full cap score is therefore
\[
S(H,a)=\frac{8819}{8840}
+10\frac{1393}{3224}
=\boxed{\frac{1457439}{274040}}
\approx5.3184.
\]
The current candidate cap bound is (95c_8+M_1), where
\[
c_8=\frac{1156379}{17539800},\qquad
M_1=-\frac{6129403}{38002900}.
\]
It is approximately (6.1019), strictly above this K5 completion. The exact rational comparison is checked in the companion Lean file. This rules out this particular natural completion as a counterexample; it does not establish a bound for arbitrary non-series-parallel cores or arbitrary degree completions.

## Scope and remaining obligation

The parallel-bundle identity is exact only for a two-terminal parallel quotient. The K5 computation proves that one cannot extend its (1/6) comparison path-by-path to arbitrary non-series-parallel cores. The explicit K5 completion above is nevertheless dominated by the current degree-eight cap candidate. The open task is to prove a valid domination/completion inequality for general cores, or exhibit a fully admissible cap whose score exceeds the candidate.

The graph-theoretic derivations are mathematical arguments in this note. `sims/NBMetricReserves82.lean` checks the scalar metric-moment algebra. `sims/NBParallelPathCurrentAverage82.lean` checks exact rational special cases, including the K5 path integral and this completed-cap comparison; it does not formalize the spanning-tree or metric-graph arguments.
