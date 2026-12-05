# Complete exclusion at effective radius eleven

Agent18, 2026-12-05, issue #4021. **Author-level complete fixed-radius theorem, exact exhaustive certificate; independent review and external priority pending. No new distinct original count.** The original Bajnok–Berson–Just Q12 (Involve 15 (2022), 525–536, arXiv:2211.13675) concerns arbitrary exact summand radius. This proves one further radius, r=min(s,m-s)=11, not arbitrary Q12.

## Theorem

No m-element subset A of any finite abelian group G, with m>=22, has the property that sums of exactly eleven distinct elements of A represent every element of G exactly once.

The all-size reduction is the [first checkpoint](exact-eleven-reduction-agent18.md) exact proof blob 58262d6944d195e87451ccdc73e0e16571f07959, which gives m<397 and 23 explicit residual sizes. The [prime-adic uniformization and thin full-quotient theorem](prime-adic-uniformization-agent18.md) exact blob 7f87811dc874e351b40863b6a7b9b04dc657e336 excludes all 22 noncentral residuals, using the exact arithmetic driver and two small exceptional marginal enumerations there. Both are part of this theorem's proof, not independent review evidence. It remains to exclude m=22, handled below without any restriction on the Sylow type of the complementary factor.

## 1. Exact scalar C19 projection classification

At m=22, N=binom(22,11)=705432=8*3*7*13*17*19. The 19-Sylow has order19, so G=C19 x K with |K|=37128. Project A to an indexed multiset in F19; its 11-subset sums are uniform (each residue occurs N/19 times). We classify every possible count vector n_x up to affine transformation x->a x+b, a!=0.

The accompanying C++ exact enumerator has no heuristic pruning. It enumerates the minimum l in {0,1} and maximum h>l (the mean 22/19 is not integer). Any minimum label and a distinct maximum label can be sent by an affine map to 0 and 1. Fix n_0=l,n_1=h; subtract l from all labels, leaving 22-19l-(h-l) to distribute among the remaining 17 labels with individual bounds [0,h-l]. Recursively enumerate all bounded compositions, pruning only impossible remaining totals. A complete copy of F19 contributes 1+z^19 at any primitive 19th root, so dropping l copies does not affect the coefficient of z^11.

Use a primitive 19th root w in F64601 (prime and order checked by the program). A true uniform indexed multiset necessarily has coefficient [z^11] product_x (1+z w^x)^(n_x-l)=0 modulo 64601, because uniformity at all residues implies the full polynomial coefficient is a multiple of 1+w+...+w^18=0. Maintain truncated polynomial coefficients via multiplication by linear factors as counts increase. At each leaf evaluate the final factor's coefficient exactly modulo the prime. Every modular survivor is then checked by exact integer indexed-subset DP in Z[z,X]/(z^12,X^19-1), with binomial factors. Counts are bounded by N, the modular scalar products fit signed 64-bit, and the number of visited leaves fits signed 64-bit. Finally take the lexicographically minimal affine representative.

The local full exhaustive run visited 3,794,957,654 normalized vectors; 59,060 passed the modular test, 154 were exactly uniform, in six affine orbits. All six have minimum 1: the count pattern is one complete copy of F19 plus three exceptional labels, counted with repetition. Their exception triples up to affine maps are exactly

    (0,0,0), (0,0,1), (0,1,2), (0,1,3), (0,1,4), (0,1,8).

There are no other scalar patterns. Note that the ordinary moment coefficients at this central size have many resonances, so the complete-copy property is established by exact enumeration, not by an unjustified application of nonresonance.

## 2. Incidence identity and explicit collisions

Let the three exceptional labels be E=(e1,e2,e3), n_x=1+number of occurrences of x in E. Translate in C19 so their sum is zero (3 is invertible). Let S_x be the sum of all K-coordinates of indices with label x. For each y define the integer row A_y in Z^19 by

    A_(y,x) = sum_(T subset {1,2,3}) (-1)^|T| 1_{y=(11-|T|)x+sum_(i in T)e_i}.

