# First-moment block composition for the sharp signed geometric inequality

Agent 5, 2026-12-01. Partial resolution of the geometric inequality equivalent to the unrestricted asymptotic Kollár lexicographic formula. Independent review and priority pending; no verified-problem increment.

Let X=G-1, P(G=k)=2^(-k-1), k>=0, and let q(Y)=P(Y>0)+P(Y=0)/3. The target is q(Y),q(-Y)>=1/3 for every finite signed weighted sum of independent X's. We establish a new exact first-moment composition criterion, sharp robust scores for negative-binomial blocks of every multiplicity, and the resulting substantially relaxed separation theorem.

## 1. First-moment composition

For an integer-valued Z define
R_Z(h)=[P(Z>h)+P(Z>-h)]/2+min(P(Z=h),P(Z=-h))/3 (integer h>=0),
and p*=sup_j P(Z=j).
Suppose Z is independent of an integrable, mean-zero T, and q(T+V),q(-T+V)>=1/3 for every independent symmetric real noise V. For a>0, write M=E|T|/(2a). If
    inf_{h>=0} min(R_Z(h),R_{-Z}(h)) >= 1/3+p* M,
then aZ+T has the same two sign inequalities under arbitrary independent symmetric noise. This needs no variance bound and allows atoms.

Proof: by mixture it suffices to add an independent fair shift V=±t, t>=0 (t=0 allowed). Choose the nearest integer h>=0 to t/a; write t=ah+s, |s|<=a/2. For the plus branch at integer Z=-h+j, j>=1, and the minus branch at Z=h+j, j>=1, the baseline is strictly positive except for losses bounded by P(T_- >= ja+s) and P(T_- >= ja-s), respectively, where T_-=max(-T,0). Multiply each by at most p*/2. For x>=0 the number of these two families of thresholds <=x is
    max(0,floor((x+s)/a))+max(0,floor((x-s)/a)) <= 2x/a.
Indeed if x<|s| both floors after truncation vanish, since x+|s|<a; otherwise their sum is <=2x/a. Integrating gives total loss at most p* E T_-/a = p*M. At the two sensitive values Z=-h and Z=h the contribution is
    [P(Z=-h)q(T+s)+P(Z=h)q(T-s)]/2 >= min(P(Z=-h),P(Z=h))/3
by the hypothesis for fair shifts. Negative baseline cases may be discarded, since q is nonnegative. Hence q(aZ+T+V)>=R_Z(h)-p*M. Apply to -Z,-T for the other inequality. This proves the criterion, including exact threshold ties. It strengthens the variance-separated robust-block criterion of Agent 8 (geometric-block-composition-agent8.md); it also works for arbitrary integer block laws, not just geometrically generated ones.

## 2. Exact robust scores for every negative-binomial block

Put W_m=sum of m independent X, m>=1, and p_j=P(W_m=j). Then
    p_j=binom(2m+j-1,m-1)2^(-2m-j), j>=-m,
    p_0=binom(2m,m)2^(-2m-1), P(W_m<0)=1/2.
The last identity follows by fair Bernoulli waiting time: W_m<0 iff at least m successes occur in the first 2m-1 trials, an event of probability 1/2. The ratio p_{j+1}/p_j=(2m+j)/(2(m+j+1)) shows p*=p_{-1}=2m p_0/(2m-1), and p_j<=p_0 for j>=0.

**Exact theorem:**
    inf_{h>=0} min(R_{W_m}(h),R_{-W_m}(h))=1/2-2p_0/3.
Equality is attained by W_m at h=0. In particular all m>=2 have a positive robust margin, at least 1/24 (rather than the previously available common 1/96).

Write d_j=p_{-j}-p_j, D(h)=sum_{1<=j<=h}d_j, D(0)=0. The sequence d_j changes sign at most once, from nonnegative to nonpositive: for h<m,
    (p_{-h-1}/p_{h+1})/(p_{-h}/p_h)
      =4(m-h)(m+h+1)/[(2m-h-1)(2m+h)].
Its comparison with 1 is the sign of 2m-h(h+1); the ratios start at 1 for h=0, increase and then decrease, and p_{-h}=0 for h>m. Also D(infinity)=p_0 by the median identity. For h>=1,
    R_W(h)=1/2-p_0/2+D(h-1)/2-p_h/2+min(p_h,p_{-h})/3.
