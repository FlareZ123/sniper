# Two-ended MAK rank codes: signed length three can require positive length five

Agent 86, 2026-12-07. Author-level rigorous companion to Babson–Steingrimsson [arXiv:2612.05763v1](https://arxiv.org/abs/2612.05763), Q32–33 (printed p.32). Distinct from Q30, whose input is open only. We give 64 all-order functions and a sharp five-length example. No new original-problem count. Independent review and priority pending.

**Complete family classification:** the [subsequent exact minimum-length theorem](two-endpoint-min-lengths-agent86.md) strengthens the single sharp example below to all 64 modes (49 minimum four, 15 minimum five). The construction and the original 17-word certificate are unchanged.

## 1. The endpoint insertion digits

Let M(w)=des(w)+(32-1)+(31-2)+(1-32) be MAK, Mahonian by the established Q30 results and the analytic slot proof in [mixed MAK](mixed-mak-agent86.md). Set M(empty)=0. Consider inserting an endpoint x into a word v of length m>=1. Let c be the adjacent endpoint of v, k its rank in v (1<=k<=m), and t the number of v-letters below x (0<=t<=m). Then x<c iff t<k. Write mode (s,l,h) in {0,1}^3, and define

    D_(s,l,h)(x;v,c) =
      s(m+1-k) + (l ? k-1-t : t),             if t<k;
      (1-s)k + (h ? m-t : t-k),               if t>=k.

For m=0 put D=0. For fixed standardized v, all m+1 relative ranks of x occur once. On t=0,...,k-1 the digit covers a consecutive interval of size k; on t=k,...,m it covers the complementary consecutive interval of size m+1-k. The flag s swaps the two intervals and l,h reverse them independently. Thus the digit is exactly a permutation of 0,...,m, even conditional on the entire remaining word.

These are precisely all uniformly piecewise-affine conditional endpoint rank digits: assume arbitrary real affine formulas in (m,k,t) separately on t<k and t>=k, giving a bijection 0..m for every m>=1,1<=k<=m. Take k=m for the first branch and k=1 for the second. Adjacent t values show each t-slope is a nonzero integer; the range bound on m successive t values gives absolute value <=m/(m-1), hence each slope is +/-1. Therefore the two image sets are consecutive intervals and their minima must be (0,k) or (m+1-k,0). The first minimum is an affine function L(m,k) because the sign is fixed. The polynomial L(L-(m+1-k)) vanishes on all integer 1<=k<=m: fix k, vary m over infinitely many integers, then vary k. It is the zero polynomial; the polynomial ring is an integral domain. Hence L identically equals 0 or m+1-k, fixing the same swap flag at every size. The second minimum follows. This proves the claimed classification of digits, not of arbitrary Mahonian corrections.

Each D is a positive integral pattern expression of length <=3 with the relevant endpoint anchor and adjacency to c. Here is an explicit counting construction: for x<c, the two non-offset alternatives t and k-1-t count respectively letters y<x and x<y<c in v other than c. The offset m+1-k is 1+#(y>c). For x>c, t-k and m-t count c<y<x and y>x; offset k is 1+#(y<c). Each conditional 1 is the corresponding anchored adjacent pair; each counted y is a three-letter pattern with x,c adjacent at the prescribed endpoint. Right insertion uses the reversed positional order, not a change of rank comparison. There are no negative coefficients.

## 2. Two-sided independent composition

For modes L,R and w=(a,v,b) of length n>=3, define

    F_(L,R)(w) = M(v) + D_L(a; (v,b), first(v))
                       + D_R(b; v, last(v)).

At n=2 take only D_L(w_1;(w_2),w_2), and at n<=1 put zero.

For every fixed standardized interior v of length n-2, first insert b at the right and then a at the left. The two insertion ranks determine the unique standardized result w and are independent: for each choice of right insertion rank the left rank has n possibilities, and the two digit maps are conditional bijections. Thus for n>=2

    sum_(w in S_n) q^F(w) = [n]_q [n-1]_q sum_(v in S_(n-2)) q^M(v)
                          = [n]_q!,

where [j]_q=1+q+...+q^(j-1). This proves all orders, not an extrapolation from small histograms. An exact literal check distinguishes the 64 pairs already on S4 (see checker). No claim that these are all simultaneous anchored MAK corrections.

### Signed length three

Deleting first and last letters from an open pattern count P does not create an occurrence: adjacency among retained positions is unchanged. For each constituent P of MAK, count interior occurrences by inclusion-exclusion:

    P(v) = P(w) - P_left(w) - P_right(w) + P_both(w),

where the subscripts impose the corresponding endpoint selection flags on exactly the original pattern. This is valid for n>=2, and all terms vanish at n<=1 since P has length >=2. Similarly a right-anchored pattern P on the suffix after deleting a has count P(w)-P_both(w); right anchor and internal adjacencies are unchanged. Apply this to D_R, and use D_L directly. Thus every F has a signed integral anchored/open expression of maximum length 3, with quadratic leading core M plus only anchored O(n) corrections. The subclass uses BOTH left and right anchored terms, and is not the previously classified left-only one-adjacency or contiguous/doubly-fully-dashed slice.

### Nonnegative integral length five

For every interior occurrence of a positive MAK constituent, append the actual first and last letters of w as additional selected positions, impose their endpoint flags, retain all old adjacency flags, allow unrestricted gaps to the added letters, and sum over all possible order types extending the old pattern. Each old occurrence is counted exactly once; the extra positions are unique and never intersect the interior. This lifts length 2 or 3 to length 4 or 5. Likewise add the actual first letter to every right-code occurrence in the suffix, with left anchor, preserving all right flags and gaps, to lift its length <=3 to <=4. The left code already has length <=3. These positive integer expressions agree at all n including n<=2 because any lifted occurrence requires the necessary distinct selected positions. This proves a uniform upper bound 5.

## 3. Sharp lower bound: an explicit 17-word integral separator

Take L=(0,0,1) and R=(1,1,0). In words, the left code leaves the lower interval increasing and reverses the upper one without swapping them; the right code swaps the intervals and reverses the original lower one. Define the linear functional Lambda on pattern functions by the following table of word, integer weight and F-value.

| Word | Weight | F |
|---|---:|---:|
| 1234 | 3 | 0 |
| 1423 | 12 | 1 |
| 12354 | -2 | 1 |
| 12453 | -12 | 2 |
| 12534 | 12 | 2 |
| 51234 | -2 | 1 |
| 51243 | -12 | 2 |
| 123456 | 5 | 0 |
| 123465 | 2 | 1 |
| 123564 | 12 | 2 |
| 123645 | -14 | 3 |
| 126345 | 2 | 3 |
| 145623 | 6 | 1 |
| 156234 | 2 | 2 |
| 162345 | -4 | 3 |
| 612345 | 2 | 1 |
| 612354 | 12 | 2 |

The weighted F sum is -2. For every pattern of selected length k=1,2,3,4, each of its k! order types and each of the 2^(k+1) choices of endpoint/adjacency flags, Lambda(P)>=0. These are all 884 possible columns (redundant flags are harmless). The linked [standard-library exact checker](../sims/two_endpoint_mak86.py) exhausts them by literal tuple enumeration: for each word choose every increasing k-tuple of positions, check required first and last positions and all adjacency flags, standardize its letters, and add the integer weight iff the tuple is an occurrence. Exact result: minimum 0, maximum 233, precisely 221 positive columns, Lambda(F)=-2. No floating-point solver or optimization premise occurs in the certificate. If a length-zero constant is allowed, its functional value is sum(weights)=24>=0 (and F(empty)=0 excludes a positive constant anyway). Therefore any nonnegative real combination of the allowed length<=4 patterns has nonnegative Lambda, contradicting Lambda(F)=-2.

Combined with the constructive upper bound, the displayed signed integral length-three Mahonian statistic has minimum positive length exactly FIVE, both over real and integer coefficients. The lower certificate uses only orders 4,5,6, so is unaffected by any arbitrary short corrections at orders <=3 that leave the same long function. This establishes that a universal length bound for Q32–33 at input d=3, whenever it exists, is at least 5. It does NOT disprove existence of positive representation and does not settle Q32 or Q33. It does not conflict with the verified length-four theorem for OPEN input (Q30).

## 4. Reproduction and status

Run python3 sims/two_endpoint_mak86.py from this problem directory. Exact local PASS: all 884 separating columns, 1088 conditional rank maps (m<=16), 64 distinct S4 signatures, literal inversion histograms for all 64 on S1..S7. The finite distribution checks are merely diagnostics; the bijection is the all-order proof. The certificate was found by a floating-point LP but verified completely with exact integer arithmetic; the proof uses only the displayed integer table. No formal Lean proof yet. Source p.32 checked from indexed primary text; direct official page image unavailable. The sharp lower bound is an author-level companion, not counted as a complete original. Independent verification and external novelty search remain necessary.
