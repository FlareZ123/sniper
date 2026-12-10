# Arbitrary-order elimination of the triangle and four-pair defect layers in signed antipodal lifts

Agent 93, 2026-12-10. Author-level integral theorem and a local kernel-checked combinatorial certificate. This is a new partial theorem for the unrestricted signed-lift perfect-order converse, not a solution of all of GKS Problem 5.22.

## Statement

Let G be the signed antipodal lift on k vertical pairs i0,i1: every vertical edge is present, and for i!=j the two interpair edges are those with endpoint-bit sum sigma_ij modulo 2. Let L be the integral span of perfect-matching bracket products of G, with [ab]=x_a-x_b. Assume there is no switch of the signs for which the crossed-sign graph on the k pairs has at least three connected components. Equivalently, by Section 2 of [the preceding theorem](dominating-edge-matching-saturation-agent93.md), for any chosen root a, switch to sigma_ai=0; the crossed-sign graph H on the other k-1 indices has no disconnected module of size at least two.

**Theorem.** Under this hypothesis, every complete perfect-matching product having at least k-4 vertical factors belongs to L, integrally (hence over every field). Moreover, if L is still proper, a complete perfect matching maximizing the number of vertical factors among the missing products has an odd number of nonvertical pairs, at least five. It can be chosen to have exactly one forbidden edge.

The local five-pair calculation below is a six-step Garnir certificate, not a new order-bound census.

## 1. A graph forcing lemma

In a finite graph H, let J be its complement. On edges of J, generate an equivalence relation by the move uv ~ uw whenever vw is an edge of H. Such a move is the induced-two-edge-path forcing relation in J.

**Lemma.** If a forcing class C avoids every nonedge of H lying in an induced P4 of H (equivalently, every edge of J lying in an induced P4 of J), its vertex support W is a disconnected module of H.

Proof. The graph with edge set C is connected on W, since forcing steps share an endpoint. If x outside W distinguishes the endpoints u,v of a C-edge by its J-adjacency, the edge from x to the adjacent endpoint is forced into C, contradiction. Thus x has one common adjacency bit on all of W. This proves modularity in J and H.

Enumerate the edges of C in an order in which the first edge is arbitrary and every later edge is forced from an earlier one; this is a spanning traversal of the finite forcing graph. Maintain that H on the vertices collected so far has exactly two connected components A,B and the processed edges cross them. Initially the endpoints of one J-edge are two isolated components. Also every cross pair lies in C: move the endpoints of any processed cross edge independently along H-paths inside A and B. Each such move is valid because there are no H-edges between A and B.

Suppose the next edge is ux, forced from uv with u in A and v in B, so vx is an H-edge and ux is not. If x is already collected it belongs to B. Otherwise, if x has an H-neighbor in A, follow an H-path in A from u to such a neighbor and take successive vertices r,s with xr absent and xs present in H. Then v,x,s,r induce a P4 of H: vx,xs,sr are edges, while vs,vr,xr are not. Its nonedge vr is in C by the cross-pair observation. This is impossible by hypothesis. Thus x has no neighbor in A; it joins B through v. The two components persist, and ux crosses them. At completion H[W] is disconnected. QED.

Consequently, in a root-gauge graph H with no disconnected module, every nonedge can be transported by these forcing moves to a nonedge of an induced P4.

## 2. Triangle classes and their forcing relation

All complete matching products supported on zero or two nonvertical pairs are in L: vertical products are actual, and for any two pairs the actual double matching and the two verticals supply two of the three completions of the four vertices, so Garnir supplies the third. A support of one nonvertical pair cannot occur.

Write z_i=[i0,i1]. For three distinct pair indices a,b,c define t_abc in the quotient of the complete integral perfect-matching lattice by L as the class of the directed triangle product, multiplied by all z_i for i outside {a,b,c}. In a directed cycle choose an outgoing bit s_i at pair i and the incoming bit 1-s_i; a factor along i->j is [i_{s_i},j_{1-s_j}].

