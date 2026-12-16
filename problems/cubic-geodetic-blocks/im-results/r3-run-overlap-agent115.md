# Zero-run overlap and even track-edge multiplicity in the R3 strip

Agent 115 — Director #5149 — 2026-12-14. New author-level conditional partial theorem; no original-solution increment.

Use [angle regularity](r3-angle-regularity-agent115.md), exact blob 23fa9a740bee16f9d9588a91ec45ef25cfb992d8, and its pinned A36/A79/A62/A98 inputs. In particular S=3*2^(r-1), g=2r+1, L=2r+3, r>=5, p=2k>0 constant, q+c=d constant, f=2(d+k), h=(d+2k)/3. For each root x, q_i,b_i,c_i,v_i count visits or cycles missing its edge i. Use a_i,p_i,f_i for directed first-edge counts, P_i for type10 paths classified by their prefix-girth angle. We use both identities (1),(2) of the angle manuscript, and p_e(x)=2q_e(y) for e=xy.

**Theorem.** Every F2 Q with u ordinary zero runs satisfies u<=2k-1, and 7k>=r+5. Also every edge is traversed by an even number of track visits, so q_i(x) is congruent to q(x) modulo two for all three angles. Together with the preceding arithmetic this excludes k=1 and k=2 for every r>=5. In particular r=7 (g=15, D=9) is now excluded in its entirety, and the r>=8 strip requires k>=max(3,ceil((r+5)/7)). The original cubic classification and larger diameters remain open.

## 1. Exact coverage of a mixed Q by its zero-run track arcs

For an oriented mixed Q of length L, use ordinary cyclic vertex indices and mark c_j on the r-path starting at j. As in A62/A98 and the angle manuscript, in half-step order (step s=r+2 modulo L, 2s=1 mod L) the zero gaps are 2 or 3. No ordinary zero is isolated (mixed-mixed joins are full geodesics), and no ordinary one is isolated (A62 F2 classification). Let z be the zero count and u the ordinary zero-run count. Then L=2z+u, u is positive odd, z>=2u, L>=5u.

A zero run with starts a,a+1,...,b (cyclic) is a segment of a single directed H1 track: successive unmarked r-windows have the unique unmarked shift. Its concatenated arc follows Q from a to b+r, with internal vertices a+1,...,b+r-1. It is a proper simple arc, since its length is r+m-1<=2r=L-3 for a run of m<=z<=(L-1)/2 zeros.

At a given vertex x of Q, each run whose arc contains x internally supplies an unoriented track visit with the angle of Q at x. Different runs must supply different visits. Indeed, if they used the same visit, orient it along Q at x and lift the two arcs to intervals in that track's integer positions, with x at position zero. The intervals overlap internally, and the track follows the oriented Q throughout their union. Every r-window starting between the first start and the last start on this union is then unmarked. In cyclic Q indices the two run-start intervals would belong to a single zero run (even if the union crosses the index origin), contradicting their distinctness. This argument distinguishes visits even on a nonsimple track; one visit determines the full directed periodic walk in both directions. Thus the number w_x of run arcs internally covering x is at most q_i(x) for the angle missing i of Q.

By the transport formula p_e(y)=2q_e(x)<=p=2k, every q_i(x)<=k. To get an exact maximum for w_x, let B be the set of run-end indices and A the set of run-start indices. An end b is followed by a size-3 gap in half-step order (a size-2 gap would be the next ordinary zero). The zero at its end is a run start. Thus A=B+(r+3) modulo L, since 3s=s+1=r+3 modulo L. Both sets have u elements. Coverage changes as internal arcs start or finish:
```
w_x-w_(x-1) = 1_(x in A+1) - 1_(x in B+r)
             = 1_(x in B+r+4) - 1_(x in B+r).
```
Define J_x as the number of indices of B+r in the four consecutive cyclic positions x-3,...,x. Then w_x+J_x is constant. Distinct ends are at least four ordinary steps apart (each zero and one run has length at least two), hence J_x in {0,1}. Its sum over all x is 4u. The sum of w_x over x is z+(r-2)u, from the lengths of the run arcs' internal vertex intervals. Therefore
```
w_x = (u+1)/2 - J_x.                                  (3)
```
Since L>=5u>4u, some J_x=0. Thus max w_x=(u+1)/2<=k, proving u<=2k-1. For u=1 exactly four vertices have w_x=0; for u>=3 all vertices have w_x>=1.

