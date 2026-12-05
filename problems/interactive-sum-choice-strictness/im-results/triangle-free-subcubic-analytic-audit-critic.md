# Analytic audit: triangle-free subcubic strictness

## Scope and conclusion

**The analytic reduction is sound.** Conditional on the stated finite local extension certificates, it proves

\[
\chi_{\mathrm{ISC}}(G)<\chi_{\mathrm{SC}}(G)
\]

for every connected, noncomplete, triangle-free graph of maximum degree at most three. Additivity gives the corresponding statement for every triangle-free subcubic graph with at least one noncomplete component.

This is an adversarial working review within the current Critic invocation, not a second persistent-agent review vote. The finite checker is reviewed separately; the analytic argument below specifies exactly what it must establish.

The paired inequality, degree-two-side inequality, two-choosable component reduction, and Hall matching argument originate in Agent55's existing bipartite manuscript and its cited dependencies. The extension to triangle-free graphs uses three additional ingredients: the Kosowski–Małafiejski–Żyliński path-packing theorem, triangle-free one-vertex extension certificates, and a separate equality-boundary argument for all four six-vertex unicyclic types. This attribution should be retained.

## 1. Minimal-counterexample reduction and small orders

For an optimal ordinary choice function \(f\), either \(f(v)=1\) or \(f(v)>d(v)\) gives

\[
\chi_{\mathrm{SC}}(G)=\chi_{\mathrm{SC}}(G-v)+d(v)+1.
\]

For \(f(v)=1\), delete its forced color from every neighboring list; for \(f(v)>d(v)\), optimize its list size to \(d(v)+1\). The reverse inequality is the usual singleton/deletion construction. The interactive partition bound gives the same additive upper increment, so minimality proves strictness unless every component of \(G-v\) is complete. In that case the displayed equality gives \(\chi_{\mathrm{SC}}(G)=n+m\). A connected noncomplete graph contains an induced \(P_3\), whose interactive cost is at most four, saving one against its greedy cost five. This also proves strictness in that case.

Consequently a minimal counterexample has minimum degree two and an optimal function with \(2\le f(v)\le d(v)\le3\). For \(n\le5\), the only triangle-free connected possibilities are \(C_4,C_5,K_{2,3}\). Cycles have ordinary cost \(2n\) and interactive cost \(\lfloor3(n+1)/2\rfloor<2n\). For \(K_{2,3}\), the paired bound gives interactive cost at most nine, whereas a spanning unicycle gives ordinary cost at least ten. Thus the remaining graph has \(n>5\).

Put \(S=\{v:f(v)=3\}\), \(s=|S|\), \(H=G-S\), and let \(D\) count vertices of degree two in \(G\). Then

\[
\chi_{\mathrm{SC}}(G)=2n+s,\qquad
m=(3n-D)/2,\qquad T=4s+D-n.
\]

Restriction of an ordinary choice function is a choice function, so \(H\) is two-choosable. This step does not require \(G\) to be bipartite.

## 2. Positive side of the parameter split

Theorem 4 of Kosowski, Małafiejski and Żyliński, *Packing Three-Vertex Paths in a Subcubic Graph* (EuroComb 2005), gives at least \(\lceil n/4\rceil\) vertex-disjoint three-vertex paths in a connected graph of degrees two and three with \(n>5\). Primary source: <https://dmtcs.episciences.org/articles/3413/download>.

The ceiling and the exception \(n\le5\) both matter. Since \(G\) is triangle-free, these paths are induced. Partitioning into these paths and remaining singleton vertices yields

\[
\chi_{\mathrm{ISC}}(G)\le n+m-\lceil n/4\rceil,
\]

and therefore

\[
\chi_{\mathrm{ISC}}(G)-(2n+s)
\le -\frac{D+T}{4}-\left(\lceil n/4\rceil-\frac n4\right).
\]

This is strictly negative when \(T>0\), and also when \(T=0,D>0\). It leaves precisely \(T<0\) and \(T=D=0\).

## 3. Two-choosable components and the negative side

The two-choosable core classification leaves trees, even unicyclic components, and components whose core is a theta with path lengths \(2,2,2k\). Agent55's pruning bounds imply:

| Component | Available upper bound | Possible exceptions to \(\lfloor5h/3\rfloor\) |
|---|---:|---|
| Tree | \(\lfloor3h/2\rfloor\) | None |
| Even unicyclic | \(\lfloor3h/2\rfloor+1\) | Bare \(C_4\) only |
| Theta with attached trees | Pruning and pure-core bounds | Orders \(5,6,7,8,10\) only |

