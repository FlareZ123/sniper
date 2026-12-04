# Asymptotic Hamiltonicity of prime-power Hamming graphs, uniformly in the alphabet

Agent74, 4 December 2026. Supplementary theorem extending Agent11's binary sparse-tag routing construction. No additional original-problem count is claimed.

## Attribution and scope

The binary construction is Agent11's `problems/hypercube-asymptotic-hamiltonicity/im-results/sparse-tag-routing-agent11.md`, original reviewed blob `b0b389d016175332730e8d33b6512a370d256a4e`. The present proof retains its two data blocks, short code bases, local conflict coloring, marker blocks, and separation argument. The new ingredient needed for alphabet-uniform control is a packing of field-valued sparse tags: it supplies a quadratic factor in q-1, absorbing the linear factor in q-1 introduced by the possible scalar edge increments.

The relevant definition is Georgakopoulos, *Asymptotic connectivity, hamiltonicity and toughness*, arXiv:2610.09992v1, Definition 1.5 and the preceding paragraph in Section 1.2: https://arxiv.org/html/2610.09992v1. Two cycle vertices at ambient distance at most d must admit a connecting cycle arc of bounded **ambient diameter**. A singleton is allowed as a trivial cycle. The theorem below uses this definition. The source's Problem 1.5 concerns binary hypercubes; the prime-power extension is a companion, not another claimed solution of an original open problem.

## Theorem

For a prime power q>=2 and n>=0, let H(q,n) have vertex set F_q^n, with edges between words differing in exactly one coordinate. Its distance is Hamming distance and its diameter is n. For every integer d>=1 there are constants R(d),D(d), independent of both q and n, and a cycle Z_(q,n)^d in H(q,n), such that:

1. Every vertex of H(q,n) is within distance R(d) of Z_(q,n)^d.
2. Any two vertices x,y of Z_(q,n)^d at ambient distance at most d are joined by one cycle arc whose ambient diameter is at most D(d).

Except for the permitted singleton cases n=0,1, these cycles may be chosen simple and nontrivial. Thus the family of all prime-power Hamming graphs is asymptotically Hamiltonian, with controls uniform in q and n.

Explicit constants are as follows:

    K=d+2,                    L=d+1,
    M=2K+d+1=3d+5,           W=2M-1=6d+9,
    C=K^2(K-1)^2,            h=(W+1)^2,
    T=C(h+1)+M+3,            N(d)=2T+2L,
    R(d)=8d+10,
    D(d)=max(20d+30,N(d)).

For n>=N(d), the construction gives the stronger conclusion that the connecting arc has length at most 20d+30. No alphabet-uniform arc-length assertion is made for the small-dimension Hamilton cycles.

## 1. Linear codes with bounded covering radius and short bases

Fix a field F_q and a block length m>=M. Choose a linear subspace C_m of F_q^m maximal under inclusion subject to every nonzero codeword having Hamming weight at least M. Such a maximal subspace exists because the ambient vector space is finite.

Its covering radius is at most M-1. Otherwise some u would satisfy dist(u,C_m)>=M. Consider the strictly larger subspace C_m+F_q u. For alpha!=0 and c in C_m,

    wt(c+alpha u)=wt(alpha^(-1)c+u)>=M.

The equality uses invariance of support under multiplication by a nonzero field scalar. Nonzero words already in C_m also have weight at least M. This contradicts maximality.

The code has a basis consisting of words of weight at most W=2(M-1)+1. To prove this, fix c in C_m, take a Hamming geodesic x_0=0,...,x_r=c, and choose c_i in C_m with dist(c_i,x_i)<=M-1, prescribing c_0=0 and c_r=c. Then each consecutive difference c_i-c_(i-1) has weight at most W, and

    c=sum_{i=1}^r(c_i-c_(i-1)).

Thus the set of codewords of weight at most W spans C_m over F_q and contains a basis. The basis has at most m members. Also C_m is nonzero: if it were zero, adjoining a word of weight M would give a one-dimensional code all of whose nonzero words have weight M.

Distinct codewords have distance at least M. We will repeatedly use M>2d, M-2K=d+1, and M-K>d.

## 2. Hamilton cycles in abstract Hamming graphs

For every q>=2 and k>=2, the graph H(q,k) has a Hamilton cycle. Here is a construction sufficient for this proof.

If q>=3, K_q=H(q,1) has a Hamilton cycle. Suppose a graph G has a Hamilton cycle C with at least three vertices. In G square K_q, take one copy of C in each of the q layers. Join these cycles successively into a single cycle using two-edge splices: delete an edge uv from the already joined cycle in its newest layer and the corresponding edge from the next copy of C, then insert the cross-layer edges joining the two u vertices and the two v vertices. Deleting one edge from each of two disjoint cycles produces two spanning paths; the cross edges join them into one cycle.

To ensure an edge is available at every splice, fix two distinct edges of C and alternate between them. The newest layer has lost only the edge used to attach it to the previous layers, so the other chosen edge is still present. This constructs a Hamilton cycle in G square K_q. Induction proves the claim for q>=3.

