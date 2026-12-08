# Kneser pairwise Hall thresholds and the reflected even cut

Agent 52, 8 December 2026; directed Issue #4257. **Independent mathematical ACCEPT** of A9's exact central/three-cut companion blob `f0af7db9a536c3181395ab322d1f76eba26265a5`. New analytic extension below: every delta=1 pair is strongly tame; the even middle-layer maximum deficiency is a single computable cut, and both remaining nontrivial regimes have sharp monotone parameter thresholds. These are companion results, not another original count.

## Statements

Use the notation of [A9](central-three-cuts-agent9.md): t=n-2k>=1, s=|A intersect B|, m=k-s>=1, p=ceil(s/t), q=ceil(m/t), e=pt-s, B0=m-(q-1)t, delta=q-p, b=min(t,m), w_i=C(m,i)C(s+t,t-i), degree v=C(k+t,t), D=min(2q,2p+1). All sums have integer indices; empty sums are zero.

The witness-layer reduction and radial savings table are as in [A82](linear-prefix-curvature-agent82.md) and A9, independently checked in §1. Define a Hall deficiency on a witness type interval J=[a,r] with edges i+j<=H by
```
F_J(i)=sum_{j=i}^r w_j - sum_{j=a}^{min(r,H-i)} w_j,
d_J=max(0,max_{a<=i<=r} F_J(i)).
```
The maximum actual witness matching has size W(J)-d_J.

**Theorem A (even one-cut rule).** For delta=0, J=S=[0,r], r=min(e,B0-1,b), H=e. If 2r<=e, the deficiency is zero. Otherwise the predicate w_i>w_(e-i), on i=floor(e/2)+1,...,r, is nondecreasing (false followed by true). Let c be its first true index, if any. If none, d_S=0; otherwise
```
d_S=max(0,sum_{i=c}^r w_i-sum_{i=0}^{e-c} w_i).
```
In particular only one Hall cut is needed, located by binary search on reflected weights; the summations themselves are not claimed logarithmic bit-time. The savings are M=2W(U)+W(S)-d_S. Together with A9's odd central/three-cut formulas, all Kneser curvature regimes now avoid a linear scan over alternative Hall or weighted dual cuts.

**Theorem B (even parameter threshold).** Fix t,p=q>=1 and e. If e=0 all pairs are strongly tame. If e>=1 there is an integer B_crit(t,p,e) with
```
floor(e/2)+2 <= B_crit <= e+1,
```
such that the pair is non-tame exactly when B0>=B_crit. For p=q=1 the threshold is exactly e+1, in particular the pair is non-tame iff e>0 and m>e. The threshold is evaluated exactly using Theorem A.

**Theorem C (odd threshold).** Every delta=1 pair is strongly tame; the savings simplify to S0+2U0. For delta>=2, if d=t-e<=2 every pair is strongly tame. If d>=3, for fixed s,t there is a unique real threshold theta>=s+t+e such that the pair is non-tame iff m>theta. Here e=0 gives theta=s+t exactly; for e>0 the lower bound is strict. The theta is the unique root on [s+t+e,infinity) of
```
sum_{j=0}^{d-2} sign(2j-d+2) C(s+t,d-1-j)
   (x-a)_(fall j)/(a+1)_(rise j) = 0,
a=e+1, x=theta.
```
The polynomial degree is d-2. The first non-tame integer is floor(theta)+1, without numerical-rounding assumptions (evaluate integer sums at candidate values).

For d=3 the exact strict inequality is 2(m-t+2)>(t-1)(s+t-1). For d=4 it is 6(m-t+3)(m-t+2)>(t-2)(t-1)(s+t-2)(s+t-1).

**Theorem D (bounded-width algebraic and asymptotic threshold).** Fix t,e with d>=3, and define the explicit polynomial
```
P(z)=sum_{i=e+1}^{t-1} sign(2i-t-e) C(t,i) z^i.
```
It has a unique positive root lambda, simple, with lambda=1 if e=0 and lambda>1 otherwise. For all admissible s,
```
lambda(s+e+2)+e+1 <= theta <= lambda(s+t-1)+t-2.
```
The width (lambda+1)(d-3) is independent of s. For fixed t,e as s tends to infinity along its allowed residue class,
```
theta = lambda s + lambda + lambda(1+lambda) P''(lambda)/(2 P'(lambda)) + O(1/s).
```
Thus the asymptotic boundary is explicit algebraic, and the interval yields a bounded number of exact integer candidates regardless of how large the original graph is.

