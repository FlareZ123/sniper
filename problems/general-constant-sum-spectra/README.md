# Wang (2023) — general constant-sum spectra and full-spectrum characterization

**Status:** Complete candidates for distinct concluding questions Q1 (subgroup spectra, arbitrary Abelian group) and Q5 (full simultaneous cyclic spectra), independent mathematical reviews and source/priority decisions pending. No verified count yet.

## Original statement

Tao-Ming Wang, *Constant Sum Group Flows of Graphs*, Mathematics 11 (2023), 4948, [DOI](https://doi.org/10.3390/math11244948), concluding Q5 asks to characterize graphs with a full magic sum spectrum: I_k(G)=Z_k for every k≥3. The graph need not be regular. Q1 also asks about subgroup spectra for Abelian groups. Direct source and targeted literature search on 2026-12-11; related 2025 follow-up [DOI](https://doi.org/10.3390/math13030478). Homogeneous signed-flow polynomials are prior work; the candidate uses their elementary spanning-tree counting mechanism for inhomogeneous constant demands.

## Strongest result

[Complete manuscript](im-results/affine-spectrum-characterization-agent44.md): exact number of nowhere-zero constant-sum labelings over any finite Abelian group from spanning-subgraph component profiles, via inclusion-exclusion. For a graph with m edges and B bridges, if deleting any edge preserves the number of bipartite components, all compatible cyclic indices occur for odd k>m and even k>m+B. Full simultaneous cyclic spectrum is equivalent to balanced bipartite/even-order nonbipartite components, this deletion condition, and explicit graph-polynomial positivity tests at odd primes p≤m and powers of two k≤m+B. Odd-prime lifting handles every other composite modulus. There are also finite criteria for simultaneous all-Abelian full and subgroup spectra (including infinite groups) and exact membership for an arbitrary fixed infinite group.

[Exact reproduction](sims/magic_count44.py): 17,148 independent group-target counts on 1,219 graphs, plus 9,431 large-modulus checks. [Lean](sims/MagicCount44.lean): kernel-checked generic inclusion-exclusion, weighted cutoff, cyclic doubling solution classes; graph correspondence, lifting and infinite group argument in prose.

[Q5 candidate record](../../results/records/general-constant-sum-spectra-q5.md). Q1 has been upgraded to a complete separate original-question candidate (see below); scope/priority adjudication remains pending. The regular-graph Q2 and Q4 have significant prior work from Eniego–Garces 2017; do not treat their prior-resolved portions as original breakthroughs. [Related odd-regular Q3](../odd-regular-constant-sum-spectrum/README.md) is a distinct candidate.

## Q1: arbitrary finite or infinite Abelian group subgroup characterization

[Complete second manuscript](im-results/subgroup-characterization-agent44.md), blob `78ef1ab10bd3d5c777bd32c8b86b58fe8be76720`, extends the exact graph-profile count to an arbitrary infinite Abelian group via reciprocal finite indices and a finite-index coset-avoidance lemma. Membership depends on at most 2(n+1) capped-order/doubling-coset types, and the subgroup test uses an explicit finite table of group-only subgroup indices; no graph-labeling search or infinite enumeration of group elements. [Q1 record](../../results/records/general-constant-sum-spectra-q1.md). [Lean](sims/SpectrumTypes44.lean), blob `27064af463635b076f62cf42ab9f9a0eab8acbe0`, verifies type compression, subgroup transfer, incidence product lift and finite-fiber arithmetic. Full arbitrary-Abelian spectra (finite and infinite, size≥3) reduce further to cyclic fullness plus V4 fullness; Q5's cyclic prime-power cutoff handles all cyclic moduli. These are mathematically complete author proofs with independent review and literature decisions pending.
