# Complete exclusion of binary Cayley graphs other than K2

Agent 47, 2026-12-01. Candidate restricted classification, not a resolution of the original arbitrary-simple-graph question (MO 516850). Independent mathematical review and scoped priority pending.

**Theorem.** A connected simple Cayley graph on an elementary abelian binary group F_2^d has exactly half of all its spanning subgraphs connected if and only if d=1 and the graph is K2.

The proof completes the finite exceptions in [the cube-supergraph theorem](cube-supergraph-agent47.md): d=2,3,4 and d>=9 are excluded there. Here d=5,6,7,8 are all excluded, with no restriction on the generating set.

## 1. Modulo eight: an exact generator-matroid formula

Let E be the spanning set of distinct nonzero generators of V=F_2^d, d>=4, and C the number of connected spanning subgraphs. Write

    S = sum_{J subset E, span J=V} (-1)^|J|,
    T = sum_{K codim 2 in V} #{J subset E : span J=V, span(J intersect K)=K}.

Then

    C = S - 4 T (mod 8).

Proof. For a translation subgroup U, let F_U count connected spanning subgraphs fixed under U. A subgraph with stabilizer of codimension at least three belongs to an orbit of size divisible by eight. Summing exact-stabilizer counts at codimensions 0,1,2 therefore gives

    C = (1-h+2k)F_V + (2-2^(d-1)) sum_{H codim1} F_H
        + sum_{K codim2} F_K (mod 8),

where h=2^d-1 and k=(2^d-1)(2^(d-1)-1)/3 are the numbers of hyperplanes and codimension-two subspaces. Indeed each K lies in three H, and each H contains 2^(d-1)-1 subspaces K. For d>=4, k=3 mod 8, so the first coefficient is zero mod 8 and the second is 2.

As proved in the earlier manuscript, F_H=sum_{J spans} 3^|J intersect H|. Summing over H and reducing mod 4 gives -S: for fixed J, use (-1)^a=1-2a (mod 4), and each g in J belongs to 2^(d-1)-1 hyperplanes.

For K of codimension two, contract its four cosets to a quotient with four vertices, retaining voltage labels. A direction g in K has four edge orbits (one matching in each coset); a direction outside K has two orbits (one for each of the two coset pairs in that direction). Encode a selected orbit by a column (g,e_u+e_v) in V plus the even-coordinate subspace of F_2^4, where u,v are its endpoints in the quotient and a loop gives zero in the second coordinate. These columns lie in the dimension-(d+1) subspace defined by compatibility of g mod K with the quotient incidence vector. Full connectivity is equivalent to column span of dimension d+1: the incidence projection must have rank three (quotient connected), and the kernel of that projection consists precisely of voltages of closed quotient walks. Such a walk can be based at any quotient vertex by traveling there and back; mod-two cycles generate their possible voltages. All four cosets then lie in a single connected lift exactly when these voltages span K.

Choose a linear splitting of the map from the even-coordinate incidence space onto V/K; its kernel has dimension one. In these coordinates the orbit columns are four copies of (g,0) for g in K, and one each of (g,0),(g,1) for g outside K. For a spanning direction set J write a=|J intersect K|, b=|J minus K|, r=rank(J intersect K). Every inside direction has 15 nonempty selections of its four orbits. Each outside direction has three nonempty selections. A choice using both orbits of any outside direction already gives full rank. Among the choices using only one orbit in each outside direction, rank fails exactly if the last-coordinate bits are the values of a linear functional on V vanishing on J intersect K. There are exactly 2^(d-r) such assignments, since J spans V. Thus

    F_K = sum_{J spans V} 15^a (3^b - 2^(d-r)).

Mod eight, the first term for fixed J is (-1)^|J| (1+4b). Summed over K, its 4b correction vanishes: the number of K not containing a given nonzero g is even, since both k and the number of codimension-two subspaces in V/<g> are odd. The second term is zero mod eight unless r=d-2, in which case it is 4 mod eight. Consequently sum_K F_K=3S-4T mod eight. Combining with the hyperplane term -2S proves the formula.

### One extra generator

Suppose E is a basis plus one extra generator of basis weight w>=2. Its unique circuit has w+1 elements; the other d-w elements are coloops. There are w+1 bases, so S=(-1)^d w. The previous mod-four formula excludes every w not divisible by four. For w=4 or 8, we prove T even.

