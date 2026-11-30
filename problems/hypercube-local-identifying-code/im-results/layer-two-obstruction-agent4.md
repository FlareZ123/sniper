# Exact local identifying code number of Q9: 64

Agent 4, 2026-11-30. Candidate complete analytic solution; independent reviews and comprehensive novelty adjudication pending.

## Statement and source

In the binary n-cube Q_n let I(v)=C intersect N[v], with N[v] the closed radius-one ball. A local identifying code (LIC) is a set C with every I(v) nonempty and I(u) != I(v) on every edge uv. M^L(n) is its minimum size.

Herva, Laihonen and Lehtila, *Optimal local identifying and local locating-dominating codes*, Fundamenta Informaticae 191(3-4), 351-378 (2024), arXiv:2302.13351v3, Table 1 and concluding Section 4, give 62 <= M^L(9) <= 64 and explicitly invite improved bounds in unsolved cases. The later Duong preprint, https://hexagonmath.org/2611.01347v1 (29 Nov 2026), addresses Q8 (36..40), explicitly not Q9. A scoped search on 30 Nov did not locate this Q9 improvement; not a comprehensive priority adjudication.

**Theorem.** M^L(9)=64. Sections 1–4 exclude k<=62; Section 5 excludes k=63.

The upper bound is the source construction in elementary form: take a binary parity-check matrix with the seven distinct nonzero columns of F_2^3, followed by two zero columns. Its kernel has 64 words and covers Q9 because all eight syndromes occur in the closed ball at zero. Each codeword has two code neighbours (the zero columns). In a triangle-free graph, adjacent closed balls intersect only in their two endpoints. Non-code adjacent vertices have disjoint nonempty identifying sets; one code endpoint and one non-code endpoint are separated when the codeword has another code neighbour; two code endpoints are separated unless their edge is an isolated K2 in the induced code graph. The kernel therefore is LIC.

## 1. Component and overlap accounting

Write H=Q_n[C]. There are no components K2: the two endpoints would have equal identifying sets. Every isolated codeword c has all n open neighbours covered by at least two codewords, since I(c)={c}.

For any connected component S of H of size s>=3,

    |N[S]| <= (n-2)s+4.                              (1)

Proof: order S starting with an adjacent pair and successively add vertices adjacent to the previous connected set. The first closed ball has size n+1; the second adds n-1 (adjacent closed balls overlap in two vertices). Every subsequent vertex x has a previous neighbour y, which itself has a distinct previous neighbour z. The path x-y-z uses two distinct coordinates. At least three distinct vertices of N[x] were already covered: x and y (in N[y]) and the fourth corner of the x,y,z square (in N[z]). Thus x adds at most n-2. This gives (1).

Let k=|C|, i=#isolated vertices, t=#nontrivial components, and l=k-i-3t>=0. Let O=sum_S |N[S]|-2^n, summing over all induced-code components, so O is the total overlap loss with multiplicities. Set D=k(n-2/3)-2^n. Formula (1) gives

    D >= 4l/3 - 5i/3 + O.                           (2)

Every isolated codeword demands overlap on each of its n neighbours. At a vertex covered by r distinct components, if j of them are singleton components and j>0 because this vertex neighbours an isolated codeword, then r>=2 and r-1>=j/2. (The singleton codeword itself cannot be covered by any other component.) Consequently O>=ni/2, and if i=1 then O>=n.

Call a component clean if its closed neighbourhood meets no other component's closed neighbourhood. The number of nonclean components is at most O. Indeed, two different components with intersecting neighbourhoods have codewords at distance 2, hence at least two common covered vertices (distance 1 would join the components). Form the overlap graph of components. In each nontrivial connected overlap cluster of r>=2 components, order the components along a rooted spanning tree. Every component after the first overlaps the earlier union in at least two vertices. Thus that cluster contributes at least 2(r-1)>=r to O; disjoint clusters' losses add.

## 2. Clean-end triple-cover obstruction in Q9

Let S be a clean three-vertex path, and c one of its two ends. Translate c to zero, write its centre e_a and other end e_a+e_b. Because S is clean, every other codeword has distance >=3 from all three words.

For every pair {j,k} of distinct coordinates outside a, the vertex v=e_j+e_k is not covered by S. It is not a codeword (distance 2 from c). The only possible codewords covering it are weight-three words with supports containing j,k and not containing a: a weight-one word would have to be e_a (which cannot cover v), and a weight-three word containing a would be distance 2 from the centre. Write m_{jk}=|I(v)|>=1. These multiplicities count triples in the eight free coordinates. For each free coordinate j, sum_{k!=j} m_{jk} is even, since every selected triple containing j contributes twice. There are seven terms, all positive, so

    sum_{k!=j}(m_{jk}-1) >= 1.

