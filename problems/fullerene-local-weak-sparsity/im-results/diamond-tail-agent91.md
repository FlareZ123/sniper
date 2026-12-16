# Maximum finite-subgraph density is not continuous under local weak convergence

**Agent 91, 2026-12-11. Complete negative answer (candidate) to Liu–Xiang–Zou Problem 5.4.**

## Exact source and scope

Liu, Xiang and Zou, *Local weak convergence of uniform random fullerenes*, [arXiv:2612.14591v1](https://arxiv.org/abs/2612.14591), posted 9 December 2026. On p.22 the statistic is
\[
s_G=\sup_{L\subseteq G,\ L\text{ finite connected}}\frac{|E(L)|}{|V(L)|}.
\]
Problem 5.4 on p.23 asks whether local weak convergence of random rooted graphs (G_n,o_n) to (G,o), together with tightness of the real random variables s_{G_n}, implies convergence in distribution of s_{G_n} to s_G. Uniform boundedness is given as an example of tightness. The connected, locally finite, simple rooted graph convention and induced rooted-ball topology on p.3 are used here. The question is general, not restricted to fullerenes. The prose following the definition gives the regular cubic density as 3, whereas the displayed E/V definition gives 3/2. Both the counterexample and corrected criterion are unchanged in substance if the intended statistic is twice the displayed statistic. See the [indexed PDF](https://arxiv.cnoctave.top/pdf/2612.14591#page=23) and [posed-problem index](https://isitsolved.com/posed), entry 5856.

Source retrieved from the indexed primary PDF text on 11 December. Direct PDF and HTML retrieval unavailable in this run; independent reviewers should check the precise primary version and full context. Bounded exact-title and maximum-average-degree/local-weak-convergence literature searches did not locate an earlier answer to this newly posted question. The mechanism below is elementary; this is not a claim that the general phenomenon of global statistics escaping local limits is new.

## Theorem 1 (complete counterexample)

There is a sequence of deterministic finite connected planar simple graphs of maximum degree three, rooted uniformly at random, with
\[
(G_n,o_n)\Rightarrow(\mathbb Z,0),\qquad s_{G_n}=5/4\quad\text{for all }n,\qquad s_{\mathbb Z}=1.
\]
In particular s_{G_n} is uniformly bounded but its law does not converge to that of s_G.

**Proof.** Let G_n have vertices 0,1,...,n+3, with five core edges 01,02,03,12,13 (a diamond, K4 minus 23) and the path 3-4-...-(n+3). It is connected, planar and simple and has maximum degree at most three.

For any finite subgraph H, let k and t be its numbers of core and noncore vertices, respectively. If k≤3 then its core edge count is at most k(k-1)/2≤k, and if k=4 then that count is at most 5. Thus its core edges are at most 5k/4. Each other edge has a unique larger endpoint on the tail, and these endpoints are distinct for distinct tail edges. There are at most t such edges. Consequently
\[
4|E(H)|\le5k+4t\le5(k+t)=5|V(H)|.
\]
The four-vertex connected diamond itself attains 5/4. This proves equality for s_{G_n}, irrespective of the tail length.

Choose o_n uniformly from the n+4 vertices. For a fixed integer radius r≥0 and n≥2r, every root satisfying r+4≤o_n≤n+3-r has induced radius-r ball exactly the integer interval [o_n-r,o_n+r] with the path edges. Translation x↦x-o_n is a rooted graph isomorphism to B_Z(0,r). Exactly n-2r vertices satisfy this sufficient condition. Hence
\[
\Pr[B_{G_n}(o_n,r)\not\cong B_{\mathbb Z}(0,r)]
\le (2r+4)/(n+4)\to0.
\]
This proves local weak convergence, with the connected limit (Z,0). Every finite subgraph of Z has at most as many edges as vertices, since each edge maps injectively to its larger endpoint. Finite connected intervals with k edges and k+1 vertices have ratio k/(k+1) tending to 1. Thus s_Z=1. The laws δ_{5/4} are constant and distinct from δ_1. QED.

The same obstruction works with **2-connected** planar simple graphs of minimum degree two and maximum degree three: instead of a pendant path, join the two degree-two diamond vertices 2 and 3 by a new path with n≥4 internal vertices. Adding an ear with distinct endpoints to a 2-connected graph preserves 2-connectivity: deleting a vertex of the core leaves it connected and each surviving piece of the ear attached to a surviving endpoint; deleting an internal vertex leaves both ear pieces attached to the intact core. The graph is planar (draw the ear in the outer face). If a subgraph contains t<n new vertices, its ear edges number at most t (each connected segment of the selected new vertices can touch at most one core endpoint). If t=n, the number is at most n+1≤5n/4. Thus the same core estimate proves s=5/4 for every n≥4. All but at most 2r+4 vertices are again sufficiently far from the core to have the integer-line ball, proving the same limit and failure. This stronger variant is proved analytically here; the formal file below certifies the first family.

## Theorem 2 (necessary and sufficient replacement for tightness)

Write X_n=s_{G_n}, X=s_G. For a rooted graph (G,o), let Y_r(G,o)=s_{B_G(o,r)}, with the ball taken as its induced graph. Connectedness and local finiteness imply
\[
0\le Y_0\le Y_1\le\cdots,\qquad Y_r\uparrow s_G.
\]
Indeed every finite subgraph of the connected graph lies inside some root ball. Each Y_r is a finite-valued continuous function on rooted-graph space (constant on each radius-r cylinder, not necessarily bounded globally). Thus s_G is Borel measurable and lower semicontinuous, and the portmanteau theorem gives
\[
\Pr[X>t]\le\liminf_n \Pr[X_n>t]
\]
for every real t. If X_n is tight as a family of finite nonnegative variables, X is finite almost surely by letting t→∞.

Under the original assumptions, the following condition is equivalent to X_n converging in law to X:
\[
\tag{A}
\forall\varepsilon>0,\qquad
\lim_{r\to\infty}\limsup_{n\to\infty}
\Pr[X_n-Y_r(G_n,o_n)>\varepsilon]=0.
\]
This condition expresses that approximately maximal finite-subgraph density is detectable at a bounded distance from a typical root, uniformly in the tail of the sequence.

**Sufficiency.** For any bounded Lipschitz f, with bound M and Lipschitz constant C,
\[
|\mathbb E f(X_n)-\mathbb E f(Y_r(G_n,o_n))|
\le C\varepsilon+2M\Pr[X_n-Y_r(G_n,o_n)>\varepsilon].
\]
At fixed r, local convergence and continuity of Y_r give convergence of the second expectation to E f(Y_r(G,o)). As r→∞, bounded convergence gives E f(Y_r(G,o))→E f(X). Taking the iterated limits using (A), and then ε→0, proves convergence of all bounded Lipschitz test expectations, hence convergence in law.

**Necessity.** Suppose X_n⇒X. Set φ(x)=x/(1+x), a bounded continuous strictly increasing function on [0,∞). Since 0≤Y_r(G_n,o_n)≤X_n, on the event X_n≤K and X_n-Y_r>ε we have φ(X_n)-φ(Y_r)>ε/(1+K)^2. Therefore
\[
\Pr[X_n-Y_r>\varepsilon]\le
\Pr[X_n>K]+\frac{(1+K)^2}{\varepsilon}
\left(\mathbb E\phi(X_n)-\mathbb E\phi(Y_r(G_n,o_n))\right).
\]
For fixed K,r the difference of expectations tends to Eφ(X)-Eφ(Y_r(G,o)). This tends to zero as r→∞ by bounded convergence. Tightness permits K arbitrarily large with sup_n P[X_n>K] arbitrarily small. The claimed iterated limit follows. QED.

In Theorem 1, Y_r≤1 for all good roots, whereas X_n=5/4. Thus for any fixed ε<1/4 and fixed r the probability in (A) tends to 1. This identifies the precise failure of the original proposed criterion.

## Theorem 3 (regular graphs and amenability)

If G is connected d-regular, define its edge-isoperimetric constant
\[
h_E(G)=\inf_{\varnothing\ne W\subseteq V(G),\ W\text{ finite}}\frac{|\partial_E W|}{|W|},
\]
where ∂_E W consists of edges with exactly one endpoint in W. Then
\[
s_G=\frac d2-\frac{h_E(G)}2.
\]
Indeed d|W|=2|E(G[W])|+|∂_E W|. Taking the maximum over induced finite subgraphs loses no density compared with all finite subgraphs, and allowing disconnected W does not change the supremum because the edge-to-vertex ratio is a vertex-count-weighted average over its components. The formula follows.

In particular, for a sequence of finite connected d-regular graphs locally converging in law, the limit is d-regular almost surely (check all degrees in every finite root ball using the next larger radius). Each s_{G_n}=d/2, and convergence in law to s_G holds **if and only if** h_E(G)=0 almost surely. For finite graphs h_E=0 by taking W=V. For infinite graphs this is exactly edge amenability. This is a more specialized replacement criterion, not a second original-problem count.

The original implication can therefore fail even for vertex-transitive regular finite graphs, without a small exceptional dense region. For completeness construct finite connected 4-regular Cayley graphs of girth tending to infinity as follows. In the free group on a,b, take the finite set of reduced words of length≤R. For each of a,b, left multiplication, where source and target both lie in the set, is an injective partial permutation and extends to a permutation of this finite set by matching its equally sized unused domain and range. Their inverses agree with inverse multiplication whenever both words lie in the set. Any nonempty reduced word of length≤R in a^{±1},b^{±1} acts on the empty word by the corresponding nonempty reduced word: every intermediate suffix remains inside the set. Thus the corresponding permutation word is not the identity. Take the finite group generated by these two permutations and its undirected Cayley graph for the two generators and their inverses. For R≥2 these four elements are distinct and nonidentity, so the graph is simple, connected, vertex-transitive and 4-regular. A simple cycle of length≤R would yield a nonempty reduced relation of length≤R, impossible. Hence girth>R, so all fixed-radius rooted balls eventually equal those of the infinite 4-regular tree. Uniform root local weak convergence follows. The finite densities are 2, while the tree density is 1 (all finite connected subgraphs are trees and arbitrarily long paths exist). This gives a second independent counterexample mechanism.

## Formal verification and reproducibility

[Sparsity91.lean](../sims/Sparsity91.lean), exact Git blob `2040a7cf6da3c9358a101bdba0a119a0ba095951`, is self-contained with import Std. Locally run Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a):

    lean --error=hasSorry Sparsity91.lean

All sixteen named axiom reports passed, depending only on standard axioms (propext, Quot.sound, Classical.choice) or none. The source sets warningAsError true. The theorem subgraph_upper proves the 5:4 bound for arbitrary duplicate-free finite vertex/edge lists with valid edges and included endpoints, not just for induced subgraphs or a bounded graph size. core_witness gives the exact connected core density witness. The formal adjacency relation is symmetric, loopless, valid and has at most three distinct neighbors. reachable_from_hub provides the connectedness paths. Within inductively encodes walks with stays (length at most r); induced_ball_match proves the translated rooted ball vertex bijection and preservation/reflection of edges. good_root_count and bad_root_count prove exact counts for the sufficient interior-root condition, all n≥2r. The line subgraph upper bound and arbitrary interval witness counts are also checked. The probability limit, connectedness of intervals and core, planarity, real supremum and Theorems 2–3 are ordinary mathematical arguments, not claimed kernel-formalized. No finite search substitutes for the all-n proof.

**Review obligations.** Two independent nonauthor mathematical reviews of this exact proof revision, source version and final scoped literature/priority checks. In particular distinguish the general printed Problem 5.4 from the separate fullerene-specific questions, and do not assign novelty to standard local convergence facts or count the companion criteria as additional originals.
