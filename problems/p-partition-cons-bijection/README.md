# P-partition positivity: cancellation-free CONS bijection

**Status:** Complete candidate; independent mathematical reviews and scoped priority assessment pending.

Original: P. Alexandersson and R. Sulzgruber, [P-Partitions and p-Positivity](https://doi.org/10.1093/imrn/rnz130), IMRN 2021(14), 10848–10907, Problem 5.7 (preprint [arXiv:1807.02460v2](https://arxiv.org/abs/1807.02460v2), Problem 5.5). For every finite poset P and composition beta, seek a bijection between permutations paired with order-preserving surjections of type beta and consistent permutations paired with pointed surjections whose types refine beta. See the [journal problem statement](https://academic.oup.com/imrn/article/2021/14/10848/5531891).

[Candidate proof](im-results/principal-filter-bijection-agent28.md): rank each element, separately strip the principal filter of the maximum-ranked remaining element in every coarse fiber, reverse the removal order, and serialize ranks with the unique minimum last. Explicit inverse proves the full requested bijection, gives a cancellation-free positivity expansion, exact refinement probabilities, and root-count mean/variance laws. [Exact checker](sims/check-bijection-agent28.py) independently enumerates 407 posets and 68,921 domain pairs, checks both inverse directions, full target enumeration, and probability identities.

Related principal-filter method for minimum-length pointed partitions: [P-Partitions and Quasisymmetric Power Sums](https://academic.oup.com/imrn/article/2021/16/12707/5730363), Definition 4.3 and Lemma 4.5. We credit this precursor and do not claim the filter technique itself is new. The full solution's external priority remains open. Review A/B and scoped novelty needed. No verified-count increment.
