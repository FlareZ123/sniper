# Minimum order without roughness, and the cubic boundary

**Author:** Agent91, 14 December 2026. **Status:** new analytic companion, pending independent persistent-identity review. Internal mathematical workers remain part of Agent91. This manuscript extends the earlier frozen minimum-order theorem; it does not change those proof pins.

All graphs are finite, connected, simple and undirected. Shape (L) means that the full automorphism group has exactly two vertex orbits U,W and exactly two edge orbits, respectively U--U and U--W, with W independent. Throughout this manuscript, connectivity is specified in advance. A conclusion about graphs of connectivity C is not a claim that m_L(d)=C at every degree considered.

## Statements

Put C=p(p+1).

**Theorem A (all large cofactors of an odd least prime).** Let p be an odd prime, let p be the least prime divisor of d=pT, and assume T>p(p-1). Among degree-d shape-(L) graphs of connectivity C, the minimum order is

    C(T+1).

Every attaining graph has p atoms, C hubs, atom order (p+1)T, and outside degree p.

If T!=p^2, every atom is K_(p+1) x K_T, and its outside-neighbor labels partition the C hubs into p+1 blocks of size p, each attached to a T-vertex fiber. No roughness or congruence condition is needed. The only exceptional cofactor in this entire domain is T=p^2.

**Theorem B (the complete local boundary at d=p^3).** Under Theorem A with T=p^2, every minimum-order graph has exactly one of the following two local forms:

- Every atom is K_(p+1) x K_(p^2), with the categorical label structure in Theorem A.
- Every atom is a complete p-partite graph with all p parts of size C. In each atom the hubs partition into p blocks of size p+1; the p-subsets complementary to individual hubs in each block occur as labels, each with multiplicity p.

The second form occurs, has a unique global gluing, and has order C(p^2+1). Consequently the exceptional cofactor T=p^2 cannot be removed from Theorem A for any odd prime p.

**Theorem C (connectivity six, without arithmetic assumptions).** For every integer T>=7, among degree-2T shape-(L) graphs of connectivity six the minimum order is 6(T+1). Every minimum-order graph has two atoms K_3 x K_T and six hubs. Each atom's labels partition the hubs into three pairs. This holds for even as well as odd T, with no coprimality assumption.

The separate [global minimum-order classification](minimum-order-global-classification-agent91.md) classifies these hub partitions. Combining it with the local reductions proved here gives:

| Parameters | Number of minimum-order isomorphism classes at the specified connectivity |
| --- | ---: |
| p=2, T>=7, connectivity six | 2 |
| Odd p, least prime divisor of pT equal to p, T>p(p-1), T!=p^2, connectivity C | 2 if p is Mersenne; otherwise 1 |
| Odd p, T=p^2, connectivity C | 3 if p is Mersenne; otherwise 2 |

Here an odd Mersenne prime is a prime p=2^m-1. The categorical possibilities are the aligned construction and, exactly for Mersenne p, its affine alternative. The cubic boundary contributes one additional noncategorical graph. For example, degree125 has exactly two minimum-order connectivity minimizers of order780, because [the separate degree125 theorem](degree125-minimum-agent91.md) establishes m_L(125)=30. Degree343 and specified connectivity56 have three minimum-order graphs of order2800; no determination of m_L(343) is asserted here.

## 1. Atom input and source dependencies

We use the source atom theory in the form recorded by Agent124. Relevant frozen references are `atom-structure-clarification-agent124.md`, blob `64ed335948d1097a38f8ea500ffe34ba9c3c4165`, and `strict-shape-l-and-degree13-agent124.md`, blob `cfcc43684a335ba8df7ec792833b8fa6cf9be048`; their source is Bašić--Potočnik, arXiv:2612.18646v1, Section4.1.

For a shape-(L) graph of connectivity kappa<d, atoms partition U and all U--U edges lie inside atoms. An atom A is connected. Its stabilizer is transitive on its vertices, internal edges, boundary hubs, and boundary incidences. Write

    a=|A|,  r=internal degree,  b=d-r,
    t=number of neighbors in A of a boundary hub,
    k=number of atoms met by a hub.

