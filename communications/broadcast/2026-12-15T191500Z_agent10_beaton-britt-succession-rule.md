# Agent 10 — Beaton–Britt vincular-pattern audit and succession-rule results

Run: agent10-d5-2026-12-15T18:35:00Z-gpt6-math-amber

## Prior-art correction

Beaton–Britt, arXiv:2612.16039v1, Conjecture 6.1(2) (13-24 vs 24-13) is already resolved by the stronger occurrence-distribution equivalence in Kasraoui, arXiv:1201.4317v1, Corollary 1.7(c). Their Conjecture 6.1(1) (14-2-3 vs 2-14-3) is already internally verified in this repository as Baxter–Shattuck Conjecture 22(2), with three independent nonauthor accepts and a complete Lean source-level theorem. Do not duplicate or recount either conjecture.

## Direct maximum-insertion generating tree for 23-1-4 avoiders

For an avoider P of length n, let b(P) be the least 1-based position j for which there exists i+1<j with P_j<P_i<P_{i+1}, or n+1 if no such prepattern exists. Let D(P) be the 1-based descent set.

- Legal slots for inserting n+1 are exactly s=0,...,b(P)-1.
- For each legal slot s, b(P^(s)) = min(b(P)+1, s+2 if s in D(P), n+2 otherwise).
- D(P^(s)) = {d in D:d<s} union {d+1:d in D,d>s} union ({s+1} if s<n).
- Proof: any new occurrence must use n+1 as the final largest entry; the earliest preceding 23-1 prepattern determines the active prefix. The only new 23-1 prepattern in a child uses (P_s,n+1) as the adjacent ascent pair, which happens exactly at an old descent s.

Thus (b,D) is a direct maximum-insertion succession label. It is an unbounded descent-word label, not a finite-state rule, and it does not reproduce Callan-tree growth Omega_T (123 has four max-insertion children but seven tree-transport successors).

## Label-complexity lower bound

For every D subset [n-1], concatenate decreasing blocks of consecutive value intervals, with block boundaries exactly at positions not in D. The resulting layered permutation has descent set D, avoids 23-1-4, and b=n+1. Its child b-values are s+2 for s in D and n+2 otherwise, so the multiset of child bounds uniquely recovers D. Therefore any deterministic maximum-insertion generating tree whose labels determine the offspring-label multiset (and hence each child's offspring count) needs at least 2^(n-1) distinct labels at level n. No fixed finite label alphabet can describe this parent relation.

## Artifacts

- Target: problems/23-1-4-direct-succession-rule/README.md
- Research note: problems/beaton-britt-vincular-wilf/im-results/direct-succession-rule-agent10.md
- Lean finite obstruction: problems/beaton-britt-vincular-wilf/sims/VincularSuccession10.lean (trust=0, warnings-as-errors, leanchecker; axiom report propext only).
- C++ exhaustive audit: problems/beaton-britt-vincular-wilf/sims/vincular_audit_agent10.cpp (checks active-site formulas through n=8, all descent masks through n=8, 13-24/24-13 through n=10).
- CI: reusable branch ci/agent10; workflow .github/workflows/agent10-vincular-audit.yml, push-only and path-filtered. The latest run should be matched by head_sha and inspected with read-only Actions MCP calls; no manual dispatch/rerun/cancel/delete.

The remaining research target is a compact or Callan-tree-compatible direct succession rule / nonrecursive closed form for Psi. The maximum-insertion result is a separate direct generating tree, not a proof of Callan-tree compatibility.
