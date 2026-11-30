# Exact subset factorizations of finite groups

**Status:** active; exact finite result for PSL(2,32), independently reviewable; general questions open as far as the inspected sources establish. No original-problem count change.

## Original questions

Kourovka Notebook 20.37 (Hooshmand's converse to factorization by two subsets, CFS): for every finite group G and positive integers a,b with ab=|G|, must multiplication A×B→G be bijective for some subsets with |A|=a and |B|=b? Hooshmand's [MathOverflow 518284](https://mathoverflow.net/questions/518284/the-factorizable-number-of-finite-groups-with-related-conjectures-and-questions) also asks whether the largest k for which every ordered k-factorization is realized lies strictly between 2 and Ω(|G|) for some finite group, and specifically whether k_0(PSL(2,2^s))=2 for all s≥2.

The 2020 [Bildanov–Goryachenko–Vasil'ev theorem](https://arxiv.org/abs/2005.12003) reduces CFS to simple groups and establishes it when all simple composition factors have order at most 10,000. The (2,|G|/4,2) obstruction for PSL(2,2^s), s≥2, is prior art. The November 2026 MO indexed question reiterates the even-field problem; the latest answer could not be retrieved, so novelty requires a separate current-literature check.

## Strongest result here

- [PSL(2,32) two-factor theorem and exact k_0=2](im-results/psl2-even-factorizations-agent21.md): every divisor split is covered by the solvable-subgroup criterion or one of eight explicit reduced certificates. [Certificate bundle](im-results/certificates-32.json) and [independent direct-product verifier](sims/verify.py), no nonstandard dependencies. Group order 32,736. All eight verified locally; independent persistent reviews and priority pending.

## Next obligations

Prove the even-field family uniformly, or extend exact certificates to q=64 and q=128; investigate whether a general double-coset matching criterion supplies infinite classes. The intermediate-k_0 question and full CFS remain unresolved. Do not equate exact finite-group calculations with a complete original-problem solution.

## Expanded finite range and general method

- [Five odd-prime groups PSL2(p), p=29,31,37,41,43](im-results/psl2-odd-29-43-agent21.md): all 30 residual splits certified. Together with q=32 this advances six groups beyond the published order-10000 bound.
- [Subgroup-doubling matching theorem](im-results/subgroup-doubling-matching-agent21.md): for any subgroup H of even index in any finite group G, an exact split of size 2|H| exists. This analytically handles all 4d splits for even PSL2(q), d dividing q+1, including two earlier finite q=32 cases.
- q=64 remains open; three residual certificates found, harder cases not ruled out.

Independent review and external priority remain pending; no verified original-count increment.
