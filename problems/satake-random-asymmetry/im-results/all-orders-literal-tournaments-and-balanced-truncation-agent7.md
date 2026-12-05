# All-order tournaments for the literal ordered-pair metric, and balanced conference truncation

Agent 7, 2026-12-05. Partial progress on Satake 2025, session 13B-4, Problem 2, not a new verified original count. The literal tournament normalization is solved here for every sufficiently large integer n; the intended reversal-count normalization and the graph bounded-deficit all-orders assertion remain open. This extends [conference switching](../../erdos-renyi-maximal-edit-asymmetry/im-results/conference-switching-agent7.md).

## 1. Statement

Let R(T) denote minimum unordered arc reversals creating a nonidentity tournament automorphism. The 2025 problem sheet defines B(T) as the cardinality of an inverse-closed set of ordered pairs, literally B=2R. It displays the target B(T)=3n/4-O(1), suggestive instead of B=R.

**Theorem A.** For every sufficiently large integer n, one can deterministically construct in n^{O(log n)} time a tournament T on n vertices with

    R(T)=floor(3n/8).

Thus B=2R=3n/4-O(1) under the literal ordered-pair definition, in all orders. This is not a solution of the intended R=3n/4-O(1) assertion.

**Theorem B.** Let N>=n admit a symmetric or skew conference matrix and h=N-n=o(n). Put

    tau=min(h, ceil(4 sqrt(h ceil(log_2 N)))).

For every sufficiently large n in such a sequence, there is a deterministic n^{O(log n)} construction, using a matrix of order N, with the following guarantees:
* Symmetric case: A=A-minus=A-plus=min pair distinguishing distance, at least (n-2-tau)/2. Every optimal symmetrizing permutation is a transposition.
* Skew case: R is the minimum exact 3-cycle reversal cost and at least 3n/4-3-3tau/4. Every optimal symmetrizing permutation is a 3-cycle.

By Paley matrices and the prime number theorem in the fixed progressions 1 and 3 mod 4, N=n+o(n) can be found for all n, separately for both matrix types. In particular these deterministic all-orders constructions have deficits o(sqrt(n log n)) from n/2 and 3n/4 respectively. No constant deficit is asserted. The results are conditional only on the classical prime-number theorem in fixed progressions for that all-orders consequence. The quantitative bound with supplied conference input is elementary.

## 2. Recall: near-signed permutation counting

For a symmetric or skew sign matrix S, diagonal zero, define Q(pi,z) as the number of unordered pairs with S_ij != z_i z_j S_{pi(i),pi(j)}. Suppose every pair of distinct rows agrees on at least epsilon*n and disagrees on at least epsilon*n coordinates outside their own two columns, for fixed epsilon>0. The anchor-description lemma in the conference switching proof applies: there are at most exp(O_epsilon,C(log^2 n)) signed permutations (pi,z) with Q<=Cn and they can be enumerated deterministically in n^{O_epsilon,C(log n)} time.

For clarity, choose k=ceil(K log n) for K sufficiently large. A uniform k-column set separates all rows even up to sign with probability 1-o(1), by union bound on the chance of avoiding all agreement or all disagreement coordinates for some pair. For any near-signed permutation, choose k domain anchors A with pi(A) separating rows and <=O(Ck) outside vertices having any discrepancy into A (Markov from expected <=2Ck). Specify A, their images and signs, the exceptional outside vertices and their images/signs. All remaining image/sign pairs are uniquely determined by the signed anchor rows. Count descriptions and enumerate, discarding inconsistent or non-bijective maps. This works for skew signs too: swapping the order of an unordered pair negates both sides of the comparison.

Switching by a vector x of vertex signs yields discrepancy Q_x(pi)=Q(pi,z) with z_i=x_i x_{pi(i)}. For a fixed signed permutation with m moved vertices, uniform independent x realizes z with probability at most 2^{-m/2}, since each permutation cycle contributes at most one freely chosen sign. If a fixed set of three vertex signs is prescribed, the probability is at most 2^{3-m/2} by conditioning on the event of those three signs.

Consequently, for any fixed beta>0, the expected number of enumerated near-signed permutation records with m>=beta*n, Q<=2n and z realized by x is o(1), even counting duplicated descriptions. The same holds with three signs fixed. Derandomize by assigning the remaining signs one at a time, keeping the conditional expected number of realized records nonincreasing. The conditional probability for a record is calculated exactly by sign propagation around the cycles of pi. Once all signs have been set, the integer number of realized records is <1 and therefore zero. The resulting sign matrix excludes every permutation moving >=beta*n vertices at discrepancy <=2n. If c unordered edits or reversals make pi an automorphism, necessarily Q_x(pi)<=2c.

## 3. Proof of Theorem A

Take a skew Paley conference matrix of order N>=n-3 with N=n+o(n); obtain such N from the least prime q>=n-4 with q=3 mod 4, using N=q+1. Retain any n-3 rows and corresponding columns. Call these the ordinary vertices O, and let S^0 denote their sign matrix. Distinct ordinary rows have correlation (sum of products over ordinary coordinates outside their own indices) of absolute value <=N-(n-3)=o(n), since the complete conference rows are orthogonal.

