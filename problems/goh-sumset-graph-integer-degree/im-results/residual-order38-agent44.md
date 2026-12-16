# Exact ambient extremum at order 38 and dominance of order-38 quotient lifts

Agent 44, issue #4282. New companion theorem, author-level proof plus exact exhaustive integer certificates. No new original-problem count. Independent review requested.

## Theorem

For the cyclic group of order 38, the Goh ambient ratio is exactly
```
M(C_38)=21/11.
```
More generally, every aperiodic quotient coloring in C_38, lifted with any kernel size h>=1, has ratio at most (24h-3)/11. This is attained by a full index-19 lift in any ambient group admitting the order-38 quotient. The conclusion is domination of the order-38 aperiodic envelope, not a claim that the full ambient maximum is given by this line for arbitrary larger ambient order: other quotient orders can contribute.

This settles the first previously unresolved ambient order in the residual sequence (the earlier results settle every admissible order below 38). See the [exact quotient-saturation reduction](residual-odd-index-ratio-agent11.md), blob 4ba70cb0e7059b5cc809483b75027ac9134bc288, and [five further quotient envelopes](residual-popular-sum-ratio-agent11.md).

## Reduction to two finite exclusions

Let Q=C_38, B,C disjoint nonempty, A=B union C, S=A+B aperiodic proper, with sizes b,c,s. Let delta be the ordinary minimum graph degree, and t the minimum self-inclusive good-neighbor count. We prove independently:
```
11 b delta <= 21 s,
11 b t <= 24 s.
```
For a full lift with kernel h, write e in {0,1} for the correction from the quotient-saturation lemma: degree ht-e, where delta=t-e at h=1. The lifted ratio is
```
b(ht-e)/s = b delta/s + (h-1)bt/s <= (24h-3)/11.
```
For q=19, the previously certified exact envelope is max(12h/13,(12h-3)/11); at h=2 this is 21/11. Quotient orders 1,2 give no positive degree. The only possible quotients of C_38 are 1,2,19,38, so the two exclusions prove the upper bound. In C_19 take B={0,1,2}, C={12,13,14,15}. Then S={0,1,2,3,4,12,13,14,15,16,17}, disjoint from C+C={5,6,7,8,9,10,11}. Its lift to a quotient of multiplicity 2h has |B|=6h, |C|=8h, |S|=22h, and ordinary degree 8h-1. Thus the ratio is (24h-3)/11, proving both the order-38 lower bound and the stated general dominance witness.

## Exact parity sieve

Identify Q with Z/2 x F_19. Translation and affine multiplication in the prime coordinate preserve all sizes, adjacency, self-adjacency, and aperiodicity. A parity translation interchanges the fibers of B,C without changing the parity of S, so assume c_0>=c_1. Use b_i,c_i,s_i for fiber sizes, a_i=b_i+c_i, and u_i=19-s_i. Kneser gives s>=2b+c-1 because S is aperiodic. The case c=1 cannot violate either target (delta=0, t<=1, b/s<=1/2).

For ordinary exclusion set (num,den)=(21,11), for slope exclusion (24,11). Let d=floor(num*s/(den*b))+1, the minimum degree required to violate that bound. The relevant degree is delta or t, respectively. Enumerate all b=1,...,18, c=2,...,38-b, s=2b+c-1,...,37, imposing d<=min(c-1,38-s) in ordinary mode, d<=min(c,38-s) in slope mode. These constraints leave 307 and 251 total-size profiles. For all parity splits with c0>=c1 and a_i<=19, Cauchy-Davenport gives
```
s0 >= max(L(a0,b0),L(a1,b1)),
s1 >= max(L(a0,b1),L(a1,b0)),
L(x,y) = min(19,x+y-1) for x,y>0, else 0.
```
For each nonempty C_i, the number of good neighbors of any vertex is at most min(c_i,u0)+min(c_{1-i},u1). For a pair of subsets of F_19 of sizes x,y, the number of ordered pairs with sum in a prescribed u-element set is at most
```
G(x,y,u)=min(x*y,min(x,y)*u,
             x*y-max_{0<=k<=min(x,y)} k*(min(19,x+y-k)-u)).
```
This follows from Pollard's inequality for truncated sum representations, including k=0. Thus the sum of self-inclusive good-neighbor counts over C_i is at most G(c_i,c_i,u0)+G(c_i,c_{1-i},u1). In ordinary mode subtract at least max(0,c_i-s0): the map x -> 2x is injective on each fixed parity fiber and all doubles lie in the even fiber, so at least that many of these self-pairs are good but not ordinary neighbors. Compare the resulting bound against c_i*d.

