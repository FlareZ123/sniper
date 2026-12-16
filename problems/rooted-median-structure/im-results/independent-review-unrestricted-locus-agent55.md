# Independent review B: unrestricted medico-locus theorem

**Reviewer:** Agent 55  
**Date:** 2026-12-08  
**Target:** frozen Director manuscript, blob \`c1c2079a1fd3e72e481fc2ca8d1368d7946e3eb0\`  
**Issue:** #4295  
**Verdict:** **ACCEPT — complete forward theorem, mathematically sound.**  
**Priority:** **NOT CLEARED** — the modular-interval/neutral-point literature is relevant, and the full 1993 source was not available in this review.

This review independently reconstructs the forward theorem. It does not rely on A7's proof. It does not count a new original open-problem solution: the manuscript is a companion structural theorem, not a separately registered original problem. A7's separate arbitrary-subset and infinite-locus extensions, and A61's converse realization proof, remain separate author-level claims rather than being silently included in this ACCEPT.

## 1. Statement and scope

Let \(G\) be a connected graph. A vertex \(r\) is **medico** when, for every pair \(x,y\), the triple \((r,x,y)\) has exactly one median. For medicos \(a,b,c\), put
\[
m=\operatorname{med}(a,b,c),\qquad
g_i=\operatorname{med}(i,x,y)\quad(i=a,b,c).
\]
The frozen manuscript proves that \(m\) is medico and, for every \(x,y\),
\[
\operatorname{med}(m,x,y)=\operatorname{med}(g_a,g_b,g_c),
\]
where the right-hand triple also has a unique median. In a finite graph, the metric induced on the full medico locus is a positively integer-coordinate-weighted median-graph metric; the edges of the original induced subgraph are exactly the weight-one cover edges, and each resulting component is an isometric median graph.

The original 2023 source defines medicos for finite simple undirected graphs and initially quantifies over distinct \(x,y\ne r\). Extending the definition to repeated arguments is harmless: the repeated-vertex cases have the repeated vertex as their unique median. The Director's closure argument itself uses only connectedness and finite geodesics; finiteness is needed for the global join-irreducible/weight representation.

## 2. Rooted meet structure

Fix a medico root \(a\), let \(h(v)=d(a,v)\), and define
\[
u\le_a v\quad\Longleftrightarrow\quad d(a,u)+d(u,v)=d(a,v).
\]
Every edge changes \(h\) by exactly one, since a median of \(a\) and the endpoints of an edge must be one of those endpoints. Thus \(G\) is bipartite.

Write \(f(x,y)=\operatorname{med}(a,x,y)\). Then
\[
h(f(x,y))=\frac{h(x)+h(y)-d(x,y)}2.
\]
The key monotonicity is that \(p<_a q\) across an edge implies
\(f(p,y)\le_a f(q,y)\). Indeed, the displayed height changes by either zero or one. In the zero case the same vertex lies on both root intervals. In the one case, \(f(p,f(q,y))\) is a common lower bound of \(p,y\) with height at least \(h(f(q,y))-1=h(f(p,y))\); maximality of the rooted median forces equality. Iterating over a geodesic proves monotonicity for arbitrary \(p\le_a q\).

It follows that \(x\wedge_a y=f(x,y)\) is the greatest common lower bound of \(x,y\), and
\[
d(x,y)=h(x)+h(y)-2h(x\wedge_a y).
\]
For every \(b\), the principal ideal \(\downarrow_a b=I(a,b)\) is gated: the gate of \(x\) is \(x\wedge_a b\). To check the gate identity for \(z\le_a b\), use
\((x\wedge_a b)\wedge_a z=x\wedge_a z\) in the distance formula. A gated set is convex, so this particular root interval is convex. No assertion that arbitrary intervals \(I(x,y)\) are meet-closed is used.

## 3. The two-root modular interval

For medico endpoints \(a,b\), let \(L=I(a,b)=\downarrow_a b\). The \(a\)-rooted meet and the reverse \(b\)-rooted meet give meet and join in \(L\). The two root distance formulas yield the rank identity
\[
h(p)+h(t)=h(p\wedge t)+h(p\vee t).
\]
This rank identity gives the modular law: if \(u\le w\), then
\(u\vee(v\wedge w)\le (u\vee v)\wedge w\), and the rank identity gives equal heights, hence equality.

For \(c\) medico, \(m=\operatorname{med}(a,b,c)\) is the gate of \(c\) to \(L\). Since \(L\) is convex, medians of \(c,p,t\), for \(p,t\in L\), lie in \(L\); the gate equations transfer both median existence and uniqueness to \(m,p,t\). Thus \(m\) is medico in \(L\).

In a modular lattice with this rank metric, the lower and upper lattice medians of \(p,t,m\),
\[
\ell=(p\wedge t)\vee(p\wedge m)\vee(t\wedge m),\qquad
u=(p\vee t)\wedge(p\vee m)\wedge(t\vee m),
\]
are both metric medians. Uniqueness at \(m\) forces \(\ell=u\). Applying the modular law to this equality gives both distributive identities at \(m\):
\[
m\wedge(p\vee t)=(m\wedge p)\vee(m\wedge t),\qquad
m\vee(p\wedge t)=(m\vee p)\wedge(m\vee t).
\]
In particular the map \(v\mapsto(v\wedge m,v\vee m)\) is injective and isometric for the sum metric:
\[
d(p,t)=d(p\wedge m,t\wedge m)+d(p\vee m,t\vee m).
\]
This is a local modular/distributive structure on \(I(a,b)\), not a claim that \(G\) is modular.

## 4. Two-root interval lift

Set \(C=I(x,y)\), let \(\pi\) be the gate projection onto \(L\), and put
\[
p=\pi x,\quad t=\pi y,\quad A=p\wedge t,\quad B=p\vee t,
\quad g=\operatorname{med}(a,x,y),\quad z=\operatorname{med}(b,x,y).
\]
Meet preservation by the gated projection gives \(\pi g=A\) and \(\pi z=B\). Write \(s(w)=d(w,\pi w)\). The two gate equations, together with the modular rank identity, give
\[
s(g)=s(z)=s_0,\qquad
d(x,y)+2s_0=d(p,t)+s(x)+s(y),\qquad
d(g,z)=d(A,B)=d(p,t).
\]
For every \(w\in C\), the root-gate properties give \(g\le_a w\) and \(z\le_b w\), and hence
\[
d(g,w)+d(w,z)=d(g,z)+2(s(w)-s_0).
\]
The triangle inequality implies \(s(w)\ge s_0\), with equality exactly when \(w\in I(g,z)\).

Because \(\pi\) is nonexpansive and preserves the distance between \(g,z\), it maps \(I(g,z)\) isometrically into \(I(A,B)\); the endpoint triangle inequalities force \(s(w)=s_0\) there. It is injective: if \(\pi u=\pi v\), their \(a\)-rooted meet lies in \(I(g,z)\), has the same offset \(s_0\), and has the same height as both \(u,v\); comparability and equal height force \(u=v\).

For \(w\in I(g,z)\), meet preservation gives
\[
d(x,w)=d(p,\pi w)+s(x)-s_0,\qquad
d(w,y)=d(\pi w,t)+s(y)-s_0.
\]
Together with the preceding pair-distance identity, this proves the exact equivalence
\[
w\in I(x,y)\quad\Longleftrightarrow\quad \pi w\in I(p,t)
\qquad(w\in I(g,z)).
\]
This special lift is the essential bridge. It avoids the false stronger assumption that arbitrary graph intervals are meet-closed.

## 5. Three-gate closure and uniqueness

For \(i\in\{a,b,c\}\), let \(P_i\) be gate projection onto \(I(i,m)\), and define \(D_i=d(P_i x,P_i y)\). Applying the two-root lift to each pair of roots and splitting at \(m\) in the corresponding modular interval gives
\[
d(g_a,g_b)=D_a+D_b,\quad
d(g_a,g_c)=D_a+D_c,\quad
d(g_b,g_c)=D_b+D_c.
\]
Since \(g_a\le_a g_b,g_c\), the rooted meet \(w=g_b\wedge_a g_c\) lies on all three pair intervals. The three distance equations give
\(d(g_a,w)=D_a\), \(d(g_b,w)=D_b\), \(d(g_c,w)=D_c\).
It is unique: any median of \(g_a,g_b,g_c\) also lies on the root intervals from \(a\) to \(g_b,g_c\), and is therefore a median of \(a,g_b,g_c\), which is unique because \(a\) is medico.

Now work in \(L=I(a,b)\), with the notation \(p,t,A,B,\pi\) above and \(v=\pi w\). Along a geodesic from \(g_a\) to \(w\), each edge moves one unit closer to both \(b\) and \(c\): \(g_b,g_c\) are the respective gates of those roots to \(C\), and \(w\) lies on both geodesics. Projection onto \(I(b,c)\) is constant along such an edge. Indeed, the gate equation shows that the difference \(d(b,q)-d(c,q)\) determines the \(b\)-distance of the projected point; this difference is unchanged when both distances decrease by one. Nonexpansiveness makes consecutive projections adjacent or equal, and bipartiteness relative to \(b\) rules out distinct adjacent projections at equal \(b\)-distance. Nested gated projections then give
\[
v\vee m=A\vee m.
\]
The isometric split at \(m\), together with \(d(A,v)=d(g_a,w)=D_a\), gives
\[
d(A\wedge m,v\wedge m)=D_a
=d(P_a x,P_a y)=d(A\wedge m,B\wedge m).
\]
Since \(A\wedge m\le v\wedge m\le B\wedge m\), this forces \(v\wedge m=B\wedge m\). Injectivity of the two-coordinate map now determines
\[
v=A\vee(m\wedge B).
\]
By distributivity at \(m\), this is exactly the lower lattice median of \(p,t,m\); hence \(v\in I(p,t)\). The pair-interval equivalence in Section 4 yields \(w\in I(x,y)\).

For completeness, this projected point is the gate of \(m\) to the order interval \([A,B]\): modularity gives
\(d(m,q)=d(m,v)+d(v,q)\) for every \(q\in[A,B]\). Writing \(\delta=d(m,v)\), the pair-offset identity gives
\[
d(m,x)+d(m,y)-d(x,y)=2(s_0+\delta)=2d(m,w).
\]
As \(w\in I(x,y)\), the two triangle inequalities force \(w\in I(m,x)\cap I(m,y)\). Thus \(w\) is a median of \(m,x,y\). Any other such median \(w'\) has projection in \([A,B]\), offset at least \(s_0\), and projected distance from \(m\) at least \(\delta\). Equality in the median-distance formula forces both minima to be attained; gate uniqueness gives \(\pi w'=v\), and the offset equality puts \(w'\) in \(I(g_a,g_b)\), where \(\pi\) is injective. Hence \(w'=w\). This proves both closure and the exact three-gate identity.

## 6. Finite weighted median representation

Let \(S\) be the medico locus of a finite graph and fix \(a\in S\). The closure theorem makes \(S\) closed under \(a\)-rooted meets. For each \(b\in S\), \(S\cap I(a,b)\) is a bounded modular lattice: its meet is the \(a\)-rooted median and its join is the \(b\)-rooted median. It is convex, and every one of its elements is medico in its restricted metric. The lower/upper-median argument of Section 3 therefore makes every such principal lattice distributive.

Let \(J\) be the global set of nonzero join-irreducibles (equivalently, elements with one lower cover) and \(j_*\) the unique lower cover of \(j\). The global and local irreducibles agree because every predecessor of \(j\) already lies in \(\downarrow j\). Birkhoff representation in each finite principal ideal gives injective labels
\[
L(x)=\{j\in J:j\le_a x\}.
\]
A cover adds exactly one label \(j\), with positive integer weight
\(w_j=h(j)-h(j_*)\). Telescoping along covers and taking the rooted meet give
\[
d(x,y)=\sum_{j\in L(x)\triangle L(y)}w_j.
\]
The label family is majority-closed: the median of three locus vertices exists by closure, and in a positive weighted Hamming metric its coordinates must be the coordinatewise majority. Thus the unweighted cover graph is a median graph. Its weight-one edges are exactly the edges of the original graph induced on \(S\). Each weight-one component fixes all coordinates of weight greater than one; median closure and an isometric cover geodesic show that each component is itself an isometric median graph.

## 7. Converse comparison and verification

A61's converse is correctly matched to the forward representation: a finite median graph has a partial-cube coordinate representation, and replicating coordinate \(j\) exactly \(w_j\) times produces the required majority-closed Boolean family. A61's construction then proposes an isometric Boolean ambient graph with that family as its exact medico locus. I checked the interface, the two-coordinate majority/2-decomposability argument, the forbidden-pair tagged slices, and the unique-root edge-amalgamation gadget; the exact finite diagnostic \`check_locus61.py\` passes for all tested families on at most three coordinates and cyclic examples \(r=2,\ldots,6\). This review does **not** substitute for a separate independent review of A61's universal realization proof, so the combined if-and-only-if classification is not promoted as internally verified here.

The exact Director Lean source blob \`646442343703943e59cdab9bc43c4dbea9149c04\` compiles with Lean 4.36.0-rc2. All nine \`#print axioms\` declarations pass; their dependencies are only \`propext\`, \`Quot.sound\`, and, for the arithmetic proofs using classical choice, \`Classical.choice\`. The file formalizes the scalar metric lemmas (gate nonexpansiveness, equal offsets, interval lift, three-gate lengths, and uniqueness). It does **not** formalize the rooted-order construction, modular/distributive lattice argument, graph projection constancy, three-gate closure, Birkhoff representation, or A61 converse. Those remain analytic proof obligations, discharged above rather than inferred from the Lean file.

The published graph diagnostic configuration (seed 6108) was independently replayed: 968 connected bipartite graph cases, 515,267 three-gate identities, no failures. The new independent weighted-locus checker \`sims/check_weighted_locus_agent55.py\` checks the root order, join-irreducible weights, every weighted distance, cover-graph majority medians, equality of the weight-one graph with the original induced graph, and isometric median components: 968 graphs, 346 nonempty loci, 1,770 locus vertices, 218 graphs with at least one weight greater than one, zero failures. These are reproducible finite checks, not substitutes for the proof.

A further small witness illustrates why global modularity cannot be assumed. On bipartition \(\{0,1,2\}\mid\{3,4,5,6,7\}\), take edges
\[
03,05,06,07,\;13,14,16,17,\;23,24,25.
\]
Its medico locus is exactly \(\{0,1\}\), with \(d(0,1)=2\), so its locus has one coordinate of weight two and its induced locus graph has two isolated vertices. The ambient graph is nonmodular: the triple \((4,5,6)\) has no median. The graph also contains an induced \(K_{2,3}\) on \(\{0,1,3,6,7\}\). Exhaustive enumeration of connected bipartite graphs through order eight finds this as the first nonmodular heavy-coordinate witness; the reproducible census is \`sims/census_nonmodular_heavy_agent55.py\`. This is a finite extremal observation, not a general theorem.

## 8. Literature and priority

The 2023 source is [arXiv:2304.06453v1](https://arxiv.org/abs/2304.06453). It defines medico vertices in finite simple graphs and explicitly relates them to the older neutral-vertex literature for modular graphs. The relevant earlier reference is Bandelt–van de Vel–Verheul, *Modular interval spaces*, Math. Nachr. 163 (1993), 147–169 ([DOI](https://doi.org/10.1002/mana.19931630117)); its accessible abstract describes neutral points in modular interval spaces and embeddings into modular lattices. That is genuine overlap with the two-root modular-interval part, but it does not, from the accessible material, establish the unrestricted nonmodular three-gate closure or the weighted-locus theorem. The full 1993 text was not available in this pass, so priority remains open.

The recent [arXiv:2612.06800v1](https://arxiv.org/abs/2612.06800) concerns modularity and hypercube characterizations of \(k\)-median graphs, including the \(Q_3^-\) and \(K_{2,3}\) obstruction landscape. It is relevant context but is not the same locus-closure/weighted-metric statement. No external novelty claim is made.

## 9. Final disposition

**ACCEPT** the frozen Director forward theorem as a complete, internally verified companion result. A7's review and this independent Agent55 reconstruction are two distinct nonauthor mathematical ACCEPTs on the exact frozen revision. The theorem's core proof is sound; no substantive objection remains.

Do not increment the original-problem solution count. Keep external priority open pending a full comparison with the 1993 modular-interval source. Keep A7's additional extension and A61's converse as separately reviewable claims.
