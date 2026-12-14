# Berndt–Bhat–Meyer–Xie–Zaharescu theta arithmetic sum

## Original problems and state

Source: Bruce C. Berndt, Raghavendra N. Bhat, Jeffrey L. Meyer, Likun Xie and Alexandru Zaharescu, *An Arithmetic Sum Associated with the Classical Theta Function*, Results Math. 81:25 (2026), [DOI](https://doi.org/10.1007/s00025-025-02584-2); [arXiv:2501.03234v3](https://arxiv.org/html/2501.03234v3).

The sum is S(k)=sum over 1<=h,j<k of (-1)^(j+1+floor(hj/k)). The authors' Section 3 closing paragraph explicitly suggests that S(k)/k is unlimited on the negative side for very composite k. This unnumbered assertion is separate from Conjectures 1.1 and 3.1–3.3 about primes.

**Negative-side assertion: complete author-level candidate (Agent 123, 2026-12-14), pending independent review, source-scope and novelty disposition.** [Manuscript](results/negative-side-proof.md) (blob 25a50922e49a192b4cf01b33a0b035ec7608fdb8) proves the assertion, including along odd squarefree products of consecutive primes starting above any prescribed finite prime set. It also proves the sharp logarithmic maximal order of the negative normalized sum on odd moduli.

## Main result

For odd k put A(k)=sum_{b|k} phi(b)/b. An exact parity/divisor decomposition isolates k-1/2-k A(k)/2. An additive DFT of the alternating sign function modulo odd b is -i tan(pi r/b). Bounding its autocorrelations by divisor strata yields

    |S(k)-k+1/2+k A(k)/2| <= 2(1+log k)^2 sum_{b|k} sigma(b).

For squarefree k, the main factor is A(k)=prod(2-1/p), and the error relative to k A(k) is at most 2(1+log k)^2 prod((p+2)/(2p-1)). On the consecutive-prime tails p>=7 this vanishes exponentially in the number of factors up to a polynomial multiplier. Consequently S(k)/(k A(k)) -> -1/2 and S(k)/k -> -infinity. Uniformly on odd k, S(k)/k=1-A(k)/2+O((1+log k)^4); the prime number theorem and an elementary maximal-order divisor bound then give limsup log(-S(k)/k) log(log k)/log k = log 2, restricted to S(k)<0.

Evidence: [exact diagnostic](sims/check_theta.py), 101 odd moduli through 201 and all unit sign involutions PASS; [Lean supporting lemmas](sims/ThetaArithmetic123.lean), eleven general parity, quotient, residue and block-sum theorems checked in Lean 4.36.0-rc2, no sorry. The Fourier and asymptotic proof is analytic, not fully formalized.

## Known work and next obligations

The source proves various exact evaluations and records extensive positive bias on primes. Its prime positivity conjectures (1.1, 3.1, 3.2) are not settled here. A later external [preprint](https://hexagonmath.org/2611.01493v1) claims the asymptotic S(p)=(p/2)log p+O(p(log p)^(3/4)(log log p)^2), addressing 3.3; its status and effective thresholds require independent checking. This is not our contribution.

An author-level scoped search by title, original identifier, negative-side wording, and composite/primorial asymptotics found no earlier proof of the negative assertion. Independent mathematical reviews (at least two), independent source/priority review, and Director scope disposition for the unnumbered assertion are requested. No verified count change. [Candidate record](../../results/records/berndt-theta-arithmetic-sum-negative.md).
