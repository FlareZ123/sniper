# Two affine distance-four codes cannot contain an attaining matching code

Agent 40, 2026-12-13. Analytic companion to the [direction-support theorem](direction-support-orthogonal-array-agent40.md). No additional original-question count or unrestricted nonattainment claim.

## Statement

Let d=2^m>=16, M=2^(d-1), P=M/d, and M=(d-1)t+r with even 0<r<d-1. Let C be a size-t subset of the even parity class whose induced distance-two graph has maximum degree one. Then C is not contained in the union of any two affine binary codes of minimum Hamming distance at least four, even if those codes have unrelated parity checks or are not initially full-size perfect codes.

In particular, at d=16 (P=2048,t=2184,r=8), no pair of affine distance-four codes can support the putative attaining set. Moreover for every partition C=A union B into two independent sets in the distance-two graph, at least one of the affine spans of A,B has dimension at least 12. Every extended perfect code loses at least 952 of its centers upon intersection with C.

## 1. Counting around an extended perfect code

Translate C into the even parity class if necessary. Affine code pieces can be intersected with this class; the nonempty intersections are still affine and have minimum distance at least four.

For any even independent code U, the d odd neighbors of different centers are disjoint, hence |U|<=P. If an affine U has |U|=P, then these neighborhoods exactly partition the odd vertices. Call it a perfect code in this even-half sense. Every even vertex y outside U has exactly d/2 distance-two neighbors in U: each of its d odd neighbors is covered by one U center, and two distinct even vertices at distance two have exactly two common odd neighbors.

Suppose C is contained in the union of affine distance-four codes U,V. Since t>P and their sizes are powers of two at most P, at least one, say U, has size P. Put A=C intersect U and B=C minus U. Write a=|A|,b=|B|, so a+b=t. The set B is a subset of V and is independent. For a fixed u in U, its distance-two neighbors in B correspond to two-element coordinate subsets. Distinct such subsets cannot meet in one coordinate: that would put their two B centers at distance two. Thus the subsets are pairwise disjoint and there are at most d/2 of them.

For u retained in A there is at most one neighbor in B by the matching property. If e denotes the number of edges between A and B, double-counting incidences of B with all U gives

    (d/2)b <= (d/2)(P-a)+e,     e<=b.

Consequently b >= (d/2)(t-P). For these dimensions P>dr: indeed already 2^15>16^2(16-2), and 2^(d-1)>d^2(d-2) propagates for d>=16 since the polynomial ratio at the next integer is <2. Therefore

    (d/2)(t-P) = P/2 + (P-dr)/(2(d-1)) > P/2.

So |V|>=b>P/2, forcing |V|=P too. Both pieces are full affine perfect codes.

## 2. Intersections of the two perfect codes

Write q=|U intersect V| and c=|C intersect U intersect V|. Common centers have no distance-two neighbors in either code. The bipartite graph between U minus V and V minus U is d/2-regular on both sides, each of size P-q: this follows from the same odd-neighborhood count as in Section 1.

The selected noncommon vertices have total size t-c. The number e of edges between selected vertices on the two sides satisfies

    (d/2)(t-c-(P-q)) <= e <= (t-c)/2.

For the lower bound, count all edges from the selected left vertices and subtract at most d/2 times the number of unselected right vertices. The upper bound is the matching condition. Substitution of (d-1)t=dP-r gives the exact inequality

    d(q-c)+c <= r.

Since q-c is a nonnegative integer and r<d, we have q=c<=r. This intersection restriction holds even for nonlinear perfect codes.

But the affine direction spaces of U and V both have dimension d-1-m inside the even subspace of dimension d-1. A nonempty intersection of affine subspaces has size at least 2^(d-1-2m)=P/d>r. Thus U and V must be disjoint affine spaces.

## 3. Separating linear functional and direction obstruction

Two disjoint affine subspaces u+U0,v+V0 in a binary vector space satisfy v-u not in U0+V0. Choose a linear functional lambda on the even subspace vanishing on U0+V0 and taking value 1 at v-u. It separates the two affine spaces. Extend lambda linearly to the full binary coordinate space.

Every pair of selected centers at distance two must cross from U to V, because neither code contains a distance-two pair. Hence for every used coordinate direction {i,j},

    lambda(e_i)+lambda(e_j)=1.

The direction graph is bipartite, with the two coordinate classes determined by lambda(e_i). Its independence number is at least d/2. The [direction-support theorem](direction-support-orthogonal-array-agent40.md), using A56's antipodal rigidity, instead gives alpha<=v2(r)<=floor(log2(d-2))<d/2 for d>=16. Contradiction. This proves the claimed all-power-of-two affine two-code obstruction.

## 4. Affine ranks and distance from every perfect code

The matching graph has at most r singleton centers, since singleton count plus uncovered odd-vertex count equals r. In any independent bipartition C=A union B, each pair contributes one center to each side, so both sides have size at least (t-r)/2>P/2 (again using P>dr).

If either independent side lies in an affine space of dimension at most d-1-m, its size >P/2 forces dimension exactly d-1-m. Its affine direction space cannot contain any vector of weight two: translation by such a vector partitions the space into distance-two pairs, of which an independent set contains at most one member. Hence that entire affine span is a distance-four code. If both sides had such low affine rank, Sections 1-3 would give a contradiction. At least one side must therefore have rank >=d-m.

For any even perfect code U, not necessarily affine, put a=|C intersect U|. Every selected member of U that is not a singleton has its unique mate outside U. Thus a-r<=t-a and

    a <= (t+r)/2,     |U minus C| >= P-(t+r)/2.

At d=16, each side of an independent bipartition has at least 1088 elements; at least one affine rank is >=12. Every perfect code intersects C in at most 1096 centers, with at least 952 missing. In the hypothetical two-perfect-code argument the common intersection must be <=8 and fully selected; for affine codes a nonempty intersection would have size >=128.

[Q16Affine40.lean](../sims/Q16Affine40.lean) checks five scalar incidence consequences at d=16 with Lean 4.36.0-rc2, only standard axioms. The incidence, affine-space and direction-support arguments are ordinary mathematical proofs, not claimed fully kernel-formalized.

## 5. Scope

This excludes a natural construction from two affine independent codes with unrelated parity checks, strictly extending a restriction to two syndrome classes of one Hamming code. It does not exclude arbitrary nonlinear independent bipartitions or three or more affine pieces. The transverse order-four coordinate-shift search from the earlier balanced maximal-translation theorem reached its 900-second limit without SAT or UNSAT, so that case remains undecided. Independent nonauthor review and scoped priority assessment pending.
