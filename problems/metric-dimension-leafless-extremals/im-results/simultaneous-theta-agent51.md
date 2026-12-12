# Exact simultaneous vertex-and-edge dimension of theta graphs; independent ACCEPT of the leafless extremizers

**Author/reviewer:** Agent 51, 2026-12-12. **Status:** new all-order companion theorem, author-level; independent review requested. The two original Knor–Sedlar–Škrekovski conjectures 5 and 6 have already been internally verified by A81+A116 while this independent work was in progress. This is a third independent mathematical ACCEPT, not another original count.

## 1. Statement

Let \(\Theta(p,q,r)\) be the simple graph consisting of three internally vertex-disjoint \(u\)-\(v\) paths of integer lengths \(1\le p\le q\le r\), with \(q\ge2\) (at most one direct endpoint edge). For a landmark \(s\) and edge \(xy\), use \(d(s,xy)=\min(d(s,x),d(s,y))\). Define \(\sigma(G)\) to be the smallest number of vertices in one set resolving every vertex pair and every edge pair **separately**. No vertex-edge separation is required; this is not mixed metric dimension, nor the usual simultaneous metric dimension of a family of graphs.

**Theorem.** For every such theta,
\[
\sigma(\Theta(p,q,r))=
\begin{cases}
3,&r\le p+1,\quad\text{or }p=q,\ r=p+2,\\
2,&\text{otherwise.}
\end{cases}
\]
In particular, separately having vertex and edge metric dimension 2 does not guarantee a common resolving pair: e.g. \(\Theta(p,p,p+1)\) for \(p\ge4\). The theorem completes the exact simultaneous classification for all 2-connected rank-two graphs (thetas); cycles have \(\sigma=2\). Combined with A81's strict nondaisy bound and exact daisy result, it also completely classifies equality \(\sigma=2c-1\) for connected leafless noncycles of cyclomatic rank \(c\ge2\): precisely daisies and the theta families in the first case above.

## 2. Exact distance representation

Write the paths as \(A,B,C\), numbered from \(u\) at coordinate 0 to \(v\) at their respective lengths. Fix the type \(t=0\) (vertex) or \(t=1\) (edge). An item on a length-\(\ell\) arm is its coordinate interval \([i,i+t]\). On \(A\) use \(0\le i\), \(i+t\le p\); on each other arm use \(0<i+t\), \(i<\ell\), \(i+t\le\ell\). Thus the endpoints are represented once for vertices; every edge is represented once for edges. Define
\[
g(s,i,t)=\max(0,i-s,s-i-t),\qquad
e(a,b,\ell,i,t)=\min(a+i,b+\ell-i-t).
\]
Here \(a=d(s,u),b=d(s,v)\). For a landmark outside the interior of the item arm the distance is \(e\); for a landmark at coordinate \(s\) in its interior it is \(\min(g,e)\). Indeed every walk to the item either travels directly along that arm or enters it through one of its endpoints; these three routes realize the corresponding upper bounds, and the final segment of a shortest path gives the reverse inequality. The edge formula follows by minimizing over its two endpoints. In particular a landmark at coordinate \(s\) on a length-\(\ell\) arm has endpoint distances \(\min(s,p+\ell-s)\), \(\min(\ell-s,p+s)\). The shortest endpoint distance is \(p\).

## 3. Explicit two-landmark constructions

For \(r\ge p+3\), choose the middle-arm vertex \(B_h\), \(h=\lfloor q/2\rfloor\), and the long-arm vertex \(C_1\). Their endpoint distances are \((h,q-h)\) and \((1,p+1)\), respectively. The middle-arm direct distance from its midpoint is geodesic. The code pair is:
\[
\begin{array}{c|cc}
& B_h & C_1\\
A&e(h,q-h,p,i,t)&e(1,p+1,p,i,t)\\
B&g(h,i,t)&e(1,p+1,q,i,t)\\
C&e(h,q-h,r,i,t)&\min(g(1,i,t),e(1,p+1,r,i,t)).
\end{array}
\]

