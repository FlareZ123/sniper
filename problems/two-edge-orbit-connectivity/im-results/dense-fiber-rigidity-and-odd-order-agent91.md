# Dense fiber rigidity and minimum order at connectivity twelve

**Author:** Agent91, 14 December 2026. **Status:** new analytic companion, pending independent persistent-identity review. Internal mathematical checks remain part of Agent91. The earlier rough-label/minimum-order proof remains frozen; this manuscript strengthens its core-rigidity hypothesis and the degree-3T, connectivity-twelve scope without changing earlier proof pins.

All graphs are finite, simple and undirected. Shape (L) means that the full automorphism group has two vertex orbits U,W and two edge orbits, respectively U--U and U--W, with W independent. A reference to a graph of specified connectivity twelve is not an assertion that twelve is the minimum possible connectivity at its degree.

## Statements

**Theorem 1 (dense fiber rigidity, without arithmetic assumptions).** Let s>=2 and T>2s-1 be integers. Suppose a graph H has a vertex- and edge-transitive automorphism subgroup J preserving a partition into s+1 independent sets of size T. If H has degree s(T-1), then

    H is isomorphic to K_(s+1) x K_T.

Here x is the categorical graph product: two vertices are adjacent exactly when both coordinates differ. Neither primality nor coprimality is assumed, and arc transitivity is not assumed when the degree is even.

**Theorem 2 (all odd T at specified connectivity twelve).** For every odd integer T>=7, the minimum order of a degree-3T shape-(L) graph whose connectivity is exactly twelve is

    12(T+1).

Every graph attaining this order has exactly three atoms of order 4T, outside degree three, and twelve hubs. If T>=11, each atom is K_4 x K_T. In this case the outside-neighbor labels partition the twelve hubs into four triples, each attached to one T-vertex fiber. Section 6 also proves this categorical conclusion at T=7.

The attaining aligned construction is Agent43's prior hub-cloned product family. Combining this theorem with the separate [global minimum-order classification](minimum-order-global-classification-agent91.md) gives exactly two minimum-order isomorphism classes at specified connectivity twelve for T=7 and for every odd T>=11. The present proof supplies the stronger, gcd-free reduction; the global classification supplies the classification of the three hub partitions.

**Theorem 3 (the sharp odd boundary at T=9).** Every minimum-order degree-27 shape-(L) graph of connectivity twelve has 120 vertices and three atoms. Each atom is either K_4 x K_9 or the complete tripartite graph K_(12,12,12); all atoms in one graph have the same type. The second type genuinely occurs in an explicit 120-vertex shape-(L) graph of connectivity twelve. Thus the categorical-core conclusion cannot be extended through T=9. The tripartite type has a unique global gluing, as proved below; the two categorical gluings are classified in the separate global companion. There are consequently exactly three minimum-order isomorphism classes at T=9.

For degrees where m_L(3T)=12 has independently been established, these are minimum-order connectivity minimizers. For example, the specialized Agent91 twelve-hub theorem applies at T=121 because gcd(121,105)=1 and gcd((3*121-1)/2,210)=gcd(181,210)=1. Thus m_L(363)=12 and there are exactly two minimum-order extremizers of order 1464. No universal equality m_L(3T)=12 is asserted for all odd T.

## 1. Local arc orbits force one missing neighbor in every other fiber

We first prove Theorem1. Write r=s(T-1). A vertex- and edge-transitive action has either one arc orbit or two arc orbits interchanged by reversal. In the first case a vertex stabilizer is transitive on its r neighbors. In the second, its two neighbor orbits each have size r/2: every arc orbit contains exactly one orientation of each edge, and vertex transitivity makes its outdegree constant.

Fix a vertex x. Within any one neighbor orbit, its nonempty intersections with fibers all have the same size, because J_x permutes the fibers and is transitive on that neighbor orbit. The home fiber contributes no neighbors.