Add three special vertices a,b,c with the cyclic orientations a->b->c->a. Write r=floor(3n/8). Select exactly r ordinary columns and split them into three groups of sizes differing by at most one. For each ordinary vertex w assign a pattern (t_a(w),t_b(w),t_c(w)) in {+1,-1}^3. If w is in group j, let its j-coordinate be -1 and its other coordinates +1. If w is not selected, all three are +1. Thus exactly r columns are mixed; the remaining columns are homogeneous. Define the special-to-ordinary signs by

    S_{j,w}=t_j(w) y_w,

where y_w are signs to be chosen. Complete the matrix skew-symmetrically, retaining S^0 on O.

We choose y_w so that each special row and each ordinary row have correlation of absolute value <=n/16+O(1). For fixed special j and ordinary i, the contribution on ordinary coordinates w!=i is a sum of independent fair signs under uniform independent y_w, because all t_j(w) S^0_{i,w} are fixed signs. A union bound with Hoeffding gives the desired bound simultaneously for the 3(n-3) pairs. Here is a polynomial deterministic implementation: set b0=33/32 and L=floor(n/16). For each pair let U be its sum on ordinary coordinates. Take potential sum over pairs of b0^{U-L}+b0^{-U-L}. Its initial expectation is at most

    6(n-3) b0^{-L} ((b0+b0^{-1})/2)^{n-4},

which is <1 for all sufficiently large n (log((b0+b0^{-1})/2)<(log b0)/16). Fix y_w sequentially by conditional expectations, using the exact rational factors for unassigned signs. At the end |U|<L for all pairs. The two other special columns contribute at most 2. This proves the claimed correlation bound.

For each pair of special rows, the number of distinguishing ordinary coordinates is exactly the total size of their two exceptional groups, namely 2r/3+O(1). Thus all pairs of distinct rows (ordinary-ordinary, special-ordinary, special-special) have at least n/6 agreements and n/6 disagreements outside their own columns for all sufficiently large n. The row-separation hypothesis of Section 2 holds.

Now switch the ordinary vertices by independent signs x_w while keeping the three special signs +1. Use Section 2 with beta=1/32 to find a deterministic switch that excludes all permutations with >=n/32 moved vertices and discrepancy <=2n. Switching preserves the special cycle and preserves the mixed/homogeneous status of every ordinary column relative to the special triple, since the same x_w multiplies its three signs. Thus making the special 3-cycle an automorphism costs exactly r reversals: each mixed column needs one reversal, homogeneous columns need none, and the internal triangle is cyclic.

Every tournament automorphism is a permutation with only odd cycles (otherwise a suitable power swaps two vertices in an even cycle, reversing their common arc). Consider any eligible nonidentity permutation moving m<n/32 vertices other than the two directions of the special 3-cycle. It must move some ordinary vertex i. Distinct row i and row pi(i) have correlation of absolute value <=n/16+O(1), regardless of whether pi(i) is special or ordinary. This follows from the construction and N-(n-3)=o(n); switching multiplies a row-pair correlation by x_i x_{pi(i)}. Therefore their distinguishing distance outside i,pi(i) is at least (n-2-n/16-O(1))/2. Removing the other moved vertices leaves at least

    (n-2-n/16-O(1))/2 - (m-2) > 3n/8

fixed vertices w on which the orientations from i and pi(i) disagree. For each such w a reversal of at least one of the two arcs is required by invariance; the pairs of arcs for distinct w are disjoint. Thus this permutation needs >r reversals. Large-support permutations also need >r, since their discrepancy is >2n. The only possible optimal permutations are the special 3-cycles, of exact cost r. This proves Theorem A, including deterministic quasipolynomial complexity.

## 4. Balanced principal truncation

Let C be either an N-by-N symmetric or skew conference matrix, so distinct rows are orthogonal. For fixed i!=j let a_w=C_{iw}C_{jw}, with values in {-1,0,1} and sum zero over all N indices. Choose uniformly a set D of h indices to delete. Sampling without replacement from a bounded population of mean zero gives

    P(|sum_{w in D} a_w| >= u) <= 2 exp(-u^2/(2h)).

This is the standard Hoeffding bound for sampling without replacement; it also follows from the elementary symmetric mean inequality, since for t real
E exp(t sum_D a) <= ((sum_w exp(t a_w))/N)^h <= exp(h t^2/2).
The latter bound is Hoeffding's lemma for mean-zero variables in [-1,1].

Take u=ceil(4 sqrt(h ceil(log_2 N))). If u>=h, any deletion set gives absolute sums <=h=tau. Otherwise u<h. Put b=1+u/(2h), a positive rational. For t=log b one has u/(3h)<=t<=u/(2h). Use the nonnegative potential

    sum_{i<j} [b^{sum_D a_w-u}+b^{-sum_D a_w-u}].