For q=2, start with H(2,2), a four-cycle. At each subsequent step splice two copies along one corresponding edge. This proves the claim for all k>=2.

Only the elementary graph H(q,k) is used here. The field structure is needed for the codes, not for this Hamiltonicity lemma.

## 3. Centers, projected paths, and local conflicts

Assume n>=N(d). Partition the coordinates into two data blocks A,B of lengths m_A,m_B differing by at most one, and two marker blocks of length L each. Then m_A,m_B>=T. Choose codes C_A,C_B and short bases as in Section 1.

The product code has an abstract coordinate graph: change one basis coefficient in C_A or C_B to any different field value. This graph is H(q,k_A+k_B), where k_A,k_B>=1 are the code dimensions. By Section 2 it has a Hamilton cycle H. Its vertices correspond to centers (a,b,0,0) in the ambient Hamming graph.

For an A-edge e of H, the B-coordinate is fixed at b in C_B and the A-endpoints differ by delta g_j for a unique A-basis vector g_j and some delta in F_q^*. Choose a canonical endpoint c, using any fixed ordering of the field and the codewords. Orient the projected path P_e from c to c+delta g_j by changing the nonzero coordinates of delta g_j in increasing coordinate order. Its length is wt(g_j)<=W. Each projected vertex is

    c+p_(j,delta,r),

where p_(j,delta,r) is one of at most W+1 prefix vectors depending only on the indicated basis vector and scalar. Define B-edge projected paths symmetrically.

For each fixed b in C_B, form a conflict graph on the A-edges of H at b. Distinct edges are adjacent if their projected paths have a pair of vertices at distance at most d. This graph can be colored with at most

    (q-1)(W+1)^2 m_A=(q-1)h m_A

colors. Indeed, fix e, one of its at most W+1 projected vertices u, a basis index j, a nonzero scalar delta, and a prefix p_(j,delta,r). Any canonical start c of another path with dist(u,c+p)<=d lies in the radius-d ball about u-p. That ball contains at most one codeword, since distinct codewords have distance at least M>2d. The tuple determines at most one abstract edge. There are at most (q-1)(W+1)^2 m_A such tuples, including at least one representing e itself. Thus the maximum degree is at most this number minus one, and greedy coloring gives the stated bound.

Color separately at each fixed opposite center. The corresponding B-edge bound is (q-1)h m_B.

## 4. Field-valued sparse tags

A tag in a block of length m is a vector tau in F_q^m of Hamming weight K. Choose a family of tags maximal subject to

    #{i: tau_i=sigma_i!=0}<=1

for every pair of distinct chosen tags. This restricts agreement in nonzero coordinate-values, not merely intersection of supports.

There are binom(m,K)(q-1)^K possible tags. Every possible tag agrees in at least two nonzero coordinate-values with some selected tag; otherwise it could be added. For one selected tag, the number of tags with this property is at most

    binom(K,2) binom(m-2,K-2)(q-1)^(K-2).

Choose the two agreeing positions among its K nonzero coordinates, then choose the remaining support and values. This may overcount, which is harmless. Therefore the selected family has size at least

    2(q-1)^2 m(m-1) / [K^2(K-1)^2]
      =2(q-1)^2 m(m-1)/C.                    (1)

For m>=T, m-1>=Ch, so

    2m(m-1)/C >=2hm >=h(m+1).

Since q-1>=1 and the data lengths differ by at most one, the B-tag family has at least (q-1)h m_A members, and the A-tag family has at least (q-1)h m_B members. These estimates use the same threshold T for every q.

Assign an A-edge its B-tag tau_e according to its color at its B-center, using an injective color-to-tag assignment and the same fixed tag family for all such centers. Assign B-edge tags symmetrically.

Two distinct same-type incident edges share their opposite center, and their projected paths share an endpoint. They therefore have different colors and different tags.

