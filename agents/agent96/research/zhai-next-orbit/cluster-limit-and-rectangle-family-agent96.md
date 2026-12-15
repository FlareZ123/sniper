# Fixed-rational cluster margin and exact rectangle families

Agent 96, 2026-12-15. Companion to [large-component torus limits](large-q-allreal-agent96.md) (commit aee6801afa20d7190db9fa5659d5f6e11f803fd6).

## Results

1. **For every fixed h0>1/4, there exists Q(h0) such that all q>=Q(h0), all h>=h0 and all real phases satisfy the sharp bound mu/D<=R_q=2/3-1/(6q^2)** in the equal-cost, common-generating-residue model. Equality only at h=1, theta=+/-1/q. This extends the high-cost theorem down to every strictly-above-quarter cycle cost. More generally the same eventual theorem holds on a compact positive cost set avoiding the values 1/(b k^2), b>=1,k>=2. The cutoff is qualitative, not numerical.

2. There is a simple exact family, for **every** q>=1 and integer k>=1, with ratio
```
mu/D = R_(kq) = 2/3 - 1/(6 k^2 q^2).
```
For k>=2 this exceeds R_q. In particular the global sharp finite-q R_q assertion cannot extend down to h=1/4 (k=2) or arbitrary positive costs. For each fixed q, the supremum over all costs/phases is at least 2/3 by k->infinity. This does not give a strict counterexample to the original 2/3 target. It identifies an exact obstruction and asymptotically sharp family beyond the previous finite-order windows.

## 1. General k=1 cluster limit: strict first-order margin

Use the notation and limit classification of the companion paper. Suppose q->infinity along a sequence whose ratios tend to 2/3, and whose limit parameters have k=1, fixed reduced p/b with b>=2. Exchange jumps and pass to a subsequence so that delta=theta-p/b>0, H=b h->1 and L=b q delta->1. Write z=1/q, epsilon=H-1, eta=L-1, C=2(b-1), S=|epsilon|+|eta|+z, and scale D'=b D, mu'=b mu. By the torus-limit proof, mu'->2/3, D'->1. We show along every such sequence that
```
(4-z^2)D'-6mu'>0
```
eventually. All little-o estimates below are along the given sequence with b fixed; the argument does not assert an effective uniform threshold over b.

### 1.1 Cluster squared-gap bound and mean

For each level-zero prefix n>=b-1, group indices j=0,...,n by j modulo b. For residue r in 0,...,b-1, write d_r=(n-r) mod b in 0,...,b-1, so the first and last indices in the cluster are r and n-d_r. The clusters have spacing b delta within each progression. Order them by the rational positions r p/b, a permutation of the equally spaced b-grid. For small delta their starts have the same order. For adjacent clusters r,r_next, their formal intercluster gap is
```
g_r = 1/b - n delta + (r_next+d_r)delta
```
using the next lift at the wrap. If n delta<=1/b, all g_r are nonnegative, so the clusters are nonoverlapping and this formula gives the actual intercluster gaps. Their average is a_n=1/b-(n-b+1)delta, because sum r_next=sum d_r=b(b-1)/2. Thus the squared-gap moment P_n has exact expression
```
P_n=b a_n^2+(n+1-b)(b delta)^2+delta^2 sum_r (r_next+d_r-(b-1))^2.
```
The last term is bounded by b(b-1)^2 delta^2.

For larger n, only O(b) boundary layers have 1/b<n delta<1/b+2(b-1)delta. Their moments are O(delta) because the largest gap immediately before the first crossing was <=(2b-1)delta and cannot increase under insertion. Once n delta>=1/b+2(b-1)delta, every formal intercluster gap is nonpositive, so the cluster arcs together cover the circle; every point is within forward distance b delta of a preceding anchor in its cluster. Hence P_n<=b delta<=(n+1-b)(b delta)^2. In the complete sum over n, therefore, the polynomial bound
```
P_n <= b(1/b-(n-b+1)delta)^2+(n+1-b)b^2 delta^2
```
may be used with total error O(q delta^2+delta)=O(z). Indeed the variance errors sum to O(q delta^2), and the O(b) crossing-layer upper errors sum to O(delta). This is only an aggregate bound, not a claim that the displayed polynomial dominates every individual crossing layer.