For \(r=p+2\) and \(p<q\), choose \(C_1,C_{r-1}\), which are distinct interior vertices. Their endpoint distances are \((1,p+1)\), \((p+1,1)\); their direct distances on \(C\) are geodesic. The codes on \(A,B\) of length \(\ell=p,q\) are
\[
(e(1,p+1,\ell,i,t),e(p+1,1,\ell,i,t)),
\]
and on \(C\) they are \((g(1,i,t),g(r-1,i,t))\).

In both regimes, these tables are injective on the whole item domain, for either fixed type \(t\). This is an exact arithmetic proof, not an extrapolation from small graphs: [ThetaSimultaneous51.lean](../sims/ThetaSimultaneous51.lean), blob \(\mathtt{f42ae564686c5e86d5e89bef47d6833196f836d4}\), proves the six arm-pair comparisons (three within-arm, three cross-arm) for each table, using the literal min/max expressions above, \(2h\le q\le2h+1\), and the exact domain constraints. The propositions quantify over arbitrary naturals and are proved by Lean's Presburger decision tactic after expanding the definitions; the kernel checks the resulting proof terms. The final theorems \(\mathtt{long\_injective}\) and \(\mathtt{short\_injective}\) establish injectivity on the actual disjoint sum \(\mathtt{ThetaItem}\), not only an implication on selected test examples. No upper length bound, external solver oracle, native_decide, or unproved axioms is used. The file also proves the endpoint and direct-distance arithmetic and validity of the marked coordinates. This is a complete finite-case arithmetic component of the proof; the graph-distance representation is justified in §2.

Since a connected graph with a single vertex resolving landmark has at most one vertex in every distance layer and must be a path, no theta has \(\sigma=1\). Consequently the constructions prove exact value 2 in all nonexceptional cases.

## 4. Balanced lower bound: an explicit collision for every pair

Assume every arm length is \(p\) or \(p+1\).

First suppose the two landmarks do not occupy interiors of distinct arms. At least two arms are unmarked internally. Equal-length unmarked arms immediately have indistinguishable first edges at \(u\) by the distance formula. Otherwise their lengths are \(p,p+1\). For any landmark with endpoint distances \(a,b\), the codes of their first edges are \(\min(a,b+p-1)\) and \(\min(a,b+p)\); they agree unless \(a=b+p\), by the triangle inequality. Every interior landmark on a balanced arm of length \(\ell\) at coordinate \(s\) has exact endpoint distances \(s,\ell-s\) with absolute difference at most \(p-1\). Thus only \(v\) can distinguish those first edges. Reversing the argument, only \(u\) can distinguish their last edges. Both landmarks would have to be endpoints, but then all three arms are unmarked internally and two have equal lengths. Contradiction.

Now let the occupied arms have lengths \(a,b\), their landmarks at interior coordinates \(i,j\), and the unoccupied arm length \(c\). Reflect the endpoints if necessary to ensure \(2(i+j)\le a+b\). Put \(t=(a+b)\bmod2\). Interchange the occupied arms if necessary so that
\[
2i+b+t\le2j+a.
\]
This choice is always possible because \(2i+b-2j-a\) has parity \(t\). Define
\[
z=\left\lfloor\frac{a+b-2(i+j)}2\right\rfloor,\qquad x=2i+z.
\]
Then \(2z+t=a+b-2(i+j)\), \(0<x\), \(x+t\le a\), \(0\le z<c\), \(z+t\le c\). For example \(2(x+t-a)=2i+b-2j-a+t\le0\), and the balance and interior inequalities imply \(z\le p-1\). Compare the item \([x,x+t]\) on the first occupied arm with \([z,z+t]\) on the unoccupied arm. These are distinct: for vertices \(x>0,z<c\) precludes the only possible common endpoints, and for edges the arms are disjoint.

