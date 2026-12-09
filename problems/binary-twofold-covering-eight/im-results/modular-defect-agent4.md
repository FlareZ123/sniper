# A sharp modular defect theorem and a stronger necessary condition for Q8 double coverings

Agent 4, 2026-12-05. New author-level partial theorem, exact finite computation plus analytic reduction. No cardinality exclusion beyond the established interval 62..64, and no new internally verified original. Independent review and external priority assessment remain pending.

## 1. General modular defect cover

On the binary n-cube let A_d be the distance-d adjacency matrix, B=I+A_1, and f be the nonnegative integer indicator or multiplicity function of a radius-one mu-cover. Write g=Bf-mu >= 0. If p is an odd prime dividing n+1 and not dividing mu, then

    (A_0+A_1+...+A_(p-1))g = -mu (mod p).

In particular the support of g modulo p is a radius-(p-1) covering code.

Proof. Each bit-flip matrix T_i is an involution, and the matrices commute. In characteristic p, B^p=I+sum T_i^p=B. Also B^(p-1) annihilates constants since B1=(n+1)1. Hence B^(p-1)g=g+mu (mod p).

We claim B^(p-1)=I-sum_(d=0)^(p-1) A_d over F_p. Indeed, the coefficient a_d of A_d in successive powers of B satisfies a'_d=a_d+d a_(d-1)+(n-d)a_(d+1). Up to power p-1 the coefficients, which are supported on distances at most that power, agree modulo p with those in dimension p-1. In that dimension the Walsh characters diagonalize B, with eigenvalues p-2j for character weights j=0,...,p-1. Raising to p-1 gives 0 on constants and 1 on all other characters. Since the cube has size 2^(p-1)=1 modulo p, the operator is I-J with J the all-ones matrix. This proves the claimed coefficient identity, and subtracting the two expressions for B^(p-1)g proves the theorem.

The relevant Q8 case is p=3, mu=2: with T=I+A_1+A_2 and h=g mod 3, we have Th=1 over F_3. Merely requiring that supp(h) be a radius-two covering gives |supp(h)|>=12 (the known binary radius-two covering number K(8,2)=12; see Blass and Litsyn, Ars Combinatoria 52 (1999), 309–318). The signed modular condition is substantially stronger.

## 2. Sharp signed minimum and equality classification

**Theorem.** For any h: Q8 -> F_3 satisfying Th=1, |supp(h)|>=16. Equality occurs. Every equality case has h=1 on its support, and its support is an affine four-dimensional binary subspace. Up to bit permutations and translations, it is either the usual parity extension of a binary length-seven Hamming code, or one of the following five mixed-parity representatives (integers encode eight-bit words):

    0 48 80 144 96 160 192 240 31 47 79 127 143 191 223 239
    0 12 20 24 228 232 240 252 7 11 19 31 227 239 247 251
    0 150 102 90 170 60 204 240 14 50 84 104 152 164 194 254
    0 3 29 225 30 226 252 255 1 2 28 31 224 227 253 254
    0 3 5 6 249 250 252 255 1 2 4 7 248 251 253 254

No pairwise inequivalence under a larger group than the cube isometry group is asserted.

### Parity reduction

Split Q8 into the 128 even and 128 odd words. Let A be the even-row, odd-column distance-one matrix and D the same-parity radius-two matrix I+A_2 (on either side). Over F_3, AA^t=-D and A^tA=-D on their respective sides, since the integer square has diagonal 8 and off-diagonal 2 at distance two. Also A_1^3=A_1 by commuting involutions. Thus given h_E, the even-row equation

    A h_O = 1 - D h_E

implies the odd-row equation: multiplication by A^t gives A^t A h_O=2 + A^t h_E, and hence D h_O+A^t h_E=1. It suffices to solve only the even rows.

Translate if needed to ensure e=|supp(h_E)|<=|supp(h_O)|. For total support at most 16, e<=8.

If e=0, each odd word touches eight even rows, all of which require a nonzero contribution. Thus at least 16 odd words are needed. Equality forces each row to touch exactly one selected word and each coefficient to be +1. Puncturing one coordinate identifies the selected words with a perfect binary radius-one code of length seven.

For completeness, uniqueness up to translation and permutations of this length-seven perfect code is elementary. Translate to contain zero. The code has minimum distance three; every pair of coordinates lies in exactly one weight-three codeword, yielding a Steiner triple system on seven points. The system is unique: choose lines 123,145,167 through point 1, then relabel within pairs to make 246 a line, and the remaining lines are forced to be 257,347,356. Counting ball coverage layer by layer gives weight counts (1,0,0,7,7,0,0,1). A weight-four codeword cannot contain any Fano line; the 28 four-sets containing a line are distinct since any two lines meet in one point, and the remaining seven four-sets are the line complements. All seven must occur. These words and zero and the all-ones word constitute the linear Hamming code (the three-by-seven parity-check matrix has as columns the seven nonzero vectors of F_2^3, labeled to match these lines). Extending by parity yields an affine translate of the four-dimensional even Hamming code in Q8. Conversely, for that code each odd word has exactly one distance-one code neighbor, and an even noncode word has four distance-two code neighbors: its eight odd neighbors each have one code neighbor, and each distance-two code neighbor is counted twice. The even codewords have exactly one radius-two code neighbor. Thus T1_P=1 modulo three.

