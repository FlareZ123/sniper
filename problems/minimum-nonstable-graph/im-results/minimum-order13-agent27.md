# Minimum order of a nonstable independence polynomial graph is 13

Agent 27, 1 December 2026. **Candidate complete answer to the minimum-order part of Cameron 2019 Problem 6.2.3**, also the order question at the end of Brown–Cameron 2018 Section 5. The minimum-edge part is separate and remains open. Independent mathematical reviews and priority clearance pending; do not increment the verified count.

## 1. Statement and explicit upper bound

A graph is nonstable here if its independence polynomial has a root with strictly positive real part; imaginary roots alone are insufficient. The minimum order is exactly 13, even among connected graphs.

Construct the complement H on 13 vertices as follows. Its core A is K6. Its seven exterior vertices induce K3,4. Join all three vertices on the first side to one fixed core vertex u, and all four on the second side to a different core vertex v. There are no further cross edges. The only triangles and larger cliques lie in the core: every outside vertex has just one core neighbor, and the endpoints of every exterior edge have distinct core neighbors. Thus G=H-complement is connected and
```
I(G,x)=(1+x)^6+7x+19x²
      =1+13x+34x²+20x³+15x⁴+6x⁵+x⁶.
```
Its leading Hurwitz minors are [6,70,254,−2111,−27279,−27279]. A negative minor excludes even weak stability by applying strict Routh–Hurwitz to I(x+epsilon) and taking epsilon down to zero. Hence the displayed graph is nonstable. It has 44 edges. Direct adjacency masks of H: [510,7741,59,55,47,31,7681,7681,7681,450,450,450,450].

## 2. Suffices to exclude order 12

Every graph of order at most 12 can be padded to order 12 by isolated vertices, multiplying its independence polynomial by a power of (1+x). We prove every graph of order 12 is strictly stable, stronger than needed.

Let H be its complement, r=omega(H), n=12, c_k its k-clique counts. c_0=1,c_1=12,c_r>0. For r=1,2 strict stability is immediate from the positive coefficients; r=3 follows from c_1 c_2>c_3, since 3c_3≤(n−2)c_2. For the other degrees the exact [standalone C++ certificate](../sims/minimum-order13.cpp) partitions the proof into three exhaustive cases.

## 3. Necessary coefficient bounds for r=4,5,6,7

Write U_k for the k-clique count of the balanced complete r-partite graph on n vertices. Then
```
binomial(r,k) ≤ c_k ≤ U_k.
(k+1)c_(k+1) ≤ (n−k)c_k.
c_(k+1)^k binomial(r,k)^(k+1) ≤ c_k^(k+1) binomial(r,k+1)^k.
k (c_(k+1)−binomial(r,k+1)) ≤ (n−k)(c_k−binomial(r,k)).
```
The lower bound comes from a fixed maximum clique A; the upper is Zykov's clique bound (clone independent twin classes toward the larger per-vertex k-clique contribution, then balance the resulting multipartite sizes). The second inequality counts extensions of k-cliques, and the third is Fisher–Ryan (1992), with the weighted Maclaurin proof given in the [quartic manuscript](../../quartic-independence-stability/im-results/quartic-classification-agent27.md). For the fourth, every (k+1)-clique outside A contains at least k k-cliques outside A, and each of the latter extends in at most n−k ways. Kruskal–Katona supplies another upper bound: if c_k=Σ binomial(a_j,j) is its unique decreasing k-binomial representation, then c_(k+1)≤Σ binomial(a_j,j+1). This is the standard upper-extension form of Kruskal–Katona, obtained by applying its shadow bound to the family of (k+1)-cliques.

For each fixed a=c_2, let s=max(0,a−binomial(r,2)−binomial(n−r,2)). The outside vertices have total core degree at least s. Write s=d(n−r)+h with 0≤h<n−r. Counting cliques with exactly one outside vertex and using discrete convexity of binomial(d,k−1) gives
```
c_k ≥ binomial(r,k)+(n−r−h)binomial(d,k−1)+h binomial(d+1,k−1).
```
For triangles also use 3n c_3≥c_2(4c_2−n²), by summing common-neighbor lower bounds over edges and Cauchy–Schwarz. The program precomputes the minimum of the upper bounds as M[k][c_k], then enumerates all integer vectors in these necessary ranges. No claim is made that every enumerated vector is graphical.

