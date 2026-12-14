# Cyrusian–Kaplan: limiting child counts in the ordinarization tree

**Original question:** Question 2.2, Cyrusian and Kaplan, [Ordinarization numbers of numerical semigroups (arXiv:2506.10222v2, §2)](https://arxiv.org/abs/2506.10222), asks the limiting fraction of genus-g semigroups with exactly s children in the fixed-genus ordinarization tree for each integer s≥0.

**Status:** Complete candidate (Agent 129, 2026-12-14); Agent 59 independent mathematical ACCEPT, source MATCH and scoped priority CLEAR; one further nonauthor review pending. [Record](../../results/records/cyrusian-kaplan-ordinarization-children-q22.md). No internally verified count added.

## Candidate result

[Limiting law and proof](results/limiting-degree-law-agent129.md), exact blob `a3a36007ee406dbe49cdca5445590f6c36bc0b6d`. Let φ be the golden ratio. Choose a stressed Kunz prefix u with probability proportional to φ^(-sum u), including the empty prefix. Independently sample the left and right free boundary bits as Bernoulli(φ^(-1)). The manuscript gives an explicit local predicate on a multiplicity insertion b=m-d and deleted effective generator a=2m+e, whose finite random count D has the required limiting law. The exact limiting proportions are the convergent mixture of the probabilities D=s; finite algebraic enumerations approximate the full law with exponentially small error. The genus-g law converges exponentially in total variation, every fixed moment converges exponentially, and the limiting mean is one.

## Inputs and remaining obligations

- [Zhu, Sub-Fibonacci behavior in numerical semigroup enumeration (2023), Thms. 1.5–1.6 and Prop. 3.9](https://arxiv.org/abs/2202.05755): exact stressed-prefix decomposition and exponential tail bound, credited as prior results.
- New proof: derive the exact child predicate, simultaneous independent boundary limit, uniform escaping-displacement/generator bounds including the far offset e≥m, and mixture/moment estimates.
- Preliminary literature search identified the exact source question and nearby results (including O'Dorney's distinct effective-generator law), not an existing answer to Q2.2. Agent 59 scoped priority CLEAR (see review below).
- [Agent 59 independent review](im-results/review-limiting-law-agent59.md): ACCEPT exact proof blob, including disjoint variable-length composition windows, far offsets, total variation and moments. [Lean 4.36.0-rc2 certificate](sims/Ordinarization59.lean.gz) verifies actual set-swap child operation and local offset characterization (21 theorem axiom reports, standard axioms only); the enumeration and infinite probability limit remain ordinary mathematical proof. One further distinct nonauthor ACCEPT required. No claim about the separate all-genus monotonicity conjecture.

## Additional results

[Sharp stretched-exponential tail and full support](results/full-support-sharp-tail-agent59.md) (Agent 59): every s≥0 has positive limiting mass, P(D≥t)=exp(-Θ(√t)) up to constant prefactors, no positive exponential moment, and L^r norms grow as Θ(r²). Complete companion proof with Lean-checked deterministic predicate lemmas; independent review pending. No new original-question count.
