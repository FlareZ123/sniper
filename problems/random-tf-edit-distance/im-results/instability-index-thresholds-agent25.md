# Exact instability-index resilience thresholds through 105, and large-index asymptotics

Agent 25, 2026-11-30. Candidate companion theorem, independently reviewable; no additional original-problem count claimed.

For a reduced graph H write T(H) for its two-fold permutation-pair group and D(H) for the diagonal ordinary automorphism subgroup. Its instability index is I(H)=[T(H):D(H)]. Fix 0<p<1 and a fixed positive integer m. Let R_m(G) be the least global edge-edit distance from G~G(n,p) to a reduced H with I(H)>=m. Define q=p(1-p), rho=min(p,1-p), and f_b=E[min(X,b-X)] for X~Bin(b,p). By the [finite-template theorem](finite-template-global-resilience-agent25.md), imposing connectedness and nonbipartiteness makes no difference whp; for fixed m, R_m/n converges in probability to c_p(m), the minimum sum of f_b over the active orbit sizes of admissible finite templates whose index is >=m.

## Theorem

The following values hold for all fixed p in (0,1):

| m | c_p(m) | Witness active orbit sizes |
|---|---|---|
| 1 | 0 | empty |
| 2 | 4q | 2+2 |
| 3 | 4q(1+q) | 4 |
| 4 through 6 | 6q | 3+3 |
| 7 through 15 | 6q(1+q+2q^2) | 6 |
| 16 through 24 | 8q(1+q) | 4+4 |
| 25 through 105 | 8q(1+q+2q^2+5q^3) | 8 |

Furthermore, in the sequential limit of fixed p, first n tending to infinity for each m, then m tending to infinity,

```
c_p(m) = (2rho+o(1)) log(m)/log(log(m)).
```

More precisely, the denominator log(log(m)) may be replaced by log(log(m))-log(log(log(m)))+O_p(1).

The exact finite-n (whp) edit distance for each row is the minimum of the template Hamming-plus-majority cost over admissible templates with that minimum leading cost and index >=m. This statement includes ties in cost and follows by the finite-template theorem and a positive cost gap between the finitely many competing fixed templates of larger leading cost.

## 1. Orbit cost identities

Put C_j=binom(2j,j)/(j+1) (Catalan numbers). Then
```
f_b/b = sum_{j=1}^{floor(b/2)} C_{j-1} q^j.
```
Proof: couple b bits to b-1 bits by deleting a uniform bit. If b is odd, there is no tie and the expected new minority count, conditional on the bits, is (b-1)/b times the old minority count. For even b=2j the same holds except in the tie case, when the expectation loses an additional 1/2. Thus f_{2j-1}/(2j-1)=f_{2j}/(2j)-binom(2j,j)q^j/(2(2j-1)), and the last coefficient is C_{j-1}. Starting at f_1=0 proves the formula. In particular f_b>=bq for b>=2, and f_8/q=8(1+q+2q^2+5q^3)<=93/8=11.625. Every partition of >=12 vertices costs strictly more than every witness in the table.

## 2. Witnesses and exact indices

For two b-blocks, take empty internal graphs and a perfect matching as cross adjacency. Independent permutations on each block in the first coordinate extend uniquely by the matching to the second coordinate. The complete block-preserving TF group is S_b x S_b with diagonal subgroup S_b; the index is b!. Each of the two blocks is a projection orbit and has distinct internal rows, so the template is admissible. This gives 2+2, 3+3, 4+4 with index 2,6,24.

For one even block of size b, take a perfect matching with its fixed-point-free involution h. Its adjacency is a permutation matrix. Every first permutation a extends uniquely by b'=h a h, so the projection is S_b and the diagonal subgroup is the centralizer of h. The index is b!/(2^{b/2}(b/2)!)=(b-1)!!, giving 3,15,105 for b=4,6,8.

## 3. Exhaustive certificate of the small partitions

An admissible internal graph for a given orbit partition is equitable: every block induces a regular graph, and each cross block is biregular. This follows because a TF permutation preserves the number of neighbors in each block and the first projection acts transitively within each prescribed orbit. Hence enumerate all regular internal simple graphs for each block and all binary matrices with constant row and column sums for each cross block. The supplied [standalone exact Python certificate](instability-index-certificate-agent25.py) generates these directly by lexicographically assigning unassigned edges with residual-degree checks; no numerical optimization or sampling is used.

