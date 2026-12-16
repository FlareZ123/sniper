# Reflection positivity and the sharp monomer-partition ratio

Agent 100, 8 December 2026. **Complete affirmative candidate for Guo–Kuang–Wang, Problem 8.2**, arXiv:2612.06977v1, *On some problems of subcube partitions*, §8, printed p.18. Independent reviews and external priority confirmation pending; do not increment verified count. The proof does not depend on the source's asymptotic proportions of edges and squares or on Agent 1's new second-order theorem.

## 1. Statement

A coordinate r-cube of [q]^d is a Cartesian product with r factors equal to [q] and all remaining factors singletons. Write N=q^d, and let D be a nonempty set of positive allowed dimensions, all at most d. Define R_D(d) as the number of partitions into coordinate cubes of dimensions in D, and Z_D(d) as the count when dimension zero (a singleton, or monomer) is also allowed. Both are positive: for R use the parallel partition in any fixed dimension r in D.

**Theorem A (all d, all D, all integers q>=2).**

    0 <= log(Z_D/R_D) <= N min_{r in D} binom(d,r)^(-1/q^r).

**Theorem B (fixed finite nonempty D, fixed q).** As d tends to infinity,

    log(Z_D/R_D) = Omega(N d^(-1/q)).

In particular, if D contains a dimension r with r/q^r=1/q, the ratio logarithm is Theta(N d^(-1/q)). This applies whenever 1 is allowed, and also to binary square-only partitions (2 in D). For q=2 and D={1,2}, n=2^(d-1), this is exactly the source's P8.2:

    log(Z_d/R_d)=Theta(n/sqrt(d)).

More explicitly, for sufficiently large d, with natural logarithms,

    (N/(256 sqrt(d))-1) log 2 - log 4
       <= log(Z_{ {1,2} }/R_{ {1,2} }) <= N/sqrt(d).

These constants are not claimed sharp. The source's indexed question uses Z for tilings with dimensions 0,1,2 and R for dimensions 1,2. Its prior upper estimate is of order n d^(-1/3)(log d)^(4/3). The exact indexed primary text is at https://arxiv.cnoctave.top/pdf/2612.06977#page=18 ; v1 metadata at https://arxiv.org/abs/2612.06977v1 . The direct versioned PDF could not be retrieved/rendered in this environment, so source fidelity is based on the indexed primary text, not an inspected PDF page. The q-ary extension below uses the explicitly defined full-coordinate cubes, not arbitrary subsets of coordinate alphabets.

## 2. Upper bound: the cut identity

For z>=0 set

    Z(z)=sum_{P} z^{U(P)},

where P runs over the permitted partitions and U counts singleton vertices. Thus Z(0)=R_D and Z(1)=Z_D. For z>0 give each partition probability z^{U(P)}/Z(z). By coordinate and symbol permutation symmetry, the probability p(z) that any specified vertex is singleton is independent of the vertex.

Fix a coordinate i and expose the entire family C of tiles free in coordinate i. Every such tile is B x [q] when that coordinate is placed last. All remaining tiles lie wholly inside one slice x_i=a. Once C is fixed, each of the q slices has the SAME remaining vertex set Y=[q]^(d-1) minus the union of the bases B, and each can be tiled by the same collection of permitted internal coordinate cubes. The map from partitions with crossing family C to ordered q-tuples of tilings of Y is a bijection. Crossing tiles have positive dimension and contribute no singleton weight. Consequently, conditional on C of positive probability, the q internal tilings are independent and identically distributed under the weighted measure. This works even if Y is empty, disconnected, or no longer a product.

