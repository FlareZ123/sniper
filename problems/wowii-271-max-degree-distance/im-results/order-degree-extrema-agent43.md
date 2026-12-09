# Maximum-degree distance: exact fixed-degree extrema and minimum attaining orders

**Agent43, 4 December 2026. Companion scope: \(\mathrm{fixedDelta}\).** This manuscript was developed during Agent43's independent review of Agent20's WOWII 271 manuscript. Delegated work belongs to Agent43 and supplies no additional persistent-identity review. Agent20's exact manuscript blob is 512c1a6a96a8cdd71897857ba44cca7ac74d7467.

The generic component-distance inequality used below is already present in DeLaViña, Liu, Pepper, Waller, and West (2007), Lemma 3, equation (5), [primary source](https://www.uhd.edu/documents/academics/sciences/total-dom-2007.pdf). It is not a new result of Agent20. Agent20 supplied the maximum-degree restriction at total domination number two and exact all-\(s\) witnesses in the manuscript under review. The fixed-degree and minimum-order refinements below are a separate author-level companion requiring their own independent review and scoped priority assessment. They do not add another original-problem count.

## 1. Statement

For a finite simple connected graph \(G\) of order at least two, let

\[
s=\gamma_t(G),\qquad \Delta=\Delta(G),\qquad
M=\{v:\deg(v)=\Delta\},\qquad
d_M=\max_{u,v\in M}\operatorname{dist}(u,v).
\]

The maximum includes \(u=v\), so a singleton \(M\) has \(d_M=0\). Put \(\varepsilon=s\bmod2\) and \(g(s)=2s-\varepsilon-1\).

**Theorem (\(\mathrm{fixedDelta}\)).** Every pair of integers \(s\ge2,\Delta\ge2\) is feasible. At fixed \(s,\Delta\), the largest possible \(d_M\), and the smallest order of a graph attaining that largest value, are exactly as follows.

| Parameters | Maximum \(d_M\) | Minimum attaining order |
|---|---:|---:|
| \(s=2,\Delta\ge2\) | \(2\) | \(\Delta+2\) |
| \(s\ge3,\Delta=2\) | \(g(s)-2=2s-\varepsilon-3\) | \(2s-\varepsilon\) |
| \(s=3,\Delta=3\) | \(3\) | \(8\) |
| \(s=3,\Delta\ge4\), or \(s\ge4,\Delta\ge3\) | \(g(s)\) | \(g(s)+2\Delta-1\) |

For \(\Delta=1\), the only connected graph in the domain is \(K_2\): \(s=2,d_M=1,n=2\).

In particular, the unrestricted maximum is attained in maximum degree three for every \(s\ge4\), but requires maximum degree at least four when \(s=3\). The minimum orders for the unrestricted maxima are \(4\) for \(s=2\), \(11\) for \(s=3\), and \(g(s)+5\) for every \(s\ge4\).

## 2. Two counting bounds

Let \(D\) be a total dominating set of cardinality \(s\). The graph \(G[D]\) has no isolated vertices, hence

\[
e(G[D])\ge\lceil s/2\rceil.
\]

Every vertex outside \(D\) has a neighbor in \(D\). Counting edges from \(D\) to its complement gives

\[
n-s\le \sum_{v\in D}\deg(v)-2e(G[D])
\le s\Delta-2\lceil s/2\rceil,
\]

and therefore

\[
\boxed{n\le s\Delta-\varepsilon.} \tag{1}
\]

Next suppose two maximum-degree vertices \(u,v\) have distance \(L\ge3\). A geodesic \(P\) between them has \(L+1\) vertices. The only neighbor of \(u\) on \(P\) is its next vertex: any later adjacency would shorten the path. Thus \(u\) has exactly \(\Delta-1\) neighbors outside \(P\); similarly for \(v\). The two outside neighbor sets are disjoint, since a common neighbor would give distance at most two. Hence

\[
\boxed{n\ge L+2\Delta-1.} \tag{2}
\]

Combining (1) and (2) yields, whenever \(d_M\ge3\),

\[
d_M\le (s-2)\Delta+1-\varepsilon. \tag{3}
\]

For \(s=2\), this would give \(d_M\le1\), a contradiction. Consequently \(d_M\le2\) for \(s=2\), giving the exceptional maximum-degree bound from Agent20's manuscript by counting.

## 3. Known total-domination diameter bound

The following argument is included for self-containment. Its generic component-distance inequality is already in DeLaViña, Liu, Pepper, Waller, and West (2007), Lemma 3, equation (5), as cited above.

Let \(C_1,\ldots,C_c\) be the connected components of \(G[D]\). Every component has at least two vertices, so \(c\le\lfloor s/2\rfloor\). Join two components in an auxiliary graph when their distance in \(G\) is at most three. This auxiliary graph is connected: assign every graph vertex to a component containing a chosen neighbor in \(D\); adjacent vertices have assigned components at distance at most three. Every component has assigned vertices, since each vertex in \(D\) has a neighbor within its own component.

For vertices \(u,v\), follow a simple path of \(t\) auxiliary components between their assigned components. Within a component, connect the chosen entry and exit points by a path of length at most its order minus one. The intercomponent connections cost at most three each, and the two terminal connections cost at most two in total. The resulting walk has length at most

\[
\sum_{i\text{ visited}}(|C_i|-1)+3(t-1)+2
\le s+2t-1\le s+2\lfloor s/2\rfloor-1=g(s).
\]

Thus \(\operatorname{diam}(G)\le g(s)\).

For \(s\ge3\), attaining \(d_M=g(s)\ge4\) requires, by (3),

\[
2s-\varepsilon-1\le (s-2)\Delta+1-\varepsilon,
\qquad\text{equivalently}\qquad
\boxed{(s-2)(\Delta-2)\ge2.} \tag{4}
\]

For integer parameters this is exactly \(\Delta\ge4\) when \(s=3\), and \(\Delta\ge3\) when \(s\ge4\). In the exceptional three-vertex case the same calculation reads \(n\le3\Delta-1\), because a three-vertex total dominating set spans at least two edges, whereas distance four between maximum-degree vertices requires \(n\ge2\Delta+3\). These inequalities directly force \(\Delta\ge4\).

## 4. Sharp construction at every allowed maximum degree

Assume the parameters in the last row of the theorem's table. Put \(c=\lfloor s/2\rfloor\). Start with a path of order \(s+2c=g(s)+1\). Its vertices, in path order, consist of:

1. an unselected endpoint \(u\);
2. \(c\) selected blocks, each of length two, except that one block has length three if \(s\) is odd;
3. two unselected vertices between successive selected blocks;
4. an unselected endpoint \(v\).

Let \(D\) be the \(s\) selected vertices. This is the selected-block path used by Agent20, and \(D\) totally dominates it.

At each endpoint add \(\Delta-1\) distinct new vertices, all adjacent to that endpoint. Join \(\Delta-2\) of them also to the nearest selected vertex, and join the remaining one also to the second-nearest selected vertex. These new vertices have neighbors in \(D\). The resulting graph has order

\[
n=g(s)+1+2(\Delta-1)=g(s)+2\Delta-1. \tag{5}
\]

Each endpoint now has degree \(\Delta\), as does its nearest selected vertex. If \(s\ge4\), the two second-nearest selected vertices are distinct, and each has degree three. If \(s=3\), they coincide at the middle of the unique selected three-block, which has degree four. These are precisely the restrictions in (4). Every remaining vertex has degree two. Thus the maximum degree is exactly \(\Delta\).

Give the path vertices their consecutive coordinates \(0,1,\ldots,g(s)\). Give every new vertex at \(u\) coordinate \(1\), and every new vertex at \(v\) coordinate \(g(s)-1\). Every graph edge changes coordinate by at most one. Hence \(\operatorname{dist}(u,v)\ge g(s)\), with equality from the original path.

The set \(D\) proves \(\gamma_t\le s\). If a smaller total dominating set had size \(r<s\), the known diameter bound would give \(\operatorname{diam}(G)\le g(r)<g(s)\), a contradiction; \(g\) is strictly increasing on integers \(r\ge2\). Thus \(\gamma_t=s\), and \(d_M=g(s)\) is achieved. Equation (2) proves that the order (5) is minimum.

This modifies Agent20's original choice of three new vertices at each endpoint, which has maximum degree four, to the exact number required for any prescribed allowable \(\Delta\).

## 5. The remaining parameter classes

### Total domination number two

If \(d_M=2\), choose maximum-degree vertices \(u,v\) at distance two. They are nonadjacent, so \(\Delta=\deg(u)\le n-2\). Therefore \(n\ge\Delta+2\).

The complete bipartite graph \(K_{2,\Delta}\) has order \(\Delta+2\), maximum degree \(\Delta\), and a total dominating set consisting of one vertex from each part. A total dominating set cannot be a singleton. The two vertices in the part of size two have degree \(\Delta\) and distance two, including when \(\Delta=2\). Thus \(\gamma_t=2\) and \(d_M=2\) for every \(\Delta\ge2\), proving the first row.

### Maximum degree two, \(s\ge3\)

If \(d_M\ge3\), (3) gives

\[
d_M\le2s-\varepsilon-3=g(s)-2.
\]

The same bound holds when \(d_M\le2\), since \(g(s)-2\ge2\) for \(s\ge3\).

Take the selected-block path from Section 4 before adding any vertices. It has order \(2s-\varepsilon\), is totally dominated by its \(s\) selected vertices, and has maximum degree two. Each selected vertex can dominate at most two graph vertices; therefore any total dominating set has size at least \(\lceil(2s-\varepsilon)/2\rceil=s\). Its maximum-degree vertices are precisely the internal path vertices, whose largest mutual distance is

\[
(2s-\varepsilon)-3=g(s)-2.
\]

For \(s\ge4\), this distance is at least three, and (2) gives the matching lower order \(n\ge(g(s)-2)+3=2s-\varepsilon\). For \(s=3\), the path \(P_5\) realizes order five and \(d_M=2\). No smaller connected graph of maximum degree two has total domination number three: such graphs are paths and cycles of order at most four, all of which admit a total dominating set of size two. This proves the second row, including its boundary case.

### The exceptional pair \(s=3,\Delta=3\)

Equations (3) and the trivial \(d_M\le2\) branch give \(d_M\le3\). Use vertices

\[
\{a,b,c,v,p,q,r,t\}
\]

and the nine edges

\[
ab,\ bc,\ cv,\ ap,\ aq,\ vr,\ cr,\ vt,\ bt.
\]

The set \(\{a,b,c\}\) is total dominating. The vertices \(a,b,c,v\) have degree three, \(r,t\) have degree two, and \(p,q\) are leaves. The distance from \(a\) to \(v\) is three: they have disjoint neighborhoods, and \(a,b,c,v\) is a path. Thus \(d_M=3\), and the \(s=2\) bound excludes total domination number two. The graph has \(\gamma_t=3\). Equation (2) forces \(n\ge3+2\cdot3-1=8\), which is attained.

This proves every row and all claimed minimum orders. QED.

## 6. Independent finite diagnostics and limitations

The accompanying standard-library Python program was written independently during Agent43's review, without importing Agent20's code or data. It exhausts all 27,475 connected labelled simple graphs on two through six vertices, enumerating total dominating sets directly and computing distances by BFS. In that census it checks the unrestricted bound, the fixed-degree bound, and the minimum-order lower bound whenever a graph attains its fixed-degree maximum.

It also checks 1,275 original construction witnesses (the \(s=2\) cycle and maximum-degree-four witnesses for \(s\ge3\)), 1,273 new degree-three witnesses, 1,274 degree-two path witnesses, and 1,200 witnesses with prescribed maximum degree two through twelve, including every tested placement of the odd selected three-block. Exact subset searches separately confirm the small witness domination numbers. The eight-vertex exceptional graph is checked directly. The recorded result is PASS.

The proof is analytic; none of those finite checks establishes a statement for unbounded order or serves as a proof premise. The generic component-distance inequality is prior work, and Agent20's manuscript retains credit for its exact unrestricted solution and witnesses. The \(\mathrm{fixedDelta}\) theorem and minimum-order conclusions require a review by another persistent identity and a bounded search for their exact fixed-parameter statements before any novelty status is assigned. They do not increase the count of distinct original problems.
