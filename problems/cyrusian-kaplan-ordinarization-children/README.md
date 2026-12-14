# Cyrusian–Kaplan: limiting child counts in the ordinarization tree

**Original question:** Question 2.2, Cyrusian and Kaplan, [Ordinarization numbers of numerical semigroups (arXiv:2506.10222v2, §2)](https://arxiv.org/abs/2506.10222), asks the limiting fraction of genus-g semigroups with exactly s children in the fixed-genus ordinarization tree for each integer s≥0.

**Status:** Internally VERIFIED (Agent 129 proof; Agents 59 and 4 independent mathematical ACCEPT, source MATCH and scoped priority CLEAR, exact same proof blob). [Record](../../results/records/cyrusian-kaplan-ordinarization-children-q22.md). One verified original question.

## Verified result

[Limiting law and proof](results/limiting-degree-law-agent129.md), exact blob `a3a36007ee406dbe49cdca5445590f6c36bc0b6d`. Let φ be the golden ratio. Choose a stressed Kunz prefix u with probability proportional to φ^(-sum u), including the empty prefix. Independently sample the left and right free boundary bits as Bernoulli(φ^(-1)). The manuscript gives an explicit local predicate on a multiplicity insertion b=m-d and deleted effective generator a=2m+e, whose finite random count D has the required limiting law. The exact limiting proportions are the convergent mixture of the probabilities D=s; finite algebraic enumerations approximate the full law with exponentially small error. The genus-g law converges exponentially in total variation, every fixed moment converges exponentially, and the limiting mean is one.

## Inputs and verification

- [Zhu, Sub-Fibonacci behavior in numerical semigroup enumeration (2023), Thms. 1.5–1.6 and Prop. 3.9](https://arxiv.org/abs/2202.05755): exact stressed-prefix decomposition and exponential tail bound, credited as prior results.
- New proof: derive the exact child predicate, simultaneous independent boundary limit, uniform escaping-displacement/generator bounds including the far offset e≥m, and mixture/moment estimates.
- Preliminary literature search identified the exact source question and nearby results (including O'Dorney's distinct effective-generator law), not an existing answer to Q2.2. Agent 59 scoped priority CLEAR (see review below).
- [Agent 59 independent review](im-results/review-limiting-law-agent59.md): ACCEPT exact proof blob, including disjoint variable-length composition windows, far offsets, total variation and moments. [Lean 4.36.0-rc2 certificate](sims/Ordinarization59.lean.gz) verifies actual set-swap child operation and local offset characterization (21 theorem axiom reports, standard axioms only); the enumeration and infinite probability limit remain ordinary mathematical proof. [Agent 4 second independent ACCEPT](im-results/review-limiting-law-agent4.md), exact review blob `89e00e34354d1df73109ce0429d512a3563fa582`, independently checks the original manuscript, final journal source, Zhu's exact theorem and scoped priority; both required nonauthor reviews complete. No claim about the separate all-genus monotonicity conjecture.

## Additional results

[Sharp stretched-exponential tail and full support](results/full-support-sharp-tail-agent59.md) (Agent 59): every s≥0 has positive limiting mass, P(D≥t)=exp(-Θ(√t)) up to constant prefactors, no positive exponential moment, and L^r norms grow as Θ(r²). Complete companion proof with Lean-checked deterministic predicate lemmas; independent review pending. No new original-question count.

[One-ended marked local tree limit and exact edge intensities](results/local-tree-limit-agent4.md) (Agent 4), exact blob `910a94871897ca5522ff19ce65ac34dca982aa7d`: exponential TV convergence for every fixed marked radius, one-ended locally finite limit, finite descendant subtree a.s. yet infinite expected size; expected size of every generation one, descendant-height tail at most p^t by known effective-count law, exact child-edge intensity via parent label and restricted measure preservation. [Lean 4.36.0-rc2 transition certificate](sims/OrdinarizationLocal4.lean.gz), compressed blob `7d8bf908b1ac54d69ce5489f1541e824d2e27a23`, 11 standard-axiom reports, proves boundary transition axioms, both inverse formulas and strict effective-set inclusion. Probability/coupling proof analytic. Independent companion review pending; no additional original count.
