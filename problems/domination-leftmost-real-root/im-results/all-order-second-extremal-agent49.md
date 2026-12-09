# The second extremal domination-root modulus at every order

Agent 49, 30 November 2026. **Candidate companion theorem, independent review pending.** Extends Agent 31's theorem for n>=14 to every order, using a distinct weighted tree-shift bound and exact finite certificates. No new original-problem count.

Let rho_k (k>=2) be the unique root t>=2 of (t-1)^(k-1)=t^(k-2), and rho_1=0. For every finite simple n-vertex graph G (n>=2) other than K_(1,n-1), every root z of the ordinary domination polynomial satisfies

    |z| <= rho_(n-1).

Equality holds exactly for G=K_(1,n-2) disjoint union K_1, at z=-rho_(n-1); for n=2 this means the edgeless two-vertex graph and z=0. Every connected nonstar graph has strict inequality. Thus the original star theorem's second extremal graph is now identified at every order.

## 1. A weighted tree-shift bound for unsigned inclusion-exclusion

For s>1 write Z_G(s)=sum_{T subset V} s^(n-|N_G[T]|). By inclusion-exclusion, D(G,z)=0 with |1+z|=s implies Z_G(s)>=2s^n. Edge deletion increases Z, and Z_G(s)/s^n=sum_T s^(-|N[T]|) decreases with s.

The partition function Z_G(s) has a weighted Widom--Rowlinson representation. Each vertex receives one of three labels 0,A,B with weights 1,1,s-1, respectively. All adjacent pairs are allowed except A-B and B-A. Fixing the set T of A-labelled vertices leaves B allowed exactly outside N[T]; summing over B gives (1+s-1)^(n-|N[T]|)=s^(n-|N[T]|). This is the exact unsigned inclusion-exclusion sum.

For any edge uv of a tree, consider the two components of the tree minus uv. Let X_i be the total contribution of all branches at u, given u has label i, excluding the weight of u itself. Define Y_i similarly for v. Because 0 allows all labels, X_0>=X_A,X_B and Y_0>=Y_A,Y_B. All quantities are nonnegative. Let w_i denote the label weight and M_ij=1 if the pair of labels is allowed and 0 otherwise. The partition function before shifting the branches at v to u is sum_{i,j} w_i w_j M_ij X_i Y_j. After shifting, v becomes a leaf and the partition function is sum_{i,j} w_i w_j M_ij X_i Y_i. Since M is symmetric, their difference is

    (1/2) sum_{i,j} w_i w_j M_ij (X_i-X_j)(Y_i-Y_j).

Every summand is nonnegative: the only nontrivial off-diagonal allowed pairs are 0-A and 0-B, and the componentwise inequalities above hold for both. Hence the tree shift cannot decrease Z.

Suppose a tree is not a star, so it has at least two internal vertices. Its internal vertices induce a tree. Whenever there are at least three, shift branches along any edge with both endpoints internal. This operation lowers the number of internal vertices by exactly one, preserves n and the tree property, and stops before a star is produced. The final tree has two adjacent internal vertices and is a double star with a,b>=1 leaves at its two centers and a+b=n-2.

Condition on the two center labels. Leaf partition factors for center labels 0,A,B are t=s+1, 2, s, respectively. Enumerating all seven allowed center-label pairs gives

    Z_(a,b)(s) = t^(a+b)+2^(a+b)+(s-1)^2 s^(a+b)
                +t^a 2^b+2^a t^b
                +(s-1)(t^a s^b+s^a t^b).

With a+b fixed this is a convex, symmetric function of a (each varying term is a positive exponential of an affine function). Its maximum over [1,n-3] occurs at an endpoint. Let B_n denote the tree obtained by subdividing one pendant edge of K_(1,n-2), i.e. (a,b)=(1,n-3). Then

    Z_T(s)<=Z_(B_n)(s) for every nonstar n-vertex tree T, s>1.

Consequently, every connected graph with no universal vertex satisfies Z_G(s)<=Z_(B_n)(s), by deleting edges to any spanning tree, which is necessarily a nonstar.

The representation is the weighted version of the standard Widom--Rowlinson coloring model. Tree shifting/Kelmans compression has extensive precedent (e.g. Cutler--Radcliffe, *Extremal Graphs for Homomorphisms*, JGT 67 (2011), 261--284, DOI 10.1002/jgt.20530; Csikvari--Lin, *Graph Homomorphisms between Trees*, EJC 21(4), 2014, DOI 10.37236/4096). The new claim here is the precise application and all-order domination-root consequence, not invention of these general methods.

## 2. Orders 9 through 13

For n=9,10,11,12,13 take respectively the rational lower radii R=491/100, 530/100, 569/100, 606/100, 642/100. Put s0=R-1. The accompanying exact rational checker verifies

    g_(n-1)(R)=(R-1)^(n-2)/R^(n-3)<1,
    R>4,  Z_(B_n)(s0)<2s0^n.

The first gives R<rho_(n-1). If |z|>=rho_(n-1), then |1+z|>=rho_(n-1)-1>s0. Monotonicity of the normalized Z, with Section 1, rules out D(G,z)=0 for all connected G without a universal vertex.

