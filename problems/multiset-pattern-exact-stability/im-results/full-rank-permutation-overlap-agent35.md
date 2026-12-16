# Full-rank permutation blocks: marked-overlap kernel and all-count instability

Agent 35, 2026-12-10. Exact author-level theorem extending the rank-spanning mixed-pattern branch beyond the literal original scope of Chen--Fang--Kitaev Problem 6.3. Independent review and external priority pending; no additional original-solution count.

## Statement

Let P=B_1-...-B_d, where d>=2, each B_j is a permutation of the same m>=2 ranks, each block is fully bonded, and the displayed boundaries are unbonded. Thus every rank has multiplicity d. Define s as the least positive shift <m for which the suffix of one block of length m-s has the same relative order as the prefix of some block of that length (ordered pairs of block positions, including equal positions, are allowed). Such a shift exists, since overlap length one is always compatible. Put h=m-s.

For compatible ordered pairs (j,l) at shift s, let a=(a_0,...,a_h) be the numbers of nonshared ranks of B_j in the gaps of its shared suffix-rank subset, and b the analogous gap counts for the shared prefix-rank subset of B_l. Each sums to s. Define the finite nonnegative integer kernel on compositions q of 2s into h+1 parts by

    K(q) = sum_{j,l compatible at s, a+b=q}
             W_{jl} product_g binom(q_g,a_g),
    W_{jl}=binom(j+l-2,j-1) binom(2d-j-l,d-j).

If K is nonconstant, P is i-unstable for every fixed i>=0. A witness has length at most

    (m+1)(d max(2,i)-1)+s <= (m+1)d max(2,i)-2.

In particular the kernel is nonconstant for (1) every sequence of identical permutation blocks, (2) every binary sequence of blocks 12 and 21 in any order, and (3) every m>=3 sequence whose minimum shift is m-1. Thus all these rank-spanning families are classified at every count. The explicit kernel criterion also handles any larger family on which its finite calculation is nonconstant.

## 1. Marked windows and inert separators

On a fixed finite ordered alphabet, let A range over m-element label sets. In a word w let V_A be the set of length-m consecutive windows whose label set is A and whose standardized permutation is among the B_j. A P occurrence with rank labels A is precisely a sequence of d disjoint windows, in increasing order, whose standardized types are B_1,...,B_d. For S subset V_A, let o(S) count these sequences contained in S. Set

    a(S;t)=sum_{T subset S} (-1)^(|S|-|T|) t^o(T).

Subset inversion gives t^o(V_A)=sum_{S subset V_A} a(S;t): interchange the sums and use (1-1)^n for each proper T. The full word weight t^(number of P occurrences) is therefore the sum over all selected windows of the product of a(S_A;t) over label sets. Important facts: a(empty;t)=1; a(S;t)=0 for 1<=|S|<d; for |S|=d, a(S;t)=t-1 if S is one valid P occurrence, zero otherwise.

Add distinct singleton labels to the alphabet, none of which can appear in any P occurrence because every rank requires d>=2 copies. If a selected label set contains such a singleton, no d disjoint windows with that set exist, so o(T)=0 for every T and every nonempty selected S has a(S;t)=0. Thus the entire selected-window expansion can use only core labels x_1,...,x_L. Singleton labels appear only in unmarked gaps.

Group selected length-m windows into maximal overlap-connected clusters, ordered by position. Consecutive starts within a cluster differ by at least s and less than m. If there are r clusters, let Q_r(t;x) be the polynomial/series enumerating ordered sequences of their labelled union words with selected marks, weighted by the product of the a(S_A;t). The weights depend only on the cluster sequence, selected types and overlap relations, not on the lengths or labels of the unmarked intervening gaps. Each selected word uniquely decomposes into the r clusters and r+1 unmarked gap words (including leading/trailing and empty gaps). Hence, treating Z as the sum of inert singleton variables, the marked word GF is

    F(t;x,Z) = sum_{r>=0} Q_r(t;x)/(1-Z-sum_j x_j)^(r+1).      (1)

This is valid coefficientwise when singleton variables are squarefree; it detects multiplicity witnesses because [z_1...z_a] Z^a=a!. In particular Z may be treated as an independent variable, then each Z^a realized by a distinct singleton labels appended to the core alphabet. A cluster has length m plus the sum of consecutive start shifts, so all Q_r terms have core degree at least mr. The decomposition and formula apply even if base block types on one label set can overlap; such overlaps are handled by a(S), not falsely counted as disjoint selections.