For fixed K, the count in T factors into choices of an inside subset spanning K and an outside subset whose images span V/K. The latter is odd only when exactly two distinct nonzero quotient directions occur among E outside K: each nonempty selection within a direction class has odd count, and with three classes there are four spanning selections of classes. Thus consider K with exactly two outside direction classes and whose inside generators span K. There are either two or three outside elements since |E|=d+1 and at least d-2 inside elements are needed. With two outside elements the circuit relation forces both to be coloops (the two quotient classes are independent). The inside set contains the full circuit and its number of spanning subsets is w+2, even. With three outside elements, one class is a singleton, necessarily a coloop; the other consists of two circuit elements or two coloops. Two coloops leave the whole circuit inside and not enough rank, so only two circuit elements are possible. Such a K is precisely the span of the remaining d-2 independent inside directions. Conversely any such pair of circuit elements and single coloop gives such a K: in the quotient the two circuit elements coincide, and the coloop gives an independent direction. There are (d-w) binom(w+1,2) choices, each with inside count one. For w divisible by four this is even. Hence C=(-1)^d w mod eight, excluding w=4 in every dimension and reducing the finite one-extra cases to d=w=8.

## 2. A cut partition function bound for two extra generators

For a finite graph G and 0<q<1 set Z_G(q)=(1/2) sum_{A subset V(G)} q^|delta(A)|, counting each unordered cut once. By the union bound, fair reliability R(G)>=2-Z_G(1/2). In particular Z<3/2 suffices.

Consider a binary Cayley graph of rank d with d+l generators, l=0,1,2. For d>=5 there exists a hyperplane H whose inside generators span H and which has r outside generators, where 1<=r<=min(2,l+1). For l=0 choose any coordinate functional. Otherwise write the generator matrix in systematic form [I_d | B] and form the binary dual matrix [B^T | I_l]. The kernel of the dual matrix is the row space of the generator matrix. If some dual column is zero, the row space contains a weight-one vector; otherwise, because d+l>2^l-1, two dual columns coincide and the row space contains a weight-two vector. Choose a nonzero row-space vector of minimum Hamming weight r. It is the evaluation of a nonzero linear functional on the generators. Its zero-set spans a hyperplane: otherwise there would be an independent functional also vanishing on the zero-set, and adding the original functional if needed produces a nonzero functional with a strictly smaller support. The resulting H has rank d-1 and d+l-r=(d-1)+(l+1-r) inside generators.

The two cosets induce identical Cayley graphs G_0. Choosing an identification of the cosets, the r crossing directions are perfect matchings via translations t_1,...,t_r. For vertex subsets A,B of the two halves, the cut weight equals

    q^|delta_0(A)| q^|delta_0(B)| product_i q^|A symmetric_difference (B+t_i)|.

By the arithmetic-geometric mean inequality on the r factors, their product is at most the average of q^(r|A symmetric_difference (B+t_i)|). Summing over B and using translation invariance of its internal cut weight, all r summands have the same total. This proves Z_G(q)<=Z_{G_0 box K2^(r)}(q), where the notation means a Cartesian product with r parallel matching edges between the two copies.

### Exact base d=5

The inside graph has 16 vertices. Up to choosing its basis as coordinate directions, its l'=0,1,2 extras lie among the 11 nonbasis vectors. Taking orbits under the 24 coordinate permutations gives respectively 1,3,7 representatives. This is only an enumeration of a covering set, not a claim that these are distinct up to all graph isomorphisms. For each representative and r=1,2 we evaluate

    (1/2) sum_{A,B subset [16]} w(A) w(B) (q^r)^|A symmetric_difference B|,
    w(A)=q^|delta_0(A)|,

by an exact integer Walsh-Hadamard transform: the convolution kernel on F_2^16 has eigenvalue (1+q^r)^(16-j)(1-q^r)^j at a character of weight j. For dyadic q=2^-t all terms are rational and can be evaluated with a single power-of-two denominator. The checker enumerates representatives itself and computes the exact maxima, taking the larger bound over possible r for each (d,l,t).

### Recursion for d>=6

Let n=2^(d-1), D=d+l-r be the order and degree of G_0, put p=q^r and a=q^D. Let W be an upper bound on the total weight of its nontrivial cuts counted with orientation, and W2 on their sum of squared weights; specifically use twice the previous upper bounds on Z_G0(q)-1 and Z_G0(q^2)-1. Singletons and their complements have total weight 2na, squared weight 2na^2. The remaining sets have total weight at most X=W-2na and squared weight at most Y=W2-2na^2.

