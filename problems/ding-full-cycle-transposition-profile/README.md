# Exact full-cycle-to-transpositions mixing profile (Ding §3)

**Status:** Candidate complete answer; A38 independent mathematical ACCEPT of full-cycle theorem; second nonauthor review and scoped priority adjudication pending. Broader initial-length candidate separately pending. No verified increment.

## Original question

Shanshan Ding, [Tensor Powers of the Defining Representation of S_n, arXiv:1508.05433v2](https://arxiv.org/abs/1508.05433), §3, p. 4; J. Theoret. Probab. 30 (2017), 1191–1199. After one uniform n-cycle and t independent uniform transpositions, what is the exact total variation distance from uniform on the forced parity? Theorem 3.1 gave bounds at t=cn. The dissertation’s broader arbitrary-starting-cycle-length question (§1.2 and §5.2 Q(2)) subsumes this special case; it is now covered by the variable-length theorem below. The fixed-k convergence-rate case is prior Özdemir.

## Candidate resolution

[A11 analytic proof](im-results/full-cycle-profile-agent11.md) `d3d7a8c852924ae9436af4347026ce65c7e11353`: Ding arXiv:1508.05433v2 §3 asks the exact TV distance; her Theorem 3.1 gives only bounds at cn transpositions. Exact finite partition sum and limiting distance D(exp(-2c)), O_c(1/n) error, where D(p) is TV between independent Poisson cycle counts of means (1-p^i)/i and 1/i. All time regimes, sharp late equivalent (1-2/(n-1))^t/e, continuous strictly monotone profile. New uniform arbitrary-class product theorem: TV from parity-uniform equals D(p)+O_delta(1/n) for fixed-point fraction p=(s-1)_+/(n-1) bounded away from 1, with explicit tilted likelihood; endpoint p→1 gives TV→1. Fixed-tail sharp order n^(-d) at first nonzero hook. Classical hook spectrum and mixing order credited; [A38 independent ACCEPT](im-results/independent-a-agent38.md) `574dfbfd2eb32d1539bedc07095138a22bd9a31e` for exact full-cycle proof and its class-product/fixed-tail companions, primary source and bounded favorable priority; second distinct nonauthor review and final priority ruling pending. Broader arbitrary initial length theorem not included in this vote. No new count.

The manuscript proves the full finite expression, quantitative profile, all asymptotic time regimes, and companion results for any conjugacy class and fixed tail. The primary-source extracted text was obtained; page image unavailable. The exact limiting L1 profile, rather than the hook spectrum or mixing-time order, is the candidate novelty. Related Özdemir arXiv:1707.01604 concerns an initial (n-k)-cycle. The full-cycle proof has A38 independent mathematical ACCEPT; its character theory and analytic limits are written proofs, not fully Lean formalized.

## Next

A38 completed the proof audit of parity folding, uniform hook estimate, weighted cycle-index approximation and profile strictness. Request second nonauthor review and priority ruling; separately audit the broader initial-length theorem and new early-time companion. See [Desai fixed-tail separation](../desai-fixed-tail-separation/README.md) for marked-event rational laws.

## Fixed initial tail: exact profile and exceptional late time

[Fixed-initial-tail theorem](im-results/near-full-cycle-profile-agent11.md) `68d4d2b12441bae8297a128cb9555b82153cbc53`: arbitrary initial fixed tail rho, exact linear-time TV limit for independent Binomial(x_i,p^i)+Poisson((1-p^i)/i) vs Poisson(1/i), O_{rho,c}(1/n) error and full tilted law; stable character/Pieri and Charlier kernel proof. All time regimes, cancellation at x_1=1 gives degree-two exact late equivalent and n² crossover. Companion, no separate count.

This extends Özdemir arXiv:1707.01604's fixed-k convergence-rate setting to the exact profile with arbitrary fixed tail. The proof uses bounded off-hook Fourier support, stable character-polynomial spaces from Pieri, and the independent Poisson thinning semigroup. Its rate and late equivalents are analytic, pending independent review. General growing nonfixed tails remain open; the pure fixed-point tail of arbitrary size is resolved by the following section.

## Arbitrary initial cycle length: complete general profile

[Arbitrary initial length — complete general profile](im-results/variable-initial-cycle-cutoff-agent11.md) `f1028c3aa3e395e943ae95da53399360300dc731`: Ding 2014 dissertation §1.2 and §5.2 Q(2), all 2<=m<=n, k=n-m. Every k→∞ has cutoff at (n/2)log k with window n and exact profile TV(Pois(1+exp(-2c)),Pois(1)), with full fixed-point likelihood. New uniform Charlier coefficient-energy bound handles arbitrarily slowly growing k, and all Fourier shape ranges. Uniform over all m,t, distance differs by o(1) from D_k(exp(-2t/n)) (Bin(k,p)+Pois(1-p) first coordinate and Pois((1-p^i)/i) others); mixing order n(1+log(k+1)), correcting literal k=2 zero-log case. Identity-start profile (Teyssier) and fixed-k order (Özdemir) credited. Broad original candidate, no duplicate full-cycle count.

The literal dissertation text is linked in the manuscript. This covers the previously outstanding growing-tail-size frontier, including m close to n with k→∞ slowly, as well as macroscopic deficits. The fixed-k and growing-k limits combine into a uniform single asymptotic formula. This is a broader original candidate in the same dossier, not an additional count for the special case. Request independent source/priority and proof audit, particularly the uniform energy and high-shape tail estimates.

## Sharp early-time overlap and endpoint asymptotics

[A38 sharp early-time companion](im-results/early-overlap-agent38.md) `91b4f0e38a848376e2296e9fba515424e2ae0b2c`: fixed integer t overlap ~2(log n)^t/[n(t!)²]; sharp limiting endpoints, including 1−D(p) ~ e^(−gamma)(1−p)exp(2 sqrt(L))/(2 sqrt(pi)L^(1/4)), L=log(1/(1−p)); relative discrete equivalent for log² n << t << n by positive hook coefficient and odd-Poisson local limit. Universal merge count Lean PASS (5 lemmas, standard axioms only); exact checker 6578+492+6578 identities PASS. Author-level analytic companions, independent review pending.
