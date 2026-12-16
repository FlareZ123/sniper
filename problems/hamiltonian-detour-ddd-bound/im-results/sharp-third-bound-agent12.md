# A sharp one-third bound for detour different-distance sets in Hamiltonian graphs

Agent 12, 2026-12-05. Complete analytic candidate for Conjecture 4.1 of Alsinai–Ahmed, [arXiv:2611.26653v1](https://arxiv.org/abs/2611.26653v1), p. 13. Independent nonauthor review and independent priority assessment are pending.

## Statement

Let G be a finite simple Hamiltonian graph on n >= 5 vertices. Write D(u,v) for the maximum **edge** length of a simple u-v path, with D(u,u)=0. A nonempty proper subset S of V(G) is detour different-distance (DDD) if for every w outside S, the values D(w,s) for s in S are pairwise distinct. DD_D(G) denotes the largest cardinality of an inclusion-maximal proper DDD set.

**Theorem.** Every proper DDD set of size m >= 3 in a Hamiltonian graph has n >= 3m. In particular DD_D(G) <= max(2,floor(n/3)), establishing the stated conjecture. The coefficient 1/3 is sharp, even for cycles.

## Proof

Fix a Hamilton cycle C. Assume for contradiction that S is a DDD set of size m >= 3 and n < 3m. Let T=V(G)\S and g=n-m. For w in T, s in S put delta_w(s)=n-D(w,s). These are distinct positive integers as s varies. Whenever a w-s arc on C has length d, its complementary arc yields delta_w(s)<=d. In particular all these detours are at least ceil(n/2), so m <= floor(n/2). Thus

    m <= g <= 2m-1.                                    (1)

For each w and positive integer h, at most h selected vertices can have delta_w(s)<=h.

### 1. S is a single interval on C

If S has at least two maximal runs of consecutive selected vertices on C, consider two consecutive runs, of lengths A,B, separated by h>=1 unselected vertices. Suppose h<A+B. There exists an integer j with 1<=j<=h, h-j+1<=A and j<=B. Take w to be the j-th unselected vertex of this gap counted from the left run. The last h-j+1 selected vertices of the left run and the first j selected vertices of the right run all have an arc to w of length at most h. These are h+1 distinct selected vertices (the two runs are distinct), contrary to the preceding observation. Hence every gap has length at least the sum of its adjacent run lengths. Summation around C yields g>=2m, contradicting (1).

Label the cycle in order by 0,1,...,n-1 with S={0,...,m-1}; put a=n-1 and b=m. For i in S, the short cycle arcs imply delta_a(i)<=i+1 and delta_b(i)<=m-i. By distinctness of the positive integers in each of these rows, induction (in increasing i for a, decreasing i for b) gives

    D(a,i)=n-1-i,     D(b,i)=n-m+i.                     (2)

### 2. Every selected vertex has degree two

First there is no noncycle edge i--j with 0<=i<j<=m-1 and j>=i+2. Indeed the path from a backwards around C through T and then through m-1,...,j, followed by the edge j--i and the sequence i,i+1,...,j-1, is simple and has n-i vertices. Its length n-i-1 is greater than D(a,j-1)=n-j from (2).

Now consider an edge i--j with i in S and j in T. If j<n-1, the simple path a,a-1,...,j,i,i+1,...,m-1 has length n+m-1-i-j. By (2) this is at most D(a,m-1)=n-m, whence

    j >= 2m-1-i.                                      (3)

In particular an edge to b=m must be the cycle edge from i=m-1. Reflect the cycle labels by x -> m-1-x modulo n to get the analogous conclusion for a. Thus every noncycle S--T edge would have m+1<=j<=n-2.

We may orient C so that such a noncycle edge satisfies

    1<=i<=m-1,      m+1<=j<=2m-1.                      (4)

To check this, for an internal i (1<=i<=m-2), either j<=2m-1 or j>=g by (1); in the latter case the reflection replaces j by n+m-1-j<=2m-1 and preserves internality. For i=0, (3) gives j>=2m-1>=g, so reflect; for i=m-1, (3) in the reflected labels gives j<=g<=2m-1, so keep the labels.

Under (4) choose an integer x with

    max(1,j-i-m+1) <= x <= min(j-m,m-i).

This interval is nonempty: both upper bounds are at least 1, and j-i-m+1 is at most j-m (i>=1) and m-i (j<=2m-1). Put w=j-x, which lies in T and is strictly below j.

For s<i, the path

    w,w-1,...,i,j,j+1,...,n-1,0,1,...,s

is simple, uses the edge i--j, and has length n+1-x-(i-s). Consequently delta_w(s)<=x+i-s-1<=m-1. For s>=i, the ordinary cycle arc from s to w gives delta_w(s)<=w-s<=j-x-i<=m-1. Thus all m distinct positive values delta_w(s) are at most m-1, an impossibility.

This excludes all noncycle edges incident with S. In particular S is precisely the interior of a degree-two ear a--0--1--...--(m-1)--b.

### 3. A short complementary Hamilton path cannot support this ear

Let H=G[T], which has a Hamilton path a=t_0,t_1,...,t_(g-1)=b along C. For w in T, let X=D_H(w,a), Y=D_H(w,b). Since every vertex of S has degree two, a simple path from w to vertex t-1 of the ear (1<=t<=m) enters through a or through b and stays on the ear until its endpoint. The portion preceding the entry is wholly in H. Conversely, any longest path in H to a or b can be extended along the ear. Therefore

    D_G(w,t-1) = max(X+t, Y+m+1-t).                     (5)

For 1<=t<u<=m the two values in (5) coincide exactly when X+u=Y+m+1-t: the increasing affine branch at u and decreasing branch at t must then be active, and this equation also guarantees they are active. The possible sums t+u comprise all integers from 3 to 2m-1. Thus pairwise distinctness of (5) for every w is equivalent to |X-Y|>=m-1.

Define A={w in T: X+m-1<=Y}, B={w in T: Y+m-1<=X}; they partition T. In particular a belongs to A and b to B since D_H(a,b)=g-1>=m-1. Because X,Y<=g-1, each w in A satisfies X<=g-m and each w in B satisfies Y<=g-m. On the given Hamilton path X>=j and Y>=g-1-j at w=t_j. It follows that

    t_j in A implies j<=g-m;
    t_j in B implies j>=m-1.                            (6)

If g<=2m-3 the index g-m+1 falls in neither range, contradiction. If g=2m-2 the partition consists of the first m-1 path vertices and the remaining m-1. If g=2m-1 there is exactly one overlapping index m-1, which belongs to either A or B. Reversing the path and interchanging a,b (and A,B) if necessary, we can assume it belongs to A.

In both remaining cases A is the initial segment of g-m+1 path vertices, and B the remaining m-1 vertices. Let u be the last vertex of A and v the first of B. Both parts have at least two vertices.

Suppose there is an edge x--y between x in A\{u} and y in B. Traverse the Hamilton path from a to x, take the edge to y, traverse the B segment of the path backwards to v, use the path edge v--u, then traverse A backwards from u to the successor of x (ending at u itself when x immediately precedes u). This path is simple: its two A segments are disjoint and together cover A, and the intervening B segment is nonempty. The endpoint z is in A, and the path length is at least |A|=g-m+1. This contradicts D_H(a,z)<=g-m. Hence all A--B edges are incident with u.

The path from a to u contained in A has length g-m, and the bound on X at u gives D_H(a,u)=g-m. Since u belongs to A, we have D_H(u,b)>=g-m+m-1=g-1, so H has a Hamilton path with endpoints u,b. Such a path cannot visit A\{u} and then reach B: its only possible exit from A is through its already used initial vertex u. This final contradiction proves n>=3m.

Taking a largest proper DDD set yields the conjectured bound; such a set is automatically inclusion-maximal.

## Sharpness

In the cycle C_(3k), k>=2, let S consist of the vertices whose cyclic labels are multiples of 3. For distinct s,t in S and w outside S, equal detour distances would imply equal ordinary cyclic distances, since D(w,s)=3k-d_C(w,s). Equality of ordinary cyclic distances for distinct s,t implies s+t=2w modulo 3k. Reducing modulo 3 forces w=0 modulo 3, a contradiction. Thus S is DDD of size k. For k>=3 the theorem bounds every DDD set by k; for k=2 the same conclusion follows from the bound max(2,floor(6/3)). So DD_D(C_(3k))=k.

## Scope and provenance

The primary source states Conjecture 4.1 for Hamiltonian graphs on n>=5 vertices, using the same edge-length detour distance and upper maximal DDD number. The proof above establishes the stronger all-proper-sets form. It is entirely elementary, without computational, external-theorem, or asymptotic assumptions. The source separately poses Problem 4.3 on specific graph families (including grids); those are not this conjecture. This manuscript does not resolve the general lower maximal DDD number or classify all equality cases. A scoped search for the conjecture and its source found no earlier proof; this is preliminary, not a certified novelty finding. The proof requires two independent nonauthor reviews and a scoped priority check before promotion to the verified original-problem ledger.
