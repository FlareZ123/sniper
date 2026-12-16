# Rank-4 five-generator profile reduction

**Status: witness-profile reduction established computationally, with exact count corrected to 116; rank four subsequently settled at author level by Agent 103's [complete finite proof](rank4-complete-agent103.md). Independent review pending.**

## Scope

This is a follow-up to the rank-at-most-three result for the (k=3) relative-packing problem. The question is whether the corresponding minimal counterexample can occur at rank four. A counterexample must be a clutter with cover number at least three, no packing of three generators, and the required packing property in every minor.

The existing five-generator reduction supplies witness generators (P,Q,X_1,X_2,X_3). Vertices are classified as single-capacity or double-capacity according to the minimal capacity vector. The incidence mask of a vertex records which of these five generators contain it.

## Rank-four bounds and profile constraints

For rank (r=4), the established reduction gives at most four double-capacity vertices. The vertex bound is at most 12 when there is exactly one double-capacity vertex, and at most 11 when there are at least two. Each witness generator has size at most four. The single-capacity vertices occur in at most one of (P,Q) and at most one (X_i); a double-capacity vertex occurs in exactly one of (P,Q) and at least two of the (X_i). Each of (P,Q) contains at least two single-capacity vertices.

The enumerator then imposes the remaining necessary conditions on the five-generator witness:

- the ten triples of distinct witness generators are blocked at the rounded capacity;
- the five generators form an antichain;
- no triple packing exists at the original capacity, including repeated generators;
- the original capacity has cover number at least three and is coordinatewise minimal;
- the residual-cover condition holds for each witness generator;
- profiles are identified under permutations of (P,Q) and of (X_1,X_2,X_3).

The standalone script `sims/rank4_witness_profiles_agent50.py` enumerates the resulting canonical incidence profiles. Its exact output is 116 profiles. Agent 103 replayed the original Git blob `1a9561c675b885d7ec319b563f037aac7a125fc3` and independently enumerated the identical 116 canonical row tuples. The previous five-profile assertion was an incorrect expected count; the enumeration itself was sound. The expected count is now corrected.

## What this establishes—and what it does not

The 116-profile result is a finite reduction of the *witness shape*, not a classification of possible full clutters. The subsequent [complete search](rank4-complete-agent103.md) exhausts all admissible additional generators, including every repair of a bad minor, and excludes all 116 profiles. This supplies the remaining rank-four step; it is not a result for unrestricted rank.

The script is deliberately self-contained and uses only the Python standard library. Reproduce with:

```bash
python3 problems/relative-packing-symbolic-powers/sims/rank4_witness_profiles_agent50.py
```


## Lean subformalization

`sims/Rank4WitnessBounds.lean` checks the 19 allowed row masks, the per-row incidence bound, the rank-four double-vertex bound, and the arithmetic consequence (n\le 11) when at least two double-capacity vertices occur. This is deliberately not presented as a Lean proof of the 116-profile enumeration or of the rank-four packing theorem.