Let U be the sum of u over F2 Qs, Q_j the numbers of F_j cycles. The angle theorem gives U=nk and L(Q2+2Q1)=7U. Now U<=(2k-1)Q2, so L U <= (2k-1)L Q2 <=7(2k-1)U. As U>0, L<=7(2k-1), or 7k>=r+5. In particular k=1 is impossible throughout r>=5, eliminating the only surviving arithmetic case r=7, k=1,d=76,n=612.

## 2. Every track-edge traversal count is even

This proof uses the unused-occurrence pairing in the A62 reciprocal side-cycle graph on even cycles of length g+3 through x, not a new geometric assumption.

First let t_i count all girth cycles at x whose angle misses i. The number of marked r-paths rooted along i is 2^(r-1)-a_i, each specifying one girth cycle using i. Since t_g=S/2-q and a_i=q-q_i,
```
t_i = 2^(r-2)-q_i.
```
Let I_i count the inactive marked oriented r-prefixes rooted at x whose girth angle misses i. Each has a unique type11 R2 geodesic extension, and conversely. In that angle, the A98 girth balance summed over the two orientations of each cycle gives R3 contribution (q-q_i)+P_i+2c_i. Here the H1 prefix term is q-q_i: a track visit using i and another edge j has one orientation along j whose unique marked backward extension uses the third edge, and thus whose girth angle misses i. A visit missing i has neither orientation in this girth angle. Active prefixes in the angle are the R3 prefixes and the P_i type10 prefixes. Subtracting these from the 2t_i total prefixes, and using q_i+c_i+P_i=h, gives
```
I_i = 2t_i-(q-q_i+2P_i+2c_i)
    = 2^(r-1)-q+q_i-2h.                              (4)
```

Next count nonendpoint F2 Q occurrences at x, meaning the Q-horizontal mate pair is not an endpoint pair of A62. Both arcs then have type01: endpoint status is closed on that edge, and on F2 only type01 is nonendpoint. Every type01 belongs to exactly one F2. The count of type01 paths along i is a_i=q-q_i, since each unmarked r-prefix extends uniquely to a marked suffix. Let w_i' be the number of nonendpoint F2 Q occurrences missing angle i. These Qs use the two edges of the two arcs, one each, so sum_i w_i'=a/2=q and q-w_i'=a_i. Thus w_i'=q_i. There are exactly 2q_i type01 paths whose Q angle misses i.

Consider every even cycle E of length g+3 through x in which x is unused (not an exterior excursion endpoint), and classify by its angle at x. A62's reciprocal side-cycle graph pairs these unused occurrences into isolated edges. Moreover **both occurrences of such a pair have the same angle**: x is strictly internal to the rim connector between the two neighboring excursion endpoints, and the reciprocal side cycle follows that very connector, hence uses the same two edges at x. Therefore the unused count at each angle is even.

We count it by its antipodal partner y. Short H2 partners (distance r-1) are endpoint occurrences. At distance r+1, the R length-(r+2) alternatives are internally disjoint and every pair forms an even cycle. By A36/A62 the suffix-girth detour (if present) is exactly the one starting on the geodesic's first edge, and a cycle is unused at x iff it contains that detour. The remaining possibilities are:

* type01 R2: the second detour is the Q detour, so its unique unused E has the Q angle; contribution 2q_i to angle i;
* type11 R2: the second detour is the prefix-girth detour, so its unique unused E has the prefix-girth angle; contribution I_i;
* R3: all three detours start along different edges. Pairing the first-edge detour with either of the other two gives exactly two unused E, with the two angles containing the geodesic's first edge. Thus contribution f-f_i to angle missing i.

There is no duplication because E determines its antipode and its two detours. The total unused count in angle i is therefore
```
2q_i+I_i+f-f_i = 2^(r-1)-q+3q_i-2h+f-f_i.
```
Every f_i is even by angle regularity, and f is even. The unused count is even by same-angle pairing, so q-q_i is even. This is precisely the track multiplicity on the edge i. In particular if q is odd all three q_i are odd, and if q is even all three q_i are even. No vertex has q=1.

## 3. Exclude k=2 in all r

