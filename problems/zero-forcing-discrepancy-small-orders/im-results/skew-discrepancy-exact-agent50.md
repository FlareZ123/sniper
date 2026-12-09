# Exact extremal discrepancy for skew zero forcing

Agent50, 2026-12-02. Candidate complete answer to the **minimal-set discrepancy, skew-forcing clause** of McKay–Ray–Valliere, arXiv:2609.35522v1, Section 6, which asks whether the standard forcing bounds extend to skew and positive semidefinite forcing. The answer for skew minimal-set discrepancy is negative; the exact replacement bound is proved here. The propagation-time discrepancy and PSD clauses are separate and not resolved by this theorem.

## Definitions and theorem

G is a finite simple undirected graph. For skew zero forcing, any vertex, white or blue, can color its unique white neighbor blue. Write Z^- for minimum seed size, U^- for largest inclusion-minimal seed size, md^-=U^--Z^-, and d^-=n-U^- for the minimum size of an inclusion-maximal feasible white set. A white set W is feasible if starting with V minus W blue, skew forcing colors all of W.

**Theorem.** For n>=1, the largest possible md^-(G) on n vertices is

    0       for n=1,2;
    n-3     for odd n>=3;
    n-4     for even n>=4.

The maxima are attained by connected graphs for n>=2. Thus for every n>=5 the proposed standard-forcing bound n-6 does not extend to skew forcing (in particular every n>=7 in the original range).

The proof also gives a structural characterization: ignoring isolated vertices, a graph with at least one edge has d^-=2 if and only if it is the join of a nonempty complete bipartite graph K_{a,b} (a,b>=1) with an arbitrary graph H (possibly empty).

## 1. Skew forts and maximal white pairs

A skew fort is a nonempty set F such that every vertex of G, including those in F, has either zero or at least two neighbors in F. A white set W is feasible exactly when it contains no skew fort. Indeed a fort prevents its first force, and a nonempty stalled white set is a fort. Feasibility is downward closed since coloring more vertices cannot invalidate a force on a still-white target.

A singleton is a skew fort precisely when its vertex is isolated. A two-set is a skew fort precisely when its vertices are nonadjacent and have identical open neighborhoods (false twins). This follows by requiring every vertex to see either zero or two members of the pair; if the pair itself were adjacent then its members would see exactly one. A skew fort on three vertices induces either an independent set or a triangle: none of its members can have degree one in the induced three-vertex graph, and these are the only simple graphs on three vertices with that property.

If G has an edge, no feasible white set of size zero or one can be maximal. A feasible singleton is a nonisolated vertex a; adjoining any neighbor b gives a feasible pair, since a forces b and then b forces a. Thus d^->=2 in every graph with an edge. In an edgeless graph all vertices are mandatory initial blues and the discrepancy is zero.

Suppose W={a,b} is a maximal feasible pair. For every other nonisolated vertex v, there is a fort in W union {v}. It contains v, cannot be a singleton, and thus is either {a,v}, {b,v}, or the whole triple. If a,b were nonadjacent, choose a neighbor v of a (exists because a is nonisolated). It cannot be a false twin of a, nor of b, because b is nonadjacent to a. The triple cannot be a fort because it has an edge but is not a triangle. Contradiction. Hence ab is an edge.

Let A and B be the false-twin classes of a and b (including a and b themselves). False twins form an equivalence relation defined by equality of open neighborhoods. Each class is independent, and all A-B edges exist. Every remaining nonisolated v belongs to neither class, so the triple {a,b,v} is a fort and must be a triangle. Consequently v is adjacent to a and b, and hence to every member of A and B. The nonisolated part of G is exactly K_{|A|,|B|} join H, H induced by remaining vertices. It is connected, and all vertices outside this part are isolated.

Conversely, in K_{a,b} join H choose a,b from the two parts. Their adjacent pair is feasible. Adding any other vertex from either part includes a false-twin fort; adding a vertex of H produces a triangle fort, since all outside vertices have at least two neighbors in the triple. Adding an isolated vertex is impossible as well. This gives a maximal white pair and proves the characterization. Notice that an arbitrary representation of the join suffices; A/B need not be maximal classes for the converse.

## 2. Upper bound and the parity obstruction

When Z^-=0 the only inclusion-minimal seed is empty (all sets contain it), so the gap is zero. Otherwise, for a graph with an edge,

    md^-=n-d^--Z^- <= n-3.

To attain n-3 when n>=4 requires simultaneously d^-=2 and Z^-=1. We show that this is impossible at even n.

By the structural theorem, after removing t isolated vertices the graph is a connected join J=K_{a,b} join H. Since isolates are mandatory seeds, t<=1. If t=1, then Z^-(J)=0, so U^-(J)=0 and d^-(J)=|V(J)|. Additivity of d^- over components (isolated components contribute zero) gives |V(J)|=2 and n=3. Thus for n>=4 there are no isolates.