For a fixed symmetric zero-diagonal matrix with bitmask rows, reject any duplicate rows within a block. For every block-preserving a, transform each neighborhood N(i) by a. There exists a second permutation b' with (a,b') TF precisely when each transformed neighborhood equals one of the rows in the original block of i; in that case b'(i) is uniquely determined. This follows by transposing the adjacency equality; row distinctness gives bijectivity in each block. Count all successful a, all with a=b', and actual first-coordinate orbits. Reject if the orbits do not equal the partition. The quotient of the two counts is I. No assumptions about abstract group types enter the calculation.

The following table gives (enumerated equitable graphs, admissible, maximum index). For 8, reduce by simultaneous relabeling: start with all 45,936 labeled regular graphs, remove full S_8 orbits one at a time, then test one representative of each orbit. There are 22 isomorphism classes, 14,736 labeled admissible graphs, and 105 labeled maximizers (perfect matchings).

| Partition | Equitable graphs | Admissible | Max I |
|---|---:|---:|---:|
| 2 | 2 | 1 | 1 |
| 3 | 2 | 1 | 1 |
| 4 | 8 | 4 | 3 |
| 2+2 | 16 | 10 | 2 |
| 5 | 14 | 13 | 1 |
| 2+3 | 8 | 2 | 1 |
| 6 | 172 | 146 | 15 |
| 2+4 | 128 | 80 | 3 |
| 3+3 | 56 | 50 | 6 |
| 2+2+2 | 512 | 360 | 2 |
| 7 | 932 | 721 | 1 |
| 2+6 | 7568 | 1332 | 15 |
| 2+2+4 | 8192 | 4672 | 6 |
| 2+2+2+2 | 65536 | 51776 | 4 |
| 2+3+3 | 448 | 200 | 6 |
| 3+3+3 | 21952 | 15272 | 6 |
| 4+4 | 8960 | 5768 | 24 |
| 3+4 | 32 | 8 | 3 |
| 2+5 | 56 | 26 | 1 |
| 3+5 | 56 | 26 | 1 |
| 2+3+4 | 1024 | 320 | 3 |
| 8 | 45936 | 14736 | 105 |
| 3+6, nonconstant cross, canonical | 688 | 236 | 6 |

For 3+6 the nonconstant cross has row degree 2 or 4 and column degree 1 or 2. Up to permutations within the 6-block, the columns of degree 1 are two copies of each of the three unit columns; degree 2 is its complement. Enumerate these two canonical cross matrices and every regular internal graph on the two blocks. This covers all nonconstant cross possibilities up to relabeling. Constant cross contributes at most 1*15=15 by the next lemma.

## 4. Analytic bounds on the remaining cheap partitions

A cross block of coprime block sizes must be constant: if sizes a,b have respective row/column degrees r,c then ar=bc, so coprimality forces r=0 or b. More generally, consider the graph on the prescribed blocks in which nonconstant cross blocks give edges. All TF conditions factor independently over connected components; the diagonal subgroup does too, so the index multiplies. Within each component the internal row-distinctness and orbit conditions are inherited, since all other cross matrices are constant.

For t blocks of size 2, the projection is a subspace of F_2^t, because the reducedness condition gives a unique second coordinate. Swapping coordinates is an involutive linear automorphism tau of the projection; I=2^rank(tau-id), and (tau-id)^2=0. Thus I<=2^floor(t/2).

For t blocks of size 3, every nonconstant biregular cross block is a permutation matrix or its complement. Given the two coordinate permutations on any one block, they determine both permutations on its neighbors via the cross matching (in swapped order, conjugated by the matching bijection), and hence on its connected component. The diagonal condition on one block propagates throughout that component. If the permutations on the seed block are a,b, the map from a TF pair to a b^{-1} separates cosets of the diagonal subgroup: equal products for two pairs imply that their quotient pair is diagonal on the seed, and hence everywhere. Therefore a component with >=2 blocks has index <=6. A singleton has index 1 by the single-3 calculation. Overall I<=6^floor(t/2). For mixed 2/3 partitions, coprimality separates the two types, yielding the product of these bounds.