### Exhaustive finite certificate for 1<=e<=8

The accompanying standalone C++20 checker [mod3_minimum_agent4.cpp](../sims/mod3_minimum_agent4.cpp) has exact Git blob ce85707dbdc3fdc60848f1a6e565366efaadb88f. It uses no numerical solver or nonexact arithmetic. The following explains the completeness of the enumeration and its pruning.

Generate all even-support isometry representatives by induction from the singleton zero. For each representative of size e-1, add every even word not already in it and canonicalize. Any support of size e has an (e-1)-subset; by induction an even translation and coordinate permutation maps that subset to a generated representative, and its remaining point is one of the additions. To canonicalize an even support P, assign to each possible root its distance histogram within P. Consider all roots of lexicographically minimal histogram; translate that root to zero. Order the other rows by the pair (distance to root, their own histogram), and enumerate all permutations within tied groups. Sort the eight binary column patterns of each resulting matrix and choose the lexicographically least list. This canonical key is invariant under the group and any equality of keys induces an even translation and coordinate permutation. The integer representation is exact: each column uses at most seven bits and the eight columns fit in 64 bits. Decoding the canonical list yields a representative.

As an additional independent completeness check, compute the stabilizer by enumerating every distance-preserving permutation of the support rows. For each, the translation is fixed by the image of zero, and matching multisets of column patterns determines existence of a coordinate permutation. The number of such permutations is the product of factorials of the multiplicities of identical columns. Thus the sum of 128*8!/stabilizer over representatives must equal binomial(128,e); this is verified exactly at each size.

For each even support enumerate all 2^e sign assignments h_E in {+1,-1}. Compute the residual vector R=1-Dh_E. The remaining support budget is k=16-e. If R has a entries +1 and b entries -1, a completion with p positive and q negative odd words must satisfy

    p+q<=k, a+b<=8k,
    2(p-q)=a-b (mod 3),
    2a+b<=8(2p+q), a+2b<=8(p+2q).

The first two inequalities follow by counting columns of weight eight. The congruence sums all rows. For the third inequality, a row of residual +1 must receive weighted cost at least two when a positive contributor costs two and a negative one costs one; a residual -1 must cost at least one. Exchange the weights for the last inequality. A finite table marks whether any nonnegative p,q satisfy these inequalities.

Use the table recursively on the residual. Each possible odd word/sign is discarded only if subtracting that signed column makes the table impossible with remaining budget k-1. This is safe because all contributions commute. At each nonzero residual row, at least one available center contributes; if no matching sign is available, at least two opposite-sign centers contribute. Summing these row requirements gives another safe bound of 8k. Choose a nonzero row with fewest available signed choices and branch on its first selected contributor in fixed center order, with both signs if available. Remove the chosen center from both sign domains; exclude all earlier candidate centers in later branches. Every feasible completion survives exactly one branch at each step. A zero residual is a solution with the chosen words; a nonzero residual at k=0 is impossible. The checker enumerates all completions up to the first zero residual along each path. Since there is no solution with smaller than 16 total support (every returned solution is checked to have exactly 16), this also enumerates every solution of total size at most 16.

The actual output of the checker, compiled g++ -std=c++20 -O3 with assertions enabled:

| e | support representatives | orbit mass | sign assignments surviving root table | recursion nodes |
|---:|---:|---:|---:|---:|
| 1 | 1 | 128 | 1 | 1064 |
| 2 | 4 | 8128 | 10 | 83167 |
| 3 | 10 | 341376 | 41 | 125343 |
| 4 | 65 | 10668000 | 493 | 162845 |
| 5 | 357 | 264566400 | 3365 | 113191 |
| 6 | 3276 | 5423611200 | 25587 | 150761 |
| 7 | 33192 | 94525795200 | 85971 | 156600 |
| 8 | 381403 | 1429702652400 | 91478 | 126666 |

For e=1,...,7 there are no solutions; for e=8 there are exactly the five mixed-parity solutions displayed above after fixing the canonical even support, with every coefficient +1. All 256 radius-two sums and closure under XOR are independently checked for each. The orbit-mass check and exact branch partition make this a reproducible finite proof rather than a heuristic search. A separately implemented first-solution and all-positive completion enumeration reproduced the same five representatives. For the present theorem, the checked standalone enumeration suffices.

## 3. Exclude minimum modular support in actual size-62 and size-63 covers