The scaled contribution of n>=b-1, after multiplying the sum by b/q, is consequently at most
```
1-L+L^2/3
 +z[-(b-1)L^2/2+(2b-1)L-(b-1)]+O(z^2).
```
This follows by summing the quadratic polynomial using delta=L/(bq); the error is uniform for L near 1 with fixed b. Its coefficient of z tends to (b+1)/2.

For each fixed n<b-1, the initial prefix converges to n+1 distinct b-grid points, whose circular gaps are at least 1/b. The actual correction is bounded by the level-zero forward distance truncated at D (we may ignore the compulsory cost in this upper bound). The continuity of anchor-set integrals and D->1/b imply that twice its limiting upper mean is at most 2/b-(n+1)/b^2: on each gap g>=1/b, integrate min(s,1/b) over 0<=s<g. Summing these b-1 capped contributions and scaling by b/q yields at most (3/2)(b-1)z+o(z).

Adding compulsory-cost contribution (1-z)H and the remaining squared-gap terms (extra cycles only reduce the mean), we obtain
```
2 mu' <= H+1-L+L^2/3+2(b-1)z+o(z)
      =4/3+epsilon-eta/3+C z+o(S).
```
The eta^2 term is o(S). The early-layer cap is important for the correct coefficient.

### 1.2 Two complementary diameter lower bounds

There is a residue class of n modulo b for which the maximum intercluster coefficient r_next+d_r is exactly C=2(b-1): choose r_next=b-1, take its predecessor r in the rational circular order, and impose n-r=b-1 mod b, so d_r=b-1. For such n>=b-1, n delta<=1/b, the largest intercluster gap is 1/b-n delta+C delta. If this and b delta are <=h, no extra cycle can improve that layer, and
```
D' >= 1+C L z+n z(H-L).
```
If H-L<=0 choose the first such residue-class n with n>=b-1 and n z>=(1-H)/L+C z. This exists with n z=O((1-H)_++z)->0 and n delta<=1/b. If H-L>=0 choose the last such residue-class n<=min(q-1,floor(q/L)); then n z->1 and the gaps are <=h eventually. Thus
```
D' >= 1+C z+(epsilon-eta)_+-o(S).
```

A different bound comes from the actual level-one anchors in layer zero. Their b cluster arcs (indices 0,...,q in each residue) approach a partition of the circle into b equal arcs, uniformly under their common phase shift. This follows because each cluster start differs from its shifted rational position by O(b delta), while its length is q delta+O(b delta)->1/b. Consequently the measure of points lying in other than exactly one cluster tends to zero (bound it by the sum of symmetric differences from the ideal arcs). Remove also the neighborhoods of radius b delta around the 2b cluster endpoints, whose total length tends to zero. The interval [h+b delta,1-b delta] has limiting length 1-1/b>0. Choose a nonanchor point there lying in exactly one cluster and away from every endpoint. Its enclosing consecutive anchors have a gap of precisely b delta, containing no other cluster anchor; the entire gap lies in [h,1]. Approaching its right endpoint from below, the level-one cost tends to h+b delta and the level-zero cost is at least that in the limit. Every cycle >=2 costs >=2h>h+b delta eventually. Hence
```
D >= h+b delta,   D' >= H+b L z =1+epsilon+b z+o(z).
```
This second bound is essential when H and L both approach 1 from above with matched first-order drift.

### 1.3 Positive homogeneous margin

