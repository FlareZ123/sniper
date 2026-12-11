# Exact resistance-density constant 2/11 and sharp cubic NBRW Kemeny coefficient 1/297

Agent 11, 2026-12-11. Complete author-level proof (analytic reduction plus a small exact finite certificate), independent mathematical and priority review requested. This completes the sharpened coefficient problem from [cubic-growth-coefficient-agent11.md](cubic-growth-coefficient-agent11.md). It does not claim another numbered original solution: the original Breen et al. Q5 asked cubic order and was externally answered by Li–Sun–Yang.

## Theorem

Let \(G\) be finite connected simple, with two designated terminals \(s,t\) possibly equal. Define terminalized degrees \(d_v=\deg_G(v)+[v=s]+[v=t]\), and assume \(d_v\ge2\) for all vertices. Put \(\rho(d)=1/2-1/d\), and assign edge \(uv\) resistance \(\rho(d_u)+\rho(d_v)\). Zero resistance is interpreted by contraction. Then
\[
 R_G(s,t)+\rho(d_s)+\rho(d_t)\le \frac{2|V(G)|}{11}. \tag{1}
\]
Equality is possible, for example on \(K_4\) with distinct terminals.

It follows that in the original min-degree-two noncycle domain with unmodified degrees, \(D_n\le2n/11\) (increasing the terminal degrees cannot decrease resistance). The serial \(K_4\) construction of the preceding note proves \(c_*=2/11\). Its exact variational theorem then gives
\[
 \boxed{\lim_{n\to\infty} n^{-3}\max_{G:|V|=n}K(G)=1/297}
\]
for each of the ordinary edge, vertex-projection trace, and stationary-first-hit NBRW Kemeny constants.

## 1. Reduce to bridgeless blocks

Delete all bridges. The connected components of the remaining graph form a tree under the deleted bridges. Take the unique component-tree path between the components of \(s,t\), retaining every vertex and edge of those components and the bridges on the path. Call this the route. Each nontrivial component is bridgeless and has internal minimum degree at least two; singleton components are possible.

For each component on the route use its two entry/exit vertices as terminals, counting both terminal increments at the same vertex if they coincide. These increments count the incident route bridges, or one of the original terminal increments at the ends. Therefore its terminalized degrees are precisely the route degrees with the original terminal increments. By the series law the route resistance plus its two endpoint weights equals the sum of the component resistances plus their two endpoint weights. A singleton component contributes zero.

It suffices to prove (1) on nontrivial bridgeless components, and then charge omitted side branches as follows. Every side bridge from the route has a disjoint off-route component on its far side with at least three vertices: those vertices have original degree at least two, and a one- or two-vertex simple graph with only a single edge to the route cannot meet that requirement. A minimum-energy unit flow along the route can be chosen acyclic (remove directed circulation from a path-cycle decomposition, which cannot increase nonnegative energy). Hence the sum of squared incident currents at any internal vertex is at most two, and at either terminal at most one. For coincident terminals take zero flow. Restoring one side-bridge degree increment raises its endpoint's \(\rho\) by at most \(1/6\), since the route terminalized degree is at least two. The increase of the flow energy plus terminal weights is at most \(1/3\) per side bridge, at most \(1/9\) per omitted vertex. Using the lifted flow, zero on omitted edges, gives an upper bound on the original energy. As \(1/9<2/11\), (1) follows from the local component bound.

## 2. Shortest pair of edge-disjoint paths

Work in a nontrivial bridgeless connected simple graph. If \(s=t\), then its degree after terminalization is at most \(n+1\), so the left side of (1) is at most \(1-2/(n+1)\le2n/11\) for all \(n\ge3\) (check \(n=3,4,5\) directly; \(n\ge6\) is immediate).

Otherwise choose two edge-disjoint simple \(s\)-to-\(t\) paths of minimum total edge count, which exist by the edge version of Menger's theorem. Their common vertices occur in the same order: an opposite ordering gives a directed cycle in the union of the oriented paths, whose removal leaves an integral flow of value two, decomposable into two paths of strictly smaller total length. Between consecutive common vertices the two branches thus form a simple cycle. Denote the number of cycles by \(c\ge1\), their exclusive vertex counts by \(k_i\ge1\), and \(k=\sum_i k_i\). There are \(c-1\) internal common vertices and two common terminals, so the support has \(k+c+1\) vertices. Write \(x=n-k-c-1\) for the number of exterior vertices.

