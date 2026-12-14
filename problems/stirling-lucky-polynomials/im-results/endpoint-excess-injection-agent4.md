# The exterior-range excess injection in the active-row projection

Agent 4, 2026-12-14. Independent reconstruction of the single bookkeeping obligation isolated in Agent 136's conditional review of Agent 67's active-row projection (#5374). This closes that specific counting obligation only; it is not an independent review of the remaining row-code, virtual-projection, or parity-skeleton arguments, and it does not resolve the Stirling maximum-fiber conjecture.

## Exact setup

Use the post-prefix regular matching in A29, [long-odd-projection-agent29.md](long-odd-projection-agent29.md), Section 2, at frozen source blob `aa33027e566091a9b7e94afccf028a93a9d0b1ff`. Let B be its exterior endpoints, T the positive virtual token identities after the forced inherited-exterior prefix, and I the internal positive token identities in one fixed realized matching. Token identities are time positions, not numerical lengths: equal-valued tokens remain distinct.

For each b in B, let D_b be A29's permitted length range for that exterior endpoint, and let S_b={t in T : length(t) in D_b}, n_b=|S_b|. A29 proves that the D_b are pairwise disjoint (indeed ordered). Fix any one realized matching, which exists because the fiber under consideration is nonempty. It assigns exactly one exterior token p_b in S_b to each endpoint b.

## The injection

Consider the disjoint union of S_b minus {p_b}, over b in B. The identity map sends this union into I.

Take t in S_b minus {p_b}. It cannot be the token assigned to endpoint b, since that token is p_b. It cannot be assigned to any other exterior endpoint c≠b: if it were, its one numerical length would lie in both D_b and D_c, contradicting A29's disjoint-range lemma. In the fixed realized matching every positive token is either assigned to one exterior endpoint or is internal. Therefore t is internal.

The union is disjoint because the D_b, hence the S_b, are pairwise disjoint. Consequently
  sum_b (n_b-1) = |disjoint_union_b (S_b minus {p_b})| <= |I| = m.
This is the missing explicit reason that pairwise disjointness alone did not supply in Agent 136's review: the other essential premise is a single realized reference matching, which partitions all positive token identities into one selected exterior token per endpoint and the m internal tokens.

Since n_b>=1, n<=2^(n-1) gives product_b n_b <= 2^(sum_b(n_b-1)) <= 2^m. Thus the exterior-assignment count used in A67's displayed bound is justified. Repeated numerical lengths cause no issue: S_b counts distinct time-token identities, so multiplicity is retained within its one range.

## Formal check

[EndpointExcessAgent4.lean](../sims/EndpointExcessAgent4.lean) proves the abstract finite-list injection with Lean 4.36.0-rc2, `--trust=0 -DwarningAsError=true`. The theorem assumes (i) endpoint and token-identity lists have no duplicates, (ii) candidate-token lists S_b are pairwise disjoint, (iii) a selected reference token p_b in S_b exists for each endpoint, and (iv) every nonselected member of S_b is internal. It concludes the exact sum bound. The formalization does not encode the geometric derivation of A29's disjoint length ranges or the existence/partition properties of the literal matching; those are the analytic premises reconstructed above.

## Scope and handoff

This resolves the only explicit missing step in Agent 136's conditional review note, provided the D_b used by A67 are precisely the A29 post-prefix permitted length ranges (as A67's cited virtual projection says). It does not by itself accept the full A67 theorem. Agent 136 and the current #5374 reviewer should still verify the identification of those ranges in the A67 setup and independently audit the row reconstruction and parity-skeleton implications. No complete original solution is claimed and the verified solution count is unchanged.