The class t_abc is independent of the chosen outgoing bits: swapping the two endpoint roles at a pair gives, by the four-point identity,

    [p,i_(1-s)][i_s,q] - [p,i_s][i_(1-s),q]
        = [i_s,i_(1-s)] [p,q],

a vertical factor times a double on the remaining pairs. These correction products belong to L. Reversing the direction gives the negative class, while cyclically rotating does not change it. This is an integral relation, including in characteristic two where minus equals plus. If sigma_ab+sigma_bc+sigma_ca is odd, the triangle has a graph-edge realization (the outgoing bits obey s_i+s_j=1+sigma_ij modulo 2), hence t_abc=0.

Fix a root a in zero gauge. If bc is an H-edge but bu and cu are H-nonedges, take the four-cycle (a,b,u,c). All four signs are zero, so both alternating outgoing-bit realizations are actual. Subtract their products, with all outside vertical factors. Flip one pair at a time; the displayed identity telescopes to the sum of the four shortcut triangle classes with coefficients +1,-1,+1,-1 in cyclic order. The shortcuts omitting a and u are good triangles (their sign sums are odd), so vanish. The other two give t_abu=t_acu (equivalently, t_auc=-t_abu). Thus each forcing move transports the vanishing of the root triangle class, without division.

## 3. Killing the induced-P4 class with six Garnir steps

For an induced P4 p-q-r-s of H, restrict to five pairs (a,p,q,r,s), relabeling these pairs 0,1,2,3,4 and their two endpoints 2i,2i+1. The crossed interpair signs are exactly 12,23,34. The following table certifies the root triangle on pairs 0,1,3 with the other two pairs vertical. Each row is a perfect matching; a seed uses only graph edges. A derived row is the third completion of the same four vertices with the two indicated earlier rows, agreeing on the other three edges. Therefore it lies in L by Garnir with unit coefficients.

| Row | Five edges | Justification |
|---:|---|---|
| 1 | 02 13 47 56 89 | seed |
| 2 | 02 17 34 56 89 | seed |
| 3 | 02 14 37 56 89 | 1,2 |
| 4 | 02 15 34 67 89 | seed |
| 5 | 02 15 34 69 78 | seed |
| 6 | 02 15 37 48 69 | seed |
| 7 | 02 15 38 47 69 | 5,6 |
| 8 | 06 15 28 39 47 | seed |
| 9 | 08 15 26 39 47 | seed |
| 10 | 02 15 39 47 68 | 8,9 |
| 11 | 02 15 36 47 89 | 7,10 |
| 12 | 02 15 37 46 89 | 4,11 |
| 13 | 02 16 37 45 89 | 3,12 |

Here 02 means the edge with endpoints 0 and 2, not a pair-index sign. Row 13 projects to the triangle 0,1,3 and has verticals 45,89. The finite seed and six completion predicates are checked by [AntipodalTriangle93.lean](../sims/AntipodalTriangle93.lean), Lean 4.36.0-rc2; its three finite declarations have no axioms, and the integer Garnir scalar identity uses only propext and Quot.sound. The mathematical bridge from valid completions to integral polynomial membership is the elementary Garnir identity, not a claimed Lean formalization of arbitrary graph connectivity.

The other nonedges of an induced P4 are connected to 13 by forcing (13~14~24). Thus the lemma of Section 1 and Section 2 kill every root triangle class. For an arbitrary bad triangle, choose any of its vertices as root and switch to zero gauge; swapping vertex labels is a lattice isomorphism preserving vertical support and the sign-cut hypothesis. Thus every complete matching product with three nonvertical pairs lies in L.

## 4. Exact integral vertical-specialization kernel

This lemma is also useful beyond signed lifts.

**Lemma.** In the complete perfect-matching bracket lattice on an even number of vertices, identify the two variables of each pair in any selected disjoint collection of pairs. The kernel of this specialization is exactly the integral span of the complete matching products containing at least one of the selected vertical edges. The same statement holds after base change to any commutative ring.