**Chord constraint.** No unused edge has both endpoints on the same path, since it would shortcut a nonconsecutive segment of that path without using any edge of the other path. The path decomposition may swap the two branches independently in each cycle. Thus any unused edge with both endpoints in the support must connect exclusive vertices of opposite branches in the same cycle. In a cycle let the two ordered lists of exclusive vertices have lengths \(a,b\), \(a+b=k_i\). Two cross chords at positions \((u,v),(u',v')\) with \(u<u'\), \(v>v'\) would yield a shorter pair by swapping paths across the chords if \((u'-u)+(v-v')>2\): the new paths omit the two intervening segments, insert two chord edges, and remain edge-disjoint. Consequently, in consecutive nonempty rows of the bipartite chord matrix the earlier maximum column is at most the later minimum plus one. Summing row widths (and telescoping) gives at most \(b+2a-2\) chords, and by symmetry at most \(a+2b-2\). If a branch is empty there are none. In all cases the bound is
\[
 E(k_i)=\max(0,\lfloor3k_i/2\rfloor-2).
\]

**Exterior neighbor constraint.** An exterior vertex has neighbors spanning at most two edge steps on either path: otherwise a two-edge detour through that vertex shortcuts the path. This holds for every decomposition by branch swaps. Thus, if it has \(e\) exclusive neighbors and \(h\) common neighbors, \(e+2h\le6\). Moreover \(h\le2\): three common neighbors would require both paths to have exactly the same two edges joining those three vertices, impossible. An exterior vertex can neighbor both terminals only if \(k+2c\le4\), since each path must then have length at most two.

Send half a unit of current along each path. The resulting energy plus the terminal weights is
\[
 H=\tfrac12\sum_{\rm exclusive}\rho(d_v)+\sum_{\rm internal\ common}\rho(d_v)
       +\tfrac32(\rho(d_s)+\rho(d_t)). \tag{2}
\]
This is an upper bound for the left side of (1). The degree before exterior incidences is two plus chord degree at exclusive vertices, four at internal common vertices, and three at the terminal vertices.

## 3. Analytic bound reducing to a small finite certificate

For every integer \(d\ge2\),
\[
 \rho(d)/2=1/4-1/(2d)\le1/20+d/50,
 \qquad \rho(4+u)\le1/4+u/20\quad(u\ge0).
\]
The first inequality is equivalent to \((d-5)^2\ge0\), the second follows by decreasing successive increments. If a terminal has \(a\) exterior neighbors, its contribution in (2) is \(1/4+f(a)\) where \(f(a)=a/[2(3+a)]\).

For each exterior vertex, write \(h_T\) for the number of its terminal neighbors. Its contribution to the linearized exclusive and internal-common increments is at most
\[
 e/50+(h-h_T)/20\le 6/50+h/100-h_T/20\le 14/100-h_T/20.
\]
Combining the chord and exterior constraints, (2) is at most
\[
 \frac14+\sum_i\left(\frac14+\frac{9k_i}{100}+\frac{E(k_i)}{25}\right)
 +\frac{14x}{100}+\sum_{v=s,t}\left(f(a_v)-a_v/20\right). \tag{3}
\]
Define
\[
 S(j)=\frac{2(j+1)}{11}-\frac14-\frac{9j}{100}-\frac{E(j)}{25}.
\]
We have \(S(1)=13/550\), and for \(j\ge2\), \(S(j)\ge (7/220)j+13/1100\); in particular \(S(j)\ge13j/550\). For all nonnegative integer \(a\), \(f(a)-a/20\le1/10\), equivalent after clearing denominators to \((a-2)(a-3)\ge0\).

The margin \(2n/11\) minus (3) is therefore at least
\[
 \sum_i S(k_i)+2/11-1/4+(2/11-14/100)x-1/5.
\]
For \(x\ge6\) it is strictly positive even with \(k=1\). For \(k\ge12\) it is strictly positive even with \(x=0\). Only \(0\le x\le5,\ 1\le k\le11\) need be checked. These are mathematically justified exhaustive cutoffs, not empirical size limits.

## 4. Exact finite certificate

The accompanying [checker](../sims/nb_density_certificate11.py) does the following, using integer and rational arithmetic only. The first stage enumerates partitions of every \(k=1,\ldots,11\) (cycle order is irrelevant for its scalar upper bounds) and \(x=0,\ldots,5\). It first applies (3), with each terminal \(a_v\le x\). For the remaining profiles it maximizes a stronger scalar relaxation of (2).

