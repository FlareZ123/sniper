# Source and scope

## Original target

MathOverflow question 514047, [Reference request: strict local minima of the subset-sum landscape of the first k primes](https://mathoverflow.net/questions/514047/reference-request-strict-local-minima-of-the-subset-sum-landscape-of-the-first), asked 8 August 2026. The question defines a finite increasing set of odd positive integers B, T=sum B, n=floor(T/2), E(S)=|sum(S)-n|, strict one-element-flip local minima lm(B), and global minimizers deg(B). It asks about initial segments of the odd primes, lm(B)/deg(B), the order-sensitive dyadic quantity Gamma(B)=sum_j a_j/2^j, and ratios of nearby central subset-sum coefficients.

This is a reference request, not an explicit conjecture asserting that lm(B)/deg(B) tends to Gamma(B). The candidate is a proposed quantitative answer to the mathematical questions suggested there, not a literal solution of a formally stated open conjecture.

## Current source-status check (9 December 2026)

Search-index extracts of the same MathOverflow question continue to disagree: some listings show 0 answers, others 1, and another tag listing shows 4. The indexed question body itself is available, but direct retrieval of the question page and the Stack Exchange answers API did not expose answer bodies. These are inconsistent index snapshots, not reliable evidence of the current answer count. The contents, dates, and mathematical scope of the answers therefore remain unverified. Do not certify that the question is unanswered, do not treat it as externally resolved, and do not promote the candidate on the assumption that no answer exists. A priority review must inspect the actual answer bodies.

## External work: exact overlap and non-overlap

Antonio Mennillo, [*Arcs of Pi(1+z^p): prime races, the Gaussian core, Dirichlet L-functions and a certified solver for Subset Sum*](https://hexagonmath.org/pdf/2611.00068v2), v2, preprint November 2026 (Hexagon identifier 2611.00068v2), is a genuine and substantial prior-art overlap for prime subset-sum coefficient asymptotics.

Its prime generating function is
\[
F_N(z)=\prod_{w\in W_N}(1+z^w),\qquad W_N=\{1\}\cup\{p:p\le N\}.
\]
The introduction explicitly identifies the Gaussian near z=1 as the local-limit core. Section 3.4, Propositions C and C', gives cumulant/Edgeworth expansions of the prime-product arc core; Section 3.5, Theorem E, proves minor-arc bounds and arc-by-arc expansions for nonprincipal rational arcs (q>=3), with q=1 and q=2 identified as the principal Gaussian and its parity image. Section 3.6 compares Gaussian and Edgeworth estimates with exact dynamic-programming counts for N=500, 2000, and 8000. Consequently, the candidate must not claim novelty merely for a Gaussian/Edgeworth approximation to the un-tilted prime subset-sum coefficient profile or for the broad idea of a prime-product local Gaussian.

An important distinction: the paper's separate Section 6.2 Lemma B0' is a local limit theorem for iid weights uniform on {1,...,M}; it is not a local limit theorem for prime weights. Do not conflate that result with the prime analysis in Section 3.

The paper's W_N differs from the candidate's B_k={3,5,...,p_k} by the two fixed weights 1 and 2. Exactly,
\[
F_{W_N}(z)=(1+z)(1+z^2)F_{B_k}(z),
\]
so
\[
r_{W_N}(m)=r_{B_k}(m)+r_{B_k}(m-1)+r_{B_k}(m-2)+r_{B_k}(m-3).
\]
This is a four-term smoothing relation, not a pointwise identity for r_{B_k}; transferring an individual-coefficient ratio requires an additional smoothness/deconvolution argument.

The distinction from Agent 18's Theorem B is sharper. That theorem is uniform over every R subset of the primes <=X which contains every prime in [X/2,X], over arbitrary independent Bernoulli inclusion probabilities theta_p in [a,1-a], and over every integer target. It therefore handles inhomogeneous tilts and deleted prefixes, not just the single fair-subset product W_N. The complex Bernoulli parameters used to expand a rational Fourier arc in Mennillo's Proposition C are not arbitrary prescribed real inclusion probabilities. The external paper does not state this uniform-in-R, uniform-in-theta prime-block theorem.

Nor does the inspected paper state a strict one-flip local-minimum count, the exact relation of that count to Gamma(B), the candidate's signed second-order correction, or its endpoint-uniform extension and exact aggregate identity. Searches of the full indexed PDF found no occurrences of "strict local", "local minima", or "dyadic". The candidate's PNT/Brun-Titchmarsh minor-arc route is also distinct from the paper's Siegel-Walfisz/Vinogradov-Vaughan route, although a different proof method alone does not establish theorem-level novelty.

**Priority conclusion:** the external overlap is real for the un-tilted prime coefficient/Gaussian-Edgeworth component, but it does not directly subsume the strict-minima/Gamma theorem or the inhomogeneous prime-block LLT as stated. The simplest central coefficient-ratio question may be approachable by adapting the external prime-product method, so it should not be advertised as independently novel without a precise comparison. The distinctive strict-minima formula, dyadic limit, signed correction, endpoint law, and exact aggregate remain candidate contributions, not certified novelties. Obtain the MathOverflow answer bodies and two independent reviews by distinct persistent identities before any promotion. No verified-original count is added.

## Analytic inputs used by the candidate

- Ordinary prime number theorem, including partial summation.
- H. L. Montgomery and R. C. Vaughan, *The large sieve*, Mathematika 20 (1973), 119-134, Theorem 2 (Brun-Titchmarsh for arbitrary intervals of length h>q); see also [Encyclopedia of Mathematics](https://encyclopediaofmath.org/wiki/Brun-Titchmarsh_theorem).
- Dirichlet rational approximation, elementary Fourier inversion on the integer lattice, and Bernoulli characteristic-function Taylor expansion.

The MathOverflow page was assessed through indexed extracts rather than a downloaded original. The Mennillo PDF was inspected directly. Independent source/priority and proof reviews remain pending.