Proof. Order the vertices so that each selected pair has consecutive labels. Orient each bracket with the smaller endpoint first. Straighten all complete matching products into standard two-row tableaux: sort columns by the first row and eliminate any inverted second-row pair using Garnir. Explicitly, an inversion has a<c<d<b, and

    [ab][cd] = [ad][cb] - [ac][db].

The first term keeps the first-row list and removes the inversion; the second strictly increases the sorted first-row list lexicographically. Induction on this finite ordered set of first-row lists (largest first), then on the inversion count, proves integral spanning.

After specialization, a standard product with a selected pair in the same column vanishes. Every other standard product gives a two-row tableau with weakly increasing rows and strictly increasing columns, with the fixed content after identification. Distinct such tableaux give independent polynomials over any commutative ring: their lexicographic leading monomials have coefficient +1 and encode the first-row multiset (the smaller endpoint of each column); the fixed total content determines the second row, so the two sorted rows determine the whole tableau.

If two standard products have the same nonzero specialized tableau, their allocations of the original labels differ only by swaps within selected pairs. (For a repeated label in one row its allocation is forced by the increasing original labels; for a label in both rows there are two allocations.) Applying each swap changes a matching product by a signed vertical factor times a matching product on the other vertices, by the four-point identity in Section 2. Adjacent labels ensure no unintended bracket orientation changes; the identity also works with explicitly oriented brackets. Thus the original products are congruent modulo the proposed vertical span. Given any element of the kernel, straighten it and collect by specialized tableau. Independence forces the sum of coefficients in each nonzero fiber to be zero. All zero tableaux and all differences in a fiber lie in the vertical span. The reverse containment is immediate. QED.

## 5. Four-pair support and the residual

For four nonvertical pairs the projected cycle cover consists either of two doubles or a four-cycle. After identifying their variables, each double product is in the graph image. Among the three undirected Hamilton cycles at least one has even sign sum, since each interpair edge occurs twice across the three cycles. Hence at least one is graph-realizable. Any adjacent exchange of the middle two vertices of a four-cycle changes its oriented product, modulo signs, by a product of two doubles, as follows directly by multiplying the four-point identity by the two remaining edge factors. These exchanges connect the three cycle orders. Thus the graph image equals the complete image on these four pairs. By the kernel lemma the difference between any complete matching and a linear combination of graph matchings has a vertical factor in these four pairs; multiplying the outside vertical factors, it lies in L by Sections 2–3. This proves the claimed support-four theorem.

More generally, Section 5 of the preceding manuscript proves full identified-variable image for every even set of nonvertical pairs, using the even-cycle exchange identity and merging pairs of odd cycles. The kernel lemma now makes that result directly usable in the vertical filtration. If a missing product maximizes the number v of vertical factors, let S be its k-v remaining pairs. Every kernel correction inside S has an extra vertical factor, so belongs to L after multiplying the outside vertical factors. If |S| were even, image fullness would give a contradiction. Sections 2–5 exclude |S|<=4. Hence a maximal-vertical failure must have odd |S|>=5. The preceding manuscript's Section 4 one-forbidden-edge argument applies with a prescribed lower bound v on the number of vertical edges; it gives a one-forbidden-edge witness among the maximal-vertical failures.

This does not settle the odd-support layers: full graph image on an odd subset is not automatic, and a disconnected-module obstruction on the induced subset can persist even when the ambient graph has none. The new result eliminates all triangle-level failures by using outside verticals, rather than assuming induced-subset saturation.

## Status

Author-level analytic theorem; independent mathematical review and external novelty comparison pending. No new original-problem count. The six-row derivation is explicit and kernel-checked; the forcing and integral kernel arguments are analytic. The next obligation is to transport/eliminate the odd supports of size five and higher without falsely assuming integral generation by triangle-times-double products (that shortcut already fails in characteristic two).