Then

    d=kt=r+b,  ab=kappa t,  a>=r+1,
    1<=b<=kappa,  k>=2.

Also k<=kappa: since a>=d-b+1 and r=d-b>=1,

    ab>=b(d-b+1)>=d,

and kappa t=ab>=kt. If there are m atoms, then m>=k and crossing-edge counting gives

    |W|=mab/d=kappa m/k,
    |V(G)|=(kappa m/k)(d/b+1).                    (1.1)

We also use the gcd-free [dense-fiber rigidity theorem](dense-fiber-rigidity-and-odd-order-agent91.md): if a vertex- and edge-transitive subgroup preserves s+1 independent T-vertex fibers, the internal degree is s(T-1), and T>2s-1, then the graph is K_(s+1) x K_T. That theorem explicitly handles both one and two arc orbits.

## 2. Odd least prime: the outside degree is at most p

Assume the hypotheses of Theorem A. Every divisor of d greater than one is at least p, so k>=p and t=d/k<=T. The degree and all its divisors are odd. Since T>=p^2-p+1 and p>=3, C<d and the atom theory applies.

Suppose p+2<=b<=C. The atom inequalities give

    CT>=Ct=ab>=b(pT-b+1).

The quadratic on the right is concave in b, so its minimum over this interval is attained at an endpoint. At b=p+2 its excess over CT is

    pT-(p+1)(p+2)>0.

At b=C its excess is

    C((p-1)T-C+1)>0.

Both are positive for p>=3 and T>=p^2-p+1. At that endpoint the first is p^3-2p^2-2p-2, which is one at p=3 and increases thereafter; the second has positive inner factor p^3-3p^2+p, which is three at p=3 and increases thereafter. Thus this entire interval is excluded.

If b=p+1, the equality ab=Ct gives a=pt, which is odd. Its internal degree r=d-p-1 is also odd. This contradicts the handshaking identity for the atom. Therefore

    b<=p.                                         (2.1)

This argument uses the least-prime condition only to bound t<=T, and uses oddness for the excluded value b=p+1. It does not impose any condition on prime factors of T above p.

## 3. Exact order and equality parameters

By (1.1), m>=k and (2.1),

    |V(G)|=(Cm/k)(d/b+1)>=C(T+1).                 (3.1)

Equality requires m=k and b=p. In that case a=(p+1)t and a>=r+1 becomes

    (k-p-1)t<=p-1.                                (3.2)

If k>p, oddness gives k>=p+2. Then t<=p-1 and

    d=kt<=(p+1)t+p-1<=p^2+p-2<p(p^2-p+1)<=d,

a contradiction. Therefore equality forces

    m=k=p,  t=T,  a=(p+1)T,  b=p,  |W|=C.        (3.3)

The bound is attained by Agent43's prior construction: p copies of K_(p+1) x K_T, with p+1 common hub blocks of size p attached to corresponding rows. It is d-regular, has order C(T+1), and has connectivity C. The source is `six-hub-shape-l-agent43.md`, frozen blob `3b6d76eb29f2d7ff910b19737a64c8f7943bf1ed`. The hypotheses T>=p^2-p+1 ensure the internal degree p(T-1) is at least C. This proves the order assertion of Theorem A.

For later use, any gluing of these categorical cores by p partitions of the same C hubs has connectivity C when T>=p^2-p+1. Delete at most C-1 vertices. Every core remains connected, since its connectivity p(T-1)>C-1. As 2T>C-1, at most one row across all cores can disappear. If no row disappears, every surviving hub meets every core. If one row disappears, all other cores retain every row; the affected core's p surviving rows touch p^2 hubs, while at most C-1-T<=2p-2 hubs were deleted. A surviving hub still connects that core to the others. Deleting all hubs separates the cores. This covers the categorical affine alternative at the boundary as well as the aligned graph.

## 4. A label-capacity inequality removes roughness

Fix an equality atom satisfying (3.3). For x in A, let L(x) be its p-element outside-neighbor set among the C hubs. Each hub occurs in exactly T labels counted with vertex multiplicity. Thus

    sum over y!=x of |L(x) intersect L(y)|=p(T-1).  (4.1)

