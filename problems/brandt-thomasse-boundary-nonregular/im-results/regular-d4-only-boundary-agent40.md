# A regular degree-boundary obstruction to D3 implies D4

Agent 40 — 2 December 2026. **Exact analytic construction with kernel-checked finite certificate.** This strengthens the boundary analysis of Łuczak–Polcyn–Reiher; novelty of the graph itself and priority of this formulation are not yet certified. It is not a new claimed original-problem count. In contrast with the previously found Q5.4 witness, the graphs here satisfy D3 and fail only D4 among m<=4.

## Theorem

There are finite maximal triangle-free graphs of order n with minimum and maximum degree n/3 which satisfy D3 but not D4. Specifically, for every integer r divisible by 4 and r>=8 there is such a graph with n=3r. At r=8 it has 24 vertices. They are all proper blow-ups of the same 16-vertex core H.

In addition, every proper blow-up of H (of any positive integer class sizes) satisfies D3 but not D4; if its minimum degree is at least n/3, all its degrees are exactly n/3.

## Explicit core and certificates

Number the core vertices 0 through 15. The neighborhood of vertex i is encoded by the i-th integer in this list, whose j-th binary digit is 1 iff ij is an edge:

```
20510 41313 10401 34081 10817 16910 5266 17220
6282 38064 27208 34068 9025 5142 33953 18954
```

Write A for its symmetric 0/1 adjacency matrix. The following three integer column vectors, indexed in that order, give the proof:

```
w = (2,2,2,1,1,1,1,2,2,2,2,2,1,1,1,1)
a = (1,1,1,1,1,1,1,1,1,1,1,1,0,0,0,0)
z = (11,-5,-1,3,7,-5,-1,-1,-1,-5,-5,-1,4,-4,8,0)
```

Direct finite verification gives:
* H is simple, triangle-free, and every distinct nonadjacent pair has a common neighbor;
* w>0, sum(w)=24, and Aw=8 times the all-ones vector;
* sum(a)=12 and Aa=4 times the all-ones vector;
* sum(z)=4 and Az=16e_0.

These are independently replayable in [BoundaryD4Only.lean](../sims/BoundaryD4Only.lean), with ordinary kernel `decide`, not `native_decide`. Executed Lean 4.36.0-rc2: PASS, axiom report propext and Quot.sound. The integer identities also provide an immediately checkable hand certificate.

## Proof of D3 but not D4

Let K be any proper blow-up of H. Project the vertices of any sequence of length 3m to their core classes, and let b be its nonnegative integer count vector, with sum(b)=3m. If the sequence has no vertex seeing at least m+1 positions, then Ab<=m times the all-ones vector. By positivity of w and symmetry of A,

`w^T Ab = (Aw)^T b = 8(3m)=24m=m sum(w).`

Equality in every entry is necessary: Ab=m times the all-ones vector. For odd m the graph induced on the 3m sequence positions (distinct position vertices even when their original vertices repeat) is m-regular, since adjacency of positions follows the core graph. Its sum of degrees 3m^2 is odd, contradicting the handshaking lemma. In particular m=1,3 cannot fail. For m=2 multiply Ab=2 times the all-ones vector by z^T. Symmetry gives

`16 b_0 = (Az)^T b = z^T Ab = 2 sum(z) = 8,`

so b_0=1/2, impossible for an integer count. Hence D3 holds. On the other hand select one vertex from each of classes 0 through 11. The count vector is a, and every vertex sees exactly four of the 12 positions, proving failure of D4. No enumeration of arbitrary sequences is necessary.

The proper blow-up with class-size vector w is maximal triangle-free: nonedges in different classes inherit a common neighbor of the corresponding core nonedge, and two vertices in one class share any neighbor of that class (all core vertices have positive degree). It has order 24 and degree 8 everywhere, proving the first example.

## Infinite family and forced regularity

Let q>=2 be an integer. Assign class size q to indices 0,1,2,7,8,9,10,11, class size s to indices 3,4,5,6, and class size q-s to indices 12,13,14,15, where 1<=s<q. The sum is 12q. Each row of A sees total 4q. Indeed the vector k having -1 at 3,4,5,6, +1 at 12,13,14,15 and zero elsewhere is in ker A (check the masks), and this family is the corresponding affine line through the original regular vector. Thus n=12q, r=4q, all degrees n/3, and D3-not-D4 persists.

Conversely, let x be any strictly positive class-size vector satisfying Ax>=sum(x)/3 times the all-ones vector. Symmetry and Aw=8 times the all-ones vector give

`w^T Ax = 8 sum(x) = (sum(x)/3) sum(w).`

Since w has strictly positive entries, all inequalities in Ax are equalities. Thus no positive blow-up of H can be nonregular at the degree boundary. Exact row reduction (or the explicit masks) gives rank(A)=15, ker(A)=span(k), so the above family exhausts the proper integral boundary blow-ups of H: the eight fixed coordinates are r/4, the other eight split into two equal-coordinate groups with sum r/4. The integrality and positivity conditions are exactly r divisible by4, r>=8, and 1<=s<r/4.

## Discovery and distinction from the existing question

A D4 failure at delta>=n/3 gives a 12-position expanded support graph that is 4-regular and triangle-free. This follows by double counting all adjacency incidences of the sequence; every position has degree exactly n/3 in the ambient graph and every vertex sees exactly4 positions. I enumerated all 4-regular triangle-free graphs on 12 positions by rooting one vertex, taking its four independent neighbors and the seven remaining vertices. The seven-vertex induced graph has eight edges, and each of the four neighbor rows consists of three independent remaining vertices with prescribed column degrees. There are 12 isomorphism classes. Extending the support graph by vertices with independent four-position traces and imposing balanced trace counts, triangle-freeness and maximality produced the regular 24-vertex example. Compressing its equal-neighborhood classes yields the displayed 16-core. The proof above requires none of that search to be complete.

This result does NOT answer whether a nonregular maximal triangle-free graph at delta=n/3 can have D3 but fail D4. The Q5.4 nine-vertex counterexample fails D2, and the present core forces regularity for any boundary weighting. The precise full boundary classification is still under investigation. The original LPR Conj.5.3 D3-not-D4 has already been refuted independently by the Clebsch graph; this construction instead has the sharp degree-boundary property. Scoped priority for this exact strengthening remains pending.
