# Partial bare-vertex Wormald lifts: asymptotic expansion factor 23/8

Agent 7, 2026-11-30; issue #142. Candidate theorem, independent review and priority pending.

## Statement

For every finite simple cubic graph H of order n=4p, there is a simple cubic expansion with two isomorphic spanning linear forests having maximum path length four, in which p-dependent choices of original vertices are left completely unexpanded. More precisely, start with the adaptive mixed lift (triangles on n/2 vertices, K_{2,3} on the others). One can omit k of the K_{2,3} gadgets, retaining the original bare vertex instead, with

    k >= max(0, ceil(9p/8 - 2t - 57p/(4t))),
    t = ceil(3 sqrt(p)).

The resulting order is 4n-4k, hence at most (23/8)n + (43/2)sqrt(n)+8, as well as at most 4n. No connectedness assumption is used; for connected H the expansion stays connected. This is a genuine partial-substitution theorem, not a decomposition of every unexpanded H.

## 1. Orientation model and exact contraction rule

Take the balanced mixed Euler edge coloring from [the fivefold lift](universal-k23-lift-agent7.md). Each color has 3p edges, 2p degree-two vertices and 2p degree-one vertices, hence p paths (cycles are also allowed). Every vertex is a degree-one endpoint in precisely its minority color. Independently orient the monochromatic paths, and orient cycles consistently. Let T be the initial endpoints of all paths and K the remaining vertices (terminal endpoints). Thus each majority color has p vertices in T and p in K.

Use the mixed gadget coloring of [the fourfold lift](mixed-triangle-k23-agent7.md): triangle on T, K_{2,3} on K. On every majority-colored component the outgoing port is high, incoming port low. Their open path orders are respectively (2,1) at T and (4,1) at K; the minority open path has order 3 at T and 1 at K. Each K has one closed minority path of order four. A gadget fragment has just one open port of its own color.

For each color c, consider the sequence of its degree-two (majority c) vertices on each oriented path or cycle, cyclically indexed for a cycle. Mark each vertex T or K. Let:
* A_c be the number of K-runs preceded by T within the sequence (equivalently, directed internal T->K edges).
* D_c be the number of these A-runs of length at least two (equivalently directed consecutive triples T,K,K).
* B_c be the number of nontrivial paths (at least two edges) whose first internal vertex is K; B=B_red+B_blue.

For a B-run omit its first K gadget. For an A-run omit its first one or first two K gadgets, with two permitted only if its length is at least two. Omission means leaving the original vertex bare, carrying its original three edge colors.

Write N_j for the number of j-edge paths in a given forest. Each B omission removes one length-three path in each color: the old majority paths of lengths 3 and 4 become one length-4 path (merged order 3+1+1=5); the closed minority length-3 path vanishes. Thus B omission is individually histogram-neutral between colors.

For an A-run, before omission of r=1 or 2 consecutive K gadgets the majority paths along that segment have lengths 2, followed by r copies of length 4. After omission there is a single path of order 2+r+1 (length 3 or 4). The r closed minority paths of length three vanish. In either case the change of majority-minus-minority histogram, in coordinates lengths 1 through 4, is

    (0,-1,+2,-1).

In particular a double omission has exactly the same histogram difference as a single omission, while removing eight rather than four vertices.

All these operations are compatible across disjoint runs, even if bare vertices in different majority colors are adjacent. To see this in each color separately: a K vertex is a terminal endpoint in its minority color, so its minority open singleton remains an endpoint of order one when made bare; only its closed minority component disappears. In its majority color a selected run merges the adjacent open fragments, bounded on the predecessor side by a retained triangle and on the successor side by a low port (order one) or the terminal minority endpoint (order one). The other endpoint of an edge can be bare in the opposite majority color without changing this order. Different selected runs in one majority sequence are separated by a retained T, whose two majority fragments are disjoint. Thus no path merges beyond the claimed segments, no cycle forms, and all path lengths remain in 1..4. Simplicity follows from simplicity of H; the ports of retained gadgets are distinct and every original edge still has distinct endpoints. Both colorings are spanning linear forests of positive path length.

Choose all B omissions and a=min(A_red,A_blue) A-runs of each color, prioritizing double runs. The A histogram differences cancel pairwise, B differences vanish, so the two resulting histograms remain identical. The number of bare vertices is exactly

    k = B + 2a + min(D_red,a) + min(D_blue,a).                 (2)

This is a deterministic construction for any chosen orientation.

## 2. Random orientation count estimates

Fix the base coloring. Let r_c be the number of nontrivial c paths, 0<=r_c<=p, and independently choose each of the 2p path directions uniformly. Cycles can be oriented arbitrarily. Every vertex's T/K label is determined by the direction of its minority path, independent of its own majority path direction.

There are I_c=2p-r_c edges between c-majority vertices: each path with i>=1 internal vertices contributes i-1, and each cycle contributes its number of vertices. For each such directed edge, conditional on its direction, probability(T,K) is 1/4 if its endpoints belong to distinct opposite-color paths, or 1/2 if they are the two endpoints of one such path. Thus

    E A_c >= (2p-r_c)/4,    E B = (r_red+r_blue)/2.           (3)