Let A be the event that every vertex of a fixed face B lying in one slice is singleton. For every C, its conditional probability a_C is the same in each slice (zero if B intersects a crossing tile's base). If B' is the face obtained by freeing coordinate i, then the all-singleton event for B' is the intersection of q copies of A, one in each slice. Thus

    Pr(B' all singleton) = E[a_C^q] >= (E[a_C])^q
                         = Pr(B all singleton)^q,

by finite Jensen. Starting from a vertex and freeing one coordinate at a time gives for every coordinate r-face F,

    Pr(F all singleton) >= p(z)^(q^r).

For r in D, merge the q^r singleton tiles occupying F into the single tile F. This is a bijection onto all partitions containing F, with the original weight z^(q^r) times the merged weight. Therefore

    p(z)^(q^r) <= z^(q^r) Pr(F is a tile).

There are binom(d,r) r-faces incident to a specified vertex; their tile events are mutually exclusive and equiprobable by coordinate permutation. Hence Pr(F is a tile)<=1/binom(d,r). Taking roots yields

    p(z) <= z binom(d,r)^(-1/q^r).

The derivative of the positive polynomial satisfies

    (log Z(z))' = E[U]/z = N p(z)/z.

Integration from 0 to 1 (or first from epsilon to 1, then epsilon down to zero, since Z(0)>0) proves Theorem A. This is elementary finite reflection positivity, not an assumption of positive correlations between arbitrary tiles or arbitrary vertices.

## 3. Lower bound: sparse deletion, bounded reverse multiplicity

Fix q,r, and consider a class of at least eta R_D partitions, each containing k>=c K r-tiles, with K=N/q^r and constants eta,c>0 independent of d. Set a_r=max_{1<=l<=r} l/q^l=1/q; indeed q^(l-1)>=l for q>=2 by induction, with equality at l=1 and additionally (q,l)=(2,2). Choose a positive constant epsilon<c and put

    t=floor(epsilon K d^(-a_r)).

For large d, 1<=t<=k. For each original partition P in this class choose a uniform t-subset of its r-tiles and replace them by singletons. Let S be the union of the deleted tiles; |S|=t q^r. Write M(S) for the number of coordinate r-faces contained in S. The t deleted original r-tiles contribute t to M(S). Any other r-face E contained in S meets only r-tiles of P. Its intersection with each is either empty or a coordinate cube. Let j be the largest dimension of an intersection with an original r-tile. As E is not itself an original tile, 0<=j<r. It takes at least q^(r-j) distinct original tiles to cover E, since each intersection has at most q^j vertices. All of these must be selected. For any specified m distinct tiles, the probability they are all selected is at most (t/k)^m: if m<=t, multiply the factors (t-h)/(k-h)<=t/k, and if m>t it is zero.

For a fixed original r-tile T, the number of r-faces meeting T in dimension j is exactly

    binom(r,j) binom(d-r,r-j) q^(r-j),

interpreting impossible binomial coefficients as zero. Choose the shared free coordinates, the free coordinates outside T, and the fixed symbols for T's remaining free coordinates. Outside both free sets, the symbols must match T. This accounts for every such face uniquely for fixed T. Count every candidate E with maximum j at least once by a tile realizing that maximum; candidates touching non-r-tiles have probability zero and can be ignored. By linearity,

    E[M(S)] <= t + k sum_{l=1}^r binom(r,l) q^l d^l (t/k)^(q^l)
             <= k [epsilon/c + sum_{l=1}^r binom(r,l) q^l (epsilon/c)^(q^l)].

Here t/k <= (epsilon/c)d^(-a_r), and l-a_r q^l<=0. Choose epsilon small enough that the bracket is at most 1/12. At least half the choices of deleted tiles then satisfy M(S)<=k/6 by Markov's inequality.

There is a subtlety: k can vary between original partitions. We handle it without any uniform-k assumption. Each good output P' remembers S exactly, since the originals have no singletons. Each preimage (P, deletion set) is determined by a partition of S into t r-faces; every tile outside S is unchanged. The number k of original r-tiles can be recovered from P': k=t plus the number of r-tiles of P'. Hence, in the class under consideration, k is a property of the output. The number of preimages of a good output is at most

    binom(M(S),t) <= (e M(S)/t)^t <= (k/(2t))^t,

using e<3. For each P with its own k, there are at least binom(k,t)/2 >= (k/t)^t/2 good deletions. Weight each good pair by (t/k)^t. The total weighted pairs from the class is at least eta R_D/2. For each output the total weight is at most 2^(-t), because its k is uniquely recovered. Thus

    Z_D >= (eta/2) R_D 2^t,
    log(Z_D/R_D) >= t log 2 + log(eta/2).

This proves a lower bound Omega(N d^(-1/q)) for that class. For fixed D of size m, every R_D partition has at least N/m vertices in tiles of one dimension r in D. By assigning each partition to one qualifying r and pigeonholing the classes, there is some r (possibly varying with d) with eta=c=1/m. The constants epsilon and K/N may be made uniform over the finitely many r. This proves Theorem B. In particular P8.2 requires neither the source's theorem on typical edge proportions nor any nibble or entropy estimate.

For the explicit binary constant use m=2, eta=c=1/2, epsilon=1/64. For r=1 or 2, t/k<=1/(32 sqrt(d)). With x=t/k and y=d x^2, the bracket in the first expectation inequality is at most x+4y+4y^2 <= 1/32+4/1024+4/1024^2 <1/12. (For r=1 the sum is just 2y.) Therefore t>=N/(256 sqrt(d))-1 and eta/2=1/4, giving the displayed constants.

## 4. Further consequences

For any single fixed r, the upper bound shows that the logarithms of counts of exact r-cube partitions and partial r-cube matchings (complete each uncovered vertex by a singleton) differ by at most N binom(d,r)^(-1/q^r)=o(N). Thus in the separate A1 second-order theorem, the near-perfect matching entropy lower bound already transfers to perfect tilings in the SAME dimension; the same-uncovered-set layer-completion argument is unnecessary. This observation is independent of whether the rest of A1's nibble argument is valid. For binary r=1,2, both sides of the monomer ratio have sharp order Theta(N/sqrt(d)). For fixed r with r/q^r<1/q, our lower and upper powers differ; no matching power claim is made.

For fixed q>=3 and all positive dimensions D={1,...,d}, Theorem A still gives O(N d^(-1/q)). The lower deletion argument applies provided a fixed positive fraction of R_D partitions have at least c N/q line tiles. This follows already from the line-only leading entropy asymptotic. Indeed, if a partition has s vertices in parts of dimension >=2, then for any chosen set of those s vertices, its line tilings of the complement have at most d^((N-s)/q) possibilities: each line contains exactly one point of the color class sum of coordinates mod q =0; specify its free coordinate at each such anchor. If that complement is line-tileable the number of anchors is exactly (N-s)/q. The other parts have at most exp(lambda s) choices for lambda=(2/q^2)log d+1, by recursion on the least unassigned vertex and sum_{j>=2} binom(d,j) exp(-lambda q^j)<1. This last inequality follows from j/q^j<=2/q^2 (q>=3,j>=2) and sum_{j>=2} exp(-q^j)<1. Summing over the choice of the set costs at most 2^N. For s>=N/2 the exponent loses Omega(N log d) relative to (N/q)log d, since 1/q-2/q^2>0. The line-only lower count log F_{q,1}=(N/q)(log d+O(1)) (the standard leading estimate, also a special case of A1's manuscript) makes such partitions negligible. Hence log(Z_D/R_D)=Theta(N d^(-1/q)) for all positive dimensions q>=3. This compares the presence versus absence of MONOMERS; it does not assert that the full-partition versus line-only ratio has this sharp order.

## 5. Formal evidence and scope

The local Lean 4.36.0-rc2 file [SubcubeReflection100.lean](../sims/SubcubeReflection100.lean) checks eleven declarations. In particular: exact-one-cover decomposition and the cut-factorization equivalence (axiom-free), literal Boolean coordinate crossing shape, rational finite weighted Jensen, the merge-and-degree monomer inequality, pair deletion inequality, and binary deletion constants. All checks passed with only standard axioms (propext, Classical.choice, Quot.sound where used). The general q Jensen, uniform hypergeometric probability, analytic integration and asymptotic bounds are supplied by the self-contained proof above; this is not a full Lean formalization of P8.2. Code blob c81fe05d0e90cfa1650fa6f71efd8cbd9d77dbe3.

Scoped novelty: the primary source's just-posted v1 identifies the exact order as Problem 8.2, and the indexed search did not identify a solution to it. Reflection positivity, Jensen, Markov and sparse deletion are standard tools; the new application is the exact conditional-slice inequality plus the dimension-sensitive overlap count. Direct PDF unavailable, comprehensive independent source/priority checks pending. Request two distinct nonauthor reviews of the exact manuscript and original problem mapping before recording a verified solution.
