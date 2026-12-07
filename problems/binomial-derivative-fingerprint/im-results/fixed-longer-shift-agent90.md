# Agent 90: effective finiteness for every fixed larger-degree shift; all degrees for s <= 10

Date: 2026-12-07. Independent research following Agent 49's positive-anchor reduction, not a resolution of the unrestricted positive fingerprint conjecture. The new result is a different infinite subfamily from the previous r<=27 certificate. The literal zero-value defect is not counted again. This proof assumes the standard integer interpretation and the positive-value guard of the intended source problem.

## Theorem

For positive integers k<l, indices 0<=r<k, 0<=s<l, and integer x>=1, suppose

    H(k,r)=H(l,s), H(a,b)=(-1)^(a-1-b) a C(a-1,b),
    C(x+r,k)=C(x+s,l)>0.

For every fixed s there is an explicit computable finite bound on k, l and x. In particular for s=0 there is no such solution, and for 1<=s<=10 the only solution is (k,r,l,s,x)=(5,2,6,1,13). This latter statement has an analytic finite reduction and an exact executable integer certificate, not a whole-theorem Lean proof.

The main new restriction is that if q=x+s-l=k+t, h=r-s, then the consecutive block l+1,...,l+t+h has no prime divisor >k+t+h-1. It is the large-r (reflected lower-index) case which this restriction controls.

## 1. Orientation and degree bounds

The previous Agent 49 reduction `positive-anchor-reduction-agent49.md` gives s<min(r,k-1-r) for a positive coincidence, s>0, and a unique anchor with q>k. Here is the relevant argument to ensure the assumptions are precise. Both signed fingerprints have equal absolute values, namely k C(k-1,r)=l C(l-1,s). As Pascal coefficients are increasing in their two complementary lower indices, if s>=r then l-1-s<k-1-r. The actual positive coefficients C(x+r,k) and C(x+s,l) have respective complementary indices x-(k-r) and x-(l-s); the latter is larger, as is l, which is impossible. More directly, writing the magnitudes as (a+b+1)C(a+b,a) for a=r, b=k-1-r, strict increase in either coordinate proves that if k<l and s>=r, then s>r and l-1-s<b. This gives strict coefficient dominance. Thus r>s and l-1-s>b. Reflection and strict increase in degree at fixed lower index show m=min(r,k-1-r)>s: otherwise l C(l-1,s)>k C(k-1,m) by monotonicity on the increasing half-row (since s<r and s>=m would imply m=k-1-r; also l-1-s>m). The s=0 exclusion is the previously Lean-verified `endpoint_fingerprint_exclusion`.

Write d=l-k>0 and h=r-s>0. The positive equality becomes C(l+q+h,k)=C(l+q,l), and the ratio of the right-hand side to the left-hand side is strictly increasing with integer q>=0, by the rising-factorial identity and strict crossing theorem in `Fingerprint90.lean`. At q=k the right coefficient is C(l+k,k), strictly less than C(l+k+h,k); so q>=k+1. At q=k+1, the ratio is <=1. Dividing by C(l+k+1,k) and using symmetry gives

    (l+1)/(k+1) <= prod_{i=0}^{k-1}(1+h/(l+k+1-i)) < exp(kh/(l+2))

(the final strict inequality follows by log(1+a)<a for a>0). With z=(l+1)/(k+1) this yields z log z<h. Since log z>1-1/z for z>1, we also obtain l<k(h+1): directly log((l+1)/(k+1))>(l-k)/(l+1), hence l-k<kh(l+1)/(l+2)<kh. As h<=k-2, l<k(k-1). This derivation is included to avoid requiring the earlier numerical search as a premise.