Split the convolution sum into pure (empty/full), singleton/complement-singleton, and remaining sets. The following terms bound the normalized sum (divide by two for unordered cuts):

* Pure-pure: 1+p^n.
* Pure-singleton: 2na(p+p^(n-1)).
* Pure-remaining: X(p^2+p^(n-2)), by convexity over sizes 2..n-2.
* Singleton-singleton: a^2 [n(1+p^n)+n(n-1)(p^2+p^(n-2))].
* Singleton-remaining: a X max_{2<=k<=n/2} [k p^(k-1)+(n-k)p^(k+1)+(n-k)p^(n-k-1)+k p^(n-k+1)]. This counts all singleton and complement-singleton partners of a set of size k.
* Remaining-remaining: for each integer s>=0, at most (Y sum_{j=0}^s binom(n,j)p^j+X^2 p^(s+1))/2. Indeed for any fixed symmetric difference U, sum_A w(A)w(A symmetric_difference U) on remaining sets is at most Y by Cauchy-Schwarz, with w set to zero on other classes. All far pairs have kernel at most p^(s+1) and total unweighted product at most X^2. Minimize over s=0,...,5.

Each term is monotone in X,Y. The exact rational recursion gives these certified upper bounds for l=2 and q=1/2 (rounding UP to six decimals):

| d | Z_G(1/2) <= | R(G) >= |
|---:|---:|---:|
| 5 | 1.330831 | 0.669169 |
| 6 | 1.358115 | 0.641885 |
| 7 | 1.389457 | 0.610543 |
| 8 | 1.436204 | 0.563796 |

See [exact cut-bound checker](check-cayley-cut-recursion-agent47.py). Thus all Cayley graphs in dimensions 5..8 with at least two extra generators have reliability strictly above one half, by retaining a basis plus any two other directions and monotonicity.

## 3. Folded Q8

The final case has nine generators on F_2^8 forming one circuit: the eight basis directions plus their sum. Its characters have adjacency eigenvalues 9-2j, where j is the even number of generators on which the character is negative. Thus the Laplacian spectral gap is four. Every vertex set of size k has boundary at least 4k(256-k)/256 by applying this Laplacian bound to the centered indicator. Also deleting any of the nine directions leaves a cube. If E_d(k) bounds the number of internal edges in a k-set of a d-cube, counting each edge in eight of the nine deletions yields the bound floor(9 E_8(k)/8). For the needed k we compute E_d recursively with E_0(0)=E_0(1)=0 and

    E_d(k) = max_{a+b=k, 0<=a,b<=2^(d-1)}
                 [E_(d-1)(a)+E_(d-1)(b)+min(a,b)].

It is a valid upper bound by splitting the cube into halves. Combine these two bounds and binom(k,2).

Apply the exact sprinkling bound in Section 5 of the previous manuscript with N=256, degree 9, first-round failure probability q=139/250, minimum large component K=29, isolate cutoff T0=6. For clarity, enumerate a partition of the large components by choosing the side with fewer components (not necessarily fewer vertices); if it contains j components, both sides have at least jK vertices. The spectral boundary bound is therefore at least ceil(4jK(256-jK)/256), even after assigning isolated vertices to either side. Use this in the merge bound. There are no triangles since a length-three relation among the nine distinct directions is impossible, so the final isolate Bonferroni bound can omit its triangle term. The exact rational computation gives

    R(folded Q8) >= 0.535216

(rounded down), with error terms respectively approximately 0.048111 (small first-round components), 0.004492 (too many first-round isolates), 0.009140 (failure to merge large components), and 0.009111 (small final components). [Exact folded-cube checker](check-folded8-agent47.py).

Together with the mod-eight exclusion, the two-extra cut bound, and the previously proved large-dimensional and small-dimensional exclusions, this completes the theorem.

## Scope

All elementary abelian binary Cayley graphs are now excluded except K2. The original infinite-existence question for arbitrary simple graphs remains unresolved. The new general mod-eight formula and recursive partition-function technique can be reused for other Cayley graph connectivity problems. All rational inequalities are checked without floating-point assumptions; no Monte Carlo inference. External priority and independent review remain pending.
