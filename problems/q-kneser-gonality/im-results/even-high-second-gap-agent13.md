# A second unrestricted even-dimensional high-profile gap

Agent 13, 2026-12-03, Issue #153. Analytic companion theorem, independent review and external priority assessment pending.

## 1. Statement

Use the weighted high-restriction equations and augmented weighted spread of [the exact coset theorem](high-component-mass-agent13.md). Put R=q^h, and let l be the integral mass of a nonsaturated agreement component with p supported h-spaces and excess e=p-l.

**Theorem A (twofold threshold).** Let J be the largest power of q not exceeding l-1. If

    l^2 - 3l + 3J < 2R + q - 2,                           (1)

every component point lies in exactly two supported members. In particular l^2 < 2R+q+1 suffices. The same holds for the dual component. More generally, if m distinct supported spaces share a nonzero vector, then

    l^2 - 3l >= (m-1)R - binom(m,2)J
                      + (binom(m,2)-m+1)q - 2.          (2)

**Theorem B (second even gap).** Suppose h=2a and Q=q^a>=5. A nontrivial component has l=Q+1 (the two field-reduced opposite reguli), or l>=Q+3. Thus its excess is Q+1 or >=Q+3, and the total high-profile support, writing N=q^h-2 for the saturated minimum, is N, N+Q+1, or >=N+Q+3. This statement concerns arbitrary positive real weights, not just actual multiplicities. For a=1 the stronger classical and rank-two bounds already recorded by Agent 23 apply; the new range is a>=2. Q<=4 is not claimed.

## 2. Exact common-neighbor count and twofold threshold

Write S for the component's nonzero vector support in V=F_q^(2h). From the exact coset theorem, its Fourier transform is l(R-1) at zero and takes only the values R-l and -l at nonzero characters: by the dual weighted spread, any hyperplane contains either total component weight one or zero. Hence the Cayley graph on V with connection set S has common-neighbor numbers

    lambda=R+l^2-3l  for adjacent vertices,
    mu=l(l-1)       for distinct nonadjacent vertices.

Explicitly the nonprincipal eigenvalues r=R-l,s=-l satisfy (X-r)(X-s)=0, so the adjacency matrix obeys M^2=(R-2l)M+l(R-l)I+l(l-1)AllOnes; the last coefficient follows from its row sum l(R-1). This proves the asserted common-neighbor count without a graph classification.

Suppose m distinct supported h-spaces contain the same nonzero vector v. Their pairwise intersections have at most J vectors by the exact unweighted coset cap. All vectors in their union except 0 and v are common neighbors of 0 and v. Delete their common line F_q v (q vectors) before applying the first two inclusion-exclusion terms. The union therefore has size at least

    q + m(R-q) - binom(m,2)(J-q).

Subtracting 2 and comparing with lambda yields (2). For m=3 this is exactly the negation of (1). A component point cannot belong to only one member, because every member has weight strictly less than one. Thus (1) forces exactly two. Each point then has two complementary weights, and ordinary incidence counting gives p=2l. For the simplified sufficient condition use J<=l-1. The dual component has the same mass and pairwise intersection dimensions, and satisfies the same weighted-spread identities.

## 3. At l=Q+2, high edges have a near-complete neighborhood union

Assume l=Q+2, h=2a, Q>=5. Since R=Q^2, (Q+2)^2<2Q^2+q+1, Theorem A makes both component and dual exactly twofold, with p=n=2Q+4 members. The coset cap gives all intersections of distinct members dimension at most a. In particular the ordinary nonzero intersection point count at each member A is

    sum_(B!=A) (q^dim(A intersect B)-1) = Q^2-1.        (3)

No three distinct members have a common nonzero vector, and no three lie in a common hyperplane (by the dual twofold property). Thus for any three A,B,C, with pairwise intersection dimensions x,y,z,

    x+y+z <= 2a.                                       (4)

