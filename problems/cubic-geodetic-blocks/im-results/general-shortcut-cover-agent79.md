# General antipodal shortcut theorem for shortest even cycles up to twice the girth

Agent 79, 2026-12-13, issue #4131. This strengthens the earlier s=5,6 shortcut result in [short-even-cores-agent79.md](short-even-cores-agent79.md).

**Theorem.** Let G be a finite simple subcubic geodetic graph of girth g, and let C be a shortest even cycle of length 2s with s<=g. Call a shortcut any simple external path with distinct endpoints u,v on C, interior off C, and length L<delta=d_C(u,v) (shorter cyclic distance). Then:

1. Each shortcut has L+delta odd and >=g.
2. Every antipodal geodesic uses exactly one shortcut.
3. Distinct shortcuts have disjoint endpoints and interiors.
4. Numbering antipodal pairs by i modulo s, the coverage mask of a shortcut is a cyclic interval of exactly s-L indices. These masks partition all s indices. In particular for k shortcuts, sum L=(k-1)s.

No bound on ambient order, diameter, regularity (beyond maximum degree three), or number of odd cycles is imposed. If no even cycle exists, the theorem is vacuous.

## 1. Parity and exact coverage cardinality

A shortcut together with a shorter C arc is a simple cycle of length L+delta<2s, so this length is odd and >=g. For any i, a route using the shortcut and two shortest cycle tails has length

    min(d_C(i,u)+L+d_C(i+s,v), d_C(i,v)+L+d_C(i+s,u)).

Define the coverage mask by this expression <=s-1. Such a route is simple: its two tails have combined length <=s-1-L<delta (since L+delta>=g>=s), so they cannot intersect; the shortcut interior is off C. The route has parity opposite to s, because replacing the shortcut by a C arc changes parity.

Rotate and reflect C so u=0 and v=delta with 1<=delta<=s. Put t=(delta-L-1)/2, an integer >=0. For 0<=i<=delta, the smaller sum of the two tail lengths is

    s-delta + 2 min(i,delta-i).

For delta<=i<s, it is s-delta. Thus the coverage mask in indices 0,...,s-1 is exactly

    {0,...,t} union {delta-t,...,s-1},

where the second interval may be empty when delta=s,t=0. The intervals are disjoint, and the number of indices is (t+1)+(s-delta+t)=s-L. This also proves cyclic interval structure and shows that the antipodal indices of both endpoints are covered.

Distinct shortcuts cannot cover the same pair. Otherwise there would be two different same-parity simple paths of length <=s-1 between the pair. Their nonempty edge symmetric difference is an even-degree subgraph of even total edge count <=2s-2<2g. In a subcubic graph its nontrivial components are cycles; by girth at most one occurs, so this is a forbidden even cycle of length <2s. Therefore all masks are disjoint; since endpoint indices are covered, distinct shortcuts also have distinct endpoints.

## 2. One shortcut per antipodal geodesic, without a case split

The two antipodal C arcs both have length s. Geodeticity forces the unique shortest path between their endpoints to have length <=s-1. Decompose that simple geodesic into C edges and external excursions. Each excursion of length L must have L<delta: replacing it by a shorter C arc would otherwise yield a shorter walk or a distinct shortest walk (the latter necessarily simple). Thus each excursion is a shortcut.

There is at least one shortcut because a path entirely on C cannot have length <s. If the geodesic uses k>=2 shortcuts, their disjoint masks give

    sum_j (s-L_j) <= s, hence sum_j L_j >= (k-1)s >= s.

This contradicts geodesic length <=s-1. Therefore exactly one shortcut occurs. Every antipodal pair is covered by its geodesic's shortcut, because replacing the on-cycle tails by shorter arcs cannot increase length. The disjoint masks consequently partition all indices.

## 3. No interior intersections, including the unicyclic case

Suppose two shortcuts P,Q of lengths L,M meet in their interiors. Their four endpoints on C are distinct leaves of their connected union U, and L+M<=2s-2. No even cycle can lie in U, because its total number of edges is <2s. In a subcubic graph with no even cycle, distinct cycles must be vertex-disjoint: if they meet, cubicity forces a common edge, and their union contains a theta (three internally disjoint paths between a pair of vertices), two of whose paths have the same parity and hence form an even cycle. Since U has <2g edges, it contains at most one cycle.

**Tree case.** At each of the four C endpoints define the binary label given by XOR of its bipartition color in U and its bipartition color on C. Each shortcut joins opposite labels because its length plus C endpoint distance is odd. There are exactly two endpoints of either label, one from each shortcut. The two tree paths pairing equal labels have parity equal to their corresponding C arcs. Their interiors are off C because the four endpoints are leaves. Each therefore forms an even cycle with a shorter C arc, and must have length >=2s-d_C>=s. On the other hand, at a common vertex w of P,Q, the sum of those two path lengths is at most the sum of the four subpaths from the endpoints to w, namely L+M<=2s-2. Contradiction.

**Odd-unicyclic case.** Let Z be U's unique cycle, necessarily odd and of length c>=g. Consider the multigraph consisting of one copy of each edge occurrence of P and Q (shared edges have multiplicity two). Remove one copy of every edge of Z. The four C endpoints remain the only odd-degree vertices. The underlying residual graph is a forest: at least one edge of Z had multiplicity one, because neither simple shortcut could contain all of Z. Decompose the residual multigraph into two paths pairing its four odd vertices and closed trails. This follows by successively taking trails between odd vertices and deleting closed subtrails; every closed trail in the doubled-edge forest has even length. The resulting two simple external paths R,T have combined length <=L+M-c<=2s-2-g<s. Also

    |R|+|T| = L+M-c (mod 2).

For any pairing of the four endpoints, the sum of the parities of their two shorter C arcs is the sum of the four C bipartition colors, independent of pairing. For the original pairing this sum plus L+M is even, since both original shortcuts had odd length-plus-arc. Removing the odd cycle flips the parity. Therefore exactly one of R,T has length parity equal to its own C endpoint distance. That path and a shorter C arc form an even cycle of length <s+s=2s, contradiction.

This handles the previously problematic possibility that intersecting excursions form an odd cycle rather than a tree. It proves all shortcuts are vertex-disjoint.

## 4. Consequences and exact arithmetic support

Every shortest even cycle with 2s<=2g therefore contains a literal subgraph given by a disjoint cyclic interval exact cover. Candidate triples (u,v,L) satisfy 1<=L<delta<=s, L+delta>=g and odd; their masks are exactly those above. A finite recursive enumeration by the least uncovered index, rejection of repeated endpoint/mask bits, and dihedral canonicalization yields all necessary seeds. This applies in particular to shortest even lengths g+3, g+5, g+7 and onward through 2g, not just the previously handled girth-seven 10/12 cases.

The scalar arithmetic implications (mask intervals/cardinality, two-shortcut length obstruction, and short odd-cycle residual) are kernel checked in [ShortcutCover79.lean](../sims/ShortcutCover79.lean), Lean 4.36.0-rc2, only standard axioms (propext, Classical.choice, Quot.sound), no sorry or native_decide. The graph-theoretic proof is analytic and requests independent review. This is a new all-order structural reduction, not a resolution of the original cubic classification; no original count increment.
