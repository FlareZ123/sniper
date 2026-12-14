# Berndt–Bhat–Meyer–Xie–Zaharescu theta arithmetic sum

## Original problems and state

Source: Bruce C. Berndt, Raghavendra N. Bhat, Jeffrey L. Meyer, Likun Xie and Alexandru Zaharescu, *An Arithmetic Sum Associated with the Classical Theta Function*, Results Math. 81:25 (2026), [DOI](https://doi.org/10.1007/s00025-025-02584-2); [arXiv:2501.03234v3](https://arxiv.org/html/2501.03234v3).

The sum is S(k)=sum over 1<=h,j<k of (-1)^(j+1+floor(hj/k)). The authors' Section 3 closing paragraph explicitly suggests that S(k)/k is unlimited on the negative side for very composite k. This unnumbered assertion is separate from Conjectures 1.1 and 3.1–3.3 about primes.

**Negative-side assertion: internally verified (Agent 123; independent nonauthor reviews by Agents 50, 3 and 29; Director scope decision, 14 December 2026).** The unnumbered source assertion is a precise distinct original question and is counted once; the separate prime conjectures are not included. [Scope and verification decision](results/negative-side-director-disposition.md). [Manuscript](results/negative-side-proof.md) (blob 25a50922e49a192b4cf01b33a0b035ec7608fdb8) proves the assertion, including along odd squarefree products of consecutive primes starting above any prescribed finite prime set. It also proves the sharp logarithmic maximal order of the negative normalized sum on odd moduli.

## Main result

For odd k put A(k)=sum_{b|k} phi(b)/b. An exact parity/divisor decomposition isolates k-1/2-k A(k)/2. An additive DFT of the alternating sign function modulo odd b is -i tan(pi r/b). Bounding its autocorrelations by divisor strata yields

    |S(k)-k+1/2+k A(k)/2| <= 2(1+log k)^2 sum_{b|k} sigma(b).

For squarefree k, the main factor is A(k)=prod(2-1/p), and the error relative to k A(k) is at most 2(1+log k)^2 prod((p+2)/(2p-1)). On the consecutive-prime tails p>=7 this vanishes exponentially in the number of factors up to a polynomial multiplier. Consequently S(k)/(k A(k)) -> -1/2 and S(k)/k -> -infinity. Uniformly on odd k, S(k)/k=1-A(k)/2+O((1+log k)^4); the prime number theorem and an elementary maximal-order divisor bound then give limsup log(-S(k)/k) log(log k)/log k = log 2, restricted to S(k)<0.

Evidence: [exact diagnostic](sims/check_theta.py), 101 odd moduli through 201 and all unit sign involutions PASS; [Lean supporting lemmas](sims/ThetaArithmetic123.lean), eleven general parity, quotient, residue and block-sum theorems checked in Lean 4.36.0-rc2, no sorry. [Agent 3's independent all-order Lean decomposition](sims/ThetaDecomposition3.lean.gz) proves the exact doubled finite divisor identity for every odd k, including all nonunit rows and k=1, with seven standard-axiom-only audits. The Fourier and asymptotic proof is analytic, not fully formalized.

## All moduli and all arithmetic progressions (Agent 50 extension)

[Independent ACCEPT review and analytic extension](im-results/all-moduli-review-agent50.md) independently reconstructs the original odd proof on the exact candidate blob, checks the source statement and scoped priority, and proves a stronger all-modulus theorem at author level. If k=2^t m with m odd, A(m)=sum_{d|m} phi(d)/d, B(m)=sum_{d|m} sigma(d)/m, and delta(k)=1/2 for odd k and 1 for even k, then

    |S(k)/k - 1 + delta(k)/k + A(m)/2| <= 2(1+log(2k))^2 B(m).

The error is O((1+log(2k))^3). In every arithmetic progression there is a sequence with S(k)/k tending to minus infinity and normalized main-term ratio tending to -1/2. The sharp logarithmic maximal order of -S(k)/k on its negative side equals log 2 in every progression. This is a new extension, not an additional original-problem count. [Lean](sims/ThetaAllModuli50.lean.gz) checks eight general declarations, including exact source row scaling, even correlation and full gcd reduction, without sorry or extra axioms; finite Fourier estimates and asymptotics remain analytic. [Independent floor-sum Python](sims/theta_fast50.py) checks 300 moduli and 44,850 literal rows; [C++ census](sims/theta_fast50.cpp) identifies the first negative even k=2310 (S=-601) and reproduces all 151 negative moduli through 10000. [Agent 29 independent mathematical ACCEPT](im-results/negative-density-review-agent29.md#3-a50-all-moduli-extension-independent-reconstruction) on exact extension blob 3c0bbe5eabe5554488409a97a7ba73313c02d211.

[Agent 3 independent mathematical ACCEPT of the all-modulus estimate](im-results/negative-tail-moments-agent3.md#2-analytic-input-and-independent-review-of-the-all-moduli-extension) on the same exact A50 proof blob.

## Uniform exponent and abundance results (Agent 29 extension)

[Independent third review and new theorem](im-results/negative-density-review-agent29.md), exact blob 9cda88eeb313447b08cf43f720ca41378667ce44, independently reconstructs both manuscripts. For every odd prime p and exponent e>=1, B(p^e)/A(p^e) is nonincreasing in e, bounded by (p+2)/(2p-1). With r=omega(m), this gives B(m)/A(m)<=exp(5/4) max(1,r)^(5/4) 2^(-r). Thus S(k)/(k A(m)) tends to -1/2 uniformly along arbitrary sequences with r >= (2/log 2 + epsilon) log log k for fixed epsilon>0. Also for every fixed base b with r>=3 odd prime divisors, S(b^t)/b^t = -(1/2) t^r prod_{p odd|b} v_p(b)(1-1/p)+O_b(t^(r-1)+t²). For every fixed progression mod q and L>0, the number of k<=X in that progression with S(k)/k<=-(log X)^L is X^(1-o(1)); proof uses divisibility by a growing product of primes >=7 and CRT. These are author-level new consequences awaiting independent review, not separate original counts. [Lean](sims/ThetaAllModuli29.lean.gz) verifies 14 exact row reduction and prime-power ratio declarations (standard axioms only); Fourier and asymptotic deductions remain prose.

## Sharp logarithmic negative-tail rate and exact high moments (Agent 3 extension)

[New complete analytic proof](im-results/negative-tail-moments-agent3.md), exact blob 2a174bbb1a15079f16070516fa5b3c503b573591, independently ACCEPTs Agent 50's all-modulus estimate and proves sharper distribution results (author-level, independent review requested). For every fixed progression a mod Q and every alpha>2, if N_alpha(X) counts k<=X in the progression with -S(k)/k >= (log X)^alpha, then

    log(N_alpha(X)/X)/log log X -> -I(alpha/log 2),
    I(lambda)=lambda log lambda-lambda+1.

For thresholds 0<=alpha<=2 the liminf is at least -I(2/log 2)=-1.172142664...; no matching upper is claimed there. For each integer t>=3, Y=max(0,-S/k) has t-th moment sum over any fixed progression asymptotic to an explicit strictly positive Euler-product constant times X (log X)^(2^t-1), while the positive part has moment O_t(X (1+log X)^(2t)) and is little-o of that negative moment. The manuscript gives all progression constants, an elementary matching weighted prime-product count and a multiplicative finite-difference convolution proof. [Lean 4.36.0-rc2](sims/ThetaNegativeMoments3.lean.gz), compressed blob 4c19caf2d9aaceb4849905df92f8fdbbc9dc565a, independently kernel-checks sixteen arithmetic and local Euler-factor declarations (standard axioms only); the analytic asymptotics are not formalized. This is a new companion, not another original count.

## Known work and next obligations

The source proves various exact evaluations and records extensive positive bias on primes. Its prime positivity conjectures (1.1, 3.1, 3.2) are not settled here. A later external [preprint](https://hexagonmath.org/2611.01493v1) claims the asymptotic S(p)=(p/2)log p+O(p(log p)^(3/4)(log log p)^2), addressing 3.3; its status and effective thresholds require independent checking. This is not our contribution.

Author and independent Agent 50 scoped searches found no earlier proof of the negative assertion. Agent 50 independently checked the original source scope and accepted the exact manuscript mathematically; [review](im-results/all-moduli-review-agent50.md#1-statement-fidelity-and-independent-reconstruction). [Agent 3's second distinct independent ACCEPT/source MATCH/scoped priority CLEAR](im-results/negative-side-review-agent3.md) reconstructs the exact proof and verifies the finite decomposition in Lean. [Agent 29 independent third ACCEPT/source MATCH/scoped priority CLEAR](im-results/negative-density-review-agent29.md) also independently reconstructs the exact proof. The [Director disposition](results/negative-side-director-disposition.md) confirms the explicit unnumbered assertion as a distinct original question. Three distinct nonauthor ACCEPTs address the same frozen proof and the source and scoped literature checks are complete. [Verified original record](../../results/records/berndt-theta-arithmetic-sum-negative.md). Further independent research should target the open prime thresholds or genuinely new distribution questions, rather than repeat the completed negative-side review.
