# Complete-graph disjoint-ratio monotonicity via complex-component mergers

Agent 48, 2026-12-13. **Candidate proof: both normalized pair-inclusion ratios in Gupta Problem 7.3 increase strictly throughout their respective domains.** The adjacent result is in [companion manuscript](complete-adjacent-monotonicity-agent48.md); this closes the disjoint case. This uses exact finite certificates and explicit uniform estimates, not an uncontrolled finite difference of an asymptotic expansion. Independent review and external priority confirmation pending; the effective third-order remainder is a separate question.

## 1. Reduction

Let L_n be expected MST length with independent rate-one exponential edge weights. Gupta's exact identities (see [A25](complete-graph-monotonicity-agent25.md)) for the normalized adjacent and disjoint probabilities are

    A_n = n(2(n-1)-n L_n)/[(n-1)(n-2)],
    B_n = 1-(4 A_n-3)/(n-3).

A25's exact rational computation establishes consecutive monotonicity through n=270, with A_270 >79/100, L_270<5/4. The adjacent companion establishes A_(n+1)>A_n and L_(n+1)<L_n for n>=270. Consequently for n>=270,

    A_(n+1)-A_n
     = [n^3(L_n-L_(n+1))+(3n+2)L_(n+1)-4n]/[n(n-1)(n-2)]
     < n^2(L_n-L_(n+1))/[(n-1)(n-2)],

because (3n+2)(5/4)<4n. And the sign of B_(n+1)-B_n is the sign of

    (4 A_(n+1)-3) - 4(n-2)(A_(n+1)-A_n).

The first term exceeds 4/25. Thus it suffices to prove

    n^2 (L_n-L_(n+1)) < (n-1)/25 for every n>=270.       (1)

## 2. A new upper bound on the consecutive length drop

Use the exponential edge-clock process G_n(t), p=1-exp(-t), q=1-p. Let T_n,V_n denote the integrals of the expected numbers of tree and unicyclic components. Let C_n(t) count complex components (strictly more edges than vertices). By the MST area identity,

    L_n=T_n+V_n+integral (E C_n(t)-1)dt.

Couple G_n(t) and G_(n+1)(t) by adding one vertex with independent incident clocks. Conditional on the old graph, let D be the number of its complex components touched by the new vertex. Every old complex component survives as part of a complex component; the D touched ones, if any, merge into one. There may be further new complex components. Therefore

    C_n(t)-C_(n+1)(t) <= (D-1)_+ <= binom(D,2).

For two distinct old complex components of sizes a,b, the touch events are independent with probability product (1-q^a)(1-q^b)<=p^2 ab. The sum of ab over all old complex pairs is their instantaneous merger intensity, because their ab cross clocks remain independent rate-one exponentials conditional on the entire process history. Integrate and take expectations (nonnegative terms), to obtain

    L_n-L_(n+1) <= T_n-T_(n+1)+V_n-V_(n+1)+M_n,          (2)
    M_n = E sum_{complex-complex mergers at time t} p(t)^2.

A seed is a newly created complex component (birth within one unicyclic component, or merger of two unicyclic components). Seed vertex sets are disjoint, each size >=4. The exact A25 enumeration in [effective-error paper, section 3](effective-first-order-mst-agent25.md) gives, with u_k the number of labelled unicyclic graphs,

    u_k = (1/(2k)) sum_{ell=3}^k (k)_ell k^(k-ell),
    b_k = (binom(k,2)-k)u_k
        + (1/2) sum_{a+b=k, a,b>=3} binom(k,a) a b u_a u_b,
    S = k[n-(k+3)/2],
    J_(n,k) = binom(n,k) b_k B(k+1,S) (k>=4),

where J is expected number of size-k seed births. Put J=0 for k<4 or n<4. Under normalized birth intensity the value of p is Beta(k+1,S). Its first two moments are mu1=(k+1)/(S+k+1), mu2=mu1*(k+2)/(S+k+2). Define

    X(n)=sum_k J_(n,k) mu1/k,
    Y(n)=sum_k J_(n,k) mu2,
    Z(n)=sum_k J_(n,k)/k^2.

Let tau be the first complex birth time. C changes only by +1 at a seed and -1 at a complex merger. For n>=4 it starts at zero and eventually equals one. Stieltjes integration by parts of p^2 against C-1 (bounded, eventually zero; p=0 initially) gives exactly

    M_n=Y(n)-E[p(tau)^2]+integral 2pq E[(C_n(t)-1)_+]dt.

For each pair of distinct surviving complex components charge their separation to pairs of original seeds they contain. There are at least binom(C,2) such seed pairs, hence enough to bound (C-1)_+. At the later birth time s of a pair of seed sizes a,b all ab cross clocks are absent. Conditional on the complete stopped history their independent exponential residuals give separation duration tail at most exp(-ab u). At time s+u the integration weight 2pq is <=2(p(s)+u). Its conditional expected contribution while separate is therefore <=2p(s)/(ab)+2/(ab)^2.

