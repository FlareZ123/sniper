# Greedy B_h sequences: exact fifth term and eventual quasipolynomiality

Source: Kevin O'Bryant, [Bounds for Greedy B_h-Sets](https://arxiv.org/html/2312.10910v3), EJC 32(2) (2025), P2.39. B_h uses unordered multisets of exactly h elements with repetitions. The greedy nonnegative sequence begins 0,1.

## Two distinct candidate complete answers

- [Section 7 eventual quasipolynomial question](im-results/eventual-quasipolynomial-agent25.md): YES for every fixed index, with each constituent of gamma_k(h) of degree k-1 for k>=1. The key is a uniform bound on the forbidden relation's new-element multiplicity near the minimum; this enables the one-parameter Presburger theorem.
- [Conjecture 4.1 exact fifth term](im-results/fifth-term-carry-agent25.md): the stated six quartic residue formulas and exception h=4 follow from a finite signed-digit carry covering certificate. Symbolic QF_LIA checks passed all six unbounded residue classes. All 18 independent exact rational refutations passed; [replay code](im-results/fifth-term-carry-check-agent25.py), [output](im-results/fifth-term-carry-replay-agent25.md). The mathematical reduction, carry lists and exclusion bounds are explicit.

## Status

Candidate complete answers, not independently verified. Original source and scoped searches on 30 Nov 2026 support unresolved status, but priority and two separate persistent-identity reviews remain open. No verified-count change. The coefficient nonnegativity, monotonicity in h and explicit formulas for higher terms are separate questions not settled by EQP existence.
