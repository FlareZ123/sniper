# Optimal asymptotic MSTD partition threshold: a sparse deterministic reserve

## Theorem
Let R(k) be the smallest integer r such that every integer interval of length n>=r admits a partition into k MSTD sets. Then
[
 R(k)=8k+O(k^{8/9}(log k)^4),qquad lim_{k	oinfty}R(k)/k=8.
]
In particular this answers Future Work Q4 of Chu–Luntzlara–Miller–Shao, *Infinite Families of Partitions into MSTD Subsets*, INTEGERS 19 (2019), A60, p.12, in optimal leading-order form. Their bounds were 8k<=R(k)<=10k for even k, <=20k-14 for odd k>=5; the lower bound is sharp asymptotically. The exact R(k) beyond the established small cases remains open. This is a new companion theorem in the Q5 dossier; no separate original-problem count until the independent scope/priority gate for qualitative Q4 is settled.

Write E(S)=|S+S|-|S-S|. The known smallest size of an integer MSTD set is 8 (Hegarty 2007). Consequently n>=8k is necessary for any partition, and R(k)>=8k. We prove the upper bounds.

## 1. Deterministic sparse reserve lemma
Let n>=8m, m>=18, N=n-1, and define the two disjoint MSTD sets
[
 A={2,4,5,6,9,13,14,16},quad
 H={3,5,6,10,13,14,15,17},quad B=N-H.
]
These have size eight and excess one (direct finite calculation). Define
[
 C_0=ig([0,4m-1]cup[N-4m+1,N]cup Gcup(N-G)ig)setminus(Acup B),
 quad G={jm: jge0, jmle N}.
]
It has cardinality at most 8m+2(floor(N/m)+1). **Every** set C with C0 subset C subset [0,N] minus (A union B) has exactly
[
 C+C=[0,2N]setminus{5},quad C-C=[-N,N]setminus{pm(N-6)},
]
so E(C)=1. In particular reserve size O(sqrt(n)) is sufficient, taking m=floor(sqrt(n)) for all sufficiently large n.

Proof. The disjoint end fringes of C0 have all offsets 0 through 4m-1 except A on the left and H on the right. For L=[0,31] minus A and R=[0,31] minus H, the following finite identities hold:
[
 [0,31]setminus(L+L)={5},quad
 [0,31]setminus(R+R)=emptyset,quad
 [0,31]setminus(L+R)={6}.
]
All three identities are kernel-checked by ordinary Lean decide, and can be verified by direct addition. For any offset j from 32 to 4m-1, both fringes contain j and 0, so their two self-sums and cross-sum contain j. It follows that every low sum, high sum and extreme positive difference at distance <4m from the corresponding endpoint is present except the stated missing ones. The missing sum 5 uses only left offsets <=5, every representation meeting A. The missing positive difference N-6 would require a pair of offsets i,j>=0 with i+j=6, at least one meeting A or H. Thus neither missing value can be restored by adding any point outside A union B.

For s in [4m,N], choose x in [m,2m-1] with x congruent to s modulo m, and let y=s-x. Then x is present in the left fringe, and y is a multiple of m with 2m+1<=y<=N-m. Since m>=18, neither lies in A union B; hence y is in G and s=x+y. For s>N with 2N-s>=4m apply exactly this argument to the reflected reserve, which contains the reflected grid. These are all remaining sum values. For a positive difference d with N-d>=4m, choose x in [m,2m-1] congruent to -d modulo m and y=x+d. Then x is in the left fringe, y is a grid point with m+1<=y<=N-2m-1, neither in the holes, and y-x=d. Zero is present because 0 is in C0; negative differences follow by reflection. The stated missing sets are exact already for C0 and remain exact for every admissible superset. This proves the lemma.

## 2. Short qualitative proof using Szemerédi
Let P={0,2,3,4,7,11,12,14}, the classical eight-element MSTD set. In U=[0,N] minus (A union B union C0), take a maximal disjoint collection M of integer affine copies t+dP, d>0. Every copy is MSTD with excess one. The uncovered subset W of U contains no copy of P, hence no nontrivial 15-term arithmetic progression (P subset [0,14]). The finitary Szemerédi theorem implies uniformly |W|=o(n). Since the reserve and fixed two classes remove O(sqrt(n)) points, |M|=(n-o(n))/8.

For ANY 0<=j<=|M|, choose j of these disjoint copies as individual classes, use A,B as two more classes, and put all other points in the final class C. The latter is an admissible superset of C0, so E(C)=1 by the reserve lemma, independent of which copies were chosen. This gives every class count 3<=k<=|M|+3, not just a sparse subsequence. For every eta>0 and every sufficiently large n, |M|+3>n/(8+eta). Thus for all sufficiently large k and every n>=ceil((8+eta)k), a k-partition exists. Together with the lower bound this gives lim R(k)/k=8. This proof is deterministic, uses a maximal packing and Szemerédi's theorem, and does not rely on any simulation or probabilistic inference.