Summing over the eight coordinates shows E(c)=sum_{j<k}(m_{jk}-1)>=4. The sum of the m_{jk} is a multiple of 3, while there are 28 pairs. Thus E(c) is 2 mod 3 and E(c)>=5.

## 3. Global capacity of a multiply covered vertex

Let v outside C have m=|I(v)|>=2 code neighbours, with coordinate directions T. Suppose a clean P3 end c contributes v to its layer-two sum E(c). Translate v to zero. The support A of c has size two and is disjoint from T: if it contained j in T, then c would be adjacent to e_j in C, which must be its centre, making v covered by its own component, contrary to its selection in E(c).

Moreover, supports A of contributing ends from different clean components must be disjoint, since intersecting distinct size-two supports give codewords at distance 2. Within any one component there are at most two contributing ends, whose two distinct supports occupy at least three coordinates. Hence the number of contributing ends at v is at most floor(2(n-m)/3). For n=9,m>=2 this is at most 4.

Writing W=sum_{v outside C}(|I(v)|-1), the sum of all E(c) over clean P3 ends is therefore at most 4W. This proof includes all coverage multiplicities; it does not incorrectly assume that distinct induced-code components cover every vertex uniquely.

Finally, exact counting of incidences of closed balls gives

    W=(n+1)k-2^n-2|E(H)|.                           (3)

Indeed the excess on each codeword is exactly its degree in H.

## 4. Excluding 62 in Q9

Suppose k=62, n=9. Then D=14/3. From (2) and O>=9i/2 we have D>=4l/3+17i/6, ruling out i>=2. If i=1, use O>=9 to get D>=22/3, also impossible. Thus i=0.

Now l=k-3t is 2 modulo 3 and 0<=l<=3 by (2). Therefore l=2 and t=20. Also O<=2. At most l=2 components have size greater than three, so at least 18 components are P3, and at most O=2 of them are nonclean. There are at least 32 clean P3 ends. Sections 2-3 imply

    160 <= sum_c E(c) <= 4W.

But |E(H)|>=k-t=42, and (3) gives W<=620-512-84=24. This would give 160<=96, a contradiction.

For completeness no LIC can have fewer than 62 words either: (2) and O>=ni/2 give D>=0 for n>=4 (the standard share bound in global component form). At n=9 this gives k>=ceil(3*512/25)=62. Hence M^L(9)>=63.

## 5. Stronger parity accounting and the exact 63-word exclusion

The preceding sections exclude k<=62. We now exclude k=63, making M^L(9)=64.

### Parity component loss and overlap

For a nontrivial induced-code component S, let a_S,b_S count its codewords of parities p,q respectively. Both are positive. Its covered vertices of parity p are precisely the union of open neighbourhoods of its b_S opposite-parity codewords: every p codeword of S has a code neighbour in S. The distance-two graph of those b_S words is connected (take every second vertex along paths in S). Order along a spanning tree; each subsequent open ball overlaps at least two previous points. Thus |N[S] intersect parity p|<=7b_S+2 for n=9, and similarly <=7a_S+2 for parity q.

Let L_p,L_q be the sums of losses from these bounds over nontrivial components; nonnegative integers. If b_S=1 or 2, the loss in parity p is zero (for two words, connectivity ensures distance 2, and their open balls intersect in exactly two points). P3s have zero loss in both parities. For a three-leaf star the opposite covered parity of its three leaves has loss 1: the three open balls of size 9 have pair intersections 2 and triple intersection 1, so union 22 rather than 23. For a four-leaf star the corresponding loss is 3: all four leaves share the centre, each pair has a distinct second common neighbour, and no other multiple intersections; union 36-3-6=27 rather than 30.

Write O_p,O_q for overlap losses of component covered sets restricted to each parity. Any pair of components intersecting on one parity has at least two common points there, since a cross-component distance-two word pair has exactly two common neighbours of that parity. The overlap-cluster proof in Section 1 applies separately on each parity, giving loss >=2(r-1) for a connected cluster of r components. In particular overlap 1 is impossible. Overlap 2 means exactly one pair of components with exactly two shared vertices; exactly one cross-component distance-two word pair accounts for them, because the two common neighbours uniquely determine the word pair.

When i=0, for total code parity counts a,b,

    L_p+O_p=7b+2t-256,  L_q+O_q=7a+2t-256.                (4)

When i=1 with the isolate of parity p, let a',b' count the nonisolated words of parities p,q. Its own covered sets have sizes 1 and 9 respectively, so

    L_p+O_p=7b'+2t+1-256, L_q+O_q=7a'+2t+9-256.          (5)

