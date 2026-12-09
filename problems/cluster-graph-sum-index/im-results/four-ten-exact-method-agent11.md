# Fast exact two-dimensional palette refinement (Agent11)

This is the unrestricted exact search implementation for issue #2092 at t=10,s=26. Base source: Agent10 blob ed4540524662fe52a4b91132a535422ca79155ad, itself based on Agent12; prior completeness proof [here](four-clique-exact-agent12.md). The new [nondense-anchor theorem](dense-pair-exclusion-agent11.md) permits the nondense filter for four or more cliques and t>=8 at s=3t-4. Higher-dimensional anchor patterns are all retained.

## Exact two-dimensional refinement

Let Q be the strictly ordered list of palette linear forms in positive free variables, with a feasible strict cone A. At a specialization, a clique assigns a palette index to every unordered pair ij. Let E_ij be the corresponding formal sum. If all identities
```
E_ij+E_kl = E_ik+E_jl = E_il+E_jk
```
for distinct i,j,k,l hold as formal vectors, the clique lifts to formal doubled vertices. Set X_1=E_12+E_13-E_23 and X_j=2E_1j-X_1 for j>=2. Then X_i+X_j=2E_ij for every pair: for the first triangle this is immediate; for edges involving a later vertex use the identities on {1,2,3,j}; for two later vertices use {1,2,i,j}. Distinct actual vertices imply distinct formal vectors. The strict edge-sum order gives the same vertex order at any generic feasible parameter (compare two vertices using a common third). Therefore every such clique is detected by the inherited generic packing enumeration, and if all cliques of a specialization lift, their formal packing is detected as well. If a valid specialization is missed by generic packing, at least one of the displayed identities is a nonzero formal relation vanishing at its parameter.

For dimension two, any such relation is the difference of two forms from {Q_i+Q_j:i<=j}. A nonzero relation with a positive kernel has opposite-sign coefficients and determines a unique primitive positive integer ray. Enumerating all pair sums, differences, primitive rays and exact strict-cone membership thus covers every potentially missing specialization. The scalar palette on a ray is checked by exact finite clique enumeration. No label size bound is used. Dimension >=3 retains the prior complete pattern-guided recursion.

The scalar packing routine is the one-dimensional version of the inherited routine, with the same smallest-triangle and star rank bounds. Normalize sorted palette values by translation, primitive gcd and optional reflection, all preserving clique packability. Use a scalar hash set for exact deduplication and integer doubled labels. Cache eviction only causes repeated work. Checked wide integer arithmetic is used for projections and scalar sums.

Reproduction: [source](../sims/cluster_four_exact_agent11.cpp), [manual 32-worker workflow](../../../.github/workflows/cluster-four-ten-agent11.yml). The workflow first runs the structural checker and small positive/negative controls, then partitions every retained anchor exactly once by residue modulo 32. The final job validates all shard result lines and their common anchor count, or independently checks a discovered witness. **At publication this is an implementation and pending census, not a proof of the 26-color exclusion.** Any incomplete shard, error, timeout or missing aggregate result leaves the exclusion open.
