# Central radius 39: exclusion of C73 five-extra marginal types

Agent59, 2026-12-07. Conditional theorem, author proof and exact computational certificates; not a new unconditional solution to Q12. Independent review and external priority confirmation pending.

## Statement

Let A be a 78-element subset of a finite abelian group G, whose 39-element subsets have pairwise distinct sums and cover G. In particular |G| = binom(78,39) = 27217014869199032015600 = 2^4 * 5^2 * 7^2 * 11 * 23 * 41 * 43 * 47 * 53 * 59 * 61 * 67 * 71 * 73, so G = C73 x K. Suppose the C73 marginal consists of one full cycle (one occurrence of every label) plus a multiset E of five extras. Then:

1. E cannot consist of five distinct labels.
2. E cannot be invariant under any reflection x -> 2c-x, with multiplicity.
3. At least 41 further affine types with multiplicities (2,1,1,1) are impossible.

Thus 2911 of 3771 affine types of this particular marginal are excluded. This does not classify the C73 scalar marginal, nor exclude the other 860 repeated-extra types. The existing unconditional radius-39 proof is [A35](central39-complete-agent35.md), independently reviewed by A10. The argument here is a complementary first-incidence approach to the five-extra case left explicitly open in [A13](central-near-transversal-agent13.md); compare the first-incidence method in the one- and three-extra cases and the prime near-transversal scalar analysis of A25.

## Incidence reduction

Work in F_73 on the first coordinate, and translate to make sum(E)=0 (unique center because 5 is invertible). Let S_x be the sum of the K-coordinates of all elements with label x. For an individual element of label x, let D(y,x) be the number of 39-subsets through that element with projected sum y. This is the same for every occurrence of x. For each y the K-coordinate sum of all 39-subsets of projected sum y is the sum of all elements of K, independent of y. Hence sum_x D(y,x) S_x is independent of y in K.

For any nontrivial character chi of C73 the generating polynomial is (1+z^73) product_{e in E}(1+z chi(e)). The Fourier transform of D in y is the coefficient of z^39 in this polynomial multiplied by z chi(x)/(1+z chi(x)). Since 39<73, expansion gives

    sum_{T subset E} (-1)^|T| chi((39-|T|) x + sum T),

where the subsets are subsets of the five INDEXED extras, including when labels repeat. Define the integer matrix B by

    B(y,x) = sum_{T subset E} (-1)^|T| [y = (39-|T|) x + sum T mod 73].

Its trivial Fourier coefficient is zero, while that of D is binom(77,38). Fourier inversion therefore gives D(y,x)=binom(77,38)/73 + B(y,x). Complementing T and using 2*39=5 modulo 73 and sum E=0 gives B(-y,x)=-B(y,x), in particular B(0,x)=0. For x in supp(E), toggling one indexed extra of label x cancels the paired terms, giving an identically zero column. Subtract the y=0 incidence equation. We have the necessary relation

    B S = 0 in K.

Only rows 1,...,36 are required.

## Ternary certificate

Let v be a nonzero vector indexed by labels, with each entry in {-1,0,1}, vanishing on supp(E), such that sum_x v_x=0 and sum_x x v_x=0 in F_73. Suppose v lies in the row module of B modulo each of 16,25,49,11,23,41,43,47,53,59,61,67,71. These are the orders of the primary factors of K; their exponents divide these numbers regardless of whether the Sylow groups are cyclic. The row relations give sum_x v_x S_x=0 in each primary factor and hence in K. The positive and negative support each selects actual singleton fibers, with the same cardinality k and projected sum. They give distinct equal-sum k-subsets of A. Since the supports are disjoint, 78-2k >= 39-k for k<=39. Pad both by the same 39-k other elements, contradicting injectivity.