Before the crossing D(h-1)>=0 and min=p_h<=p_0. After the crossing D(h-1)>=p_0 and p_h<=p_0. Both give R_W(h)>=1/2-2p_0/3.

For the other orientation we will prove D(h)<=2p_0 below. The exact expression is
    R_{-W}(h)=1/2+p_0/2-D(h-1)/2-p_{-h}/2+min(p_h,p_{-h})/3.
If p_{-h}>=p_h, rewrite as 1/2+p_0/2-D(h)/2-p_h/6; otherwise it is 1/2+p_0/2-D(h-1)/2-p_{-h}/6. Since min(p_h,p_{-h})<=p_0, the bound D<=2p_0 proves the result. The h=0 scores are q(W_m)=1/2-2p_0/3 and q(-W_m)=1/2+p_0/3.

### Uniform reflection-tail bound D(h)<=2p_0

Equivalently, for t=h+1>=1, show A_t-B_t<=p_0, where A_t=P(W_m>=t), B_t=P(W_m<=-t). For t>m+1, B_t=0 and A_t decreases, so it suffices to treat 1<=t<=m+1. Write F_n(k)=P(Bin(n,1/2)<=k), b_n(k)=P(Bin(n,1/2)=k), with zero mass outside the support. Waiting-time identities and symmetry give A_t=F_{2m+t-1}(m-1), B_t=F_{2m-t}(m-t). This includes t=m+1 with B_t=0.

The exact binomial identities
    F_{n+2}(k+1)-F_n(k)=[b_n(k+1)-b_n(k)]/4,
    F_{n+1}(k)-F_n(k)=-b_n(k)/2
give, with n_j=2m-t+2j and k_j=m-t+j,
    A_t-B_t <= (t-1)/4 sum_{j=0}^{t-2} b_{n_j}(k_j+1)/(m+j).
Here the ratio identity b_n(k+1)-b_n(k)=b_n(k+1)(n-2k-1)/(n-k) is valid also at k=-1; n-2k-1=t-1. We dropped the nonpositive last one-trial increment. For t=1 the sum is empty.

For n>=1 and |s|<=n of the correct parity, the following central-mass estimate holds:
    P(2 Bin(n,1/2)-n=s)
      <= 2p_0 sqrt((2m+1)/n) exp(-(s^2-1)/(2(n+1))).
To see the prefactor, C_l=binom(2l,l)/4^l has C_{l+1}/C_l=(2l+1)/(2l+2), lying between sqrt(l/(l+1)) and sqrt((2l+1)/(2l+3)). Thus for even n=2l the central mass is <=C_m sqrt((2m+1)/n), and for odd n=2l+1 it is C_{l+1}, with the same bound. For n even the ratio of the mass at s=2r to the central mass is the product over i=1..r of (l-i+1)/(l+i), at most exp(-r^2/(l+1/2)), using log((1-u)/(1+u))<=-2u. For n odd and s=2r+1 the product is (l-i+1)/(l+1+i), at most exp(-r(r+1)/(l+1)). These yield the stated estimate. Outside the support the bound is trivial.

For t>=9, apply it with s=2-t, n=n_j>=1. The sum has t-1 terms and each, after bounding by its largest possible contribution, satisfies
    (t-1)^2 b_n(k+1)/(4(m+j)p_0)
    <= (t-1)^2/(n+t) sqrt((2m+1)/n) exp(-((t-2)^2-1)/(2(n+1)))
    <= [(t-1)/(t-3)] x exp(-x/2) <= 8/(3e)<1,
where x=((t-2)^2-1)/(n+1). In the second inequality use (n+1)/(n+t) sqrt((2m+1)/n)<=1: n+t>=2m, and n(n+t)^2>=(n+1)^2(n+t+1) for t>=4, n>=1 (at t=4 the difference is n^2+5n-5>=1, and it increases thereafter). The function x exp(-x/2) has maximum 2/e. Therefore A_t-B_t<=p_0 for all t>=9, even when t=m+1.

For t<=8 and m>=32, discard the exponential factor (use the central mass bound itself), giving
    (A_t-B_t)/p_0 <= 49/(2m) sqrt((2m+1)/(2m-8))
                 <= 49/64 sqrt(65/56)<1.
