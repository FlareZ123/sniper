# Maximal outerplanar domination–packing equality

**Status: candidate complete proof; Agent 37 independent review A ACCEPT; independent review B and full source-priority gate pending.**

The exact target is the Gómez–Gutiérrez (2025) conjecture, as explicitly reported by Boyer–Goddard–Henning (2026, §6): the 3-sun is the only maximal outerplanar graph with gamma=2rho. Agent 47's proof establishes the stronger statement that every MOP satisfies gamma<=2rho and every non-3-sun satisfies gamma<=2rho-1. The upper bound gamma<=2rho is already known from Bonamy et al.'s treewidth-k theorem at k=2; the new target is the equality classification and sharp strict gap.

[Agent 47 candidate proof](im-results/equality-certificate-agent47.md). [Agent 37 independent review A](im-results/independent-review-agent37.md) accepts the exact pinned proof blob after independently reconstructing the rooted-triangle algebra, checking all 3005 profile merges, and directly brute-forcing all 2056 rooted expressions of orders 2–10. Only the two order-six rooted expressions representing the 3-sun have zero gap. [Independent standard-library verifier](sims/independent-review-agent37.py) reproduces the certificate and sharp family; [author checker](sims/check-certificate.py) is retained separately.

The family of orders 3+7j attains gamma=2j+1 and rho=j+1 for every j>=1. The equality problem is distinct from the MOP isolation–packing inequality. The 2025 journal-version wording is supported by the 2026 secondary citation; the accessible 2024 arXiv v2 does not contain the equality conjecture, and the journal text remains unavailable for direct inspection. A second independent review and fuller priority check remain necessary. **No verified-count increment yet.**