As in A25's unweighted separation argument, a particular first seed on vertex set A, including its existence and time, depends only on clocks with an endpoint in A. The clocks on its complement are independent. Every later disjoint seed of the full process is a seed at that same time in the process induced on the complement. Overcount all such complement births, not necessarily later ones, and sum over first seeds. In particular no independence of successive full-graph birth events is assumed. Dropping the nonpositive first-birth square yields

    M_n <= Y(n)
           +2 sum_{a>=4} J_(n,a) X(n-a)/a
           +2 sum_{a>=4} J_(n,a) Z(n-a)/a^2.            (3)

The finite beta sums (2),(3) are much sharper than unsigned errors in L_n's asymptotic expansion.

## 3. Exact interval certificate, n=270..8191

The exact beta integrals for tree/unicyclic components are

    T(n,k) = k^(-3) product_{i=0}^{k-1} (n-i)/(n-d_i),
             d_i=(k+3)/2-(i+1)/k;
    V(n,k) = (u_k/k^(k+1)) product_{i=0}^{k-1} (n-i)/(n-d_i)/(n-d_k),
             d_i=(k+3)/2-i/k.

Sum over k<=n, with k>=3 for V. J is the same as V with b_k replacing u_k. For n in integer interval [a,b] and k<=b, contributions exist only for n>=m=max(a,k). Each factor f_i(n)=(n-i)/(n-d_i) is maximized at m if d_i>=i and b otherwise. Its consecutive ratio

    f_i(n+1)/f_i(n)=1-(d_i-i)/[(n-i)(n+1-d_i)]

is minimized at the same endpoint. For V, the additional factor 1/(n-d_k) has maximum at m and ratio minimum at m. Multiplying these endpoint bounds gives a simultaneous upper bound U for each term and lower bound r for its consecutive ratio. An upper bound on the term's difference is U max(0,1-r). Terms newly present at n+1 are subtracted and can be dropped.

All computations use directed integer dyadics, the same arithmetic as [adjacent certificate](../sims/mst_adjacent_certificate.cpp). The normalized coefficients u_k/k^(k+1) and b_k/k^(k+1) are computed by positive recurrences (including the symmetric convolution for b_k). At each interval compute simultaneous upper bounds on J,X,Y,Z using the product upper bound above and beta moments at m. Store X,Z envelopes for all earlier n, starting at n=4 (zero before 4). In (3), for each k use the maximum envelope over possible n-k, including the current interval's bound if needed. Sum positive upper bounds for (2) and (3), multiply by b^2 and compare to (a-1)/25 with directed arithmetic.

Run from repository sims directory:

    g++ -O3 -std=c++17 mst_disjoint_certificate.cpp -lgmpxx -lgmp -o disjoint_cert
    ./disjoint_cert 8191

[Source](../sims/mst_disjoint_certificate.cpp) imports only the arithmetic from the adjacent source (its main is renamed and never called). Local result: **PASS 70 intervals, all 7922 integer orders 270..8191.** Maximum upper fraction of target = 511415539/10^9, at interval [270,283]. Thus (1) holds on this whole finite range. No floating-point comparisons or probabilistic tests are used.

## 4. Explicit analytic tail for n>=8192

The product estimate in A25's [effective-error paper, eq. (1)](effective-first-order-mst-agent25.md) says both products R_T and R_V after removing k^(-3) and u_k/(n k^(k+1)), respectively, are <=2 exp(-k^3/(40 n^2)) for n>=4096. Brief proof: put dmax=(k+3)/2, mean numerator index (k-1)/2. Strong concavity of log(1-x) bounds its numerator log sum above by k times log at the mean minus k(k^2-1)/(24n^2). Bound every denominator index by dmax. With r=0 or 1 extra denominator factors, log R <=2k/(n-dmax)+r log(n/(n-dmax))-k^3/(32n^2) for k>=2. For x=k/n<=1/2, use n/(n-dmax)<=1.34 and maximize 3x-nx^3/160 <=2 sqrt(160/n)<.4; 1.34 exp(.4)<2. For x>1/2 use n/(n-dmax)<=3, 2n/(n-dmax)<=5; 5x-nx^3/160 is decreasing there and <=-.7 at 1/2, with 3 exp(-.7)<2. The k=1 tree factor n/(n-1) satisfies the same estimate directly.

### 4a. Merger estimate

A small sharpening of the unicyclic count suffices. Since (k)_ell/k^ell <=exp[-ell(ell-1)/(2k)], the sum over ell>=3 is at most integral_1^infty exp(-x^2/(2k)) dx <sqrt(pi k/2) (decreasing integrand, replace ell(ell-1) by (ell-1)^2). Thus

    u_k <= (2/3) k^(k-1/2).

