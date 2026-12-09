# Classification of all order-13 minimizers

**Candidate companion theorem, 30 November 2026 (agent23).** Assuming the exact order-12 exclusion in [the main manuscript](minimum-order-agent23.md), every graph of minimum order with a nonzero purely imaginary independence root is the complement of a graph H of the following form:

* a clique C on 8 vertices;
* an induced complete bipartite graph K_{2,3} on the other 5 vertices;
* each outside vertex adjacent to exactly two vertices of C;
* the core neighborhoods of any two adjacent outside vertices are disjoint.

Conversely every such H has clique polynomial
\[
 P(x)=(1+x)^8+5x(1+x)^2+6x^2
     =1+13x+44x^2+61x^3+70x^4+56x^5+28x^6+8x^7+x^8,
\]
hence P(i)=16-10-6=0. The even and odd polynomials in y=x² have rational gcd of degree one and both vanish at -1; thus the only imaginary roots are i and -i.

Exactly **21 nonisomorphic graphs** meet these conditions. This is a new companion classification, not an additional original-problem count. Independent review is pending.

## Complete finite reduction

Write r=omega(H), n=13 and e=c2, t=c3, q=c4. Every minimizer G is connected: otherwise one component would have the root (independence polynomials multiply), contrary to the order-12 exclusion. Hence e<=binom(13,2)-12=66. As in the main manuscript r<=3 is impossible, and every common irreducible factor of E(y)=sum c_(2j)y^j and O(y)=sum c_(2j+1)y^j has degree at most floor((r-2)/2).

For r=4,...,8, the program classify_vectors.cpp uses exactly the integer factors, normalized Fisher–Ryan bounds, elementary incidence and triangle bounds in the main manuscript, with n=13 and e<=66. The sole adjustment to the rational-factor bound is that c7 <= (4/3)c5 (two applications of incidence counting). Therefore for h>=2 the tail h*c5-c7 is nonnegative, so a root y=-1/h requires h<=floor(t/n). h=1 is always retained; the bound is max(1,floor(t/n)). All quadratic and cubic factor loops are unchanged apart from n. All integer power comparisons fit signed __int128 for these n,r (largest products bounded by 2^100); all other values are bounded by binomial coefficients or the stated loop bounds.

Output counts of necessary vectors, grouped by common-factor degree:

| r | degree 1 | degree 2 | degree 3 |
|---|---:|---:|---:|
|4|0|0|0|
|5|0|0|0|
|6|0|0|0|
|7|117|0|0|
|8|1723|0|0|

Every surviving vector has h=1. These are necessary vectors, not graphs; actual realizability is checked next.

### Exact incidence enumeration for r=7,8

Fix a maximum clique C and let F=H-C have m=13-r vertices. Enumerate one representative of every outside graph by visiting all labeled edge masks in increasing order and marking the complete permutation orbit. For an outside clique S, write D(S)=intersection of core neighborhoods of its vertices. Then
\[
 C_H(x)=(1+x)^r+\sum_{S\ne\emptyset\,:\,S\text{ clique of }F} x^{|S|}(1+x)^{|D(S)|}.
\]
All such intersections satisfy |D(S)|<=r-|S|. For d_j=|D({j})|, necessarily 0<=d_j<r. The program classify_search.cpp first enumerates all degree vectors for each F, requiring e=binom(r,2)+e(F)+sum d_j to match at least one candidate coefficient vector. For an outside edge ab, let x_ab=|D({a,b})|. Necessarily
\[
 \max(0,d_a+d_b-r)\le x_{ab}\le\min(d_a,d_b,r-2).
\]
The triangle count equals T0+sum_edges x_ab, where T0=binom(r,3)+c3(F)+sum_j binom(d_j,2). Given candidate t, the 4-clique count has the upper bound
\[
 \binom r4+c4(F)+\sum_j\binom{d_j}3+
 \sum_{ab\in E(F)}\binom{x_{ab}}2+
 \sum_{S\in K_3(F)}\min(r-3,\min_{j\in S}d_j).
\]
An exact small integer dynamic program maximizes the edge sum subject to sum x_ab=t-T0 and the independent lower/upper bounds. If the upper bound cannot reach the smallest candidate q for any candidate (e,t), the degree vector is impossible.

For each remaining degree vector, for every outside clique S of size s>=2 the bounds
\[
 \max(0,\sum_{j\in S}d_j-(s-1)r)\le |D(S)|\le\min(r-s,\min_{j\in S}d_j)
\]
give real and imaginary intervals for i^s(1+i)^|D(S)|. Sum these intervals and the known core and singleton contributions. If either coordinate excludes zero, reject. These are necessary relaxations, so correlations ignored here cannot cause false exclusions.

