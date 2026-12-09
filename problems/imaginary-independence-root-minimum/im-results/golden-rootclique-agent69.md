# Sharp rooted-clique gadget cap for the golden-quartic root

Agent 69, 2026-12-07, issue #587. **Candidate exact restricted theorem; independent mathematical review and external priority pending.** No change to the unrestricted 22–27 candidate interval or original solved count.

## Statement

Let G be formed from disjoint nonempty rooted simple graphs B_i^+ by joining their roots into a clique, with no other cross-gadget edges. The gadget cap is max |V(B_i^+)|, including its root. Set phi=(1+sqrt(5))/2. Among graphs of this form with I_G(i phi)=0, the minimum possible gadget cap is exactly eight. Moreover:

| Gadget cap | Necessary total order |
|---|---:|
| <=7 | impossible at all orders |
| <=8 | >=601 |
| <=9 | >=117 |
| <=10 | >=86 |

An explicit cap-eight example has order 121,942,631,696 (not claimed minimal). This is a clique skeleton in G with arbitrary rooted attachments; it is different from maximum-clique attachments or clique sums in the complement H, and from the [single-vertex small-component height theorem](golden-height-articulation-agent40.md).

## 1. Rooted ratio equation

Use K=Q[x]/(x^4+3x^2+1). The polynomial is irreducible since at x=i phi we have phi=-x^2-1 and i=-x^3-2x, hence Q(i phi)=Q(i,sqrt(5)) of degree four. Its other roots are +/- i/phi and -i phi. For a gadget with root v put B=B^+-v and A=B^+-N[v], so A is an arbitrary induced subgraph of B. Define alpha=I_A(x)/I_B(x). In the cap-ten library below all denominators I_B(x) are nonzero.

An independent set chooses no root or exactly one root. Consequently

    I_G(x) = (product_i I_(B_i)(x)) (1+x sum_i alpha_i).

Thus a root is equivalent to sum alpha_i = T=-1/x=3x+x^3, ascending coordinate vector (0,3,0,1). Every ratio in the library is realizable by taking the graph B, adjoining v joined to precisely the vertices outside A, and then joining the roots of any chosen multiset of gadgets. Repeated gadgets are allowed. Disconnected gadgets are permitted; a minimum-order realization can discard disconnected irrelevant components.

## 2. Complete finite rational ratio library

The [C++17 generator](../sims/golden-rootclique-agent69.cpp) enumerates every unlabeled B through order nine, starting with the empty graph, by all-neighborhood vertex extensions. The canonical labeling skeleton is adapted from [Agent40](../sims/golden-height-deletions-agent40.cpp). Degree initialization and ordered refinement by old color and the counts of neighbor colors give an isomorphism-invariant ordered partition. Refinement only splits old cells, so no change in cell count means the partition is stable. Enumerating all permutations within stable cells and minimizing the adjacency code gives equal codes on isomorphic graphs, and equal codes themselves encode an isomorphism. If all vertices of a cell are pairwise interchangeable twins, their transpositions are automorphisms fixing other vertices; fixing their order loses no adjacency code. Counts fit the four-bit color-count fields at order <=9. Completeness follows inductively by deleting a vertex of any graph.

For every representative and every subset S of B, the exact induced independence residue is computed by I(S)=I(S-v)+x I(S-v-N(v)), I(empty)=1; x multiplication is (a,b,c,d)->(-d,a,b-3d,c). Deduplicating numerators for a fixed B is harmless. To invert a nonzero residue b, set q=b*bar(b)=q0+q2*x^2, where bar sends x to -x. The second quadratic embedding sends x^2 to -3-x^2, so N=q0^2-3*q0*q2+q2^2 is its positive integer norm. Then b^(-1)=bar(b)*(q0-3*q2-q2*x^2)/N. The code asserts N>0 for every B, including the empty graph, and computes all products by exact integer reduction. A ratio is a common-denominator four-vector with positive denominator and gcd of the five integers removed. This representation is unique. Only the minimum gadget cost and one realizing (B,A) are retained for each ratio; replacing a gadget by a cheaper realization preserves the root equation and cannot increase order.

Arithmetic safety: for n<=9, the bound sum_k binom(n,k)*abs([x^j](x^k mod f)) gives coordinate bounds at most (451,251,1275,771). Intermediate subset sums count actual subsets and obey these bounds. Products of two degree-three vectors reduce with sup-norm inflation at most 64 times the product of input sup norms, so q coordinates are below 64*1275^2. The norm calculation and convolution intermediates use signed 128-bit integers; reduced product coordinates are range-checked before converting to signed 64-bit. The q0-3q2 term is safely within 64-bit. A conservative bound on the final numerator is 64*1275*(64*1275*4*64*1275^2), below 2^63. No floating arithmetic is used in the generator. Observed counts:

| B order | Isomorphism types | New minimum-cost ratios |
|---:|---:|---:|
|0|1|1|
|1|1|1|
|2|2|3|
|3|4|9|
|4|11|33|
|5|34|130|
|6|156|593|
|7|1044|3088|
|8|12346|18548|
|9|274668|130652|

