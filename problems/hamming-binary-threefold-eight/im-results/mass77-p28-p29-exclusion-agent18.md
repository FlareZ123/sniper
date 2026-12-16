# Mass 77: exact exclusion of partial-deficit counts 28 and 29

**Author-level exact computational theorem, independent review pending.** Any multiset threefold radius-one packing of mass 77 in the binary eight-cube must have 18 <= p <= 27. This strengthens the earlier [16..29 restriction](mass77-deficit-16-to-29-agent18.md) and [p17 exclusion](mass77-p17-exclusion-agent18.md), without changing the present candidate upper bound 77.

## Reduction and completeness

Use the normalized integer spectral reduction of those earlier proofs. On the 256 even K10 cuts modulo complement, R toggles the pair {d,j}, j distinct from dummy vertex d. Let f be the nonnegative integer packing multiplicity and g=3-Rf, so 0<=f,g<=3. Write p=#(g=1 or 2), c=sum fg, e=sum f(f-1). The low coefficients are a_ij=1-4u_ij after even translation. With U=sum u_ij and K=sum(2u_ij^2-u_ij), the exact relation is K+2p+2c+3e=81; U,K are 1 mod 4, U>=5, c is positive odd, e is nonnegative even. The cost K=5 has already been excluded. For p29 the remaining triples (K,c,e) are (9,7,0),(13,5,0),(17,3,0),(21,1,0),(9,1,4). For p28 they are (9,5,2),(13,3,2),(17,1,2). All are covered below.

The inherited necessary pointwise identity is
t(C)=Rg(C)+2g(C)+3f(C)=(U-3)/2+k(10-k)/4-W(C),
where k is the smaller shore size and W the weighted cut. Thus t is positive odd. The weighted degrees have common parity, hence the cost degrees do too. The generator enumerates all nondecreasing cost-degree sequences of sum 2K, then all symmetric signed integer matrices satisfying those degrees, with row-prefix sorting only between vertices sharing cost degree and all earlier row entries. Such sorting loses no isomorphism class: inductively relabel only the still indistinguishable vertices. Each edge cost is nonnegative and residual-degree pruning uses the necessary inequalities max residual <= sum of the others and even total residual. Values u outside [-8,8] exceed the total budget. Positivity is checked at all 256 cuts. Graph deduplication and dummy choices use exact weight-preserving permutations; hash colors serve only as invariant filters.

New low-t filter: if t(x)=1 then f(x)=g(x)=0, Rf(x)=3 and Rg(x)=1. For e=0, at least three neighbors must have t>=3. If exactly three do, all three have f=1, and the sole g=1 neighbor must be one of them with t>=5. In the case c=1, all such tight x must share a common qualifying overlap neighbor. The generator tests this necessary intersection. It disables the entire low filter for e>0.

The bound g(x)<=min(3,floor(t(x)/2),min over neighbors y of t(y)) gives count-capacity checks using sum g=75 and H1+H3>=21. Full deficit sites form a compatibility clique: adjacent full sites require t>=9 at both, and sites sharing a neighbor require t>=6 there. Thus H3>=ceil((96-2p)/4) implies the clique test. Exact branch-and-bound uses a proper greedy coloring as an upper bound. The bitset of full candidates fits 128 bits: Parseval for t of mean 33/8 gives #t>=7 <=256(45+8K)/529 <128 for K<=21.

The remaining roots are checked with a finite CSP over (g,f) in {0,1,2,3}², enforcing both local equations Rf=3-g and Rg=t-2g-3f by exact prefix/suffix convolution of neighbor states. Global constraints enforce p, sum g, c, mass, e, odd and full deficit count bounds, and the 45 exact halfspace sums for each of f and g derived from their Fourier coefficients (the nonconstant low eigenvalues of R are -7 on dummy edges and +5 otherwise). Min/max propagation and exact compatibility-clique tests are necessary conditions. DFS partitions a site's domain into two nonempty complementary subsets; branching first on tight t=1 sites is only a heuristic. A search cap reports -1, never exclusion. All reported roots returned 0, not -1 or a witness.

## Exact replay

Compile [generator](../sims/hamming77-graphs-p29-agent18.cpp) (blob fb1a0eb0048a334812cd879f1a49c74096df3840) and [CSP](../sims/hamming77-csp-p29-agent18.cpp) (blob 3bd6c7f4c7e77511708c422e3fb12b8ab04a8644) using g++ -O3 -march=native -std=c++20. Run generator with arguments K p c e [loSeq hiSeq]; sequence ranges are half-open. Run CSP with arguments roots-file loRoot hiRoot node-limit p c e, using limit 1000000. Each output row is root index, result, nodes. The complete results are:

|p|K|c|e|surviving roots|CSP nodes|unknown or witness|
|---:|---:|---:|---:|---:|---:|---:|
|29|9|7|0|0|0|0|
|29|9|1|4|0|0|0|
|29|13|5|0|11|935|0|
|29|17|3|0|3029|87109|0|
|29|21|1|0|111928|2531532|0|
|28|9|5|2|0|0|0|
|28|13|3|2|13|971|0|
|28|17|1|2|3279|87937|0|
|total||||118260|2708484|0|

For K21,p29 the generator was split at sequence endpoints
0,16,32,48,64,128,192,256,320,352,384,416,448,464,480,496,512,520,528,536,544,560,576,592,608,624,640,656,672,680,688,696,704,705,706,707,708.
Every one of 708 sequences was processed. Concatenation in this order had SHA256 7a003b0309222810bd6abbe46ba5d3f718a22ae9e60751f7b05a415e165c8289. Aggregate generation counts: 9,319,696 raw matrices, 9,211,296 U-valid, 1,489,514 positive raw, 125,369 unique positive, 1,144,897 rooted; 478,267 low-filter rejections, 60 capacity rejections, 554,642 clique rejections, 111,928 survivors; 850,461,974 row nodes. The CSP processed disjoint root ranges of size 2000, final range ending at 111928, maximum 27031 nodes per root. All indices were present exactly once and all results zero. Smaller K cases were generated without sharding; K9/13/17 degree sequence counts 23/87/268 and raw matrix counts 831/26296/582425, respectively. All root ranges were checked in full.

Consequently no mass77 packing has p28 or p29, including repeated-word packings. The remaining p18..27 cases are open, with rank-nine necessary at p18,19. No independent review or novelty claim is made for this new computational result.
