# Exact census and a unique-diameter construction (Agent 6, 2026-12-10)

Conjecture 2 of Hafidh–Primaskun–Simanjuntak, arXiv:1908.05879, repeated as Problem 3 of Farhan–Klavžar–Kuziak–Yero, arXiv:2607.10311, asks whether every finite-multiset-dimensional tree on n vertices has md(T) <= n-diam(T)+1. Every vertex, including a marked vertex, must have a distinct multiset of ordinary distances to the marked set.

## 1. Complete enumeration through 20 vertices

NetworkX 3.6.1 nonisomorphic_trees generates every unlabeled tree. The C++ verifier computes all distances by BFS and checks all possible mark sets in increasing cardinality. A vertex with three or more pendant leaf neighbors forces infinity (two have the same membership in any set and hence identical profiles). With exactly two such neighbors a resolving set marks exactly one; swapping the leaves is an automorphism, so fix one marked and one unmarked without loss. Size two cannot resolve its own two marks. For diameter at most two, only P3 is finite at order >=3. Otherwise exhaust all remaining mark subsets. Encode each histogram as an unsigned 128-bit integer using b=ceil(log2(n+1)) bits per bin, with no possible carry, since there are at most n marks.

| n | unlabeled trees | finite md |
|---:|---:|---:|
|3|1|1|
|4|2|1|
|5|3|2|
|6|6|4|
|7|11|7|
|8|23|14|
|9|47|27|
|10|106|58|
|11|235|126|
|12|551|290|
|13|1301|665|
|14|3159|1564|
|15|7741|3703|
|16|19320|8938|
|17|48629|21742|
|18|123867|53539|
|19|317955|132792|
|20|823065|332139|

Every finite case obeys the conjectured inequality. Maximum md(T)-(n-diam(T)+1) equals 0 at n=5,...,20 and -1 at n=3,4. The finite counts for 6 through 10 agree with Table 1 of the original paper. Run from sims:
```sh
g++ -O3 -std=c++17 census.cpp -o census
python -u enumerate-trees.py 3 20 | ./census
```
The initial run printed an incorrect maxdelta for P3 because the bound variable was assigned after an early return; the source here assigns the bound first. This affected only that one reporting field.

## 2. Structural theorem for unique diameter

Let P=(p_0,...,p_D) be the unique diameter path, D>=3, and c=n-(D+1) be the off-path count. Write i(v) for the projection index of v on P and t(v) for its distance from P. Let B be a subset of off-path vertices separating every pair of distinct vertices with the same (i,t). Such B exists whenever md(T) is finite: take the off-path part of any full resolving set, since all path marks are equidistant from each pair of that type. Only marks in the rooted group at that projection can distinguish such a pair.

**Theorem.** A full resolving set exists contained in B plus at most three path vertices. Two suffice if D is odd and |B| odd, or if D is even and the counts of marks of B on the left and right sides at distance D/2-1 from the center are unequal. Consequently md(T)<=c+3; in particular md(T)<=c+2=n-D+1 if some local B has size <=c-1, or one of the two-marker conditions holds.

Proof. Unique diameter implies every off-path vertex s satisfies t(s)<min(i(s),D-i(s)); otherwise its path to a farther endpoint equals or exceeds D, contradicting uniqueness or maximality. Select both endpoints p_0,p_D in addition to B. The largest distance from any vertex v to the marked set is its eccentricity E(v)=t(v)+max(i(v),D-i(v)): both endpoints are selected, and d(v,s)<=t(v)+|i(v)-i(s)|+t(s)<=E(v) for every s. Thus different E are separated, regardless of an additional path mark.

For distinct u,v of the same E, first suppose their projections lie on the same closed half, say i(u)=i<i(v)=j<=D/2. Then t(u)=E-D+i, t(v)=E-D+j. Put H=E-D+2j. The selected left endpoint has distance H from v and strictly less than H from u. Every other selected vertex s whose projection a<j contributes distances strictly below H to both: write b=t(s), so b<a for any off-path s and b=0 on the path (a=0 contributes only the endpoint already considered). Then d(v,s)=H-a+b<H; for u, the bound is E-D+2i-a+b if a<=i, and E-D+a+b if i<=a<j, both below H. For a=j, distances to both are at most E-D+j+b<H. Every s with a>j contributes exactly the same distance E-D+a+b to u and v. Hence multiplicities at H differ by precisely one. Reflection gives the other half. If the projection is identical then t is identical and B separates the pair; no path marker can alter that difference. This includes vertices projecting to the center of an even diameter.

For opposite halves and odd D, equal E implies opposite bipartite colors: their farthest distances to opposite endpoints equal E, and the endpoints are opposite colors. With an odd number of marks, even-distance and odd-distance counts are unequal and are interchanged between opposite colors, giving different profiles. If B has even cardinality, add any internal path vertex to make the total odd; if odd, no extra is needed.

For opposite halves and even D=2R, both vertices have center-depth q=E-R. Unique diameter implies only p_0 and p_D have center-depth R. The far endpoint contributes E, the near endpoint contributes at most E-2 since its path to the given vertex shares at least the first edge from the center. Every mark of depth at most R-2 contributes at most E-2. At distance E-1, precisely marks of center-depth R-1 outside the given vertex's central branch contribute (marks within it contribute at most E-3). For a vertex projecting on the left half, that branch is the left diameter branch; similarly on the right. Marks in any other central branch contribute equally to both. The multiplicities of E-1 therefore differ if the numbers of marks of center-depth R-1 in the two diameter branches differ. If they are equal, add p_1 (depth R-1 on the left, R>=2). This creates the necessary inequality and leaves all previous separations intact by the same arguments. QED.

Paths have md=1. The theorem covers many unique-diameter trees at the conjectured bound: if two sibling leaves both lie off P, every full resolving set omits one. If some off-path projection group is a single rooted path, its marks may be entirely omitted locally. If some group contains a leaf adjacent to P, either B already omits a vertex or B is all off-path vertices; in the latter case delete that leaf, since it becomes the unique unmarked vertex within its group and all other same-level pairs are equidistant to it. Likewise if a projection has exactly one off-path child, omitting that child from all-marked B leaves its distances identical on every fixed level. The unresolved gap in the general unique-diameter case is whether an all-marked locally resolving collection with no such simple group always permits a safe omission or an alternative two-marker construction.

## 3. A proposed shortcut is false

Take the 7-vertex tree with edges (0,1),(1,2),(0,3),(3,4),(0,5),(0,6). Diameter D=4; choose P=(2,1,0,3,4). Vertices 5,6 are twin leaves, so exactly one may be marked; thus at most two path marks would give at most three marks. Exact enumeration of the 35 three-subsets finds no resolver. A minimum resolving set is {1,2,4,5}, whose sorted profiles in vertex order 0,...,6 are (1,1,2,2), (0,1,2,3), (0,1,3,4), (1,2,2,3), (0,3,3,4), (0,2,3,3), (2,2,3,3). Hence md=4=n-D+1, but three marks on this diameter path are necessary. This refutes the stronger two-path-marker approach, not the conjecture.

## 4. Next steps

The unique-diameter construction suggests attacking the all-selected local omission case and then the failure of strict same-side shell separation in trees with multiple diameters. Finite checks do not imply the conjecture. No exhaustive priority claim is made for this structural partial theorem; independent review pending.