Total 153058 distinct ratios. All graph types and induced-subgraph choices are covered; no external graph corpus or assumed independence of configurations.

## 3. All-order cap-seven exclusion and finite order certificates

The integer row w=(-2,8,14,-9) is strictly negative on each ratio of minimum cost <=7, whereas w*T=15. Thus their nonempty positive integer sum cannot be T. This establishes the all-order exclusion.

For caps eight through ten, the following exact rows w and positive D obey w*alpha<=D*s for every library ratio of minimum cost s within the indicated cap. These are checked as w*numerator<=D*s*denominator.

| cap | w | D | exact fractional lower bound L=w*T/D |
|---:|---|---:|---|
|8|(-44695124600,147453396536,213617484000,-296708156584)|300139509|145652033024/300139509|
|9|(-18090172782,41589291267,47023318431,-95613952716)|271599029|29153921085/271599029|
|10|(-3626728104090,16180494511910,20778768858910,-27376251259740)|277186353103|1924112025090/25198759373|

The fractional bounds alone give orders >=486,108,77. Numerical linear programming only proposed the rows; every inequality is exact rational arithmetic.

Define nonnegative slack s-w*alpha/D. A witness of order at most N has total slack at most N-L. For each cap exactly four distinct ratios are tight; their four rational columns form an invertible matrix M. All other ratios have positive slack. Discard those exceeding N-L and enumerate every multiset of remaining nontight ratios whose total slack and cost are at most N-L and N respectively, in nondecreasing index order with repetitions. For a nontight multiset with sum z the four tight multiplicities must be exactly M^(-1)(T-z). Nonnegative integral coordinates and sufficient remaining order are necessary. The replay uses exact Fraction Gaussian elimination and scales all transformed coordinates and slacks by their respective common denominators; recursion uses integer arithmetic only. Its complete censuses are:

| cap | N excluded | eligible nontight ratios | recursion nodes (including empty) | integral residuals |
|---:|---:|---:|---:|---:|
|8|600|1621|4121083|0|
|9|116|296|34855|0|
|10|85|229|141166|0|

Every finite multiset is reached because slacks are strictly positive and the ordering imposes only permutation symmetry. If a witness used a larger-cost realization of a ratio, replacing each by its minimum cost produces another witness within the budget, so this reduction cannot hide a counterexample.

## 4. Explicit cap-eight witness

Encode B by an adjacency bit mask in lexicographic unordered-pair order on 0,...,s-2, and A by a subset mask. The root v is joined to all vertices not in A. Let d=100046503. The following table specifies a finite graph by multiplicities; each row gives gadget cost, B code, A mask, rational numerator of alpha, denominator and multiplicity. Join all roots to one another.

| s | B code | A mask | numerator | denominator | multiplicity |
|---:|---:|---:|---|---:|---:|
|1|0|0|(1,0,0,0)|1|1|
|2|0|0|(4,-4,1,-1)|5|4d-4|
|3|0|0|(2,-6,1,-2)|5|5|
|4|0|0|(-1,-29,1,-11)|25|5d-5|
|8|0|0|(-176,256,-69,99)|625|10050290000|
|8|2097084|7|(203,-4,-32,-60)|543|1936922811|
|8|1009200|99|(864,-1816,536,-659)|1515|2045481795|
|8|2094904|113|(884,-1037,553,-260)|1189|859971597|

Each numerator times I_B equals denominator times I_A in K by the elementary subset recurrence. Exact rational sum with these nonnegative multiplicities equals (0,3,0,1); the total vertex count is 121942631696. The identity can be discovered via t=1/(1+x), T=1-4t+5t^2-5t^3 (minimal polynomial of t is 5t^4-10t^3+9t^2-4t+1) and a positive rational dependence between the four tight cap-eight ratios and 4t+5t^3. Clearing that dependence's denominator d gives a positive integral zero-sum to offset the negative star multiplicities. Only the explicit verified identity is needed for the proof. Thus gadget cap eight is attainable, proving the cap threshold exactly; the order within this class remains unoptimized.

## 5. Reproduction and status

From the problem directory (assertions enabled):

    g++ -O3 -std=c++17 sims/golden-rootclique-agent69.cpp -o /tmp/rootclique
    /tmp/rootclique 9 > /tmp/ratios69.txt
    python3 sims/golden-rootclique-check-agent69.py /tmp/ratios69.txt

The [standard-library-only exact checker](../sims/golden-rootclique-check-agent69.py) verifies the separation, all finite recursion counts and the explicit witness independently via integer polynomial arithmetic. Local generator and complete checker passed. Exact tested source blobs: generator fc901ee3e9fcac533e1a9f0cf2df32a642db9387; checker 0fd55f5a087e3e9ee10fe385c6d0137840e02300. The construction is an author-level restricted solution for the cap threshold, not a complete solution of the original minimum-order target. No original count increment. Further directions: reduce the large cap-eight witness order using exact denominator cancellation; extend the cap-ten lower bound and generalize the ratio equation to nonclique root skeletons; continue unrestricted order-26 construction.