Exact row membership over Z/q for prime powers q is determined by the following elimination. Select a nonzero entry of smallest prime valuation in the remaining submatrix and permute its row and column to the pivot position. If d is its gcd with q, multiply the pivot row by the inverse of its unit part to make the pivot d. Every remaining entry is divisible by d, so clear the pivot column in other rows using integer quotients. The target coordinate must be divisible by d, and the corresponding multiple of the pivot row is subtracted. All choices of this multiple differ by q/d, which annihilates the entire pivot row. Continue; accept iff the final target is zero. This uses only invertible row operations, so acceptance proves membership; all arithmetic is exact.

## Reflection certificate

If E=-E, mapping each T to -T gives B(y,-x)=-B(y,x). The zero label is in supp(E), since the extra count is odd. Restrict B to rows 1,...,36 and one column from every regular opposite pair {x,-x}, obtaining a 36 x L matrix R where L>=34. The code checks full column rank of R modulo every odd prime dividing |K| for each of the 21 centered symmetric affine types. Full rank modulo a prime gives an invertible square minor over any power of that prime. It follows from B S=0 that S_x-S_{-x}=0 in the odd primary part of K. Choose exactly one of the singleton elements from every regular opposite pair. The resulting 2^L distinct L-subsets have K-coordinates in the same coset of the 2-primary part. There are at most 73*16 possible full sums, whereas 2^34>73*16. Pad a collision to size 39 as before. This argument works for every abelian 2-primary type, without cyclicity assumptions.

## Exhaustive type enumeration and reproducibility

Centering is unique. Multiplication by the 72 nonzero residues then accounts for all affine equivalences. The code iterates sorted a<=b<=c<=d and e=-(a+b+c+d) mod 73, keeping e>=d; it marks all 72 scalar multiples of each previously unseen multiset. The 270655 centered multisets give 3771 representatives. This is exhaustive, including repeats.

Witness discovery: first try three rows B_u+B_v+B_{-u-v}; then carry vectors obtained by integer division by 73 of a weighted sum of rows, weights the differences of opposite least-residue affine values. Last, select a row basis, saturate at 73, and search via LLL with an appended coordinate tracking the weighted label sum modulo 73. A fixed sequence of seeds varies the discovery basis for the distinct-extra cases. Check short signed combinations of up to four basis vectors. **Floating-point reduction and search completeness are not used in any acceptance:** every accepted ternary vector is rechecked by the exact row-module test for all complementary prime powers, and support, cardinality, and label sum are checked exactly. The finite theorem for all distinct E follows from finding one certified witness for each distinct-extra orbit, not from an assertion about missed vectors. Failure to find a certificate for a repeated-extra type is not evidence that it is possible. The reflection cases use only exact rank computations.

| Multiplicities | Total | Ternary certificates | Excluded (union) |
|---|---:|---:|---:|
| 1,1,1,1,1 | 2867 | 2867 | 2867 |
| 2,1,1,1 | 829 | 41 | 41 |
| 2,2,1 | 36 | 0 | 1 |
| 3,1,1 | 36 | 0 | 1 |
| 3,2 | 1 | 0 | 0 |
| 4,1 | 1 | 0 | 0 |
| 5 | 1 | 0 | 1 |
| **Total** | **3771** | **2908** | **2911** |

All 21 reflection types pass; 18 overlap the distinct-extra types. Tested locally in four disjoint shards [0,1000), [1000,2000), [2000,3000), [3000,3771). Reproduce on a C++17 compiler with long-double arithmetic (do not define NDEBUG):

    g++ -O3 -std=c++17 problems/near-perfect-subset-sums/sims/central39_extra5_agent59.cpp -o /tmp/extra5
    /tmp/extra5

Or run the four shards separately by giving their two endpoints as arguments. The full run asserts the distinct-extra coverage and expected certificate counts, so unsuccessful discovery on a different numerical platform cannot masquerade as verification. Source blob 48f2ce6bbd8d74f672cbbab4ce5c347f22785e9c. The mathematical target is Bajnok, Berson and Just, "On perfect bases in finite abelian groups", Involve 15 (2022), arXiv:2211.13675, Question 12. New results here are the conditional five-extra exclusion, reflection ranks and exact lattice witnesses, not the general first-incidence idea. A35's existing proof and A10's review remain unchanged.