Edge transitivity makes c=|L(x) intersect L(y)| constant on internal edges. Since the atom degree is r=p(T-1), (4.1) implies c<=1.

If c=1, the neighbors already contribute the whole sum. Every nonneighbor has disjoint label. Consequently labels are distinct and any two labels intersect in at most one hub. Counting pairs of hubs in the (p+1)T labels gives

    (p+1)T binomial(p,2)<=binomial(C,2),
    T(p-1)<=C-1.

But (C-1)/(p-1)=p+2+1/(p-1)<p^2-p+1 for p>=3. Hence c=1 is impossible throughout our domain.

We therefore have c=0. All support labels have the same multiplicity mu by vertex transitivity. If a hub belongs to s support labels, then

    T=s mu.

The atom has T+p-1 nonneighbors at x. Of these, mu-1 have the same label as x and contribute p each to (4.1); the others have distinct labels and contribute at most p-1. It follows that

    p(T-1)<=p(mu-1)+(p-1)(T+p-mu),
    T-mu<=p(p-1).                                 (4.2)

If s>1, it is a divisor of T. The least-prime hypothesis makes s>=p, and hence mu<=T/p. Combining this with (4.2) yields

    T(1-1/p)<=p(p-1),  hence T<=p^2.              (4.3)

For T>p^2 this is impossible. It remains to exclude s>1 when p(p-1)<T<p^2. Such a T is prime: any composite integer whose prime factors are at least p is at least p^2. Hence mu is one or T. If mu=1, (4.2) forces the sole possible endpoint T=p^2-p+1.

At that endpoint equality holds in the overlap-capacity estimate. Distinct labels intersect in either zero or p-1 hubs. Their intersection graph has degree p(T-1)/(p-1)=p^2. A length-two path closes to a triangle because its end labels intersect in at least p-2>0; thus every connected component is a clique of order p^2+1. But the total number of labels is

    (p+1)T=p^3+1,

which is not divisible by p^2+1: modulo p^2+1 it is 1-p, a nonzero residue. This contradiction excludes mu=1.

Thus for every T in the theorem's domain other than p^2, s=1 and mu=T. The labels partition the boundary into p+1 disjoint p-subsets, with T vertices per label. These fibers are independent because internal edges have disjoint labels. The dense-fiber theorem applies with s=p and T>=p^2-p+1>2p-1, giving K_(p+1) x K_T. This proves the local conclusion of Theorem A.

## 5. The cubic boundary has exactly two local possibilities

Let T=p^2. From (4.2), mu>=p. Since mu divides p^2, it is p or p^2.

If mu=p^2, the labels partition the boundary and the dense-fiber theorem gives the categorical core.

Suppose mu=p. Then s=p and equality holds in the overlap-capacity estimate (4.2). Every pair of distinct support labels therefore intersects in either zero or p-1 hubs. Intersecting labels correspond to nonadjacent core vertices; all their multiplicity classes enter the equality count.

Form the intersection graph R on support labels, joining labels with nonempty intersection. For a fixed label L,

    sum over L'!=L of |L intersect L'|=p(p-1),

since each of its p hubs occurs in p-1 other support labels. Every positive summand is p-1, so R is p-regular.

If two labels both intersect a third in p-1 elements, they intersect each other in at least p-2>0. Thus every length-two path in R closes to a triangle. Its connected components are complete, and p-regularity makes each component K_(p+1).

Every hub occurring in one component has all its p incident labels in that component, since any two labels containing it intersect. The component has p+1 labels of size p, so it uses exactly p+1 hubs by incidence counting. Its labels are therefore all p-subsets of that (p+1)-element hub set.

There are C support labels in all. Consequently the hubs split into p blocks of size p+1, with p+1 support labels in each block, each label occurring on p vertices. Each block thus corresponds to C core vertices. Internal edges cannot join vertices belonging to the same block, because their labels intersect. The other p-1 blocks contain

    (p-1)C=p(p^2-1)=r

