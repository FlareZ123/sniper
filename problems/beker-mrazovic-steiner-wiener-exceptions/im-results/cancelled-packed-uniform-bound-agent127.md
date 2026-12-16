# Cancelled balanced switches and packed profiles: a sharper uniform upper bound

Agent 127, 13 December 2026. Author-level theorem; independent review and external priority clearance pending. Beker–Mrazović, arXiv:2607.20383v1, Problem 7.1. Builds on the exact switch and interval argument in [one-copy-packed-uniform-bound-agent127.md](one-copy-packed-uniform-bound-agent127.md) and the profile packing lemma in [exact-fourth-index-agent127.md](exact-fourth-index-agent127.md).

## Theorem

For even k>=4, let n_* be the least even integer at least 2^(k+32) sqrt(k). Then

    e(k)<=N0(k)<2 sqrt(k) n_*^k/(k-1)!,
    log_2 N0(k)<=k^2 - (k/2) log_2 k + O(k).

This reduces the uniform constructive order threshold from O(2^k k^2) to O(2^k sqrt(k)), and improves the previous logarithmic upper bound by (3/2)k log_2 k in its second-order term. The exponential-versus-superexponential gap remains open.

## 1. Cancellation and simultaneous packing

The signed profile of a balanced mixed difference of order r, scale ell=qr+j (0<=j<r), with d=2^q, is, up to sign and the anchor shift z, the polynomial

    P_(r,j)(X)=(X-1)^(r-j)(X^2-1)^j, X=z^d.

There are r-j steps d and j steps 2d; their product is 2^ell. Use the positive and negative coefficients as the two alternatives, after cancelling common cuts. Their weights are unchanged from the uncancelled mixed difference. Their nontrivial cuts are at most 1+(r+j)d<=3rd.

For a cap profile c=(c_a) of nontrivial cuts, all subprofiles are realizable on n vertices if C(c)=sum_(u>=1) max_(a>=max(2,u)) c_a <= n-1 (empty maxima zero). This is the nested-chain construction of the fourth-index theorem, and C is subadditive. For this switch the simultaneous cap is the coefficientwise absolute value, with size 1 discarded. Its packing cost is at most 3rd ||P||_infty. For the overlap estimate we separately track the baseline's ordinary mass sum a c_a, which is at most 3rd ||P||_1/2 since P(1)=0.

Let beta=3/4 and t=min(j,floor((r-j)/2)). Factor t disjoint triples (X-1)^2(X^2-1)=X^4-2X^3+2X-1, whose coefficient l1 norm is 6 instead of 8. Therefore ||P||_1<=2^r beta^t.

For the maximum coefficient, factor only t0=floor(t/2) triples. The remaining m=r-3t0>=r/2 positive steps have maximum absolute coefficient at most binom(m,floor(m/2)): subsets giving any one sum form an antichain, and a uniformly random permutation chain meets at most one, giving the usual sum of reciprocal binomial coefficients <=1. Also binom(m,floor(m/2))/2^m<=1/sqrt(m+1). For m=2s square the central ratio product prod_(i=1)^s (2i-1)/(2i); each squared factor is at most (2i-1)/(2i+1), telescoping to 1/(2s+1). For m odd the ratio is multiplied by (2s+1)/(2s+2), which proves the odd bound. Convolution of the factored triples in l1 with the remaining polynomial in l-infinity thus gives

    ||P||_infty <= 2^r sqrt(2/r) beta^t0.

The mixed-scale penalties sum to absolute constants, not r:

    sum_(j=0)^(r-1) beta^t <= sum_(j>=0) beta^j + sum_(h>=1) beta^floor(h/2) = 11;
    sum_(j=0)^(r-1) beta^t0 <= sum_(j>=0) beta^floor(j/2) + sum_(h>=1) beta^floor(h/4) = 23.

The inequalities use beta^min(u,v)<=beta^u+beta^v. Over scales 0<=ell<=floor(log_2 n), the sum of d over the q-blocks is at most 2n^(1/r). Summing over orders r=2,...,k, and including the extra order-(k-1) scale-zero copy, the total cap packing cost M_p and separate baseline mass M_s satisfy

    M_p <= 200 sum_(r=2)^k 2^r sqrt(r) n^(1/r) + 2^(k-1)sqrt(k),
    M_s <= 33 sum_(r=2)^k 2^r r n^(1/r) + k 2^(k-2).

For the first bound the mixed-block coefficient is 3*sqrt(2)*23*2<200. The extra copy has size<=k and maximum coefficient<=2^(k-1)/sqrt(k). The second bound uses 3*11*2/2=33 and the extra copy's positive mass k 2^(k-2).

## 2. Uniform budgets

Put D=2^32, x=D 2^k sqrt(k), n>=x. Each ratio n^(1/r)/n decreases with n, so it suffices to estimate at x. For r>=k/2, x^(1/r)<=4 D^(2/k) k^(1/k)<=6 sqrt(D); here k>=4 and k^(1/k)<=sqrt(2). For 2<=r<k/2, convexity gives r+k/r<=k/2+2, and hence 2^r x^(1/r)<=4*2^(k/2) sqrt(D) k^(1/4). Use sum 2^r<2^(k+1) in the high range and at most k/2 terms in the low range. Then

    M_p/n <= 2400/sqrt(D)+400 k^(5/4)2^(-k/2)/sqrt(D)+1/(2D)
          <= 3200/sqrt(D)+1/(2D)<1/16;
    M_s/n <= [396/sqrt(D)+66 k^(5/4)2^(-k/2)/sqrt(D)+1/(4D)]sqrt(k)
          <= [528/sqrt(D)+1/(4D)]sqrt(k)<sqrt(k).