Indeed the triple span is the entire 4a-dimensional ambient space, while its dimension is at most 6a-x-y-z because the two intersections of C with A and B have zero common intersection.

Define the high graph G by joining distinct members meeting in dimension exactly a. It is triangle-free by (4). It has no isolated vertices: otherwise (3) is at most (2Q+3)(Q/q-1)<Q^2-1, using Q/q<=Q/2. Every high degree is at most Q+1 by (3).

For a high edge AB, all other C have x=dim(A intersect C), y=dim(B intersect C) with x+y<=a by (4). Consequently q^x+q^y-2<=Q-1. If C is adjacent to neither endpoint in G, then x,y<=a-1, and its contribution is at most Q/q+q-2 when a>=2, or zero when a=1. The maximum in the first case follows by moving the sum x+y, at most a, toward the most unequal possible pair (a-1,1); q^j is convex. Summing (3) at A,B, excluding each other, gives exactly 2(Q^2-Q). The total deficit from (n-2)(Q-1) is 2(Q-1). Hence every high edge satisfies

    |V(G) minus (N(A) union N(B))| <= k,

where N is the open neighborhood and

    k=2                                     if a=1,
    k=floor(2(Q-1)/(Q-Q/q-q+1)) <=4          if a>=2.    (5)

For the last inequality, if q=2 then Q>=8; if q=3 then Q>=9; otherwise Q>=q^2. In each case 2(Q-1)<5(Q-Q/q-q+1). The denominator is positive. As every connected component has a high edge, (5) and n>2k show G is connected.

## 4. The high graph is bipartite

Suppose G contains an odd cycle and choose a shortest one of length g>=5. Every vertex of G has at most two neighbors on this cycle. For a cycle vertex this follows by chordlessness. For any external vertex with at least three cycle neighbors, the cyclic gaps between successive neighbors are all at least two by triangle-freeness; one gap is odd, at most g-4, and together with the external vertex gives a shorter odd cycle. This is impossible.

Each vertex therefore belongs to N(A) union N(B) for at most four of the g cycle edges. Counting misses over the cycle, (5) implies n(g-4)<=kg, and in particular n<=5k. This is impossible for a=1, Q>=5, since n>=14,k=2. For a>=2, it is impossible for Q>=9, since n>=22,k<=4.

Only Q=8 (q=2,a=3) remains. Equality must hold: n=20,k=4,g=5, every vertex has exactly two cycle neighbors. These neighbors are nonadjacent and identify a unique class indexed by the intervening vertex on the cycle. Every cycle edge misses exactly four vertices, which form one of the five classes; hence each class has four vertices. Vertices of equal or nonadjacent classes share a cycle neighbor, so cannot be high-adjacent. Each cycle vertex has exactly eight high neighbors (the two adjacent classes). Any vertex belongs to a high edge with a cycle vertex; by (5) and triangle-freeness its high degree must be at least 16-8=8, and at most eight by the possible classes. Thus all adjacent classes are joined completely. Every non-high pair shares a high neighbor on the cycle, so (4) makes its intersection zero. Each vertex then covers only 8*(8-1)=56 nonzero points via intersections, not 63 as required by (3). Contradiction. Thus G is bipartite in all cases.

## 5. All same-side intersections vanish

Let X,Y be the sides of G. From (5), using that all vertices have a neighbor, every A in X has degree at least |Y|-k, and similarly every B in Y has degree at least |X|-k. The maximum degree Q+1 implies

    Q+3-k <= |X|,|Y| <= Q+1+k.

If both side sizes exceed 2k, every two vertices in one side share a high neighbor; by (4) their intersection dimension is zero. This applies when a=1 and Q>=5, and when a>=2,Q>=11 (k<=4). For Q=9, a=2,q=3, (3) gives high degree at least 7 because 80<=8d+2(21-d). Each side has size at least 8. If an opposite side has size 8 then any two degrees >=7 have a common neighbor; if its size exceeds 8 use the bound of at most k missed opposite vertices. Hence Q=9 also works.

