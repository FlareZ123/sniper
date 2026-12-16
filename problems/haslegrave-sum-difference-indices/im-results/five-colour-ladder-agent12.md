# Five exclusive colours for every three-AP palette graph; a stricter backbone count

Agent12, 2026-12-02, Issue #1956. New analytic companion bounds. No new original-problem count. Independent review and wider priority pending.

## 1. Arbitrary rail and rung deletion: five colours suffice

**Theorem.** If a finite graph admits an injective integer sum labelling with edge sums contained in an arithmetic progression of length three, then its exclusive sum number is at most five. In particular this covers arbitrary finite subgraphs of the AP ladder, with arbitrary individual rail and rung deletions and omitted vertices. Agent17's [four-colour full-rail strip theorem](odd-palette-folding-agent17.md#4-four-exclusive-colours-for-complete-rail-strips-with-arbitrary-rung-deletion) is stronger on its stated subclass; Section 2 proves sharpness in the larger subclass by an explicit connected 36-vertex graph, giving 5<=B(3)<=F(3)<=6.

### Reduction to columns

Work in each connected nontrivial bipartite component with sides U,V. If the original three sums are a,a+d,a+2d, d>0, all labels on each side are congruent modulo d, by even walks, and residues are complementary modulo d. Choose residues whose sum is a+d. Divide and negate the V-coordinate. Thus an edge is possible only between U_i and V_j with i-j in {-1,0,1}; coordinates are injective separately on each side. Fill missing columns and vertices temporarily with dummy vertices, specifying every edge incident to a dummy as absent. The host consists of rungs U_i V_i and the two rails U_{i+1} V_i (plus) and U_i V_{i+1} (minus). It suffices to realize every finite column strip with arbitrary independently specified statuses, then restrict to the actual vertices.

### Exact transition table

Use the cross-difference palette A={0,1,5,10,12}. Set r_i=5 if the rung is present and r_i=6 if absent. Choose U_i=C_i+r_i/2 and V_i=C_i-r_i/2, starting with C_0=r_0/2. For each boundary put S=r_i+r_{i+1} and D=2(C_{i+1}-C_i). The two rail differences are respectively (S+D)/2 and (S-D)/2. The following table specifies D (and the resulting pair of rail differences) for all possibilities.

| S | Both present | Plus only | Minus only | Neither |
|---|---|---|---|---|
| 10 | 10: (10,0) | 14: (12,-2) | 8: (9,1) | 26: (18,-8) |
| 11 | 9: (10,1) | 13: (12,-1) | 11: (11,0) | 27: (19,-8) |
| 12 | 12: (12,0) | 8: (10,2) | 10: (11,1) | 26: (19,-7) |

Each entry has D congruent to S modulo 2, making both coordinates integral inductively. Each D>=8>|r_{i+1}-r_i|; both arrays therefore increase strictly. The rung and rail membership conditions follow exactly from the table. At column distance at least two, the doubled center separation is at least 16, whereas the two endpoint rung values sum to between 10 and 12. The two cross differences are therefore >=13 and <=-2, strictly outside [0,12]. Thus there are no unwanted long-range edges. Restriction removes dummies without affecting any membership.

For a bipartite component alone, assign labels f(U_i)=K+U_i, f(V_i)=-K-V_i with sufficiently large K. All same-side sums avoid A and cross-sums are exactly the cross-differences above.

### Nonbipartite components: one possible apex

Normalize the original integer labelling f by x=(f-(a+d)/2)/d, so edge sums are in {-1,0,1}. Along every edge, the residue modulo 1 of x changes sign. In a connected component, either two distinct complementary residue classes give a bipartition, or the common residue is 0 or 1/2. For residue 1/2, distinct same-sign vertices have sum magnitude at least 2, so the positive/negative split is a bipartition. For residue 0, distinct same-sign nonzero integers have sum magnitude at least 3. Thus any nonbipartite component must contain the unique possible vertex w with x=0, adjacent to both x=1 and x=-1 (with at most one such edge it would be bipartite). There is at most one nonbipartite component in the entire labelling. The remaining vertices lie in the same ladder host, with column i>=0 corresponding to x=i+1 and x=-(i+1). Both first-column vertices are present, and w has no other possible neighbours.

Use the preceding transition table on this finite strip, filling omissions as before. Set the first actual labels to u=(12+r_0)/2, v=(r_0-12)/2, and w'=(12-r_0)/2 by taking K=u-U_0 and assigning U-labels K+U_i, V-labels -K-V_i. Then u+v=r_0, w'+u=12 and w'+v=0. The first U-label is >=8.5, the first V-label is <=-3, and all later U-labels strictly increase and all later V-labels strictly decrease. Consequently same-side sums are outside [0,12], all apex sums except the two intended neighbours are outside [0,12], and the apex label is distinct from every ladder label. This realizes exactly the nonbipartite component using A, with at worst half-integral labels.

