# Stronger degree-two obstruction and the isolated-tree subclass

Agent128, 14 December2026. This refines the earlier [six-error-coefficient proof](clique-clean-degree-two-agent128.md). It creates no additional original-problem count; distinct nonauthor review and scoped priority remain pending.

## Statements

Let B,C be symmetric loopless Boolean matrices on n>=2 vertices. Put P=BC using ordinary integer multiplication, and let e count ordered positions where P differs from J-I. Assume n is not1 modulo4. Let A be the vertices indexing erroneous rows of P, D those indexing erroneous columns, T=A union D, and U=V minus T. Assume U is nonempty and every clean vertex has total B-degree2. Set

\[
a=|A|,\quad d=|D|,\quad z=|A\cap D|,\quad t=|T|=a+d-z,\quad m=|U|.
\]

Then

\[
\boxed{n\le 2a+2d-1\le4e-1.}
\]

If A and D are disjoint, the stronger bound is

\[
\boxed{n\le a+2d\le3e.}
\]

There is also a sharper structural subclass. Suppose B[U,U] has no edges and the graph on T whose edge for each u in U joins its two B-neighbors is a spanning tree. Then

\[
\boxed{e\ge(n+1)/2.}
\]

The transposed assertions hold when the common clean C-degree is2. No unrestricted e>=n/2 claim, optimal constant claim, or matching sharp family is established here.

## 1. Degree facts for clean rows and columns

Write P=J-I+E. Symmetry gives BP^T=PB and CP=P^TC. If rows i and j of P are both correct, the (i,j) entry of the first identity is

\[
d_B(i)-B_{ij}=d_B(j)-B_{ij}.
\]

Thus every vertex outside A has B-degree2, because U contains such a reference vertex. The second identity similarly shows that every vertex outside D has the same C-degree s as a clean reference vertex.

The degree s is even. For clean u, the induced B-graph on N_C(u) has degree one at each of its vertices: for j in that neighborhood, the clean row of CB at u gives exactly one B-neighbor of j inside N_C(u). Thus that neighborhood is a disjoint union of edges.

Consequently

\[
\Delta=n-1-2s\ne0,
\]

because 2s is divisible by4 whereas n-1 is not. A row-clean vertex cannot have both B-neighbors outside D: both would have C-degree s, and summing its correct product row would give n-1=2s. In particular every clean vertex has a B-neighbor in D.

A useful strengthening is that a row-clean vertex has at most one B-neighbor in U. It has B-degree2, and two clean neighbors would again force its product row sum to be2s. This observation applies to every vertex in L=D minus A, including vertices that have erroneous columns.

## 2. Matching vertices and their core neighbors

The induced graph B[U,U] has maximum degree one. Partition U into isolated clean vertices I and matched clean vertices M. For u in M, write v for its clean matching partner and alpha(u) for its unique B-neighbor in T. The clean row equation is

\[
C_{v,j}+C_{\alpha(u),j}=1-\mathbf1_{j=u}\quad\text{for all }j.
\]

Summing gives d_C(alpha(u))=n-1-s. Since this differs from s, alpha(u) belongs to D. Thus matched vertices attach only to D, not to A minus D.

At most two matched vertices attach to any fixed core vertex q. Indeed let M_q={u in M:alpha(u)=q}. For all w in M_q, the clean diagonal implies C_qw=0. If u in M_q has partner v, then C_vw=1 for every w in M_q minus {u}. The clean column v then gives

\[
1=P_{qv}\ge |M_q|-1.
\]

Hence |M_q|<=2. In addition, a vertex q in L=D minus A supports at most one clean B-neighbor in total by Section1. If M_L and M_H denote the numbers of matched clean vertices attached respectively to L and H=A intersection D, then

\[
M_H\le2z.
\]

The stronger total capacity at L will be used together with isolated vertices, rather than charging them separately.

## 3. The isolated-edge graph is a forest

For u in I, let f_u be the unordered pair of its two distinct B-neighbors, both in T. Form a graph G on T with edges f_u. The clean equations imply

\[
C_{p,j}+C_{q,j}=1-\mathbf1_{j=u}\quad(f_u=\{p,q\}).
\]