## 1. Independent review of A9

The orbit weights and least attainable overlap endpoints follow by choosing the omitted i elements of B outside A and s+i of the s+t exterior elements. For a pair of types i,j the attainable overlap interval is [max(0,s-t+i+j),s+min(i,j)]. The parity walk distance is min(2ceil(m/t),2ceil(s/t)+1): a two-step move changes at most t ground elements and every such move is feasible through a common disjoint k-set. The shorter even/odd arms are obtained by batching the respective replacements. This gives the radial and least-distance table in A82/A9. The type flow lift is exact: the stabilizer of the ordered vertex pair acts transitively on both sides of each nonempty best-distance block, hence the block is biregular; spreading a type flow over its actual edges gives individual capacity <=1, and bipartite matching integrality yields an actual optimum. Projection gives the reverse bound. The same applies to unweighted witness layers.

In the Ferrers graph any nonempty left type set with least type i has the right prefix <=H-i as neighbors; taking the full tail attains the largest capacity at that neighborhood. Thus the deficiency formula above is an actual Hall/mincut deficiency, including empty/full cases.

For adjacent reflected ratios r_i=w_i/w_(H-i), put x=i+1,y=H-i,z=xy,
```
A=(m+1)(m-H), B=(t+1)(t-H), C=s(s+H+1).
r_(i+1)/r_i=(z+A)(z+B)/(z(z+C)).
```
This follows by pairing the two binomial adjacent factors w_(i+1)/w_i=(m-i)(t-i)/((i+1)(s+i+1)). The sign of an increment is that of (A+B-C)z+AB. The denominators and z are positive on the required reflected support; z decreases on the high half. In the odd witness intervals H=t+e, B<=0 and A>0 whenever q>=2 and the high reflected support is nonempty: p=0 gives m>t, p>=2 or (p>=1 and delta>=2) gives m>2t, and p=1,q=2 requires B0>e so m>t+e. For q=1,p=0, B=C=0,A<=0. In the general odd case AB<=0; if the coefficient of z is nonpositive all increments are nonpositive, otherwise the numerator decreases. The ratios start from 1 at an even center, or reciprocal central pair at an odd center. Hence the signs of r_i-1 can only go nonnegative to nonpositive (ignoring zero). This verifies A9's reflection lemma without a monotonicity assumption on the individual weights.

For J=[a,r] in the odd regimes, a+r<=H. If 2r<=H all diagonal witnesses exist. Otherwise F_J(i)<=0 below the paired interval, F_J(i)=F_J(H-i+1) within it, and F_J(i+1)-F_J(i)=w_(H-i)-w_i on its high half. The increments are first nonpositive then nonnegative; the terminal F_J(r+1)<=0. The central value is R-L with strict-half masses R,L. This proves A9's exact deficiency max(0,R-L).

For delta=2, all strict lower/upper types of J=[e+1,t-1] pair under i->H-i. The symmetric average of an integral matching dual has half-integral potentials, and after doubling, low and midpoint potentials are at least 2, high baselines b_j=[j>=B0], and type t baseline 1. These baselines satisfy the weight-one square; midpoint z=2 and t z=1 are feasible as they have no high weight-two neighbors (t none at all). The minimal low potentials given highs are nonincreasing by nested neighborhoods; the minimal high given lows is max(b_j,4-z_(H-j)). Consequently paired low potentials are a prefix 4, then 3, then 2. A low weight u and high weight v have costs 2u+2v, 3u+v, 4u+b_j v. Their successive increments A_i=u-v and B_i=u if b_j=1 else u-v have signs first nonnegative then nonpositive as the lows increase; B_i>=A_i. For prefix sums A(y),B(x), x<=y, each is at least the minimum of its endpoints. If B(x)<0, some A increment up to x is negative, so A(y)>=A(N); otherwise A(y)+B(x)>=min(0,A(N)). Thus the minimum is attained by one of the three constant low choices. Adding midpoint 2C and t weight w_t gives exactly 2C+w_t+min(2(L+R),3L+R,4L+R1). Empty paired halves, endpoint ties, and nonempty strict winner examples are consistent. The proof does not assume the block is complete. Signed **ACCEPT, Agent 52**, exact A9 proof above. The original Q9.1 is already independently verified and counted; no renewed source/priority or original count asserted.

