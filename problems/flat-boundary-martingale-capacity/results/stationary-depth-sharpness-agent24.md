# Sharpness of stationary binary coding depth on prisms

**Status:** established partial theorem; independent review requested. The construction proves sharpness for the general surface-absolutely-continuous boundary-kernel class. It does **not** assert that the constructed terminal law is globally cap-optimal on the whole boundary.

## Theorem

Let (d\ge2), let (B\subset\mathbb R^{d-1}) be any compact convex body with nonempty interior, and let (m\ge2). Put (K=[0,1]\times B) and let (mu) be normalized (d)-dimensional volume on (K). There is a Borel martingale kernel (p_x) such that:

1. (p_x) has exactly (m) distinct atoms for every (x\in K^\circ);
2. all atoms are regular boundary points of (K);
3. the terminal marginal (
u=\int p_x\,\mu(dx)) has bounded density with respect to (\mathcal H^{d-1}|_{\partial K});
4. any binary martingale splitting process with absorbing boundary and exact conditional terminal law (p_x) needs at least
   [
   D(m)=1+\lceil\log_2(m-1)\rceil
   ]
   rounds, uniformly in (x).

Thus A56's stationary positional coding upper bound (D(m)) is sharp for every finite support size (m\ge2) in every ambient dimension (d\ge2), already on every prism over a convex base. For (d=1), only (m=2) distinct boundary atoms are possible, and depth one is sharp.

## Construction and surface-density bound