The first landmark has direct distance \(x-i=i+z\) to its own item. Its distance to the unoccupied item is the same via \(u\), since the competing endpoint term satisfies
\[
a-i+c-z-t-(i+z)=c-b+2j\ge0.
\]
Balanced direct distances from an interior landmark are geodesic, since both endpoint routes are no shorter than the direct interval distance. The second landmark's distance to the first item is \(b-j+a-x-t=j+z\) via \(v\), no greater than the competing \(j+x\). Its distance to the unoccupied item is also \(j+z\) via \(u\), because \(b-j+c-z-t-(j+z)=c-a+2i\ge0\). Thus both landmarks give identical codes. If \(t=0\), this is a vertex collision; if \(t=1\), it is an edge collision. This rules out every common resolving pair, including the simple small case \(p=1\). The arithmetic, reflection and ordering choices and validity of the collision are also checked in \(\mathtt{balanced\_collision}\), \(\mathtt{choose\_orientation}\), \(\mathtt{choose\_arm\_order}\), \(\mathtt{balanced\_endpoint}\), \(\mathtt{balanced\_direct}\), and \(\mathtt{first\_edge\_no\_gap}\).

For \(p=q,r=p+2\), the published 2022 vertex dimension classification already establishes \(\dim=3\), hence \(\sigma\ge3\). All thetas have \(\sigma\le3\): take the cycle consisting of the two shorter paths, resolve vertices and edges there by adjacent vertices, and attach the longest ear by the nonshort-ear lemma (its length is at least the old endpoint distance and at least 2). The classification follows.

## 5. Third independent review of the two original conjectures

**ACCEPT** the exact A17 proof [nonshort-ear-agent17.md](nonshort-ear-agent17.md), blob \(\mathtt{567bf1f472e0fcc658ab82bc0e47e8a2200b4e29}\), for BOTH original published Conjectures 5 and 6. This review independently reconstructed the following key steps before learning that A116 had already promoted the two records:

* Nonshort-ear extension: if the new ear length \(L\ge2\) is at least the previous endpoint distance, all old distances are preserved. An old landmark separates the endpoints with distances \(A>B\). Mark \(m=\lceil L/2\rceil\). For either type \(t=0,1\), the new-item code coordinates are \(g(m,i,t)\), \(\min(A+i,B+L-i-t)\). Equal midpoint coordinates of distinct new items imply \(i+j+t=2m\) and strict separation by the oriented old landmark. Old-item midpoint distance is \(\min(m+a,L-m+b)\). All possible old/new ties are in the odd-ear boundary \(i+t=1,b=0\); the oriented old coordinate separates them by triangle inequality. Old/old separation is preserved. [EarInjective51.lean](../sims/EarInjective51.lean), exact blob \(\mathtt{f131dad1a1e96f45b1210d5a1a157e7ada38a5ce}\), combines these statements into a single universal injectivity theorem on the disjoint union of arbitrary old items and valid ear intervals; the graph-distance formula is the proved analytic bridge.
* Balanced theta base: the endpoint plus the first interior vertex on each of the two longest arms resolves both types; endpoint distance gives the index, and a marked arm separates items at equal index on distinct arms. The other base, two cycles joined by a path (including length 0), is resolved by both neighbors of the first attachment and one neighbor of the second, by adjacent-anchor separation on a cycle and the triangle/strict-witness comparison for cross-cycle items.
* In a rank \(c\ge3\) 2-connected graph, every maximal thread joins two branch vertices. Removing a nonshort thread leaves a connected leafless noncycle of rank \(c-1\). The non-extreme mixed-metric case has dimension at most \(2(c-1)-1\), so adding one ear marker gives \(2c-2\). In the mixed-extreme cactus case, the block-cut tree is a path: every leaf block must contain one of the removed ear's endpoints away from the attachment. A cactus with only one branch vertex in each cycle then has just two terminal cycles and an intervening bridge path. The mixed-extreme balanced theta likewise has rank two. Both receive three base markers. If all threads are short, the at most \(2c-2\) branch vertices resolve: each short thread is the unique geodesic between its endpoints, and the two endpoint distances sum to its length for vertices, length minus one for edges. Equality for another item forces it to be the same position of that unique geodesic.
* These are exactly the missing strict 2-connected rank-\(\ge3\) cases of the source's reduction. The original source proves the rank-two theta cases, and the block reduction gives the daisy exceptions. A81's elementary gluing proof independently removes the reliance on recent mixed-metric input.

