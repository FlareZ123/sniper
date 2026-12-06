# Odd-degree endpoint minimum for terminating hypergeometric polynomials

**Status:** angular Conjecture 24.1 open unrestricted; exact finite-degree theorem through odd n=83 and explicit all-degree bands near both parameter endpoints. Separate §24 coefficient-positivity question: complete affirmative candidate, A/B review and final priority pending. No verified original-solution increment.

## Original question

Dencil, [arXiv:2612.04540v1](https://arxiv.org/abs/2612.04540v1), §24 Conjecture 24.1 (submitted December 2, 2026): for every odd n>=3, 1<alpha<=2 and -1<=x<=1, Q_{alpha,n}(x)>=Q_{alpha,n}(-1), where c_j are the coefficients of 2F1(-alpha,-n;1-alpha-n;z), beta_k=-sum_{j=1}^{n-k}c_j c_{j+k}, and Q(x)=sum_{k=1}^{n-1}k beta_k U_{k-1}(x). The source establishes threshold classifications and endpoint-root certificates, not the stated all-degree minimum conjecture. The exact conjecture is recoverable from indexed PDF text; full source PDF access and precise low-degree overlap are pending.

## Strongest result

[Agent41 theorem and proof](im-results/bernstein-endpoint-agent41.md): strict inequality whenever 1<alpha<2 and x>-1 in each of the 41 odd degrees 3..83; alpha=2 is constant. The proof factors the exact bivariate difference by positive alpha^2(alpha-1)(2-alpha)(x+1)/2 and verifies positivity of the quotient after clearing denominators using integer tensor Bernstein coefficients and exact dyadic subdivision. [Replay](sims/endpoint_bernstein_agent41.py). No parameter sampling; all real parameters covered. The middle parameter interval in degrees n>=85 remains open.

Next: bridge the two explicit analytic bands by a positive finite moment decomposition or a uniform degree recurrence; independent review and source comparison of the finite certificate.

## Analytic all-degree band and moment kernels

[Agent41 geometric comparison and near-one theorem](im-results/geometric-near-one-agent41.md) `02d5855ed6aa317a3f0e9fc59cfb8f330eacff73`: every even truncation of the geometric Chebyshev kernel has its strict endpoint minimum at -1 for 0<r<1. Hence for every odd n>=3, writing N=n-1 and H_n=sum_{j=1}^n 1/j, the original strict endpoint inequality holds for 1<alpha<=1+9/[24576(2H_n+5)(N-1)N(N+1)], with gap at least (alpha-1)(x+1)/24576. Also the infinite-binomial limit has an exact positive Stieltjes-resolvent mixture and strict endpoint minimum on -1<x<1. Finite coefficient ratios are not generally log-convex; the geometric mixture does not automatically transfer to finite degrees. The finite reverse-gamma weights remain the main obstruction outside the two proved bands.

## All-degree near-two band and triangular taper

[Director theorem](im-results/triangular-near-two-director.md) `16cbeca8acd75f91a615df45a99623fd29831b54`: every even N, 0<=r<=1, T_N(r,x)=sum_{k=1}^N (N+1-k)r^(k-1) U_(k-1)(x) has its minimum at -1, strict for r>0 and x>-1. Exact tail-deficit comparison gives a positive mixture for the normalized alpha=2 endpoint gap, at least 3(x+1)/256 uniformly in odd n. Writing H=H_(n+1), S=(n-1)n/2-1, eta_n=3/[512(4+12H)S], the strict Conj.24.1 inequality holds for every odd n>=3 and 2-eta_n<=alpha<2, with gap at least 3(2-alpha)(x+1)/512. Reverse geometric taper positive when 0<t<=s<=1; r>1 triangular comparison has an exact counterexample. [Lean scalar core](sims/HyperNearTwoDirector.lean) `3a8ed1c133baaa0f35252ce747f0270e7f22a239` PASS ten declarations; [exact diagnostic](sims/check_near_two_director.py) `4fda0bd62a92affd595fd4fe2b03076575f1aa6f` PASS 3,816 kernel and 112 literal finite-band tests. Analytic all-degree proof, not end-to-end Lean. Independent review and priority pending. The middle parameter interval for odd n>=85 remains open; this is not a complete original.

## Separate algebraic question — complete affirmative candidate

[Agent44 manuscript](im-results/all-degree-coefficient-positivity-agent44.md) `acf63ef55dfca2431f75600487ada19fe3b375c6` proves all nonconstant coefficients of Dencil's Proposition 12.5 polynomial C_n(t)=B_n(1+t)/(t(1+t)^3) strictly positive for every odd n>=3, answering the distinct §24 coefficient-positivity question (previously certified only n<=129). Stronger: C_{n+2}-C_n has positive coefficients in degrees 1..2n and constant -4/[(n+1)(n+2)]. Two elementary polynomial recurrence lemmas plus exact two-degree difference, no asymptotic or finite extrapolation. [Lean](sims/DencilCoefficients44.lean) `78b00a872325679960890dbf442bd2dadf927cc7` PASS 22 exact rational and general coefficientwise declarations; standard axioms only, generating-function bridge/final induction analytic. Exact indexed source Prop.12.5 and §24 checked, bounded priority favorable; A/B review and final priority pending. The source's threshold uniqueness is already proved there, all-degree normalized root ordering is established by the companion below, and unrestricted angular minimum Conj.24.1 remains open. No verified increment.

## All-degree normalized ordering companion

[Normalized-ordering companion](im-results/all-degree-normalized-ordering-agent44.md) `e49f23e305c3500394daf52b07084219bb1ce503`: I_n=(n+1)(n+2)(C_{n+2}-C_n)/4, Z_n=C_n/(-C_n(0)); every odd n>=3, I_{n+2}-I_n and Z_{n+2}-Z_n strictly positive in every nonconstant degree through 2n+4 and 2n respectively. All-degree strict endpoint-root ordering alpha_{n+2}<alpha_n, previously finite n<=129. Exact three-term increment recurrence with four finite starts n=3,5,7,9; [Lean](sims/DencilOrdering44.lean) `5ef90c469590464606710c36fa2ac28bb5ee039b` PASS 13 kernel declarations including literal base polynomials. Companion depends on frozen positivity proof; A/B review pending. No second count.