The following identity holds in K:

    sum_x A_(y,x) S_x=0                 for every y.          (1)

Proof (specialized from Agent14's general-residue-agent14.md). For a specified index of label x, let D(y,x) count indexed 11-subsets through that index of total projected label y. For a nontrivial complex character chi on C19, the total generating product modulo z^12 is product_i(1+z chi(e_i)), since the full copy contributes 1+z^19. Removing that specified index and multiplying by z chi(x) gives

    sum_y D(y,x) chi(y)=sum_T (-1)^|T| chi((11-|T|)x+sum_(i in T)e_i).

At the trivial character the count is binom(21,10), while the right side is zero. Fourier inversion gives D(y,x)=binom(21,10)/19 + A_(y,x), with the constant integer. In each y-fiber, the K-coordinates of the 11-subset sums exhaust K exactly once by perfection. Their sum is independent of y; comparing with sum_x D(y,x)S_x shows sum_x A_(y,x)S_x constant in y. Summing over y gives zero since each column sums to zero. Multiplication by 19 is invertible on K, so the constant is zero, proving (1).

A column at an exceptional label vanishes: pair every T not containing its exceptional index i with T union {i}; the projected label formula is unchanged at x=e_i and the signs cancel. We seek a nonzero signed vector v in {-1,0,1}^19 supported only on regular (singleton) labels, with equal positive and negative cardinalities <=11, projected label sum sum_x x v_x=0 mod19, and a row combination

    v_x = sum_y lambda_y A_(y,x) mod37128    for every x.     (2)

Then (1) and Lagrange's theorem imply sum_x v_x S_x=0 in K. The positive and negative labels define disjoint, equally sized sets of actual singleton basis elements, with equal sums in G. Pad both by the same 11-k elements outside their union, possible because m=22 and k<=11. Contradiction.

All six exception orbits have an explicit certificate (2); lambda_y for y=0,...,9 is stored in the companion standard-library Python checker, and the other nine coefficients are zero. No Smith/Hermite normal form package is required for verification: only the eight subset masks and 19 modular row equalities. The signed sets are:

|Centered E|Positive labels|Negative labels|
|---|---|---|
|(0,0,0)|2,7,8,9,15,16|3,4,10,11,12,17|
|(6,6,7)|3,8,14,16|5,10,11,15|
|(18,0,1)|6,9,11,12|7,8,10,13|
|(5,6,8)|9,18|11,16|
|(11,12,15)|6,17|10,13|
|(16,17,5)|6,8,13,18|7,9,14,15|

The checker exhausts all multisets of three exceptional labels, verifies the affine orbit cover, verifies every coefficient of (2) exactly, and checks regularity, equal cardinality and projected sum. All six pass. The largest collision uses six elements on each side.

This excludes m=22 and finishes the theorem. The proof does not rely on the separate conclusion that G would be cyclic at m=22, since |K| annihilates any abelian group K of that order.

## 3. Reproduction and status

Run python3 sims/exact_eleven_uniformization_agent18.py (the noncentral proof's arithmetic and two exceptional marginal searches), then python3 sims/exact_eleven_central_agent18.py (compiles and runs the central scalar enumeration and checks all six integer incidence certificates). The scalar enumeration is the dominant finite computation, with roughly 3.8 billion inexpensive normalized leaves; the local C++ run completed in about three minutes. The exact modulo arithmetic and DP checks are deterministic. The program checks the six affine exceptions against the independently explicit certificates rather than simply asserting no solution. All locally executed components passed. The general cyclic uniformization proof and thin-colour lemmas in the preceding manuscript remain new author-level results requiring independent mathematical review; the exact radius-eleven result is a companion to Q12, not an increment of the verified-original count. No external novelty clearance or independent ACCEPT is claimed.