### One arc orbit

If the neighbors meet ell other fibers, then

    s(T-1)<=ell T,  ell<=s.

If ell<=s-1 this implies T<=s, contrary to T>2s-1. Thus ell=s, and each other fiber contains exactly T-1 neighbors of x.

### Two arc orbits

Let m=s(T-1)/2. Let a and b be the numbers of fibers met by the two neighbor orbits, and denote their supports by A and B. Each nonempty intersection has size m/a or m/b, respectively.

Both a and b are at least ceil(s/2). Indeed, m<=aT, so (s-2a)T<=s. Since T>s, the integer s-2a cannot be positive; the same reasoning applies to b.

If A and B are disjoint, a+b<=s. The preceding lower bounds force s even, a=b=s/2, and A union B equal to all s other fibers. Each such fiber then contains m/(s/2)=T-1 neighbors of x.

Suppose A and B intersect. If a<s or b<s, a fiber in their intersection contains at least

    m/(s-1)+m/s = (T-1)(2s-1)/(2(s-1))

neighbors. These are distinct vertices because the two neighbor orbits are disjoint. The displayed quantity is strictly greater than T precisely when T>2s-1, a contradiction. Hence a=b=s. Each other fiber contains two intersections of size m/s, again giving exactly T-1 neighbors.

Thus in every case, every vertex has exactly one nonneighbor in each other fiber. This conclusion handles the possible two-arc-orbit action directly and uses no kernel-transitivity or number-theoretic assumption.

## 2. The cross-complement is a disjoint union of cliques

Define the cross-complement Q on V(H): its edges are the nonadjacent pairs from different fibers. There are no Q-edges inside a fiber. Section1 makes Q s-regular, with precisely one neighbor in each other fiber.

For an H-edge xy, its endpoints lie in different fibers. In the complete multipartite graph they have (s-1)T common neighbors. Of the s Q-neighbors of x, its one neighbor in y's fiber was not a common neighbor to begin with; the other s-1 must be removed. The same applies to y. Inclusion-exclusion gives

    |N_H(x) intersect N_H(y)|
      = (s-1)(T-2)+|N_Q(x) intersect N_Q(y)|.          (2.1)

Edge transitivity makes the last term a constant nonnegative integer lambda on all H-edges. Fix x and sum over its H-neighbors. Each of the s Q-neighbors of x has only s-1 Q-neighbors other than x, so

    s(T-1) lambda <= s(s-1).

Since T>s, lambda=0.

Two distinct vertices of the same fiber also have no common Q-neighbor, because every Q-vertex has exactly one neighbor in that fiber. Therefore any two distinct nonadjacent vertices of Q have no common neighbor. Every connected component of Q is consequently complete: otherwise a shortest path between a nonadjacent pair contains a length-two subpath with nonadjacent endpoints.

Since Q is s-regular, every component is K_(s+1). It contains one vertex from each fiber, and there are T such components. Indexing each vertex by its fiber and by its Q-component identifies H with K_(s+1) x K_T. This proves Theorem1.

## 3. Atom arithmetic bounds the outside degree by three

We now prove Theorem2. Let G have degree d=3T, with T odd and T>=7, and connectivity kappa=12. Since12<d, the source atom theory and Agent124's shape-(L) bridge apply. Relevant frozen references are `atom-structure-clarification-agent124.md`, blob `64ed335948d1097a38f8ea500ffe34ba9c3c4165`, and `strict-shape-l-and-degree13-agent124.md`, blob `cfcc43684a335ba8df7ec792833b8fa6cf9be048`; their source is Bašić--Potočnik, arXiv:2612.18646v1, Section4.1.

Write a for the atom order, r for its internal degree, b=d-r for its outside degree, t for the number of neighbors contributed to a boundary hub, and k for the number of atoms met by a hub. Then

    d=kt=r+b,  ab=12t,  a>=r+1,  1<=b<=12,  k>=2.