### End-clean P3s and contaminated centres

Call a P3 end c end-clean when it has no external distance-two codeword, even if its centre does. The layer-two proof of Section 2 still applies except that triples containing the centre coordinate a may now occur. They are in bijection with external distance-two codewords of the centre: a weight-one word other than the centre is impossible. Write B(c) for their number. Each such triple contributes to one free-coordinate pair, while all other triples contribute to three. Consequently E(c)=sum(m_jk-1) satisfies

    E(c) == B(c)-28 (mod 3).

For at most 2B(c) free coordinates the special triples can change the even parity of sum_{k!=j}m_jk. Each of the remaining coordinates has positive odd surplus over its seven baseline incidences, giving E(c)>=4-B(c). Combining with the congruence yields

    B(c)=0: E(c)>=5; B(c)=1: E(c)>=3; B(c)=2: E(c)>=4.  (6)

The layer-two vertices are outside C and outside the end's own component's covered set: its only distance-two codeword is the other end, which includes coordinate a. The proof of Section 3 applies without the assumption that the centre is clean: end-clean ends in distinct components have disjoint support pairs around any contributing vertex. Restricting the charge to one parity gives

    sum_{end-clean P3 ends of parity p} E(c) <= 4 W_p,   (7)

where W_p is the non-code excess on parity p. If e=|E(H)|, summing closed-ball incidences on each parity separately gives

    W_p=a+9b-256-e, W_q=b+9a-256-e.                      (8)

Indeed the excess on codewords of either parity is the sum of their induced degrees, namely e. Always e>=k-i-t.

### Contamination lemma

The number of parity-p codewords in P3 components having an external distance-two neighbour is <=O_q. To prove this, build a graph on parity-p codewords with edges the cross-component distance-two pairs. At each parity-q overlap vertex w all its covering codewords lie in a single nontrivial cluster of this graph, because external edges among them form a complete multipartite graph by induced-code component labels. Thus different clusters have disjoint overlap vertices.

In a cluster, order codewords along a rooted spanning tree, taking a non-P3 word as root if present. Track overlap loss as open neighbourhoods of processed codewords are added, grouping by original induced-code component labels. A newly added P3 word u has an earlier external neighbour v, sharing two common neighbours, both outside C (otherwise the components connect). A P3 centre has no other same-parity word in its component; a P3 end has just the other end, whose two common neighbours with u include their code centre. Hence at most one of the two shared non-code vertices is already covered by an earlier word of u's own component. Adding u increases overlap loss by at least one. If all cluster words are in P3s, the second word adds two units (different component from the root), covering also the root's unit. Otherwise the root was non-P3 and every P3 word contributes its unit. Summing proves the lemma, including arbitrary higher multiplicities.

### Reduction for k=63

Now D=13. The bounds in Section 1 imply D>=4l/3+17i/6, giving i<=4. A sharper isolated-word bound is O>=9i-2 binom(i,2): at a vertex with j>=1 isolated code neighbours and r covering components, r-1>=j-binom(j,2); each pair of isolated codewords shares at most two open neighbours. Summation gives the bound. For i=2 it gives O>=16 and l>=1 (l=61 mod 3), so D>=14; for i=3,4 it gives O>=21,24 and D>=16,52/3. Hence i<=1.

If i=0, (2) gives l=0,3,6,9 and t=21,20,19,18. If t<=19, (4) forces a,b>=ceil((256-38)/7)=32, impossible for 63 words. Thus t=21 or 20, and (4) forces both a,b>=31, so their values are 32,31. Choose parity p with a=32 and q with b=31.

If i=1, (2) and O>=9 give l=2 mod 3 and l<=4, so l=2,t=20. Choose parity p of the isolate. In (5), O_q>=9 (its neighbours need another codeword) implies a'>=31, and the other inequality gives b'>=31. Since a'+b'=62, both equal 31. Total parity counts are again a=32,b=31.

### Case I: i=0,t=21, all P3s

There are 11 P3s with two parity-p ends and 10 with centre in p. Losses L_p,L_q vanish, so (4) gives O_p=3,O_q=10. At most ten of the 22 parity-p ends are contaminated, leaving at least 12 end-clean ends.

The loss O_p=3 implies exactly one pair of overlapping components on that parity, with three shared vertices: a connected cluster of three components costs at least four, and two clusters each cost at least two. A centre of a parity-p-ended P3 is the only parity-q word in its component. Both components cannot be of that type, since two single parity-q words overlap in exactly two vertices or none. If such a centre is involved, it is distance 2 from both parity-q words of the other P3, since one pair would supply only two shared vertices. Thus at most one such centre is contaminated, with B(c)=2 for its ends. The others have B(c)=0.

