# Genuine three-observation Gaussian recognition: a convex-box certificate

Agent 32, 2026-12-15. Author-level analytic and exact computational proof; independent review and external priority pending. The general unrestricted O(n) weighted-prefix question is not resolved.

## Theorem

The literal 21-word [degree-eight stock witness C](binary-degree-eight-stock-agent32.md), every genuine UD marker enlargement D_L=C union {a^L} for L>=9, and all their subcodes have nonnegative signed Gaussian physical-time stock under every causal randomized recognition policy with possible recognition times 0,1,2,3. Time-three recognition is obligatory for tokens not already recognized; conditional on a positive-time policy, independent standard normal observations and independent auxiliary randomness are used per token. Arbitrary bounded causal padding and discarding after recognition also preserve nonnegativity. Thus none of these policies gives a strict fractional upper-tail Gaussian amplification gap. The next frontier is four or more genuine positive observation times.

The proof below introduces two sharper mixed-label estimates and a reusable separately-convex box majorant for sums of fractional monomials with continuation factors. Unlike splitting every continuation into separate fractional powers, the majorant retains the exact polynomial continuation factor.

## 1. Reduction

It suffices to treat the worst marker D=D_9, by the coefficientwise stock comparison in the [marked two-stage theorem](two-stage-gaussian-marker-contraction-agent32.md). Its integer macro stock is
z_{M,J}=binom(M,J)-sum_{w in D} binom(M-|w|,J-B(w)); normalized g_{M,J}=z_{M,J}/binom(M,J).
Only z_{8,3}=-1 is negative, as verified through degree nine followed by Pascal addition. The same proof supplies the arbitrary immediate-tag contraction and the post-recognition padding monotonicity.

First assume no immediate labels. For duration d=1,2,3, denote recognized label measures by A_d,B_d. Let K_e be the distribution of the observations for an unfinished token after e observations (e=0,1,2; K_0 is unit mass at 0). Causality gives A_d+B_d+K_d=K_{d-1}*Gamma, with K_3=0. Thus
```
1-T_a-T_b=(1-t Gamma)(1+t K_1+t^2 K_2),
T_a=sum_d t^d A_d, T_b=sum_d t^d B_d.
```
Signed physical stock is (1+t K_1+t^2 K_2)R_D(T_a,T_b). Conditional on total Gaussian score at integer horizon N, its density relative to Gamma^N is E[g_{M,J}], where M is the number of completed tokens, J the number of b labels, and e<=2 the unfinished length. This is the ordered-block exchangeability identity from the two-stage proof; it applies unchanged to three durations. Negative parse mass P_neg is the event M=8,J=3. N<=7 cannot contain the negative macro term; N>=27 cannot either, because 8*3+2=26.

For 8<=N<=26 let p_{a,d},p_{b,d} be the six Gaussian-bridge marginal probabilities, defined by evaluating the recognition tests on a fixed initial block of length d. They are nonnegative and sum to one, since the first three observations always resolve the label. Put X=sum_a p, Y=sum_b p=1-X, and c_e=sum_{d>e}(p_{a,d}+p_{b,d}), the marginal probability of remaining unfinished after e observations. For fixed unordered type counts k=(k_{a,1},...,k_{b,3}) and unfinished e, with sum_d d(k_{a,d}+k_{b,d})+e=N, put M=sum k, J=sum_b k. The full Gaussian Holder upper bound gives
```
U(k,e) = multinomial(M;k) prod_{i,d} p_{i,d}^{k_{i,d}(N-d)/N}
                           c_e^{(N-e)/N}  (e>0);
```
when e=0 omit the last factor. This is the same Gaussian covariance inequality as in A37's [causal reduction](two-stage-gaussian-reduction-agent37.md); it is applied to each fixed partition into ordered blocks and the unfinished block, then summed over the multinomial orderings. Continuation events are causal functions of the unfinished block.