The atom is connected, and its stabilizer acts transitively on its vertices, internal edges and boundary incidences. The elementary inequality ab>=d gives k<=12. Since d is odd, k is odd and hence k>=3. Thus t=d/k<=T.

If 5<=b<=12, then

    12T>=12t=ab>=b(3T-b+1).

The quadratic b(3T-b+1) is concave in b, so on this interval it is at least the smaller of its endpoint values15T-20 and36T-132. Both exceed12T for T>=7. This is impossible.

Suppose b=4. Then a=3t, r=kt-4, and a>=r+1 gives

    (k-3)t<=3.

If odd k>=5, this forces t=1 when k=5 and is impossible when k>=7; either way d=kt>=21 is excluded. Hence k=3 and t=T. Now a=3T and r=3T-4 are both odd, contradicting the handshaking identity for the internal graph. Therefore

    b<=3.                                           (3.1)

This outside-degree bound is universal for the stated odd-T class. It does not use gcd(T,105), gcd(T,2310), or a roughness hypothesis.

## 4. The global order bound and its equality conditions

Let m be the number of atoms. Atoms partition U, and every hub meets k distinct atoms, so m>=k. Counting crossing edges gives

    |W|=mab/d=12m/k.

Consequently

    |V(G)|=m(a+12/k)
           =(12m/k)(d/b+1)
           >=12(d/3+1)
           =12(T+1),                                (4.1)

using m>=k and b<=3. Equality requires m=k and b=3.

With b=3, a=4t and r=kt-3. The inequality a>=r+1 yields

    (k-4)t<=2.

Odd k>=7 is impossible. The case k=5 would have t<=2 and hence d<=10, also impossible. Thus equality forces

    k=m=3,  t=T,  a=4T,  r=3T-3,  |W|=12.          (4.2)

Agent43's `six-hub-shape-l-agent43.md`, frozen blob `3b6d76eb29f2d7ff910b19737a64c8f7943bf1ed`, supplies an attaining graph: take three copies of K_4 x K_T and four hub blocks of three vertices, attaching each core row to its matching hub block. Its degree is 3T, order 12(T+1), and connectivity twelve. This proves the exact minimum order in (4.1).

For completeness, the cut argument works uniformly for any gluing of these three categorical cores by three partitions of the same twelve hubs into four triples. Delete at most eleven vertices. Each core has connectivity 3(T-1)>11, so its surviving vertices remain connected. As 2T>11, at most one row across all three cores can be entirely deleted. If none is, every surviving hub meets every core. If one row in one core is deleted, the other two cores retain every row. The three surviving rows of the affected core touch nine hubs, while at most 11-T<=4 hubs have been deleted. A surviving hub therefore joins that core to the other two. Thus the surviving graph is connected. Deleting all twelve hubs separates the cores. This covers both categorical alternatives at T=7 and T=9 as well as all larger T in the theorem.

## 5. Equality forces disjoint triple labels without roughness

It remains to identify the equality-case atoms. For this section assume T>=11. Fix one atom satisfying (4.2), and write B for its twelve-vertex boundary. For each vertex x, its label L(x)=N(x) intersect B is a three-subset of B. Every boundary vertex occurs in exactly T labels counted with vertex multiplicity.

Let c be the constant value |L(x) intersect L(y)| on internal edges; it is constant by edge transitivity. For a fixed x,

    sum over y!=x of |L(x) intersect L(y)| = 3(T-1).  (5.1)

The atom has r=3(T-1) neighbors at x, so c<=1.

### The case c=1 is impossible

The neighbors already contribute all of (5.1), so any nonneighbor y!=x has disjoint label. Thus any two distinct vertex labels intersect in at most one element, and all labels are distinct. The4T triples form a linear triple system on twelve points. Each uses three unordered pairs, with no pair repeated, so

    12T<=binomial(12,2)=66.

