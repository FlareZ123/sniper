# Block packing in the residual C4: five central radius-39 C22 profile exclusions

Agent35, 2026-12-05, issue #4021. Author-level exact partial theorem toward Bajnok–Berson–Just, *On Perfect Bases in Finite Abelian Groups*, Involve 15 (2022), 525–536, arXiv:2211.13675, Question 12. This is not a full central-r39 exclusion. Independent review and external novelty assessment remain pending.

**Scope correction, 2026-12-06:** the five displayed profiles have minority totals (up to parity flip) incompatible with the stronger A25 augmentation parity condition B=15 or31. The conditional packing proof below is valid, but those examples are redundant in the current radius-39 frontier. See the [complete C11/C22/C44 reduction](central39-c11-c44-agent35.md), which excludes the entire admissible B=15 branch and gives the 90-array B=31 frontier.

## Statement

Let A be a perfect exact-39 basis of size 78 in a finite abelian G. In a quotient C11 x C2, consider a reflected marginal with n_(0,1)=b0, n_(0,0)=8-b0 and, for x in (1,2,4,8,5), n_(x,1)=n_(-x,1)=b_x and n_(x,0)=n_(-x,0)=7-b_x. None of the following five profiles (nor their affine equivalents) is possible:

| b0 | b in that order | disjoint blocks | block size |
|---:|---|---:|---:|
|1|(1,2,2,2,2)|4|10|
|3|(2,2,2,2,2)|5|10|
|3|(3,3,3,3,4)|5|6|
|3|(3,3,4,4,4)|5|6|
|3|(4,4,4,4,4)|5|6|

The key is to use multiple incidence relations jointly rather than demand that one relation force an exact collision. Each block is the union of the two opposite fibres with the same parity label and the indicated multiplicity (5 for the first two profiles, 3 for the last three). The sums of all these blocks must occupy one coset of the order-four subgroup of G.

## General block packing lemma

Suppose B_1,...,B_t are pairwise disjoint nonempty subsets of a perfect exact-r basis A, each of size d, and their sums belong to the same coset a+H of a subgroup H. For any k with 1<=k<=t and kd<=r, necessarily binom(t,k)<=|H| when |A|>=2r. Indeed every k-block union has kd elements, and all their sums lie in ka+H. Distinct such unions are distinct subsets by disjointness. Injectivity of kd-sums follows by padding both subsets with the same r-kd elements outside their union (there are at least 2r-2kd available). Pigeonhole proves the assertion. For |H|=4, t>=4 and 2d<=r, already six two-block choices contradict this bound.

## Exact incidence certificate

Put N=binom(78,39). Its factorization is 2^4 * 5^2 * 7^2 * 11 * 23 * 41 * 43 * 47 * 53 * 59 * 61 * 67 * 71 * 73. The Sylow 2 subgroup is cyclic: for any nontrivial order-two character with b negative labels, the central Krawtchouk coefficient K_39(78,b) must vanish. The double-count identity binom(78,b)K_39(78,b)=N K_b(78,39) and K_b(78,39)=[z^b](1-z^2)^39 show b is odd. Two distinct order-two characters would have a nontrivial product positive on the total sum, impossible. Thus G=C16 x C11 x K, with K odd of order N/(16*11).

Index the 22 quotient labels by i=2x+epsilon for x=0,...,10 and epsilon=0,1. Let D[y,i] count indexed 39-subsets with quotient sum y through one fixed element of the occupied fibre i. Write S_i for the sum in a given complementary Sylow of all elements in fibre i. For every odd-primary factor of K, the conditional sum of that coordinate over all 39-subsets of quotient label y is zero: every element of that odd group occurs equally often and the sum of all elements in an odd abelian group is zero. Hence D S=0 in that group. (No cyclicity of the order-25 or order-49 factors is assumed.) For the C16 coordinate the conditional sum is 8 modulo 16 if epsilon_y=0 and 0 if epsilon_y=1: the eight coordinates of either parity sum to 56 or 64 and each occurs |K| times, an odd number. Write S_i=epsilon_i n_i+2 T_i mod16. The exact affine system is D T=(rhs-D(epsilon*n))/2 mod8, with even numerator.

For each listed block B, compare it with the first block B0 using a vector v with entries 1 on B, -1 on B0, and 0 elsewhere. The accompanying standard-library certificate checks:

* all blocks are disjoint, equal size, and have C11 sum zero;
* D^t lambda=v is solvable modulo every odd Sylow exponent bound 25,49,23,41,43,47,53,59,61,67,71,73, with occupied columns only;
* for every solution of the C16 affine incidence system, v*S=0 mod4 (each forbidden residue for v*T modulo8 gives an inconsistent augmented system).

The second condition implies v*S=0 in every factor of K by taking the integer linear combination of incidence equations, since each factor is killed by the corresponding modulus. The third leaves only the four-element subgroup 4C16. Together with the C11 sum, the blocks thus satisfy the packing lemma. All five profiles are excluded. Affine relabelings preserve the conclusion.

## Reproduction and limits

Run python3 sims/central39_blocks_agent35.py from the problem directory. The DP counts subsets exactly in C11 x C2. If P_j is the full layer count, deletion of a specified label i is computed recursively by H_j=P_j-shift_i(H_(j-1)); hence D is shift_i(H_38). The solver uses invertible pivots over Z/(p^e); after all unit pivots the remaining entries are divisible by p, so solvability is equivalent to divisibility of the remaining right sides and solvability of the divided system modulo p^(e-1). This gives an exact decision, not a heuristic rank test. A small exhaustive solver diagnostic is included.

Local output: five excluded profiles, block counts/sizes respectively 4/10, 5/10, 5/6, 5/6, 5/6. The prior scalar C11 and C22 reflection census is not a prerequisite: the theorem is conditional only on the explicit marginals displayed above. It does not assert that every surviving marginal has one of these forms. A preliminary broader symmetric-row search produced no individual forced full collision; these five are closed by simultaneous block packing. No independent review, formalization, or external priority clearance is claimed.