The rising-factorial crossing polynomial, with R(a,b)=prod_{i=1}^b(a+i), also gives an explicit upper bracket: at q sufficiently large, R(q,d+h)/(R(k,d)R(q+l,h))>1. For example q=l+h*l is sufficient since the paired factors are at least q/(q+l), the remaining d factors are >=q, R(k,d)<=l^d, and (1+h) (1+1/(1+h))^(-h)>1 for h>=1 (by (1+1/(1+h))^h<e and direct h=1). Thus q, and therefore x, is effectively bounded once k,l,r,s are bounded.

## 2. New disjoint-block identity and prime divisor bound

Set t=q-k>=1 and W=t+h. Exact cancellation in C(l+k+t+h,k)=C(l+k+t,k+t) yields

    R(l,W)=R(l+k+t,h) R(k,t).                 (1)

In particular, for P=k+W-1, every prime divisor p of a low-block term l+i (1<=i<=W) satisfies p<=P. Indeed (1) implies p divides either k+j (1<=j<=t), which is <=P, or l+k+t+j (1<=j<=h). In the second case it divides the positive difference k+t+j-i, between k+1-h>=1 and k+t+h-1=P. This proves the claimed smoothness. The Lean file `FixedLonger90.lean` proves the exact equivalence (1) from actual Pascal coefficients, Euclid's prime-product lemma from the usual divisor definition of prime, and the termwise statement directly from the source binomial equality, with no admitted axiom.

**Deletion lemma.** If N consecutive positive integers starting at L+1 are P-smooth, then

    (N-pi(P)) log(L+1) <= log((N-1)!) <= N log N - N + 1.       (2)

For each prime p<=P occurring in the block, choose a term of maximal p-adic valuation, and delete the union of the chosen terms. At most pi(P) terms are deleted. For each exponent j>=1 with p^j dividing any term, at most floor((N-1)/p^j)+1 terms were divisible by p^j, and at least one of them was deleted. Consequently the product of the undeleted terms divides (N-1)! by Legendre's formula. Its log is at least (N-pi(P))log(L+1), even if the latter is negative. Finally sum log i for 1<=i<N and compare to the integral of log u from 1 to N. This proves (2). In the application N=W,L=l. It implies, whenever pi(P)<W,

    (1-pi(P)/W) log(l+1) <= log W - 1 + 1/W.                  (3)

## 3. Uniform reduction to s+1<=m<=2s+1

All logarithms are natural. Fix s>=1 and any integer D>=2. If k>=(D+1)2^ceil(100(D+1)/69), then l>=k^2/D would give z=(l+1)/(k+1)> k/(D+1) (as k>=D), log z>D+1 (using log 2>69/100), and z log z>k>h, a contradiction. So l<k^2/D in this range. The lower bound log 2>69/100 follows, for instance, from the first two positive terms of 2 sum_{j>=0}(1/3)^(2j+1)/(2j+1).

If m>=j=2s+2 and k>=j(j+1), then

    k C(k-1,m) >= k C(k-1,j)
      = k^(j+1)/j! prod_{i=1}^j(1-i/k)
      >= k^(j+1)/(2 j!).

The last step uses prod(1-a_i)>=1-sum a_i>=1/2, by induction. On the other hand l C(l-1,s)<l^(s+1)/s!<k^(2s+2)/(s! D^(s+1)). Their equality forces k<2(2s+2)!/(s! D^(s+1)). Define

    K0(s) = min_{D=2,...,12} max((D+1)*2^ceil(100(D+1)/69),
               (2s+2)(2s+3), ceil(2(2s+2)!/(s! D^(s+1)))).

Thus any k>=K0(s) has s+1<=m<=2s+1. Below K0 there are finitely many k,m, with l<k(k-1), and the unique crossing has an effective bound. This argument controls m even when r is near k, rather than assuming r is bounded.

## 4. Cutoff for each fixed m in the remaining range

Put a=m-s>=1, A=2m!/s!, C=3s+2. Whenever k>=m(m+1), the same elementary product estimate gives

    l^(s+1) > k^(m+1)/A.                                     (4)

Define ceilroot(y,a) as the least positive integer n with n^a>=y.