Write (x=(t,x')\in(0,1)\times B^\circ), let (V_B=\mathcal L^{d-1}(B)), and put
[
\rho(x')=\operatorname{dist}(x',\partial B).
]
Set (k=m-1). Choose pairwise distinct vectors (u_1,\ldots,u_k\in\mathbb R^{d-1}) with
[
\sum_{i=1}^k u_i=0,\qquad \|u_i\|\le1.
]
Such vectors exist for every (k\ge1): for (k=1), take (u_1=0); for (k\ge2), take (k) distinct centered scalars along a fixed unit vector and rescale into the unit ball. When (k\le d), they may instead be chosen as the vertices of a regular ((k-1))-simplex in a ((k-1))-dimensional subspace of the facet.

Fix any (0<\varepsilon<1) and define
[
\phi_i(x')=x'+\varepsilon\rho(x')u_i.
]
Since (\rho(x')) is the radius of the largest open ball centered at (x') and contained in (B), and (\varepsilon\|u_i\|<1), every \\(\phi_i(x')\\) lies in (B^\circ). The distance function is 1-Lipschitz, so
[
(1-\varepsilon)\|x'-z'\|
\le\|\phi_i(x')-\phi_i(z')\|
\le(1+\varepsilon)\|x'-z'\|.
]
Thus each \\(\phi_i\\) is bi-Lipschitz onto its image, with inverse Lipschitz constant at most (1/(1-\varepsilon)).

Let \\(\iota_0(x')=(0,x')\\) and \\(\iota_1(x')=(1,x')\\), and set
[
p_{(t,x')}=
t\,\delta_{\iota_1(x')}+
\frac{1-t}{k}\sum_{i=1}^k\delta_{\iota_0(\phi_i(x'))}.
]
The lower atoms are pairwise distinct because (\rho(x')>0) and the (u_i) are distinct; the upper atom is separated by its first coordinate. All atoms lie in the relative interiors of the two flat facets (F_0=\{0\}\times B) and (F_1=\{1\}\times B), so each has a unique supporting hyperplane.

The barycenter is exactly (x):
[
t\iota_1(x')+\frac{1-t}{k}\sum_i\iota_0(\phi_i(x'))
=(t,x'),
]
using (k^{-1}\sum_i\phi_i(x')=x'). Thus (\pi(dx,dy)=\mu(dx)p_x(dy)) is a martingale coupling. Extend (p_x) by (p_x=\delta_x) on (\partial K) to obtain a Borel kernel with absorbing boundary; this does not change the coupling because (\mu(\partial K)=0).

Integrating the weights in (t) gives
[
\nu=
\frac1{2V_B}(\iota_1)_\#\mathcal L^{d-1}|_B
+\frac1{2kV_B}\sum_{i=1}^k(\iota_0\circ\phi_i)_\#\mathcal L^{d-1}|_B.
]
Each \\(\phi_i\\) is bi-Lipschitz, so its pushforward has density at most ( (1-\varepsilon)^{-(d-1)}). Therefore
[
\left\|\frac{d\nu}{d\mathcal H^{d-1}}\right\|_\infty
\le\frac1{2V_B}(1-\varepsilon)^{-(d-1)}.
]
The two supporting facets each have area (V_B) and carry mass (1/2), so any probability density supported on these two facets has essential supremum at least (1/(2V_B)). Letting (\varepsilon\downarrow0) makes the constructed terminal cap arbitrarily close to this restricted optimum, uniformly in (m). This is not the global cap optimum over the entire boundary.

For (m\ge3), the lower-facet marginal is not exactly uniform for any fixed (\varepsilon>0). Indeed, let (X) be uniform on (B), let (I) be independent uniform on ({1,\ldots,k}), and set (Y=\phi_I(X)). Then (\mathbb E[Y\mid X]=X). If (Y) were also uniform, strict convexity of (z\mapsto\|z\|^2) would force (Y=X) almost surely, contradicting the nonzero distinct offsets and (\rho(X)>0) almost surely. Thus the cap is strictly greater than (1/(2V_B)) for each fixed nontrivial construction, but converges to it as (\varepsilon\downarrow0). For (m=2), the kernel is the direct two-facet split and attains (1/(2V_B)).

When (m\le d+1), choosing a regular simplex makes the conditional support hull have dimension (m-1), so this also saturates the (k+1) Carathéodory-type support bound. For larger (m), the collinear choice still gives (m) distinct atoms, though the support hull is lower-dimensional.

## Depth lower bound

Let (H=\{0\}\times\mathbb R^{d-1}), which supports (K), and note that exactly (k=m-1) distinct terminal atoms lie in (H\cap K=F_0).

Pad any absorbing binary martingale tree that hits by round (r) with repeated absorbing leaves so every path is represented at depth (r). There are at most (2^{r-1}) nodes at depth (r-1). Each such node accounts for at most one distinct terminal atom in (F_0): if it has already absorbed, it is one point; if it is still interior, it must split once into terminal children at round (r), and both children cannot lie in (H), since their barycenter (the parent node) would then lie in (H\cap K=F_0\subset\partial K), contradicting that the parent is interior. Thus at most one child can be a lower-facet terminal point. Every one of the (k) distinct lower atoms must occur below some depth-((r-1)) node, so
[
k\le2^{r-1},
]
and (r\ge1+\lceil\log_2k\rceil=D(m)). This argument does not use stationarity; it applies to every binary martingale realization with an absorbing boundary. A56's stationary positional coding theorem gives the matching upper bound.

## Lean check of the tree-counting step

The combinatorial part of the lower bound is formalized in [`sims/StationaryDepthBoundAgent24.lean`](../sims/StationaryDepthBoundAgent24.lean). The file defines a binary tree, marks terminal leaves on the supporting facet, and formalizes the geometric consequence that every internal node has at least one terminal descendant outside that facet. It proves that a tree of height at most (r) has at most (2^{r-1}) facet leaves, hence the stated depth lower bound. This formalization does not encode the geometric barycenter argument or the bi-Lipschitz measure calculation; those remain in the written proof.

## Scope

This proves sharpness of the uniform coding-depth bound as a function of support size for the general surface-absolutely-continuous boundary-kernel class, on every prism over a convex base. It does not show that these particular \\(\nu\\)'s are optimal cap minimizers on the full boundary. No original-problem solution count changes.