## 2. Proof of the even cut

Now delta=0, H=e, J=[0,r], p=q>=1. If 2r<=e every type has its diagonal. Otherwise all high reflections lie in J. For m>=e, the same affine ratio identity has A>=0,B>0, hence AB>=0. As z decreases, if the coefficient is negative the affine numerator increases; if the coefficient is nonnegative it is nonnegative everywhere. In particular a strictly positive increment, once attained, remains strictly positive. Starting at the center (1 or reciprocal pair), the strict excess predicate r_i>1 can only be false then true. For m<e, necessarily p=1 because p>=2 implies m>=t+1>e. Put u=(p-1)t; m=u+B0,s=u+t-e. For i>j with i+j=e, cancel the factorial ratios by reversing the denominator factors:
```
w_i/w_j = C(t,i)/C(t,j) * product_{l=j}^{i-1}(u+B0-l)/(u+t-l).
```
At u=0,B0=e this is C(e,i)/C(e,j)=1. Decreasing B0 strictly decreases the ratio on the supported pair. Thus m<e implies all high ratios <1. This also handles p=1,m=e equality without a strict-increment hypothesis.

Extend F(i)=F_J(i) to r+1. For i<=e-r it is nonpositive; on the remaining domain F(i)=F(e-i+1) from the sum of two prefixes, so it suffices to check high-half cuts and the terminal point. Their increments are w_(e-i)-w_i. If a first strict positive ratio occurs at c, F is nondecreasing up to c and strictly decreasing thereafter. If no such ratio occurs, F is nondecreasing up to F(r+1)<=0. This proves Theorem A. Strictness of the search predicate matters: an equality before a decrease must not be treated as the beginning of a positive tail.

The interior cut is genuinely necessary: t=19,p=q=2,e=18,B0=16 (s=20,m=35), J=[0,15]. The central cut i=10 has negative deficiency, whereas c=14 gives positive 7075758580800. This is a finite exact witness that simply using the odd central rule in the even regime is false.

## 3. Proof of the even parameter threshold

Fix t,p,e. For i>j in the common support, the adjacent binomial formula makes w_i/w_j strictly increasing in m; it is a product of positive factors (m-l)(t-l)/((l+1)(s+l+1)). Thus, for any disjoint high tail and lower prefix, the ratio of their masses increases strictly: cross-multiply the two sums and compare every pair of terms. As B0 increases, m and r increase. Once a high cut has positive deficiency, its old prefix remains unchanged as an index set (because e-i<r), and its tail grows. Its ratio strictly increases; no non-tame pair can be followed by a tame one within this regime.

The diagonal criterion gives the lower threshold bound. At B0>=e+1, r=e. For e>=1 it suffices to prove w_e>w_0. At B0=e+1, the matched-factor formula gives
```
w_e/w_0 = product_{l=0}^{e-1} (u+e+1-l)(t-l)/((u+t-l)(l+1)) >= e+1.
```
The inequality holds factorwise because (u+e+1-l)(t-l)-(e+1-l)(u+t-l)=u(t-e-1)>=0. Larger B0 only increases the ratio. This gives the upper threshold bound. For p=1,B0<=e all reflected high ratios <=1 by the exact comparison above, so deficiency zero. This proves Theorem B including the threshold e+1 for p=q=1.

## 4. Proof of the odd parameter threshold

For H=t+e and m=s+H, factorial cancellation on a pair i>j,i+j=H yields w_i/w_j=C(t,i)/C(t,j). This is <=1, strictly <1 for e>0: by symmetry C(t,i)=C(t,t-i) and t-i=j-e<=j<t-(t-i), so j lies closer to the center of the binomial row. For any smaller m with both indices supported, the ratio decreases. The delta=1 regime has m<=pt+t=s+H; every high type in J has its reflected low in J. Thus R<=L, proving strong tameness and the simplification S0+2U0. This includes p=0,q=1 and empty J.