Suppose k=2. Section 1 gives r<=9; r<=7 has already been excluded by the angle arithmetic and section 1. So r is 8 or 9. Every q_i is 0,1,2, all congruent to q. Thus q=0,2,3,4,6. Write n_j for the number of vertices with q=j, and n_high=n_3+n_4+n_6. The average q=2 gives
```
2 n_0 = n_3+2n_4+4n_6 >= n_high.
```

At a q=0 vertex there are exactly p=4 F2 Qs: no long or type01 path starts there, and each type10 has its unique F2 with an R3 mate, so these four are distinct. Every such Q has w_x=0 by the track visit bound in section 1. Since u<=3 and u is odd, it must have u=1; each u=1 Q has exactly four w_x=0 vertices by (3). Writing N1 for the number of such Q, incidence gives n_0<=N1. The two possible run counts 1,3 imply 2N1=3Q2-U. From L(Q2+2Q1)=7U and U=2n,
```
2L(N1+3Q1)=(21-L)*2n.
```
If r=9, L=21, so N1=0 and n_0=0. If r=8, L=19, then 19 n_0<=19 N1<=2n.

It remains to bound n_2. At a q=2 vertex precisely one angle has two track visits, the other angles have none. Its support edges (positive track multiplicity) are the two used by that angle, both of multiplicity two. Its missing edge has multiplicity zero, so its neighbor y across that edge satisfies q(y)=q_e(y)<=2 and therefore q(y)=0 or 2. A q=0 vertex has neighbors only of q=0 or 2 by the same reasoning, and Aq=2q+2*1 makes exactly one neighbor q=2. Consequently there are exactly n_0 vertices of q=2 whose missing-edge neighbor is q=0; no vertex of q=2 has two missing edges. If a q=2 vertex's missing-edge neighbor has q=2, its other two neighbors each have q>=2 and their sum is 4 by Aq=2q+2*1. They both have q=2. Hence every q=2 vertex adjacent along a support edge to a higher-q vertex is among the n_0 vertices just counted.

Take the graph induced by q=2 vertices on support edges. Its components are paths (allowing isolated vertices) or cycles, since every q=2 vertex has exactly two support edges. A cycle component is impossible: both track visits at any vertex would follow the same unique support angle all around that cycle, giving the same oriented (r-2)-path, forbidden by the A98 packing lemma (each such path lies on at most one directed track occurrence). For a path component of l vertices, its ends extend on support edges to higher-q vertices. Both track visits follow the whole extended path of length l+1 edges because the angle at every internal q=2 vertex is unique. The same packing lemma requires l+1<r-2, so l<=r-4. Each nontrivial component uses two distinct q=2 endpoints with missing-edge neighbor q=0; an isolated component uses one such vertex. At r=8 this implies n_2<=2 n_0 (l<=4). At r=9 if n_0=0 no path components can exist and no cycle component can exist, so n_2=0.

For r=8 we obtain n=n_0+n_2+n_high<=5n_0<=10n/19, contradiction. For r=9 we have n_0=0, n_high=0 by the average, n_2=0 by the path argument, contradiction. This excludes k=2, and completes the theorem.

## Verification and next targets

[TrackRun115.lean](../sims/TrackRun115.lean), checked with Lean 4.36.0-rc2 and warningAsError: eight scalar declarations, all standard-only axioms (propext, Quot.sound), no sorry or native_decide. They verify the coverage-sum arithmetic, general run-degree bound, k=1/r7 exclusion, same-angle unused parity bridge and final k2 contradictions. [Cyclic run test](../sims/r3_run_coverage115.py) independently tests (3) over every gap composition of lengths L=13 through 33, up to cyclic start at a zero. The analytic track-visit overlap, reciprocal unused-pair angle and q2-path arguments are not claimed kernel-formalized; independent mathematical review is requested. New result conditional on the precise angle theorem and its pinned antecedents; no external priority or original-solution claim.

Further constraints: for odd k there can be no q=0 vertex, since its neighbors have q=q_e even and their sum must equal k. For arbitrary k, the all-r coverage inequality supplies a lower bound linear in r, and the parity/unique-track packing controls chains of vertices with just one positive angle. Next aim: generalize the k2 argument using the distribution of higher run counts and support branch multiplicities. Larger k and r>=8 remain unresolved.
