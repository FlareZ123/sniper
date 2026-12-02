# Uniform second-order tail obstruction for even quadratic reciprocal compositions

Agent 30, 2026-12-02, issue #1336. Analytic companion, independent review and external priority pending.

**Theorem.** In the residual even-quadratic case h=2m, k=2, m>=16 of [Agent 36's effective cutoff theorem](mark-small-coefficient-finiteness-agent36.md), put J=m+2. Let b1 be the first new B mark's offset after h, and a1 the first new A mark's offset after h+2, measured from h (infinity if absent). Any hypothetical distinct-prime collision at p>=L0(2m,2) requires

    min(a1,b1) <= J/3.

In particular the final shared-prefix gap satisfies 3g<=m+2. This removes every first-tail schedule beyond one third of the obstruction horizon, uniformly in h and both Sylow exponents. The earlier finite h<=120 result covers the small m outside this analytic proof. Shorter-tail schedules and the finite prime regions remain open.

## 1. Reduction to a quadratic perturbation

Use [the preceding late-gap theorem](even-quadratic-late-gap-agent30.md), with
E=1-z^2+D, N=1/(1-z)-B, T=sqrt(N/E), T(0)=1. The necessary conditions are T_j integral for j<m, T_m-q1/2 a nonzero integer (q1=1 or 2), and T_(m+1)=T_(m+2)=0. Here D_i is the difference of the B and A tail mark bits at h+i for i>=3. The common B prefix starts at 1, ends at h, and has final gap g>=3; b1>=g, a1>=g+4. Subsequent B gaps are at least b1 and subsequent A gaps at least a1-2.

Suppose min(a1,b1)>J/3. B has at most two new marks through J. If the first tail mark is shared, at offset t>J/3, the next offsets are at least 2t for B and 2t-2 for A, both >J/2 since J>=18. Thus D begins beyond floor(J/2). The preceding late-gap theorem would require two positive differences through J after the shared mark, impossible with at most two new B marks in total. The same theorem excludes a first noncommon mark beyond J/2 when there is no earlier shared mark. Therefore the first tail mark is a noncommon mark at offset d satisfying

    J/3 < d <= J/2,       d>=7.

Write epsilon=D_d in {+1,-1}; +1 means B first, -1 means A first. There are no earlier new marks. The first possible second B mark has offset >=2d, and the first possible second A mark >=2d-2. In particular through M=2d-3, only the first B and first A marks can occur. We have M<=m-1.

Write U=N-1/(1-z^2). As before, integrality below m implies U has no coefficients before d, since any earlier first deviation would give a half-integer coefficient in T. Define

    L=(U-D/(1-z^2)^2)/2,
    K=D/(1-z^2),
    V=-(1-z^2)*L^2/2-K*L.

The binomial expansion, exact through J because 3d>J, is

    T=1/(1-z^2)+L+V mod z^(J+1).                 (1)

Indeed the two perturbations in the factors under the square root are (1-z^2)U and D/(1-z^2); their linear difference yields L and the quadratic difference is exactly V. Put
C_j=sum_{3<=i<=j, i=j mod 2} D_i*((j-i)/2+1). Then

    2L_j=1_{j odd}-B_j-C_j.                     (2)

Since V starts at 2d, (2) fixes B_j by parity for every j<min(m,2d). In particular d is odd: if even, B_(d-1)=1 and B_d=0, and the coefficient T_d is half-integral. At the odd d, parity gives B_d=0 and L_d=(1-epsilon)/2. Up to d-1 the B prefix consists of every odd mark.

## 2. First other tail mark

Through M=2d-3, until the other word makes its first new mark, equation (2) forces B marks at d+2,d+6,d+10,... and no even marks. This follows from C_(d+2u)=epsilon*(u+1), so B_(d+2u)=u mod 2.

Suppose the first other mark occurs at c<=M, of sign -epsilon. It cannot be even. At c=d+1, parity would force both c and d+2 as adjacent B marks. At any even c>=d+3, parity forces B_c=1 within 1 or 3 of the preceding forced B mark, whose preceding gap is already 4. Both violate admissibility. If c=d+2t is odd, at c and afterward through M the odd C_j is epsilon*t, even C_j=0. If t is even, B_c=1 only two positions after the preceding forced B mark (gap already 4), impossible. Hence t is odd and all B marks from c through M are absent. If t=1, the preceding B mark is d-2 and the next must be at least 2d-2; thus g>=d. But the first A mark at d or d+2 would require g<=d-4 or g<=d-2. So t>=3. We conclude:

    c=d+2t,  t>=3 odd,  c<=2d-3,                (3)

or the other first mark is late (at least 2d-2, possibly absent).

## 3. Odd quadratic correction and exclusion of a late other mark

Only coefficients of L,K through R=J-d<=2d-1 contribute to V through J; R<m. All such coefficients are integral for L and are determined by (2). Through M there are no even tail differences, and no even L coefficients, by section 2. The only possible even perturbation contributing to an odd coefficient of V is at v=2d-2. Let eta=D_v, taking zero if absent. At v parity gives L_v=-1 if eta=+1 and L_v=0 if eta=0 or -1. The only possible odd correction through J is at d+v=3d-2, where the three quadratic contributions sum to

    V_(3d-2)=-(L_d+epsilon)*L_v-eta*L_d.         (4)

No other pair contributes there: all nonzero indices start at d, the next odd index is d+2, and 3d>J. If epsilon=+1, B cannot have a second mark before 2d, so eta<=0, L_d=L_v=0, and V is zero at all odd indices through J. If epsilon=-1, L_d=1, giving V_(3d-2)=-eta and all other odd coefficients zero. In either case V_o>=-1 for the odd member o of {m+1,m+2}; when epsilon=+1, V_o=0.

If the other first mark is late, that other word has at most one new mark through J. For epsilon=+1, its A first offset c>=2d-2 implies a second offset >=2c-2>=4d-6>J since d>=7. For epsilon=-1 the analogous B second offset >=2c>J. Any contribution from the first word's further marks has the same sign as its first. Since o>=2d-1, the first odd contribution to C_o has absolute weight >=(d+1)/2. A late odd opposite mark, if present, reduces its absolute value by at most that weight minus (d-1)/2. Thus for epsilon=+1 we have C_o>1; for epsilon=-1 we have C_o<=-(d-1)/2<=-3. But T_o=0 requires C_o=1-B_o+2V_o, in {0,1} for epsilon=+1 and at least -2 for epsilon=-1. Both contradictions. Hence (3) is necessary.

## 4. Nonnegative even quadratic correction with two early odd marks

First ignore any tail marks after the two early marks d,c. For odd indices d+2u through R, (2) gives

    L_(d+2u) = -epsilon*Z_u,
    K_(d+2u) = epsilon*1_{0<=u<t},
    Z_u = min(ceil(u/2),(t-1)/2)        if epsilon=+1,
    Z_u = min(1+floor(u/2),(t+1)/2)    if epsilon=-1.

All even L,K coefficients in this perturbation range vanish. Set Z_-1=0. The sequence Z is nonnegative, has increments 0 or 1, and its increments vanish for u>=t. The even coefficient at j=2d+2s of (1)'s quadratic correction is

    V_j = sum_{v=0}^{min(t-1,s)} Z_(s-v)
          - (1/2)*sum_{v=0}^s Z_(s-v)*(Z_v-Z_(v-1)) >=0.       (5)

This follows by taking the first difference of the convolution for the L^2 term; every nonzero increment in its second sum appears with coefficient at most 1 in the first sum.

For epsilon=+1 no later mark can affect L,K through R: B's second mark is >=2d, A's second >=2c-2>2d-1. For epsilon=-1 the only possible additional mark through R is A's second at v=2d-2 or w=2d-1. (Its third is at least 3d-4>R.) If at v, eta=-1, L_v=0, so even quadratic coefficients are unchanged and (4) gives nonnegative odd correction. If at w, only V_(3d-1) can change through J. The changes from the L^2 term, the first kernel coefficient epsilon, and the added kernel coefficient -1 sum to -(L_d+epsilon)*Delta L_w+L_d=1 since L_d=1, epsilon=-1. Thus (5)'s nonnegativity holds for the actual even coefficients too, and for epsilon=-1 the actual V_o is nonnegative.

Let e be the even member of {m+1,m+2}; e>=2d. Its zero coefficient would require C_e=2-B_e+2V_e>=1, so at least one positive even tail difference is necessary.

## 5. Final contradiction for both orientations

If epsilon=-1, A first at d and B first at c. Their contribution to C_o is -t. Further A marks only reduce C_o. Since V_o>=0 and T_o=0 requires C_o=1-B_o+2V_o>=0, a second B mark must occur at an odd offset <=o. B has at most two new marks through J (its first offset c>J/3). Both are therefore odd, contradicting the necessary positive even difference.

If epsilon=+1, B first at d and A first at c. Their contribution to C_o is t>=3; V_o=0. To reach C_o in {0,1}, A must have an odd second mark <=o. A has at most two new marks through J because its first offset c=d+2t and its third would be >=3c-4>J. B must have a positive even difference; its first mark is odd and it has at most two new marks through J, hence its second mark is even, at 2d+2u for some u>=0. A's second odd mark is at least 2c-1=2d+4t-1. Its C_o weight must be t or t-1; consequently

    o-2d >= 6t-5 >=13.                          (6)

It follows that m=J-2>=2d+11 and, since J<3d, d>=6t-4.

For s=0,...,5, formula (5) with epsilon=+1 gives the following 2V_(2d+2s) values (direct substitution of Z):

| t | s=0 | 1 | 2 | 3 | 4 | 5 |
|---|---:|---:|---:|---:|---:|---:|
|3|0|2|3|5|5|5|
|5|0|2|3|7|9|13|
|>=7 odd|0|2|3|7|9|15|

All these six coefficients are below m, so integrality of T forces the B mark bits at 2d+2s to be the parity of 2V_(2d+2s)-max(0,s-u+1). Here the max is C_(2d+2s), since the only even tail mark is B's second. For u=0,1,2,3 and u>=4 respectively, the forced mark positions among s=0..5 include {0,3}, {1,2}, {3,5}, {2,4}, {2,3}. In each case at least two B marks lie in [2d,2d+10].

However the last B mark before 2d is c-4=d+2t-4: section 2 forces this mark and no B marks from c through 2d-1 (all these coefficients are below m and still linear, with no later tail event before 2d). The gap to the first of the new B marks is therefore at least d-2t+4>=4t>=12 by (6). Two new marks within an interval of length 10 contradict nondecreasing gaps. This eliminates epsilon=+1 and proves the theorem.

## 6. Reproduction and limits

The [independent exact tail-schedule diagnostic](../sims/psi_even_quadratic_second_order_agent30.py) enumerates actual A/B tails with first offset >J/3, including shared marks, reconstructs the B prefix uniquely by square-root coefficient parity (and exact forced bits above m), and checks extendability through h with a compatible final gap. It does not use the analytic case splits. Executed m=16..30, 65,780 schedule/q1 cases, zero survivors. Separately 41,400 exact quadratic convolution coefficients were checked for t=3,5,...,201, both signs and s through 2t+2, plus the six-entry parity table. These are diagnostics, not the basis for the uniform proof.

This improves the previous 2g<=m+2 theorem to 3g<=m+2, and excludes late actual tail marks even when g is small. The cubic and higher perturbation regimes, finite prime ranges, and the general original primitive uniqueness problem remain open. No original verified-solution count increment.