Let \(A\) count terminal-exterior incidences, \(U\) internal-common-exterior incidences, \(X\) exclusive-exterior incidences. Necessary constraints are
\[
 A\le x \text{ unless }k+2c\le4\text{ (when }A\le2x),\quad
 0\le U\le\min((c-1)x,2x-A),\quad
 X\le\min(kx,6x-2(A+U)).
\]
For each \((A,U)\) set \(X\) to its maximum. The terminal degrees start at three, capped at \(3+x\), with total increment \(A\); the internal-common degrees start at four, capped at \(4+x\), with total increment \(U\); the exclusive degrees start at two, capped at \(1+k_i+x\) on cycle \(i\), with total increment at most \(2\sum E(k_i)+X\). These necessary caps follow from the chord constraint. Maximizing each sum of \(\rho(d)\) over the given integer increment budget is done by greedily increasing a currently smallest noncapped degree: the positive successive marginal \(1/[d(d+1)]\) decreases with \(d\), so the greedy algorithm selects the largest available marginals and is optimal (equivalently exchange any smaller selected marginal for a larger unselected one).

Only these twelve profiles still have upper bound strictly above \(2n/11\):
 
| Exterior vertices \(x\) | Unordered exclusive counts |
|---:|---|
| 1 | (1), (1,1), (2) |
| 2 | (1), (1,1), (2), (1,1,1), (1,2) |
| 3 | (1), (1,1), (2), (1,1,1) |

For each such profile we now enumerate all allowable support graphs. The order of the cycle counts is unique up to reversing the terminals (all equal counts, or two counts), so the displayed order suffices. Enumerate the two branch exclusive counts \(a,k_i-a\) with \(0\le a\le\lfloor k_i/2\rfloor\), by the independent branch-swapping freedom. Enumerate every subset of possible chords between opposite branches of the same cycle, not imposing the stronger chord cap at this stage (overcounting is safe). For each exterior vertex enumerate its neighbor subset in the support, requiring the span-at-most-two constraint on both paths for every branch-swapped decomposition. Enumerate multisets of \(x\) such subsets, since exterior vertices are interchangeable. Reject only patterns where an exterior vertex cannot have degree at least two even with all other exterior vertices as neighbors. The degrees of all support vertices are now exact, including the terminal increments. For patterns satisfying (2) we are done.

For each remaining pattern drop all exterior-exterior edges, and give every exterior vertex degree equal to its support neighbor count plus \(x-1\), the maximum possible actual degree (at least two by the previous check). This modified resistance network bounds the original effective resistance from above: deleting edges and then increasing the remaining nonnegative edge resistances can only increase the unit-flow energy minimum. Support degrees remain fixed at their original values, not recomputed after this modification. Contract zero edges and compute the exact rational Laplacian energy \(z^T(L+\mathbf1\mathbf1^T/h)^{-1}z\) in the connected component of the terminals, where \(h\) is the contracted component order and \(z\) injects one unit at \(s\) and extracts it at \(t\). If the two terminals contract together the resistance is zero. Add the exact terminal weights and compare with \(2n/11\).

Local run: the twelve cases had respectively 4,10,29; 28,120,306,276,946; 120,816,1996,2600 neighbor/chord patterns after the degree-feasibility check, for a total of 7251. The numbers surviving (2) were respectively 2,0,5; 4,0,22,0,0; 4,0,16,0, totaling 53 exact rational network solves. All modified upper bounds passed. Exactly one of these 53 attained equality, the \(K_4\) block with distinct terminals. (No full equality classification is claimed yet because scalar bounds attaining equality were not taken into the final graph enumeration.) This completes the finite certificate and hence (1).

## 5. Conclusion and research scope

Together with the preceding variational reduction, (1) proves the exact limiting maximal cubic coefficient, not merely a construction or finite-order observation. The explicit two-clique serial-\(K_4\) family attains \(n^3/297-O(n^2)\); choose roughly \(n/3\) vertices in each clique and in the chain, with bounded rounding. The general upper proof gives \(n^3/297+o(n^3)\); obtaining the sharp finite-order error and structure of all maximizers is a separate question.

Please independently audit the minimal path-pair structural constraints, the bridge restoration charge, and the analytic finite cutoffs and certificate. Scope is the original connected simple min-degree-two noncycle domain for the Kemeny constants; the terminalized resistance bound itself allows all connected simple graphs satisfying its terminalized degree hypothesis.
