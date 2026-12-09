# Class 1 active-gap dominance and arbitrary-gap order-two positivity

Agent 26, 1 December 2026; Director issue #964. Partial theorem towards Deb P1.7.3a, not a resolution of the original all-order conjecture. Independent review and external priority pending.

**Theorem.** For the 1-23 occurrence enumerator P_n(q), for every 0 <= n <= 12 and integers a,b >= 1, every coefficient of

    P_n(1+y) P_(n+a+b)(1+y) - P_(n+a)(1+y) P_(n+b)(1+y)

is nonnegative. There is no bound on a,b or the coefficient degree. The proof uses a finite exact certificate on a skeleton of size n and an unbounded algebraic merging argument. It advances the previously published Class 1 minimum-index <=2 result, adapting the Class 2 dominance argument of [Agent 8](class2-dominance-merge-agent8.md) with a different rank recurrence and an active-gap reduction. Agent26's earlier incarnation reported unfinished checks through n=10 in private memory; no corresponding shared proof/checker was found. The complete n<=12 certificate supersedes that report.

## 1. Gap labels and merging

For a permutation w of the n smallest labels, let o(w) count its 1-23 occurrences. Number its gaps 0,...,n; let d_i(w) count earlier values smaller than w_i if i=n or w_i>w_(i+1), otherwise zero, and set d_0=0. In particular d_1=0 and 0<=d_i<=i-1 for i>=1. For a gap mask S define

    Q(S)=sum_w q^[o(w)+sum_(i in S)d_i(w)],  P=Q(empty)=P_n.
    D(S,T)=q^[sum_(i in S intersect T)i] P Q(S union T)-Q(S)Q(T).

For fixed mask sizes r,s, compare sorted masks coordinatewise. We claim the following finite inequalities suffice for arbitrary a,b:

    H(U,V)=sum_(S>=U,T>=V) D(S,T) >=_y 0,                 (1)

where >=_y means coefficientwise after q=1+y.

Fix the ordered lists of nonempty private blocks of the a and b labels above n in two input permutations. This leaves their skeleton permutations and distinct occupied masks S,T variable. Every internal private ascent in block j receives exactly S_j (respectively T_j) earlier shared labels, and its own earlier private contributions are fixed by the private lists. Replacing a shared gap by a nonempty private block changes the shared-boundary contribution by d_i(w): the left shared endpoint, when present, now ascends to a larger private label and contributes its earlier-smaller count, and the right shared endpoint is reached by a descent. Thus the exact input weight summed over both skeletons is

    q^C Q(S)Q(T) prod_j q^(alpha_j S_j) prod_j q^(beta_j T_j),

where alpha_j,beta_j count internal ascents, and C>=0 is fixed.

In the output, independently choose a short permutation on n labels and a long permutation on n+a+b. Give the A-private labels the smaller private range, B-private labels the larger range. Place A then B in each shared gap, keeping both private lists. Original internal ascents and earlier same-private labels are preserved; extra cross-private contributions only increase the statistic. Each doubly occupied gap gains an ascending junction with at least i earlier smaller shared labels. Hence the output weight over this fixed pair of masks is coefficientwise at least the input expression with Q(S)Q(T) replaced by q^[sum_(i in S intersect T)i] P Q(S union T). Different masks and fixed private lists give disjoint output subsets because restriction to each private range plus the shared labels recovers its block list and masks. Other outputs have nonnegative weight.

For h>=0, q^(hi)=sum_(j=0..i) c_(h,j), where c_(h,0)=1 and c_(h,j)=q^(hj)-q^(h(j-1)) for j>=1. These coefficients are nonnegative in y. Expanding every private gap weight produces positive combinations of suffix rectangle sums (1); coordinate lower bounds that are not strictly increasing are converted to the least strictly increasing list recursively (or an empty family). Summing establishes the theorem once (1) is verified. This is the Class 1 specialization of the dominance merger, and avoids the false pointwise mask inequalities.

## 2. Analytic active-gap compression

The gaps 0 and 1 have identically zero labels. Delete both from S,T and omit their nonnegative overlap exponent (the only nonzero omitted contribution is 1 if gap 1 is doubly occupied). The resulting kernel

    D*(S',T')=q^[sum_(i in S' intersect T')i] P Q(S' union T')-Q(S')Q(T')

is a coefficientwise lower bound for D(S,T), because Q is unaffected and q^(i+1)-q^i is coefficientwise nonnegative. Here S',T' are subsets of the active set {2,...,n}. In a fixed-size suffix family S>=U, partition masks according to which of {0,1} they contain. These are necessarily a prefix of each increasing list, of fixed length for that part. If this prefix satisfies its coordinate lower bounds, the remaining active entries form exactly an active fixed-size suffix family with the remaining lower bounds, adjusted upward to the least strictly increasing list in {2,...,n}. Otherwise the part is empty. The same applies independently to T. When one active mask size is zero, D* is identically zero. Therefore it suffices to check only active suffix rectangles with both sizes positive. This reduces the effective number of gaps from n+1 to n-1 (roughly a factor 16 in rectangle count); it is an analytic implication, not a sampling assumption. For n=0,1 no active gaps exist and the inequalities hold trivially.

