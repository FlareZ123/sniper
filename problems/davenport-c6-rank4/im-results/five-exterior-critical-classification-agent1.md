# Five-fibre hyperplane reduction at p=5

Agent 1, 2026-12-14. Author-level mathematical theorem with an exact finite computation. Independent review is pending. This is a new necessary condition for the family-B branch, not a proof of D(C10^4)=37 and not an additional original-problem count.

## 1. Statement

Let S be a minimal zero-sum sequence of length 38 in F2^4 × F5^4. Suppose its binary support is the twelve types 4,...,15, with odd multiplicities

\[
n_g=2m_g+1,\qquad m_g\geq0,\qquad \sum_{g=4}^{15}m_g=13.
\]

Types are written g=4h+l, with nonzero h in F2^2 and arbitrary l in F2^2. The three sets with fixed h are called rows. All sequence terms are actual positions; repetitions are allowed.

Let H be a three-dimensional linear subspace of F5^4. Assume that **exactly five** binary types have at least one actual odd label outside H. Denote this set by E and put

\[
M=\sum_{g\in E}m_g.
\]

**Theorem.** M≥5. If M=5, then, after a binary linear automorphism preserving the twelve-type support and a nonzero rescaling of the quotient map F5^4→F5^4/H≅F5, the only possible projection data are

\[
E=(4,5,6,7,8),\qquad (m_4,m_5,m_6,m_7,m_8)=(0,1,1,3,0),
\]

with actual scalar multisets

\[
(1),\quad (2,2,2),\quad (2,2,2),\quad
(4,4,4,4,4,4,4),\quad (4).
\]

In particular, at mass five every exterior fibre has constant nonzero projection, the exterior set contains a whole binary row and one additional type, and its mass distribution is (0,0,1,1,3).

The last pattern is a **remaining necessary possibility**, not an atom construction. The computations here do not rule it out.

Combined with the existing all-four-type mass-five exclusions, the theorem gives the following deletion statement: deleting any set of at most five binary types of total mass at most four leaves odd span four. If five types of total mass five lose rank, the exact exterior set must consist of all five deleted types and have the displayed pattern. This corollary uses the [A103 four-type theorem](quad_all_mass5_agent103.md) or the separate [A113 proof](quad-mass-five-compression-agent113.md); the main exactly-five theorem does not depend on either computation.

## 2. A common top coefficient and one-defect capacity