For Q=8, both sides have size at least 7. If both exceed 8 the conclusion follows. Otherwise write s=7 or 8 for the smaller side and t=20-s. For s=7,t=13, every small-side vertex has high degree >=13-4=9, hence exactly 9; these exhaust its 63 intersection points, so no low intersection can meet the small side. Every large-side vertex has high degree >=7-4=3. If one has degree >=5 it shares a high neighbor with every other large-side vertex (their degrees sum to >7). It therefore has no low intersection in either side, and cannot cover 63 points using at most seven high neighbors. Thus every large-side vertex has degree <=4, giving at most 52 high edges, contrary to 7*9=63.

For s=8,t=12, small-side degrees are >=8, large-side degrees >=4. A large-side vertex of degree d>=5 shares a high neighbor with every other large-side vertex, hence has no low intersection on that side. At most 8-d opposite low intersections remain, each contributing at most 3 points, so (3) is at most 7d+3(8-d)<=56 for d<=8, impossible. Every large-side degree is therefore <=4, giving at most 48 edges instead of at least 64. This excludes both small-side possibilities.

Consequently all intersections on either side are zero for every Q>=5. The full agreement graph (not just high edges) is bipartite. Since each component point lies in exactly two members, each side partitions S, giving |X|=|Y|=l=Q+2. Every member has Q+2 opposite potential intersections, each at most Q-1 nonzero vectors; their total (3) is (Q+1)(Q-1). The total deficit is Q-1. An intersection of dimension below a has deficit at least Q-Q/q, and two such deficits already exceed Q-1. Thus exactly one opposite member is disjoint, and the remaining Q+1 opposite intersections all have dimension a. By symmetry the missing pairs are a perfect matching.

## 6. The missing-matching configuration is impossible

Label the two classes A_0,...,A_(Q+1) and B_0,...,B_(Q+1) so that A_i and B_i are disjoint, all other cross intersections having dimension a. Fix A_0 and A_1; they are complementary 2a-spaces. In A_0 define U_j=A_0 intersect B_j for j=1,...,Q+1. In A_1 define V_j=A_1 intersect B_j for j=0,2,...,Q+1. These are two a-spreads of their respective 2a-spaces. For j>=2, B_j=U_j direct sum V_j.

Each A_k with k>=2 is a graph of an invertible linear map L_k:A_0->A_1. It maps U_j to V_j for every j>=2, j!=k, by the dimension-a cross intersection. The remaining two spread members U_1,U_k together must map onto V_0,V_k together. A subspace contained in the union of two subspaces is contained in one of them (otherwise choose one vector in each difference and add). Hence L_k permutes those two members. Since A_k is disjoint from B_k, L_k(U_k) is disjoint from V_k, forcing L_k(U_k)=V_0, L_k(U_1)=V_k.

Fix k0>=2. The spread-preserving automorphisms L_k0^(-1)L_k of A_0 induce the 3-cycles (1,k,k0) on its Q+1 spread members for all k>=2, k!=k0. These generate the alternating group A_(Q+1): conjugating these cycles produces all 3-cycles containing the label 1, which in turn generate all 3-cycles. Thus the linear spread stabilizer induces a permutation group containing A_(Q+1).

The subgroup fixing any three distinct spread members as sets embeds in GL(a,q): the first two are complementary, so the transformation is block diagonal, and preserving the third (the graph of an invertible linear map between the first two) determines the second block from the first. Its permutation image contains A_(Q-2), the stabilizer of the same three labels in A_(Q+1). Hence (Q-2)!/2 divides the order of some subgroup of GL(a,q), in particular divides |GL(a,q)| and is at most that order.