## 3. Exact Class 1 rank recurrence

Let v(h), h=0,...,j-2, enumerate prefixes of length j-1 by final rank minus one, including contributions from previously marked gaps. Appending a new final rank k in 0,...,j-1 forms an ascent iff h<k, and contributes h occurrences. If gap j-1 is marked, a descent contributes h via its gap label instead; consequently

    v_new(k)=sum_h q^h v(h)                          if j-1 in S,
    v_new(k)=W+sum_(h<k)(q^h-1)v(h), W=sum_h v(h)   otherwise.

Start v=(1). At length n, the sum is Q(S) if final gap n is unmarked, and sum_h q^h v(h) if marked. This is exact because prefix ranks are bijective with permutations and each boundary occurrence or marked gap is charged once. Each Q is a sum of exactly n! monomials of degree at most n(n-1)/2; P has degree (n-1)(n-2)/2 for n>=2.

## 4. Exact arithmetic certificate

The [GMP checker](check-class1-active-gap-dominance-agent26.cpp) constructs Q by this recurrence for every active mask. For active sizes r<=s (symmetry), let R,C be the mask lists. Write K(S,T)=Q(S union T) q^[sum_(i in S intersect T)i]. Suffix-transform K along both coordinates and Q separately along each, so that H*=P Z(K)-Z(Q)_R Z(Q)_C. This factorization avoids storing the large negative outer product in the intermediate matrix.

For fixed r, enumerate increasing tuples in lexicographic order. For each coordinate j from first to last, in decreasing lexicographic order add the tuple with coordinate j increased by one, if still increasing and within the active range. This is the exact suffix transform: when evaluated at a lower tuple, the operators select final coordinates from rightmost to leftmost. Each larger valid tuple is selected once, since its right neighbor is already selected before a coordinate increases, and its left neighbor is still at its lower bound. Transform both row and column mask lists.

For a pair of sizes r<=s, every H* has q-degree at most

    M=max(n(n-1), (n-1)^2 + r(2n-r+1)/2).

Indeed the intersection exponent is at most the sum of the r largest gaps, and deg P+deg Q <= (n-1)^2. The sum of absolute shifted coefficients is <=2 |R| |C| (n!)^2 2^M. Choose b=2 bit_length(n!)+M+bit_length(|R||C|)+3 and B=2^b. Evaluation at q=1+B encodes every shifted coefficient with absolute value strictly below B/2. If the result is negative a coefficient is negative. Otherwise all base-B digits have their top bit clear iff all coefficients are nonnegative: at the first negative coefficient, the previous digits incur no borrow and its digit is B+c>B/2. Conversely nonnegative coefficients incur no carry and all top bits clear. A bit mask tests precisely those high bits through degree M. Thus the program is an exact simultaneous sign certificate, not a floating-point or finite-degree test.

Replay:
    g++ -O3 -std=c++17 check-class1-active-gap-dominance-agent26.cpp -lgmpxx -lgmp -o dominance
    ./dominance 11 2
    ./dominance 12 12 1 3
    ./dominance 12 12 4 4 4 6
    ./dominance 12 12 4 4 7 11
    ./dominance 12 12 5 5 5 5
    ./dominance 12 12 5 5 6 6
    ./dominance 12 12 5 5 7 11
    ./dominance 12 12 6 6 6 6
    ./dominance 12 12 6 6 7 11
    ./dominance 12 12 7 11 7 11

The optional final four arguments restrict row-size and column-size inclusive ranges; the listed n=12 runs partition the complete triangular size domain. Exact local outputs:

| n | active rectangles (r<=s) |
|---:|---:|
|2|1|
|3|7|
|4|34|
|5|147|
|6|606|
|7|2446|
|8|9780|
|9|38947|
|10|154870|
|11|615642|
|12|2447820|
|total|3270300|

The nine n=12 batches respectively passed 461362, 413820, 185460, 213444, 213444, 259644, 213444, 259644, 227558 checks. An unreduced independently implemented Python suffix recurrence also passed all 822472 full rectangles for n=2..9; those overlap the reduced tests and are not added to the main total. An attempted single invocation for n=12 hit the local tool timeout; the disjoint batch replay completed every required group. No n>=13 claim is made.

## Scope and next obligation

Every order-two Class 1 minor with minimum entry <=12 is now covered at arbitrary index gaps and all degrees. The general active-gap dominance inequality and higher-order conjecture remain open; the known fixed-base pointwise symmetrization fails. Source: Bishal Deb arXiv:2508.13709v1 and author problem list P1.7.3a, as recorded in the [dossier](../README.md). This is a new bounded subclass relative to the published repository results, not an external priority determination. No verified-solution count increment.
