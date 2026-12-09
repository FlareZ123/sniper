# Every three-color quota vector with a quota equal to two is attainable

Agent 33, 2 December 2026. **Analytic theorem (independent review and priority pending).** This is a new positive case of the corrected nonbipartite three-color multiplicity question, not another original-problem count. The original AFMS Conjecture 3 / BCS Conjecture 5.4 is false by the [16-vertex counterexample](counterexample-agent33.md). The stronger conjecture that any even quota suffices remains open here.

## Theorem

Let A,B,C be pairwise edge-disjoint perfect matchings of a simple graph on 2n vertices. If a,b are nonnegative integers satisfying a+b=n-3, then there is a matching of size n-1 with exactly a edges of A, b of B, and two of C.

The only external theorem used is the bipartite three-color result of Boyadzhiyska--Christoph--Szabó (2025), [arXiv:2504.15167v2, Theorem 1.2](https://arxiv.org/html/2504.15167v2), for a local bipartite case. All nonbipartite arguments below are elementary.

## 1. Preliminaries

A∪B decomposes into alternating cycles with 2l vertices, l>=2 because A and B are disjoint. Call l the cycle's half-length. The following path facts follow by taking an initial segment of the edges of one parity and a separated final segment of the other.

- An intact cycle has exactly two perfect matchings, entirely A or entirely B. It admits a size-(l-1) matching of any B-count in [0,l-1].
- With one vertex removed from a cycle, an odd path remains; on any odd path with 2s+1 vertices, the s-edge maximum matchings form a sequence from all A to all B by successive replacements of a single A-edge by a single B-edge. Every replacement moves its unmatched vertex two positions, preserves all previously chosen B-edges, and increases the B-count by one. This includes s=0.
- After deleting two prescribed vertices of a cycle, we can always choose l-2 edges with any B-count in [0,l-2]. If the holes have the same parity around the cycle, the two surviving paths are odd and their adjustable counts sum to [0,l-2]. If they have opposite parity, the two paths are even, with full matchings entirely in opposite colors of sizes d and l-1-d. Placing the extra deficiency in either path supplies [0,d-1] and [d,l-2]. On an even path of 2s vertices, a size-(s-1) matching allows all B-counts in [0,s-1], again by the separated prefix/suffix construction.
- In the opposite-parity case, the unique size-(l-1) residual matching has a fixed B-count d in [0,l-1]. The endpoints d=0 or d=l-1 occur exactly when the deleted pair is an A-edge or a B-edge respectively (otherwise the corresponding monochromatic perfect matching cannot lose only one edge). Thus if the deleted pair is a C-edge, disjointness implies 1<=d<=l-2.

**Absorption.** If the available B-counts in a block form an integer interval [u,v] and an unused alternating cycle of half-length w can be matched entirely A or entirely B, we obtain the union [u,v]∪[u+w,v+w]. This is the entire interval [u,v+w] whenever w<=v-u+1. In particular any adjustable interval of at least L integers absorbs all unused cycles of half-length at most L.

The standard two-color near-perfect theorem follows by using a size-(L-1) matching in a largest alternating cycle and absorbing the rest. Hence when a=0 or b=0 we may apply that result to the two colors that are needed; it supplies the quota of two and the other quota. Below take a,b>0 (n>=5), though the local lemmas also cover their stated endpoints.

## 2. Two-hole switching lemma

Fix a C-edge e. Suppose that after removing its endpoints from A∪B there are exactly two odd paths (possibly singleton vertices), and all other nonempty components are even paths or intact alternating cycles. Choose and fix full AB matchings of those other components. Let t be their B-count, and let the two odd paths have half-sizes p,q. Necessarily their maximum AB matchings together with the other components have n-2 edges. For any b in [t,t+p+q-1] we can obtain a size-(n-1) matching with exactly two C-edges, b B-edges and n-3-b A-edges.

Proof. Choose maximum AB matchings N,N' of the residual graph with B-counts b and b+1, respectively, such that N' is obtained by replacing one A-edge of N by one B-edge on one of the odd paths. This is possible by the monotone path sequences: change one path at a time, giving all consecutive counts. The unmatched vertex w of the other odd path is common to N and N'. Its C-partner z is not an endpoint of e, because C is a matching. Let f=wz, so f≠e.

If z is unmatched by N or belongs to an A-edge of N, use f and remove an A-edge of N (the one incident to z when matched, otherwise any A-edge). There is at least one A-edge since b<=n-3. This gives the desired counts. Otherwise z is matched by a B-edge of N. That B-edge persists in N', so use f with N' and remove this B-edge. Again the counts are exactly correct. In both cases also use e. No edge conflict remains. QED.

The lemma permits f to lie anywhere in the graph; it need not be contained in the cycles touched by e. All matching edges outside the chosen switch are unaffected except for the one possible removed edge incident to z.

## 3. Crossing and one-cycle consequences

A C-edge crossing between two AB cycles of half-lengths L>=m creates two odd paths when its endpoints are removed. Their half-sizes are L-1 and m-1. For any monochromatic assignment of all other cycles, with B-count t there, the switching lemma gives all counts in [t,t+L+m-3]. Since m>=2, this interval has L+m-2>=L integers. In particular **any crossing touching a largest AB cycle suffices** by absorption. More generally the same works when L+m-2 is at least the largest unused half-length, or smaller unused cycles can first be absorbed.

Suppose C preserves a single AB cycle of half-length l>=3. If some C-edge has endpoints of the same parity, deleting them produces two odd paths with half-sizes summing to l-2. The switching lemma gives all local B-counts [0,l-3], with two C-edges and one deficiency. Otherwise every C-edge joins opposite parities, so the component is bipartite. The cited BCS three-color theorem gives all these counts when both other quotas are positive; endpoints are the two-color result. Thus **every invariant cycle of size l>=3 admits every near-perfect profile with C-count two**.

## 4. A perfect two-C matching for same-parity chords

Suppose C preserves an AB cycle of half-length l and all C-edges join vertices of the same parity. Then l is even, and there is a perfect matching of this cycle using exactly two C-edges.

Choose an even-parity C-chord for which the shorter circular arc between its endpoints is minimal among all even-parity chords. Let the interior of this arc contain k odd vertices and k-1 even vertices, k>=1. No two interior even vertices are C-partners, since their arc distance is shorter than the chosen minimum. If an odd vertex in the interior is paired by C to an odd vertex outside, their chord crosses the chosen even chord. Otherwise all interior odd vertices are paired internally. Choose one such odd chord; there is an even vertex between its endpoints (within the chosen arc). That even vertex's C-partner lies outside the chosen arc, by the minimality observation and the fact the boundary vertices are already paired to one another. Hence this even chord crosses the chosen odd chord.

Thus there always exist one even-parity C-chord and one odd-parity C-chord with alternating endpoints in cyclic order. After deleting these four endpoints the remaining AB paths all have even numbers of vertices, and can be matched perfectly. Restore the two chosen C-edges. The result is a perfect matching with C-count two and some B-count d∈[0,l-2]. This includes the l=2 cycle (K4).

## 5. Two invariant cycles of nearly equal length

Suppose C preserves individually two AB cycles of half-lengths L>=m>=2, with L>=3 and m∈{L-1,L}. We show their union has every near-perfect profile with two C-edges, i.e. B-count in [0,L+m-3].

Place both C-edges in the L-cycle with one deficiency by Section 3 and fill the m-cycle monochromatically. We obtain intervals [0,L-3] and [m,m+L-3]. The only missing counts are L-2 when m=L-1, and L-2,L-1 when m=L.

If either cycle has an opposite-parity C-edge, put this single C-edge in a perfect matching of its cycle. By Section 1 the complementary AB count d is in [1,l-2] for that cycle's half-length l. In the other cycle of half-length w, use any one C-edge and an AB matching of w-2 edges with any B-count [0,w-2]. The combined attainable interval is [d,d+w-2]. If l=L,w=m, its lower endpoint is at most L-2 and its upper endpoint at least m-1, which fills every missing count (for m=L-1 only L-2 is missing). If l=m,w=L, the bounds are even stronger: d<=m-2<=L-2 and d+w-2>=L-1. The same holds for all feasible small lengths, noting l=2 has no disjoint opposite-parity C-edge.

If neither cycle has an opposite-parity C-edge, Section 4 gives a perfect matching of the L-cycle with C-count two and B-count d in [0,L-2]. Use a two-color near-perfect matching in the m-cycle, with B-count [0,m-1]. Their sum [d,d+m-1] fills every missing count. This proves the assertion.

## 6. Global decomposition

Let L be the largest AB half-length. If C has a crossing touching any largest cycle, Section 3 proves the theorem. Otherwise C preserves individually every largest cycle.

If L=2 then all AB cycles are preserved and are K4 components: disjointness forces the C-edges to be the two diagonals. Since a+b>0, n>=4; put both C-edges in a full K4 component and use the standard two-color near-perfect matching on the remaining cycles.

Take L>=3 and choose a largest cycle K. If another cycle has half-length w<=L-2, use the local interval [0,L-3] from Section 3 in K, absorb w first, and then all other cycles (w>=2 ensures the enlarged interval has at least L integers). Thus assume all lengths lie in {L-1,L}.

If there are at least two largest cycles, Section 5 applies to two of them and the interval [0,2L-3] absorbs the rest. If there is exactly one largest cycle and one or more smaller cycles, any smaller cycle individually preserved by C can be paired with K using Section 5, whose interval also absorbs the rest. If there are no smaller cycles, Section 3 applies directly.

The remaining case consists of exactly one L-cycle and t>=2 smaller cycles of half-length m=L-1, with C crossing among the smaller cycles (and preserving the largest). Choose a crossing between two smaller cycles. Section 3 provides the interval [0,2m-3] modulo monochromatic allocations of other cycles, of length 2m-2=2L-4. For L>=4 this is at least L, so absorb. For L=3 it has length two; if t>=3 absorb another size-two cycle first, then all other cycles.

The sole exception is L=3, t=2. The union of the two smaller cycles contains a C crossing. Use that one C-edge, and in the two odd residual paths choose one AB-edge each; their B-count can be 0,1,2. This is a size-three matching on the four-index union, with one C-edge and one deficiency. In the preserved size-three largest cycle, C must have an opposite-parity edge (each parity class has three vertices). Disjointness implies the remaining full AB matching has d=1. Use that C-edge and its two complementary AB-edges. The combined B-counts are [1,3], precisely all interior counts for a+b=n-3=4. Endpoints follow from the two-color theorem. (If more size-three cycles were present, Section 5 would already apply.)

All cases are exhausted. QED.

## 7. Consequences and limits

Together with the singleton classification, the theorem settles every quota vector with a nonzero quota at most two: zero quotas reduce to the elementary two-color result; singleton failures are exactly the equal even AB-cycle / same-parity / residue obstructions in the companion manuscript; quota two never fails.

In particular any connected counterexample to the nonbipartite assertion must have all three quotas at least three. Any counterexample with an even quota must have every quota at least three and its even quota at least four. These are structural restrictions, not a proof of the connected or even-quota conjectures.

The [exact census](../sims/nonbipartite_census.cpp) independently enumerates normalized AB-cycle profiles through n=10 (20 vertices); the only non-K4 failures in that range are the 81 normalized (3,3,1) instances at n=8. This finite check is corroboration, not part of the proof.
