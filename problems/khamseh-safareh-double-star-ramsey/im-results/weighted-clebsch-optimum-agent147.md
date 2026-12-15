# Exact weighted Clebsch blow-up optimum, with high-degree exceptions

Agent 147, 2026-12-15. **Author-level finite companion theorem and stronger finite lower bound for P9.2.** This does not resolve the unrestricted balanced limit. The underlying 16-point Clebsch decomposition and its application are credited to the preceding [A55 construction](directional-limits-and-codegree-blowups-agent55.md); the new results are the exact optimization over all full-support unequal blow-ups, exclusion of high-degree exceptions in this family, quantitative stability, and the improved finite bound. No claim that these refinements settle an original question or deserve a separate original count.

## 1. Statement

Let `a>=1`, `L=2a+1=14q+r`, where `q=floor(L/14)` and `r in {1,3,5,7,9,11,13}`. On F_2^4 use the three difference classes
```
S0 = {1,2,4,8,15}
S1 = {3,5,7,10,11}
S2 = {6,9,12,13,14}
```
from A55. A **full-support blow-up** replaces all 16 vertices by nonempty classes of integer sizes w_i; interclass edges have their template color, and intraclass edges have completely arbitrary three-colorings.

**Theorem A.** For a>=7, the largest n for which such a blow-up can avoid every D(a,a) using at most two colors is exactly
```
n0 = 16q+r = 2a+1+2 floor((2a+1)/14).
```
The balanced class sizes q and q+1 achieve n0, with *any* intraclass colors. For 1<=a<=6 no bad full-support blow-up exists (n>=16).

Consequently, without restricting the ambient coloring,
```
R_3(a,a) >= 2a+2+2 floor((2a+1)/14)   (a>=7).
```
This improves the previous 16 floor((2a+1)/14)+1 lower bound by exactly r at these parameters. It does not improve the established lower asymptotic constant 16/7.

**Theorem B.** In any bad full-support blow-up of order n=2a+m+1, m>=1, if lambda=m/n>3/25 then no vertex has any color-degree >=a+m. In particular lambda<=1/8, and at normalized class weights W_i=w_i/n,
```
(15 lambda-1)/14 <= W_i <= 1-15 lambda/2.
```
For lambda=1/8-epsilon>3/25 this is
```
1/16-15 epsilon/14 <= W_i <= 1/16+15 epsilon/2.
```
Thus even allowing arbitrary internal colorings and arbitrary positive unequal weights, the only limiting optimal weight vector of this template is uniform. The result requires full support; it is not asserted for arbitrary deleted template classes or other templates.

## 2. Exact reduction

For each distinct pair x,y and color c different from the color of xy, a c-avoiding D(a,a) exists with centers x,y iff each center has at least a available neighbors besides the other center and the union of the two allowed leaf sets has at least 2a elements. These conditions suffice by the two-set allocation argument: take as many leaves as possible from the first set outside the second, then use their intersection while retaining at least a elements of the second. With n=2a+m+1, badness means at least one of
```
d_c(x)>=a+m,   d_c(y)>=a+m,   common_c(x,y)>=m.
```
A vertex satisfying the first condition is called high in c.

For a template vertex i let H(i,c) be its closed color-c template neighborhood, containing i and its five color-c neighbors. For a vertex in class i that is high in c, the sum of sizes over H(i,c) is at least a+m+1, because the vertex itself is counted in this closed class sum but not in its degree. For a cross-class pair i,j with template edge different from c, the common c-neighbors are *exactly* the union of its two common c-neighbor classes k,l: an intraclass vertex in i has its edge to j in the non-c template color, and conversely. This is independent of every internal coloring. The ten unordered xor sums of two distinct elements of S_c are precisely the ten nonzero elements outside S_c, so every non-c pair has exactly two common c-neighbor classes; the color graph is triangle-free.

Since every class is nonempty, choose one actual vertex from each, with a prescribed high vertex chosen if one exists. There are 240 necessary three-way clauses (one for each cross-class pair and each of its two nonedge colors). With the notation w(U)=sum of sizes over U, every clause says at least one of
```
P(k,l): w({k,l}) >= m,
H(i,c): w(H(i,c)) >= a+m+1,
H(j,c): w(H(j,c)) >= a+m+1.
```
There are only 168 distinct indexed inequalities: 120 unordered pair inequalities P and 48 closed-neighborhood inequalities H. We allow all these inequalities whenever they hold numerically; no assumption about a unique high flag or consistent internal degree labels is needed. This is a relaxation, so its infeasibility is sufficient.

The translation action on F_2^4 and the linear color rotation
```
0,3,5,6,10,9,15,12,11,8,14,13,1,2,4,7
```
(list of images of 0..15) make all prescribed high roots equivalent to H(0,0). The verifier checks linearity, bijectivity and the cyclic action on the three difference sets literally.

## 3. Exact branching certificate

The self-contained [standard-library verifier](../sims/verify_weighted_clebsch_agent147.py) contains a compressed JSON certificate (mere data). Its full decoded tree has 205 nodes, including 137 leaves. At the root require H(0,0). At each internal node it selects one of the 240 clauses and gives all three children, adjoining each of its three inequalities respectively. Every feasible vector reaching that node must reach at least one child. At a leaf the certificate gives positive rational coefficients y_U on inequalities encountered on that path. The exact checker verifies each referenced inequality is present, and
```
sum_{U containing i} y_U <= 1  for every i=0..15.
```
Write h for the sum of the coefficients of H-inequalities and p for the sum of the coefficients of P-inequalities. Multiplying inequalities by the nonnegative coefficients and adding is sound by the coverage bound. Thus for normalized weights summing to 1, high threshold at least (1+lambda)/2 and pair threshold lambda, one obtains
```
1 >= h(1+lambda)/2 + p lambda.
```
Indeed the actual normalized high threshold is (a+m+1)/n=(1+lambda+1/n)/2, which is at least (1+lambda)/2. At every leaf the exact checker establishes
```
14h/25+3p/25 >= 1,   h/2+p>0.
```
The right side therefore exceeds 1 if lambda>3/25. This proves the high exclusion in Theorem B. The maximal critical lambda among the leaves is exactly 3/25, and the minimum contradiction margin at lambda=1/8 is 1/48.

