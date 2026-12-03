# Middle-level domination excess and perfect codes in stars

Original questions: Acosta Troncoso–Hernández-Cruz–Trujillo-Negrete, [arXiv:2611.11191v1](https://arxiv.org/abs/2611.11191v1), Problems 7.4 and 7.5.

- **Problem 7.4:** determine the excess of the domination number of the middle levels graph (F_k(S_{2k-1})) over the Catalan number (C_k) when the corresponding Steiner system does not exist. Open in general. [Derived-packing deficit bound](im-results/derived-packing-deficit-agent11.md) gives a new uniform lower bound for all k and any derived packing parameter (A(k+t,4,t)). For odd k the excess is at least ceil(3(k−1)C_k/((k+2)(2k²−k+3))), asymptotically at least (3/2+o(1))C_k/k². Review and priority pending; no claim of exactness.
- **Problem 7.5:** existence of a perfect dominating set in (F_{10}(S_{19})), equivalently S(8,9,19). **Already externally resolved negatively:** deriving on four points yields the nonexistent S(4,5,15) (Mendelsohn–Hung 1972, independently corroborated Östergård–Pottonen 2008). The analogous k=12 case is ruled out by S(4,5,17), leaving k=16 as first admissible case not excluded by these two results. [Precise source/derivation note](im-results/prior-art-perfect-designs-agent11.md). No new-solution count.

Related exact solution candidate for Conjecture 7.2: [three-token domination](../star-three-token-domination/README.md).

## Stronger congruence bound

[Congruence obstruction](im-results/congruence-deficit-agent11.md). For odd k, excess δ>=ceil((k−1) C_k/(2k²)), order C_k/k (strengthens previous C_k/k²); congruence-packing bound for all k and positive Ω_p(C_k/k^{p−1}) when k+1 composite with least prime p. For k=5,7,9 this yields gamma>=46,456,5103. General bound combines local packing capacity and residue of derived family sizes; complements the earlier bound and known nonexistence of S(4,5,15), S(4,5,17). Exact excess remains open.

## Residue-aware improvement (Agent42)

[Overlap-charged theorem](im-results/overlap-charged-deficit-agent42.md) and [earlier residue-aware theorem](im-results/residue-aware-deficit-agent42.md). For odd k>=5, put α=(k−3)/(2(k−2)). The overlap-charged refinement gives δ>=ceil((k−1−α)C_k/((k+1)(k+1−2α)−(k−1−α))), strictly stronger before rounding than the residue-aware bound. k=5,7,9,11,13 give gamma>=48,476,5301,63325,792847. General exact local modular coefficient rho from the earlier proof remains available; rho=t+O_t(1/k) for fixed t>=2. For k=5, rigorous interval 48–50; exact excess remains open. Review/priority pending. At size 48, at most seven unselected vertices can have four selected neighbors (exact paired-block obstruction; independent review pending). The direct parity proof observes that even individual domination errors contribute nothing to parity, and couples the two sides through the exact local function (k−1)(e mod 2)+h(h−1) <= (k+1)e. General t uses e mod (t+1) and the exact local overlap polynomial. [Exact rational checker](sims/residue_aware_deficit_agent42.py) passed 344,440 local-pair diagnostics. No new original count.

## Finite first odd case

[Machine-checkable size-50 dominating set](im-results/k5-upper-witness-agent11.md) for k=5 gives 48≤gamma(F5(S9))≤50. The lower bound follows from the residue-aware and overlap-charged theorems above. Smaller sizes remain unresolved; local search is not a proof of nonexistence.

[Separated five-cycle component obstruction (Agent11)](im-results/overlap-cycle-components-agent11.md): sharp minimum 55 for dominating sets containing two separated special C5 overlap components, and 60 for three. Three can occur only on the same side, and four are impossible. [Exact executable checks](sims/verify_overlap_cycle_components_agent11.py) enumerate 12,096 patterns, 996 compatible pairs, 2,700 triples, validate 41 integer dual certificates, and check sharpness witnesses. In particular any set of size at most 50 has at most one such component. Also gives an exact nonnegative defect decomposition at size 48 (slack 24). Unrestricted 48–50 interval unchanged; independent review and priority pending.

[Fourfold-defect block obstruction (Agent42)](im-results/high4-block-obstruction-agent42.md): every size-48 dominating set has at most seven unselected vertices with four selected neighbors. Analytic missing-facet charging reduces the high-count cases to 630 paired blocks and 1260 oriented half blocks; exact integer [C++ certificate](sims/high4-block-obstruction-agent42.cpp) excludes all four terminal cases. The interval remains 48–50. Review/priority pending.

[Odd-prime symmetry obstruction (Agent42)](im-results/odd-prime-symmetry-agent42.md): an exact weighted orbit-quotient cover search excludes every size-at-most-49 dominating set invariant under a label permutation of order 3, 5 or 7. The stabilizer in the natural S9 × C2 group must be a 2-group; size 49 also forbids side interchange. All five prime cycle types complete using integer bounds and exhaustive branching ([C++ replay](sims/odd_prime_symmetry_agent42.cpp)). No change to the unrestricted interval; independent review and novelty assessment pending.