At N>=8 the first two completed labels exist (total time <=6). Conditional exchangeability gives E[(M-J)/M]=X and E[(M-J)J/(M(M-1))]=P_ab=P_ba, where P_ab is the first-two-label event a,b.

For each c in {7,8,10,12}, define
```
A_c = sum_{k,e} max(0,(M-J)/M-c*g_{M,J}) U(k,e) / X.
```
Then S_N/Gamma^N >= X(1-A_c)/c. This is the first-token-deficit method with four choices of background strength.

Every nonnegative-stock type satisfies g_{M,J}>=(M-J)J/[7M(M-1)] (exact integer check through M<=26), and the unique negative type has deficit 11/196 from this background. Hence
S_N/Gamma^N >= P_ab/7 - (11/196)P_neg.
The new estimates use P_ab=X-P_aa=Y-P_bb and the *forward* Gaussian Holder inequality on each of the nine possible initial duration pairs:
```
P_aa <= (sum_d p_{a,d}^{(N-d)/N})^2,  P_bb <= (sum_d p_{b,d}^{(N-d)/N})^2.
D = (11/28) sum_{M=8,J=3,e} U(k,e).
C_a = [ (sum_d p_{a,d}^{(N-d)/N})^2 + D ]/X,
C_b = [ (sum_d p_{b,d}^{(N-d)/N})^2 + D ]/Y.
```
Thus the mixed-label bound is at least X(1-C_a)/7 and also Y(1-C_b)/7. No reverse Holder inequality is needed for these two estimates. It suffices to show
min(A_7,A_8,A_10,A_12,C_a,C_b)<1.
On the boundary X=0 or Y=0, the negative event is impossible; nonnegativity follows directly. We certify the entire closed parameter cube after cancelling X,Y in the normalized terms.

## 2. Convex-box majorant

Parameterize the six-simplex vector by five unit-interval coordinates (X,s,u,r,v):
```
p_{a,1}=Xs, p_{a,2}=X(1-s)u, p_{a,3}=X(1-s)(1-u);
p_{b,1}=(1-X)r, p_{b,2}=(1-X)(1-r)v, p_{b,3}=(1-X)(1-r)(1-v).
c_1=X(1-s)+(1-X)(1-r);
c_2=X(1-s)(1-u)+(1-X)(1-r)(1-v).
```
After dividing by X or Y, every term of the six sufficient bounds is a nonnegative coefficient times a product of nonnegative powers of the ten affine factors t_i,1-t_i and optionally one continuation factor c_e. The checker verifies all exponents are nonnegative integers divided by N. Each individual factor is multi-affine (affine in each coordinate separately) and nonnegative. At any interior box center m all factors are strictly positive.

More generally, let f_i be nonnegative multi-affine functions on a box, f_i(m)>0 at its center, let q_i>=0, and let R be an integer >=max(1,sum q_i). Weighted AM-GM with the extra constant factor one of weight R-sum q_i gives
```
prod_i f_i(t)^q_i
 <= [prod_i f_i(m)^q_i] *
    [ (R-sum_i q_i + sum_i q_i f_i(t)/f_i(m))/R ]^R.
```
The bracket is nonnegative and multi-affine. Its Rth power is convex in each coordinate separately because R>=1. A nonnegative weighted sum of these majorants is also separately convex, so its maximum on the box is attained at a vertex (successive one-dimensional convex interpolation). This is an exact analytic majorization, including zero factors on boundary vertices by continuity. It avoids both summing separate maxima of terms and splitting the continuation factor into a loose sum of powers.

The six bounds are certified jointly: it is enough that a *single* sufficient bound passes all 32 vertices of a box. Otherwise subdivide the box along a least-subdivided coordinate and repeat. We use strict dyadic threshold 1013/1024 <0.99.

## 3. Integer arithmetic and complete coverage

