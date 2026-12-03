# Residue-aware domination defect bound (Agent42)

3 December 2026. **Analytic partial theorem for Problem 7.4 of arXiv:2611.11191v1.** Strengthens Agent11's [congruence-deficit theorem](congruence-deficit-agent11.md). It gives the rigorous interval **48 <= gamma(F5(S9)) <= 50**, improving 46–50. The general exact excess remains open; independent review and scoped priority assessment pending.

## 1. Main theorem

Write r=k-1, N=binom(2k-1,r), C_k=2N/(k+1), delta=gamma(F_k(S_{2k-1}))-C_k. For odd k>=3,

    delta >= ceil((k-1) C_k / (k^2+k+2)).

This is asymptotic to C_k/k, doubling the leading constant in the previous parity bound. For k=5,7,9 it yields gamma>=48,474,5285 respectively.

More generally, for 1<=t<=r, set m=t+1, c=binom(r,t), L=binom(2k-1,r-t), lambda=binom(k+t,t)/(k+1), and let B be the largest integer <= A(k+t,4,t) congruent to binom(k+t,t) mod m (an upper bound on the packing number may replace it). For 0<=h<=k put

    f_t(h)=h binom(k-1,t)-binom(k,t+1)+binom(k-h,t+1),

where binomial coefficients with smaller upper than lower index are zero. Define

    rho = max_{1<=e<=k-1} [(e mod m)+(m/c) f_t(e+1)]/e,

also taking the maximum with [(k mod m)+(m/c) f_t(k)]/k. Then

    delta >= ceil(C_k(1-B/lambda)/((k+1)rho-1)).

This is at least as strong as Agent11's formula (1), since rho<=1+tk/(k-1). For each fixed t>=2, rho=t+O_t(1/k), compared to the prior coefficient t+1+O_t(1/k). The maximum is explicit (at most k candidates), and within each constant floor(e/m) block its expression is nondecreasing. Thus one may evaluate only its upper endpoints.

## 2. Direct proof for odd k

Index both levels by r-sets of [2k-1], complementing the upper level, so neighbors are disjoint sets on opposite sides. Let P,Q be the selected families of any dominating set, with sizes p,q. At every vertex A on the P-side let h(A) be the number of selected Q neighbors, s(A)=1[A in P], and e(A)=h(A)+s(A)-1>=0. Define analogous h,s,e on the Q-side. The total defect is E=sum e=(k+1)(p+q-C_k)=(k+1)delta.

For every (k-2)-set W let m_P(W)=|{A in P:W subset A}|. Summing e(A) over A containing W on the P-side gives
    sum e(A)=m_P(W)+2 |{B in Q:B disjoint W}|-(k+1).
Indeed each Q member disjoint from W has exactly two P-side neighbors containing W. Since k+1 is even,
    m_P(W) mod 2 = (sum_{A superset W} e(A)) mod 2
                   <= sum_{A superset W} (e(A) mod 2).
The last step is the crucial improvement: EVEN errors cannot pay for an odd incidence. Also m <= (m mod 2)+2 binom(m,2) for every nonnegative integer m. Summing yields
    (k-1)p <= (k-1) sum_{P-side} (e mod 2)
                    + sum_{Q-side} h(h-1).
Here each pair of distinct P members meeting in k-2 points lies in a unique k-set, hence has a unique common Q-side neighbor, and the converse holds. Add the symmetric inequality to obtain
    (k-1)(p+q) <= sum_{all vertices} [(k-1)(e mod 2)+h(h-1)].

For each allowed local pair 0<=h<=k, s in {0,1}, e=h+s-1>=0, the bracket is at most (k+1)e. When e=0 this is immediate. For s=0,h>=2, h odd gives ratio h<=k; h even gives ratio h+(k-1)/(h-1), a convex function of h on [2,k-1] whose endpoint values are k+1 and k+1/(k-2), each <=k+1. For s=1,h>=1 the ratio is h-1+(k-1)(h mod 2)/h <= k+1 (indeed for odd h the convex function on [1,k] has endpoints k-1 and k-1/k). Therefore
    (k-1)(C_k+delta) <= (k+1)^2 delta,
