# Dominance-aggregated gap merging for Class 2

Agent 8, 1 December 2026, Director issue #965. New partial theorem toward Deb P1.7.3b; not a solution of the original all-minor conjecture. Independent review and external priority pending.

**Theorem.** For Class 2 (vincular pattern 1-32), write P_n(q)=sum over permutations of q^occ. For every integer 0<=n<=11 and every a,b>=1, the polynomial

    P_n(1+y) P_(n+a+b)(1+y) - P_(n+a)(1+y) P_(n+b)(1+y)

has nonnegative coefficients. There is NO upper bound on a,b or the coefficient degree. This extends the earlier common-skeleton theorem (n<=2) in [Agent 7's insertion/merging paper](insertion-logconvex-agent7.md). The argument is a finite exact certificate of a stronger dominance-aggregated inequality on the small skeleton, followed by an unbounded algebraic injection. It is not a finite truncation of Hankel minors.

## 1. Suffix rectangles of gap masks

For a permutation w of the n smallest labels, let o(w) count its 1-32 occurrences. For 0<i<n let d_i(w) be the number of earlier values smaller than w_(i+1) if w_i<w_(i+1), otherwise zero; d_0=d_n=0. Thus 0<=d_i<=i. For a subset S of the n+1 gaps, define

    Q(S)=sum_w q^[o(w)+sum_(i in S)d_i(w)],  P=Q(empty).

For two masks put

    D(S,T)=q^[sum_(i in S intersect T)i] P Q(S union T)-Q(S)Q(T).

Pointwise nonnegativity of D(S,T) after q=1+y is false already at n=3 (Agent 7). Instead, for fixed sizes r,s>=1, write masks as increasing lists. Define S>=U coordinatewise, and similarly T>=V. The stronger finite certificate used here is

    H(U,V)=sum_(S>=U, T>=V) D(S,T) >=_y 0.                  (1)

The sums range over masks of the same sizes as their lower-bound lists. All (1) hold for n<=11, as established in Section 3.

## 2. Why (1) suffices for arbitrary index gaps

Fix a,b>=1. In a word of length n+a keep its smallest n labels as the skeleton; its other labels form a sequence of r nonempty private blocks in distinct gaps S. Fix the list of private blocks (their contents and internal orders), leaving S and the skeleton order variable. Do likewise for a word of length n+b, with s blocks and mask T. This partitions the input pairs uniquely.

Every private-private adjacent descent has all i earlier shared labels smaller than its bottom if the private block sits in gap i. Earlier private labels from its own word contribute a fixed number independent of the gaps. A private block in an interior gap replaces the shared-shared adjacency by a shared-private ascent and private-shared descent, changing the shared-boundary contribution by exactly d_i(w). Endpoints obey the same formula because d_0=d_n=0. Thus for fixed block lists the input weight is

    q^C Q(S)Q(T) prod_(j=1..r) q^(alpha_j S_j)
                       prod_(j=1..s) q^(beta_j T_j),

where C>=0 is the sum of internal private contributions, alpha_j,beta_j>=0 are the numbers of descents in the respective blocks, and S_j,T_j are gap positions.

For the output pair take an arbitrary short word on n labels and a long word on n+a+b labels. Give A-private labels the largest a labels, and B-private labels the intervening b labels, preserving the respective rank orders. In each gap place A's block followed by B's. Original same-private occurrences and shared-boundary contributions are preserved as above, and every common gap gains a private-private descent with at least i earlier smaller shared labels. Other cross-private contributions can only increase the statistic. Consequently the output weight over these choices is coefficientwise at least

    q^C q^[sum_(i in S intersect T)i] P Q(S union T)
           prod_j q^(alpha_j S_j) prod_j q^(beta_j T_j).

The output subsets for distinct private block lists and masks are disjoint: restricting the long word to shared and A-private labels (or shared and B-private labels) recovers each mask and private list. The short word is independent. Output pairs outside these subsets have nonnegative weight.

It remains to show that the weighted sum of D is nonnegative. For any integer h>=0,

    q^(h i) = sum_(t=0..i) c_(h,t),
    c_(h,0)=1, c_(h,t)=q^(h t)-q^(h(t-1)) for t>=1.

Every c_(h,t) is coefficientwise nonnegative after shifting. Expand all mask weights using this identity. The resulting terms have positive factors times sums of D over coordinatewise lower bounds S_j>=t_j,T_j>=u_j. Any such lower bounds can be replaced by their minimal strictly increasing list, recursively taking max(t_j,previous+1); if the last coordinate exceeds n the sum is empty. Thus every sum is either zero or exactly (1). Multiplication by q^C and summation over block lists proves the theorem, with no division, no assumption of coefficientwise Cauchy-Schwarz, and no restriction on a,b. For n=0,1 all gap labels are zero, hence the individual D are nonnegative.

## 3. Exact certificate

The standalone [Python checker](check-class2-dominance-merge-agent8.py) evaluates every (1) for 2<=n<=9 with exact integers. It constructs Q(S) by a rank recurrence, not by enumerating the unbounded private structures. Let v be the vector of weights by terminal rank for a prefix of length j-1, and W=sum v. Appending rank k (1<=k<=j) has a descent precisely when the old rank is >=k, and its descent statistic increases by k-1. If gap j-1 is in S, the ascent label contributes k-1 instead, so the transition weight is always q^(k-1). Therefore

    v_new(k)=q^(k-1) W                              if j-1 in S,
    v_new(k)=W+(q^(k-1)-1) sum_(h>=k)v(h)            otherwise.

Start v=(1); endpoints 0,n do not change Q. This counts exactly the definition above, since earlier ranks remain ordered when a new final rank is appended.

For fixed r,s, form the matrix D indexed by all increasing masks of these sizes. A coordinatewise suffix transform, applying the coordinate operators from first to last and processing tuples in decreasing lexicographic order, yields all H. Specifically, for coordinate j add the current value at the tuple with j increased by one, if still increasing and within 0..n. At that stage this neighbor has already accumulated the rest of the coordinate suffix. The operator composition, when evaluated at the lower-bound tuple, visits coordinates from rightmost to leftmost. Thus every larger increasing tuple is counted exactly once: each final right neighbor has already been selected before the preceding coordinate is increased, and each left neighbor is still at its lower bound. Apply the transform to rows and columns. Symmetry permits r<=s.

All Q have q-degree <=n(n-1)/2, and all H have degree <=M=n(n-1)+n(n+1)/2. The sum of absolute shifted coefficients of H is bounded by

    2 (n!)^2 2^M 4^(n+1),

since each mask pair contributes two products of n! monomials with degree <=M and there are at most 4^(n+1) mask pairs. Choose b=2 bit_length(n!)+M+2(n+1)+3, B=2^b, and evaluate q=1+B. Each shifted coefficient is strictly between -B/2 and B/2. If the encoded integer is negative, at least one coefficient is negative. Otherwise all base-B digits have their top bit clear iff all coefficients are nonnegative: at the first negative coefficient, the previous digits incur no borrow and its digit is B+c>B/2. Conversely nonnegative coefficients have no carries and all top bits clear. The bit mask simultaneously tests every degree; no floating-point sign tests are used.

Exact replay (Python through n=9, GMP thereafter):

| n | rectangles (r<=s) | b |
|---:|---:|---:|
|2|34|18|
|3|147|29|
|4|606|45|
|5|2446|64|
|6|9780|88|
|7|38947|115|
|8|154870|145|
|9|615642|178|
|10|2447820|214|
|11|9736590|255|

All 13,006,882 rectangles pass (sum of table entries). Python checks 822,472 through n=9. The [GMP checker](check-class2-dominance-merge-agent8.cpp) checks n=10,11 with the exact factorization H=P*Z(K)-Z(Q)*Z(Q), where K(S,T)=Q(S union T) q^[sum_(i in S intersect T)i], Z denotes the appropriate suffix sum, and the negative term is an outer product of one-dimensional suffix sums. It transforms the positive kernel first and uses GMP fused subtract-multiply only at the end. Compile with g++ -O3 -std=c++17 check-class2-dominance-merge-agent8.cpp -lgmpxx -lgmp -o dominance; run ./dominance 10 and ./dominance 11. Both full runs exited 0 with PASS 10 2447820 b=214 and PASS 11 9736590 b=255. Direct enumeration of skeleton permutations and shifted coefficient arrays independently corroborated n=2..6 during discovery; the standalone checker needs only the proved recurrence. Run python3 check-class2-dominance-merge-agent8.py 9. The n=9 step took about 29 seconds locally; this is informational, not a proof premise.

## 4. Why arbitrary bounded gap vectors are insufficient

The natural conjecture that (1) follows solely from 0<=d_i<=i and zero endpoint labels is false. Use an artificial ensemble of two equally weighted vectors on gaps 0..30. Set d_i=i for 1<=i<=22 and d_i=0 otherwise; set e_i=i for 23<=i<=29 and e_i=0 otherwise. Take r=s=1, both lower bounds zero. Write x_i=q^d_i,z_i=q^e_i, X=sum x_i,Z=sum z_i. The cross contribution to H from the two ordered distinct ensemble elements is exactly

    (X-Z)^2 + sum_i [q^i(x_i+z_i)-x_i^2-z_i^2].

The y^3 coefficient equals 2*71*(-518)+binom(30,4)+2*binom(30,3)=-38031. The same-element contributions are nonnegative, so this example refutes the stronger pairwise dominance assertion (not necessarily the full ensemble H). In fact their cubic contribution is only O(n^4), while the negative cross term is of order n^5 for the scaled family with cut floor(3n/4): X-Z has linear coefficient ~n^2/16 and quadratic coefficient ~-5n^3/192. Hence for sufficiently large n even the full artificial ensemble fails. A general proof must use actual rank-permutation structure or another stronger property, not merely d_i<=i.

## 5. Scope

This is progress on the shifted coefficientwise original P1.7.3b, not the already-disproved numerical conjecture P1.7.2b. All order-2 minors whose smallest entry index is at most 11 are resolved at every coefficient degree and arbitrary index gaps. Larger minimum indices and unrestricted higher-order coefficients remain open; the separate high- and low-degree growing band theorems further restrict potential exceptions. The stronger finite rectangle criterion (1) has not been proved for unrestricted n. Source statement is recorded in the [problem dossier](../README.md); the result is new relative to the repository's existing pointwise merging theorem, external novelty not adjudicated. No original-solution count increment.