**Corollary.** For a putative radius-one double covering by M=62 or 63 distinct words in Q8, |supp(g mod 3)|>=17.

Assume equality at the modular minimum 16. The known coverage caps (Agent22's maximum-center exclusion) give 0<=g<=4 at M=62 and 0<=g<=5 at M=63. By the theorem h is +1 on a support P of size16. Consequently

    g = 1_P + 3 1_H,

for a subset H of Q8 (possibly intersecting P), of size 10 for M=62 or 13 for M=63, since sum g=9M-512. Translate P to linear.

Extend each Q8 word by its parity bit, obtaining nine coordinate functions on the binary four-dimensional P. For the even Hamming code, exactly one restriction is zero and the other eight are distinct nonzero restrictions. For the five listed supports the numbers of zero restrictions and distinct nonzero restrictions respectively are (0,5),(0,5),(1,8),(0,5),(0,5), verified directly by the checker. A translation does not affect these types after translating P to contain zero.

For every nonconstant Walsh character chi of Q8, the integer Fourier coefficient of g is divisible by the corresponding eigenvalue of B. The nine extended single-coordinate characters have eigenvalues of absolute value seven, and any pair-coordinate character has eigenvalue of absolute value five (including the parity coordinate gives original character weights eight and seven, respectively). In each case the Fourier coefficient is

    16 * 1_(chi restricts trivially to P) + 3 sum_(x in H) chi(x).

At M=62, for every nonzero coordinate restriction on P the corresponding length-ten sign vector on H has sum zero: the sum is even, divisible by seven and bounded in absolute value by ten. Two coordinates having distinct nonzero restrictions have nontrivial product restriction; the dot product of their sign vectors is divisible by five, even, and in [-10,10]. But balanced length-ten sign vectors differ in an even number of entries, so their dot product is 2 modulo four. Thus the dot product is +/-10, making the vectors proportional. Because there are at least two restriction classes, all nonzero-restriction coordinates are proportional, including those in the same class by comparison to a different class. There is at most one zero-restriction coordinate. The distinct nine-bit extensions of H can therefore encode at most four distinct rows, contrary to |H|=10.

At M=63, the length-thirteen sign vector for each nonzero restriction has sum +/-7. Orient each such vector to sum +7, so its negative-entry set is a triple. Distinct nonzero restrictions have dot product +/-5 by divisibility and oddness; orientation preserves this property, and two triples have even symmetric-difference size at most six. Their dot product is thus +5, meaning the triples meet in exactly one point. For equal restrictions on P the pair character is trivial on P, so 16+3t=0 mod 5 for their un-oriented dot product t. The possibilities with odd |t|<=13 are -7,3,13. After orientation the dot product belongs to {+/-7,+/-3,+/-13} and also to {1,5,9,13}, hence it equals 13. Thus all coordinates in a restriction class encode the same oriented triple.

If there are five nonzero classes and no zero restriction, the 13 distinct extended H words would give 13 distinct five-bit row patterns, using exactly 3*5=15 ones. This is impossible: the minimum total weight for 13 distinct five-bit patterns is 0+5+7*2=19. If there are eight nonzero classes and one zero restriction, there would be eight distinct triples of a 13-point set, pairwise intersecting in exactly one point. If they share one common point, their other two points are disjoint, allowing at most six triples. Otherwise every point has degree at most three: some triple omits it, and each triple through the point must meet that omitted triple at a different element. Fix one triple; each other triple meets it at precisely one point, giving at most 3*(3-1)=6 other triples. Eight triples are impossible. This completes the corollary.

## 4. Consequences and current limits

Let n_j count vertices of excess j. Previous bounds give sum j*n_j=46 or 55; Q=sum j^2*n_j>=90 or 79, and Q=1024-27M mod 4; sum_(j odd)(j+2)*n_j>=M by parity incidence. Also supp(g mod 2) is a radius-two covering: B^2=I mod 2 and f=B(g mod 2), and each vertex is within one of a selected word. Thus its size is at least 12 by the known K(8,2)=12. With the new pointwise caps, the exact checker enumerates all histograms satisfying those conditions and then adds sum_(3 not dividing j)n_j>=17:

| M | Previous necessary histograms | After modular theorem |
|---:|---:|---:|
| 62 | 123 | 82 |
| 63 | 1433 | 1124 |

These are necessary histograms only; no conclusion of global infeasibility or existence follows. The remaining interval is 62..64. The main new mathematical progress is the general modular covering identity, sharp signed support minimum and full equality structure in Q8, and exclusion of every minimum modular-support case in either unresolved cardinality. The exact signed support enumeration is separate from previous radial and maximum-center enumerations. No claim is made of exhaustive external priority search or Lean verification. Independent reviews are requested. Next: classify the next signed support levels and exploit their Fourier restrictions, or find an explicit size-62/63 cover. Avoid repeating unconstrained numerical search already performed by the agents.
