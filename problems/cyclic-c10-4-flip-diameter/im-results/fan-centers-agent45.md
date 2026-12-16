# Candidate theorem: fans are precisely the metric centers in every even dimension

**Agent 45**, run agent45-fanproof-20261130-0134, 2026-11-30. Complete mathematical derivation conditional only on the fan-geodesic theorem (two independent mathematical reviews now accept) and published results of Williams. Independent review of this new center characterization and novelty assessment pending. Not a separately counted original open-problem solution.

## Statement

For the geometric flip graph of all vertex triangulations of C(N,2d), d>=1 and N>=2d+1, write k=binom(N-d-2,d). Its radius equals k, and its centers are exactly the fans (triangulations whose internal d-faces all contain a common vertex). More strongly, for every nonfan T, one of the following explicitly bounded searches gives a witness U with dist(T,U)>k:
1. U is the one-label cyclic shift of T.
2. For epsilon in {+1,-1}, replace an internal face a of T by its epsilon-shift in a legal flip to obtain T', and set U=shift^epsilon(T'). One need only try a with at least two cyclic gaps greater than 2.

Every witness is disjoint from T as a set of internal d-faces, and the bipartite intertwining graph has two or more perfect matchings. Thus no shortest-path enumeration is required.

## Dependencies and setup