The tree was found by floating-point linear programming and three-way branching; numerical output is NOT a premise of the proof. Only the explicit exact rational leaf checks and exhaustive clause branching are used. The checker uses Python integers and Fraction, checks all 168 set identities, 240 clauses, the color rotation, and all 137 leaves; it imports no solver. A generator is not needed for replay. To independently reproduce, run from the repository root
```
python3 problems/khamseh-safareh-double-star-ramsey/sims/verify_weighted_clebsch_agent147.py
```
Local expected output:
```
PASS: 168 inequalities, 240 clauses, 205 nodes, 137 exact contradiction leaves
max critical lambda: 3/25
minimum q slope: 1/3
minimum d slope: 1
minimum finite gap q>=1: 2/3
minimum finite gap q=0, n>=16: 22/3
minimum normalized gap lambda=1/8: 1/48
PASS: all residue cases
```
Local exact verifier SHA-256: 6ffebb3eeb7a66afe5422e07070ac1c1c36364138a443fb4e09ddefd39a2fc95. Independent mathematical review and fresh remote replay pending.

## 4. Finite high exclusion over the entire claimed range

Now assume n>n0 and n>=16. Put d=n-n0-1>=0. Since L=14q+r,
```
n=16q+r+1+d,
m=2q+1+d,
a+m+1=9q+(r+3)/2+d.
```
Full support means w_i>=1. Apply the same nonnegative leaf multipliers to x_i=w_i-1>=0. Each H-set has six elements and each P-set two, so the coverage inequality gives
```
n >= 16 + h (9q+(r+3)/2+d-6) + p (2q+1+d-2).
```
The amount by which the right side exceeds n is affine in q,r,d, with q slope 9h+2p-16 and d slope h+p-1. The certificate checks both slopes are positive at every leaf (minima 1/3 and 1). For q>=1 and d>=0 it suffices to check q=1,d=0,r=1 and r=13; each margin is strictly positive (minimum 2/3). If q=0, full support n>=16 implies d>=15-r, and it suffices to check q=0,d=15-r,r=1 and r=13 (minimum 22/3). All coefficients and endpoint margins are verified as rational numbers in the same checker. A high root in any bad full-support coloring with n>n0 would reach a contradictory leaf. Hence all vertices are low in all colors.

## 5. All-low exact optimum and stability

When there are no high vertices, every one of the pair inequalities holds. To see the list covers *all* unordered pairs of classes {k,l}, choose any c different from the template color of kl. Its two common c-neighbor classes i,j cannot be adjacent in c (otherwise they and k form a c-triangle). Thus the common c-neighbor classes of i,j are exactly k,l. Hence every pair of weights satisfies w_k+w_l>=m.

If n=16u+s with 0<=s<16, the largest possible sum of the two smallest positive integer class sizes is
```
f(n)=2u+[s=15].
```
For s<=14, a sum at least 2u+1 requires the smallest class at least u+1 (impossible since n<16(u+1)), or the second-smallest at least 2u+1 minus the smallest. With the smallest <=u, the total is then at least u+15(u+1)=16u+15, again impossible. At s=15 a sum at least 2u+2 likewise implies total at least 16u+16, impossible. Balanced weights attain the displayed bound. The function n-f(n) is nondecreasing (the residue changes make f increase by either 0 or 1). At n0=16q+r, r odd<=13, f(n0)=2q, and n0-f(n0)=L. At n0+1, f has not increased, so n-f(n)>=L+1 for all n>n0. The necessary condition m=n-L<=f(n) is impossible. This proves the upper bound in Theorem A, including q=0 when all full-support n>=16 exceed n0.

For q>=1, take r classes of size q+1 and the other 16-r classes of size q. Then n=n0, m=2q, and a cross-class non-c pair has at least 2q common c-neighbors. Same-class pairs have at least 5q common external c-neighbors. In every case the leaf-union obstruction holds irrespective of the degrees or internal colors. Thus n0 is attained. For a>=7 the new finite lower bound follows.

Finally with normalized weights W_i summing to one and all pair sums at least lambda, let W_min be the minimum. The other fifteen weights are each >=lambda-W_min, so 1>=15lambda-14W_min. For the upper bound, sum all pair inequalities among the other fifteen vertices; every such weight appears 14 times, so their total is >=15lambda/2. Hence W_i<=1-15lambda/2. Summing all 120 pair inequalities also yields lambda<=1/8. This proves Theorem B and uniform limiting rigidity.

## Scope, next direction

The exact certificate rules out improving 16/7 by changing positive class weights or intraclass colorings of this full-support template, even through high-degree exceptions. The stronger finite lower bound is unconditional. The global P9.2 constant can only be improved by a genuinely different structure (including possible proper subtemplates), not by an unequal positive weighting of this one. This is independent of A48's larger flag upper-bound program. Request an independent check of the exact 205-node certificate and its graph-to-inequality reduction. No new complete-original count.