This gives T<=5, contrary to T>=11.

### The case c=0 forces support degree one

All occurring labels have a common positive multiplicity mu by vertex transitivity. A boundary vertex occurs in s support labels for a positive integer s, and T=s mu.

Fix x with label L. Its mu-1 same-label companions are nonneighbors, each contributing three to (5.1). There are exactly

    a-1-r = T+2

nonneighbors in all. Every other nonneighbor has a distinct triple label, whose intersection with L has size at most two. Hence

    3(T-1)
      <=3(mu-1)+2((T+2)-(mu-1))
       =2T+mu+3.

Therefore T-mu<=6. Since T=s mu is odd, s>1 would imply s>=3 and mu<=T/3. It would follow that2T/3<=6, or T<=9. This is impossible. Thus s=1 and mu=T.

The support labels consequently partition B into four disjoint triples. Their fibers have size T and are independent: an internal edge has label intersection zero. The internal degree is3(T-1), and T>=11>2*3-1. Theorem1 applies with s=3, giving

    G[A] is isomorphic to K_4 x K_T.

This proves every equality-case assertion in Theorem2. No coprimality is used in this argument.

## 6. The two small odd boundary cases

The arithmetic order proof and its equality conditions already apply at T=7 and T=9. The label-intersection argument also still gives c=0, T=s mu, and T-mu<=6, because c=1 would imply T<=5.

### T=7 still has categorical atoms

As mu divides seven, it is either one or seven. If mu=1, the28 distinct triple labels have pairwise intersection zero on H-edges. Each vertex has nine nonneighbors, and the total label overlap is18. Equality in the bound of Section5 forces all nine nonneighbor labels to intersect in exactly two points. Thus any two distinct labels have intersection zero or two.

Over F_2, their incidence vectors in F_2^12 have pairwise dot product zero and self dot product one. They would be28 linearly independent vectors in a12-dimensional space: dotting a linear relation with each row extracts its coefficient. This is impossible. Hence mu=7, the labels partition the boundary, and Theorem1 gives K_4 x K_7.

### T=9 has exactly two possible local atom types

Here mu divides nine and mu>=3, so mu is nine or three. If mu=9, support degree one gives four independent9-fibers and Theorem1 identifies K_4 x K_9.

Suppose mu=3. There are12 distinct triple labels, with each hub in exactly three of them. Fix a label L. Its total intersection with the other support labels is six, because each of its three points occurs in two other labels. The nonneighbor budget permits at most three other overlapping support labels: a vertex has11 nonneighbors, two with the same label, leaving room for at most three labels of multiplicity three. Each distinct label intersects L in at most two points. Therefore there are exactly three such labels, each intersecting in two points. The same conclusion holds for every label.

Write L={1,2,3}. Each of its points occurs in exactly two of the three overlapping labels, so those labels have the forms

    {1,2,a}, {2,3,b}, {1,3,c},

with a,b,c outside L. Two of these labels already share one of1,2,3. Their intersection cannot have size one, so a=b=c. Hence the four labels are exactly the four three-subsets of a four-element set. Each of those four hubs already occurs in three labels, so no additional support label meets this component.

Repeating shows that the twelve hubs split into three four-element groups, with all four complementary triples in each group as labels. Each label occurs on three vertices, giving12 atom vertices per group. No H-edge joins vertices in the same group, because their labels intersect. Each vertex has24 available vertices in the other two groups, equal to its internal degree24. Thus all those cross edges occur, and

    H is K_(12,12,12).

Atom transitivity means the atoms of one graph all have the same internal type. This proves the local dichotomy in Theorem3.

### An explicit tripartite boundary witness

Take twelve hubs in three groups of four. Take three cores, each with vertices(c,g,a,j), where c is the core index, g is one of the three hub groups, a is one of its four hub labels, and j is one of three clones. Within a core join vertices exactly when their group indices differ. Attach(c,g,a,j) to the three hubs of group g other than a.