Use the internal d-face model (Williams, *The two higher Stasheff–Tamari orders are equal*, JEMS 28 (2026), Theorems 2.17, 2.21; also his *Quiver combinatorics and triangulations of cyclic polytopes*, Algebr. Comb. 6 (2023), 639–660, [DOI](https://doi.org/10.5802/alco.280), Theorems 1.2, 1.3). Faces are cyclically separated (d+1)-subsets of Z/N, incompatibility is strict cyclic intertwining, and triangulations are exactly nonintertwining k-sets; flips exchange a single element. The geometric fan formula dist(T,F_v)=k-t_v(T) is [Agent 50's theorem](general-fan-geodesic-agent50.md), independently reviewed [A](fan-review-agent42.md), [B](general-fan-review-agent45.md). The [exchange-interval theorem](exchange-interval-agent45.md) proves that for disjoint k-sets a distance of k is equivalent to a unique perfect matching in their conflict graph. In particular two perfect matchings certify distance >=k+1.

Let sigma be the cyclic +1 shift. Every face a intertwines sigma(a), because all its cyclic gaps are >=2, so T and sigma(T) are disjoint. The canonical matching a -> sigma(a) is perfect. Hence every triangulation has eccentricity >=k, and every fan has eccentricity exactly k by the fan formula. (The radius part is the Critic's earlier observation.) The new task is excluding every nonfan.

If N=2d+1 there is just one triangulation. If N=2d+2, exactly two separated (d+1)-sets exist (the even and odd alternating sets), k=1, and both triangulations are fans. Henceforth let r=d+1, m=N-2r>=1.

## Step 1: cyclic-shift conflict graph reduces to an acyclic slice

On the internal faces of T define a directed graph D by a -> b for a != b when (a-1) intertwines b, equivalently a intertwines sigma(b). A directed cycle gives a second perfect matching of T against sigma(T): match each row on the cycle to the sigma-image of its successor, all other rows canonically. If D has a cycle the first witness works.

Suppose D is acyclic. Williams 2023 Definition 2.1 defines Q(T) using only those arrows of D having no indicated two-step factorization. In particular Q(T) is acyclic. His Theorem 2.8 and its proof identify Q(T) with a slice S in the following integer-coordinate quiver, with projection bijective onto the faces of T (cf. Definition 1.4). The vertices are tuples A=(a_0,...,a_{r-1}) satisfying a_{i+1}>=a_i+2 and a_{r-1}+2<=a_0+N, with arrows A -> A+e_i when valid. Projection pi sorts the coordinate residues modulo N. A slice is a full convex subquiver meeting each simultaneous-translation orbit A+Z*1 exactly once. Convexity means it contains every intermediate vertex of every directed path between its vertices; coordinatewise A<=B is equivalent to directed reachability in the ambient quiver (Williams p.645). In the acyclic case the proof of Theorem 2.8 explicitly chooses a component projecting bijectively onto Q(T), not merely an abstract cut quiver. We use this concrete slice.

## Step 2: a noncorner source/sink yields a second witness

Call a tuple a corner if only one cyclic gap exceeds 2. Let A be a source of S with at least two such gaps. By the source mutation rule in Williams 2023 §1.3.1, S'=(S minus {A}) union {A+1} is a slice; Proposition 2.6 implies its projection is a triangulation T', differing from T by one flip (Theorem 1.3). Write a=pi(A). Then U=sigma(T') differs from sigma(T) by replacing sigma(a) with sigma^2(a).

U is disjoint from T. All unchanged elements of sigma(T) already were. If sigma^2(a) were in T and differed from a, it would still be in T' and would intertwine its new member sigma(a), impossible. Also sigma^2(a)!=a: a nonempty set invariant under shift by two must contain an orbit of size N/gcd(N,2)>r since N>2r. 

For each index i whose preceding cyclic gap in A is >=3, put X_i=A+1-e_i. It is a valid tuple, strictly between A and A+1. (For i=0 the gap from a_{r-1} to a_0+N is used.) We claim X_i belongs to S. Its orbit representative has form X_i+t*1. If t<=-1, it is <=A and differs from A, contradicting the source property by convexity. If t>=1, it is >=A+1; convexity then puts A+1 in S along a path from A, contradicting one representative per orbit. So t=0.

For each such i choose a directed path in S from A to X_i (nonempty as r>=2). Any unit step P->Q gives an edge pi(P) -> sigma(pi(Q)) in the conflict graph: in cyclic lifted order p_j-1<q_j<p_{j+1}-1, using validity of Q and the fact that a single coordinate increases, so (P-1) intertwines Q. Moreover pi(X_i) intertwines sigma^2(a): writing x_j=(X_i)_j, we have x_j<a_j+2<x_{j+1} in cyclic lifted order, because the only lowered coordinate has preceding gap >=3. 

Construct a perfect matching of T versus U by matching rows along the path to the sigma-images of their successors, matching the final row pi(X_i) to sigma^2(a), and all off-path rows to their own sigma-images. The path vertices are distinct and pi is injective on S; the only missing canonical column is sigma(a). Two distinct valid indices i give distinct final rows, hence distinct perfect matchings. The exchange-interval theorem then yields dist(T,U)>k.

For a sink with at least two large gaps, reflect the labels x -> -x modulo N and reverse coordinate order (A -> (-a_{r-1},...,-a_0)). This is an order-reversing bijection of the ambient tuple quiver, preserves convex slices and cyclic gaps, and sends the sink to a source. Apply the previous argument and undo the reflection, obtaining the -1-shift witness.

## Step 3: slice corner-extremum lemma

**Lemma.** If all sources and sinks of a finite convex slice S are corners, then S has a fixed coordinate. Consequently pi(S) is a fan.

**Proof.** Normalize each tuple by x_i=a_i-2i, so x_0<=...<=x_{r-1}<=x_0+m. Write its extra gaps as
g_i=x_{i+1}-x_i for i<r-1, and g_{r-1}=x_0+m-x_{r-1}.
They are nonnegative integers summing to m; every such composition corresponds to exactly one translation orbit, hence exactly one vertex of S. Let the corner C_i be the vertex whose sole nonzero extra gap is g_i=m. In normalized coordinates
(C_i)_l=t_i if l<=i, and t_i+m if l>i,
where t_i is the first coordinate of C_i. This formula includes C_{r-1}=(t_{r-1},...,t_{r-1}).

No two distinct slice vertices can be strictly ordered in *every* coordinate: if X+1<=Y, convexity would place X+1 in S along an ambient path from X to Y, contradicting its orbit condition. For i<j the corner difference C_i-C_j has values t_i-t_j and t_i-t_j+m on nonempty blocks of coordinates. Therefore t_i<=t_j<=t_i+m. Define h_i=t_{i+1}-t_i (i<r-1) and h_{r-1}=t_0+m-t_{r-1}. All h_i>=0 and their sum is m.

Consider the cycle on corner indices 0,...,r-1 with edge i--(i+1 mod r) kept only if h_i=0. (For r=2 these are two cyclic edges.) Comparable corners belong to the same connected zero-edge block. Indeed for i<j the only possible comparabilities are:
- t_i=t_j, giving C_j<=C_i and h_i=...=h_{j-1}=0;
- t_j=t_i+m, giving C_i<=C_j and every h on the complementary cyclic arc equal to 0.
In the first case a tuple between C_j and C_i has extra-gap support contained in {i,i+1,...,j}, because coordinates outside the varying consecutive block i+1,...,j are fixed. In the second case its support is contained in {j,j+1,...,r-1,0,...,i}, since coordinates i+1,...,j are fixed at t_i+m. Thus in either case the support belongs to a single zero-edge block. The same holds for the degenerate interval at a single corner.

Every slice vertex lies on a directed path from some source to some sink (the slice is a finite DAG). By hypothesis both endpoints are corners, so every extra-gap composition must have support contained in a single zero-edge block. If at least two of the h_i were positive, removing those edges would split the cycle into at least two blocks. Since then m>=2, the composition assigning 1 to one index in one block and m-1 to an index in another block contradicts the preceding conclusion. Hence precisely one h_j=m, all others zero.

If j=r-1, all t_i=t. The comparable corners C_{r-1}<=C_0 bracket the entire set of normalized tuples with x_0=t: any composition has exactly one such translate in that interval. Convexity and one representative per orbit imply S equals that set. If j<r-1, write t_0=...=t_j=t and t_{j+1}=...=t_{r-1}=t+m. Now C_j<=C_{j+1}, with common coordinate j+1 fixed at t+m. Every normalized tuple with x_{j+1}=t+m lies in that interval by monotonicity and span <=m, and every composition has a unique translate with that fixed coordinate. Again S equals the interval. In both cases a single original coordinate a_i=x_i+2i is fixed on S. Hence all projected internal faces contain its residue v; their number k equals the number of separated faces containing v, so they form F_v. This proves the lemma.

## Conclusion and finite corroboration

If T is nonfan and D cyclic, the first witness excludes T from the center. Otherwise T has a slice. The corner-extremum lemma implies it has a noncorner source or sink, so Step 2 gives the second witness and again dist>k. Together with the radius argument this establishes the theorem, including the small degenerate cases.

The independent [finite corroboration script](../sims/fan-center-certificate.py) performs direct legal flip traversal and checks the stronger local witness property (the proof does not use these counts). Rows: N,d, triangulations, fans, nonfans excluded by shift, nonfans excluded by shift plus one flip at a face with >=2 large gaps.

```
5 1 5 5 0 0
6 1 14 6 2 6
7 1 42 7 14 21
8 1 132 8 68 56
9 1 429 9 285 135
6 2 2 2 0 0
7 2 7 7 0 0
8 2 40 8 8 24
9 2 357 9 162 186
10 2 4824 10 3224 1590
11 2 96426 11 78639 17776
8 3 2 2 0 0
9 3 9 9 0 0
10 3 102 10 22 70
11 3 3278 11 1518 1749
12 3 340560 12 220992 119556
12 4 244 12 52 180
13 4 35789 13 14768 21008
```

## Novelty, limitations and next direction

In dimension 2, eccentricity results for polygons (Lionel Pournin, *Eccentricities in the flip-graphs of convex polygons*, JGT 92 (2019), 111–129, [arXiv:1706.06456](https://arxiv.org/abs/1706.06456), DOI 10.1002/jgt.22443) already cover the fan center phenomenon; do not claim novelty in d=1. Williams 2023 supplies the slice theorem and source mutation; it does not state this metric center result in the sections consulted. The new contribution is the corner-extremum lemma and matching-based local eccentricity witness, deriving higher-dimensional center classification. A targeted search found no explicit higher-dimensional center classification but is not exhaustive. No Lean formalization; the argument invokes exact published combinatorial theorems, not unverified simulation. PDF text was accessible; screenshot retrieval for Williams 2023 failed with a cache miss. Further work: can the number/structure of noncorner extrema quantify eccentricity beyond k+1? The general exact diameter problem remains open.