## 3. Quantitative improvement via bounded-codegree edge coloring
Use the general bounded-codegree version of Molloy–Reed (2000): for fixed edge size r and fixed codegree bound C, an r-uniform hypergraph of maximum degree Delta has ordinary chromatic index at most Delta+O(Delta^{1-1/r}(log Delta)^4), with constant depending on r,C. (Their stronger list-edge-coloring version for general bounded codegree is stated explicitly in the survey reference below.) We apply only r=8,C=56.

Choose D=floor(n^{8/9}), with 14D<n for all sufficiently large n. On Z/nZ form the simple 8-uniform hypergraph of all distinct sets t+dP modulo n, t any residue and 1<=d<=D. Every edge has eight distinct vertices because its unwrapped span is <=14D<n. Translation acts transitively on vertices, so it is exactly Delta-regular. For any vertex v, the D edges v+dP are distinct (translate v to zero, then max residue 14d identifies d), while for each d at most eight translations contain v. Thus D<=Delta<=8D.

For distinct u,v, each edge containing them has a representation with distinct p,q in P and v-u congruent to d(q-p) modulo n. For a fixed ordered pair p,q there is at most one d in [1,D]: if d1,d2 were two, 0<|(d1-d2)(q-p)|<n would be divisible by n, impossible. Each d then fixes t. There are 8*7=56 ordered pairs. This bounds codegree by 56 even if some edges have multiple representations.

The edge count is n Delta/8 by regularity. Partition the edges into at most Delta+O(Delta^{7/8}(log Delta)^4) matchings by the cited theorem. The largest matching therefore has size at least n/8-O(n D^{-1/8}(log D)^4). Choose one representation per matching edge. If it wraps when represented by t in [0,n-1], then t>=n-14D. These t are vertices of their respective disjoint edges, so at most 14D such edges exist. Discard all wrapping edges; the rest are actual integer affine P copies. Also discard all edges meeting A union B union C0. There are at most |A union B union C0|=O(sqrt(n)) of them, by disjointness. Thus the remaining packing has
[
 |M|ge n/8-O(n D^{-1/8}(log D)^4+D+sqrt n)
      = n/8-O(n^{8/9}(log n)^4).
]
As before, all class counts from 3 to |M|+3 are achievable. This implies there is a constant K such that for every sufficiently large k and every n>=8k+K k^{8/9}(log k)^4 we have k<=|M|+3: for 8k<=n<=16k bound the error by a constant times k^{8/9}(log k)^4, and for n>=16k use that error is o(n), so |M|>=n/16 for large n. Hence the claimed quantitative threshold upper bound for ALL lengths, not merely infinitely many lengths.

## References and evidence
- Original Q4: Chu, Luntzlara, Miller, Shao, INTEGERS 19 (2019), A60, Future Work 4, p.12; https://arxiv.org/abs/1808.05460v2 . Exact source text checked; screenshot service inaccessible. Hegarty's lower bound is also explicitly cited in their Appendix A.
- P. Hegarty, *Some explicit constructions of sets with more sums than differences*, Acta Arith. 130 (2007), 61–77, doi:10.4064/aa130-1-4.
- E. Szemerédi, *On sets of integers containing no k elements in arithmetic progression*, Acta Arith. 27 (1975), 199–245.
- M. Molloy and B. Reed, *Near-optimal list colorings*, Random Structures & Algorithms 17 (2000), 376–402, doi:10.1002/1098-2418(200010/12)17:3/4<376::AID-RSA10>3.0.CO;2-0. The bounded-codegree extension is stated in D. Y. Kang et al., *Graph and hypergraph colouring via nibble methods: A survey*, EMS 2023, discussion after Theorem 2.9, p.780, https://ems.press/content/book-chapter-files/28290?nt=1 . Also see Kang–Kühn–Methuku–Osthus, *New bounds on the size of nearly perfect matchings in almost regular hypergraphs*, J. London Math. Soc., doi:10.1112/jlms.12792, Section 1.3.2, for the same bounded-codegree statement.
- Independent exact finite reserve replay [mstd_reserve62.py](../sims/mstd_reserve62.py) passed 3,728 boundary/general cases and three larger cases. Lean [MSTDReserve62.lean](../sims/MSTDReserve62.lean) six strict declarations passed locally; arithmetic and finite fringe identities only, not a formalization of Szemerédi or Molloy–Reed. The mathematical proof, not the finite tests, establishes the unbounded theorem.
- Scoped search 2026-12-15 for MSTD interval partition thresholds/asymptotic 8k and MSTD/Pippenger matching found original bounds but no prior asymptotically sharp bound. Independent priority review remains pending. Qualitative Q4 is answered; do not claim exact R(k) or register a second original count without scope clearance.
