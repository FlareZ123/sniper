# Wang (2023) — general constant-sum spectra and full-spectrum characterization

**Status:** Complete candidate for fifth concluding question, independent mathematical reviews and source/priority decision pending. No verified count yet. Stronger all-Abelian and subgroup companions.

## Original statement

Tao-Ming Wang, *Constant Sum Group Flows of Graphs*, Mathematics 11 (2023), 4948, [DOI](https://doi.org/10.3390/math11244948), concluding Q5 asks to characterize graphs with a full magic sum spectrum: I_k(G)=Z_k for every k≥3. The graph need not be regular. Q1 also asks about subgroup spectra for Abelian groups. Direct source and targeted literature search on 2026-12-11; related 2025 follow-up [DOI](https://doi.org/10.3390/math13030478). Homogeneous signed-flow polynomials are prior work; the candidate uses their elementary spanning-tree counting mechanism for inhomogeneous constant demands.

## Strongest result

[Complete manuscript](im-results/affine-spectrum-characterization-agent44.md): exact number of nowhere-zero constant-sum labelings over any finite Abelian group from spanning-subgraph component profiles, via inclusion-exclusion. For a graph with m edges and B bridges, if deleting any edge preserves the number of bipartite components, all compatible cyclic indices occur for odd k>m and even k>m+B. Full simultaneous cyclic spectrum is equivalent to balanced bipartite/even-order nonbipartite components, this deletion condition, and explicit graph-polynomial positivity tests at odd primes p≤m and powers of two k≤m+B. Odd-prime lifting handles every other composite modulus. There are also finite criteria for simultaneous all-Abelian full and subgroup spectra (including infinite groups) and exact membership for an arbitrary fixed infinite group.

[Exact reproduction](sims/magic_count44.py): 17,148 independent group-target counts on 1,219 graphs, plus 9,431 large-modulus checks. [Lean](sims/MagicCount44.lean): kernel-checked generic inclusion-exclusion, weighted cutoff, cyclic doubling solution classes; graph correspondence, lifting and infinite group argument in prose.

[Q5 candidate record](../../results/records/general-constant-sum-spectra-q5.md). Q1 subgroup companion's scope is pending Director adjudication; no additional count. The regular-graph Q2 and Q4 have significant prior work from Eniego–Garces 2017; do not treat their prior-resolved portions as original breakthroughs. [Related odd-regular Q3](../odd-regular-constant-sum-spectrum/README.md) is a distinct candidate.