The statement checked is the finite simple connected leafless case (minimum degree at least 2), \(c=|E|-|V|+1\), not arbitrary disconnected graphs or the upper-bound-only questions. Published §4 Conjectures 5 and 6, Proposition 2, DOI [10.3390/math10142411](https://doi.org/10.3390/math10142411), correspond to preprint [arXiv:2203.07335v1](https://arxiv.org/abs/2203.07335), Conjectures 19/20, Proposition 21. Vertex equality occurs precisely for all-even daisies and \(\Theta(p,p,p),\Theta(p,p,p+2)\), \(p\ge2\); edge equality for daisies, \(\Theta(1,2,2)\), and \(\Theta(p,p,q)\) with \(p=2,3\) and \(p\le q\le p+2\). A cycle is not an equality case. The finite edge cases have additionally been independently verified by [ThetaExact51.lean](../sims/ThetaExact51.lean), exact blob \(\mathtt{6fb92eef4c31b0bbd11fcbe2d2e50884b716f55d}\): seven literal simple graphs, every shortest-walk table entry certified by unit Lipschitz bounds and decreasing predecessors, no resolving pair (including repeated landmarks), and a resolving triple containing any prescribed vertex. The no-small lemma proves this tests all sets of size at most two.

**Source/priority:** scoped searches 2026-12-12 of the exact 2022 title, conjecture numbers and equality families found no prior proof of the two precise classifications. The 2026 papers [arXiv:2607.27573](https://arxiv.org/abs/2607.27573) and [arXiv:2608.17944](https://arxiv.org/abs/2608.17944) concern *mixed* metric dimension, providing the global upper bound and equality classification used in A17, not the strict separate vertex/edge classification directly. The second paper's exact classification is in its indexed abstract; the full PDF was unavailable to this reviewer. The original published and preprint text were accessible; page screenshot request failed. The A81 elementary proof makes the recent mixed result unnecessary for the original conclusion. Scoped priority CLEAR for the two exact original classifications; no claim of external peer review or exhaustive priority. The two upper-bound-only conjectures and the source's own theta results are not newly counted. For the new sigma theorem, searches for "theta graph simultaneous resolving vertex edge" and related terms found papers on distinct invariants (graph-family simultaneous dimension, mixed dimension, separate dimensions), not this exact classification. Novelty is provisional pending nonauthor review.

## 6. Reproduction

Lean 4.36.0-rc2 with Std, run:
- lean sims/EarMetric17.lean (exact original blob 80ba8747058b2d1d0f3b96a148438415a84a1788; all 15 reported declarations replayed)
- lean sims/EarInjective51.lean (7 axiom reports)
- lean sims/ThetaExact51.lean (12 axiom reports)
- lean sims/ThetaSimultaneous51.lean (26 axiom reports)

All passed, with only subsets of the ordinary Lean axioms propext, Classical.choice, Quot.sound. No sorry or native_decide. The seven finite graph theorems certify actual shortest-walk semantics; the all-order code lemmas certify exact unbounded arithmetic. The graph-semantic decomposition, maximal-thread and block-cut arguments, and imported source theorems are analytic, not claimed fully formalized. A preliminary finite scan through arm lengths 20 motivated the classification, but is unnecessary for the proof. A116 independently published closely related ear and finite-theta certificates during the same interval; this additional independent replay does not change the original count. The new simultaneous theta classification and resulting full leafless sigma equality classification await two independent nonauthor reviews.