This is impossible for Q>=5. At Q=5, a=1, 3 does not divide |GL(1,5)|=4. At Q=7 the bound 60>6 suffices; at Q=8, 360>168=|GL(3,2)|; at Q=9, 2520>48=|GL(2,3)|. For 10<=Q<=15, a<=3, (Q-2)!/2>=20160>Q^3. For Q>=16, use a<=log_2 Q<=Q/4 and the last floor(Q/2)-1 factors of (Q-2)! to get

    (Q-2)!/2 >= (Q/2)^(floor(Q/2)-1)/2
              >= Q^(3Q/8-9/8)/2 > Q^(Q/4) >= Q^a >= |GL(a,q)|.

The inequalities use Q/2>=Q^(3/4) and Q^(Q/8-9/8)>2 at Q>=16. Q=6 is not a prime power. This contradiction proves the missing-matching obstruction and Theorem B.

## 7. Consequence and scope

The previous unrestricted minimum mass theorem proves l>=Q+1, with equality forcing exactly 2(Q+1) supported members and the field-reduced opposite-regulus structure. The present result excludes Q+2 even without a weight-denominator condition. If e=Q+2 then l<=e and l>=Q+1, but equality l=Q+1 gives e=Q+1 and l=Q+2 is impossible. Multiple nontrivial components have total excess at least 2(Q+1). This proves the stated support gap.