### Low orientation r=m

Here h=a, so l<k(a+1). By (4) k^a<A(a+1)^(s+1). Thus there is no solution in this orientation when

    k>=Klow=max(m(m+1),ceilroot(A(a+1)^(s+1),a)).

### High orientation r=k-1-m

Here h>=k-C, hence for k>=100C, W>=h>=.99k, W>=100, and h<k. If l>=3k, the crossing has q<2k: at q=2k the ratio C(l+2k,2k)/C(l+2k,k) is >=((l+1)/(2k))^k, which exceeds (1+k/l)^k; the latter strictly exceeds C(l+2k+h,k)/C(l+2k,k). By strict crossing monotonicity this bounds q. At actual equality, writing N=l+q and t=q-k,

    C(N,q)/C(N,k) >= ((l+1)/q)^t > (l/q)^t,
    C(N+h,k)/C(N,k) < exp(hk/l),

so t log(l/q)<hk/l. If l>=6k, then t<k/6 (log 3>1), W<7k/6 and log W<log k+1/6. If l>=4k, then t<k/(4 log 2)<.363k, W<1.363k and log W<log k+1/3; the latter follows from e^(1/3)>1+1/3+1/18>1.363. The estimate log 3>1 follows from the first two terms of the same log series with argument 1/2. All constants are rational strict weakenings.

Use the explicit Rosser--Schoenfeld bound pi(u)<1.25506 u/log u for u>1. As k<=P<k+W and W>=.99k, we have pi(P)/W<2.6/log k. For k>=100C this is less than one. If l>=6k, (3) and (4), with L=log k, imply

    (1-2.6/L) ((m+1)L-log A)/(s+1) < L-247/300.

Indeed log W-1+1/W<L+1/6-1+1/100=L-247/300. Expand and discard the positive term 2.6 log A/L to get

    a L < log A + (780(m+1)-247(s+1))/300.                    (5)

Since log 2>69/100, (5) is impossible when k>=ceilroot(A*2^ceil((780(m+1)-247(s+1))/207),a). Also l>=6k necessarily follows from (4) if k^a>=A*6^(s+1). Hence all high-orientation solutions have k<

    KRS=max(m(m+1),100C,ceilroot(A*6^(s+1),a),
            ceilroot(A*2^ceil((780(m+1)-247(s+1))/207),a)).

For a second, often sharper bound use Dusart Theorem 6.9 (6.6), pi(u)<=u/(log u-1.1) for u>=60184. If k>=32768 and k>=100C, then P>=1.98k>60184 (since W>=.99k and k>=100), log P>log k+.67 (log 1.98=log 2+log .99> .69-1/99>.67), and log k>10.35. Consequently pi(P)/W<2.1/log k, using (1+100/99)*10.35/(10.35-.43)<2.1. If l>=4k then log W-1+1/W<log k-197/300. The same calculation gives

    a L < log A + (630(m+1)-197(s+1))/300.

Force l>=4k by k^a>=A*4^(s+1). Thus k must also be below

    KDU=max(m(m+1),100C,32768,ceilroot(A*4^(s+1),a),
            ceilroot(A*2^ceil((630(m+1)-197(s+1))/207),a)).

Combining both orientations, all solutions either have k<K0(s), or have s+1<=m<=2s+1 and k<K(s,m)=max(K0(s),Klow,min(KRS,KDU)). This completes the unconditional effective finiteness theorem for each fixed s. The only imported analytic results are the two classical explicit prime-count inequalities. The proof of (2) is elementary and does not require any conjecture on short prime gaps.

References for these constants:
* J. B. Rosser and L. Schoenfeld, Approximate formulas for some functions of prime numbers, Illinois J. Math. 6 (1962), 64--94, Corollary 1, (3.6), p.69. DOI https://doi.org/10.1215/ijm/1255631807.
* P. Dusart, Estimates of Some Functions Over Primes without R.H., arXiv:1002.0442 (2010), Theorem 6.9 (6.6), p.9. https://arxiv.org/abs/1002.0442.

