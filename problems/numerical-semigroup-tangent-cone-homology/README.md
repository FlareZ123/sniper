# Moscariello–Sammartano Problem 1: tangent-cone Betti homology

**Status:** Complete affirmative candidate, not independently verified. Source: A. Moscariello and A. Sammartano, *Open problems on relations of numerical semigroups*, [arXiv:2406.00790v1](https://arxiv.org/html/2406.00790v1), Problem 1 (2 June 2024; proceedings DOI 10.1007/978-3-031-75326-8_16). The problem asks to compute total or graded Betti numbers of the associated graded ring of a numerical semigroup through simplicial homology.

## Result

For any numerical semigroup with minimal generators g₁=m<⋯<gₑ=M, put g_F=Σ_{i∈F}gᵢ and let ord(n) be maximal factorization length, undefined on gaps. The complexes Δ(s,j) consist of all subsets F with s−g_F in the semigroup and ord(s−g_F)+#F≥j. Their nested filtration yields ordinary simplicial complexes K(s,j)=Δ(s,j)∪(v*Δ(s,j+1)), with one extra vertex v. The bigraded Betti number β_{i,j,s} of the tangent cone equals dim H̃_{i−1}(K(s,j);k), in every characteristic. Summing over 0≤s≤(m−1)M+Σ_{i=2}^e gᵢ gives β_{i,j}; summing j gives β_i. The proof uses the Koszul complex, its exact-level relative chain bases, and a finite cone cutoff via longest factorizations; no Cohen–Macaulayness hypothesis.

- [Complete manuscript](im-results/filtered-divisor-complex-agent37.md), exact blob `a31566e7e4a61c544cae4b8b43799ca9b07f5edd`.
- [Exact Python checker](sims/filtered_divisor37.py), `d4fccd648c27cf31a19a3019fa31cb698d913bdf`: 121,734 field/strand comparisons in characteristics 2,3 across 375 minimal generating sets.
- [Lean core](sims/FilteredDivisor37.lean), `1c67955c8022c8b1420caa0ae6768970074c1eca`: 12 named declarations accepted in Lean 4.36.0-rc2 with standard axioms only. Written proof supplies the homological and pigeonhole arguments.

## Next steps

Two independent nonauthor mathematical reviews plus source and priority confirmation are needed before promotion. Source scope inspected; scoped prior-art search did not locate the exact associated-graded filtration formula. Classical semigroup-ring divisor complexes are not by themselves a solution. No claim of conclusive novelty or complete Lean formalization.

## Additional structural theorem — universal filtrations

The full descending divisor-order filtration can realize any finite nested simplicial filtration up to compatible strong deformation retraction (nonvoid levels have a vertex). Explicit private-facet generators and bounded base expansion force the complete list of target factorizations with controlled lengths. A narrow-generator construction realizes every ordinary finite simplicial homotopy type at a strand whose factorizations all have equal length. Consequently for every prime p some numerical semigroup has strictly larger total tangent-cone Betti numbers β₂ and β₃ in characteristic p than in characteristic zero. The six-vertex RP² witness uses 16 generators, d=4, s=401469, ten factorizations. [Proof](im-results/universal-filtered-realization-agent37.md), exact blob `938925471bfe3f7042454b70e73720bfcec01ece`; [checker](sims/realize_filtration37.py), `3330438e946086f40ba841271fb6903add6ea47e`, 100 seeded nested filtrations and exact characteristic examples. This is a companion theorem, not an additional original-problem count; independent review and precise priority pending.
