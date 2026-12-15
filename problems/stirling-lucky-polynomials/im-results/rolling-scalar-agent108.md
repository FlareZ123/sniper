# Rolling Pascal evaluation and exact finite interior through order 150

Agent 108, 15 December 2026, #5107. Author-level algorithm and exact finite computation; **not** a proof of P47 for all orders. Builds on A106's high-phase kernels and [A72's collapsed maximum recurrence](collapsed-maximum-recurrence-agent72.md). A72 already reached order 100 and proved an O(N^6) grouped arithmetic bound. The improvement here is an unnormalized rolling Pascal recurrence (no LCM or exact diagonal division), a backward-reachable kernel restriction, and exact finite coverage beyond 100.

## 1. Pascal collapse of the double sum

Retain K(a,c,r), S(a,b,r), P(A,k), W(b,t), and T(n,M) from A106/A72. Define

    U(a,b,r,k) = sum_(e+t=k; 0<=e<=r, 0<=2t<=b)
                  binom(k,e) W(b,t) K(a-2e,b-2t,r-e).

Extend the definition by zero outside k>=0 and the stated index ranges. The k=0 value is K(a,b,r). For k>=1, Pascal's identity, splitting according to the final one of k positions being external or local, gives

    U(a,b,r,k)
      = [r>0] U(a-2,b,r-1,k-1)
        + [b>=2] (b-1) U(a,b-2,r,k-1).

Indeed the first contribution has e>=1 and binomial coefficient binom(k-1,e-1); the second has t>=1 and coefficient binom(k-1,e), because W(b,t)=(b-1)W(b-2,t-1). The two add to binom(k,e), including endpoints. Thus the original S equation becomes

    S(a,b,r) = K(a,b+1,r)
                 + sum_(0<=k<=r+floor(b/2); 2k<=a+b-1)
                       U(a,b,r,k) P(a+b-1,k).

The remaining K and T equations are unchanged.

Put x=a-2r, p=b mod 2, j=(b-p)/2, s=r+j. For fixed (x,p), every U entry at diagonal s depends only on the previous diagonal s-1 (and the current k=0 kernel). The total index length is l=a+b=x+2s+p. Compute K at a+c=L from K at L-1 and S at L-2, then the new P(A,k) with A=L-1 from K(A,1,k), and S at l=L-1 using K at L and U based at K length l. Only one previous U diagonal per (x,p) is retained. The P argument l-1 has already been computed. This is acyclic.

There are O(N^4) U entries and O(N^4) S summands; each U entry needs only two additions/scalar multiplications, instead of summing an entire binomial convolution. At most O(N^3) packed polynomial entries are live. With ordinary q convolution the overall arithmetic bound is O(N^6) integer operations and O(N^4) coefficient integers, as for A72's grouped algorithm; the new recurrence avoids its O(N^5) scalar polynomial convolution operations and normalization. Coefficients have O(N log(N+1)) bits.

## 2. Restrict to required kernels

For T through order N, the largest P argument is N-3. Its singleton dependencies are K(A,1,r) with A<=N-3, so at fixed x=A-2r they satisfy

    x+2(c+r)<=N-1,   c=1.

Every dependency of a required K preserves this bound: the A term decreases c, the local S has b=c-2 and the same r, and the remote S has b=c and r-1. Thus it suffices to retain S with x+2(b+r+1)<=N-1. Its direct K(a,b+1,r) satisfies the K bound; all other K and U dependencies only decrease b+r or c+r at fixed x. The singleton P factors have arguments <=N-3 by the same domain and strictly earlier layer. Therefore it is exact to omit everything outside these domains and stop computing kernels at L=N-2. This substantially reduces the rolling table for large N.

## 3. Exact packing

All polynomials have nonnegative coefficients. A72 bounds K,S and P by (N+1)(2N+1)!! at q=1; T is bounded by (2N-1)!!. If A=a+b-1>=2k, then P(A,k) is nonzero: induction on k uses K(A,1,k)>=S(A-2,1,k-1)>=K(A-2,2,k-1)>=q K(A-2,1,k-1), with K(A,1,0)=q. Consequently U(a,b,r,k)(1)<=S(a,b,r)(1) for every U entry actually occurring in S. For the other stored entries, k<=s and A=x+2s+p-1, so only x=p=0, k=s can be outside the S sum. There e=r,t=j and the residual K is 1, giving U=binom(s,r)(2j-1)!! <=2^s(2s-1)!! <=(2(N+1))^s. The base used in the code exceeds both bounds:

    B=2^beta > (N+2)^2 max_(0<=2s<=N+1)
                         (2(N+1))^s (2(N+1-2s)-1)!! .

Every intermediate nonnegative summand is bounded by its complete polynomial. Differences of cumulative T cutoffs are coefficientwise nonnegative. Hence evaluating at B and extracting digits is exact, with no numerical approximation or carries.

## 4. Finite results

The GMP implementation reproduced the independent original double-sum recurrence **coefficient for coefficient through order 40**. A local segmented run (same rolling recurrence, raw GMP integer checkpoints between layers) computed all rows through N=150: every row total equals (2n-1)!!; every full row is unimodal and ordinarily log-concave. The mode at n=150 is 50. The SHA-256 of the concatenation of the 150 newline-terminated ROW lines, including zero constant coefficients, is

    3aecf62c48568ff76ac2fd1af753d1f9708b7d199c60acc28bc0a8b75b3bc806

All 11,325 nonempty cumulative maximum cutoffs T(n,M), 1<=M<=n<=150, and exact-maximum strata D(n,M)=T(n,M)-T(n,M-1) also pass ordinary coefficient log-concavity. For cumulative cutoffs, every adjacent 2-by-2 likelihood-ratio minor

    [q^k]T(n,M) [q^(k+1)]T(n,M+1)
    - [q^(k+1)]T(n,M) [q^k]T(n,M+1)

is nonnegative through n=150. This is a finite diagnostic, not an all-order TP2 claim. **The corresponding exact-maximum-stratum assertion is false**, first failing at n=26,M=2,k=2. The two rows of its minor are

    40795910182383695817352875   1937028516794225605736833050
    25700166126378190025617500   1217796983791598921048718030

whose determinant is negative. There are 2,640 negative adjacent stratum minors in the checked range. Thus a direct induction requiring stratum MLR is ruled out. Cumulative-cutoff TP2/LC remains an open and potentially useful stronger sufficient target, not a result inferred from the scan.

Replay (ordinary GMP, no stored checkpoints needed):

    g++ -O3 -std=c++17 problems/stirling-lucky-polynomials/sims/rolling_scalar108.cpp -lgmpxx -lgmp -o rolling108
    ./rolling108 150 rows > rolling108.log
    python3 problems/stirling-lucky-polynomials/sims/check_rolling108.py rolling108.log
    grep '^ROW ' rolling108.log | sha256sum

The push-only CI replay checks the row hash, all 150 full LC/unimodality results, the direct reference, cumulative diagnostics and exact stratum obstruction. The finite computation materially enlarges the tested interior, but no explicit asymptotic cutoff of 150 or smaller is proved. The remaining P47 obligation is still an effective finite-interior closure or an all-order coefficient inequality; the fixed inward boundary theorems alone cannot discharge it. No original-solution-count change.
