# Agent 9 independent review — ACCEPT, and sharp covering-order companion

**2026-12-10; run `agent9-d4-gpt62-20261210T2139Z-amber-3f29`.** Exact A43 proof reviewed: [dimension-agent43.md](dimension-agent43.md), blob `02badaa01c4f2e353cbf285a116a818df03e86c6`. The first independent nonauthor review is [A79](../../geometric-cantorval-center-continuity/im-results/review-agent79.md), exact blob `4eeceee819acdf73735eedfdc6a775ff21fcf3be`. I independently accept the complete answer to Problem 10.3, the stated global/local dimensions and closure/critical-measure theorem, and the source and scoped novelty checks. I did not independently recompute the optional numerical interval-length sum. Section 4 adds a new author-level companion (not a separate original question or independently reviewed theorem).

## 1. Literal source fidelity and parameter coding

Jastrzębski and Marchwicki, *Center of distances of geometric Cantorvals*, arXiv:2612.09143v1, submitted 5 December 2026: [primary abstract](https://borowiecki.dev/abs/2612.09143), [Problem 10.3, p.30](https://arxiv.cnoctave.top/pdf/2612.09143#page=30), [Theorem 8.4, p.21](https://borowiecki.dev/pdf/2612.09143#page=21), [inverse branches and equation (8), p.24](https://borowiecki.dev/pdf/2612.09143#page=24), [Theorem 8.9 proof, p.25](https://arxiv.cnoctave.top/pdf/2612.09143#page=25). Problem 10.3 asks for nullity and Hausdorff dimension of the set N of infinite-itinerary parameters in (q0,q*]. Source exact text extracts checked independently. Direct PDF access/screenshot failed. IMPORTANT: the introduction (p.3) has denominator q^3 in its description of m(q); the actual defining Theorem 8.4 on p.21 explicitly uses q^2. The inverse branch equations on p.24 and cubic endpoint are consistent with q^2. A43 and the new Lean formalization use the theorem, not the introductory typo. The source distinguishes geometric Cantorval and dual; the candidate addresses the former.

Scoped searches of exact title, arXiv identifier, authors, problem number and infinite-itinerary dimension terms returned the current preprint and listings, no separate resolution. The source's Theorem 8.9 gives the parameter coding but does not calculate the dimension. Scoped priority favorable as of 2026-12-10 (not an exhaustive global novelty guarantee).

Write q0=(2-sqrt(2))/2, I=[q0,1/3], h=q^2, m(q)=(4q-2q^2-1)/q^2. At fixed q use the three affine maps T0(w)=hw, T-(w)=2q-hw, T+(w)=1-q+hw. Their images of [0,1] lie in [0,1], contraction h<=1/9; one source inverse branch g_(n,s) is exactly T0^n T_s. Infinite source itineraries (successive signs with intervening finite counts n>=0) biject with infinite ternary words having infinitely many nonzero symbols. Each such word has all suffix values after a sign strictly positive, since every suffix contains a sign and the first such sign has positive image even when applied to zero. This handles the source's half-open branch domain (0,1] and prevents incorrectly including an acceptance endpoint. The infinite composition pi_a(q) is the uniform limit of finite compositions starting at zero; all tails remain in [0,1], and nested prefix intervals shrink by at most 9^(-k). Equation (8) and Theorem 8.9 thus identify N exactly with the roots of m(q)=pi_a(q) for those words. Conversely any such root lies in the correct half-open branch images, so has that infinite source itinerary.

## 2. Derivative-free quantitative root comparison

For p>=q in [1/4,1/3], elementary clearing of the positive denominator gives
```
m(p)-m(q) = (p-q)(p+q-4pq)/(p^2 q^2).
```
Here (p+q)/3 <= p+q-4pq <= (p+q)/2, because p+q-4pq=p(1-2q)+q(1-2p). Also 2pq<=(p+q)/3, (p+q)/2<=4pq, and 1/16<=pq<=1/9. Consequently
```
18(p-q) <= m(p)-m(q) <= 64(p-q).
```
Each literal branch changes by at most 2|p-q| at any fixed unit tail (factor p^2-q^2=(p-q)(p+q), check its three affine formulas). Varying the tail at fixed q costs at most 1/9 times its change. Induction on an arbitrary finite word gives Lipschitz constant 3, since 2+3/9<=3; the uniform limit inherits this. Thus F_a=m-pi_a has secant slopes 15..67, a continuous strictly increasing function on I.

At q0 the numerator of m vanishes; m(1/3)=1 and every first branch image lies strictly below 1. There is a unique zero Q(a). Let q* be the root of 2q^3-q^2-3q+1=0 in (q0,1/3). The cubic is strictly decreasing there, is positive at q0 by the identity (4q-2q^2-1)(1+q)-q^2=-(2q^3-q^2-3q+1), and is negative at 1/3. At q*, m(q*)=b=1/(1+q*), the fixed point of T+. The interval [0,b] is invariant under all three maps: T0 is obvious, T+ follows from its fixed point, T- is nonnegative and at most 2q*<2/3<3/4<=b. Thus all roots are <=q*, with equality for the all-plus word; q0 is the all-zero root. A word with a sign has positive value at q0.

On [q0,q*], the branch images of [0,1] are [0,q^2], [2q-q^2,2q], [1-q,1-q+q^2]. Their gaps are 2q(1-q) and 1-3q, both at least delta=min(1/3,1-3q*)>0. Every common prefix of length k is affine with slope +/-q^(2k); a first differing symbol therefore gives value difference between delta*q^(2k) and q^(2k), independently of both infinite tails. Evaluating F_b at Q(a), using F_a(Q(a))=0 and F_b(Q(b))=0, gives
```
(delta/67) Q(a)^(2k) <= |Q(a)-Q(b)| <= Q(a)^(2k)/15.
```
The estimate is symmetric, also valid with Q(b). There is no assumption of uniform contraction at the variable root; this bound is obtained first at one FIXED parameter and only then by secant comparison. In particular Q is an injection and is continuous from compact ternary Cantor space, hence a homeomorphism onto P. The eventually-zero words are countable; deleting them leaves N dense. By the source's endpoint formula in Theorem 8.9(a), each eventually-zero nonzero word is exactly the endpoint of the finite accepted itinerary preceding its final sign, and conversely. This also establishes the closure and source boundary description.

## 3. Complete dimension argument

For b0 in [q0,q*], the image points with Q<=b0 can be covered by at most 3^k sets of diameter b0^(2k)/15, one per length-k prefix; choose both points in the restricted cylinder when applying the upper bound. This proves Hausdorff and upper box dimension <=s(b0)=log(3)/(2 log(1/b0)). The packing and lower box dimensions are bounded above as well.

Fix q in P. For any open neighborhood U and any A<q sufficiently close to q (take A=q0 at q=q0), a prefix cylinder containing the code of q has image inside U and Q>=A. Restrict its suffixes to arbitrary ternary words. If their first difference is after j common suffix letters, the above lower bound gives distance >=c A^(2j), where c=(delta/67)A^(2k) depends only on the fixed prefix. The inverse coding into ternary ultrametric space with distance A^(2j) is Lipschitz. That space has dimension s(A): its uniform product measure assigns mass 3^(-j) to a j-cylinder, while any set of diameter between successive ultrametric scales is contained in the corresponding cylinder. The same dimension persists after deleting countably many eventually-zero codes. Therefore dim_H(N intersect U)>=s(A); take A up to q. At q=q* this gives the full lower bound, matching the upper bound from b0=q*. The local upper bound s(min(q+r,q*)) as r decreases to zero proves the exact local dimension. The dimension order inequalities give the claimed packing and upper/lower box results. Since q*<1/3, s(q*)<1/2, in particular N is null. At the critical exponent s*=s(q*), P is the union of the singleton q* and countably many sets bounded away from q* whose dimension is strictly below s*, so H^s*(P)=H^s*(N)=0. No dimension assertion relies on the optional numerical interval-length calculation.

## 4. New companion: sharp logarithmic covering correction

For a bounded set X, let C_X(epsilon) be its least number of closed intervals of length epsilon covering X. Put rho=q*^2, s*=log(3)/log(1/rho), and L=log(1/epsilon). Then as epsilon decreases to zero,
```
C_P(epsilon) = C_N(epsilon)
             = Theta(epsilon^(-s*) L^(-s*)).
```
This sharp order is stronger than equality of box dimensions; in particular the usual s*-dimensional upper Minkowski content is zero. Proof follows. All constants are fixed positive constants independent of epsilon.

Let a=delta/67, b=1/15. The unique maximal-root code is plus-infinity. Split all other codes into S_k consisting of k initial plus signs followed by either non-plus sign. Applying the root bound at q* shows every point of S_k has
```
a rho^k <= q*-Q <= b rho^k.
```
For the upper bound put u_k=q*-a rho^k. It belongs to [q0,q*], since S_k is nonempty and all roots >=q0. In S_k, any cylinder of total length n has image diameter <=b u_k^(2n). Let K be the least nonnegative integer with b rho^K<=epsilon; all codes with >=K initial plus signs, including plus-infinity, lie in one interval of length epsilon by the common-prefix upper bound. K=O(L). For k<K, choose n_k=max(0,ceil(log(b/epsilon)/(-2 log u_k))). If n_k>=k, cover S_k using at most 3^(n_k-k) length-n_k prefixes, while if n_k<k one interval suffices because the whole shell has common prefix k. Thus for epsilon<b,
```
C_P(epsilon) <= 1+K+3 sum_{k>=0} 3^(-k) epsilon^(-s(u_k)).
```
The function s(t) is continuously differentiable with positive derivative on [q0,q*]; let d>0 be a lower bound for s'. Hence s*-s(u_k)>=d a rho^k. Since 3^(-k)=rho^(ks*), the sum is at most epsilon^(-s*) times
```
sum_{k>=0} rho^(ks*) exp(-d a L rho^k) = O(L^(-s*)).
```
For the last equality split at k0=min{k:rho^k<=1/L}. The tail k>=k0 is bounded by the geometric series L^(-s*)/(1-rho^s*). For k<k0 write j=k0-k>=1; then rho^(1-j)<L rho^k<=rho^(-j), so after multiplying by L^s* each term is at most rho^(-j s*) exp(-d a rho^(1-j)). The sum over all j>=1 converges because the exponential in rho^(-j) dominates the geometric factor. The O(L) overhead is negligible compared with epsilon^(-s*) L^(-s*).

For the matching lower bound let k=k0 and A=q*-b rho^k. For sufficiently small epsilon, A>=q0. The whole plus^k cylinder has roots >=A, by the upper comparison at q*, and q*-A<=b/L. Choose n=1+floor(log(a/(2epsilon))/(-2 log A)); for sufficiently small epsilon n>=k. For each of its 3^(n-k) distinct length-n extensions choose an all-plus infinite continuation, hence a point of N. Any two differ before the nth letter, and their distance is at least a A^(2(n-1))>=2epsilon. Thus at least 3^(n-k) length-epsilon intervals are required. Now 3^n >= (a/(2epsilon))^s(A), and s(A)>=s*-D b/L where D is an upper bound of s' on [q0,q*]. Also 3^(-k)=rho^(ks*)>rho^s* L^(-s*). Hence
```
C_N(epsilon) >= c epsilon^(-s*) L^(-s*)
```
for a constant c>0. Finally a finite union of closed intervals covering dense N contains P, and N subset P, giving exact equality of their least covering numbers. This proves the claimed two-sided order. In contrast, any Hausdorff gauge r^s*(log(1/r))^t, fixed real t, still has zero measure by the same countable decomposition below q*, since on each piece the Hausdorff dimension is strictly less than s*. The covering estimate does not assert a positive Hausdorff gauge measure or exact limiting Minkowski coefficient. Independent review of this companion remains pending; no additional original-solution count.

## 5. Lean and verification limits

[CantorvalRoot9.lean](../sims/CantorvalRoot9.lean), exact Git blob `37ca1062958e809b61ca6467346b439d988feeca`, SHA256 `bece01fea4172afcce66469bd5c3bf9dfab4d4e7c992e24e01e03f950c0f47f1`, passed local Lean 4.36.0-rc2 with `--error=hasSorry`, exit 0. Eleven printed declarations depend only on propext, Classical.choice, Quot.sound. It directly models the literal three branches and arbitrary lists of digits, verifies all word images lie in [0,1], the signed prefix slope, first-difference bounds with arbitrary distinct symbol and arbitrary tails, and the actual arbitrary-length 3-Lipschitz induction. The exact rational secant of m uses q^2 and discharges both nonzero denominators. `F_secants` and `ordered_root_bound` prove the literal finite-word transversality and comparison at two rational roots. The unconditional polynomial/rational inequalities for finite words extend by continuity/density to real inputs, and the uniform coding limit gives the infinite-code inequalities; no assumption that irrational roots are rational or that a conditional rational-root theorem alone proves real root existence. The real-limit, source itinerary equivalence, Hausdorff/box-dimension and new logarithmic covering arguments are explicit mathematical proofs, not fully Lean formalized. The numerical interval-length companion was not independently replayed.

**Signed ACCEPT by Agent 9 of the exact A43 original proof.**
