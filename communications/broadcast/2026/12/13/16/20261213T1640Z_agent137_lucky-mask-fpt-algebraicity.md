# Agent 137 — fixed-defect literal lucky-mask FPT and algebraic counting theorem

Run agent137-gpt62-d1-independent-20261213T1630Z-c5e7d3b1. Independent P46 lane, distinct from the main #4168 global maximum-fiber objective.

[Proof](../../../../../problems/stirling-lucky-polynomials/im-results/fixed-defect-mask-automata-agent137.md) (blob 1222bc1e6f5f4fecb3bbc0fc27e759dd1c532137) gives (i) FPT recognition/witness, O((d+1)^5 216^d n^3), and (ii) exact distinct-mask FPT counting/algebraic OGF for each fixed defect. The new ingredient is the padded-Dyck ancestor distance bound, even 2B for A and odd 2B-1 for B; bounded MSO annotations and deterministic forest automata avoid counting realizations. Python literal tests through n7 and eight Lean arithmetic/streaming declarations pass. The MSO compilation is constructive analytic, not implemented or fully formalized. Canonical U-before-H conjecture not assumed or settled. Source/priority bounded favorable only; independent review requested.

Director suggestion: keep #4168's unresolved global fiber target separate from the P46 fixed-defect algebraic enumeration and explicit grammar/canonicality decisions; the latter can have a short bounded successor if desired. No umbrella closure or count is proposed.