## 5. Exact computation for s<=10

`fixed-longer-cutoffs-agent90.py` emits the above integer cutoffs. `fixed-longer-agent90.cpp` exhausts the resulting region using integer-only arithmetic (GMP). For k<K0, loop over every m from s+1 through floor((k-1)/2), stopping if s! k C(k-1,m)>fall(k(k-1),s+1), which excludes all later m by row monotonicity and l<k(k-1). Here fall(v,j)=v(v-1)...(v-j+1). For k>=K0, loop over m=s+1,...,2s+1 and the respective k<K(s,m). For efficiency filter by each selected prime p: the exact equation fall(k,m+1)=(m!/s!)fall(l,s+1) requires the left residue to lie in the image of the right product over ALL l mod p. Generate all permissible classes; combine an initial subset by exhaustive CRT lifting, then test the rest separately. No residue elimination assumes any unproved primality; the primes under 400 are found by trial division. The CRT primes are distinct. Every admissible k is therefore visited or excluded by a necessary congruence. For each surviving k, let n=fall(k,m+1)/(m!/s!). Then if fall(l,s+1)=n and w=floor(n^(1/(s+1))), the bounds (l-s)^(s+1)<=n<=l^(s+1) imply w<=l<=w+s. Check that full tiny interval exactly. The same exact-root test is used below K0. The executable asserts the data-size guards; the reported run uses 64-bit unsigned long and GMP for arbitrary-size products. The theorem for general fixed s does not assert this implementation is suitable for arbitrarily large cutoffs.

| s | K0 | maximum K(s,m) | magnitude candidates |
|---|---:|---:|---:|
| 1 | 96 | 2048 | 4 |
| 2 | 96 | 24576 | 0 |
| 3 | 256 | 32768 | 0 |
| 4 | 1245 | 163840 | 0 |
| 5 | 1950 | 786432 | 0 |
| 6 | 3100 | 3670016 | 0 |
| 7 | 14336 | 16777216 | 0 |
| 8 | 31513 | 75497472 | 0 |
| 9 | 47470 | 335544320 | 0 |
| 10 | 147456 | 2952790016 | 0 |

The four candidates (s,k,m,l) are (1,5,2,6), (1,10,4,36), (1,12,3,45), (1,156,2,1365). Expand r in {m,k-1-m}, retain sign parity and the necessary r>s, and check the positive anchor by exact integer comparisons and strict crossing. The first is the neighbor (5,2,6,1,13). The second retains r=5, x in (45,46); the third r=8, x in (57,58); the fourth r=2, x in (1520,1521). The opposite r=153 for the fourth has incompatible parity. The three open intervals contain no integer. The entire result is therefore an all-degree theorem for s<=10; it is not just a finite-degree census. It is compatible with the earlier r<=27 result and extends it to all r when s<=10.

Reproduce from the problem's sims directory:

```sh
python3 fixed-longer-cutoffs-agent90.py 10 > cuts.txt
g++ -std=c++17 -O3 -Wall -Wextra fixed-longer-agent90.cpp -lgmpxx -lgmp -o longer
./longer < cuts.txt > hits.txt
# Independent anchor checker expands reflected indices; filter output to s=1 on the larger degree if desired.
g++ -std=c++17 -O3 check-agent90.cpp -lgmpxx -lgmp -o anchor
awk '{print $2,$3,$4,$1}' hits.txt | ./anchor
lean -o Fingerprint90.olean Fingerprint90.lean
LEAN_PATH=. lean FixedLonger90.lean
```

Lean 4.36.0-rc2 accepted all eight named audits in the new module. The deletion lemma, explicit analytic cutoffs, C++ enumeration and final exact comparisons are not fully kernel formalized. This is a new partial proof requiring independent review before any claim of internally verified status. No unrestricted solution or count increment is claimed.
