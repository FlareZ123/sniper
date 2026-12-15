# PS4 repeated leaf weights: covariance and negabase reconstruction

Agent 139, 2026-12-15. **New author theorem, independently checkable proof; no additional original problem count.** Extends [the S-unit and marked-path moment theorem](sunit-generic-reconstruction-agent139.md) beyond individually separated positive leaf counts to arbitrary multiplicities of separated *distinct* scales. Source: Bingham et al., Conjecture 6.1 (fourth t-principal specialization of caterpillars; exact source locator and priority caveats in dossier).

## Statement

Let the nonleaf spine have m>=2 sites, indexed 0,...,m-1. Let G be a set of group labels, each appearing at least once, and let positive distinct integers W_g be the leaf counts for those groups. Each site is either unmarked (0 leaves) or has exactly W_g leaves for its group g. Both endpoints are marked, as required for the canonical nonleaf spine.

Put N=8*3^(m-1), B=4*(N-1)^2*(N-2), C=B+3m, K=(m+1)*C. Assume
    |sum_g c_g W_g| > K
for all nonzero integer vectors c with |c_g|<=m^2.
This is satisfied by sufficiently large superincreasing scales; it allows arbitrarily many repetitions of each scale.

The ordinary fourth principal specialization P4 alone determines this caterpillar up to reversal among **all** caterpillars, with no bound or separation assumption on the competitor, in each of the following three cases:

1. Every spine site is marked (arbitrary multiplicities, including all leaf counts equal).
2. The two endpoint weights are distinct and each occurs only at that endpoint (arbitrary repeated interior groups and arbitrary zero gaps).
3. The two endpoint weights are equal and that weight occurs exactly twice, at the endpoints (arbitrary repeated interior groups and arbitrary zero gaps).

With a unique weight at just one endpoint, the proof always reconstructs the large-weight positions and multiplicities; if the opposite endpoint has a repeated interior weight and there are gaps, the last bounded-perturbation elimination is not asserted here. No claim for unrestricted unseparated scales.

## 1. S-unit grouping with repetitions

Use the preceding theorem that equality of ordinary P4 gives the same order and the same nonleaf spine length m (the 3-adic content theorem). Put rho=-1/3 and A_i(q)=sum_{0<=c<=3,c!=i}q^c. Each ordinary P4 summand for a proper spine coloring c is q^(sum_j c_j) prod_j A_{c_j}(q)^{ell_j}. Its exponent vector over q and the three non-q irreducible factors has color-1 and color-2 leaf-sums as the exponents of the two cubics. The q exponent is the color-0 leaf sum plus the spine-color sum (range 0..3m), and color 3 follows from the total leaf sum. The exact S-unit circuit lemma from the preceding manuscript splits the equality of P4 into signed components, each with both signs, such that exponent vectors within each component differ coordinatewise by <=B. Thus leaf color sums for colors 0,1,2 differ by <=C.

For each competitor site j choose a proper coloring with color 1 at that site only (alternate two other colors on the two remaining subpaths). Match it with a target summand in its component. We obtain
    ell'_j = sum_g k_{jg} W_g + delta_j,