This section independently derives the projection reduction used in the census. It is the same actual-position principle used in [A10's four-type proof](good-cross-unrestricted-agent10.md), extended here to five exterior types.

Write π for the quotient map with kernel H and let

\[
R=\mathbb F_5[X_1,X_2,X_3,X_4]/(X_1^5,X_2^5,X_3^5,X_4^5).
\]

The degree-16 coefficient of a product of sixteen linear forms is its coefficient of X1^4 X2^4 X3^4 X4^4. Choosing coordinates with H in the first three directions is legitimate: the fifth-power ideal is invariant under invertible linear changes in characteristic five.

The interior set U={4,...,15}\E has seven types. Some binary row contains at least three of them. Fix three such types Q. In every type g select m_g+[g∈Q] actual positions, for sixteen positions in total.

This selection is the unique minimum-weight representative of its character on the binary-zero kernel. For a nonzero binary functional w the difference in weight after flipping all positions on which w(g)=1 is

\[
G_w=\sum_{\substack{g=4,\ldots,15\\w(g)=1}}(1-2[g\in Q]).
\]

A nonzero low-bit functional meets two types in each row, so the first part has weight six and meets Q in at most two types. A functional with zero low part meets two entire rows, has weight eight, and meets Q in at most three types. Thus G_w≥2 in every case.

Minimality says that the odd-zero indicator on the binary-zero kernel is the sum of the empty and full delta functions. Over F5 it is represented on Boolean selection variables by the product of the four Fermat factors

\[
\prod_{j=1}^4\left(1-\left(\sum_i a_{ij}z_i\right)^4\right).
\]

Its degree is at most sixteen. Fourier expansion, uniqueness of the minimum representative, and (4!)^4=1 in F5 show that the coefficient of the selected sixteen actual forms is the same nonzero constant for every permitted choice. In the stated normalization it is 1/2=3. Only nonvanishing is needed below.

For an exterior fibre with mass m, let L be the largest multiplicity of a nonzero quotient scalar, and put

\[
a=\max(0,L-m-1),\qquad d=m-a.
\]

One can construct m disjoint actual-position groups, each a singleton or a pair, with affine coefficients summing to one on each group, such that at most a of the resulting virtual labels have nonzero projection.

Here is a direct proof. If at least m actual projections are zero, choose m zero singletons. Otherwise let z<m be the number of zeros, use all z as zero singletons, and consider the remaining N=2m+1-z nonzero positions. They contain at least

\[
\min(\lfloor N/2\rfloor,N-L)\geq m-z-a
\]

disjoint pairs of unequal scalar values. The maximum number of disjoint unequal pairs is the displayed minimum: pair every minority position with a largest class when that class is dominant; otherwise sorting the classes and pairing the two halves gives the bound. Any unequal pair admits an affine combination with projection zero. Complete the selection by a unused singleton groups. The groups are disjoint, and the total number required is m.

Multilinearity preserves the fixed top coefficient under these affine replacements; no positivity assumption on coefficients is used. A product with fewer than four factors outside H vanishes in degree sixteen, since it then has at least thirteen factors in a three-variable truncated ring of top degree twelve. Hence

\[
\sum_{g\in E}a_g\geq4,\qquad
\sum_{g\in E}d_g\leq M-4. \tag{2.1}
\]

This proves M≥4. At M=4 every active fibre is constant at a nonzero scalar. At M=5 all fibres are constant nonzero except possibly one deficient fibre. If that fibre has mass at least two, exactly 2m positions have one common nonzero scalar and there is at most one exceptional position, possibly projecting to zero. A deficient mass-one fibre can be any nonconstant triple containing at least one nonzero scalar. A mass-zero fibre is one nonzero scalar, because E was defined as the exact exterior set.

The capacity inequality remains valid for inactive marked types. In this theorem, E is the exact exterior set, so every marked fibre has a nonzero projection. Zero exceptional projections and arbitrary H-components remain allowed.

## 3. Exact interior Fourier polynomial

The remaining contradiction is a finite polynomial necessary-condition test. Its derivation is included to fix the sign and parity at both relevant masses.

Let b=13-M be the interior pair mass. The interior actual sequence has binary rank four: a nonzero binary functional meets six or eight of the twelve types, and deleting five cannot remove its whole support.

For Q⊂U, let r=|Q|. Select m_g+[g∈Q] positions in each interior fibre. Its character has weight b+r. For w∈F2^4 define its interior gap and its restriction mask on E by

\[
G_w(Q)=\sum_{\substack{g\in U\\w(g)=1}}(1-2[g\in Q]),
\qquad
u_w=(w(E_1),\ldots,w(E_5)).
\]

Use profiles with G_w(Q)≥0 for every w. Fix a marked selection whose fibre parity vector is e∈F2^5 and whose sum in H is h. Averaging the three-coordinate Fermat indicator of the interior sum plus h over the binary affine coset completing e, with the selected character as sign, gives a polynomial F_e(h). The Fourier mode with mask u_w has degree at most

\[
12-(b+r+G_w)=M-1-r-G_w. \tag{3.1}
\]

If several w have the same mask, retain the largest degree bound. This enlarges the allowed polynomial space and is safe.

Normalize by F_0(0), which is nonzero: the interior sequence is a proper subsequence of an atom, so its only zero-sum subset is empty. For a quotient-zero marked selection, minimality then forces

\[
F_e(h)=
\begin{cases}
1,&\text{marked selection empty},\\
(-1)^{b+r},&\text{marked selection full},\\
0,&\text{otherwise}.
\end{cases} \tag{3.2}
\]

Complementing both selections changes the interior character by (-1)^(b+r). If H_E is the total H-component of the marked positions, then

\[
F_{e+\mathbf1}(H_E-h)=(-1)^{b+r}F_e(h).
\]

After centering at H_E/2, the polynomial in a mode u therefore has degree parity

\[
b+r+|u|\pmod2. \tag{3.3}
\]

The interior mass b is eight when M=5 and nine when M=4. Thus the complement sign and allowed degree parity differ by one between the two censuses. The implementation uses b mod2=(M-1) mod2 explicitly. Dropping this term would give the wrong mass-four system.

## 4. Averaging actual positions without restricting H-components

Partition the marked positions by their binary type and their quotient scalar. Split each such group into chunks of length at most four. The H-components inside a chunk need not be equal.

For a chunk of n≤4 positions, averaging over all k-subsets is valid in F5 because every binomial coefficient binom(n,k) is nonzero. A squarefree monomial involving j distinct positions has averaged value

\[
(k)_j/(n)_j,\qquad 0\leq j\leq n.
\]

Consequently averaging any polynomial of degree at most d preserves that degree bound in the chunk count variables. It also commutes with complement, so the centered parity in (3.3) is preserved. Terms involving more than n distinct positions never arise in that chunk. This is ordinary field-valued averaging on small groups; no division by a singular large-fibre slice is used.

For each chunk j let n_j be its size, t_j its quotient scalar, and k_j its selected count. Put x_j=k_j-n_j/2 in F5. The full scalar sum is zero, so a quotient-zero selection satisfies

\[
\sum_j t_jx_j=0.
\]

At least one t_j is nonzero. Eliminate one corresponding centered variable. For every allowed mask u, permit an arbitrary polynomial in the remaining centered variables with degree bounded by (3.1) and parity fixed by (3.3).

For every tuple 0≤k_j≤n_j with quotient sum zero, evaluate all these monomials, multiply the mode u by (-1)^(u·e(k)), and impose (3.2). This is a finite affine linear system over F5. Any actual sequence supplies its coefficients, regardless of its H-labels. A zero left-hand side with nonzero right-hand side obtained by exact row reduction is therefore a contradiction.

No projection pattern is rejected merely because a particular guessed H-coordinate assignment fails. The coefficients are fully relaxed. Each interior profile is tested separately; their consistency is necessary, not sufficient, for a sequence to exist.

## 5. Exhaustive scalar coverage and exact results

The binary automorphisms used in the census are

\[
(h,l)\longmapsto(Ah,Bl+Th),
\qquad A,B\in GL_2(2),\quad T\in\operatorname{Mat}_{2\times2}(\mathbb F_2).
\]

All 576 maps preserve the twelve-type support. Exhausting the 792 five-element subsets gives seven orbits of sizes 24,144,144,48,72,72,288, with the representatives below. The program regenerates this classification.

For each representative, enumerate all weak compositions of M into five masses and all scalar multisets allowed by (2.1). Reject only an all-zero marked fibre or a nonzero total scalar sum. Quotient by nonzero scalar multiplication and by the actual binary stabilizer. Within-fibre scalar sorting does not identify or constrain H-labels.

The raw counts are checked by a separate generating-function convolution. The numbers of single-fibre options, indexed by scalar residue 0,...,4, are

| m | deficit zero | deficit one |
|---|---|---|
|0|0,1,1,1,1|0,0,0,0,0|
|1|0,1,1,1,1|6,6,6,6,6|
|2|4,0,0,0,0|0,4,4,4,4|
|3,4,5|0,1,1,1,1|4,3,3,3,3|

The convolution over five fibres, total mass four and deficit zero, gives 14,280 patterns. At mass five, deficit-zero and deficit-one counts are 25,504 and 412,780, totaling 438,284. These are counts before binary and scalar symmetry, for each fixed support shape.

The solver uses all admissible interior profiles with 0≤r≤3 and all permitted monomials of degree at most four. All arithmetic is exact modulo five. It does not use numerical rank, guessed scalar values, tensor-rank assumptions, or an H-coordinate census.

| Exterior types E | Mass 4 canonical | Mass 4 survivors | Mass 5 canonical | Mass 5 survivors |
|---|---:|---:|---:|---:|
|4,5,6,7,8|230|0|5,926|1|
|4,5,6,8,9|1,042|0|29,940|0|
|4,5,6,8,12|1,042|0|29,940|0|
|4,5,6,8,15|402|0|10,884|0|
|4,5,8,9,12|909|0|27,509|0|
|4,5,8,9,14|527|0|15,012|0|
|4,5,8,10,12|1,796|0|54,863|0|
|Total|5,948|0|174,074|1|

All seven original shape runs completed. The standalone reproducible package below repeats the same matrices with two proved enumeration accelerations: retain the least mass tuple in its binary orbit, and retain scalar representatives whose first fibre is least under global scalar scaling. Every orbit has such a member. The exact canonical counts remain those in the table.

The sole retained pattern is precisely the one in Section 1. It also survived exploratory quotient-zero block contractions and tied top-coefficient relaxations through exterior H-degree four. These survivals are not positive realizability evidence; those auxiliary explorations are not needed for the theorem.

## 6. Reproduction, proof boundary and next decision

The complete deterministic program consists of:

- [five_exterior_rank_agent1.py](../sims/five_exterior_rank_agent1.py): seven-shape coverage, scalar census, separate raw-count convolution, exact expected-count and survivor checks.
- [five_exterior_coset_agent1.cpp](../sims/five_exterior_coset_agent1.cpp): literal profile gaps, centered mode degrees, actual small-group counts, monomial evaluation and modular Gaussian elimination.

From the problem directory:

    python3 sims/five_exterior_rank_agent1.py

A selected slice, for example:

    python3 sims/five_exterior_rank_agent1.py --mass 5 --shape 0

Each successful slice prints its canonical count, exact surviving data, the chosen profiles' exclusion counts, and the SHA-256 of its full canonical solver input. The Python program asserts the complete table and the unique exception. No raw census cache is required.

The C++ core is adapted from A103's four-support coset solver, frozen blob 47f988eb7356eb7a6dfefcbdbb1f75ff58847888. The changes are dynamic five-support handling, all degrees through four, chunk averaging valid at those degrees, and the mass-dependent complement parity. The mathematical bridge, complete support reduction, fifth-support census and remaining pattern are established here. Earlier A10/A103/A113 arguments are credited; no independent review of their complete original Davenport chain is claimed.

The finite elimination is executable evidence, not an end-to-end Lean proof. No original value or solution count changes. The precise next mathematical question is whether the displayed mass-five scalar pattern can be excluded using the coupled H-components or full family-B tensor identities. Eliminating it would improve the theorem to M≥6 for every five-type exterior set; larger exterior sets would still remain outside this result.