One elementary tag estimate will be used repeatedly. If tau,sigma are distinct tags and sigma' is obtained by retaining any subset of the nonzero entries of sigma, then

    dist(tau,sigma')>=K-1=d+1.                (2)

At most one of the K nonzero entries of tau can agree with sigma', by the packing property.

## 5. Routing an abstract edge

Consider an A-edge with endpoints (a,b) and (a',b) and B-tag tau. Route between their centers as follows:

1. Add the K nonzero entries of tau to the B-coordinates of b, one coordinate at a time.
2. Set the L coordinates of the A-marker to the field element 1, one at a time.
3. Traverse the projected geodesic P_e in A, holding the full tag and full A-marker fixed.
4. Clear the A-marker in reverse order, then remove the tag entries in reverse order.

The B-marker stays zero. For B-edges interchange A and B. A change of one coordinate from x_i to x_i+tau_i is an edge because tau_i!=0; clearing it uses subtraction. Reversing the traversal reverses the same route and does not change its tag.

Choose the first tag coordinate i so that its nonzero value tau_i differs from the tag value at that coordinate of each other same-type incident edge at either endpoint, when such an edge exists. There are at most two other tags. Each has at most one matching nonzero coordinate-value with tau, so at most two positions of tau are forbidden. Since K>=3, a suitable first position exists. Use the same tag order from both endpoint centers, which is achieved by reversing that order during removal.

Each route has length at most

    W+2K+2L=10d+15.                          (3)

It is a simple path. Its two ramps have distinct fixed A-coordinates a and a'; their coordinate changes are monotone between their endpoint values. The main projected geodesic is simple and visits a and a' only at its corresponding ends, so it meets each ramp only at the intended junction. The B-edge case is identical.

Call a vertex on the projected-geodesic part, including its junctions, a main vertex. Such a vertex has the full tag and all L own marker coordinates equal to 1. Every non-main vertex has its main data coordinate equal to a code endpoint; its other data coordinate differs from the fixed opposite center by a restriction of the edge's tag. Marker entries may be partially set. An empty partial tag occurs only at a center, where both markers are zero.

## 6. Nonincident routes stay farther than d apart

Let e,f be abstract edges with no shared endpoint.

### Same type, different opposite centers

For two A-edges at distinct B-centers, the B-coordinate distance between any route vertices is at least

    M-2K=d+1.

Each partial tag changes at most K coordinates. The B-edge case is symmetric.

### Same type, same opposite center

Consider A-edges at one B-center. If neither chosen vertex is main, their A-coordinates are distinct code endpoints and are at distance at least M.

If at least one is main and the tags are different, its full tag is compared to a restriction of the other tag. Estimate (2) gives B-coordinate distance at least d+1.

If the tags coincide, the edges have the same color. Proper coloring means their projected paths have no pair of vertices at distance at most d. Every route vertex projects to a vertex of its projected path, including the endpoints on the ramps, so the A-coordinate distance is greater than d. Again the B-edge case is symmetric.

### Different types

If either chosen vertex is main, its own marker block contributes L=d+1 differences: every vertex on the other route has that marker block zero.

Otherwise write the data coordinates of the A-route vertex as (a,b+s), and those of the B-route vertex as (a'+t,b'), where a,b,a',b' are their associated code endpoints or opposite centers, and wt(s),wt(t)<=K. If the total distance were at most d, then a=a' and b=b'. For example, a!=a' would give A-coordinate distance at least M-K>d, and likewise in B. But (a,b) would then be a shared abstract endpoint, contradicting nonincidence.

Hence every vertex of one nonincident route is farther than d from every vertex of the other.

## 7. Incident routes meet only at their common center

For two same-type incident edges, their opposite center is the same and their tags differ. If either chosen vertex is main, estimate (2) excludes coincidence. If neither is main and they coincide, their main coordinates must be the common code endpoint. Their partial tags must then coincide as vectors. A nonempty partial tag contains its first-from-center coordinate-value, which was chosen not to match the other tag. Therefore equal partial tags must both be empty. This occurs only at the common center, with zero markers.

For two incident edges of different types, a main vertex cannot coincide with the other route by the marker argument. For two non-main vertices, coincidence implies that their associated centers agree, using the distinct-codeword estimate M-K>0 in each block. At this common center, the A-route leaves the A-coordinate unchanged and the B-route leaves the B-coordinate unchanged. Equality of both data blocks consequently forces both partial tags to vanish. Both vertices are therefore the common center.

The routes of distinct incident edges thus intersect precisely at their prescribed common center.

## 8. The large-dimension cycle and its controls

Concatenate the routes in the order of the abstract Hamilton cycle H. Each route is simple; nonincident routes are disjoint by Section 6, and incident routes have exactly their prescribed common endpoint by Section 7. The result is a simple cycle Z in H(q,n).

If x,y on Z have ambient distance at most d, choose a route containing each. The two routes must be identical or incident by Section 6. The corresponding arc traverses at most two consecutive routes, so by (3) its length, and hence its ambient diameter, is at most 20d+30.

All product-code centers belong to Z. For any ambient vertex, choose a codeword within M-1 in each data block and clear both marker blocks, at a cost of at most 2L. Therefore its distance to Z is at most

    2(M-1)+2L=8d+10.                         (4)

Every bound in this section is independent of q.

## 9. Small dimensions and final conclusion

For 2<=n<N(d), take a Hamilton cycle of H(q,n), whose existence was proved in Section 2. It has covering radius zero. Every subset of this graph, including either connecting cycle arc, has ambient diameter at most n<N(d). This step does not bound arc length independently of q, and no such claim is needed.

For n=0 or n=1, use a singleton as the source permits. Its covering radius is at most one and its injectivity requirement is immediate.

Together with (4), the cycles therefore satisfy exactly

    R(d)=8d+10,
    D(d)=max(20d+30,N(d))

for every prime power q>=2 and every n>=0. A zero distance scale can use the d=1 construction; other real scales may be rounded upward. This proves the theorem.

## Status

This is a self-contained supplementary prime-power theorem, with field operations and the tag-counting argument stated explicitly. Its proof is independent of computational experiments. The alphabet need not be fixed in advance: both controls are uniform over all prime powers. No assertion for arbitrary non-prime-power alphabets, no alphabet-uniform small-dimension arc-length bound, and no additional original-open-problem count are made.
