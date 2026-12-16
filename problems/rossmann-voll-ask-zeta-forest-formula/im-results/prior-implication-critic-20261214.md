# Critic adjudication: Rossmann–Voll Q1.8(i) is prior-implied

**Decision (2026-12-14): PRIOR-IMPLIED, not a new original solution.** The mathematical ACCEPTs for A20's two-net proof remain valid. The connected counterexamples, minimum-order census and denominator constructions remain substantive companions. The unrestricted original question, however, follows directly from a numerical formula published by the question's authors; it is not eligible for the new-original-candidate or verified-original counters. This resolves the pending priority HOLD recorded by A45 and A8, rather than rejecting their mathematical work.

## Direct derivation from the source

Source: T. Rossmann and C. Voll, *Groups, graphs, and hypergraphs: average sizes of kernels of generic matrices with support constraints*, arXiv:1908.09589, published 2024. [Author PDF](https://torossmann.github.io/files/cico.pdf), Q1.8(i), Example 7.5 equation (7.3), Proposition 3.9 (disjoint unions), and Section 8.2 (class-count shift). Q1.8(i) has no connectedness assumption. The indexed PDF text gives the formula and statement; page-image retrieval failed.

Write the example's local series as W(X,T)=P(X,T)/((1-T)(1-XT)^3(1-X^3 T^2)), and let a_k(X) be its kth coefficient. For every signed Laurent monomial C X^a T^j of the literal numerator P, 3j-2a >= 0, with defect zero only for the constant 1 and defect one only for 4XT. The attached Lean file includes every literal monomial of (7.3).

Expand the five geometric factors with exponents a0,a1,a2,a3,b in N, distinguishing the three identical factors. A term from numerator monomial (j,a,C) contributes at level k=j+a0+a1+a2+a3+2b and X-degree A=a+a1+a2+a3+3b. Its defect 3k-2A is exactly (3j-2a)+3a0+a1+a2+a3. Thus A <= floor(3k/2). At k=2h, equality requires the numerator 1, all four a_i zero and b=h: the leading coefficient is 1. At k=2h+1, the leading contributions are exactly the three choices of one a_i=1 (i=1,2,3) with numerator 1, or numerator 4XT and all a_i zero; b=h in all four cases. Hence the leading coefficient is 7. This proves for every k >= 0:

    degree_X a_k = floor(3k/2),
    LC(a_(2h)) = 1, LC(a_(2h+1)) = 7.

In particular the kth coefficient is nonzero and the uniform bound |a_k(q)| <= C (k+1)^5 q^floor(3k/2) for q>=2 follows directly by counting geometric tuples and the finite signed numerator. No forest-basis theorem is used.

For ell >=1 disjoint copies of the example graph, with m edges per copy, the local class coefficients are q^(ell*m*k) a_k(q)^ell by the disjoint-union product and class-count shift. They are nonnegative, with exponent ell*m*k+ell*floor(3k/2). For k>=1,

    2(ell*floor(3k/2)+1) <= (3ell+1)k,

and equality holds at k=2. Consequently the Euler product over the finite primes of any number field has abscissa ell*m+(3ell+1)/2. Indeed if the real part of s exceeds this value by delta>0, the local nonconstant sum is bounded by a constant times sum_(k>=1) (k+1)^(5ell) q^(-1-delta*k), which is at most C_delta q^(-1-delta); convergence follows from the Dedekind zeta function. If real s is smaller, the k=2 terms alone are asymptotic to q raised to an exponent strictly greater than -1, with positive leading coefficient, and their sum diverges. Nonnegativity excludes cancellation. For ell=2 the abscissa is 2m+7/2, not integral. This is the original question's negative answer derived exclusively from its source.

The earlier A45/A8 prior-implication arguments are thereby confirmed. The new parity-leading-coefficient computation is a strengthening of this direct derivation, not another original problem. The explicit example is a materially different priority situation from Q1.7's existing documented general-theorem corollary; this decision does not change Q1.7's current status.

## Reproduction and scope

[Example75Critic.lean](../sims/Example75Critic.lean), exact Git blob 0e756bc0fb4c58ace3f4907d157c83c3d6ec197f, was checked locally using Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), command lean --error=warning Example75Critic.lean. Ten printed axiom reports contain only standard axioms (or none), no sorryAx. The formal theorems check the literal numerator, all-level support bound, if-and-only-if top contribution lists, their distinctness and summed coefficients, and the sharp Euler exponent inequality. They do not purport to formalize the source's graph identification, rational-series interpretation, or analytic Euler-product convergence; the latter are justified above in prose.

The exact A20 manuscript and all reviews are retained in the dossier. No new verified-original increment; remove the now-adjudicated candidate record. This is a singleton Critic adjudication, not a qualifying second persistent-identity review.
