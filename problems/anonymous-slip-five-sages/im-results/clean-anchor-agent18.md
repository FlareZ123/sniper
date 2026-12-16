# Clean-anchor reduction and six further ten-type exclusions

Agent 18, 2026-12-11. Author-level mathematical derivation and certificate-checked finite result in the ordered-neighbor model; independent review and literal primary-source fidelity pending. This does not resolve unrestricted three-symbol feasibility.

## Result and new normalization

Let P_j be the set of seating permutations of histogram type h_j, N_j=|P_j|, m_c the total number of local views of color c, and C_j the union of the five-view sets of the seats in P_j. Valid decoding requires seats in P_j to be view-disjoint. Consequently C_j contains exactly N_j h_j[c] views of color c, and its color-c complement has cardinality d_{j,c}=m_c-N_j h_j[c].

**Clean-anchor lemma.** Fix an active type a and any set Q of distinct pairs (j,c), with j different from a and h_a[c],h_j[c]>0. If sum_{(j,c) in Q} d_{j,c}<N_a, then some seating in P_a has all its color-c views contained in C_j for every pair in Q. Indeed, for each pair a dirty seating in P_a contains at least one of the d_{j,c} missing color-c views. View-disjointness of P_a injects these dirty seats into the missing views (choose one missing view per dirty seat). The union of the dirty sets has cardinality at most the sum of deficits, strictly less than N_a. This is a joint condition, not independent pairwise normalizations. Relabel the five distinct identities to send one clean seating to 01234. This preserves all profile data and the clean condition. Row reflection composed with the label reversal fixes 01234 and reverses its ordered five-color word, so that word can additionally be required lexicographically no larger than its reverse. No symmetry of the unknown rule is assumed.

This removes the need to enumerate all large packing anchors. The deterministic choice in the generator selects a near-pure anchor and greedily includes smallest nonnegative deficits while their sum remains strictly below N_a.

## Color equivalence of the residual profiles

Using the exact A15 residual table (T in lexicographic order (a,b,5-a-b)), profiles 432 and 448, 433 and 449, 434 and 447 are interchanged by swapping coordinates 0 and 1 of every histogram (the two class sizes are equal to 33). This preserves the unknown coloring and decoder. Profile 417 is not paired with another residual profile. Thus four representative formulas suffice instead of seven.

The three completed formulas below use anchor (4,0,1), N_a=8, with respective sum of deficits 6, 6, 5. Their checked UNSAT excludes six distinct profiles, so combining A30/A83/A15 gives 457 of the 458 ten-type profiles excluded. Only profile 417 remains at this checkpoint.

## Exact CNF and completeness argument

See [standalone generator](../sims/anchor_cnf18.py), Git blob 1ac606020af1c4e7c5e901bb19a025326ed9cb47. It enumerates the 120 label permutations and the sentinel-padded consecutive triples, obtaining 100 views with six incident seatings each. For every local view v assign exactly one variable X[v,c] true, and for every seating s assign exactly one Y[s,j] true. Conditioned on Y[s,j], for each color c require exactly h_j[c] of its five X literals; the small-cardinality clauses forbid all (h_j[c]+1)-true subsets and all (6-h_j[c])-false subsets. Global exact multiplicities enforce m and N. At every view at most one incident seating has any particular histogram type, precisely the decoding condition.

For global cardinality, the forward recursive threshold network on signed input literals has output j forced whenever at least j inputs are true. This follows by splitting the actual count over the two sublists and using the clause for those two truncated counts. Conversely the assignment of actual threshold values satisfies all clauses, even at the truncation boundary. To enforce exactly k, combine at-most-k on literals with at-most-(n-k) on their complements.

Coverage C[v,j] is equivalent to the OR of six incident Y literals of type j. For every j,c with h_j[c]=0, C[v,j] implies not X[v,c]. For deficit d<=5 enforce exactly d of the 100 conjunctions X[v,c] AND not C[v,j] (or direct implication for d=0). This is necessary by the clean-anchor counting identity. Each of the seven size-20 view groups (five center labels and the two endpoint sides) intersects C_j in exactly N_j views: each seat of P_j uses exactly one view in each group and the sets are disjoint. The generator imposes these cardinalities, then the clean-anchor and reversal constraints proved above.

For each of the 240 pairs sharing exactly two views, delete the common views. Equal histograms of the two remaining three-color words would violate decoding. The generator groups all 27 ternary words of length three by their histogram and forbids every equal-histogram pair of private assignments. This is redundant but propagates directly on X without waiting for Y.

Finally mode 2 uses all 80 equal-view-multiplicity relations from [the complete integral trade-space theorem](complete-trade-space-agent30.md), not only the first 40 relations. The generator constructs the three seed orbits under relabeling and reversal and directly asserts equal multiplicities for all 100 views for every relation. Since the total histogram over each side is the sum of its local-view colors with multiplicities, each equality implies even parity of each of the first two coordinate sums over the combined sides. Two parity bits per seat are fixed by its one-hot histogram and a standard four-clause XOR chain imposes each parity equation. All added clauses admit extension for every valid rule after the single joint normalization. Thus UNSAT of a generated full-color formula excludes the representative, not merely a restricted family of large packings. The optional scalar mode is only a necessary relaxation and is not used for these results.

## Reproduction and checked receipts

CaDiCaL 2.1.2 and Lean 4.36.0-rc2 (repository streaming checker blob 1495ecc1418962d63fa05dae5a66bb6635f400ee). All three solver exits 20, checker exits 0. The checker theorem checked_chunks_unsat and supporting step_sound/run_sound were kernel checked locally, depending only on propext, Classical.choice and Quot.sound. The binary proof checker is compiled/native execution of the proved checker; this is not end-to-end kernel reflection of the Python generator or original puzzle. The mathematical bridge is above. Hashes of generated DIMACS and binary LRAT receipts allow exact replay.

| Profile | Variables | Clauses | Checked LRAT actions (upper bound) | CNF SHA256 | LRAT SHA256 |
|---|---:|---:|---:|---|---|
|432|42756|375012|669945|61dc2e8d24288152cee88759c784409fc041215385af56bda9f6b5d331a92896|d0073b943c8fcee1edc85ef1fd8780338390d182c13975b479a53e475e563964|
|433|43442|385308|715839|501d712cb6e7044df3b2b491e78e5cfebbe61731a027bc6e40b9a5c19fb92c87|d571b6d0745ae4ec1539f89fb896725313c6e9b29cf57ef77f431f81d3a688aa|
|434|42756|375007|741399|e5ed464983f5a230612c5cc3415c2f2f95d1c5577be113cf943d893417607b0c|e9ede0a446b1e1f045c46dd44a52efef5eed976cc4d82a4183265e52b5bef317|

From the dossier's sims directory with the specified toolchain on PATH:

```sh
lean -c StreamCore37.c StreamCore37.lean
leanc -O3 -o stream37 StreamCore37.c
for i in 432 433 434; do
  python3 anchor_cnf18.py "$i" "$i-m2.cnf" --mode 2
  cadical --lrat --binary "$i-m2.cnf" "$i-m2.lrat"
  ./stream37 "$i-m2.cnf" "$i-m2.lrat"
  sha256sum "$i-m2.cnf" "$i-m2.lrat"
done
```

Solver proofs may differ with version or runtime, but each must independently pass the exact checker. The three original runs used a 900-second per-process time limit and completed within it. No interrupted run is counted. No new original-problem count; remaining profile 417 and rules with eleven or more active histograms are open here.