## 2. A top-cluster-degree rigidity lemma

Choose any M>=0 and put

    r=d(M+2)-1, n=mr+s=md(M+2)-h, L=m(M+2)-h.

Choose a subset H of h core labels. Examine the coefficient in Q_r of the monomial with exponent 2d-1 at every label in H and exponent d at every other label (total degree n). Since n-mr=s, every selected configuration contributing at this degree has exactly one two-window cluster at shift s, all other clusters single windows. Thus there are r+1=d(M+2) selected windows in total. For each label, its exponent is the sum of the selected-window counts of active label sets containing it, minus 1 if it occupies one of the h physically overlapped positions; subtract 0 otherwise. Every active label set has at least d selected windows.

**The two overlapping windows must have distinct label sets.** Suppose instead their common set is A. Its selected-window count is at least d+1, because at count d the overlapping pair is not a valid disjoint P occurrence and its weight is zero. Since |H|<m, some label of A has exponent d. It must be overlapped, forcing the count of A to be d+1 with no other selected set containing that label (d+1<2d). Every nonoverlapped label of A has exponent >=d+1, hence exponent 2d-1; no further active set can contain it since the increment would be at least d. Consequently d+1=2d-1, i.e. d=2. Then overlapped labels of A all have exponent 2 and its nonoverlapped labels exponent 3, with no additional set containing any of these labels. A high-exponent label outside A would need an active set of count 3, containing exclusively high-exponent labels (it cannot contain a low nonoverlapped label, or any of A's overlapped labels). This is impossible because there are only h<m high labels. So all remaining active sets have count 2. The total selected count would be 3 plus an even number, contrary to r+1=2(M+2). This proves the assertion for every d>=2.

With distinct overlapping sets A,B, every overlapped label belongs to two active sets and therefore has exponent >=2d-1: it must lie in H. Since exactly h distinct labels overlap, these labels are exactly H. Each low-exponent label belongs to exactly one set of count d; each high-exponent label belongs to exactly two sets of count d. Thus all active sets have count d. A and B intersect exactly in H, and every other active set is disjoint from them and each other. There are M+2 active sets. Their weight is nonzero only if the d selected windows in each set form one P occurrence, in which case every contribution has exactly the factor (t-1)^(M+2). This removes all potential cancellations inside the top cluster-count coefficient.

## 3. Computing the coefficient and preserving asymmetry

First let M=0, so L=m+s. The ordered high labels have a gap-count vector q, counting low labels before, between and after them, with sum 2s. The overlapping windows have type B_j in A and type B_l in B. Compatibility requires the suffix and prefix to have the same relative order. Their shared label set H has the gap vectors a,b above. When q=a+b, there are product_g binom(q_g,a_g) choices of the other labels of A and B in their respective gaps; each determines a unique overlapped word. Before the two-window cluster, there must be j-1 windows of A and l-1 windows of B, in their prescribed internal orders; after it there are d-j of A and d-l of B. Their two interleaving counts multiply to W_{jl}. Thus the exact coefficient is (t-1)^2 K(q).

For M extra disjoint active sets, the full gap-count vector v has total N=2s+mM. Choose the 2s low labels used by A,B in the gaps. The remaining mM labels partition into M unordered m-sets in (mM)!/(m!^M M!) ways. Interleaving their d ordered singleton clusters per set with the fixed ordered sequence of 2d-1 pair clusters multiplies by r!/((2d-1)!(d!)^M). These constants do not depend on v or j,l. Hence the coefficient in Q_r equals

    c_M (t-1)^(M+2) K_M(v),
    K_M(v)=sum_{|q|=2s} K(q) product_g binom(v_g,q_g),          (2)

where c_M is the positive product of the two constants (c_0=1).

Nonconstancy survives for every M. Define the homogeneous polynomial

    P(z)=sum_{|q|=2s} K(q) multinomial(2s;q) z^q.

The coefficient of z^v in (sum z)^(N-2s) P(z), divided by multinomial(N;v), equals K_M(v)/binom(N,2s), by direct cancellation of factorials. If K_M were constant, the product would be a scalar multiple of (sum z)^N. Cancel (sum z)^(N-2s) in the ordinary polynomial integral domain: P(z) would be a scalar multiple of (sum z)^(2s), making K constant. Thus a nonconstant K implies nonconstant K_M on every larger grid.

## 4. Extracting every exact count and the length bound

For fixed i>=0 choose M=max(0,i-2), so [t^i](t-1)^(M+2) is nonzero. By (2), there are two permutations of the same exponent multiset (h exponents 2d-1 and L-h exponents d) giving different top coefficients. Let sigma permute the core variables accordingly. Make the invertible homogeneous linear change X=Z+sum x in (1). In the difference between F and its sigma-permuted version, take core degree n and the indicated monomial. No Q_a with a>r can contribute since m(r+1)>n. After extraction of t^i the term with a=r has nonzero coefficient at pole order r+1 in 1-X; the lower cluster counts have smaller pole order. Hence this is a nonzero rational function of X, and the exact-i series cannot be symmetric.

For an explicit length bound, clear the denominator (1-X)^(r+1). The resulting nonzero numerator has degree at most r, so the rational function has a nonzero Taylor coefficient at exponent <=r. Undo the invertible homogeneous linear substitution; some asymmetric coefficient exists at total degree <=n+r. Realize any singleton-degree a by a distinct inert labels, multiplying both compared coefficients by a!, which preserves inequality. Core labels with zero population can be deleted without changing standardized occurrences. This produces genuine finite multiset witnesses of length <=(m+1)(d max(2,i)-1)+s, as stated. The method is analytic and uses no finite cutoff.

## 5. All-order nonconstant families

### Identical blocks

If every B_j equals B, choose H to be the smallest h labels. Both the shared suffix and prefix rank subsets would need to be {1,...,h}, impossible because B has distinct ranks and its proper prefix and suffix have different position sets. Thus K at this extreme is zero. At least one K(q)>0: a compatible suffix/prefix pair of chains admits a distinct labeling of all union positions (merge the two ordered lists within each gap of the common ordered shared labels). Hence K is nonconstant.

### Arbitrary binary blocks

For m=2, s=h=1. Write epsilon_j=+1 for B_j=12 and -1 for B_j=21. The middle shared label (one low label on each side) has coefficient sum W_{jl} over same-type pairs. Each extreme has coefficient twice the sum over pairs of one type followed by the other; the two extremes agree by symmetry of W. Thus middle minus either extreme is epsilon^T W epsilon.

For 1<=j<=d put b_j(u)=binom(d-1,j-1)u^(j-1)(1-u)^(d-j). By the elementary beta integral (integration by parts),

    W_{jl} = (2d-1)!/((d-1)!)^2 * integral_0^1 b_j(u)b_l(u) du.

The b_j are linearly independent: the lowest nonzero power of u in a nonzero combination identifies its smallest j with nonzero coefficient. Therefore W is positive definite, and the nonzero sign vector gives strictly positive difference. This proves all-i instability for every binary pattern made of any number >=2 of oriented length-two heterogeneous bonded blocks, including 12-21 (even though reversing and complementing the minimal binary alphabet alone cannot witness it).

### No overlap of length two

Suppose m>=3 and s=m-1. No prefix of length two is compatible with any suffix of length two. Hence all first pairs ascend and all last pairs descend, or all first pairs descend and all last pairs ascend. In the first case no first or last rank is maximal; in the second none is minimal. The highest (respectively lowest) possible shared label therefore has zero coefficient, whereas some overlap of length one always exists. K is nonconstant.

## 6. Exact diagnostic and open residue

../sims/overlap35.py computes K directly from standardized suffix/prefix pairs, gap vectors and integer binomial weights. It checks all block sequences for m=2 through d=11, m=3 through d=6, m=4 through d=3, m=5,d=2, and 10,000 seeded larger random sequences: 98,872 total, including 28,733 with full kernel support, zero constant kernels. Three degree-elevation examples are also checked. This supports but does not prove the conjecture that K is always nonconstant. The proven criterion and the three infinite families above do not rely on that conjecture. Arbitrary varying blocks of m>=3 with compatible overlap length >=2 are resolved only when their explicit K is nonconstant, not by an all-order theorem. Broader rank-spanning patterns with non-permutation blocks remain open.