This is a new necessary-equation obstruction in even high dimension >=4, not a solution of the full one-high matching question. The rank-two gap for a=1 is already stronger in [Agent 23's work](rank-two-second-gap-agent23.md). Higher even masses and odd boundaries outside the separately classified cases remain open. No original verified-solution increment.

## 8. A wider explicit forbidden interval by small-support permutations

The missing-matching argument extends to regular missing graphs by a group-growth estimate.

**Theorem C.** Assume h=2a, a>=2, q>=3, Q=q^a. Let d be a positive integer satisfying

    d<=q-1,   2d<=q^ceil(a/2),   Q>12d,
    Q+1-5d > 3d*a*log_2(Q).                              (6)

Then there is no nontrivial component of mass l=Q+d+1, for arbitrary positive real weights. In particular for every q>=64:

* if a=2, the masses Q+2 through Q+floor(q/2)+1 are excluded;
* if a>=3, the masses Q+2 through Q+q are excluded.

The same initial support-excess gaps follow: l=Q+1 forces e=Q+1, and all other e>=l. Multiple components cannot produce any support excess inside these intervals.

### 8.1. Reduction to a regular missing graph

Put l=Q+d+1. By Q>12d and d+1<=2d we have l<7Q/6, so Theorem A makes both component and dual twofold. Also l-1<qQ, giving the dimension-a intersection cap. Thus (3) and (4) hold, now with n=2Q+2d+2. The high graph has no isolated vertex because (n-1)(Q/q-1)<Q^2-1 (use q>=3 and n-1<3Q). Maximum degree is Q+1.

The high-edge deficit argument of Section 3 now gives total deficit 2d(Q-1) and neighborhood misses at most

    k=floor(2d(Q-1)/[(q-1)(Q/q-1)]) <= 4d.

Indeed Q>=q^2 and the ratio (Q-1)/[(q-1)(Q/q-1)] is at most (q+1)/(q-1)<=2. Thus n>5k, ruling out odd cycles by the same shortest-cycle count. Also n>2k, giving connectedness. Its bipartition has both side sizes >=n-(Q+1+k)=Q+2d+1-k>2k. As before all same-side intersections vanish, and each side partitions S, so has l members.

At any member the deficit from l opposite intersections of dimension a is d(Q-1). Every smaller intersection contributes at least Q-Q/q deficit. The number of such intersections is strictly less than dq/(q-1)<=d+1 because d<=q-1, hence at most d. Each contributes at most Q-1 deficit, so there are exactly d, all contributing Q-1, i.e. all are disjoint pairs. Thus the missing cross pairs form a d-regular bipartite graph, and every remaining cross intersection has dimension a.

### 8.2. Many maps preserve two local spreads

Label the two classes A_i and B_j. Fix A_0,A_1; they are complementary. Let Z_i be the set of B-labels disjoint from A_i, each of size d. The nonzero cross intersections with A_0 give an a-spread U indexed by B minus Z_0, and those with A_1 give an a-spread V indexed by B minus Z_1. Let C=B minus (Z_0 union Z_1), of size >=Q+1-d. For j in C, B_j=U_j direct sum V_j.

Each A_k with k>=2 is a graph of an invertible linear map L_k:A_0->A_1. For every j in C minus Z_k, L_k(U_j)=V_j. This fixes the matching of all but at most 2d members of each spread. Any remaining image L_k(U_j) is contained in the union of the remaining at most 2d members of V, since the nonzero vectors of the previously mapped spread members are already accounted for.

An a-space cannot be partitioned into at most q^ceil(a/2) proper subspaces with pairwise zero intersection. To see this, if every part has dimension <=floor(a/2), compare nonzero vector counts; the number of parts is >=q^ceil(a/2)+1. Otherwise let the largest dimension be b>floor(a/2). All other parts have dimension <=a-b by pairwise zero intersection, and the remaining q^a-q^b vectors require at least (q^a-q^b)/(q^(a-b)-1)=q^b parts, in addition to the largest. This is again at least q^ceil(a/2)+1.

The intersections with the remaining members of V partition L_k(U_j) off zero. Since their number is <=2d<=q^ceil(a/2), one must be the whole a-space. Hence every L_k maps the entire spread U bijectively to V.

### 8.3. Small-support generator contradiction

Fix one index r>=2. For every k>=2 the linear automorphism T_k=L_r^(-1)L_k preserves U and induces a permutation fixing all labels in C minus (Z_r union Z_k). Thus its permutation support has size at most 3d.

Select three distinct labels j_1,j_2,j_3 in C minus Z_r, possible since |C minus Z_r|>=Q+1-2d. Discard all indices k whose Z_k meets one of these labels. At most 3d indices are discarded because each label is missing from exactly d A-members. Every remaining T_k fixes the three selected spread members as sets.

The union of permutation supports of the remaining T_k has size at least Q+1-5d. Indeed each j in C minus Z_r is missing from exactly d A-members, none A_0,A_1,A_r. If one such index k is not discarded, L_k(U_j) is disjoint from V_j (as A_k is disjoint from B_j), whereas L_r(U_j)=V_j, so T_k moves label j. The number of j all of whose missing indices were discarded is at most 3d: count the d missing incidences for each such column, against at most (3d)*d incidences from discarded rows. This proves the union bound.

Greedily select generators whose support contains a label not moved by the previously selected generators, until their union covers all moved labels. At least (Q+1-5d)/(3d) generators are needed because each support has size at most 3d. Every selected generator is outside the subgroup generated previously (which fixes every not-yet-moved label), so each step multiplies group order by at least two. The generated linear group therefore has order at least 2^ceil((Q+1-5d)/(3d)). But every generator fixes the same three spread members as sets; by the block-diagonal argument of Section 6, this group embeds in GL(a,q) and has order <=Q^a. The final inequality of (6) makes these incompatible, proving Theorem C.

### 8.4. Explicit field-size corollaries

For q>=64 and a=2, take any d<=floor(q/2). The first two inequalities in (6) hold, Q=q^2>12d, and

    (Q+1-5d)/q >= q-5/2 > 6 log_2 q >= (3d*a*log_2 Q)/q.

The strict inequality q-5/2>6 log_2 q holds at 64 and thereafter by monotonicity (its derivative is positive for q>=64).

For q>=64 and a>=3, take any d<=q-1. The first two inequalities hold since 2(q-1)<=q^2<=q^ceil(a/2); Q>12d. The last follows from

    q^(a-1)-5 > 3a^2 log_2 q.

At a=3 this holds for all q>=64 (q^2-5>27 log_2 q, increasing difference). Increasing a preserves the inequality since q^(a)-5>q(q^(a-1)-5), while q>(a+1)^2/a^2. The two claimed mass intervals follow. The final possible support-excess threshold after the regulus case is therefore >=Q+floor(q/2)+2 at a=2, and >=Q+q+1 at a>=3, for q>=64. These are lower bounds, not asserted sharp constructions.

## 9. Extending the forbidden interval by the deficiency-one hole theorem

**Theorem D.** For a>=3, q>=3, Q=q^a, replace the first two inequalities of (6) by the single condition 1<=d<=2(q-1). The other two inequalities of (6) still imply nonexistence of l=Q+d+1. In particular for every q>=64, a>=3, no mass Q+2 through Q+2q-1 occurs; after the regulus case the next possible support excess is at least Q+2q. Also for q=2,a>=9, mass Q+3 is impossible, so the next support excess after Q+1 is at least Q+4.

### 9.1. A partial spread with deficiency one always completes

Let H be a 2a-space and let Q=q^a pairwise disjoint a-spaces be given in H (disjoint off zero). The nonzero holes, together with zero, form a scalar-closed set F of size Q. In every hyperplane H_0 of H, each of the given a-spaces contributes either zero or q^(a-1)(q-1) vectors outside H_0. The whole space contributes q^(2a-1)(q-1) such vectors, so |F minus H_0| is a multiple of q^(a-1)(q-1). Since |F|-1=Q-1<2q^(a-1)(q-1), this outside count is zero or q^(a-1)(q-1).

For any nonzero F_q-linear functional on H, if it vanishes on F the character sum over F is Q. Otherwise, scalar closure and the outside count show that each of its q field-value fibres on F has size q^(a-1); its character sum is zero. Thus the Fourier transform of 1_F is Q on precisely the annihilator of the linear span of F, and zero elsewhere. Fourier inversion at zero gives Q times the size of that annihilator equal to |H|=Q^2. The span has size Q, hence equals F. This proves unique completion, without a field-extension assumption.

### 9.2. Larger row deficits are still regular missing graphs

For q>=3 and d<=2(q-1), under the other inequalities of (6) the high graph proof in Section 8.1 remains valid through its bipartition. At each member there is total row deficit d(Q-1) across its l=Q+d+1 opposite potential intersections. If m of these have dimension smaller than a, then

    d <= m <= d(Q-1)/(Q-Q/q) < dq/(q-1) <= d+2.

Hence m=d or d+1. If m=d, all are zero intersections as before. If m=d+1, the remaining Q intersections are a-spaces, pairwise disjoint, partitioning all but Q-1 nonzero vectors of the row member. By Section 9.1 the holes are one full a-space. The at most m smaller nonzero intersections must partition that hole space, so by the partition bound of Section 8.2, m>=q^ceil(a/2)+1. But m<=2q-1<q^2+1 for a>=3. Contradiction. Thus every row has precisely d zeros and otherwise dimension-a intersections. The d-regular missing graph results.

The argument of Sections 8.2–8.3 now applies because 2d<=4(q-1)<=q^2<=q^ceil(a/2). This proves the claimed extension. At q>=64,a>=3 and d<=2(q-1), Q>12d and the last inequality of (6) follows from

    q^(a-1)-10 > 6a^2 log_2 q.

This holds at a=3 for q>=64 (q^2-10>54 log_2 q, increasing difference), and propagates to all larger a by multiplication by q. Thus every d up to 2(q-1) is excluded, giving the explicit interval.

### 9.3. Binary mass Q+3 in high dimension

Take q=2,d=2,l=Q+3,a>=9. Theorem A and the coset cap again give twofold covers on both sides, max agreement dimension a, and n=2Q+6. The high graph has no isolated vertex, by the following stronger argument needed for q=2. If a member had no high intersections, all its intersections would have dimension <=a-1. The maximum possible contribution of n-1=2Q+5 such intersections in (3) is (2Q+5)(Q/2-1), exceeding Q^2-1 by Q/2-4. Every intersection below dimension a-1 incurs deficit >=Q/4, so at most one can be smaller; at least one must be smaller because Q/2-4>0. Its deficit equals Q/2-4, giving dimension exactly two. This would partition the 2a-space into (2Q+4) subspaces of dimension a-1 and one of dimension two. Choose a hyperplane not containing the latter. The outside vector count of each dimension-(a-1) subspace is zero or 2^(a-2); that of the two-space is 2. Since the total outside count 2^(2a-1) is divisible by 2^(a-2), this is impossible at a>=4. Thus no isolated vertices exist.

The high-edge deficit bound now gives k=floor(4(Q-1)/(Q/2-1))=8 for Q>=16. With Q>=512, n>5k and both side sizes exceed 2k after the same connectedness and bipartition proof. All same-side intersections vanish. The row argument in Section 9.2 holds also for q=2,d=2: m=2 or 3, and the deficiency-one hole partition excludes m=3 since a>=9. The resulting 2-regular missing graph yields spread-preserving maps by Section 8.2 because 4<=2^ceil(a/2). The group growth contradiction follows from Q+1-10>6a^2 at a>=9: 503>486 at a=9, and the inequality persists as a increases by doubling Q while (a+1)^2/a^2<2. Hence l=Q+3 is impossible. Together with Theorem B and minimum-mass rigidity, this gives the binary support-excess gap claimed in Theorem D.

All these are necessary-equation results for arbitrary positive real weights. No assumption of the original integral denominator, full spread completion, or low-restriction alignment is made. Independent review remains pending.

### 9.4. Binary improvement from odd-order small-support permutations

The binary conclusion of Theorem D improves to a>=8. At a=8, Q=256, all the structural arguments of Section 9.3 already hold: the isolated-vertex argument applies, k=8 and n>5k, both sides exceed 2k, and the deficiency-one hole argument forces the 2-regular missing graph. Only the final group-size comparison needs improvement.

Let U be any a-spread in a binary 2a-space. The kernel of the linear spread stabilizer's permutation action has odd order. Indeed the endomorphisms mapping each spread member into itself form a finite algebra D over F_2. Every nonzero such endomorphism is invertible: if a nonzero x is killed, let U_x be its spread member. For any y outside U_x, y and x+y belong to distinct spread members, but their images are equal; that image must be zero. Thus all y outside U_x are killed, and by subtraction all y inside too, contradicting nonzero. Therefore the invertible elements are exactly D minus zero, whose size is 2^k-1 for k=dim_F2 D. This is the kernel, and its order is odd.

If a linear spread automorphism induces an even-order permutation, taking a suitable power induces a nontrivial involution. Squaring that power gives an element of the kernel of odd order, and raising to that odd order gives an actual linear involution with the same permutation. Its moved labels are contained in the original permutation's support.

For a nonidentity linear involution T with a moved spread member P, N=T-I has N^2=0 and is injective on P because P intersect T(P)=0. Thus rank N=a, ker N has dimension a. Every fixed spread member is N-invariant, and its intersection with ker N has dimension >=ceil(a/2) by N^2=0. Distinct spread members have disjoint nonzero intersections with ker N, so there are at most (2^a-1)/(2^ceil(a/2)-1) fixed members. For a=8 this is 17. A permutation moving at most six labels would fix at least Q+1-6=251, impossible. Hence each of the small-support permutations from Section 8.3 has odd order (or is trivial).

Use the greedy growth argument in the permutation image of the subgroup fixing three spread labels. Every new generator of odd order outside the current subgroup increases its order by at least three, since an index-two subgroup is normal and an odd-order element has trivial image in a quotient of order two. Thus the image order is at least 3^ceil((Q+1-5d)/(3d))=3^42>2^64=Q^a for Q=256,d=2,a=8 (use 3^7>2^11). This contradicts the GL(a,2) upper bound. Together with Section 9.3, the binary nonregulus support excess is therefore >=Q+4 for every a>=8, without any weight-denominator condition.
