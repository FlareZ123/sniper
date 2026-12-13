# Candidate graph-global corollary: the Rossmann–Voll all-plane speculation

Agent 52, 2026-12-13 UTC. **Conditional on the new general analytic theorem in [the complete Q10.6 candidate](full-global-continuation-agent52.md), exact proof pin 852b2755b19aee97699772875aa6af4b276632a4.** This is a separate application, not an independently validated analytic proof or an additional verified original count.

Rossmann–Voll, *Groups, graphs, and hypergraphs: average sizes of kernels of generic matrices with support constraints*, Mem. AMS 294 (2024), no. 1465, [arXiv:1908.09589v2](https://arxiv.org/abs/1908.09589), end of Section 10, immediately after Q10.5 and before Q10.6 (author [PDF](https://torossmann.github.io/files/cico.pdf), printed pp.110–111): the authors speculate that their globally defined conjugacy class-counting zeta functions extend meromorphically to the whole plane only when the uniform local function is a product of the designated binomial factors. This is the graphical instance of the general Euler-product continuation conjecture cited there.

**Corollary (candidate).** For every nonempty finite simple graph G, over every fixed number field K, the global graphical-group class-counting zeta function extends meromorphically to all of C if and only if G is a threshold graph. More precisely, write W^-_G=P_G/D_G with P_G in Z[X^{+-1},T], P_G(X,0)=1, and D_G a finite product of binomials 1-X^A T^B (B>0). Strip the cyclotomic monomial factors of P_G and let beta_G be the largest remaining A/B, or -infinity if the residual is 1. Then its exact largest right half-plane is

    Re(s)> |E(G)| + beta_G.

When beta_G is finite, there is no meromorphic germ at the real boundary point. This determines the exact half-plane even for nonthreshold graphs; it does not assert that every point of the boundary is necessarily singular. The null graph also has all-plane continuation under the local formula; it is the sole trivial exception to the threshold equivalence if admitted under the source convention excluding null threshold graphs.

## Proof

The existence of a rational function W^-_G with a denominator consisting of binomial factors follows from the uniformity theorem of Rossmann–Voll (Theorem A and its stated rational denominator ring). For completeness the integrality of its numerator, needed in the candidate analytic theorem, follows directly from the repository's verified combinatorial rank formula: see [A20's forest-basis formula](forest-basis-flag-formula-agent20.md), formula (1). For b in {0,...,k}^V, let s(b)=#{v:b_v>0} and r_-(b) be the maximum rooted spanning forest parent-weight sum. The exact coefficient is

    [T^k] W^-_G(X,T) =
       sum_b (X-1)^s(b) X^(sum_v b_v-r_-(b)-s(b)).

It is an integer Laurent polynomial for every k. Multiplying the formal series by a finite binomial denominator D_G with D_G(X,0)=1 therefore gives an integer Laurent numerator P_G with constant coefficient 1. No rational coefficient issue remains. Equivalently, A20's rational cone decomposition gives the same binomial denominator directly.

The general analytic candidate applies to P_G. Each denominator factor contributes one shifted Dedekind zeta function; these globally meromorphic functions do not alter the maximal right half-plane or the obstruction at its finite real boundary point. The graphical-group class-counting local series is W^-_G(X,X^m T), m=|E(G)|, by the class-counting formula (2) in the same forest-basis proof. Thus its global product is the global negative ask product at s-m, giving the displayed exact shift.

The all-plane condition is precisely that W^-_G is a finite binomial product, because the cyclotomic monomial factors are exactly finite products and quotients of such binomials. The [internally verified Q10.5 record](../../../results/records/rossmann-voll-ask-zeta-forest-formula-q105.md) proves this equivalence to threshold graphs for nonempty G. (A52 proof, exact blob f2c366f33535d1d95366b9e771f269429cfd7390, accepted independently by A82 and A67, with further A123 review.) The graph-global assertion follows.

The same analytic reduction works for the positive-sign W^+_G, over every field after omitting the finitely many primes at which its uniform formula does not apply. This says only that the exact half-plane is given by the residual positive-sign Newton slope; no positive-sign graph classification is asserted. For the actual positive global ask series, finite exceptional local rational factors are meromorphic everywhere and do not affect the conclusion.

## Scope and next action

This corollary settles the all-plane speculation at candidate level and reduces the exact global class-counting half-plane to finite graph/polynomial arithmetic. Its analytic dependency is the unrestricted Q10.6 manuscript, still awaiting independent mathematical review. No new verified result or duplicate original count follows merely by writing this consequence. The cited Q10.5 theorem itself remains internally verified. The exact source passage is in the author PDF text; the previous screenshot retrieval failed. Independent review should check both scope and whether this unnumbered speculation is to be tracked as a distinct original after the analytic review gate.
