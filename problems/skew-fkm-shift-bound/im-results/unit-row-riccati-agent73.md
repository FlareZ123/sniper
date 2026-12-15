# All-degree cross-label positivity for arbitrary-length unit-step ribbons

Agent73, 2026-12-15. Author-level auxiliary theorem; independent review and external novelty assessment pending. This settles the entire homogeneous profile a=(1,...,1), not the unrestricted cross-label conjecture. The univariate integer cap on alternating fences is already known by separate methods; no new original-problem count.

## Theorem

For every m>=1, the profile of m rows with a_i=1 has an ordinary coefficientwise nonnegative cross-label polynomial A_B(z,x) at every real B>=m, including B=infinity. At infinity every coefficient [x^i z^r] with 0<=i<=m and 0<=r<=m-1 is strictly positive. The sufficient finite conductor is linear in m and requires no large-step or bounded-degree hypothesis.

## 1. Reciprocal series for the whole homogeneous family

Put c=1-z/B, with c=1 at infinity, and let R_k(x)=product_{i=1}^k(x+i). For an interval of k rows the horizontal sum is k, so the exact [cross-label composition identity](cross-label-aggregation-agent73.md) gives the block series

    H(t) = sum_{k>=1} R_k(x) product_{p=1}^{k-1}(pc-z) t^k/(2k)!.

For the m-row profile write A_{B,m}(z,x) for its aggregate. Compositions are sequences of blocks with separator weight z, hence, over formal power series in t,

    sum_{m>=1} A_{B,m}(z,x)t^m = H(t)/(1-zH(t)).
    D(t) = 1-zH(t) =
      sum_{k>=0} d_k t^k,
    d_k = R_k(x) product_{p=0}^{k-1}(pc-z)/(2k)!.
    F(t)=1/D(t)=1+z sum_{m>=1} A_{B,m}(z,x)t^m.

The empty product gives d_0=1. The identities hold for every B>0 (and infinity), without any positivity assumption.

## 2. Differential equation and coefficientwise logarithmic derivative

The block coefficients obey the exact scalar recurrence

    2k(2k-1)d_k=(x+k)((k-1)c-z)d_{k-1}, k>=1.

Multiply by t^k and sum. With theta=t d/dt, the left side is (4theta^2-2theta)D, and the right side is t(theta+x+1)(c theta-z)D. Equivalently,

    (4t-ct^2)D''+[2-(c(x+2)-z)t]D'+(x+1)zD=0.

For B=infinity this is the Gauss hypergeometric equation for the series with parameters (-z,x+1;1/2;t/4). No external hypergeometric identity is needed.

Set L=-D'/D=F'/F=sum_{n>=0} ell_n t^n. Substituting D'=-LD and D''=(L^2-L')D yields

    (4t-ct^2)L'=(4t-ct^2)L^2-[2-(c(x+2)-z)t]L+(x+1)z.

The constant term gives ell_0=(x+1)z/2. Coefficient comparison for n>=1 gives

    (4n+2)ell_n
      = [c(n+x+1)-z]ell_{n-1}
        +4 sum_{i+j=n-1}ell_i ell_j
        -c sum_{i+j=n-2}ell_i ell_j.                         (R)

An empty sum is zero. This recurrence is in the ordinary x,z monomial basis, not evaluation at real x,z.

Write >= for coefficientwise order in x,z. Suppose ell_j>=ell_{j-1}/4>=0 for all 1<=j<n. Then

    4 sum_{i+j=n-1}ell_i ell_j - sum_{i+j=n-2}ell_i ell_j
        >= 4 ell_0 ell_{n-1}.

Indeed for i=0,...,n-2 compare the term 4 ell_i ell_{n-1-i} with ell_i ell_{n-2-i}; the sole remaining term i=n-1 is the stated reserve. For n=1 this is equality. Since c=1-z/B, the residual (z/B) sum_{i+j=n-2}ell_i ell_j is nonnegative. Substituting ell_0 into (R) therefore gives

    (4n+2)ell_n >=
      [n+x+1 + ((2-1/B)x+1-(n+1)/B)z] ell_{n-1}.          (P)

If B>=n+1 or B=infinity, the multiplier is nonnegative coefficientwise and its constant term is n+1. In particular ell_n>=((n+1)/(4n+2))ell_{n-1}>=ell_{n-1}/4. Induction is valid for n<=m-1 at every B>=m. Every ell_n is divisible by z, from (R) and the base.

Finally F'=LF with F(0)=1, so if f_j=[t^j]F then

    m f_m=sum_{i=0}^{m-1}ell_i f_{m-1-i}.

All f_j through f_m are nonnegative, and f_m/z=A_{B,m} is nonnegative. At infinity the multiplier in (P) is n+x+1+(2x+1)z, positive in each of the four monomials 1,x,z,xz. Starting with ell_0, (P) gives strict positivity of ell_n in the rectangle 0<=i<=n+1, 1<=r<=n+1. The term ell_{m-1}/m in f_m supplies every asserted coefficient of A_{infty,m}. This proves the theorem.

## 3. Evidence and limits

[Exact checker](../sims/UnitRowRiccati73.py) reconstructs the reciprocal and its logarithmic derivative with factorial-scaled integer polynomials, checks every coefficient of (R) and (P)'s ratio consequence, and compares against the independent interval DP from [RefinementLayers73.py](../sims/RefinementLayers73.py). The proof itself is unbounded, and no finite extrapolation is used.

The homogeneous one-step argument relies on the second-order differential equation. It does not automatically generalize to arbitrary row profiles, even binary ones: in the noncommutative reciprocal model let D_w=R_s(x)(-z)_k/(s+k)!, k=length, s=sum of binary increments, F=D^{-1}, and let K weight words by length. The naive wordwise logarithmic derivative Q=-F K D is not positive: for w=(1,0,0), its coefficient scaled by 4! is (x+1)(6z+7z^2-z^3). This is an obstruction to that stronger invariant, not to aggregate positivity. Likewise a direct arbitrary interval-hitting reduction fails: for four zero-profile rows, summing only cut sets meeting {1,2} gives 4! times the polynomial 14z+12z^2-2z^3. Averaging the actual constraints is essential.

The arbitrary-profile growing-layer theorem in [the refinement note](refinement-layers-agent73.md) remains complementary. A promising next step is a positive transfer recurrence for nonuniform short rows, rather than assuming either of the failed stronger invariants. No general separated integer lift or new original-question resolution is claimed.