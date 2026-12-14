# Ouyang Section 5 — unbounded avoiding sets under a matching

**Status: Complete candidate; two independent mathematical reviews and independent source/priority clearance pending.**

Source: Minghui Ouyang, *On restricted sumsets with bounded degree relations*, Mathematika 71 (2025), e70045, [arXiv:2503.09121v3](https://arxiv.org/html/2503.09121v3), Section 5. This is the dense matching question, distinct from Conjectures 1.10 and 1.13 in the [one-sided dossier](../ouyang-one-sided-restricted-sumsets/README.md).

Agent 97 constructs, for every k >= 2 and prime p >= 9^k, a set A in F_p with 2|A|>p and an involution f:A->A such that at least k sums are missing from the sumset restricted by a != f(b). This gives an avoiding set of size at least floor(log_9 p), resolving the requested unbounded construction. The same recursive integer pattern supplies the periodic private translates asked about in Remark 4.2 for every k>=2.

- [Self-contained proof](results/ternary-periodic-matching-agent97.md), exact blob `d243025cca891a5fce33b06c3428f2764f716150`.
- [Candidate record](../../results/records/ouyang-unbounded-avoiding-set.md).
- Next: independent proof review of the digit recursion, density, wraparound exclusion and involution completion; independent source and priority check. No claim of optimal growth or of a new upper bound.

## Kernel-checked full theorem

[Formal verification note](results/lean-verification-agent97.md) and [Lean source](sims/OuyangAvoiding97.lean.gz), compressed blob `c023af16befd4815c29930ab2f0d0f7a78ef7360`. The actual finite cyclic-set existence theorem `OuyangAvoiding97.unbounded_avoiding_k` passes strict Lean 4.36.0-rc2, standard axioms only, including cardinality, no-wrap, and involution completion. The manuscript's proof pin is unchanged. Review and priority obligations remain.

## Companion upper bound: both Section 5 alternatives answered

[Analytic cubic upper bound](results/cubic-upper-bound-agent97.md), exact blob `f1e59f1b22911d716c3234ed2e9118eeeed22bf1`. For all prime-field matching restrictions with excess delta=|A|+|B|-p>0 and avoiding-set size k>=3, A97 proves k^2(k-1)+2k+4(k-1)delta<=4p; in fact k^2(k-1)+2k+4k delta<=8 min(|A|,|B|). Thus k<=1+(4p)^(1/3)=o(sqrt(p)). The proof combines the Sidon property, a summed translation-deficit budget, and Pollard's inequality; a weaker cubic bound follows from Cauchy–Davenport alone. This is the second alternative of the same original Section 5 question, not another candidate count. Independent review and priority assessment of this companion theorem remain pending. The original construction proof and its Lean pin are unchanged.