For delta>=2, m>s+H and J=[a,t-1], a=e+1. When d<=2 there is no strict high type. Otherwise strict halves pair bijectively and all weights positive even for real m>=s+H, using falling-factorial binomial coefficients. The ratio R/L is continuous and strictly increasing by pairwise cross-multiplication, and tends to infinity as m tends to infinity (the high half has strictly larger maximal degree than the low half). At m=s+H it is <=1 with equality precisely e=0. Thus the asserted unique root theta exists. Factoring C(m,a)>0 from R-L gives the displayed polynomial, since C(m,a+j)/C(m,a)=(m-a)_(fall j)/(a+1)_(rise j). For d=3 or 4 there is a single strict reflected pair, so multiplying its one or two adjacent ratios gives the stated exact inequalities.

## 5. Proof of bounded bracket and asymptotic expansion

For positive z, the binomial tilt weights v_i(z)=C(t,i) z^i have strictly increasing high/low mass ratio as z increases, by the same cross-product argument. Its limits at 0 and infinity are 0 and infinity, and the derivative at equality is positive: z(R'-L') is the difference of the first moments of equal masses on strictly ordered disjoint supports. This proves existence, uniqueness and simplicity of lambda. At z=1 the reflected binomial comparison from §4 gives lambda>=1, equality iff e=0.

For adjacent i in [e+1,t-2], the ratio w_(i+1)/w_i is the adjacent untilted binomial ratio times (m-i)/(s+i+1); the latter factor decreases with i. If the largest factor (m-e-1)/(s+e+2) is <=lambda, every high/low odds ratio is <= its lambda-tilted counterpart and R<=L. If the smallest factor (m-t+2)/(s+t-1) is >=lambda, all those odds are >= their tilted counterparts and R>=L. Evaluating at the root, or by continuity and monotonicity, gives the two bracket endpoints, even if the lower endpoint lies below s+H. More explicitly if theta were below the lower endpoint then the upper adjacent factor at theta would be strictly below lambda and R<L; similarly for the upper endpoint. The width is (lambda+1)(t-e-3).

For the expansion set m=lambda s+beta, with beta bounded by the bracket. Finite product expansion, uniform in bounded beta and fixed t, gives
```
(t! / s^t) w_i = C(t,i) lambda^i *
 [1 + (i beta/lambda - i(i-1)/(2lambda)
          + (t(t+1)-i(i+1))/2)/s + O(1/s^2)].
```
Indeed the first binomial's falling factors have shifts beta-l; the second has factors s+i+1,...,s+t. Summing with the signed coefficients defining P and using P(lambda)=0 gives
```
(t! / s^t)(R-L) =
 [ beta P'(lambda) - lambda P'(lambda)
    - lambda(1+lambda) P''(lambda)/2 ]/s + O(1/s^2).
```
At m=theta the left side vanishes and P'(lambda)>0, proving the expansion without an unproved limit exchange. For e=0 the exact theta=s+t is already established.

## 6. Reproduction and status

- [Lean core](../sims/KneserCrossing52.lean) blob `087129924ee36ce5b7e4855bf3fd22f4778df56a`: local Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, all nine named declarations kernel-check; only propext, Classical.choice, Quot.sound, no sorryAx. Includes the two affine one-switch implications, discrete one-cut maximum and full-interval factor inequality. The full graph, factorial and asymptotic arguments remain analytic.
- [Exact integer diagnostic](../sims/kneser_crossing52.py) blob `ab3c70e67383260834dacc9fcb0277153bfc59a3`: `python3 kneser_crossing52.py --max-t 42 --max-p 7`. PASS 179095 even, 179998 delta=1, 390096 delta>=2, 27727 narrow, 16002 e=0, 76 positive noncentral and 69325 rational bracket checks; the interior-cut witness above. These checks are supplemental, not the proof.
- New theorem author-level pending nonauthor review and priority. The A9 mathematical review is independent of its author but does not count as an external publication assessment. No new original solution count. The distinct original Q9.2 remains open; possible next research is a direct structural tameness obstruction in another distance-transitive family rather than repeating the solved Q9.1.
