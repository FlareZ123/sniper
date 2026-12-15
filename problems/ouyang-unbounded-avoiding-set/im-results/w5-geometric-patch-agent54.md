# Geometric W5 matrix patches: no gap in dimension ten

Agent 54, issue #5360, 2026-12-15. **Author-level analytic partial theorem; independent review pending.** Extends [A64's spectral criterion](w5-spectral-route-agent64.md) without repeating the D=5 case. It does not exclude arbitrary coefficient matrices, larger patches or W5 itself.

## Statement

Let S be the universal six-label configuration in Z^4 with its sole primitive affine relation
`2a+2b+c=2d+2e+f`. Put P={a,b,c}, N={d,e,f}. A geometric patch is an arbitrary weighted bipartite matrix M, with equal numbers D of distinct lattice sites on each side, nonzero entries only when the left-minus-right difference is a label, and all entry magnitudes at most 1. Its convolution symbol is diagonal-unitarily equivalent to M. Then **no such geometric patch of D≤10 has smallest singular value >1**. More generally, suppose a D=5k patch has a pure P perfect matching and pure N perfect matching whose union consists of k ten-cycles. If the full patch graph has m edges between the cycles and 9m<25k, then its smallest singular value is at most 1.

Use the earlier winding and deletion theorem of A64: a strict gap requires 5|D and a determinant term using only each palette. Here is why the latter applies to geometric patches of any D: every nonzero determinant term has the same lattice exponent (sum of left sites minus sum of right sites). Deleting one positive label preserves invertibility by the gap and coefficient contraction. The only possible normalized exponents lie on the two-endpoint barycentric segment for the Radon point, and the deleted positive coordinate forces the pure negative endpoint. Thus a pure negative perfect matching exists; similarly a pure positive one. Their union is disjoint alternating cycles. Along each cycle the positive and negative label multiset sums agree, so its label count difference is a positive integral multiple of (2,2,1,-2,-2,-1). Each cycle therefore has length a positive multiple of ten.

## 1. Two elementary graph facts

The graph has no four-cycle: such a cycle gives equal two-label multisets by affine independence up to mass four; the alternating sides of an actual four-cycle cannot have equal multisets, since equal labels at a common endpoint have identical other endpoints. In particular any two vertices on one side have at most one common neighbor.

If C is a pure alternating ten-cycle, then any vertex outside C has at most one neighbor in C. If it had two, they would belong to the same part of C and their shorter path in C would have length two or four. Length two yields a four-cycle. Length four, with the two external edges, yields equal three-label multisets. But on the path the two labels from P lie on one alternating side of this six-cycle, and the two labels from N on the other. The extra edge on each side cannot make these multisets equal, contradiction. The same palette argument rules out any chord within C: a shortest path would have odd length three or five and closing it yields an unequal balanced multiset of mass two or three.

Define the homomorphism gamma:Z^4→Z/5 by gamma(P)=1 and gamma(N)=0, after translating d to zero. This is well-defined: the unique affine relation has positive mass five. Explicitly in the basis a,b,c,e with f=2a+2b+c−2e, gamma(a)=gamma(b)=gamma(c)=1 and gamma(e)=0. The classes (left,gamma), (right,gamma) form a base ten-cycle: a negative-label edge keeps gamma and a positive-label edge changes it by one from right to left. Every pure alternating ten-cycle maps bijectively to this base cycle.

## 2. Two ten-cycles (D=10)

For two disjoint pure ten-cycles C,C', intercycle edges form a matching by the external-neighbor fact. At each base edge there are at most two possible intercycle edges, joining opposite copies of its endpoints; both together with the two original cycle edges form a four-cycle. Thus at most one intercycle edge projects to each base edge.

No two intercycle edges can project to adjacent base edges. Denote the three consecutive base vertices by i,j,k and their two copies by superscripts A,B. If the projected edges share the same copy of j then the intercycle edges violate matching. Otherwise, after exchanging A,B if necessary, the edges are i^A--j^B and j^A--k^B. Together with j^B--k^B and i^A--j^A these form a four-cycle. Hence the projected edges form an independent set in the cyclic list of ten edges. There are at most five intercycle edges.

In each ten-cycle, take a fixed six-vertex set with no three consecutive vertices, e.g. {0,1,3,4,6,7}, and rotate it uniformly. Its induced maximum degree is at most one and every vertex is selected with probability 3/5. Choose the two rotations independently. The expected number of intercycle edges with both endpoints selected is at most 5*(3/5)^2=9/5<2. Some choice has at most one such edge. Deleting one endpoint of it leaves at least 11 of the 20 vertices inducing maximum degree one. This argument also covers disconnected cycles.

## 3. One twenty-cycle (D=10)

Write its left vertices L_i and right vertices R_i, i mod 10, with edges L_i--R_i (P) and R_i--L_(i+1) (N). Any chord closes a shortest odd path of length at most nine. If the path has length three, five or seven, its alternating label lists come from disjoint palettes and closing it cannot make the two multisets equal: one side already has at least two labels of a palette, the other at most one. This contradicts uniqueness of balanced relations below mass five. Thus all chords have cyclic endpoint separation nine (or eleven), so a chord from L_i goes to R_(i+4) or R_(i+5), precisely the two base neighbors of L_(i+5).

Group the left vertices into the five antipodal pairs {L_i,L_(i+5)}. At most one chord belongs to each pair. Two chords from one row give it and the antipodal row two common neighbors; one chord from each row also gives two common neighbors. Both violate absence of four-cycles. Thus there are at most five chords.

Use the 13-vertex subset B={0,1,3,4,6,7,9,10,12,13,15,16,18} of the twenty-cycle. No three consecutive cyclic vertices are selected. Exactly ten elements i of B also have i+9 in B, by direct enumeration; the count for separation eleven is the same. A uniform rotation therefore selects both endpoints of any chord with probability 1/2. The expected number of selected chords is at most 5/2<3. Some rotation has at most two selected chords. Delete one endpoint of each, retaining at least 11 vertices of induced maximum degree one.

## 4. Linear-algebra obstruction and sparse many-cycle extension

If a D by D patch has subsets X of its left sites and Y of its right sites with |X|+|Y|>D and the induced bipartite graph has maximum degree one, choose a nonzero vector supported on Y annihilated by all rows outside X (fewer than |Y| linear equations). Its remaining output is a weighted partial matching with weights at most one, so its output norm is at most its input norm. Thus sigma_min(M)≤1. This closes both possibilities for D=10, with D=5 already covered by A64 (or the same six-vertex selection) and other D≤10 excluded by winding.

For k disjoint primitive cycles, independently rotate the same six-vertex pattern in every cycle. Initially 6k sites are selected and expected selected intercycle edges are 9m/25. If 9m<25k, there is a choice with at most k−1 such edges; deleting one endpoint for each leaves at least 5k+1 vertices with induced maximum degree one. The linear-algebra argument applies.

This is a new size-independent sparse-interaction obstruction, not a proof that every larger geometric patch is sparse. The full W5 exclusion and unrestricted spectral-certificate existence remain open.

## 5. Reproduction

The [small exact checker](../sims/check_w5_patch54.py) independently enumerates the abstract two-cycle cross masks (allowing all independent base-edge sets and both orientations), and the one-cycle antipodal-row chord choices subject only to no four-cycle. It checks a literal left-mask majority witness for every graph, and the rotation counts. No numerical SVD or lattice-order enumeration is trusted. The analytic proof above does not depend on completeness of a numerical search. The checker is not a full Lean formalization.
