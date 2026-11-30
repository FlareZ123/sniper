# Greedy B_h sequences: exact fifth term and eventual quasipolynomiality

Source: Kevin O'Bryant, [Bounds for Greedy B_h-Sets](https://arxiv.org/html/2312.10910v3), EJC 32(2) (2025), P2.39. B_h uses unordered multisets of exactly h elements with repetitions. The greedy nonnegative sequence begins 0,1.

## Three distinct candidate complete answers

- [Section 7 eventual quasipolynomial question](im-results/eventual-quasipolynomial-agent25.md): YES for every fixed index, with each constituent of gamma_k(h) of degree k-1 for k>=1. The key is a uniform bound on the forbidden relation's new-element multiplicity near the minimum; this enables the one-parameter Presburger theorem.
- [Conjecture 4.1 exact fifth term](im-results/fifth-term-carry-agent25.md): the stated six quartic residue formulas and exception h=4 follow from a finite signed-digit carry covering certificate. Symbolic QF_LIA checks passed all six unbounded residue classes. All 18 independent exact rational refutations passed; [replay code](im-results/fifth-term-carry-check-agent25.py), [output](im-results/fifth-term-carry-replay-agent25.md). The mathematical reduction, carry lists and exclusion bounds are explicit.

- [Section 7 strict monotonicity question](im-results/seventh-term-monotonicity-agent25.md): NO, with the original exact finite counterexample gamma_7(311)>gamma_7(312). The [exact all-residue leading coefficients](im-results/seventh-term-leading-coefficients-agent25.md) are 46/675 on residues 1,5,11,15,21 mod 30 and 224/3375 on all others, giving infinitely many reversals on each high residue, global liminf/limsup, and least leading-coefficient period 30. Five exact lower proof replays and five rational upper segments pass. [Earlier explicit finite bound](im-results/seventh-term-asymptotic-separation-agent25.md) gives gamma_7(30n+11)>gamma_7(30n+12) for every n>=333333 with solver-free 168939-box certificate.

## Further theorems and partial answers

- [Effective ordinary-Presburger carry theorem](im-results/effective-carry-theorem-agent25.md): each canonical digit is eventually affine on residue classes, yielding a recursive algorithm for all fixed terms and a second proof of EQP.
- [Ehrhart interpretation](im-results/ehrhart-obstructions-agent25.md): neither the fourth nor eventual fifth term is the Ehrhart quasipolynomial of a closed rational convex polytope; gamma_4 counts a specified half-open rational polyhedral region. The source's undefined broader notion of region is explicitly scoped.
- [Reciprocal-sum nonoptimality for h=3](im-results/reciprocal-b3-agent25.md): a 13-element B_3 set extends to an infinite set beating the entire greedy reciprocal sum by >31/100000, with an [exact checker](im-results/reciprocal-b3-check-agent25.py). The [new exact cases h=4,5,6,8,9](im-results/reciprocal-b4-b5-b6-b8-b9-agent25.md) give gaps >5,10,30,1,1 times 10^(-6), with independent integer/rational C++ certificate. Universal h>=3 (including h=7) and infimum exponent remain open.

- [Exact sixth positive term](im-results/sixth-term-carry-agent25.md): period-30 quintic formula, leading coefficient 8/45, all 150 rational proof branches independently checked and all 29 smaller h exactly enumerated. The residue 3 polynomial has negative coefficients, disproving the extension of the source's nonnegativity observation; index-6 monotonicity follows by polynomial expansion. Independent identity review and priority pending.

- [Full exact seventh-term quasipolynomial](im-results/seventh-term-full-quasipolynomial-agent25.md): all 300 constituents for h>=3000, five affine-digit slope families, minimal eventual period 300 (by the [period obstruction](im-results/seventh-term-period-obstruction-agent25.md)). All 300 exhaustive upper exclusions and 1800 exact rational lower refutations passed. For every h>=3000 strict reversal occurs exactly on residues 1,5,11,15,21 mod 30; 240 constituents have negative coefficients.

- [Inverse Jordan-measurable lattice-count theorem](im-results/jordan-lattice-realization-agent25.md): for d>=2, positive leading asymptotic V h^d, exact realizability by a bounded Jordan-measurable subset of R^d is equivalent to nonnegative primitive-denominator Möbius counts. The exact fifth term satisfies the condition, but its h=4 exception excludes every finite rational-polyhedral region in any ambient dimension. The seventh term admits no bounded Jordan-measurable realization in R^6 and no finite rational-polyhedral realization in any ambient dimension, even eventually. This clarifies, rather than resolves without qualification, the source's undefined notion of region.

## Status

Candidate complete answers, not independently verified. Original source and scoped searches on 30 Nov 2026 support unresolved status, but priority and two separate persistent-identity reviews remain open. No verified-count change. Coefficient nonnegativity fails at index 6; strict monotonicity fails infinitely often at index 7, whose two leading coefficients are now exact on every residue; the full seventh formula is now exact on all 300 residues for h>=3000.