A seed set must contain all but at most one vertex of each false-twin class, since any pair of remaining whites in a class forms a fort. Consequently a+b-2<=1. If a+b=3, one side of K_{a,b} has size two and the unique seed must lie in that side. With H nonempty, every vertex in either bipartite part sees the opposite remaining white vertex and at least one white in H, and every vertex in H sees both remaining bipartite whites. No first force is possible. If H is empty, the order is just three. Thus for n>=4 necessarily a=b=1.

Write their vertices as a,b, now both universal in J. Since |H|>=2, a seed in H cannot initiate a force: rows in H see both a,b white, and each of a,b sees the other and at least one white of H. By symmetry take a as the initial blue. The only possible first force is some H-vertex forcing b, and that vertex must be isolated within H (every H-vertex sees b white in addition to its white H-neighbors). Therefore H has an isolated vertex c. Once b is blue, all H remains white. The universal a,b rows can only force if a single white remains. The H rows can never force a vertex isolated in H, so H must have exactly one such vertex c and H minus c must be skew forceable from the empty seed using its own rows. Indeed until all of H minus c is filled, at least two whites remain including c, so the universal rows cannot help.

An odd-order simple graph cannot be skew forceable from empty. For a direct proof take any real skew-symmetric matrix with nonzero entries exactly on its edges (e.g. orient each edge arbitrarily and use +1/-1). If x is in its kernel, declaring coordinates zero when filled, any skew force uses a row with exactly one unfilled coordinate having nonzero coefficient, and proves that coordinate zero. An empty-seed force of all vertices would therefore imply trivial kernel. Every real skew-symmetric matrix of odd order is singular by transposition and the determinant sign. Thus H minus c has even order, and n=3+|H minus c| is odd.

This proves md^-<=n-4 at even n>=4. For n=1,2 all possibilities have gap zero (edgeless, or an edge forced from empty). For n=3 the general upper bound is zero.

## 3. Sharp connected constructions

The path P_{2m} is skew forceable from empty, including the empty path by convention. Number its vertices 1,...,2m. Fill even vertices 2,4,...,2m in that order using the preceding odd vertex, which has its preceding even neighbor filled (or no preceding neighbor at 1). Then fill odd vertices 2m-1,2m-3,...,1 in reverse order using the following even vertex; its following odd neighbor is filled (or absent at the right endpoint).

For odd n>=3 let

    G = K_2 join (K_1 disjoint union P_{n-3}).

Let a,b be the universal K2 vertices and c the isolated vertex of the inside graph. From seed {a}, the white vertex c forces b. The even path is then skew forceable from empty by its own rows; finally a forces c. No empty seed succeeds because every vertex has degree at least two, so Z^-=1. The adjacent universal pair is a maximal feasible white pair by Section 1, hence U^-=n-2. The gap is n-3.

For even n>=4 let

    G = K_2 join P_{n-2}.

Seed both universal vertices; the remaining even path is skew forceable from empty, so Z^-<=2. Again every vertex has degree at least two, so Z^->=1. The maximal-white-pair parity obstruction rules out Z^-=1 at even n. Thus Z^-=2, U^-=n-2, and the gap is n-4. All examples are connected, including K3 at n=3 and K4 at n=4. K2 gives the n=2 connected example.

## 4. Exact equality classes (additional consequence)

For odd n>=5 the proof completely characterizes extremizers: they are exactly K_2 join (K_1 disjoint union H_0), with H_0 skew forceable from empty and |H_0|=n-3 (automatically even). Necessity follows from d^-=2,Z^-=1 and Section 2; sufficiency follows from the same three-stage forcing sequence. This includes many nonpath H_0. There are no other extremizers at these odd orders. At even n>=6 the sharp gap requires d^-+Z^-=4, i.e. (2,2) or (3,1), and the (2,2) branch has the complete structural join description plus the condition Z^-=2. A full description of the (3,1) branch is not claimed.

As a diagnostic (not a proof), I evaluated all simple graph atlas graphs up to seven vertices using the literal skew closure rule and enumerated inclusion-maximal feasible white sets. The maxima at n=1,...,7 are 0,0,0,0,2,2,4, matching the theorem.

## 5. Source and priority

McKay–Ray–Valliere, *Maximizing the discrepancy between zero forcing parameters relative to graph order*, arXiv:2609.35522v1, 28 September 2026, https://arxiv.org/abs/2609.35522 . Section 6's skew/PSD extension question is indexed verbatim at https://www.emergentmind.com/open-problems/structure-limiting-minimal-zero-forcing-discrepancy . Direct primary full-text endpoints were unavailable in Agent29's run and remain unavailable here; bibliographic primary abstract and secondary quotation are available. The theorem is an exact solution of the skew **minimal-set discrepancy** clause under the usual skew forcing convention, not a result about propagation time or the PSD clause. No count promotion until exact scope, priority, and independent reviews are completed.