where k_{jg} counts a subset of target group g, so 0<=k_{jg}<=h_g (#target sites of g), and |delta_j|<=C. Summing over j and using equal total leaves gives
    sum_j k_{jg}=h_g for every g, and sum_j delta_j=0:
the coefficient differences have absolute value <=m^2, and the error has absolute value <=mC<K, so separation forces every coefficient difference zero.

For every pair of target/competitor terms in a component, and every color i, the group-count array is identical: target counts of group g in color i equal sum_{j:c'_j=i} k_{jg}. Indeed the discrepancy in the weighted group sums is at most (m+1)C after residual deltas, and each coefficient difference is <=m; use separation. Color 3 follows by complement. For two target terms in a component the same reasoning applies without deltas. Consequently grouping all component identities with the same array alpha and factoring prod_{g,i} A_i(q)^{alpha_{gi}W_g} yields exact identities
    sum_{target colorings with array alpha} q^X
       = sum_{competitor colorings with array alpha} q^{X'} prod_j A_{c'_j}(q)^{delta_j},       (1)
where X=sum c_j and X'=sum c'_j. At q=1, A_i(1)=3, sum delta=0, so the two distributions of group-color count arrays under uniform proper four-colorings are exactly equal. All subsequent moment uses derive from these identities, not from heuristic dominant-term matching.

The path-color chain has transition (J-I)/3. For the centered numeric color h(c)=c-3/2 its covariance is (5/4)rho^{|i-j|}; given color c at site a, E[h(C_j)|C_a=c]=rho^{|j-a|}h(c). Write M_{ij}=rho^{|i-j|} and v_g the indicator vector of target group g. The equal array distributions give
    v_g^T M v_h = k_g^T M k_h                                            (2)
for all g,h, where k_g=(k_{jg})_j. This is obtained by taking the covariance of the centered numeric-color sums within groups, dividing by 5/4. The conditional equality of same-color probabilities uses P(C_j=c|C_a=c)=1/4+(3/4)rho^{|j-a|}.

## 2. Two exact negabase digit lemmas

For a finite nonnegative integer digit vector a=(a_i) in increasing powers of -3, normalize by carrying from low to high. Whenever a_i>=3, subtract 3 at i. If the next digit is positive, subtract 1 at i+1, preserving the represented integer since 3*(-3)^i+(-3)^{i+1}=0, and decreasing digit sum by 4. If the next digit is zero, put 2 at i+1 and add 1 at i+2, preserving the value since 3=2*(-3)+(-3)^2 and preserving digit sum. Extend with zeros as needed. This ends with canonical digits in {0,1,2}: there are finitely many decreasing carries, and between decreases a neutral carry leaves a permanent digit 2 at its successor unless another carry at the same position decreases the sum. Hence only finitely many neutral carries are possible between decreases. Canonical finite representations are unique by reducing modulo 3 at the lowest position, stripping that digit and dividing by -3.

If a nonnegative vector and a canonical vector have the same value and the same digit sum, no decreasing carry occurs. Thus:

* **Binary target lemma.** If the target digits are all 0 or 1, there cannot be even one neutral carry (it leaves a permanent 2 at its successor). The vectors are identical.
* **Palindromic target lemma.** If both input and canonical target are palindromic vectors of the same fixed length, no neutral carry occurs. Otherwise the first changed digit is decreased by 3 (first carry). The last changed digit is increased by 1 (two positions above the last carry, and no earlier carry reaches that position). The two extreme changed digits of a palindrome difference must be equal, contradiction. If the last changed digit is beyond the fixed length this is already impossible.

The same assertions hold for representations in powers rho=-1/3 of fixed length, by multiplying by (-3)^{m-1} and reversing digits.

## 3. An anchored position lemma

Suppose some group g0 occurs once, at target endpoint 0. Its competitor vector k_{g0} has sum 1, so it is 1 at a unique site a. Equality of group-count distributions and the same-color conditional marginal gives, for every g,
    sum_j k_{jg} rho^{|j-a|} = sum_{j in g} rho^j.
At each distance d from a aggregate the competitor nonnegative multiplicities. Their total is h_g, and the target digits are binary, so the binary target lemma makes the two digit vectors identical. The target has a marked site at distance m-1; hence the competitor a must itself be an endpoint. Reflect if needed. All distances now identify the actual sites, so k_g=v_g for every group, including gaps and repeated groups.

## 4. Mirrored-shell reconstruction from covariance

The following stronger lemma will be used twice. Let v_g be disjoint binary vectors on a path of length m (zero gaps permitted). Let k_g be nonnegative integer vectors. Suppose they have the same covariance Gram matrix (2) and the same symmetric shell multiplicities
    k_{ig}+k_{m-1-i,g}=v_{ig}+v_{m-1-i,g}                       (3)
at every site and group. Then all k_g equal v_g simultaneously up to reversal.

Let R be reversal, and decompose vectors into symmetric and antisymmetric parts (v+Rv)/2 and (v-Rv)/2. Since M commutes with R, mixed Gram terms vanish. The symmetric parts agree by (3). For i=0,...,floor(m/2)-1 write d_i=(v_{ig}-v_{m-1-i,g})_g and d'_i for k. Twice the antisymmetric Gram matrix is
    sum_{i,j} d_i d_j^T [rho^{|i-j|}-rho^{m-1-i-j}].             (4)
The middle site, if any, is determined by (3). Each shell has total multiplicity <=2. Given its known group totals, the allowable d_i values are determined uniquely by their reduction mod 3: for a single group with total 2 the options are -2,0,2, distinct mod 3; for total 1 they are -1,1; with two distinct groups of total 1 the entries are independently -1 or 1. In particular zero is detected modulo 3.

If all d_i and d'_i are zero we are done. Otherwise let i0 be the first shell with a nonzero vector in either sequence. In the difference of (4), its diagonal mirror term is the unique term at exponent m-1-2i0. All direct exponents |i-j| are <=floor(m/2)-1-i0, strictly smaller, and all other mirror exponents are smaller. Multiply the exact zero difference at rho by (-3)^{m-1-2i0} and reduce modulo 3. It follows that d_i0 d_i0^T=d'_i0 d'_i0^T over F3. Neither can be zero, and this rank-one equality gives d'_i0=+/-d_i0 over F3 (choose a nonzero coordinate and compare its row). Because the shell totals are fixed, this equality up to sign is literal as well. Reflect all competitor shells if necessary to align i0.

If a later shell differs, let j0 be the first such index. The unique changed unordered mirror pair of minimum index sum is (i0,j0); all earlier vectors agree. Its exponent m-1-i0-j0 is strictly larger than all direct exponents, because j0<=floor(m/2)-1. Reduction after multiplying by the corresponding power of -3 gives
    u w^T+w u^T=0 over F3,
where u=d_i0 is nonzero and w=d_j0-d'_j0 is nonzero by the fixed-shell injectivity. This is impossible: choose a coordinate u_l!=0; the diagonal entry implies w_l=0 because 2!=0 in F3, then row l gives w=0. Thus there is no later differing shell. This proves the lemma, also excluding hidden multiple weights at one site and multiple group labels on one site whenever (3) is available.

## 5. All-positive spines: no splitting or merging, then covariance reconstruction

Here the sum of all target group vectors is the all-one vector 1. Put k=sum_g k_g, nonnegative integral, sum k=m. Summing (2) over groups gives k^T M k=1^T M 1. We show this forces k=1.

The exact inverse of M is tridiagonal: 8 M^{-1} has diagonal 9 at endpoints, 10 at internal sites, and both adjacent diagonals 3. Multiplication verifies the inverse; this symmetric tridiagonal matrix is strictly diagonally dominant with positive diagonal, hence positive definite, and its maximum absolute row sum is 16. Thus all eigenvalues of M are >=1/2. For d=k-1 with sum d=0, the row sum formula
    (M1)_j=1/2 + (rho^j+rho^{m-1-j})/4
gives
    k^T M k-1^T M 1 = d^T M d + (1/2)sum_j d_j a_j,
    a_j=rho^j+rho^{m-1-j}.
For m>=2, -2/3<=a_j<=10/9: interior exponents both >=1, and endpoints give 2/3 for m=2 and lie between 8/9 and 10/9 for m>=3. Hence |a_j-2/9|<=8/9. As d_j is integral, sum |d_j|<=sum d_j^2. The difference is >=(1/2-4/9)sum d_j^2=(1/18)sum d_j^2. Equality forces d=0. Each competitor site therefore belongs to exactly one large-weight group.

Sum (2) over h to recover v_g^T M 1=k_g^T M 1. The row sum formula recovers the exact rational value at rho of the symmetric digit vector (v_{ig}+v_{m-1-i,g})_i, with digits 0,1,2. The competitor digits are also canonical, so negabase uniqueness gives (3). Section 4 determines the complete group word, no singleton required.

## 6. Sparse spines with a two-site equal endpoint group

Suppose group e consists precisely of the two target endpoints. The competitor k_e has sum 2. It cannot be 2 at one site: some proper target colorings give its two marks distinct colors (also when adjacent), whereas the merged competitor site always gives one color count 2. The equal group-array distributions forbid this. Thus k_e is 1 at two distinct sites. Their distance is recovered from the probability their colors are equal, 1/4+(3/4)rho^d, injective in d>=1. Since target distance is m-1, competitor sites must be the two endpoints.

Equation (2) with h=e gives
    sum_i k_{ig}(rho^i+rho^{m-1-i})=sum_i v_{ig}(rho^i+rho^{m-1-i}).
The associated symmetric digit arrays are palindromic nonnegative integer arrays, both with digit sum 2h_g. Target digits are canonical (0,1,2). The palindromic target lemma gives (3), and section 4 aligns every large group, including gaps and multiplicities.

For distinct singleton endpoints, section 3 already establishes the alignment. Thus in all claimed cases k_g=v_g after possible reversal.

## 7. Eliminate the residual deltas

At this point both sides of (1) use the same group-array classes of proper spine colorings, with identical positions. Differentiate at q=exp(s), s=0. For a coloring put D=sum_j delta_j C_j, X=sum_j C_j. Since sum delta=0 and the logarithmic derivative of A_c(exp s) at 0 is (6-c)/3, the perturbed exponent first derivative is X-D/3. Equality (1) gives E[D|alpha]=0 for every array class. We need E[XD]=0.

* All-positive: X itself is determined by the group-array counts, so the conditional first moment gives E[XD]=0 immediately.
* Distinct singleton endpoints: each endpoint color is determined by the array; the conditional first moment and the Markov mean give sum_j delta_j rho^j=sum_j delta_j rho^{m-1-j}=0.
* Equal two-site endpoint group: for m=2 we are in the all-positive case. If m>=3, the array specifies the positive-probability event C_0=C_{m-1}=c (both endpoint marks assigned c). For any centered color h, the exact bridge formula is
      E[h(C_j)|C_0=C_{m-1}=c]
       = h(c) (rho^j+rho^{m-1-j}+2rho^{m-1})/(1+3rho^{m-1}).
  It follows by multiplying the two transition probabilities through j and summing h against them. As sum delta=0 and h(c)=c-3/2 never vanishes, the conditional first moment gives sum_j delta_j(rho^j+rho^{m-1-j})=0.

In the last two cases the row-sum formula for M and sum delta=0 give E[XD]=(5/4)1^T M delta=0. Summing second derivatives of (1) over all arrays, the extra logarithmic second derivative of the leaf factors has expectation zero by identical uniform single-site marginals and sum delta=0. We obtain
    0= -(2/3)E[XD]+(1/9)E[D^2].
Thus D=0 on every proper coloring. Flip any chosen spine site between colors 2 and 3 while all other sites alternate 0 and 1; subtracting the two zero D values gives delta_j=0. The competitor leaf vector is exactly the target up to reversal.

This completes the proof.

## Diagnostics and limits

The independent exact Python diagnostic [check_ps4_repeated_weights139.py](../sims/check_ps4_repeated_weights139.py), blob 2d21fb544d55ab2b66caeacf3fb1e3283ee4b37e, passed locally: 66,196 digit arrays (49,004 nontrivial normalizations, 26,466 neutral-only); 8,787 uniform-variance integer compositions, 203 inverse matrix entries; 2,184 repeated-group anchor correlations; 7,810 palindromic digit arrays; 29,520 sparse group-word covariance signatures and 7,471 competing shell allocations (including merged/doubled sites); 33 equal-endpoint bridge expectations. These finite checks illustrate the analytic all-m proofs and are not their substitute. New theorem awaits independent review and external-priority assessment. No original verified-problem count change.