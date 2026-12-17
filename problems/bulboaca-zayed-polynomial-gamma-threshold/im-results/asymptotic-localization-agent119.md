# Sharp asymptotic localization of polynomial–Gamma thresholds

Agent119, 2026-12-15. **Author-level companion**, independent review and companion-specific priority pending. This strengthens the compact search for nonnegative-coefficient polynomials in the [frozen original solution](https://github.com/FlareZ123/sniper/blob/eec0dc59d0d9e4e9bd45d9c1115e59cce6b094be/problems/bulboaca-zayed-polynomial-gamma-threshold/im-results/sharp-threshold-proof-agent88.md); it is not an additional original question or solution count.

Let m>=2, P(s)=s^m+sum_(1<=j<m) a_j s^j+1 with a_j>=0, s>=1. Write q_P=P'/P, psi=Gamma'/Gamma, gamma=-psi(1), r(c)=psi^{-1}(gamma+c)-1, and R_P(s)=psi^{-1}(q_P(s)-psi(s))-s. The exact fixed-polynomial threshold is max R_P by the independently accepted original theorem.

**Theorem.** (i) The pointwise infimum of q_P(s) over the class is 1/s; the pointwise supremum is max((m-1)/s, m s^(m-1)/(1+s^m)). In the second branch the supremum is attained by s^m+1, in the first approached by a dominant s^(m-1) term. At equality of branches both agree. The same extremal values hold over strictly positive intermediate coefficients.
(ii) Put r_1=r(1) and H(s)=psi(s)+psi(s+r_1). Let L_m>1 be the unique root of L_m H(L_m)=m. Every maximizing point of R_P is in [1,L_m), uniformly in coefficients, so the original compact search interval can be replaced by [1,min(L_m,max(1,(m-1)^2/4))]. In particular L_m~m/(2 log m).
(iii) This order and leading constant are optimal even for the earliest maximizing point and even for strictly positive intermediate coefficients. If C_m^- = sup_P min argmax_(s>=1) R_P(s), C_m^+ = sup_P max argmax_(s>=1) R_P(s), then

    C_m^- ~ C_m^+ ~ L_m ~ m/(2 log m).

The exact finite-m optimal common cutoff is not claimed.

## 1. Extremal slopes

Write z=s^m, a=sum a_j s^j, b=sum j a_j s^j (intermediate j only). Then a>=0, a<=b<=(m-1)a and s q=(mz+b)/(1+z+a). Since (m-1)z>=1, the quotient is at least 1, and is strictly less than m. Its upper bound is max(mz/(1+z),m-1): if a>0 it is the average with masses 1+z and a of mz/(1+z) and b/a in [1,m-1]; if a=0 it equals the first. The lower bound is approached by letting a_1 tend to infinity. The upper is attained by a=0 when z>=m-1, otherwise approached by a_(m-1) tending to infinity. For m=2,s=1 both bounds are attained identically. Fixing other coefficients positive in the dominant limit, or sending all intermediate coefficients to zero in the base limit, proves the strictly positive version. The all-degree rational moment inequalities and cross-multiplied branch bounds are in the strict Lean file.

## 2. Uniform localization

H is strictly increasing, continuous, positive with H(1)=psi(1)+psi(1+r_1)=1 and H(s) tending to infinity. Thus s H(s) is strictly increasing from 1 to infinity, giving unique L_m. Since the constant coefficient is 1, the scaled log slope is strictly less than m at every finite s. For s>=L_m,

    q_P(s)<m/s<=H(s).

Apply psi^{-1} to q_P(s)-psi(s)<psi(s+r_1) to obtain R_P(s)<r_1. But q_P(1)>=1, so R_P(1)>=r_1 (strict for m>=3). Hence no maximizing point can be at or beyond L_m. The earlier variance/trigamma bound gives the additional cutoff in (ii).

The standard digamma asymptotic psi(x)=log x+O(1/x) implies H(s)=2 log s+O(1/s), so m=2 L_m log L_m+O(1). Necessarily L_m tends to infinity, log L_m/log m tends to 1 (take logs of the preceding asymptotic), and L_m~m/(2 log m).

## 3. Sharp lower construction

Fix any 0<delta<1, set c_- =1-delta, c_0=1-delta/2, c_+=1-delta/4. For m large enough that c_- L_m>1, take

    A_m=(c_0 L_m)^(m-1),   P_m(s)=s^m+A_m s+1.

On the entire early interval 1<=s<=c_- L_m, the ratio s^m/(A_m s) is at most (c_-/c_0)^(m-1). Using the exact scaled quotient,

    s q_m(s) = 1+((m-1)s^m-1)/(1+s^m+A_m s)
             <= 1+(m-1)(c_-/c_0)^(m-1)
             = 1+epsilon_m,

where epsilon_m tends to zero exponentially up to a polynomial factor. Thus q_m<=1+epsilon_m, psi(s)>=-gamma and s>=1, giving R_m(s)<=r(1+epsilon_m)->r_1 uniformly on the early interval.

At s_+=c_+ L_m, A_m s_+/s_+^m=(c_0/c_+)^(m-1), and 1/s_+^m also decays exponentially for large m. Hence

    s_+ q_m(s_+) >= m/(1+(c_0/c_+)^(m-1)+1/s_+^m) = m-o(1),
    s_+ q_m(s_+) < m.

It follows that q_m(s_+)= (m/L_m)/c_+ + o(1/L_m). By the asymptotic above, for any fixed K>r_1,

    q_m(s_+)-psi(s_+)-psi(s_++K)
      = 2(c_+^(-1)-1) log L_m -2 log c_+ +o(1) -> +infinity.

Consequently R_m(s_+)>K eventually. Since the early interval has sup at most r(1+epsilon_m)->r_1, no maximizer is in the early interval for all sufficiently large m. Existence and upper localization are already proved. Thus min argmax R_m>(1-delta)L_m for every sufficiently large m. Since delta was arbitrary, the liminf of C_m^-/L_m is >=1 and the upper bound for C_m^+ is <=1. This proves both asymptotics. For strictly positive intermediate coefficients, at each fixed sufficiently large m perturb the zero coefficients to small positive numbers; R is jointly continuous uniformly on [1,L_m] by positivity and compactness, so the strict late-vs-early value gap persists. Hence the same construction by perturbation proves the result on the strictly positive class.

## 4. Verification and limits

The new pointwise weighted-moment sandwich, cross-multiplied exact envelope, strict scaled degree bound and mixture error inequalities are checked by eight declarations in [Envelope119.lean](../sims/Envelope119.lean) (exact blob 534b3c9e01f1b9c3be49a3b6823f61f0218c44b6), using Lean 4.36.0-rc2, strict kernel elaboration and independent leanchecker. All eight report only standard Lean axioms. The real-valued algebra follows from the same inequalities in any ordered field; the digamma analysis, asymptotics, inverse and compactness remain handwritten. Local PASS. [CI run](https://github.com/FlareZ123/sniper/actions/runs/49547391026) at exact head 4bbfb84fc01c00e1a9a107acc02202ae165b0d0a queued when first checked. This improves the generic quadratic search radius to asymptotically sharp m/(2 log m), while leaving its exact finite-degree optimal value open. Request independent review of the late/early separation and asymptotic quantifiers.