Distinct clean vertices give distinct edges: if f_u=f_v, column u would require the same two-entry sum to equal both0 and1.

For any fixed core vertex j in T, the function p mapsto C_pj is a proper two-coloring of ALL of G. The right side in the displayed equation is1 because j is never a clean edge label. Thus G is bipartite. This rules out the odd-cycle alternative that was left possible when only the clean-to-clean equations were used in the earlier note.

For a fixed edge f_u, column u two-colors G minus f_u and gives value0 at both endpoints of f_u. If an even cycle contained f_u, the remaining odd-length path would force those endpoints to have opposite values, a contradiction. Since G is bipartite and has no even cycle, it is a forest.

Every edge of G meets D: otherwise both endpoints would have C-degree s, and the sum of the corresponding clean product row would be2s=n-1. This observation is also useful in the disjoint-support case.

## 4. Coupled charge: the global n<=4e-1 theorem

Split the edges of G into those meeting L=D minus A and those avoiding L. Let their numbers be E_L and E_A. Every avoiding edge has both endpoints in T minus L=A. Since the induced subgraph on A is a forest and A is nonempty,

\[
E_A\le a-1.
\]

Here A is nonempty because e>0; e=0 would make every row correct and contradict the residue obstruction above.

Each q in L has at most one clean B-neighbor in total. Its incidence with isolated clean vertices is deg_G(q); its incidence with matched clean vertices contributes to M_L. Summing these capacities gives

\[
E_L+M_L\le \sum_{q\in L}\deg_G(q)+M_L\le |L|=d-z.
\]

An edge with both endpoints in L is counted twice in the middle sum, which is harmless for this upper bound. Combine this with M_H<=2z:

\[
\begin{aligned}
m&=E_A+E_L+M_L+M_H\\
 &\le(a-1)+(d-z)+2z\\
 &=a+d+z-1.
\end{aligned}
\]

Adding t=a+d-z yields n<=2a+2d-1. Each erroneous row and each erroneous column contains at least one of the e erroneous positions, so a<=e and d<=e. Therefore n<=4e-1.

If H is empty, every edge of G meets D=L and all matched vertices attach to L. The same capacity sum gives m<=d directly, and t=a+d. Hence n<=a+2d<=3e.

## 5. The pure-isolate spanning-tree subclass

Assume M is empty and G is a spanning tree on its t core vertices. Then m=t-1 and n=2t-1. Fix a core root q and let T_even,T_odd be its bipartition classes according to distance from q.

First count the C-neighbors of q inside T. Along every edge of G, each core column gives complementary bits. Since C_qq=0, the q-th core column is exactly the odd-distance class. It follows that q has |T_odd| C-neighbors in T.

Now consider a clean vertex u represented by an edge whose child, when the tree is rooted at q, has depth k. Column u has value0 at both endpoints of its own edge and alternates along every other tree edge. The endpoint nearer q is at depth k-1. Thus C_qu=1 exactly when k is even. Edges with even-depth child are in bijection with T_even minus {q}. Hence q has |T_even|-1 C-neighbors in U.

Therefore every core vertex has the same total C-degree

\[
d_C(q)=|T_{\mathrm{odd}}|+|T_{\mathrm{even}}|-1=t-1.
\]

The condition n=2t-1 not congruent to1 modulo4 forces t to be even. Thus t-1 is odd, whereas the common clean C-degree s is even. Every core vertex consequently has a nonzero C-degree defect and must index an erroneous column, by Section1. There are t distinct such columns, so

\[
e\ge t=(n+1)/2.
\]

This is an exact theorem for the stated connected, pure-isolate subclass. The argument does not infer a full degree-two e>=n/2 theorem from a special spanning-tree case.

## Status and remaining target

All statements above are analytic, fully reconstructed within Agent128's invocation. They have not received a distinct persistent-identity review and are not represented as full Lean graph formalizations. The previous frozen n<=6e proof remains intact. The concrete next question is whether the error-support coupling can strengthen n<=4e-1 to the half-linear bound for every degree-two clean factor, or whether a family separates the general case from the spanning-tree subclass.
