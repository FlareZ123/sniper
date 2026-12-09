# Binary dimension five: all sharp extremizers are stars

**Theorem.** In F_2^10, a family of 34 distinct 5-spaces with exactly nine intersecting pairs has a full 5-spread and one extra member. In particular no sharp matching exists, even with arbitrary nonlinear isolates or with no spread completion.

This is a finite exact theorem independent of any spread-set classification. The upper bound nine is attained by the spread certificate of Agent 9; the new assertion is necessity of the star. The proof reduces the remaining matching case to 5,040 permutations and 168 matrices in dimension three. Standalone certificate: [verify-binary-five-matching-agent3.py](../sims/verify-binary-five-matching-agent3.py).

## Reduction to two rectangular codes

By the [all-high obstruction](all-high-matching-obstruction-agent3.md) and [odd matching classification](odd-matching-rigidity-agent1.md), a hypothetical matching has one high pair and eight low pairs, whose intersections S_0, S_a partition the duplicate 5-space D into a 3-space and eight 2-spaces. In Q=V/D the high pair projects to E_0 of dimension two, and each low pair projects to E_a of dimension three, with the annihilators E_0^perp, E_a^perp partitioning Q*. In particular each E_a complements E_0 and distinct E_a,E_b intersect in a line. Each pair's two endpoints are graphs of linear maps E_a -> D/S_a with invertible difference delta_a. All endpoints from different pairs are disjoint.

Choose D=Y+X where Y=S_0 has dimension three and X dimension two (all direct sums). Each low intersection is a graph X -> Y. Fix coordinates on X and Y. For each of the three nonzero inputs x in X, the eight values of the graph maps at x are all distinct, by pairwise disjointness. Thus the low maps have columns (a,sigma(a)), with a ranging through F_2^3, where sigma and a -> a+sigma(a) are permutations. Subtract the map at a=0 by a shear of D fixing Y, so sigma(0)=0. The certificate checks all 7!=5,040 possible normalized permutations, finding exactly 48, all linear. This enumeration is of complete mappings of the eight-element elementary abelian group, not of spreads.

An invertible linear sigma with sigma+I invertible has irreducible characteristic polynomial of degree three (a reducible cubic has a root in F_2). The two irreducible monic cubics are reciprocal, so swapping the two input basis vectors replaces sigma by sigma^-1 if necessary, after reindexing. A choice of basis of Y therefore identifies sigma with multiplication by theta in F_8=F_2[theta]/(theta^3+theta+1). We may assume the eight low directions have maps with columns (a,theta*a). The same reasoning applies to the low annihilator graphs E_a^perp in Q*: after choosing Q=W+Z with Z=E_0, dimension(W)=3, dimension(Z)=2, they are graphs over Z* into W*. Choose coordinates so the annihilator's two graph columns are (b,theta*b), where b ranges through F_8. Equivalently E_a is a graph W->Z with rows (b,theta*b) in the chosen dual basis. The pairing of the two independently normalized codes is an arbitrary bijection b=pi(a); a translation of the second code (shear fixing E_0) permits pi(0)=0. No linearity of pi is presumed.

Let N(c) for nonzero c be the unique nonzero coordinate vector orthogonal to c and theta*c under the binary coordinate dot product. The map N permutes the seven nonzero vectors, as checked directly in the certificate. For distinct a,a', the sum S_a+S_a' is a hyperplane of D. Its defining nonzero functional restricts on Y to the dot product with N(a+a'). Indeed it annihilates both graph maps, hence annihilates the image of their difference (spanned by a+a' and theta*(a+a')), and is determined by this restriction. Similarly E_a intersect E_a' has unique nonzero vector, whose W-coordinate is y=N(pi(a)+pi(a')).

## Necessary compatibility of paired endpoints

Use the natural identification D/S_a with Y by subtracting the low graph map; identify E_a with W by projection. Write the two endpoint maps for pair a as u_a and u_a+delta_a, where delta_a:W->Y is invertible: equality of endpoint maps at a nonzero projected vector would create an intersection outside D.

Fix distinct a,a' and the common nonzero projected vector of E_a and E_a' with W-coordinate y as above. The four endpoint fibers (two from each pair) are affine cosets in D of S_a or S_a'. Each coset from the first pair is disjoint from each coset from the second. In the quotient D/(S_a+S_a')=F_2, two such affine cosets are disjoint if and only if their images differ: their intersection equation is solvable precisely when the difference belongs to the sum of their direction spaces. Because the quotient is binary, both fibers from pair a must have the same image, opposite to the images of the other pair. Subtracting these two images gives the necessary equation

    N(a+a') dot delta_a(N(pi(a)+pi(a'))) = 0.

This equation holds for all a' different from a. It does not involve the offsets u_a or the isolate graphs. Hence it is necessary for even the paired endpoints alone.

## Exhaustive certificate

Every invertible 3x3 binary matrix is specified by three independent nonzero columns. There are 168. For a permutation sig of the seven nonzero 3-vectors, define it as admissible if some such matrix M satisfies sig(y) dot M(y)=0 at every y. Exactly 1,344 of the 5,040 permutations are admissible, each for exactly three matrices.

For each of the 5,040 label bijections pi fixing zero, and each a=0,...,7, the necessary equations above form one such permutation of the seven y's, via

    sig_a(N(pi(a)+pi(a'))) = N(a+a').

A hypothetical matching requires all eight sig_a to be admissible. Complete enumeration gives the following histogram (number of labels a admissible, number of pi):

| Admissible labels | Permutations |
|---:|---:|
| 0 | 2520 |
| 1 | 168 |
| 2 | 588 |
| 5 | 1176 |
| 6 | 588 |
| 8 | 0 |

All unlisted counts are zero. The checked cases sum to 5,040, and no label bijection passes at all eight positions. This excludes every paired-endpoint matching configuration. Together with the all-high obstruction and the known sharp star construction, it proves the theorem.

The certificate uses only exact XOR, bit-count parity, and exhaustive permutations and column choices, requiring no external packages. The claim is not dependent on the earlier field-isolate obstruction, which excluded only particular completions. No assumption on the existence, linearity or structure of any completion is made. Independent review of the structural reduction and certificate is requested. This is a new extremizer classification for the already known numerical binary-five sharp value, not an additional original open-problem solution.