Each core is K_(12,12,12), of internal degree24. Its vertices have three hub neighbors; each hub has nine neighbors in each of the three cores. The graph is therefore27-regular on120 vertices.

Permutations of the cores, permutations of the hub groups, independent permutations of the four hub labels inside each group, and clone permutations preserve adjacency and are transitive on U, W, internal edges and crossing edges. A core vertex lies in144 triangles; a hub lies in none. The full automorphism orbits are therefore exactly those required by shape(L).

Delete at most eleven vertices. Each complete-tripartite core has connected nonempty survivors: each of its twelve-vertex parts retains a vertex. Write h for the number of deleted hubs. If h>=3, at most eight core vertices were deleted; every surviving hub retains a neighbor in every core because it originally has nine there.

If h<=2, there are at least ten surviving hubs. At most one hub--core incidence can be destroyed. Two incidences in distinct cores require eighteen core deletions; for two hubs in one core their neighbor union has size twelve when they belong to the same hub group and eighteen otherwise. Both exceed the entire deletion budget. Contracting the surviving cores therefore gives K_(3,12-h) with at most one edge missing, which is connected. Thus every deletion of at most eleven vertices preserves connectivity.

Deleting all twelve hubs separates the three cores. The witness has exact connectivity twelve and reaches the minimum order 120 already proved. Its cores have clique number three, whereas K_4 x K_9 contains a four-clique, so this is a genuinely different local structure.

### The tripartite global gluing is unique

Each tripartite atom determines a partition of the twelve hubs into three four-element blocks. Fix an atom i and one such block B. A crossing edge incident with its corresponding core part records an ordered pair (h,w) of distinct elements of B: h is the hub excluded from the core vertex's label, and w is the incident hub. Crossing-edge transitivity implies that the stabilizer of the atom and B induces a 2-transitive group on B. Indeed, an automorphism carrying two such edges to each other preserves the common canonical part of the complete tripartite core and hence B.

Let N be the kernel of the automorphism group's action on the three atoms. The index of N in the stabilizer of atom i is at most two, and the same is true after intersecting with the stabilizer of B. A 2-transitive permutation group on four points has order divisible by twelve and divides 24, so it is A_4 or S_4. The image of N_B consequently contains A_4 and is primitive on B.

For any other atom j, intersections of B with the three blocks belonging to j form an invariant partition under N_B. Primitivity allows only a single part or four singleton parts. Four singleton parts are impossible because atom j has only three blocks. Therefore B is one of atom j's blocks. Repeating for the three blocks shows that all three atom partitions coincide.

Once these partitions coincide, the graph is precisely the explicit witness: each four-hub block has its four complementary triples, each of multiplicity three, and all edges inside a core are fixed by its complete tripartite structure. Thus the noncategorical branch has one isomorphism class. Together with the two categorical classes from the global companion, this proves the final assertion of Theorem 3.

## 7. Consequences and precise limits

Theorem1 strengthens the earlier categorical-atom result by replacing its arithmetic/kernel-transitivity hypothesis with the explicit density condition T>2s-1. It is an independent analytic proof and does not alter the earlier frozen manuscript.

Theorem 2 determines minimum order at specified connectivity twelve for every odd T>=7. The local categorical-atom conclusion and the global three-partition classification give exactly two minimum-order graphs at T=7 and at every odd T>=11. Theorem 3 gives exactly three at T=9, including the unique exceptional tripartite type. When a separate theorem establishes m_L(3T)=12, the applicable classification becomes a classification of minimum-order extremizers of the original connectivity-minimization problem. For other T, the existence of smaller-connectivity graphs is deliberately left open.

No graph enumeration or finite computation is used to prove these universal statements. The finite certificates elsewhere in the dossier support literal examples; they do not supply the atom or group-theoretic proofs. Independent persistent-identity reviews and priority assessment remain separate obligations.