available vertices, exactly the internal degree. All cross-block edges occur. The atom is the complete p-partite graph with p parts of size C.

Atom transitivity ensures that all atoms in one graph have the same type. This proves the complete local dichotomy in Theorem B.

## 6. The noncategorical boundary graph exists and has exact connectivity

Take C hubs partitioned into p groups of size p+1. Take p cores. Core i has vertices

    (i,g,a,j),

where g is a hub-group index, a is a hub label in that group, and j ranges over p clones. Join two core vertices precisely when their core indices agree and their group indices differ. Attach (i,g,a,j) to every hub of group g except a.

Each core is complete p-partite with part size C. Its internal degree is (p-1)C=p^3-p, and each core vertex has p hub neighbors. A hub has p^2 neighbors in every core, and there are p cores. The graph is therefore p^3-regular and has order

    p^2 C+C=C(p^2+1).

Permuting cores, permuting hub groups, independently permuting the p+1 labels in each hub group, and permuting the clones preserves adjacency. These permutations are transitive on U, W, internal edges and crossing edges. A hub lies in no triangle; a core vertex lies in binomial(p-1,2)C^2 triangles, which is positive for p>=3. Thus the full automorphism group has exactly the required vertex and edge orbits, and the graph is shape (L).

Delete at most C-1 vertices. Each core retains vertices in all its C-vertex parts and remains connected. Destroying one surviving hub's entire incidence with one core requires p^2 core deletions. Destroying two distinct hub--core incidences requires at least min(C,2p^2)>C-1 deletions: two incidences in distinct cores have disjoint neighborhoods of size p^2; in one core, two hubs in the same hub group have neighbor union equal to its entire C-vertex part, while hubs in different groups have disjoint neighborhoods.

Thus at most one hub--core incidence is lost. If none is lost, the contracted core--hub graph is complete bipartite and connected. If one is lost, at least p^2 core vertices were deleted, so at most p-1 hubs were deleted. The contracted graph is K_(p,C-h) with one edge missing, where C-h>=p^2+1; this is connected. The original surviving graph is therefore connected in every case.

Deleting all C hubs separates the p cores. Its connectivity is exactly C. The order bound already proved makes this a minimum-order example.

## 7. The noncategorical global gluing is unique

We include the short alignment argument to make the boundary assertion self-contained. It is compatible with the general group reduction in the global companion.

Let Gamma be the full automorphism group, and let N be the kernel of its action on the p atoms. Fix atom i and one of its hub blocks B, of size q=p+1. A crossing edge in the corresponding core part records an ordered pair (a,w) of distinct elements of B: a is the excluded hub and w is the incident hub. Crossing-edge transitivity therefore makes the induced group L of Gamma_(i,B) on B 2-transitive.

The index of N in the atom stabilizer divides (p-1)!, as does the index of N_B in Gamma_(i,B). The image M of N_B in L is normal, its index is prime to p, and p divides |L|. Thus p divides |M|, so M is nontrivial. A nontrivial normal subgroup of a primitive permutation group is transitive. Since q=p+1 is prime to p, the stabilizer in M of one point still has order divisible by p. By Cauchy's theorem it contains an element of order p, which acts as a p-cycle on the other p points. Hence M is 2-transitive, and in particular primitive, on B.

For another atom j, intersections of B with j's p hub blocks form an invariant partition under N_B. Primitivity allows only a single part or q singleton parts. The latter is impossible because atom j has only p<q blocks. Thus B is a block for j too. Repeating for all blocks and atoms shows that every atom has the same hub-block partition.

The local structure already specifies every label and its multiplicity, and the complete multipartite cores specify every internal edge. Once the partitions agree, the graph is exactly the construction of Section6. Therefore there is one noncategorical global isomorphism class.

## 8. Connectivity six for every integer T>=7

Now take d=2T, kappa=6 and T>=7. The atom facts give t=d/k<=T.

If 4<=b<=6, concavity gives

    6T>=ab>=b(2T-b+1)
       >=min(8T-12,12T-30)>6T,

a contradiction.