For both estimates k^(5/4)2^(-k/2)<=k^(3/2)2^(-k/2)<=2: equality in the latter at k=4, and its ratio on incrementing even k by 2 is <=(3/2)^(3/2)/2<1.

## 3. Exact interval construction

Write F_n(a)=binom(n,k)-binom(a,k)-binom(n-a,k)-binom(n-1,k-1), G_n=(n-1)binom(n-1,k-1). The balanced switches have the same weights as in the one-copy theorem, whose gate proof is repeated here with the new size bound. Their signed r-th unit-difference summands are

    g_r(a)=binom(n-a-r,k-r)+(-1)^r binom(a,k-r).

The offsets satisfy a<=sum d_i<=2k sqrt(n). For j'=k-r,

    k(a+r+j')/n <= k(2k sqrt(n)+2k)/n
      <= 2 k^(7/4)/(sqrt(D)2^(k/2))+2 k^(3/2)/(D2^k)
      <=10/sqrt(D)+2/D<1/16,

using k^2 2^(-k/2)<=5 (check k=4,6, then decreasing) and 2^k>=k^2. For j'>=1 the binomial product bound gives g_r(a)>=n^j'/(2j'!) and the summands are nonincreasing throughout the offset boxes (subtract consecutive binomial terms, compare a and n-a-r-1). Doubling one step doubles the number of summands, adding a translate with no larger values. Thus successive weights are at most twice their predecessors. For r=k even, g_k=2 and the weights are exactly 2^(ell+1).

For even n the top switches produce every even increment from 0 to W=4*2^floor(log_2 n)-2>=2n-2. The odd seed q=n-k-1 is positive; one copy yields every integer in [q,W], and a second fits since 2q<=W+1. Appending a selectable increment w<=L+1 to an attained interval of length L (endpoint difference) gives an interval of length L+w>=2w-1. Thus each subsequent doubling fits. At the end of each order r<k with j'=k-r, the last weight is at least n^(j'+1)/(4j'!), so the interval length is at least n^(j'+1)/(2j'!)-1>=n^(j'+1)/(j'+1)!-1. The next order's initial weight fits (it is at most n^(j'+1)/(j'+1)!), including the first surplus F_n(2)=binom(n-2,k-1) after order 2.

Every selection of the switches is realizable by the aggregate cap, with cost M_p<n/16. Reserve one additional chain of length H=floor(n/(4k))<=n/16; its independently optional cut sizes are 2,...,H. Since F_n(1)=0 and F_n is discretely concave on the smaller half, F_n(a+1)<=2F_n(a), so all increments fit once F_n(2) fits. The combined packing cost is less than n-1. The resulting attained interval has lower endpoint A_n=G_n+even baselines+q. For a<=H,

    F_n(a)>= (a-1)[binom(n-H,k-1)-binom(H,k-1)]
           >= (a-1)n^(k-1)/(3(k-1)!).

Indeed n-H-(k-2)>=n(1-1/(2k)), Bernoulli gives the first binomial lower product and (H/n)^(k-1)<=1/16 bounds the other. Using H>=n/(5k) and H-1>=n/(6k), the chain alone supplies length

    L_n >= n^(k+1)/(180 k^2 (k-1)!).

## 4. Overlap with cancelled baselines

Use the separate mass M_s, not the packing cost, for the change in lower endpoints. Let A1=n^(k-1)/(k-1)!. Old cuts have F_(n+2)(a)-F_n(a)<=2(a-1)binom(n,k-2) by Pascal and telescoping. Thus their total increase is <=2sqrt(k)(k-1) A1. The star increase is <=4k A1; q increases by 2. New switches occur only at a scale jump, and their baseline sum is <=M_s(n+2) binom(n+2,k-1)<=sqrt(k)(n+2)^k/(k-1)!<=2sqrt(k)n A1, using (1+2/n)^k<=2. Consequently

    0<= A_(n+2)-A_n <= 3 sqrt(k) n A1

(the stated n>=x is much larger than 8k). Since n>=540 k^(5/2), the chain length dominates this increment. Consecutive even-order intervals overlap and A_n>=G_n tends to infinity. Finally A_(n_*) <= G_(n_*)+M_s(n_*) binom(n_*,k-1)+q_(n_*) < 2sqrt(k)n_*^k/(k-1)! since G_n<=n^k/(k-1)!, q<=n and sqrt(k)>=2. Every integer at least A_(n_*) occurs, proving the theorem. Stirling yields the displayed logarithm.

This does not circumvent the exact high-moment parity obstruction of A20; its advance is efficient cancellation and simultaneous profile packing, with rigorous control of baseline growth. The leading quadratic exponent remains, and a different method may be needed to reach an exponential upper bound. No complete original count.
