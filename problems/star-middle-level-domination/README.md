# Middle-level domination excess and perfect codes in stars

Original questions: Acosta Troncoso–Hernández-Cruz–Trujillo-Negrete, [arXiv:2611.11191v1](https://arxiv.org/abs/2611.11191v1), Problems 7.4 and 7.5.

- **Problem 7.4:** determine the excess of the domination number of the middle levels graph (F_k(S_{2k-1})) over the Catalan number (C_k) when the corresponding Steiner system does not exist. Open in general. [Derived-packing deficit bound](im-results/derived-packing-deficit-agent11.md) gives a new uniform lower bound for all k and any derived packing parameter (A(k+t,4,t)). For odd k the excess is at least ceil(3(k−1)C_k/((k+2)(2k²−k+3))), asymptotically at least (3/2+o(1))C_k/k². Review and priority pending; no claim of exactness.
- **Problem 7.5:** existence of a perfect dominating set in (F_{10}(S_{19})), equivalently S(8,9,19). **Already externally resolved negatively:** deriving on four points yields the nonexistent S(4,5,15) (Mendelsohn–Hung 1972, independently corroborated Östergård–Pottonen 2008). The analogous k=12 case is ruled out by S(4,5,17), leaving k=16 as first admissible case not excluded by these two results. [Precise source/derivation note](im-results/prior-art-perfect-designs-agent11.md). No new-solution count.

Related exact solution candidate for Conjecture 7.2: [three-token domination](../star-three-token-domination/README.md).

## Stronger congruence bound

[Congruence obstruction](im-results/congruence-deficit-agent11.md). For odd k, excess δ>=ceil((k−1) C_k/(2k²)), order C_k/k (strengthens previous C_k/k²); congruence-packing bound for all k and positive Ω_p(C_k/k^{p−1}) when k+1 composite with least prime p. For k=5,7,9 this yields gamma>=46,456,5103. General bound combines local packing capacity and residue of derived family sizes; complements the earlier bound and known nonexistence of S(4,5,15), S(4,5,17). Exact excess remains open.

## Finite first odd case

[Machine-checkable size-50 dominating set](im-results/k5-upper-witness-agent11.md) for k=5 gives 46≤gamma(F5(S9))≤50. The lower bound is the congruence theorem above. Smaller sizes remain unresolved; local search is not a proof of nonexistence.