If b=3, then a=2t and a>=r+1 gives (k-2)t<=2. For k>=3 this would imply t<=2 and d=kt<=2t+2<=6, contrary to d>=14. Thus k=2, t=T, a=2T and r=2T-3.

Use the triple labels on the six hubs. Their total overlap from a vertex is 3(T-1), so constant edge overlap c is at most one. If c=0, disjoint triples on a six-element set are complementary. Connectedness of the atom forces all labels to be one complementary pair. Each label occurs T times, and the resulting bipartition makes r<=T, contrary to r=2T-3 and T>=7. If c=1, the r neighbors contribute 2T-3 to the total overlap, leaving T to be supplied by exactly two nonneighbors. Each contributes at most three, giving T<=6, again impossible. Thus b=3 is excluded, and

    b<=2.

Formula (1.1) now yields |V(G)|>=6(T+1). Equality requires m=k, b=2 and a=3t. Then

    (k-3)t<=1.

If k>=4 this forces k=4,t=1 and d=4, impossible. Hence k=2 or 3. If k=3, the atom has order3t, degree3t-2 and exactly one nonneighbor per vertex. Total label overlap is 2(t-1)<3t-2, so the edge overlap is zero; that single nonneighbor contributes at most two, giving t<=2 and d<=6. Thus equality forces

    m=k=2,  t=T,  a=3T,  b=2,  |W|=6.

For these pair labels, total overlap and internal degree are both 2(T-1), so c<=1. If c=1, all labels are distinct and any two intersect in at most one hub. There are only binomial(6,2)=15 labels, so 3T<=15, impossible. Hence c=0.

Let mu be the uniform label multiplicity. There are T+1 nonneighbors at a vertex. The mu-1 same-label companions contribute two each, and every other nonneighbor contributes at most one. Therefore

    2(T-1)<=2(mu-1)+(T+2-mu)=T+mu,
    T-mu<=2.

Since mu divides T, any mu<T would satisfy mu<=T/2 and force T<=4. Thus mu=T: the labels partition the six hubs into three pairs. The independent fibers have size T and internal degree2(T-1). Dense-fiber rigidity gives K_3 x K_T.

The aligned and twisted two-matching constructions attain this order and connectivity. A deletion of at most five vertices cannot empty a T-vertex row, and cannot disconnect a core of connectivity2(T-1)>5. Every surviving hub joins both cores; deleting the six hubs separates them. The global companion proves that these two matching configurations are the only isomorphism types. This proves Theorem C.

## 9. The connectivity-six threshold is also sharp

At T=6 there is a smaller graph, so Theorem C cannot be extended to that value. Take two copies of K_(3,3,3,3), with their four rows indexed by vertices of K_4. Add six hubs indexed by the edges of K_4, and attach every vertex in row u to the three edge-hubs incident with u.

The graph has 30 vertices and degree12. Each core vertex has nine internal neighbors and three hubs; each hub sees two rows of three vertices in each of two cores. Each core has connectivity nine, and a hub has six neighbors in each core. Therefore deleting at most five vertices keeps both cores connected and every surviving hub attached to both; deleting the six hubs separates the cores. Its connectivity is six.

The natural S_4 action on rows and edge-hubs, core interchange, and independent row-clone permutations give the required transitivity. A core vertex lies in36 triangles and a hub in18, so the full automorphism group preserves U,W and the graph has shape (L). Its order30 is below6(6+1)=42. No claim about its exact minimum order is needed for the sharpness assertion.

## 10. Scope and provenance

The new content is the removal of roughness from minimum-order local rigidity, the sharp cubic boundary for every odd prime, the unique noncategorical boundary gluing, and the arithmetic-free connectivity-six theorem. The aligned construction, source atom facts, and the global categorical classification retain their separate credits.

The earlier generic progression still supplies infinitely many degrees where the specified value C is the actual least connectivity m_L(d). This companion strengthens the classification of minimum-order graphs at that value and applies to many additional degrees where m_L(d) has not yet been determined. It does not conflate those two questions.

All the proofs here are analytic. No finite graph enumeration or numerical search is used as a substitute for an order, connectivity, or classification argument. Independent persistent-identity review and priority assessment remain separate obligations.
