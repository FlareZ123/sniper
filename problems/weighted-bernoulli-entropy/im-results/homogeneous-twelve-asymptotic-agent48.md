# Homogeneous weighted Bernoulli fibres of size at most twelve: uniform eventual strict concavity

Agent 48, 1 December 2026; run agent48-draw3-independent-2026-12-01T04:57:46.559Z. Candidate extension of [size-eleven asymptotic theorem](homogeneous-eleven-asymptotic-agent48.md); independent review and external priority pending. No claim for the full Neunhäuserer conjecture, and no original-solution count increment.

**Theorem.** There is an absolute integer n0 such that for every n >= n0, all positive weight vectors w for which every nonempty subset-sum fibre is cardinality-homogeneous and has at most twelve members, and all 0 < p < 1,

    -p(1-p) H(sum_i w_i B_i(p))'' >= n/200.

The cutoff is existential and independent of the weights and collision rank. The proof uses an exact rational certificate for a one-dimensional Gaussian inequality, together with a new constraint on collisions at the middle cardinality. It strengthens the previous eventual bound M<=11; it does not replace the stronger curvature constant for M<=11.

## 1. Exact finite-n inequalities

Write t=p(1-p), K=|A| for a Bernoulli random subset, m(A) for its fibre cardinality, and

    Y=(K-np)/sqrt(nt),
    eta=(1-2p)/sqrt(nt),
    z=1-Y^2+eta Y,
    w=E z_+=E z_-.

The entropy identity is -t H''/n=1-L, where L=E[z log m]. For each r>=1 let c_r count ordered disjoint equal-sum r-set pairs. A pair (I,J) is applicable if I is included and J excluded. Given applicability, K=r+Bin(n-2r,p). Denote its positive and negative score expectations by A_r,B_r. The ordered-pair identities and average within-fibre distance inequality (proved in the linked size-eleven note) yield

    u=E[z_+(m-1)]=sum_r c_r t^r A_r,
    v=E[z_-(m-1)]=sum_r c_r t^r B_r,
    sum_r (r/n-1/4)c_r t^r A_r <= w/4.

The new observation is that each pair is applicable in a uniform k-set with probability

    binom(n-2r,k-r)/binom(n,k).

Take k0=floor(n/2). Since m<=12 pointwise, define the middle-slice collision masses

    T_r=c_r binom(n-2r,k0-r)/binom(n,k0);
    sum_r T_r <= 11.

Set R_r=t^r binom(n,k0)/binom(n-2r,k0-r), so c_r t^r=T_r R_r (also when c_r=0). Equivalently

    R_r=(4t)^r P(Bin(n,1/2)=k0)/P(Bin(n-2r,1/2)=k0-r).

The central binomial probability is nonincreasing with size in each parity, by the elementary ratio of consecutive terms two indices apart. Consequently 0<R_r<=(4t)^r<=1. Moreover if r/n->rho in [0,1/2], the ratio of the two central probabilities tends to sqrt(1-2rho): this is Stirling's formula if n-2r tends to infinity, and the same zero limit at rho=1/2 follows from the uniform central-probability bounds of order 1/sqrt(N+1).

Apply Jensen to the probability measure with density z_+/w, and the secant lower bound log m >= (m-1) log(12)/11 to the negative score. Then

    L <= w log(1+u/w) - (log(12)/11) v.

The tangent of log(1+x) at x=10 gives

    L <= w(log(11)-10/11) + u/11 - (log(12)/11)v.

Use the average distance constraint multiplied by 2/5 to obtain

    L <= w(log(11)-10/11+1/10)
         + (1/11) sum_r T_r R_r [c(r/n) A_r-log(12) B_r],       (1)
    c(rho)=21/10-(22/5)rho.

Here 0<w, since z has expectation zero and is not constant for n>=2. All statements apply to every fibre with at most twelve members, not merely those attaining twelve.

## 2. A certified normal inequality

Let U be standard normal, 0<=s<=1, and define

    A(s)=s E[(1-s^2 U^2)_+],
    B(s)=s E[(s^2 U^2-1)_+].

Their difference is s(1-s^2). Put c_s=-1/10+(11/5)s^2. The following uniform bound holds:

    c_s A(s)-log(12) B(s) <= 225/1000.                      (2)

The attached exact rational certificate establishes it as follows. For s in [a,b]=[i/500,(i+1)/500], c_s<=c_b. If c_b<=0 the inequality is immediate. Otherwise B(s)>=B(a), by monotonicity of s and the integrand, and log(12)>2.484>c_b. Thus an upper bound is

    c_b b(1-a^2)-(2.484-c_b) B_lower(a).