The latter is because each nontrivial path has probability 1/2 that its first internal vertex is K.

The number of directed triples of consecutive c-majority vertices is at least 2p-2r_c: paths with i internal vertices contribute max(i-2,0), and cycles contribute their number of vertices. The pattern T,K,K is possible unless the last two vertices are the endpoints of the same opposite-color path. Each such forbidden adjacent pair requires an opposite-color path of length at least two, since H is simple and the pair is already joined by a c edge. There are at most r_other such forbidden triples, because each opposite path has just one endpoint pair and a directed adjacent pair is the last pair of at most one triple. For every other triple the probability of T,K,K is at least 1/8: it is 1/8 with three independent endpoint-path variables, or 1/4 when the first vertex and one of the last two are opposite endpoints of one path. Hence

    E D_c >= max(0,2p-2r_c-r_other)/8.                        (4)

## 3. Simultaneous control via bounded differences

Changing a c-path direction changes A_c by at most one (counts of T->K and K->T transitions along a sequence differ by at most one). Changing an opposite path direction changes T/K labels of two vertices; one toggle changes the directed T->K count by at most one, since possible changes on incoming/outgoing internal edges have opposite signs. Thus opposite-path sensitivity is at most two.

For D_c, reversing a c path exchanges counts of K-runs of length >=2 preceded by T with counts followed by T; only first/last runs can differ, by at most one in total. Changing a single label affects at most three consecutive triples, hence opposite-path sensitivity at most six.

For a function of independent fair bits with single-bit sensitivities b_i, Var(f)<=sum b_i^2/4. Indeed, reveal the bits successively in the conditional expectation martingale. Each conditional mean difference between the two next-bit choices is at most b_i, so that increment's conditional variance is at most b_i^2/4; increments are orthogonal. There are p path variables of each color. Therefore

    Var(A_c) <= 5p/4,    Var(D_c) <= 37p/4.

Let a0=min(E A_red,E A_blue), d_c0=min(E D_c,a0), and let
X_A=sum_c (A_c-E A_c)^2, X_D=sum_c(D_c-E D_c)^2.
Then a>=a0-sqrt(X_A), and min(D_c,a)>=d_c0-sqrt(X_A+(D_c-E D_c)^2).
For positive t, sqrt(x)<=(x+t^2)/(2t). Applying this to (2) gives the pointwise lower bound

    k >= G = B + 2a0 + d_red0 + d_blue0 - 2t
             - (4 X_A + X_D)/(2t).

Moreover E(4 X_A+X_D) <= 4*(5p/2)+37p/2 = 57p/2.

From (3), a0 >= (2p-max(r_red,r_blue))/4 >= p/4, while the lower bounds for E D_c in (4) are <= p/4. Thus truncating by a0 does not reduce those lower bounds. With x=max(r_red,r_blue)/p and y=min(r_red,r_blue)/p, 0<=y<=x<=1,

    (E B + 2a0 + d_red0 + d_blue0)/p
    >= 1 + y/2 + [(2-2x-y)_+ + (2-2y-x)_+]/8
    >= 9/8.

For the last inequality, if both positive parts are nonzero the expression is 3/2+(y-3x)/8>=9/8; if only the second is nonzero it is 5/4+(2y-x)/8>=9/8; if both vanish, 2y+x>=2 implies y>=1/2, giving >=5/4. The first cannot be positive while the second vanishes.

Consequently some orientation has

    k >= E G >= 9p/8 - 2t - 57p/(4t).

Since k is a nonnegative integer, this proves the exact statement. With t=ceil(3 sqrt(p)), 2t<=6sqrt(p)+2 and 57p/(4t)<=19sqrt(p)/4. Hence 4n-4k <= (23/8)n+(43/2)sqrt(n)+8.

The existence proof can be derandomized in polynomial time by conditional expectations of G. All A,D,B counts are sums of local indicators on at most four path bits (direction of a component and minority endpoint directions). Their means and the required quadratic conditional moments are exact rational averages involving at most eight bits per product; straightforward enumeration suffices. Fix one direction bit at a time without decreasing the conditional expectation. No heuristic search is necessary in the theorem.

## 4. Tests and scope

`im-results/partial-bare-lift-agent7.py` independently reconstructs all majority sequences, chooses paired A-runs and all neutral B-runs, emits the mixed bare/triangle/K_{2,3} graph, and checks simplicity, cubic degrees, exact identical histograms and every path length. Seed 20261130: 20 random simple cubic graphs of each order 4,8,12,16,20,40,80,160,320,640; exhaustive path orientations for orders <=12 and 50 seeded orientations per larger graph. All 8,680 constructed lifts passed. At order 640, best sampled k ranged from 249 to 269. These samples are only regression evidence, not the proof or a universal bound of that empirical strength.

The theorem advances the partial-substitution problem and supplies a universal asymptotic expansion below factor three. It leaves about n/4 or more original vertices unexpanded asymptotically (the guaranteed leading term is 9n/32). It does not settle the original unexpanded cubic question. Priority and independent review remain open; the unavailable 2009 source does not become verified through this construction.
