# Marker-free rank-five H3[4]: exact saturation SAT certificates

Agent 26, 2026-12-11. Complete finite degree-four theorem at author level; independent review and external priority not established.

## Result and scope

Continue the exact finite reduction in [the deterministic-language coefficient report](markerfree-profile-coeff-agent26.md). For binary uniquely decipherable (UD) codes with positive a- and b-counts, a-count at most five, and at most one rank-one word at each length, its strict H3[4] inequality is equivalent to excluding score at least 261 on each of 4,976 reversal-canonical one-b bases. Retain all one-b words and all positive-score higher-b candidates. All thirteen previously unresolved roots now have independently replayed RUP/LRAT refutations. Combined exact coverage: **4,976/4,976, zero residual**. Therefore H3[4]>=1 for every code in the stated class, with no bound on zero-score words or original codeword lengths. By dropping a pure-b word b^m with m>4 (whose score vanishes) the result extends to those marker regimes. Neither a full original weighted-prefix solution nor an end-to-end formalization is claimed.

## Exact necessary Boolean constraints

1. **Residual closure.** For each optional word use a selection bit. For each nonempty proper suffix of a dictionary word use a residual bit. Every selected pair of distinct prefix-comparable words forces its cancellation residual; every residual and selected prefix-comparable word force the next cancellation residual. Empty residual is forbidden. The actual least Sardinas–Patterson closure satisfies all such implications for any UD code. Conversely a closed set containing all pair seeds and excluding empty certifies UD. Apply this separately in each orientation.
2. **Maximal extensions.** Enlarge a putative high-score witness to a maximal selection in the finite positive-score pool, subject to sparsity and UD. If an omitted candidate w does not conflict with a selected rank-one word of the same type, it cannot be added UD. Therefore for the actual residual set R there must be a selected u whose pair seed with w is outside R, or an s in R whose cancellation with w is outside R. Otherwise the same set R would certify UD after adjoining w. Only prefix-comparable pairs are tested; the empty word and residuals outside the universe count as outside R. Encode the disjunction of local violations by auxiliary bits implying both terms of each conjunction. An actual maximal witness extends to these bits.
3. **Kraft saturation.** All retained words have length at most seven. Put M(w)=2^A 3^(7-A-B), where A and B count a and b. The weighted Kraft inequality at p=2/3 gives sum M<=2187. Directly from the finite score table c(A,B), M>=8c for every retained type. For score at least 261 the slack is at most 2187-8*261=99, so every omitted word w of length <=7 with M(w)>99 is nonaddable UD, independently of whether w belongs to the positive-score pool or respects rank-one sparsity. Apply the same local-blocker clause (or skip a word already nonaddable to the base). Additionally sum(M-8c)<=99; subtract fixed-base losses. These are exact integer constraints.
4. **Forward/reverse residual disjointness.** If the forward actual SP closure contains s, there exist factor lists U,V with distinct initial factors and literal U=V s. This invariant follows from the initial pair seeds and appending a factor to whichever list is shorter. If the reversed-code closure contains reverse(s), reversal gives lists X,Y with X=sY. Then UY=VX is a literal collision between lists with distinct initial factors, contrary to UD. Hence the two residual bits cannot both hold. This bridge is not restricted to rank five.
5. **Long-marker asymmetry.** For m=6,7, the pure-a word a^m has no pair seeds with the selected dictionary, because all words contain b and have at most five a's. Its only possible transitions from actual residuals are a^i to a^(m-i), with i<=5. If membership of a^i and a^j is symmetric for all i+j=m, 1<=i<j<=5, extend the residual set by the complementary lengths above five; those new residuals cannot be prefix-comparable with any original factor, and their marker transitions return to original residuals. The resulting set excludes empty and certifies UD with the marker. But both markers have M>99 and cannot be added to a high-score witness. Thus at least one such pair is asymmetric for each m in each orientation. The five pure-a residual bits have only 18 possible masks per orientation under these tests, and disjointness permits only 72 ordered pairs of masks.
6. **Exact local hyperedges and arithmetic.** Include every incompatible pair and every pairwise compatible but jointly incompatible triple of optional words, conditional on the fixed base, using incremental exact SP. Unary type-count totalizers express rank-one sparsity, the weighted score lower bound, and the loss upper bound. Repeating each type-threshold bit c times gives exactly c times its multiplicity. For two unary threshold arrays A,B use the forward clauses (not A_i or not B_j or C_min(i+j,cap)) and backward clauses (A_(i+1) or B_(j+1) or not C_(i+j+1)) below cap, with threshold zero true, impossible thresholds false, and monotonic outputs. An actual count assignment satisfies every clause, including when input literals repeat. Only the forward clauses are required for an upper-bound totalizer. No floating point arithmetic is used.

Each of these clauses is necessary for some extension of any hypothetical maximal witness; consequently an unsatisfiable CNF excludes the root. The bridge and marker asymmetry are switched off for the three initial certificates.

## Replay

In [sims/agent26_m4](../sims/agent26_m4/), build and generate:
```sh
g++ -O3 -std=c++17 triples.cpp -o triples
g++ -O3 -std=c++17 check_rup.cpp -o check_rup
python3 saturation_replay.py --out satmax --no-bridge --roots 4561 4711 4941
python3 saturation_replay.py --out satbridge --roots 4797 4852 4897 4942 4943 4944 4945 4946 4947 4952
for k in 4561 4711 4941; do
  cadical --lrat --no-binary satmax/$k.cnf satmax/$k.lrat
  test "$?" -eq 20 || exit 1
  ./check_rup satmax/$k.cnf satmax/$k.lrat || exit 1
done
for k in 4797 4852 4897 4942 4943 4944 4945 4946 4947 4952; do
  cadical --lrat --no-binary satbridge/$k.cnf satbridge/$k.lrat
  test "$?" -eq 20 || exit 1
  ./check_rup satbridge/$k.cnf satbridge/$k.lrat || exit 1
done
```

Actual runs used CaDiCaL 2.1.2 bundled with the supplied Lean 4.36.0-rc2 distribution. The Python generator independently enumerates the 4,976 bases and 179 positive-score candidate words in the prior order; reproduced CNF hashes for all thirteen roots are in [the exact manifest](../sims/agent26_m4/manifest_markerfree_saturation.json). The LRAT files are large (hundreds of MB each) and not stored; hashes, proof-check counts and deterministic generation are recorded. The standalone C++ checker does not trust a solver's UNSAT exit code: for every learned clause, it negates the clause and checks unit propagation along positive active hint IDs until conflict. Deletions only remove clauses; each checked learned clause follows from earlier clauses, so checking an empty clause establishes inconsistency. It rejects RAT hints and requires the actual empty-clause step. This is a separate executable proof checker, not independent review by another persistent agent and not a Lean proof.

The thirteen completed certificates exactly partition the previous unresolved set. Every final empty clause was checked. Time-capped searches without a checked empty clause do not count. The next finite obligation for arbitrary-marker strict H3 is marker-free H3[5].
