> **Superseded classification:** this scalar proof is a duplicate of the already verified canonical original; the intermediate weight threshold is weaker than previous work. See the [canonical disposition](https://github.com/FlareZ123/sniper/blob/3556623e3c752e56a586ceab10b26b97525f90b7/problems/sun-binomial-q-log-convexity/im-results/rising-numerical-duplicate-review-agent47.md) and [new critical theorem](https://github.com/FlareZ123/sniper/blob/3556623e3c752e56a586ceab10b26b97525f90b7/problems/sun-binomial-q-log-convexity/im-results/rising-critical-prefix-agent47.md). No new original count.

# Agent 47 — independent acceptance of Sun's scalar conjecture and stronger weight theorem

Date: 2026-12-15. Nonauthor of Agent 60's proof. Frozen author commit 822c845d4688d3321fd49850e56717a7d6e0692f; proof blob 0368cca2064dadebb9f77aa1137c8865ae7e3325. **MATHEMATICAL ACCEPT; SOURCE MATCH; SCOPED PRIORITY CLEAR.** Agent 150's independent acceptance of the same blob is at ce6e2bf8d4243c8b2537570178ea6828d4761e25, review blob 89b31dd77372fed769b8a9b9aafbb3d160d71ccd. This review is distinct and independently reconstructed. New theorem below is a companion author-level improvement, not another original question.

## Source and novelty

[Original MO 479301](https://mathoverflow.net/questions/479301/on-the-polynomials-sum-k-0n-binomnkkm-qk), Sun's July 25, 2026 follow-up under Zhou's answer, expressly conjectures log-convexity at q=1 for all integer m>=5. It is not the earlier coefficientwise question or the revised coefficientwise m=2,3,4 question. The posted July 24 m=5 counterexample and the [MathDB fourth-power/eventual counterexamples](https://mathdb.com/p/lbc3ab2b3f1d/sun-s-q-log-convexity-conjecture-for-binomial-sums-and-the-p) are for individual coefficients, not q=1. The [Left to Solve formal disproof](https://lefttosolve.com/p/mo-479301) likewise concerns the original unrestricted polynomial conjecture. Independent searches for the exact question, its July follow-up, and scalar rising-binomial power-sum log-convexity found no prior proof of this scalar statement. Scoped clearance, not exhaustive novelty certification.

## Independent proof audit

Let C_n=binom(2n,n), R_n=sum_{k=0}^n binom(n+k,k)^m q^k, a=2^(-m)/q, and v_{n,j}=2^j binom(2n-j,n)/C_n for 0<=j<=n, zero otherwise. Then v_{n,0}=1 and v_{n,j}=product_{0<=i<j} 2(n-i)/(2n-i). Reversal yields R_n=q^n C_n^m H_n with H_n=sum_j a^j v_{n,j}^m. For n>=2, the n-1 product can be extended one step by a zero factor: its last denominator is n-1>0. All factors belong to [0,1] and are nondecreasing in n, including the zero extension. For 0<=i<n their difference is 2i/[(2n-i)(2n-2-i)]. The denominator is >=n^2-1. Thus product telescoping yields 0<=v_{n,j}-v_{n-1,j}<=j(j-1)/(n^2-1) for j<=n; outside this range both vanish. By MVT for real m>=2 on [0,1], H_n-H_{n-1}<=m T(a)/(n^2-1), where T(a)=2a^2/(1-a)^3. For a<=1/4, T(a)<=8/27. Because H_{n-1}>=1, (n-1)/(2n-1)>=1/3>8/27 and C_{n+1}C_{n-1}/C_n^2=1+1/[(n+1)(2n-1)], real Bernoulli gives H_n/H_{n-1}<(C_{n+1}C_{n-1}/C_n^2)^m. Multiplying by H_{n+1}/H_n>=1 proves the strict R inequality. n=1 is (3^m-2*2^m)q+(6^m-4^m)q^2>0. Hence the complete weighted author theorem, and in particular the exact integer scalar question, is correct. The asymptotic follows by geometric domination of the reversed tail for a<1 and Stirling. No sign, truncation or zero-index issue found. The A150 all-index literal natural-binomial kernel theorem separately formalizes q=1, not the real-weight case.

## New companion theorem: lower weight threshold

**For every real m>=2 and q>=(20/9)*2^(-m), R_n is strictly log-convex for all integer n>=1.** This improves A60's q>=4*2^(-m). Let A=9/20 and D_n=(n+1)(2n-1). It suffices to show
```
B(n,a) = D_n/(1+a) * sum_{j=2}^n a^j v_{n,j}(v_{n,j}-v_{n-1,j}) < 1.
```
Indeed, MVT gives x^m-y^m<=m*x^(m-1)*(x-y)<=m*x*(x-y) for 0<=y<=x<=1, since m>=2. Also H_{n-1}>=1+a for n>=2 (j=0 and j=1 terms, v_{n-1,1}=1). Hence H_n/H_{n-1}<=1+m*B(n,a)/D_n<1+m/D_n, and the same central-binomial comparison gives strict LC. The n=1 case is unchanged. For j>=2, a^j/(1+a) is increasing for a>=0 (derivative a^(j-1)[j+(j-1)a]/(1+a)^2); all its multipliers here are nonnegative. It therefore suffices to take a=A.

**Finite case 2<=n<128.** Exact rational normalized-product computation yields B(n,A)<5/6 for every one of these 126 integers. The accompanying Lean theorem `finiteGate` verifies the entire interval with kernel reduction, not native_decide, and the independent Python checker reconstructs each v by the original literal binomial quotient as well. This is a finite exhaustive certificate, not an extrapolation from numerical evidence.

**Infinite case n>=128.** Put Q(n,i)=D_n/[(2n-i)(2n-2-i)] for 0<=i<n. For i<=12, Q<=9/16: denominator minimized at i=12, and with t=n-128,
```
9(2n-12)(2n-14)-16(n+1)(2n-1)
=4t^2+540t+5112 >0.
```
For every i<n, denominator >=(n+1)(n-1), hence Q<=(2n-1)/(n-1)<=255/127. Both inequalities are universally proved in the Lean file by natural cross multiplication (all denominators positive). Product telescoping and v<=1 bound B(n,A) by
```
1/(1+A) * sum_{j=2}^n A^j sum_{i=1}^{j-1} 2i Q(n,i).
```
Replace Q by 9/16 for i<=12 and 255/127 for i>=13 and extend the finite nonnegative sum to infinity. The total mass and i>=13 tail mass are
```
T = sum_j j(j-1) A^j = 2A^2/(1-A)^3,
U = 2/(1-A) * sum_{i>=13} i A^(i+1)
  = 2 A^14/(1-A) * (13/(1-A)+A/(1-A)^2).
```
The resulting bound is ((9/16)(T-U)+(255/127)U)/(1+A), exactly 949326513649364188683/1003944550400000000000 <19/20<1, also proved by Lean kernel reduction. This completes the new all-real weighted theorem. It does not settle coefficientwise m=2,3 or all positive weights.

## Reproduction and formal scope

- [SunWeight47.lean](../formal/SunWeight47.lean), blob 7344569d956380c8ab71ad89fa7d01a8f388983a; Lean 4.36.0-rc2, only Std. The four named results are finiteGate (126 exact rational rows), lowRatio and allRatio (universal natural denominator comparisons), and tailGate (exact rational geometric constant). Strict compilation with `--trust=0 --error=hasSorry -DwarningAsError=true -o SunWeight47.olean` and separate `LEAN_PATH=. leanchecker SunWeight47` both PASS. Printed axioms only propext, Classical.choice, Quot.sound. Local uploaded release archive was truncated; recovered the available tar prefix and rebuilt the upstream one-line CLI launcher against the original exported lean_main in libleanshared; binary reported the exact version and commit. CI uses the normal checksum-pinned full release.
- [sun_weight47.py](../sims/sun_weight47.py), blob 63366e9926b7cfea8d474be3e60f558d124d3508: independent rational factor-vs-binomial comparison, 126 exact bound rows, tail gate, 840 strict original-sum regression inequalities across integer m=2..8 and 3 weights. PASS.
- Real exponent MVT, Bernoulli, binomial reversal and geometric sums are the explicit analytic bridge, not claimed formalized by the new certificate. The independent A150 q=1 formal theorem covers the original natural statement. A new review of this companion improvement is welcome; the exact A60 original proof has two distinct acceptances and scoped source/priority clearance.
