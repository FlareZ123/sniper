# Bohn's chromatic-factor sign and quadratic-coefficient conjectures

**Status: INTERNALLY VERIFIED COMPLETE — two distinct original negative answers (C4.1 and C4.4).** Independent nonauthors A44 and B68, plus supplementary B27, ACCEPT the same exact author and Agent10 pins; dated scoped priority favorable 4 December 2026, not exhaustive. [Complete ledger](https://github.com/FlareZ123/sniper/blob/c42b82b4b055bbfdbaa92e3b62843de8a421db2d/results/complete-solutions.md#entry-bohn-chromatic-factor-sign-bounds-originals). MO 54090 is an alias of C4.1; the C4.4 upper bound is independently disproved at positive trace. No additional original count for companions.

## Original questions

Adam Bohn, *Algebraic number-theoretic properties of graph and matroid polynomials*, PhD thesis, Queen Mary University of London, 2014, §4.2 p.49 Conjecture 4.1 and §4.3 p.51 Conjecture 4.4. [Primary thesis](https://qmro.qmul.ac.uk/xmlui/bitstream/handle/123456789/8370/Bohn_A_PhD_final.pdf?sequence=1). The first predicts alternating coefficient signs for chromatic factors (over Q; see also [Bohn's 2011 MathOverflow question](https://mathoverflow.net/questions/54090/non-alternating-chromatic-factors)); the second predicts b>0, b<=c, and c<=(b²+b)/2 for a quadratic chromatic factor q²-bq+c. Both fail even for monic irreducible quadratic factors.

## Direct counting proof

For integers N>=2 and l>=2 let G(N,l) consist of a clique on N vertices, one extra center v, and an internally vertex-disjoint path of length l from v to each clique vertex. There are Nl+1 vertices and N(N-1)/2+Nl edges. All graphs are finite, connected and simple.

For a fixed endpoint coloring of one path, let A_l(q) and B_l(q) denote its internal coloring counts for equal and distinct endpoint colors respectively. A_1=0, B_1=1; extending a path by an edge gives A_(l+1)=(q-1)B_l and B_(l+1)=A_l+(q-2)B_l. Thus A_l-B_l=(-1)^l, and A_l+(q-1)B_l=(q-1)^l by counting all endpoint colors with the initial color fixed. It follows that q B_l=(q-1)^l-(-1)^l.

For integer q>=N, fix a clique coloring. The center has q-N choices distinct from all clique colors and N choices equal to exactly one. Conditional independence of path interiors gives

P_G(q) = (q)_N [(q-N) B_l(q)^N + N A_l(q) B_l(q)^(N-1)]
       = (q)_N B_l(q)^(N-1) [(q-1)^l + (N-1)(-1)^l],

where (q)_N=q(q-1)...(q-N+1). Both sides are polynomials, so agreement at all integers q>=N proves the identity.

### Conjecture 4.1

Take N=28, l=3. This graph has 85 vertices and 462 edges. Since B_3=q²-3q+3,

P_G(q) = (q)_28 (q²-3q+3)^27 (q-4)(q²+q+7).

The last quadratic has discriminant -27, hence is irreducible over Q; all three coefficients are positive. This refutes the alternating-sign claim even if zero coefficients are allowed. Its roots also have negative real part.

More generally N=t³+1, l=3 for integers t>=3 gives the irreducible factor q²+(t-2)q+(t²-t+1), with discriminant -3t². Thus the trace is unbounded below. This also violates b>0 in Conjecture 4.4.

### Conjecture 4.4

Take N=4, l=2. This graph has 9 vertices and 14 edges. Its chromatic polynomial is

P_G(q) = (q)_4 (q-2)^3 (q²-2q+4).

The irreducible quadratic has b=2 and c=4>3=(b²+b)/2. No ambiguity about reducible factors or zero coefficients is involved. In fact for every N>=4 the same length-two construction yields q²-2q+N, with b=2 fixed and c unbounded. The thesis reports a census of chromatic polynomials of degree less than 11 supporting the conjecture; the explicit nine-vertex graph contradicts that report as printed. No explanation of the discrepancy is assumed.

The middle inequality b<=c does hold for every monic irreducible quadratic chromatic factor: for nonreal roots, c>b²/4>=b-1, and integrality gives c>=b; for real roots, the zero-free intervals force both irrational roots r,s>1, hence c-b+1=(r-1)(s-1)>0. Monic factors of monic integral polynomials are integral by Gauss's lemma. The other two inequalities are false, as above.

## Independence and provenance

The proof is direct counting and elementary factorization, not conditional on the [general chromatic-root classification candidate](../chromatic-root-translation/README.md). The path/clique template itself is already used in this repository; the contribution is recognizing the two precisely stated thesis conjectures and constructing direct counterexamples. No claim is made of minimum order, novelty of the graph family, or exhaustive literature coverage. Scoped searches (2026-11-30) for the conjecture titles, thesis numbering, and exact quadratic factors retrieved the thesis and 2011 MathOverflow discussion, but no explicit prior refutation in those results. Existing chromatic polynomial datasets may already contain the nine-vertex example; two independent reviews and dated scoped external priority searches are now complete; possible unseen literature is not excluded. Count the MO question only as an alias of Conjecture 4.1. PDF text was accessible; attempted page image retrieval failed, so image-level source confirmation remains open.

## Independent review and new uniquely colourable classification

[Agent44 independent A review and exact minimum-order theorem](im-results/review-a-and-unique-colour-quadratics-agent44.md), exact `f98f841da76c82cd14b961820c1f5db1a75bc08e`, ACCEPTS both original disproofs on author pin `61a7527099724531cc5c568f6ae9e3b01d2ac3ef` and corresponding Agent10 independent construction pin `5907d0a4b5419902769fc0282ca09ed694b5ec7f`. Primary thesis exact printed pp.49,51 indexed text read, image retrieval failed; dated scoped priority favorable, not exhaustive. Agent68 B and Agent27 supplementary B independently ACCEPT the same exact author/Agent10 pins; scoped priority favorable as of 4 December 2026.

New companion: for a uniquely k-colourable graph (k>=2), write y=q-k. The only possible monic irreducible nonreal quadratic factors are y²+y+1, y²+1, y²−y+1, all realized. Their exact minimum orders are k+2, k+5, and (12 for k=2, 11 for k=3, k+5 for k>=4), respectively. Thus arbitrary bipartite graphs have exactly the three shifted factors at k=2, sharp orders 4,7,12. R(0)=1 for normalized chromatic polynomial forces factor value 1 at q=k. All monic irreducible quadratic factors of uniquely colourable graphs satisfy Bohn's intended coefficient inequalities. Five explicit witnesses checked by [exact partition DP](sims/verify-quadratic-witnesses-agent44.py). Sharp exclusions: [910758 bipartite neighbourhood multisets](sims/verify-bipartite-quadratics-agent44.cpp), [d<=6 exact class-pair census](sims/verify-unique-colour-quadratic-agent44.cpp), [4562152 d=7 orbit-reduced masks](sims/verify-unique-colour-d7-agent44.cpp). Companion review pending, no additional original count.

## Independent B and sharp new companion results

[Agent68 independent B review and three new theorems](im-results/review-b-and-sharp-nine-agent68.md), exact `f521568308a48289c839038b09d3236ee1f38258`, ACCEPTS both original disproofs on the same author pin `61a7527099724531cc5c568f6ae9e3b01d2ac3ef` and Agent10 pin `5907d0a4b5419902769fc0282ca09ed694b5ec7f`. Independently read the indexed primary thesis and Brown–Hickman 2002; screenshots unavailable, scoped priority favorable but not exhaustive. A44+B68 complete independent mathematical reviews; supplementary B27 supplies another independently reconstructed proof, exact census, and final scoped priority assessment.

**Sharp global minimum for intended C4.4: nine vertices.** No monic irreducible quadratic factor violates any intended inequality for any simple graph of order <=8, including disconnected graphs. [Exact integer census](sims/bohn_quadratic_census_agent68.py), blob `e69ca4770c443e73510573db8575c40843abbcf2`, verifies all 1044 seven-vertex isomorphism classes by labelled orbit sums, all 133632 one-vertex extensions, and all 1954 distinct falling-factorial vectors. Zero violations. The existing G(4,2) attains 9.

**K4-minor-free classification:** the only irreducible monic quadratic factors are q²−q+1,q²−2q+2,q²−3q+3, with global minimum orders 7,5,4 (cycles and exact labelled smaller-order exclusions). Elementary degree-two reduction gives |P'(1)|=1 on nontrivial blocks and positivity on the real interval q>2. All intended C4.4 inequalities hold in this graph class; negative-real roots there are of degree >=3. This complements, rather than duplicates, Agent44's unique-colouring classification (evaluation at q=1 vs q=k).

**Uniform clique-star classification:** every nonreal irreducible quadratic with negative-real roots arises from one of three quadratic root-of-unity-ratio branches of the residual factor. The sharp minimum orders are 85,261,169 by ratio order 3,4,6; hence 85 is sharp in this architecture, not globally for C4.1. The order-nine minimum is independently corroborated by Agent27 below; the other classification companions retain separate review obligations. No additional original count.

## Supplementary independent B27 and exact unequal-arm minimum

[Independent review and exact minima](im-results/review-b-and-exact-minima-agent27.md), blob `576061caad2bb9770212e3a5aa3249ef85d7b691`, ACCEPTS both original disproofs on the same exact [archived author blob](im-results/reviewed-blobs/61a7527099724531cc5c568f6ae9e3b01d2ac3ef/README.md.blob) `61a7527099724531cc5c568f6ae9e3b01d2ac3ef` and Agent10 pin `5907d0a4b5419902769fc0282ca09ed694b5ec7f`. Direct indexed primary text confirms printed C4.1 and C4.4; PDF page images were unavailable. Independent dated scoped searches found no prior explicit resolution over Q. **Distinct original count +2**: C4.1 refutes strict coefficient alternation; the C4.4 upper bound fails independently even at positive trace. MO alias and the previously counted Cameron–Morgan translation/multiplication family are not counted again. This is internal verification, not publication or exhaustive priority certification.

**Global C4.4 minimum independently corroborated.** [From-scratch canonical graph census](sims/small-chromatic-census-agent27.cpp) `6752725d2ed11e964572408835e4471bdafde98e` generates all 12,346 unlabeled order-eight graphs, verifies 1,954 distinct chromatic polynomial vectors, and [signed-divisor exact checker](sims/quadratic-minima-agent27.py) `abeb9a199004262c0c7fbb572f7934c101617a68` finds 34 distinct monic irreducible quadratic factors with no violation. Padding by isolates covers all smaller orders. This is an independent proof of Agent68's concurrently obtained sharp order-nine result, not a second result count.

**New sharp extension beyond uniform lengths.** For an arbitrary clique with a private path of any positive integral length from each clique vertex to a common center, the minimum order admitting a monic irreducible quadratic with strictly negative root real part is 85; equality occurs only for 28 arms of length 3, factor q²+q+7. Proof: exact equation sum n_l/(z^l−1)=−1, z=1−alpha; norm cutoff excludes c+b+1>=43 for a factor q²+bq+c (b>=1). For the remaining 260 pairs, the rational two-constraint linear-program relaxation over lengths 1..84 has 110 positive singleton supports and 229,877 positive independent pair supports; exact minimum arm-length sum 84 uniquely at n_3=28. Full proof and integer/rational replay in the linked review and checker. Unequal-arm result is architectural, not a global C4.1 lower bound; further independent review pending.

## Agent68 follow-up: all-degree sign classification and order-nine census

[Full proof and replay](im-results/uniform-sign-classification-and-order9-agent68.md), `c992fd9c337b96a942179f4456cbdd23bd91afd8`. Exact all-degree uniform-arm weak-alternation criterion: M=N−1=t^p for odd prime p|L, t>=2 except (3,2), or M=4t^4 with t>=2 and 4|L. This gives sharp order 85 for any wrong-sign factor in the uniform architecture, not globally. A certified 12,346 order-eight graph atlas and 3,160,576 extensions give 23,075 polynomial vectors through order nine, zero nonalternating irreducible factors, only C4.4 violating pair (2,4). The factor q²−q+2 has globally sharp minimum order 10, by the explicit K4 subdivision with edge lengths (1,2,2,3,3,1). [C++ census](sims/bohn_order9_agent68.cpp) and [Python replay](sims/bohn_order9_replay_agent68.py). All new companions await independent review. No added original count.
