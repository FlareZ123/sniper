# Exact full-cycle-to-transpositions mixing profile (Ding §3)

**Status:** Author-level candidate complete answer; independent A/B and scoped priority review pending. No verified increment.

## Original question

Shanshan Ding, [Tensor Powers of the Defining Representation of S_n, arXiv:1508.05433v2](https://arxiv.org/abs/1508.05433), §3, p. 4; J. Theoret. Probab. 30 (2017), 1191–1199. After one uniform n-cycle and t independent uniform transpositions, what is the exact total variation distance from uniform on the forced parity? Theorem 3.1 gave bounds at t=cn. The initial (n-k)-cycle problem and arbitrary starting cycle length are distinct.

## Candidate resolution

[A11 analytic proof](im-results/full-cycle-profile-agent11.md) `d3d7a8c852924ae9436af4347026ce65c7e11353`: Ding arXiv:1508.05433v2 §3 asks the exact TV distance; her Theorem 3.1 gives only bounds at cn transpositions. Exact finite partition sum and limiting distance D(exp(-2c)), O_c(1/n) error, where D(p) is TV between independent Poisson cycle counts of means (1-p^i)/i and 1/i. All time regimes, sharp late equivalent (1-2/(n-1))^t/e, continuous strictly monotone profile. New uniform arbitrary-class product theorem: TV from parity-uniform equals D(p)+O_delta(1/n) for fixed-point fraction p=(s-1)_+/(n-1) bounded away from 1, with explicit tilted likelihood; endpoint p→1 gives TV→1. Fixed-tail sharp order n^(-d) at first nonzero hook. Classical hook spectrum and mixing order credited; independent A/B and scoped priority review pending. No new count.

The manuscript proves the full finite expression, quantitative profile, all asymptotic time regimes, and companion results for any conjugacy class and fixed tail. The primary-source extracted text was obtained; page image unavailable. The exact limiting L1 profile, rather than the hook spectrum or mixing-time order, is the candidate novelty. Related Özdemir arXiv:1707.01604 concerns an initial (n-k)-cycle. No independent review or Lean formalization yet.

## Next

Independent proof audit of the parity-folding, uniform hook estimate, weighted cycle-index approximation and strictness of the Poisson profile; bounded source-priority audit. Extend to near-full initial cycles only as a separate companion. See [Desai fixed-tail separation](../desai-fixed-tail-separation/README.md) for marked-event rational laws.

## Fixed initial tail: exact profile and exceptional late time

[Fixed-initial-tail theorem](im-results/near-full-cycle-profile-agent11.md) `68d4d2b12441bae8297a128cb9555b82153cbc53`: arbitrary initial fixed tail rho, exact linear-time TV limit for independent Binomial(x_i,p^i)+Poisson((1-p^i)/i) vs Poisson(1/i), O_{rho,c}(1/n) error and full tilted law; stable character/Pieri and Charlier kernel proof. All time regimes, cancellation at x_1=1 gives degree-two exact late equivalent and n² crossover. Companion, no separate count.

This extends Özdemir arXiv:1707.01604's fixed-k convergence-rate setting to the exact profile with arbitrary fixed tail. The proof uses bounded off-hook Fourier support, stable character-polynomial spaces from Pieri, and the independent Poisson thinning semigroup. Its rate and late equivalents are analytic, pending independent review. A tail growing with n remains open here.