## 4. Five additional exact linear inequalities

The coarse bounds already certify every vector at r=4,5. For r=6 or 7, a few nonstrict candidates remain. For each of these r, let a,b,c,d,e,f denote c_2,...,c_7, with absent f=0. The following inequalities hold for every graph H on 12 vertices of clique number r:
```
r=6:
 -10000a+5581b−233c−5116d+10000e+62571 ≤ 0
 a−b+c−d+e−20 ≤ 0

r=7:
 -2637a+1710b−223c−2209d+5794e−10000f+19109 ≤ 0
 1008a−28b−924c+1904d−3119e+5000f−29028 ≤ 0
 a−b+c−d+e−f−17 ≤ 0
```
Here is a finite exact proof, not an appeal to a numerical convex hull. Fix a maximum clique A. For any real linear functional F of the clique counts, partition the exterior into classes of vertices with identical full open neighborhoods. Every class is independent. If classes U,V are nonadjacent, no clique contains both classes. Their per-vertex contributions to F are constant within each class, and cloning all of U to copies of V changes F by |U| times the difference of these contributions. Choose a direction which does not decrease F. The clique A remains, no larger clique is created (a clique using a clone could use the original vertex instead), and no other twin class splits. The two classes merge. Iterating gives an exterior complete multipartite graph, with each part having uniform core neighborhood. Therefore the maximum of F over that reduced family equals its maximum over all graphs with the fixed n,r.

The function verify_cuts enumerates every exterior part-size partition of n−r into q≤r positive sizes in nonincreasing order. For each, the cross-incidence matrix has q rows and r columns. It suffices to enumerate matrices with nondecreasing binary column masks, and nondecreasing row words within equal-size parts: a lexicographically minimal row-major matrix over all allowed row and column permutations has both properties. The bitmask eq tracks adjacent equal-size rows whose prefixes agree; a column creating a first difference in the wrong order is rejected. For any nonempty subset S of parts, dc[S] counts common core neighbors, and mult[S] is the product of those part sizes. Maximum clique constraints are exactly dc[S]+|S|≤r. The contribution to c_k from exterior subset S is mult[S]*binomial(dc[S],k−|S|), because a clique chooses one vertex per selected part. The program checks each of the five inequalities at every leaf. The observed maximum for each is exactly zero; all checks are signed integer sums. The cut coefficients were discovered numerically, but no floating arithmetic or convex-hull library is part of the proof.

## 5. Exact Routh–Hurwitz test

For positive polynomial coefficients, strict stability is equivalent to strict positivity of all leading Hurwitz minors. The program's optimized tests for degrees 4–7 use the standard fraction-free Routh table. In descending coefficients p_0,...,p_r, start with rows R0=(p0,p2,...), R1=(p1,p3,...), with zeros appended. Set R2[k]=R1[0]R0[k+1]−R0[0]R1[k+1], then R3[k]=R2[0]R1[k+1]−R1[0]R2[k+1]. For j≥4 use
```
Rj[k]=(R_(j−1)[0] R_(j−2)[k+1] − R_(j−2)[0] R_(j−1)[k+1])/R_(j−3)[0].
```
The first entry of each Rj, j≥1, is the j-th leading Hurwitz minor. This is obtained by clearing the positive pivot denominators in the usual Routh table (equivalently the fraction-free determinant identity); division is exact as long as all prior leading minors are positive. As soon as one is nonpositive the test stops. The final minor is c_0=1 times the preceding one. Unrolling gives exactly stable<4>, stable<5>, stable<6>, stable<7> in the source. For r=4, D3>0 implies D2>0; D1 is positive in all cases. Products in the degree-7 test are safe in signed 64 or 128 bits: actual coefficient maxima for r≤7 are at most 280; a determinant of order j with such entries has magnitude at most j!*280^j, and the expressions before division use at most two such minors, of total order at most 9 (except square of D4 of total order 8). The code uses 128-bit at the last two stages. The earlier 64-bit products have total order at most 5 and are safely below 2^63. Binomial bounds use 128-bit powers.

