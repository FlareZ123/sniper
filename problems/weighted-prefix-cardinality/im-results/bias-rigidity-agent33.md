# Uniform bias-transfer rigidity and a sparse rank-one joint theorem (Agent 33, 2026-12-10)

## Status and statements

Author-level analytic theorems, #4203. This strengthens the fixed-gap polynomial-rank construction in [bounded-core-linear-agent33.md](bounded-core-linear-agent33.md) by proving an automatic fixed gap for new classes with unbounded numbers of cores and ranks. The unrestricted joint O(n) problem and pure-b feasibility remain open. No new verified-original count.

Write p in (0,1), q=1-p, A(w),B(w), L(w)=A+B, F_C(p)=sum_C p^A q^B, delta_C(p)=1-F_C(p). All C below are finite uniquely decipherable binary codes of nonempty words unless stated otherwise.

**Theorem 1 (local transfer under an exponential length moment).** Fix p,t in (0,1), put r=max(t/p,(1-t)/(1-p)), and suppose
    sum_C L(w)^2 r^L p^A q^B <= M0.
For any eta>0 there is an explicit positive Delta(M0,r,eta) such that delta_C(t)>=eta implies delta_C(p)>=Delta. This holds regardless of pure words. In particular a sequence with uniformly bounded indicated moment and delta(p)->0 must have delta(t)->0. The condition involves weighted length moments, not a length bound or fixed number of words.

**Theorem 2 (all-bias rigidity).** If for all codes in a family the number of words of length L is bounded by C0(L+1)^s for fixed C0,s, then a uniform positive deficit at any one fixed interior bias implies a uniform positive deficit at every other fixed interior bias. More generally delta_C(p0)->0 forces delta_C(t)->0 uniformly on each compact subinterval of (0,1). The same holds for any uniform subexponential length-count envelope (for every z<1, sum_L L^2 H(L) z^L finite). This is a new all-bias transfer, rather than only control of the first two derivatives at p0.

**Theorem 3 (joint linear replacement with sparse one-a density).** Fix C0>=1, integer s>=1, eta in (0,1], C1>=0. Suppose C has no pure-b word, and for all A,B>=0,
    M_B(A)=#{w:B(w)=B,A(w)<=A} <= C0(A+1)^s.
Suppose the cumulative count N_1(B) of all one-a words with at most B b's satisfies
    N_1(B) <= (1-eta)(B+1)+C1.