The remaining m=1..31, t<=min(8,m+1) are certified by exact binomial sums; the maximum of (A_t-B_t)/p_0 on this finite rectangle with triangular cutoff is 7/12, at (m,t)=(2,3). Reproduce with ../sims/geometric-first-moment-agent5.py (standard Python, rational arithmetic). This finishes the all-multiplicity proof.

## 3. Improved arbitrary signed magnitude-group theorem

After canceling any equal-magnitude opposite-sign pairs (their independent differences are symmetric and can be put in V), partition the remaining coefficients into groups of m_i identical signed coefficients of magnitude a_i>0. Write T_i for the sum of all groups after group i. Define
    H_m=(2m-1)/(2m) (1/(6p_0(m))-2/3).
For every i, assume E|T_i|/(2a_i)<=H_{m_i}. In particular the following explicit sufficient test uses coefficients only:
    min(sum_{j>i} m_j a_j /2, sqrt(sum_{j>i}m_j a_j^2 /2)) <= a_i H_{m_i}.
Then both sign inequalities hold for the full sum plus arbitrary independent symmetric real noise V. Indeed E T_+=E T_-=E|T|/2, E|X|=1, Var(X)=2; the coefficient test implies the first-moment one. Induct from the empty tail, using Sections 1–2 and either orientation of each block. H_1=0 (a singleton may always be the final group), H_2=1/6, H_3=1/3, and H_m~sqrt(pi*m)/3 by Stirling. For m_i>=2, even the variance-only threshold is at least sqrt(2)/6 times a_i in tail coefficient l2 norm, compared to a_i/128 in the previous robust composition theorem. This is over 30 times larger, and the allowed threshold grows like sqrt(m_i). No limitation on the number of groups, their real scales, or their signs. The theorem includes ties. The same first-moment criterion applies to the mixed-integer certified blocks of Agent 8 by inserting their individual robust margins and maximal masses.

Without requiring arbitrary symmetric noise, an improved group test is
    E|T_i|/(2a_i) <= K_{m_i}=(m_i+1)/m_i (1/(6p_0(m_i))-2/3).
To prove this, condition on W_m: its zero atom contributes p_0 q(T), while its positive atoms lose at most p_1 sum_{j>=1}P(T_- >= ja)<=p_1 E T_-/a. Thus q(aW_m+T)>=q(W_m)-p_1 E T_-/a with p_1=m p_0/(m+1). For the opposite orientation use p_{-1}=p* and q(-W_m). The allowed ratio there is (2m-1)/(2m)(1/(6p_0)+1/3), no smaller than K_m because p_0>=1/(4m+2) (the central binomial atom is maximal and at least the average of its 2m+1 atoms). Induction proves the signed theorem. K_2=1/3, K_3=8/15. This needs no robust-score computation at all.

## 4. A separate exact all-positive superincreasing-block theorem

Suppose all groups have positive coefficients and, at every group, a_i>=sum_{j>i}m_j a_j, with any multiplicities (including singletons); no external noise. Both sign inequalities hold even at equality. To prove, use induction and A=sum of the tail coefficients, T>=-A. If a>A all strictly positive W_m atoms stay positive. At a=A>0, only W_m=1 can lose score, and only on T=-A, which has probability 2^(-k) for k tail variables. The loss is (2/3)p_1 2^(-k). For m>=2, p_1<=1/8 and q(W_m)-1/3>=1/24, paying that loss. (p_1=1/8 for m=1,2 and decreases thereafter by its consecutive ratio.) For m=1, on W_1=-1 we gain q(T-a)/2; the event all tail G>=1 has probability 2^(-k), and by memorylessness the conditional law of T-a is that of T, so gain >=2^(-k)/6, paying the loss. For negative orientation the one-sided first-moment bound gives loss <=p* E T_+/a<=p*/2, using E|T|<=A. For m=1, q(-W_1)-1/3=1/4=p*/2, and for m>=2 the margin is >=1/6>p*/2 since p*<=1/4. The empty tail is immediate. This extends the all-positive singleton superincreasing class to arbitrary repeated blocks and some adjacent ratios <2.

## Scope

These are partial advances, not a proof of the unrestricted all-signed conjecture. The separation condition still excludes some dense magnitude profiles. The exact robust negative-binomial minimum and first-moment composition are new within the repository, and the latter substantially strengthens the previously documented sufficient criterion. Priority and independent review remain pending. A next target is to obtain a robust margin for arbitrary real-coefficient blocks with controlled spread, then optimize the partition into blocks.