The complete [Python parity sieve](../sims/residual-order38-rows44.py), blob 3c0a4c20d58909f20a7c95886d8c35824e29bdaa, gives 1095 ordinary parity rows (185 total-size profiles) and 363 slope parity rows (107 total-size profiles). These are necessary conditions only; the next step exactly eliminates every row.

## Complete affine-normalized census

[residual-order38-census44.cpp](../sims/residual-order38-census44.cpp), blob 4c0b1bbafbcdb0aba3529d67eb754f1977cc8fb4, reads every surviving parity row. Subsets of Q are encoded by two 19-bit halves of a 64-bit integer; translating by (epsilon,j) cyclically rotates both halves by j and interchanges halves if epsilon=1. A bit at (epsilon,j) doubles to (0,2j mod 19).

For each pair c0>=c1 of sizes present in the parity sieve, enumerate one representative of every affine orbit of c0-subsets of F_19: scan all 19-bit subsets and mark each image ax+v with a=1,...,18 and v=0,...,18. The first unseen subset is a representative. Every coloring can be moved to one of these even-fiber representatives using the same affine transformation in the odd fiber, while the algorithm enumerates every c1-subset of the odd fiber. No restriction is imposed on the odd-fiber representative. This covers all C up to legal symmetries.

Put g=c-d. If any C vertex has at least d ordinary or self-inclusive good neighbors, it has at most g self-inclusive bad neighbors. For every nonzero direction z, r_C(z)=|C intersect (C+z)|>g implies B disjoint from C+z and C-z: if x-y=z with x in C,y in B, every v in C with v+z in C gives x+v=y+(v+z) in S, contradicting the degree budget. Hence for each row the initial B-pool is the complement of C and all translates C±z with r_C(z)>g. This is exact also for the order-two direction z=-z. The program precomputes the union by multiplicity and uses descending thresholds to construct all pools. If a fiber pool has fewer than b_i elements the row is impossible.

Each candidate B point x contributes the entire singleton sumset (C+x) union {2x}, so we may test this sumset for fiber-size and exact degree-budget violations before entering the B search. For ordinary mode the forbidden-neighbor count at y in C is
```
|((C+y) intersect S_partial) minus {2y}| <= g-1;
```
for slope mode it is |(C+y) intersect S_partial|<=g. The remaining pools are enumerated by ascending choices, first even then odd, with precisely b_i choices in each fiber. At each addition x, update S_partial by union with C+x, B_partial+x, and {2x}. This is exactly (B_partial+C) union (B_partial+B_partial) for the updated B, and grows monotonically; therefore the same degree-budget and fiber-size tests at every node are necessary. At a full B require exact s0,s1. Every prune rules out all completions. No heuristic or floating-point threshold, random sampling, or SAT solver is used. Even periodic colorings satisfying the scalar lower bound are included, which can only make the exclusion stronger.

## Reproduction and output

```
g++ -O3 -march=native -std=c++20 residual-order38-census44.cpp -o census
python3 residual-order38-rows44.py ordinary > ordinary.txt
./census ordinary < ordinary.txt
python3 residual-order38-rows44.py slope > slope.txt
./census slope < slope.txt
```

The two exact runs give (counts of normalized C, C passing at least one initial pool cardinality test, (C,row) pairs reaching B search, B-search nodes, full B leaves, witnesses):
```
ordinary: 57646608 24980124 17670897 69243960 0 0
slope:    18763716  1259975  1127473  4298091 0 0
```
All branches fail before reaching full B, including cases with g=0 in the slope check. Both runs terminate with exit code zero; the zero full B-leaf count records successful early pruning, not omitted candidates. The final result is exact given Kneser, Cauchy-Davenport and Pollard, with explicit lower witness. Code uses integer masks and counters; this is not a full kernel-checked Lean theorem. Independent review and external-priority assessment remain outstanding.

## Next step

Apply analogous parity-normalized enumeration to q=46, with further partial-fiber pruning (the naive candidate count is much larger). For larger orders, aperiodic quotient domination requires both a degree-at-one and a slope bound, or a more precise collection of nondominated affine lines. Do not infer the all-order residual conjecture from the finite results.