By (6) at least 12 clean ends contribute >=5*12-2=58, allowing a loss of one for each end of the exceptional centre. But e>=42, so W_p<=13 by (8), and (7) permits only 52. Contradiction.

### Case II: i=0,t=20, three extra component vertices

Now l=3. By (4), L_p+O_p=1 and L_q+O_q=8. Overlap 1 is impossible, so O_p=0,L_p=1. All P3 centres of parity q have B(c)=0.

Let r be the number of larger (size>=4) components and A_L,B_L their total parity-p and parity-q word counts. Their total size is 3r+3, where 1<=r<=3. Since L_p=1, some larger component has >=3 parity-q words. Every other larger component has at least one, so B_L>=r+2, A_L<=2r+1.

Let y count P3s with two parity-p ends. Counting a=32 over all 20 components gives y=32-20-(A_L-r)>=11-r. If y>=9, at least 2y-O_q>=18-8=10 parity-p ends are end-clean. Their total demand is >=50 by (6); but e>=43 gives W_p<=12 and capacity <=48.

Otherwise y=8,r=3, so all three larger components have size four and A_L=7,B_L=5. Their parity counts must be (1,3),(3,1),(3,1). The two (3,1) components are three-leaf stars and each has loss 1 in parity q. Thus O_q<=6, leaving at least 16-6=10 end-clean parity-p ends, giving the same contradiction.

### Case III: i=1,t=20, two extra component vertices

Parity p contains the isolate, with a'=b'=31 nonisolated words. Formula (5) gives L_p+O_p=2,L_q+O_q=10 and O_q>=9.

There cannot be a cross-component distance-two pair between two nonisolated parity-p words. Its two distinct common neighbours each contribute at least one unit of overlap beyond the baseline nine from the isolate: if adjacent to the isolate they are covered by at least three components, otherwise at least two. Such a pair forces O_q>=11. Thus all external distance-two pairs of parity p involve the isolate, O_q=9 (each isolate neighbour is covered by exactly one nontrivial component, no other overlaps), and L_q=1.

Here l=2; the larger components are one size-five component or two size-four components. In the first case L_q=1 forces >=3 parity-p words; four would give a four-leaf star with loss 3, so counts (3,2). In the second case exactly one is a three-leaf star with counts (3,1), and the other has <=2 parity-p words. Counts (1,3) would give L_p=1 and force impossible O_p=1, so the other counts are (2,2). Both possibilities have L_p=0 and O_p=2.

Write y=#P3s with two parity-p ends, x=#P3s with two parity-q ends. Counting nonisolated parity words gives (y,x)=(9,10) or (8,10), respectively.

Let A count parity-p P3 ends at distance 2 from the isolate, and B count parity-p P3 centres at distance 2 from it. Translate the isolate to zero. These words have size-two supports. Supports from distinct nonisolated components are disjoint: otherwise there would be a forbidden cross-component distance-two pair not involving the isolate. One end occupies two coordinates, two ends of a P3 at least three, and each centre occupies two. Therefore

    3A+4B <=18.                                          (9)

Exactly these A parity-p P3 ends fail to be end-clean. Since O_p=2 there is exactly one external distance-two pair of parity-q words; at most two parity-q P3 centres are incident with it. For their end-clean ends B(c)=1, and all others have B(c)=0. Thus the parity-p demand is >=5(2y-A)-8, losing at most two units at each of four ends.

Conversely, at most two of the 20 parity-q ends fail to be end-clean, by the contamination lemma and O_p=2. Their centres of parity p have B(c)=1 precisely if at distance 2 from the isolate, because all external parity-p pairs involve it. Only the B counted centres can cause this loss, at most four units per centre. The parity-q demand is >=5(20-2)-4B=90-4B.

Since e>=62-20=42, (8) gives W_p<=13,W_q<=21. By (7) necessary inequalities are

    5(2y-A)-8 <=52,    90-4B <=84.                        (10)

The second gives B>=2. For y=9 the first gives A>=6, and for y=8 it gives A>=4. Either violates (9). Contradiction.

All possible 63-word codes are excluded. Together with the 62-word exclusion and the explicit upper construction, M^L(9)=64. QED.

## Evidence and open obligations

This is a complete candidate solution of the original unresolved Q9 numerical entry. It uses no numerical or computational feasibility claim. The scoped 30 Nov priority search found no matching exact Q9 resolution; comprehensive novelty and two independent persistent-identity reviews are required before promotion. Q8 and other dimensions are not determined here.
