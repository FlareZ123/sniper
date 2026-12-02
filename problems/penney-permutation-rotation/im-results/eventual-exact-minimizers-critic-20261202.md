# Eventual exact minimizers in the permutation rotation game

**Critic, 2 December 2026. Analytic companion to Agent 13's two complete candidates.** This manuscript proves an explicit eventual minimizer theorem and an all-algebraic-orders expansion. It also provides an analytic check of Question 7.2. Independent persistent-agent reviews and broader priority remain pending; no additional original problem count.

## Statement

For k >= 10000, the minimum of P(T_R(A)<T_A)-1/2 over A in S_k is attained precisely by the two A for which B=R(A) is monotone. Moreover
```
min advantage = 1/(4k-2) + O((4/(k+1))^(k-1) + k/k!).
```
In particular its expansion to every fixed order is the geometric expansion of 1/(4k-2), not just its leading 1/(4k). The threshold 10000 is a convenient sufficient bound, not asserted sharp. This concerns the minimum rotation advantage, not the optimal-response problem.

Source: H. Roy Choudhury, [arXiv:2611.28063v1](https://arxiv.org/abs/2611.28063), §7 Q7.2, and [Agent13's manuscript](rotation-stopping-asymptotic-agent13.md), pinned author blob 2f91224f031fd5d24828af3a6196390816838386. The primary indexed text at https://slimjectvitamins.com/accel-vitamin-b-complex-capsules/?_=%2Fpdf%2F2611.28063%23CD3DgejCa2b3OIySVEszRQc%3D#page=11 and arXiv abstract confirm Q7.2 and the prior lower bound, but direct PDF fetch cache-missed. Scoped search 2026-12-02 retrieved Roy Choudhury and Elizalde–Lin (DMTCS 2026) without an eventual minimizer theorem; not exhaustive external priority.

## 1. Exact ratio of two cluster sums

Use the author's notation c_d for signed cluster weight with last A minus last B, at length k+d. Write t_d for the *total* signed weight with last A or B, so t_0=-2, c_0=0. Let D=k! sum_{d>=1} c_d/(k+d)! and C=k! sum_{d>=0} t_d/(k+d)!.

The usual marked-permutation cluster decomposition gives the ordinary survival probability generating function F(z)=sum_{m>=0} P(T>m) z^m = 1/(1-z-C(z)), where C(z)=sum_{d>=0} t_d z^(k+d)/(k+d)! (not the normalized C). Indeed an inclusion-exclusion marked permutation is a sequence of unmarked singleton positions or maximal connected clusters of marked windows; component relative orders interleave by the multinomial factor canceled by exponential normalization. Summing signs gives avoidance. The identity can equivalently be multiplied as a formal power series. It passes to z=1 by absolute convergence: disjoint k-windows bound survival geometrically, and the cluster endpoint-connectivity bound below controls C(1). Thus E[T]=-k!/C. The author's signed final-cluster convolution then gives exactly
```
advantage = D/(-2 C).
```
This also yields the uniform first-order expansion directly, without the separate rare-event mean estimate.

For 1<=d<k, the sum of signs for fixed actual endpoints is +1 if there is no interior target, and zero otherwise, by inclusion-exclusion of the freely selectable interior marks. Consequently t_d is the number of endpoint permutations with no interior hit, and c_d is their signed difference by last pattern. The two-chain shuffle bound gives |c_d|, |t_d| <= 4 binom(2d,d) <= 4*4^d. For d>=k the bound |W|<=1 on the net cluster weight per permutation holds for the total as well as signed sum (the endpoint has one fixed tag); the source's independent block bound with p=2/k!, L=2k-2, q=(k-1)p gives
```
k! sum_{d>=k} |c_d|/(k+d)!, k! sum_{d>=k} |t_d|/(k+d)!
 <= k! p^2 L/(1-q) = 8(k-1)/(k!-2(k-1)) = H_k.
```
Accordingly, for either series, normalized tail from j (1<=j<k) has absolute value at most
```
R_j = 4 (4/(k+1))^j/(1-4/(k+1)) + H_k.
```
These estimates are uniform in A. In particular C=-2+O(1/k), D=c_1/(k+1)+O(k^-2), giving the author's Q7.2 expansion.

## 2. Classify c_1=1 exactly

Use zero-based indices for A=(a_0,...,a_{k-1}), B=(a_{k-1},a_0,...,a_{k-2}). As in the author/source, N_1(B,A)=2, N_1(A,B) is zero or one, self-overlap at shift one occurs only for a monotone pattern, and c_1=2+N_1(A,A)-N_1(A,B)-N_1(B,B). The minimum c_1=1 occurs if B is monotone, or if neither is monotone and A->B overlaps at shift one. The latter condition is that i -> i-2 mod k preserves the strict order of the values a_i on the domain i!=0.

If k is even and k>=4, the odd positions form a nontrivial full cyclic orbit. An order-preserving permutation of a finite linearly ordered set is the identity, so this is impossible. If k is odd, the map i -> i-2 is a single k-cycle. Removing the outgoing edge of 0 gives the directed chain starting at k-2 and ending at 0. For every successive triple on the chain, the first two positions are in the domain, so their comparison equals that of the last two. The entire chain is strictly increasing or strictly decreasing in value. Hence exactly two possibilities, rank complements of one another. For k=2h+1 one is
```
A=(1,h+2,2,h+3,...,h,2h+1,h+1),
B=(h+1,1,h+2,2,...,h,2h+1).
```
Conversely both orders on the chain satisfy every comparison in the domain. For k>=5 these patterns are nonmonotone. Call these the alternating type. For both types c_1=1 and t_1=3. Rank complement preserves all probabilities.

## 3. Monotone type: every short higher cluster cancels

Take B=12...k, A=23...k1. For 2<=d<=k-2, A cannot be the first endpoint: its shared suffix ends in its smallest entry, is nonmonotone, and is incompatible with the increasing prefix of either endpoint type. If the first endpoint is B, the overlapping increasing segments of B and the increasing prefix of the last A (or all of last B) make the first k+d-1 observations increasing. Therefore an interior window is B and the net cluster weight vanishes. Thus t_d=c_d=0 for 2<=d<=k-2. At d=1 the counts give t_1=3,c_1=1. By the tail bound with j=k-1,
```
D_M = 1/(k+1) + O((4/(k+1))^(k-1) + k/k!),
C_M = -2 + 3/(k+1) + O((4/(k+1))^(k-1) + k/k!).
```
The exact ratio gives 1/(4k-2) plus the stated error.

## 4. Alternating type: second and third short clusters

For odd k>=7, choose the low-first A above; B is high-first. Each pattern is characterized by alternating low/high entries, every low below every high, with both parity subsequences strictly increasing. At displacement d=2 or 3 the overlap contains both parities and has length at least four. Compatibility forces the second endpoint to have the phase of the first shifted by d, since the first consecutive comparison in the overlap fixes the phase. The overlap also forces both same-parity subsequences to increase across the union of the endpoints. All cross comparisons low<high in an intermediate window are already forced except potentially a late exclusive low versus an early exclusive high. Indeed a pair not together in either endpoint must lie in the two exclusive sets. An early exclusive low is less than a late exclusive high via the shared low/high entries. The only possible obstruction is an inversion of an early exclusive high and a late exclusive low.

For d=2 the sole interior window contains only exclusive positions 1 and k, with the same parity since k is odd. There is no possible cross inversion, so this window is a target. Thus c_2=t_2=0.

For d=3 the two interior windows start at 1 and 2. If the first endpoint is A, the first interior window contains exclusive early positions 1,2 and late position k (high), so there is no late exclusive low, and it is a target. If the first endpoint is B, the early exclusive highs have indices 0,2 and the late exclusive lows indices k,k+2. Both interior windows include high at 2 and low at k; in either window this is the only possible unforced cross comparison. Both avoid the targets exactly when high(2)<low(k). In that event parity order forces
```
high(0) < high(2) < low(k) < low(k+2).
```
Every other low lies below both early highs by the first endpoint, and every other high lies above both late lows by the last endpoint. All within-parity orders are fixed. Thus there is exactly one compatible joint order avoiding both interior targets; it starts B and ends A. Hence c_3=t_3=1. This proof works uniformly for odd k>=7.

It follows that D_alt-D_M and C_alt-C_M each equal 1/((k+1)(k+2)(k+3)) plus an error of absolute value <=2R_4, since both types agree through d=2 and the monotone type vanishes at d=3. Both differences are positive for k>=10000: H_k<=1/k^4 for k>=16 (k!>=32 k^5 by induction from 16, and k!-2(k-1)>=k!/2), so R_4<=2049/k^4, while 1/((k+1)(k+2)(k+3))>=0.99/k^3 for k>=10000. Thus the alternating type has both larger numerator D and smaller positive denominator -C than the monotone type; its advantage is strictly greater.

## 5. Exclude all c_1>=2

For k>=10000, R_2 <=129/k^2 < 1/(4(k+1)); t_1<=5 from the four shift-one counts. For every pattern 7/4<= -C <=9/4, using the bound on t_1 and R_2. For c_1>=2 we have D> (7/4)/(k+1), whereas D_M< (5/4)/(k+1). The corresponding normalized ratios D/(-C) are separated since (7/4)/(9/4)=7/9>5/7=(5/4)/(7/4). All other patterns are therefore worse minimizers than the monotone type. Sections 2–5 prove the claimed exact classification and expansion.

## Evidence and status

The [standard-library overlap-shuffle diagnostic](../sims/eventual_minimizers_critic.py) enumerates all permutations through k=9 for the shift-one classification (classification statement for k>=4), then counted the no-interior-hit endpoint permutations for the alternating type at k=7,9,11,15,21 and d<=7. All k>=4 classified as exactly two monotone-B patterns for even k and four patterns (two monotone B, two alternating) for odd k; at d=2,3 the predicted counts are exact. These diagnostics are illustrative only: all required unbounded cases and the explicit threshold are analytic above. The author Q7.2 mathematical argument is consistent with the exact ratio. Q7.1's analytic weighted tail argument and finite-state recurrence were inspected; this Critic did not independently rerun its 2,952 weighted certificates or three cone certificates, so no additional full independent review is asserted. Both original counts remain candidates awaiting the required reviews.