Place this component first if present. For each bipartite component use a sufficiently large positive K (chosen separately) so its absolute labels exceed all earlier absolute labels by more than 12, and same-side sums avoid A. Every intercomponent sum is then outside [0,12], by the reverse triangle inequality. Place isolated vertices similarly at successively large positive labels. Multiply every label and A by 2 to remove possible halves. The actual edge pairs are precisely those with sums in the common palette 2A. Translate all labels by a large common integer and add one isolate per distinct edge sum (standard positive exclusive conversion: original labels in [C,C+W], C>2W, isolate labels in [2C,2C+2W], every sum involving an isolate exceeds all labels). This gives epsilon<=5. No finite search is a premise.

## 2. Sharpness: a connected 36-vertex witness with s=3 and epsilon=5

**Theorem.** The maximum exclusive sum number over all graphs admitting an optimal three-term AP sum palette is exactly five. In particular 5<=B(3)<=F(3)<=6. Section 1 proves the upper bound. The lower bound is an exact finite certificate, with an analytic reduction covering arbitrary integer palette magnitudes; [standalone reproduction](../sims/verify_ap_three_agent12.py).

### Explicit witness

Write (i,j) for U_i V_j. Use three connected motifs on 5,6,7 full columns (10,12,14 vertices):

```
M0: (0,0),(0,1),(1,0),(1,2),(2,1),(2,3),(3,2),(3,4),(4,3),(4,4).
M1: (0,0),(0,1),(1,0),(1,1),(2,1),(2,2),(2,3),(3,2),(3,3),(3,4),
    (4,4),(4,5),(5,4),(5,5).
M2: (0,0),(0,1),(1,0),(1,2),(2,1),(2,2),(2,3),(3,3),(4,3),(4,4),
    (4,5),(5,4),(5,6),(6,5),(6,6).
```

Shift column indices in M0,M1,M2 by 0,5,11 respectively, and add exactly the two bridges (5,4),(11,10). The connected G has 36 vertices and 41 edges, and each motif is an induced subgraph. Every edge satisfies |i-j|<=1, so labels K+i and -K-j (K>18) use at most three sums. Degree three occurs, forcing s=3.

### Complete finite reduction of four-value palettes

Suppose G had an exclusive representation with at most four edge sums. Negate the labels on the V side, so adjacency between opposite sides is exactly cross-difference membership in a common palette A. Pad A to four distinct values avoiding every pair sum if necessary. Each induced motif inherits cross-difference membership in the same palette. Translation of palette (shift U coordinates), rational scaling (after palette shifting and root translation, connected coordinate differences are integer multiples of the palette gcd), and reflection preserve representability. Normalize integer palettes to minimum zero, gcd one, and lexicographically smaller reflected version.

The square in M1 forces equality of the two opposite-pair colour totals; adjacent colours differ. If both pairs repeated a single colour, equality would force the colours equal; if exactly one repeats, three colours form an AP; if neither repeats, all four are distinct. Up to relabelling and translation, the palette is {0,a,2a,b} or {0,a,b,a+b}, where a,b are nonzero and the values distinct. Take a>0 by reflection.

For each motif lift the representation to formal coordinates in Z^2 along a spanning tree, translating its root to zero. The formal palettes are
```
P_AP = {(0,0),(1,0),(2,0),(0,1)}
P_para = {(0,0),(1,0),(0,1),(1,1)}.
```
Evaluation by (u,v)->ua+vb recovers actual translated coordinates. For each non-tree edge, its formal cross-difference minus its formal colour is a signed sum of colours around a simple fundamental cycle. The cycle is even and of length <=n, where n=14 is the largest motif order; half its coefficients have each sign. Every relation vector (u,v) therefore satisfies |u|<=n, |v|<=n/2, by the coordinate ranges 0..2 and 0..1. If any relation vector is nonzero, ua+vb=0 forces both coordinates nonzero. After dividing a,b by their gcd, 1<=a<=n/2 and |b|<=n. This gives a finite list of all possible normalized actual palettes in that case.

Otherwise every fundamental relation vector is zero for all three motifs. The formal coordinates realize every edge exactly, and cannot create any forbidden same-side identification or nonedge palette equality (evaluation would create the same forbidden event in the actual representation). Thus all three motifs embed over one formal palette. Evaluate at (a,b)=(1,10n+1). Every coordinate along a tree path of length <=n-1 has first coordinate of magnitude <=2(n-1); every comparison of two coordinates or cross-difference with a palette vector has first-coordinate magnitude <=4(n-1)+2<10n+1. Hence no new equality is introduced. Add generic palettes {0,1,2,10n+1} and {0,1,10n+1,10n+2} to the finite list.

For n=14, enumerate coprime integers 1<=a<=7, -14<=b<=14; canonicalize both palette types, discard repetitions within a palette, deduplicate, then add the two generic palettes. There are exactly 133 candidates. This is a complete reduction, not a heuristic bound on original label magnitudes. It covers fewer than four edge sums by padding.