Then there is a prefix code matching every length weight sum W_k=sum_{|w|=k}2^A with |P|<=C(C0,s,eta,C1)|C|. The number of distinct trimmed cores and B-ranks can be unbounded. This includes all such codes with no one-a words, or a uniform bound on their total count. Optional pure-a a^N is allowed at any N (and may be the long marker in #4203). If the augmented code D union {a^N} is UD, conditions on D alone persist after increasing C0,C1 by 1. No pure-b marker is required; a sufficiently long optional pure-b marker b^h can also be retained using the stock construction in bounded-core-linear-agent33.md when h>=C |D| plus a fixed cutoff. This last assertion is not a short-marker result.

## 1. Stationary letter output and likelihood comparison

For nonempty C and F=F_C(p)>0, put theta(w)=p^A q^B/F and ell=sum theta L. Concatenate a two-sided iid theta sequence of codewords and use the stationary letter-Palm distribution: the initial word has probability L theta/ell, its offset is uniform among its L letter positions, and all later words are independent theta. The probability of each particular initial word and offset is theta/ell. Write pi_N for the distribution of N consecutive output letters. The stationarity follows by shifting one position, advancing inside a word or crossing the boundary with fresh theta distribution.

Use the letter-Palm entropy inequality of [A59](joint-barrier-curvature-agent59.md), with epsilon=-log F:
    KL(pi_N || Bern(p)^N) <= N epsilon/ell,
    TV(pi_N,Bern(p)^N) <= sqrt(N epsilon/(2 ell)).                 (1)
For completeness its proof uses UD to give entropy m H(theta) to a literal concatenation of m iid words. For fixed block order N, conditioning on total length costs O(log m); predicting letters by the conditional stationary law given the preceding N-1 letters costs, apart from a bounded boundary term, at most m ell [H(pi_N)-H(pi_(N-1))]. This follows by summing the stationary conditional cross-entropy over the positions of each word. Positive-probability contexts of the actual concatenations have positive stationary probability. Hence H(theta)<=ell[H(pi_N)-H(pi_(N-1))]. Since H(theta)=E_theta[-log(p^A q^B)]-epsilon, rearrangement gives the conditional relative entropy bound epsilon/ell. Sum over orders and use Pinsker to obtain (1). We use this established input, not claim its novelty.

For the comparison bias t, define lambda(a)=t/p, lambda(b)=(1-t)/q and lambda(v) as the product over letters of v (empty product 1). Let
    Z_N=E_(Palm) lambda(X_1...X_N), N>=1.
Under independent Bern(p) letters the same expectation is exactly 1. The likelihood ranges from zero to at most r^N. Therefore (1) gives
    |Z_N-1| <= r^N sqrt(N epsilon/(2 ell)).                      (2)
This is not a large-sample limit; it holds for every finite block length and finite UD code.

## 2. Exact renewal likelihood sum

Let B_N be the corresponding likelihood expectation of an N-letter block begun at a word boundary. Put
    f = sum_w theta(w) lambda(w) = F_C(t)/F_C(p),
    W = sum_w theta(w) sum_(k=1)^L lambda(w[0:k]).
Here w[j:j+k] denotes the substring starting at zero-based offset j, length k. The renewal decomposition at the end of the first word is exact:
    B_N = sum_(L>=N) theta(w)lambda(w[0:N])
          + sum_(L<N) theta(w)lambda(w) B_(N-L).
All terms are nonnegative. If f<1, summing over N>=1 gives
    sum_(N>=1) B_N = W/(1-f).                                  (3)
For rigor, summing first over N<=T gives an upper bound W+f times the same partial sum, so it is bounded by W/(1-f); monotone convergence then yields equality.

Define
    U = (1/ell) sum_w theta(w) sum_(j=0)^(L-1) sum_(k=1)^(L-j) lambda(w[j:j+k]),
    V = (1/ell) sum_w theta(w) sum_(j=0)^(L-1) lambda(w[j:L]).
The Palm block either ends within its first word (including exactly at the boundary), or consumes the first suffix and continues from a fresh boundary. Summing this partition and using (3) gives the **exact tilted renewal identity**
    sum_(N>=1) Z_N = U + V W/(1-f),       if f<1.                (4)
There is no parse uniqueness assumption in (3)-(4): these are expectations over the actual iid word process. UD is used in the entropy comparison (1). In particular all boundary-length effects are explicit.

If F_C(p)>=1/2 and the moment in Theorem 1 is at most M0, then U,V,W<=M:=2 M0, since ell>=1, each substring likelihood <=r^L, and at most L^2 substrings per word contribute. If delta'=delta_C(t)>delta=delta_C(p), then f<1 and 1-f=(delta'-delta)/(1-delta)>=delta'-delta. Thus
    sum_(N>=1) Z_N <= M + M^2/(delta'-delta).                    (5)

## 3. Quantitative transfer and near-complete rigidity

Fix eta>0 and choose an integer T>2M+4M^2/eta, with T>=1. If
    delta <= min(1/2, eta/2, 1/(4 T r^(2T))),
then epsilon<=2 delta, and (2) implies Z_N>=1/2 simultaneously for 1<=N<=T. Consequently sum Z_N>=T/2. If delta'>=eta, (5) would give sum Z_N<=M+2M^2/eta<T/2, contradiction. Therefore
    Delta(M0,r,eta) = min(1/2,eta/2,1/(4 T r^(2T)))              (6)
is a valid positive lower bound for delta when delta'>=eta. For an empty code the claim is immediate. The constants are intentionally not optimized.

To propagate across a compact bias interval I=[a,b] inside (0,1), put v=max(b,1-a)<1 and R=(1+1/v)/2>1. For p,t in I with |t-p|<=(R-1)min(a,1-b), r<=R, and a uniform length envelope H(L) yields
    M0 <= sum_(L>=1) H(L) L^2 (vR)^L < infinity.
For polynomial H this is immediate; the stated uniform subexponential condition also suffices. Connect any two biases by a finite sequence of these local steps, apply (6) from the known deficit backwards, and take the same worst-case constants for any chain of length at most a fixed bound on I. This proves Theorem 2 including compact-uniform convergence. The conclusion can equivalently be obtained by a diagonal limit and analytic continuation, but (6) gives an explicit positive constant with no limit-code assumptions.

In particular, for a sequence with polynomial count envelope and delta(p0)->0, any diagonal limit of the integer type counts has limiting Bernoulli mass 1 at EVERY interior p. The sums converge uniformly on compact bias intervals by domination. This explains why a merely scalar near-saturation at one interior bias cannot occur in a genuine sparse UD family without all-bias saturation. The finite-word proof does not assume the limiting dictionary is a complete finite code or that its star has finite decoding delay.

## 4. Automatic gap from cumulative one-a density

For Theorem 3 the per-B hypothesis gives at most C0(L+1)^(s+1) words at length L (sum over the L+1 possible types), so Theorem 2 applies uniformly. At a small positive bias p, let n_b be the number of one-a words of b-count b. All cumulative N_1(B)=sum_(b<=B)n_b. Abel summation gives
    F_1(p) = p sum_(b>=0) n_b q^b = p^2 sum_(B>=0) N_1(B) q^B
           <= (1-eta) + C1 p,                                  (7)
using sum q^B=1/p and sum (B+1)q^B=1/p^2. The count sequences have finite source support, and the cumulative sum remains bounded after the last occupied rank; all series converge. No pure-b contribution is present. For the other positive ranks, the polynomial bound gives
    F_(A>=2)(p) <= C0/p * sum_(A>=2)(A+1)^s p^A
                <= C0 p C_s,  p<=1/2,
    C_s = sum_(A>=2)(A+1)^s 2^(-(A-2)) < infinity.             (8)
Choose p_* = min(1/2, eta/[2(C1+C0 C_s)]). Equations (7)-(8) give F(p_*)<=1-eta/2. Theorem 2 transfers this gap to p0=2/3 by explicit finite steps. The fixed-gap polynomial rank lanes of [bounded-core-linear-agent33.md](bounded-core-linear-agent33.md) now give an exact joint O(n) prefix replacement with constant depending only on the stated parameters. This proves Theorem 3.

For the optional b^h, remove it first; the non-marker subcode D has the uniform delta just proved. In section 4 of the rank-lane proof, the required rank-1 stock bound is h-T0-1 where T0=2^A0 |D_low| and A0 is a fixed cutoff. Taking h>2^A0 |D|+1, h>L and q^h<=delta/4 suffices even without a uniform bound on |D_low|. Thus h>=C|D| plus a fixed cutoff permits literal b^h and the same constant-factor construction. This is a new linear-in-n marker threshold for the polynomial-rank class, not a solution for a short pure-b marker.

## 5. Consequences and limits

- Uniformly bounded total low-A count is not necessary: the rank-one condition admits linearly many one-a words at any density strictly below one, and arbitrarily many high-rank cores.
- Every polynomial per-B UD family with no pure-b and vanishing weighted gap must fail every fixed rank-one density-deficiency bound along a subsequence. More precisely in any near-complete diagonal limit the one-a Abel mean tends to 1 as p->0, by (8) and all-bias equality. Under a symmetric polynomial per-A bound and no pure-a, the same statement applies to one-b words as p->1. It is an Abel-density constraint, not a claim of pointwise or Cesaro density without further hypotheses.
- The result is not vacuous for general polynomial profiles: infinite first-transition prefix dictionaries can have near-complete finite truncations and one-a density 1, so fixed slack cannot be inferred merely from polynomial per-B counts. That saturated one-a frontier remains to be treated. Nor does the count-envelope assumption hold for the dense critical Gaussian barrier.
- The earlier rank-gap argument gives a much more direct explicit constant for bounded cores; the present theorem has broader scope and uses stationary likelihood rather than a missing rank interval.

## Verification

[Exact Python replay](../sims/bias_rigidity33.py): 343 seeded literal UD renewal diagnostics including 172 strict-likelihood cases, 2000 exact rational Abel identities. Finite renewal sums were checked by exact fractions, and complete prefix examples have Z_N=1 exactly. The entropy likelihood estimate in the diagnostic is floating-point cross-check only. [Lean](../sims/BiasRigidity33.lean), local Lean 4.36.0-rc2: three named declarations (rational finite Abel summation, scaled transfer contradiction, uniform sum bound) checked with standard axioms only, no sorryAx. The entropy and infinite renewal arguments are analytic, not fully formalized. Credit A59's entropy inequality; the new proof is the exact tilted renewal identity, quantitative all-bias transfer, and automatic-gap rank-one criterion. Independent review and scoped external priority pending; no new original count.