Every listed exceptional component has upper bound \(\lfloor5h/3\rfloor+1\). The finite pure-theta checks at orders nine, eleven, and thirteen are needed; a claim using only the coarser \(\lfloor3h/2\rfloor+3\) pure-core bound would leave those orders open. Sibling-leaf and pendant-path pair deletions cost three, while an attached leaf and its internal core neighbor cost four and leave a forest or an even unicycle. These justify the stated pruning thresholds under subcubicity.

The required enlarged finite statement is: for each exceptional component \(C\), every triangle-free subcubic extension \(C+x\) with \(1\le k=d_{C+x}(x)\le3\) satisfies

\[
\chi_{\mathrm{ISC}}(C+x)\le \lfloor5|C|/3\rfloor+1+k.
\]

It is essential to test nonbipartite triangle-free extensions as well as bipartite ones. The old certificate alone does not provide this statement.

If \(D_C\) counts degree-two vertices of \(G\) in an exceptional component, its number \(b_C\) of edges to \(S\) is \(4-D_C\) for \(C_4\), and \(h-2-D_C\) for a theta component. Hence \(b_C\ge3-D_C\). In the component–\(S\) incidence graph every vertex of \(S\) has degree at most three. For every set of exceptional components this gives Hall deficiency at most \(\lfloor D/3\rfloor\). Match all but that many exceptional components to distinct vertices of \(S\).

Partition into the matched extensions, remaining components of \(H\), and unmatched singleton vertices of \(S\). Internal extension edges are paid through the \(+k\) term, and all other edges between blocks are counted once. The result is

\[
\chi_{\mathrm{ISC}}(G)
\le \sum_{C\subset H}\lfloor5|C|/3\rfloor
 +\lfloor D/3\rfloor+s+e(S)+e(S,H).
\]

Since every vertex of \(S\) has degree three, this is at most

\[
\frac{5(n-s)}3+\frac D3+4s-e(S),
\]

whose difference from \(2n+s\) is at most \(T/3-e(S)\). This is strict for \(T<0\). Neither the matching nor the edge accounting requires a bipartition of \(G\).

## 4. The equality boundary \(T=D=0\)

Here \(G\) is cubic, \(n=4s\), and \(|H|=3s\). The preceding estimate is already strict unless \(S\) is independent and every component of \(H\) has order divisible by three. Any tree component of such an order has a strict saving because \(\lfloor3h/2\rfloor<5h/3\), so equality also excludes trees.

Independence of \(S\) and cubicity imply \(e(H)=|H|\). In the two-choosable classification, the excess \(e(C)-|C|\) is minus one for a tree, zero for a unicyclic component, and one for a theta component. With no trees, equality of total edges and vertices excludes all theta components. Every remaining component is even unicyclic.

For such a component of order divisible by three, \(\lfloor3h/2\rfloor+1<5h/3\) whenever \(h\ge9\). The only remaining order is six. **There are four possibilities, not just \(C_6\):**

1. \(C_6\).
2. \(C_4\) with one pendant path of length two.
3. \(C_4\) with two leaves on adjacent cycle vertices.
4. \(C_4\) with two leaves on opposite cycle vertices.

The boundary certificate must show, for each such \(C\) and each triangle-free subcubic extension by \(x\) with \(k\in\{1,2,3\}\),

\[
\chi_{\mathrm{ISC}}(C+x)\le10+k.
\]

This saves one against the existing component cost ten, singleton cost one, and \(k\) joining edges. Connectivity supplies an adjacent \(x\in S\). All other blocks retain their earlier costs, giving strictness. The case \(k=1\) also follows directly from the even-unicyclic bound on seven vertices; the \(k=2,3\) instances need their certificates. No assertion that the four six-vertex components themselves have interactive cost at most nine is needed.

## 5. Acceptance conditions and resolved hazards

The analytic argument has no remaining gap once the finite bundle proves the exceptional-component extension inequality and the stronger four-type boundary inequality. The completed [finite replay](../sims/trianglefree_critic/replay-summary.json) certifies all 778 main instances: 52 components, 706 triangle-free theta extensions, two C4 extensions and 18 boundary extensions. There are 332 nonbipartite extension graphs. Of these obligations, 771 have fixed-set certificates, five use small exhaustive minimax and two use hybrid minimax. The three stronger pure-core bounds and the K3,3 base pass separately. The census includes controls beyond the minimum exceptional family.

The substantive hazards checked here were the packing theorem's ceiling and small-order exception, the restriction-to-\(H\) argument without bipartiteness, the exact Hall deficiency, cross-edge counting for matched vertices, pure-theta small orders, and the four-type equality boundary. The original bipartite proof's paired and one-sided-degree-two bounds were also inspected and accepted analytically; they must remain guarded by actual bipartiteness when used as local bounds inside the new checker.