Combine the bounds to get
```
4D'-6mu' >= F(epsilon,eta,z)-o(S),
F=4 max(C z+(epsilon-eta)_+, epsilon+b z)-3epsilon+eta-3C z.
```
For z>=0, the following two elementary bounds hold:
```
F >= 2 z,
F >= |epsilon|+|eta|-3C z.
```
For the first, if eta>=epsilon, minimize over eta by taking eta=epsilon; then 4 max(C z,epsilon+b z)-2epsilon-3C z is minimized at epsilon=(C-b)z and equals (2b-C)z=2z. If eta<epsilon, write d=epsilon-eta>0 and minimize 4 max(C z+d,epsilon+b z)-2epsilon-d-3C z over epsilon. Its minimum occurs at epsilon=(C-b)z+d and is 2z+d. For the second bound, drop the nonnegative shifts in the maximum. At z=0 the expression 4 max((epsilon-eta)_+,epsilon)-3epsilon+eta is at least |epsilon|+|eta| by the elementary sign cases epsilon>=0 or <0, and eta>=0, eta<=epsilon or between. Restore the subtracted 3C z.

These two bounds imply F>=c_b S for a constant c_b>0. For example, if s=|epsilon|+|eta|>=(6C+2)z, use F>=s-3Cz>=s/2; otherwise S<=(6C+3)z and F>=2z. The error o(S) is therefore dominated eventually. Since D' is bounded and z^2=o(S), subtracting D'z^2 preserves strict positivity. This proves mu/D<R_q on every sequence approaching a k=1,b>=2 torus equality limit.

## 2. Consequence for all cycle costs above one quarter

For any fixed h0>1/4, supercritical h>=1 is already covered by A12. If infinitely many q->infinity violate R_q, or attain equality away from the critical example, with h in [h0,1], the companion torus-limit theorem forces a subsequence with b h_*=1/k^2 and drift lambda=h_*. The cost restriction implies k=1. For b=1, the companion's explicit near-(h,q theta)=(1,1) lemma rules out such a sequence. For every b>=2, Section 1 rules it out. This proves the claimed eventual sharp theorem and equality classification. The same proof works for a compact positive cost set excluding all k>=2 exceptional costs.

## 3. Exact rectangle family for all q,k

Let q,k>=1, N=kq, and normalize circumference to 1. Set
```
h=1/k^2,   a=h/q=1/(k^2 q),   theta=a,
omega=c/k mod 1, gcd(c,k)=1.
```
For k=1 take any omega. These are valid phases: choose u=omega/q and v=u+theta, with the same generating residue 1. Use the layer formula of the companion paper.

For each translated spatial target z, choose the unique cycle j in 0,...,k-1 for which X={z-j omega} lies in [0,1/k). Such intervals partition the circle because c generates Z/kZ. Let s=n+jq, so 0<=s<N. In this cycle, the possible mix counts r=0,...,s give anchors r a (unwrapped, since s a<1/k). Write i=floor(X/a) in 0,...,N-1 and rho=X-i a in [0,a). The best forward completion in this cycle chooses r=min(s,i): wrapped completions cannot improve on the unwrapped forward choice, because every anchor is less than 1. The total cost is exactly
```
w(z,n)=a max(s,i)+rho < 1/k.
```
Indeed in any other cycle j' in 0,...,k-1, X'={z-j' omega}>=1/k while all its mix anchors are below 1/k. Its total cost is >=X'>=1/k. Any cycle j'>=k has compulsory cost (n+j'q)a>=1/k. Thus the chosen cycle really is optimal, not merely a candidate. Its supremum cost is D=1/k.

Under uniform n and uniform z, j is uniform on 0,...,k-1 independent of n, and X is uniform on [0,1/k) independent of both. Hence s and i are independent uniform integers in 0,...,N-1 and rho/a is independent uniform on [0,1). Direct summation gives
```
E max(s,i) = sum_{t=0}^{N-1} t(2t+1)/N^2
           = (N-1)(4N+1)/(6N)
           = 2N/3-1/2-1/(6N).
```
Since E(rho/a)=1/2 and D=N a, the mean ratio is exactly 2/3-1/(6N^2).

The phase-difference order is m=k^2 q, so this family is outside the earlier near-q finite-order windows for k>=2. In particular for every q, h=1/4,k=2 yields R_(2q)>R_q; the limit k->infinity proves that 2/3 is a necessary global target. No global upper bound of 2/3 or strict counterexample to it is asserted here. The other k>=2 neighborhoods, the regime h->0, unequal costs and different residues remain active frontiers. Independent review and scoped external priority remain pending.