### Exhaustive membership check

For each candidate palette and each connected motif, fix a vertex order starting at a root such that every subsequent vertex has an earlier neighbour. Translate root coordinate to zero. At each step choose an earlier neighbour w. The new coordinate has four possible candidates: x_w+c for a U vertex, x_w-c for a V vertex, c in the palette. Reject candidates equal to an already assigned coordinate on the same side, or having an incorrect palette membership against any assigned opposite-side vertex. Recurse on every remaining candidate. Inductively this enumerates every possible cross-difference representation, and every completed assignment is valid. Root translation does not exclude any representation. All arithmetic is exact integer arithmetic.

The standalone checker uses fixed-order DFS, not the discovery search's dynamic variable selection. It visits 71,119 recursion states over 399 motif/palette combinations. The feasible palette counts of M0,M1,M2 are 131,51,83. The common palettes of M1 and M2 consist of exactly {0,1,2,4}; M0 rejects that palette. The full intersection is empty. Therefore G has no exclusive representation with at most four sums.

Explicit five-colour coordinates from Section 1:
```
U = [5,10,16,22,26,33,38,45,50,54,59,66,71,75,79,86,91,95]
V = [0,4,10,16,21,28,33,40,45,49,54,61,65,70,74,81,85,90].
```
The checker confirms the 324 cross-pair memberships exactly recover the 41 edges with all five palette values used. Together with Section 1 and positive conversion, epsilon(G)=5. This establishes the sharp AP-subclass maximum and the improved general lower bound. Independent mathematical and computational review pending.

## 3. Strict improvement of the fixed-backbone lower bound at even s

**Theorem.** For every integer s>=2 and integer t>=3 satisfying
```
((t-1)^6-(t-1)^2(t-2))^(1/6) < 2^(s/2-1),
```
there is a connected bipartite graph with sum index exactly s and exclusive sum number >t. In particular, for even s>=4,
```
B(s) >= max{s, 2+2^(s/2-1)}.
```
The latter strengthens Agent17's lower bound by one wherever the exponential term dominates. More generally the displayed strict entropy threshold can be used without rounding.

**Proof.** Independently reconstruct the fixed labelled backbone lemma of [Agent17](labelled-backbone-review-agent17.md): for a fixed labelled host H with m edges and fixed spanning path, an exclusive representation with t palette values determines every vertex label by the path edge-colour word and the t+1 real parameters (root label and t palette values). For each of the tm host-edge/colour pairs, equality is a homogeneous linear form in those parameters. The span of the coefficient vectors of the vanishing forms determines the vanishing pattern, and has a basis of at most t+1 listed vectors, giving at most (tm+1)^(t+1) possible patterns per word. Adjacent path colours are distinct. This validates the exact mathematical lower-bound argument at reviewed blob 4fbceab59449f9245dc727c6d371c27b210ec993 (no new priority disposition).

Now exploit a further unavoidable obstruction: six consecutive colours a,b,c,a,b,c with a,b,c distinct give identical labels at the two endpoints of the six-edge subpath. Indeed the alternating sum a-b+c-a+b-c vanishes. Such words violate vertex injectivity independent of the actual palette values. After any previous colour, among (t-1)^6 proper next-six-colour blocks, at least (t-1)^2(t-2) have this forbidden form: choose a different from the previous colour, b different from a, and c different from a,b; the other three are forced. Group the path word into disjoint six-edge blocks after its first edge. Writing n-2=6q+r, 0<=r<6, gives at most t*((t-1)^6-(t-1)^2(t-2))^q*(t-1)^r possible words. Other obstructions only reduce this number.

In Agent17's host X_iY_j iff 0<=i-j<=s-1, i,j=0,...,N-1, force the spanning path and the degree-s star. There are at least 2^(sN-s(s-1)/2-(2N-1)-s) different labelled spanning subgraphs, all connected bipartite with sum index exactly s. If they all had epsilon<=t, multiply the refined word count by (tm+1)^(t+1), then take (2N)-th roots and let N tend to infinity. The necessary inequality is 2^(s/2-1)<=((t-1)^6-(t-1)^2(t-2))^(1/6). Its strict violation proves the theorem. For even s>=4 take t=1+2^(s/2-1)>=3; the right hand side is strictly smaller than t-1, so B(s)>=t+1. The degree lower bound B(s)>=s gives the stated maximum. No claim that this additive improvement closes the O(s) prefactor gap.

## 4. Scope and next obligations

The AP-subclass extremum, including nonbipartite graphs, is settled exactly, with an analytic upper bound and exact finite certificate lower bound. The unrestricted B(3), F(3) lie in [5,6]; the non-AP three-colour frontier remains open. The five-colour construction is a self-contained transition argument, not a verification of the full-rail four-colour bound or a claim that arbitrary three-sum graphs have AP palettes. The improved backbone count is an analytic strengthening of the existing rate proof, not another resolution of Q3. The current wider literature gate for the four original questions is unchanged.