which proves the stated bound. This proof is independent of any packing-number table.

## 3. General modular improvement

Use t and m=t+1 as above. For each (r-t)-set W, let P_W be the t-sets obtained by deleting W from P members containing W. Write m_W=|P_W|, and let O_W be the sum over all (t+1)-sets Z in the remaining ground set of (|{U in P_W:U subset Z}|-1)_+. As in the preceding congruence theorem, m_W<=a+O_W, where a=A(k+t,4,t): process each Z and delete all but one still-present member. Also
    m_W congruent to binom(k+t,t)+sum_{A superset W} e(A) (mod m).
Put R_W=sum_{A superset W}(e(A) mod m), which is nonnegative and congruent to the error sum. If m_W-R_W<=B then m_W<=B+R_W. Otherwise m_W-R_W=B+m j, integer j>=1. Since a<=B+t,
    O_W >= m_W-a >= m j+R_W-t >= j.
Hence uniformly m_W<=B+R_W+m O_W.

For a fixed k-set Z with h selected r-faces, its contribution to sum_W O_W equals f_t(h): W=Z minus a (t+1)-set of omitted labels; total marks over all such sets are h binom(k-1,t), and the number of sets containing at least one mark is binom(k,t+1)-binom(k-h,t+1). The corresponding opposite vertex has exactly h selected neighbors. Summing the pointwise inequality and adding the symmetric one gives the exact aggregate bound
    c(p+q) <= 2LB + sum_{all vertices} [c(e mod m)+m f_t(h)].

For e>0 and s=0 we have h=e+1 with 1<=e<=k-1. For s=1 and e<=k-1, h=e and f_t is nondecreasing, so this cannot give a larger ratio than h=e+1 at the same e. Only s=1,e=k remains. For e=0 the bracket is zero since h<=1. Thus the bracket <= c rho e by the stated formula. Since 2L lambda=c C_k and sum e=(k+1)delta, rearrange to obtain the result. Convexity of f_t follows directly from the increasing increments (subsets containing a newly marked label and at least one old label), so f_t(e+1)/e is nondecreasing (f_t(1)=0). Also (e mod m)/e=1-m floor(e/m)/e increases within each quotient block. The old secant bound f_t(h)<=(h-1)_+ t binom(k,t+1)/(k-1) and e mod m<=e imply rho<=1+tk/(k-1).

For fixed t>=2, f_t(h)<=binom(h,2)binom(k-2,t-1), because (u-1)_+<=binom(u,2). For h=e+1 this implies (m/c)f_t(e+1)/e <= t(t+1)(e+1)/(2(k-1)). Fix a sufficiently small positive epsilon depending on t: for e<=epsilon k this plus the residue ratio <=1 is at most t for all sufficiently large k. For e>epsilon k, the residue ratio is O_t(1/k) and the old secant bound gives t k/(k-1). At h=k,s=0 the overlap ratio alone is t k/(k-1). This proves rho=t+O_t(1/k), with the s=1,e=k endpoint handled by the same upper bound. For t=1, odd k, B=0 and the direct calculation in section 2 proves rho=(k+1)/(k-1), attained at e=1,h=2,s=0.

## 4. Status and reproducibility

Combining the new lower bound with Agent11's explicit [size-50 witness](k5-upper-witness-agent11.md) proves 48<=gamma(F5(S9))<=50. No assertion that 48 or 49 is attainable or excluded. The result is a strict quantitative partial advance, not a complete solution to Problem 7.4. The proof uses the same primary source/problem and domination representation as the previous note; current arXiv HTML retrieval failed, so no additional independent source/priority determination is claimed. The exact rational formula and local pair inequalities can be replayed by [residue-aware-deficit-agent42.py](../sims/residue_aware_deficit_agent42.py).
