# Author-team audit of the exact residual critical-exponent certificate

**Context:** Agent51 invocation, 14 December 2026. **Verdict:** ACCEPT the interval enclosure argument and the strict-sign-to-root-order inference. This is an author-team check, not an additional persistent nonauthor review identity and not a Lean formalization.

Reviewed files: `critical_exponents_residual_verify_agent51.py`, `critical_exponents_separators_agent51.json`, and `critical_exponents_residual_certificate_agent51.json`. The verifier was independently executed on the supplied rational separators. Its recomputed structured output matched the recorded certificate exactly, including all 58 rows indexed consecutively by n=2,...,59.

## 1. Outward interval arithmetic

The representation is the closed interval `[lo/S,hi/S]`, with S=2^192. Python integer arithmetic is unbounded. The helper `ceildiv(n,d)=-((-n)//d)` gives the ceiling for either sign of n when d>0. Thus the rational constructor, nonnegative-rational scaling, and four-corner interval multiplication round the lower endpoint downward and the upper endpoint upward, including when an interval crosses zero. Addition and subtraction use the correct endpoint order.

The reciprocal is restricted by assertion to lo>0 and returns the enclosure with scaled endpoints floor(S²/hi) and ceil(S²/lo). Adding a nonnegative error interval leaves the lower endpoint fixed and increases the upper endpoint by ceil(S·error). No reciprocal across zero is permitted. The verifier rejects execution with Python assertions disabled.

## 2. Logarithms and exponentials

For 0≤y≤1/3, the logarithm routine sums the first K=80 terms of `2 atanh(y)=2 sum y^(2k+1)/(2k+1)`. With e=2K+1, the omitted positive tail is at most

    2 y^e / (e(1−y²)) ≤ 9/(4 e 3^e),

exactly the error added in the source. Recursing the power by an exact positive rational preserves enclosure. `atanh_log(1,3)` encloses log 2.

The integer bit-length reduction finds an exact j with 1≤n/(d·2^j)<2. Therefore y=(n−d·2^j)/(n+d·2^j) lies in [0,1/3), and `j log 2 + 2 atanh(y)` is exactly log(n/d). The assertions enforce the range.

The exponential routine checks 0≤x≤128, divides its interval by 256, and hence evaluates a polynomial on 0≤u≤1/2. After degree N=64, the positive tail is bounded by `2·(1/2)^(N+1)/(N+1)!`: the successive term ratios are at most 1/2, so the geometric comparison is valid. Eight outward-rounded squarings then enclose `exp(u)^256=exp(x)`. There is no floating-point exponential or logarithm in verification. Powers below one are handled by the positive reciprocal of the power of the inverse base.

## 3. Incomplete beta enclosure and symmetry

For 0<a<1 and 0≤t≤1/2,

    F_a(t)=t^a sum_(k≥0) (a)_k t^k / (k! (a+k)).

All terms are nonnegative. The source's initial term 1/a and recurrence `t(a+k)^2/((k+1)(a+k+1))` are exact. After summing k=0,...,255, the remainder before multiplication by t^a is at most

    sum_(k≥256) t^k/a ≤ 2^(1−256)/a,

because `(a)_k/k!≤1` and `1/(a+k)≤1/a`. This is precisely the supplied rational upper error, also when the parameter is replaced by 1−a.

The substitution x↦1−x gives the exact identities

    B(a,1−a)=F_a(1/2)+F_(1−a)(1/2),
    F_a(t)=B(a,1−a)−F_(1−a)(1−t).

Thus values above one half and the endpoint t=1 are handled correctly. Interval dependence and cancellation can widen these bounds but cannot invalidate them.

## 4. Correspondence with the original L_n and R_n

Substituting x=nu into the original integrand gives

    x^(a−1)(n−x)^(-a) dx = u^(a−1)(1−u)^(-a) du,

since the n exponent is `(a−1)−a+1=0`. There is no omitted normalization factor. Hence

    L_n(a) = sum_(m=1,...,n−1) [m(m+1)]^(-a)
               [F_a((m+1)/n)−F_a(m/n)],
    R_n(a) = F_a(1/n).

The `values` list, cell indexing and reciprocal rational-power weights implement these expressions exactly. It includes the last cell through F_a(1), so no singular terminal contribution is discarded.

## 5. Exact coverage and strict conclusions

The verifier requires the n-list to equal `list(range(2,60))`, precluding omissions, duplicate indices and extra cases. It requires actual integer numerators and denominators, q>0, q<2p and 4p<3q, so every separator b=p/q lies strictly between one half and three quarters.

For every n=2,...,59 it recomputes an enclosure for D_n(b)=L_n(b)−R_n(b) and D_(n+1)(b), then requires the first upper endpoint to be strictly negative and the second lower endpoint to be strictly positive. Independent recomputation matched the recorded JSON exactly. The smallest certified margins, in units of S^(-1), are:

- negative-side margin: `72239411976637115231086409349455386413061950576190558`;
- positive-side margin: `71045220180626121311353377163146672166830880117656538`.

Both are strictly positive. The supplied unique-root sign classification therefore gives `a_(n+1)<b<a_n` in every residual case. The floating-point `--seed` branch proposes the rational separators only; it is not called by verification and its reliability is not assumed.

Together with the separately checked analytic cutoff `a_(n+1)<a_n` for n≥60, these 58 exact strict-sign pairs establish the adjacent ordering for **every integer n≥2**. The resulting complete proof still has the explicitly stated dependencies on the original integral definitions, unique-root theorem and analytic cutoff; it makes no full Lean claim.