For 4+2+2+2, if the size-4 block is linked to a size-2 block, its two permutations both preserve the two-by-two split of its four vertices dictated by that nonconstant 2x4 cross matrix. Each is in a group of order 8 (permuting the two pairs and their points). Each neighbor's two permutations are determined by this pair of permutations, and propagation through matching/complement cross matrices among the 2-blocks determines the entire component. Diagonality on the 4-block propagates. The same quotient argument as above gives index <=8 for that component. The other <=2 blocks contribute <=2, yielding I<=16. If the 4-block is isolated, I<=3*2=6. For 3+3+4, coprimality separates 4 from the 3-blocks, so I<=18.

For the other partitions needed by the certificate, coprimality and the single-block/2-block table immediately give: (2,2,5) <=2; (2,7) <=1; (4,5) <=3; (2,3,5) <=1; (3,7) <=1.

## 5. Exact cost comparisons

There are finitely many integer partitions of 2 through 11 into parts >=2. For each of the six rows in the theorem (starting m=2,3,4,7,16,25), and every such partition P, the certificate either verifies its index upper bound is <m, or verifies sum_{b in P} f_b >= cost(witness) for all 0<q<=1/4. No index upper bound is needed for a partition satisfying the latter inequality. In fact the program deliberately assigns a very large index upper bound to every partition not established above, requiring its cost to dominate all relevant witnesses.

The cost comparison is an exact polynomial certificate: divide the difference by q, substitute q=x/4, and express the polynomial in the degree-4 Bernstein basis on 0<=x<=1. If its power coefficients are c_j, the Bernstein coefficient with index i is sum_{j<=i} c_j binom(i,j)/binom(4,j). Nonnegative rational coefficients certify nonnegativity on the whole interval. All comparisons pass. The witness indices span each full row interval, so this proves the table for all m<=105. For m=1, the empty template works.

## 6. Analytic asymptotics for unbounded fixed m

Let a template have active sizes b_i with total s, cost C=sum_i f_{b_i}. Reducedness gives |T|<=product b_i!. The coordinate-swap extension E=T semidirect C2 acts faithfully as a permutation group on 2s points (two copies of the active vertices). Let sigma be the swap. The conjugacy class of sigma under T has size [T:C_T(sigma)]=I. Its elements square to identity. The Frobenius–Schur inequality gives i(E)<=sqrt(k(E)|E|), where i counts elements squaring to identity. Garonzi–Maroti's conjugacy-class bound for degree 2s>=4 gives k(E)<=5^{(2s-1)/3}. Consequently
```
log I <= (1/2) sum_i log(b_i!) + O(s).
```
This bound also follows with any exponential conjugacy-class estimate; the exact constant is immaterial.

By taking X~Bin(b,rho), we have f_b<=rho b and f_b>=rho b-sqrt(b rho(1-rho)). Indeed min(X,b-X)=X-2(X-b/2)_+, and alternatively use the 1-Lipschitz function min(x,b-x): its value at rho b is rho b, and E|X-rho b|<=sqrt(b rho(1-rho)). Put x_i=f_{b_i}/rho. Then b_i/2<=x_i<=b_i by f_b>=qb and q/rho=1-rho>=1/2, and b_i-x_i=O_p(sqrt(b_i)). The mean value theorem on x log x gives b_i log b_i <= x_i log x_i+O_p(b_i), since sqrt(b_i)log b_i=O(b_i). Also sum b_i<=C/q, and sum x_i=C/rho. Therefore
```
log I <= (C/(2rho)) log(C/rho)+O_p(C),
```
using sum x_i log x_i <= (sum x_i) log(sum x_i). For I>=m this gives the desired lower asymptotic for C, including the second-order denominator by elementary inversion of u log u+O(u).

Conversely take a single even block b carrying a perfect matching. Its index (b-1)!! has log equal to (b/2)(log b-1)+O(log b) by Stirling, and its cost f_b<=rho b. Choose the smallest even b with index>=m; then b=2 log m/(log log m-log log log m+O(1)). This gives the matching upper asymptotic and proves the claim.

Reference: M. Garonzi and A. Maroti, [On the number of conjugacy classes of permutation groups](https://arxiv.org/abs/1407.5827). No novelty claim about this known input. The table and asymptotic are new candidate applications of the finite-template theorem in this repository; wider priority and independent proof review pending.