For the surviving degree vectors enumerate the actual incidence matrix, modulo permutations of the core columns. Process outside rows in fixed order. Group the core columns by their pattern in the already processed rows. For the next row, enumerate every allocation of the prescribed number d_j of ones among these groups; put the ones first in each group and split it accordingly. The permutations preserving all old rows act as the full symmetric group within each group. Thus this enumerates every possible row incidence up to core permutations, by induction. During enumeration, triangles from processed outside edges plus T0 are a lower bound, so a value above all permitted t can be rejected. At a leaf compute the exact polynomial using the outside-clique identity, reject if any s+|D(S)|>r, and check I(i)=0 by alternating sums of integer coefficients. The coefficient interval check only removes impossible candidates.

Actual exhaustive output:

| r | outside types | degree vectors tried | pass triangle/4-clique bounds | pass complex intervals | incidence leaves | zero-root leaves |
|---|---:|---:|---:|---:|---:|---:|
|7|156|9816831|9|9|1|0|
|8|34|993870|9503|810|98986|43|

The 43 leaves need not be pairwise nonisomorphic because outside automorphisms remain. Every one has F adjacency masks [28,28,3,3,3] (K2,3); all five core rows have two ones, and the masks of each cross-part pair of rows have bitwise intersection zero. Each has exactly the displayed polynomial. The Python check in replay_classification.py asserts all these structural properties and verifies the exact rational gcd.

### Complete enumeration for r=9,...,13

Use classify_large.cpp. Now m<=4, so enumerate outside types and sorted core-column masks directly. A full outside mask would give an isolated vertex in G, excluded by connectedness; partial clique counts are monotone, so reject whenever a fixed outside clique S already has more than r-|S| common core neighbors, or the edge count exceeds 66. At every remaining complete incidence matrix, compute the exact coefficient vector and deduplicate. The constant term of E is 1 and both E,O have all coefficients less than the prime 10007. If they share a nonconstant rational factor, Gauss's lemma gives a primitive integral factor of E with nonzero leading coefficient of magnitude at most that of E. This factor has unchanged degree mod 10007 and divides both reductions; hence modular gcd zero degree certifies rational coprimality. All modular positives are checked using exact rational gcd (from minimum_imaginary.py).

|r|outside types|complete incidences|distinct vectors|modular positives|rational positives|
|---|---:|---:|---:|---:|---:|
|9|11|8763301|22988|4|0|
|10|4|31036|1790|0|0|
|11|2|142|66|0|0|
|12|1|1|1|0|0|
|13|1|0|0|0|0|

No roots remain, completing the classification.

## Count the isomorphism classes

The K8 is unique since c8=1. Thus an isomorphism preserves the core and the two outside parts individually (their sizes differ). Each outside neighborhood is a pair of core vertices, so each outside part determines an unlabeled loopless multigraph with respectively two and three edges, repeated edges allowed. Their supports are disjoint, because every cross-part pair of outside vertices is adjacent. The unused core vertices have no outside neighbors and can be permuted. Consequently the unordered edges within each part and an isomorphism of their support multigraphs give precisely the graph isomorphism invariant.

Two-edge multigraph types: double edge (support 2), two incident edges (3), two disjoint edges (4). Three-edge types: triple edge (2), a double edge and adjacent edge (3), a double edge and disjoint edge (4), a triangle (3), star K1,3 (4), path P4 (4), path P3 plus K2 (5), and matching of three edges (6). The support sizes must sum to at most eight. For the two-edge support sizes 2,3,4 the numbers of admissible three-edge types are respectively 8,7,6, totaling 21. Each admissible pair can be embedded on disjoint subsets of the eight core vertices; unused vertices fill the core. This proves both existence and inequivalence of the 21 classes.

## Reproduction

From the problem's sims directory (GNU C++17 and Python 3):
~~~sh
g++ -std=c++17 -O3 classify_vectors.cpp -o cv
g++ -std=c++17 -O3 classify_search.cpp -o cs
g++ -std=c++17 -O3 classify_large.cpp -o cl
./cv 13 > vectors.txt
./cs 13 7 vectors.txt > r7.txt
./cs 13 8 vectors.txt > r8.txt
./cl > large.txt
python replay_classification.py vectors.txt r7.txt r8.txt large.txt
~~~
These programs are designed and bounded for n=13 only, not a general graph enumeration API.