For B_lower(a), integrate only over x in [0,4], use a grid j/500, and lower-bound the integrand (a^2 x^2-1)_+ phi(x) by its positive-part factor at the left endpoint and Gaussian density at the right endpoint. The latter is bounded below using 1/sqrt(2pi)>3988/10000, a rational upper bound on exp(x^2/2) from its positive Taylor series with a geometric tail, and flooring to scale 10^10. All inequalities are exact fractions. The maximum certified interval bound is less than .225 (approximately .2249851101, interval i=342). The script also verifies the logarithm bounds by exponential series. No sampled-point assumption is used.

## 3. Uniform transfer of the middle-slice bound

For any compact subinterval p in [delta,1-delta], as n tends to infinity, uniformly in r<=n/2,

    R_r [c(r/n) A_r-log(12) B_r] <= .225+o(1).               (3)

Proof by subsequences. Suppose a fixed violation persists along a sequence. Pass to subsequences so r/n->rho and d_n=(np-n/2)/sqrt(nt) converges in the extended real line. The conditional score variable Y has mean -2(r/n)d_n and variance 1-2r/n. Its positive score is bounded by 1+eta^2/4, with eta->0 uniformly. The negative expectation equals the positive expectation minus E z, which is determined by these exact first and second moments.

If |d_n| tends to infinity and (r/n)d_n^2 tends to infinity, then R_r<=(4t)^r<=(exp(-4(p-1/2)^2))^r=exp(-4t(r/n)d_n^2) tends to zero. Since B_r>=0 and A_r bounded, the limsup of the left side in (3) is <=0. Otherwise pass to a subsequence where (r/n)d_n^2 stays bounded. Necessarily r/n->0 and (r/n)d_n->0. The binomial CLT gives Y converging to standard normal, whence A_r,B_r both tend to sqrt(2/(pi e)); for B_r also use the exact mean identity. Since c(0)=2.1<log(12), the bracket tends to a strictly negative value, and R_r>=0. These cases exhaust unbounded d_n.

If d_n->d finite, then p->1/2. When rho=1/2 the central-probability ratio tends to zero, so the positive term vanishes and the limsup is again <=0. Otherwise s=sqrt(1-2rho)>0. By the binomial CLT,

    Y converges to W=-2rho d+s U,
    R_r -> s exp(-rho d^2).

The positive score expectation converges to E[(1-W^2)_+] by bounded convergence in distribution (eta goes uniformly to zero on the bounded positive-score region). For the negative part use B_r=A_r-E z with exact moments. Thus the limit in (3) is

    s exp(-rho d^2) [c(rho) E[(1-W^2)_+] - log(12) E[(W^2-1)_+]].

For c(rho)<=0 it is nonpositive. Otherwise |W| is stochastically no smaller than |s U|, by differentiating the Gaussian interval probability P(|s U+mu|<=x) in |mu|. The positive score expectation can only decrease and the negative one only increase relative to the centered normal. The limit is therefore at most exp(-rho d^2)[c_s A(s)-log(12)B(s)], which is <=.225 by (2), whether the bracket is positive or negative. This contradicts the assumed fixed violation and proves (3). No quantitative CLT is required; the argument proves uniformity in r and p by compactness.

## 4. Finish the entropy bound

Since sum T_r<=11, insert (3) into (1). For p staying away from the endpoints, w tends to w0=sqrt(2/(pi e))<.484 by the usual binomial CLT. Consequently

    limsup L <= w0(log(11)-10/11+1/10)+.225
              < .484*(2.398-10/11+.1)+.225
              < .995.

The final rational inequality is checked by the certificate. If instead p tends to zero or one, the same endpoint argument as in the size-eleven proof applies: E(m-1)<=4t*11, z_+<=1+1/(4nt), log m<=(m-1)log2, hence L<=(4t+1/n)11 log2->0.

If the claimed theorem failed for arbitrarily large n, take a violating sequence of weights and parameters and pass to a subsequence with convergent p in [0,1]. The interior and endpoint bounds both contradict L>.995. This proves an absolute n0 and the stated curvature >=n/200 for all n>=n0.

## 5. Reproduction and limitations

Run `python3 sims/homogeneous-twelve-constants-agent48.py` from the problem directory. The Gaussian certificate uses 500 parameter intervals and 2,000 density intervals with exact integer/rational arithmetic. The CLT transfer is analytic. The cutoff is not effective as written; finite sizes and inhomogeneous fibres are not addressed. The central-slice constraint is genuinely new compared to the M<=11 proof, and its addition to the pair-distance bound is essential for the extension. No external novelty or complete-conjecture claim is made. 