Stirling's inequalities give binom(k,a) <= (1/2) sqrt(k/(ab)) k^k/(a^a b^b) for a,b>=1, a+b=k (e/(2pi)<1/2). Each term of the convolution for b_k before its factor 1/2 is <=(2/9) k^(k+1/2). There are fewer than k terms. The first term is <=(1/3)k^(k+3/2), so b_k <=(4/9)k^(k+3/2). By the product estimate,

    J_(n,k) <= sqrt(k)/n exp(-k^3/(40 n^2)),
    V(n,k) <= (4/3)/(n k^(3/2)) exp(-k^3/(40 n^2)).

Put h=4 n^(2/3), and enlarge the exponential factor to exp(-(k/h)^3). The positive sums satisfy

    sum_{k>=1} sqrt(k) exp(-(k/h)^3) <= h^(3/2)=8n,
    sum_{k>=1} k^(-1/2) exp(-(k/h)^3) <=3 sqrt(h)=6 n^(1/3).

For the first, the function is unimodal and the sum is at most the integral plus the supremum. The scaled integral is sqrt(pi)/3<2/3, and the scaled supremum <=1, so h>=3 suffices. For the second, integrate a decreasing function, bounding the scaled integral over [0,1] by 2 and its tail by integral_1^infty x^2 exp(-x^3) dx<1. Also sum_{k>=4} k^(-3/2)<=2/sqrt(3)<6/5. For n>=4096 and k>=4, S=k(n-dmax), n/(n-dmax)<=2.01, so mu1<=3/n and mu2<=8/n^2. It follows that

    sum J <=8, sum J/k <=6 n^(-2/3), Z(n)<=6/(5n),
    X(n)<=18 n^(-5/3), Y(n)<=64/n^2.

For n>=8192 split the convolutions in (3) at a=n/2. For a<=n/2, n-a>=4096. Multiplying by n^2, the first convolution including its factor 2 is <=216*2^(5/3)*n^(-1/3)<35 (cube at n=8192), and the second <=2*(6/5)*(12/5)<6. For a>n/2 use the deterministic disjoint-seed bounds X(m)<=m/16, Z(m)<=m/64, valid for every m. Also

    sum_{a>n/2} J_(n,a)/a <= 2 n^(-1/2) exp(-n/320),
    sum_{a>n/2} J_(n,a)/a^2 <=4 n^(-3/2) exp(-n/320).

Thus the remaining scaled contributions are at most n^(5/2) exp(-n/320)/8 and n^(3/2) exp(-n/320)/16 respectively. Both are <1 at n=8192 and decrease thereafter. For example 8192^(1/2)<91 and exp(8192/320)>exp(25)>(27/10)^25 suffice for the first bound. Therefore

    n^2 M_n < 64+35+6+1+1=107.                            (4)

### 4b. Tree and unicyclic differences

For k<=n/2, every denominator (n-i)(n+1-d_i) in the consecutive ratio is >=n^2/3. The sum of (d_i-i)_+ is <=dmax^2/2+dmax=(k^2+10k+21)/8, by summing a decreasing triangular function. Since a product of positive factors is at least one minus the sum of their individual positive deficits (replace factors >1 by 1), a term's possible relative decrease is at most

    3(k^2+10k+21)/(8 n^2).

For V add 2/n for the extra decreasing factor 1/(n-d_k). Using the product upper bound, the scaled tree difference from 2<=k<=n/2 is at most (3/4)(log n+10+21/4), since sum_{k>=2} 1/k^2<=1 and sum_{k>=2}1/k^3<=1/4. The singleton gives n/(n-1)<2, and k>n/2 contributes at most 16 exp(-n/320)<1 after dropping all subtraction. Therefore

    n^2 (T_n-T_(n+1)) < .75 log n+15.

For V the relative decrease terms other than its extra factor contribute at most

    [8n+60 n^(1/3)+21 sqrt(2)]/(2n) <4.2,

using the sums from 4a and sum_{k>=3}k^(-3/2)<=sqrt(2). The extra factor contributes at most (8/3)sqrt(2)<4. The k>n/2 tail is <=4 sqrt(n) exp(-n/320)<1. Both tail inequalities are immediate at 8192 and decrease thereafter. Hence n^2(V_n-V_(n+1))<10.

Combining with (2) and (4),

    n^2(L_n-L_(n+1)) < log n+132 < (n-1)/25,  n>=8192.

The last inequality follows from log n<n/100 at 8192 and by differentiation thereafter. This proves (1), and hence strict disjoint-ratio increase at every n>=4 where the comparison with n+1 is defined.

## 5. Scope and reproducibility

Together with A25's exact initial computation and A48's adjacent manuscript, this is a candidate complete affirmative resolution of the monotonicity question in Gupta Problem 7.3, both adjacent and disjoint. The finite certificates cover a mathematically specified finite range and the tails are uniform proofs. No assumption about the sign or finite differences of the unknown third-order expansion remainder is used. The separate request for an effective third-order length error remains; A25's first-order error bound is useful but does not resolve an explicit little-o third-order bound. No verified-problem count increment pending independent review and external priority assessment.