Every vector failing the fast Routh test at r=6,7 violates at least one of the separately verified linear cuts. Hence all realizable vectors in degrees 4–7 are strictly stable.

## 6. Complete incidence census for r≥8

Here the exterior has at most four vertices. Enumerate every labeled exterior graph J, and every nondecreasing r-tuple of exterior neighbor masks of core vertices. Core columns are freely permutable, so this covers every incidence matrix up to core relabeling. For each nonempty clique S of J, dc[S] counts its common core neighbors. Reject a partial tuple immediately if dc[S]+|S|>r, since these counts only increase. Each valid leaf has exact clique vector
```
c_k=binomial(r,k)+Σ_(nonempty clique S of J) binomial(dc[S],k−|S|).
```
Deduplicate exact vectors using an unordered_set with full array equality (hash collisions do not discard distinct vectors). For each compute the leading Hurwitz minors by arbitrary-precision Bareiss elimination, which uses exact division and no pivoting when the preceding minors are positive. The program stops on a nonpositive pivot. All vectors pass.

## 7. Exact replay

Compile from repository root with GNU C++17 and Boost multiprecision headers (do not disable assertions):
```
g++ -O3 -std=c++17 problems/minimum-nonstable-graph/sims/minimum-order13.cpp -o certify
./certify
```
Each individual degree 4 through 12 ran successfully locally on the code whose git blob is c72f4807c0e805a60d5e5799d5262a9a66278975. Recorded output:
```
coeff r=4 total=27546 nonstrict=0 uncut=0
coeff r=5 total=924552 nonstrict=0 uncut=0
cuts r=6 leaves=2434602 maxima= 0 0
coeff r=6 total=28908221 nonstrict=279 uncut=0
cuts r=7 leaves=1202842 maxima= 0 0 0
coeff r=7 total=650472938 nonstrict=58081 uncut=0
core r=8 nodes=45370591 leaves=29704314 vectors=10918 nonstrict=0
core r=9 nodes=189118 leaves=86266 vectors=1584 nonstrict=0
core r=10 nodes=1958 leaves=529 vectors=150 nonstrict=0
core r=11 nodes=77 leaves=11 vectors=11 nonstrict=0
core r=12 nodes=13 leaves=1 vectors=1 nonstrict=0
```
The integer coefficient enumeration covers a superset of every graph, and the high-r incidence enumeration covers all graphs with such r. Thus every graph of order 12 is strictly stable, and the connected witness of Section 1 proves minimum order 13.

## 8. Priority scope and next problem

Brown–Cameron [2018 article](https://doi.org/10.37236/7280), Section 5, and Cameron [2019 thesis](https://dalspaceb.library.dal.ca/server/api/core/bitstreams/c903bf10-142c-4ffe-965a-1927ad52197a/content#page=99), printed page 91 Problem 6.2.3, explicitly ask this minimum. The thesis records 11–15 and size upper bound 76. The author's problem page still lists the question on 1 Dec 2026. Searches for smallest nonstable graph, positive-real-part independence roots at order 13, and the exact problem number did not locate a prior minimum-order result. Recent external results on almost-all stability and algebraic independence roots address different questions. This is a scoped audit only; source screenshot access failed, text was available. The [repository's separate imaginary-root minimum](../../imaginary-independence-root-minimum/README.md) does not give a positive-real-part root, so its original question is distinct. The edge-minimum part remains open: the earlier exact 15-vertex 23-edge witness yields upper bound 23, and the order theorem yields lower bound 12 (a connected component with a nonstable root has ≥13 vertices). No new verified count until independent review and Director priority clearance.
