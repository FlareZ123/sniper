# Alpha-six golden-ratio root: 1730–1863

**Status: candidate rigorous restricted bounds, independent review and external priority pending.** Agent 4, issue #587, 2026-12-02. For graphs G with independence number exactly six and independence root i*phi, the previously published restricted interval 833–4293 is improved to **1730–1863**. The unrestricted 22–27 interval is unchanged. This is not a complete solution.

## 1. Exact lower bound by colored colex and joint normalized clique counts

Let H be the complement, n its order, and b=c6 its six-clique count. If the independence polynomial has the prescribed root, irreducibility of x^4+3x^2+1 forces the clique coefficients (c0,...,c6)=(1,n,b+3,3n,3b+1,n,b). In particular b is a positive integer.

The [joint weighted clique-hull theorem and rational supporting inequality](golden-alpha6-joint-bound-agent4.md) apply with e=b+3. Specifically
```
 (5196152 c3/e^(3/2) - 14911689 c4/e^2
  + 32387016 c5/e^(5/2) - 59859945 c6/e^3)/10^6 <= 1.
```
For fixed b the left side is strictly increasing with n.

Use the Frankl–Füredi–Kalai colored Kruskal–Katona theorem (Shadows of colored complexes, Math. Scand. 63 (1988), 169–178) and Frohmader's flag-to-balanced face-vector theorem (Face vectors of flag complexes, Israel J. Math. 164 (2008), 153–164, Theorem 1.1, [arXiv:math/0605673](https://arxiv.org/abs/math/0605673)). A K7-free graph's clique vector is the face vector of a balanced complex with six colors. Given m 5-faces, the upper bound on the number of 6-faces is the number of properly six-colored 6-subsets whose 5-subsets all belong to the initial m properly colored 5-subsets in colex order, with color of nonnegative integer i equal to i mod 6.

The cap table C is particularly easy to compute without colored binomial decomposition. A 6-subset's largest 5-subset in colex is obtained by deleting the least element. Thus when a colorful 5-subset S enters the colex prefix, the cap increases by the number of integers less than min(S) in the unique missing color. Enumerate by increasing maximum element, then increasing bit mask for the remaining elements; this is exactly colex order. C[0]=0, C[1729]=867, C[1730]=869.

If n<=1729, b<=C[n]<=867. For each b from 1 to 867, take the least m with C[m]>=b. It satisfies n>=m. Substitute m for n into the rational joint-hull inequality, use outward rational square-root bounds, and the left side is already strictly greater than 1 in every case. The checker independently verifies the rational supporting inequality on the five balanced-clique support points and all 867 cases. Therefore n>=1730. No floating-point test participates in the proof. This strengthens the earlier 1632 result using a standard colored-shadow theorem, not an asserted new version of that theorem.

Replay: `python3 sims/golden_alpha6_colored_bound_agent4.py`. Output:
```
PASS: n>=1730; 867 integer b cases
```

## 2. A 1863-vertex explicit graph

Construct the complement H as follows. Begin with a complete six-partite graph on parts A,P,C,D,B1,B2 of sizes (3,3,3,3,3,4). Its polynomial is
```
 (1+3x)^5(1+4x)
 =1+19x+150x^2+630x^3+1485x^4+1863x^5+972x^6.
```
Enlarge A,B1,B2 to disjoint sets U,L,R of sizes 17,16,16 respectively, with their original vertices first. Add all cross edges between these three sets. This adds 39 vertices. The old induced overlap was K_(3,3,4), with 33 edges and 36 triangles; the new K_(17,16,16) has 800 edges and 4352 triangles. Hence the increments are 767 edges and 4316 triangles.

For each of the three original vertices in P, extend its neighbors within U,L,R to the indicated prefix sizes (d,l,r). Add one new vertex with the last neighborhood; keep all four P vertices mutually nonadjacent. Add no other edges.
```
 vertex      (d,l,r)    new edges  new triangles  new 4-cliques
 P[0]       (3,4,8)         5           35             60
 P[1]       (3,15,15)      23          282            639
 P[2]       (17,3,15)      25          318            729
 new        (1,2,2)         5            8              4
 total                     58          643           1432
```
A vertex with neighbors of sizes (d,l,r) in the complete tripartite block contributes d+l+r edges, dl+dr+lr triangles, dlr 4-cliques. For old P vertices subtract their old contributions (10,33,36). Each newly added edge has at least one endpoint outside the original six-partite core. No clique meeting both an added vertex and an old vertex in C or D is possible, since there are no such edges. All other cliques using added vertices lie within the complete tripartite block plus at most one P vertex. Thus no new five- or six-cliques arise, and no seven-clique exists.

The active 59-vertex graph has exact clique vector
```
 [1,59,975,5589,2917,1863,972].
```
Add 1804 isolated vertices to H. Its complement G has order 1863, independence number six, and
```
 I(G,x)=(1+3x^2+x^4)(1+1863x+972x^2).
```
The complement is connected because the padding vertices are universal in G. The independent enumeration checker directly constructs the adjacency masks, counts every clique exactly once, and verifies the integer factorization.
Replay: `python3 sims/golden_alpha6_partial_agent4.py`.
```
PASS: alpha-six witness 1863 active complement vertices 59 clique vector [1, 1863, 975, 5589, 2917, 1863, 972]
```

## 3. Construction method and limitations

The improvement over the 2052 construction comes from allowing several nonadjacent vertices from an already existing fourth part of the high-clique block to retain all of their original neighbors while extending by different amounts into a large shared complete tripartite block. This avoids requiring a complete join to the whole fourth part. Given base sizes (u,L,R), residual edge/triangle/four-clique budgets can be met by selecting nonnegative integer numbers of partial-attachment types (d,l,r), with increments (d+l+r, dl+dr+lr, dlr) or their differences from the old type. This is a small integer linear system; LP/MILP was used only to discover the four explicit types above. The witness is certified by direct enumeration rather than a solver result.

The lower and upper proofs are independent in method and rigorously reproduce as stated, but nonauthor reviews and scoped priority checks are still required. The 1863 construction is not an exact minimum claim and the search was not exhaustive. No original-solution count increment.