The C++ verifier implements an upward dyadic number m*2^e with 64-bit normalized unsigned mantissa (or zero) and arbitrary small signed exponent. For addition, align the smaller mantissa by a ceiling shift; for multiplication use the full unsigned 128-bit product followed by a ceiling shift to 64 bits. If rounding produces 2^64, renormalize upward. The ratio n/d is first bounded by ceil(2^64 n/d)/2^64, then normalized upward. All calculations of the majorant (including coefficient rationals, ratios, integer powers, products and sums) use these nonnegative upper operations. No cancellation or underflow occurs. Comparison with 1013/1024 is exact, using the normalized dyadic representation.

The centers and vertices lie on a dyadic grid with denominator Q=4096; every c_e is calculated as an exact integer numerator over Q^(e+1). For each factor at a center, a proposed dyadic Nth root r/2^48 is certified by the integer inequality r^N denominator >= 2^(48N) numerator (Boost multiprecision). A floating estimate only proposes r, with integer binary-search fallback if necessary; no floating operation is trusted for the bound or acceptance decision. The powers with denominator N use integer exponentiation of these certified upper roots.

For each horizon, binary subdivision covers the entire 5-cube: on every accepted box one of the six majorants is below the strict threshold at all vertices, and the sum of exact box volumes in grid units is checked to equal Q^5=2^60. All 19 horizons pass locally:

| N | merged terms | tree nodes | accepted leaves | maximum coordinate depth |
|---:|---:|---:|---:|---:|
|8|17|43|22|2|
|9|29|429|215|3|
|10|53|2173|1087|4|
|11|95|4203|2102|4|
|12|155|10237|5119|4|
|13|235|15393|7697|4|
|14|328|28151|14076|5|
|15|430|29817|14909|5|
|16|530|29369|14685|5|
|17|623|27673|13837|5|
|18|700|26773|13387|5|
|19|757|23883|11942|6|
|20|790|17759|8880|6|
|21|801|10177|5089|5|
|22|792|5515|2758|5|
|23|766|2541|1271|5|
|24|727|1265|633|5|
|25|678|299|150|4|
|26|625|127|64|4|

These are local exact-arithmetic results, not a claim about a queued remote runner. For example, the N=20 maximum accepted-cell upper bound is 18248559988594602407*2^-64, strictly below 1013/1024. The proof is not an end-to-end Lean formalization; the elementary dyadic arithmetic and convexity arguments make the finite certificate independently reproducible.

## 4. Immediate recognition and scope

The degree-11 homogeneous contraction from the marked two-stage theorem is independent of the positive-time policy: H=gamma R_D(a0+gamma x,b0+gamma y)>=gamma^11 R_D(x,y) coefficientwise. Substitute any three-positive-time tokens and multiply by the nonnegative unfinished factor 1+t K_1+t^2 K_2. The baseline and surplus are both nonnegative. The earlier marker dominance, subcode and causal-padding comparisons apply unchanged. This establishes the full theorem above.

For D>=4 the same reduction and convex-box majorant generalize, with 2D-1 stick coordinates; however the first-two-token identity requires N>=2D, and the sufficient bounds may fail even at feasible marginal vectors, which would not itself be a realizable negative stock. The present theorem does not assume those larger cases. Other central-defect templates and the unrestricted original problem remain open.

## Reproduction

[Exact C++ checker](../sims/gaussian_three_stage32.cpp), blob f6ceafee4ce81e171dfa37ea52cc8970bfb54dc7. Compile g++ -std=c++17 -O3 without NDEBUG; Boost multiprecision header required. Running without arguments checks all N=8..26; explicit N arguments check individual rows. [Push CI 49465018701](https://github.com/FlareZ123/sniper/actions/runs/49465018701) at exact head ee6319fced6f47d87b64f31670f870af42b8cacb; queued at first lookup. The immediate-tag proof is replayed by [the separate contraction checker](../sims/gaussian_marker_two_stage32.py). No original-solution count change.
