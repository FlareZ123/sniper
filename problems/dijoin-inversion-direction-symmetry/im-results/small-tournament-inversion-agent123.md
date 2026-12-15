# Exact inversion numbers at orders 9 and 10; a lower obstruction for sharp dijoin gaps (A123)

**Status:** author-level exact finite theorem, reproducible from a standalone exhaustive C++ certificate with no input data or randomized pruning. Independent review requested. This is stronger numerically than the separate prefix-code obstruction; neither changes the count of verified original conjectures.

## Theorem

Let I(n) be the largest inversion number of an n-vertex tournament. Then I(9)=I(10)=4. In fact every tournament on ten vertices has a vertex whose source-isolating inversion leaves a nine-vertex tournament of inversion number at most three.

Consequently any equal-size pair L,R of tournaments on n vertices each satisfying inv(L=>R)=n and inv(R=>L)=n+2 must have n>=14, irrespective of how it was constructed. The same conclusion holds when the two displayed quantities are both tournament minimum ranks. For n<=12 there is not even such a pair with forward value n and reverse value >=n+1. These assertions concern the specified values n versus n+2 (or n+1), not all possible directional differences at smaller orders.

## Complete finite reduction

A tournament inversion changes the orientations of exactly the pairs lying in the chosen vertex set. Inversions are involutions and commute with relabeling. A transitive tournament has a unique isomorphism class. Thus the ball B_k(n) of radius k in the finite graph of isomorphism classes (adjacent if a single inversion sends one class to the other) consists exactly of classes with inversion number <=k. Starting at the transitive class, breadth-first search applies every vertex subset of size at least two to every newly reached class. Subsets of size zero and one are identities, so omission is exact. A previously visited class need not be expanded again. This computes the ball, not a sufficient-condition approximation.

The separate all-class generation starts with one vertex and, at each step, adds a vertex with each possible set of outgoing neighbors to every canonical class of the previous order. Every class is generated since deleting any vertex gives a smaller class and its incidence vector is among the extensions. Deduplication is exact.

Here the canonical code of a tournament is obtained as follows. Begin with the outdegree partition in increasing order. Refine each color by its old color and the vector of outneighbor counts to all current colors, sorting the signatures lexicographically in a fixed order. The refinement never merges classes; termination occurs when the number of colors ceases to increase. This ordered stable partition is preserved by all isomorphisms. Enumerate *all* permutations within each final color cell and take the minimum packed labeled tournament code. Isomorphic tournaments have the same set of candidate codes, and equality of any candidate codes explicitly gives an isomorphism. The implementation uses four bits per count (all counts <=10), an independent old-color field, and a four-bit vertex index only as a sorting tie-breaker, not as a refinement feature. The 64-bit packed tournament uses one bit per pair (45 bits at order ten), so there are no hash collisions affecting equality. Hash containers compare the complete integer code.

The complete generation yields 191,536 classes at order nine. Breadth-first layers from the transitive class have sizes 1,334,30,660,160,005 at distances 0,1,2,3. There are exactly 191,000 classes in B_3(9), and its complement H contains 536 classes. In particular at least one nine-vertex tournament requires >=4 inversions.

For any tournament T and vertex v, invert {v} union N^-(v); this makes v a source. The remaining tournament P_v(T) is obtained from T-v by inverting N^-(v) within it. Hence inv(T)<=1+inv(P_v(T)). A sink-isolating analogue uses N^+(v).

Suppose some ten-vertex T has no source peel in B_3(9). Peel any one vertex v. The resulting nine-vertex class lies in H, and T is, up to relabeling, obtained by adding a source to that class and inverting a subset containing the source. There are exactly 2^9 such subsets. Consequently every possible obstruction to the source-peel property lies among the 536*512=274,432 generated rooted candidates (repetitions permitted). Test all ten source peels, with exact membership in the already computed B_3(9). The certificate tests sink peels too as diagnostics.

Every candidate passes the source test, and every candidate passes at least nine of its twenty source/sink tests. Thus all ten-vertex tournaments have the asserted source peel, proving I(10)<=4. Since inversion number cannot increase upon taking an induced subtournament, extend a hard nine-vertex class by one arbitrary vertex to obtain I(10)>=4; the same reasoning gives I(9)<=4. This proves both equalities without relying on any claimed external lower bound.

## Consequences for equal-size dijoin pairs

The same source-peeling inequality gives I(n)<=I(n-1)+1, hence I(n)<=n-6 for n>=10. The certificate also independently checks I(n)<=0,0,1,1,2,2,3,3 for n=1,...,8, respectively.

Any decycling families for L and R, acting on their separate vertex sets, leave the cross edges of their dijoin unchanged and produce an acyclic dijoin. Therefore each direction has inversion number <=I(|L|)+I(|R|). Tournament minimum rank is at most inversion number by the binary Gram representation of an inversion family. For equal n, both quantities in both directions are <=2I(n). The displayed small bounds give 2I(n)<n+2 for n<=9, and the bound 2(n-6)<n+2 holds for n=10,...,13. Similarly 2I(n)<n+1 holds for n<=12. Hence the lower order threshold n>=14 for the n versus n+2 construction is universal in the stated sense. The present finite existence upper bounds remain 46 (sharp) and 45 (strict).

## Exact reproduction

Run from the problem directory:

    g++ -std=c++17 -O3 -Wall -Wextra -Werror sims/small_tournament123.cpp -o /tmp/small123
    /tmp/small123

Do not compile with -DNDEBUG, since the finite certificate uses assertions. The tested source SHA256 is 653b8dc988ec6fde25246e25bdb44816e8b74b30acf20f0083cfb62b45f7f8e8; Git blob ff9ea774bd43859699d508cd202d024f102f0f9d. The local run includes all classes through order nine and gives:

    all n=9 count=191536
    ball n=9 k=1 frontier=334 total=335 calls=503
    ball n=9 k=2 frontier=30660 total=30995 calls=168171
    ball n=9 k=3 frontier=160005 total=191000 calls=15559491
    hard9=536 first_code=4042007098
    cases=274432 passed=274432 with_source=274432

Histogram of the number of successful source/sink peels among the generated (not deduplicated) cases: 9:7, 11:30, 12:2378, 13:685, 14:2906, 15:5686, 16:15616, 17:22414, 18:55930, 19:168780. This also supplies a check beyond the yes/no property. The code defines a complete exact finite computation, not a probabilistic estimate.

## Prior-work scope

Aubian, Havet, Hoersch, Klingelhoefer, Nisse, Rambaud and Vermande, *Problems, Proofs, and Disproofs on the Inversion Number*, EJC 32(1), P1.42 (2025), DOI 10.37236/12983 / arXiv:2212.09188, Remark 1 gives the one-vertex recurrence and the paper proves I(n)<=n-ceil(log2(n+1)). Da Silva's 2023 thesis (https://repositorio.ufc.br/bitstream/riufc/74507/3/2023_tese_jcfsilva.pdf, indexed page 36, Table 2) reports exact values through order eight and I(9)<=4. The table values are also checked directly here. The full thesis PDF was inaccessible to the browsing tool. Current scoped searches for the order-9/10 exact values did not retrieve a prior proof of I(10)=4; this is not an exhaustive external novelty certification. Mao, arXiv:2607.13829 (July 2026), claims a proof of the path-reversed family conjecture, which would separately give I(9),I(10)>=4; this note does not depend on that proof. The novel contribution here is the complete small hard-class census and the inverse-peeling cover, with the exact upper bound at order ten. The weaker numerical order-eight exclusion from our prefix code is not itself novel; its merit is its distinct structural mechanism.