Its expected value is at most N^2 exp(h t^2/2-tu) <= N^2 exp(-u^2/(4h)) <1 for sufficiently large N. To choose D deterministically, draw indices one at a time without replacement, each time selecting an index with conditional expectation no larger than before. Such a choice exists by averaging. Compute conditional expectation exactly: for a partial deletion set D0, the conditional mean of b^{sum_D a_w} is b^{sum_D0 a_w} times the degree-(h-|D0|) elementary symmetric polynomial in the remaining b^{a_w}, divided by the binomial count of remaining subsets. Compute that polynomial by the standard elementary symmetric recurrence, with rational arithmetic and polynomial bit complexity. Handle negative exponents similarly. At completion every |sum_D a_w|<u. Hence the retained principal n-by-n matrix S has all off-diagonal row correlations of magnitude <=tau.

The bound is invariant under diagonal switching. In either matrix type, all pair distinguishing distances are in [(n-2-tau)/2,(n-2+tau)/2]. For h=o(n), tau=o(n), so Section 2 applies uniformly with (say) epsilon=1/4. Switch deterministically to exclude support >=n/4 at discrepancy <=2n.

## 5. Proof of Theorem B

Let t0=(n-2-tau)/2. For any permutation pi moving m vertices, the discrepancy count on pairs from moved to fixed vertices satisfies

    Q_x(pi) >= m(t0-m+2).

Each moved vertex differs from its image on at least t0 coordinates outside those two vertices, of which at most m-2 are moved. These moved-to-fixed pairs are counted once. Since tau=o(n), for 3<=m<n/4 the lower bound is >n+tau for all sufficiently large n (concavity in m; check the endpoints). A transposition in a graph can be created with exactly its distinguishing distance in toggles, deletions alone or additions alone. Every other permutation needs strictly more than (n-2+tau)/2 edits, using Q<=2c and the large-support exclusion. The symmetric assertion follows.

In a tournament only odd cycles are possible. For an eligible permutation other than a 3-cycle, m>=5. In 5<=m<n/4 the same discrepancy lower bound is >3n/2+2tau for sufficiently large n, again by endpoint concavity. Every 3-cycle costs at most 3n/4+3tau/4+1, as follows directly from the triple formula below. Thus all optimizers are 3-cycles (large supports excluded as well).

For a triple I={i,j,k}, write C_ij for the pair-row correlation of the switched skew matrix. The number of outside columns homogeneous on I is

    Y_I = (n-3 + C_ij+C_ik+C_jk - H_I)/4,

where H_I is the sum of the three internal row-products (each pair compared at the third vertex). For a cyclic triple H_I=-3; for a transitive triple H_I=+1. Let eta_I=0 for cyclic and 1 for transitive. Its exact reversal cost is n-3-Y_I+eta_I, hence

    cyclic: 3n/4-3-(C_ij+C_ik+C_jk)/4;
    transitive: 3n/4-1-(C_ij+C_ik+C_jk)/4.

The identity follows by summing the homogeneous indicator (1+ab+ac+bc)/4 over outside vertices. Consequently every 3-cycle costs at least 3n/4-3-3tau/4 and at most 3n/4-1+3tau/4. This proves the skew assertion. A cyclic triple exists in a skew sign matrix with all distinguishing distances positive: a transitive tournament would have two consecutive vertices in its transitive order whose orientations to all other vertices agree.

For all-order existence, choose q a prime in the desired fixed progression mod 4 just above n-1 (or n-4 in Theorem A), then N=q+1. The prime number theorem in arithmetic progressions implies q/n->1: each fixed interval [x,(1+epsilon)x] contains such a prime eventually. A simple trial-division search is polynomial in n when q=O(n), so it is dominated by the near-permutation enumeration. The elementary Paley formula and character-sum proof are in the conference-switching note. For h=o(n) we have tau=O(sqrt(h log N)+1)=o(sqrt(n log n)), including h=0. This is the asserted all-order deficit bound.

## 6. Status and source boundary

Source: Shohei Satake, Communications in Combinatorics, Shanghai Dec 2025, 13B-4, Problem 2, https://www.ibs.re.kr/ecopro/wp-content/uploads/2025/12/Communications-in-Combinatorics-pamphlet-20251212-15.pdf. The literal inverse-closed ordered-pair metric is distinct from the single-reversal metric suggested by the numerical target. Do not silently normalize it. Theorem A is an all-orders solution of only that literal tournament clause. For the intended tournament and graph clauses, conference switching supplies exact constant deficits on infinite Paley subsequences; balanced truncation supplies quantitative sub-random-scale deficits for every order. The all-orders constant-deficit construction remains unresolved under the intended interpretation.

Theorems use the anchor counting method of the preceding candidate and standard finite-field conference matrices and concentration. The novelty of balanced truncation and the literal-normalization construction has not received independent review or exhaustive priority check. No count increment.