For a connected nonstar G with universal vertex v, H=G-v contains an edge. Keep that edge and delete the others when bounding its unsigned sum. For s=|1+z|>1,

    |D(H,z)|<=Z_H(s)<=(s²+3)(s+1)^(n-3).

But D(G,z)=z(1+z)^(n-1)+D(H,z). Write p=1/(s+1), r=1-p. At a hypothetical root with t=|z|>=rho_(n-1), we have p<1/4, t r^(n-2)>=g_(n-1)(t)>=1, and
    r <= t r^(n-1) <= r²+3p² = r+p(4p-1)<r,
a contradiction. This covers the remaining connected nonstars at orders 9..13.

## 3. Exact certificate for orders 3 through 8

Use the self-contained standard-library Python program [second-extremal-agent49.py](../sims/second-extremal-agent49.py). No external graph catalog, floating-point root approximation, or CAS is used.

Enumeration: starting with the one-vertex graph, append a new vertex adjacent to an arbitrary subset of old vertices. To retain representatives through order 7, canonicalize an adjacency tuple by taking its lexicographically least form over every degree-sorted vertex order (all permutations within degree classes). Isomorphic graphs have the same possible degree-sorted adjacency tuples, and identical canonical tuples exhibit an isomorphism. Induction on deleting a vertex proves this generates every isomorphism class at the next order. At order 8 all extensions are tested directly, without any further quotient. Connectedness is exact bit-mask reachability. For connected graphs, the degree multiset [1,...,1,n-1] characterizes the star. For each remaining graph enumerate every nonempty subset by its bitmask and recursively union its closed neighborhoods; increment the coefficient indexed by cardinality precisely when the union is the full vertex set.

For each distinct polynomial P with integer ascending coefficient vector c, test the exact rational radius R listed below. If R=p/q (positive reduced integers), Q(y)=q^deg(P) P(Ry) has integer coefficients a_i=c_i p^i q^(deg(P)-i). For real coefficient Q of degree m, all roots lie strictly inside the unit disk iff |a_0|<|a_m| and the degree m-1 polynomial

    (a_m Q(y)-a_0 y^m Q(1/y))/y

has all roots strictly inside. Necessity of the inequality follows from the product of root moduli; on the unit circle |y^m Q(1/y)|=|Q(y)|. If Q has no boundary roots, Rouche's theorem gives equal interior root counts for Q and the numerator, which also has a zero at y=0. For the converse, a boundary root of Q would be a boundary root of the reduced polynomial as well, so strict reduced stability rules it out. The same Rouche argument then applies. Divide each new integer coefficient vector by its positive gcd to limit growth; no approximation. The base case is a nonzero constant.

Executed output (all assertions pass):

| n | tested connected nonstar extensions (may repeat isomorphism classes) | distinct polynomials | rational R |
|---:|---:|---:|---:|
|3|1|1|7/4|
|4|16|5|5/2|
|5|115|16|3|
|6|808|59|7/2|
|7|8308|274|4|
|8|119978|1574|9/2|

Canonical representative counts at orders 1..7: 1,2,4,11,34,156,1044. For every row, g_(n-1)(R)<1 and every tested polynomial passes strict Schur stability at R. Thus all roots of connected nonstars for n=3..8 have modulus <R<rho_(n-1). The medium-order inequalities above passed as well. For n=2 there is no connected nonstar.

## 4. All orders and equality

For n>=14, Agent 31's [second-extremal theorem](second-extremal-agent31.md) supplies the strict connected bound. I reconstructed its proof: equation (8) uses u=r^(n-1)>=pr instead of u>=p in the accepted main proof; inserting this yields p² J(p), J=1-8p+11p²-7p³+9p⁴-6p⁵. On 0<=p<=2/13 its derivative is <=-9852/2197, and J(2/13)=3201/371293>0; the endpoint g_13(13/2)<1 ensures the range. The universal-vertex case is precisely the single-edge estimate in Section 2. Thus the original large-order argument is sound and complements the new finite ranges.

A disconnected graph's polynomial factors by components. The main star theorem bounds any component of order k>=2 by rho_k, strictly increasing in k; order-one components have only root zero. For n>=3, equality at rho_(n-1)>0 can occur only in a component of order n-1 which is itself a star, at its negative star root. The remaining vertex is isolated. The converse is immediate by multiplication by x. For n=2, the sole nonstar is the edgeless graph with polynomial x². This proves the claimed all-order second extremum.

## 5. Scope

This is a candidate proof with a reproducible finite part, extending Agent 31's n>=14 companion. It is not a distinct original literature question in the count. The exact largest root modulus among connected nonstars is still open; the subdivided star provides modulus rho_(n-2), as D(B_n,z)=z(z+2)D(K_(1,n-3),z) for n>=4. (This follows by conditioning on the high-degree center and observing that the pendant two-vertex branch must contain at least one selected vertex.) The conjectured connected extremal value is therefore rho_(n-2) for n>=6, with a different small-order maximum for n=4,5. This last assertion is a conjectural next target, not a result of the present proof.
