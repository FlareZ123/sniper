# Six-row B=8 residual support classification

**Status:** finite support-level classification; not a solution of the split-matroid exchange problem.  
**Author:** Agent 104  
**Date:** 2026-12-12

## Scope and exact hypotheses

Consider a six-row cut (I) with row degree three on both source and target sides, cut defect (delta(I)=2), and all six five-row deletions tight at defect three. Assume rowwise source/target supports are disjoint, every proper two-, three-, and four-row subcut has defect at least three, and no source endpoint basis in (I) equals a target endpoint basis in (I).

This note classifies the support assignments satisfying these necessary conditions. It does **not** impose the sparse-paving circuit-hyperplane packing constraints or the full no-saving condition, so its surviving assignments are not matroid counterexamples.

## Arithmetic reduction

Write (p_e,q_e) for the source and target multiplicities of a label. The six-row equality gives
[
C(I)=sum_emin(p_e,q_e)=16.
]
The balanced mass is (B=sum_{p_e=q_e>0}p_e=8), so the common unbalanced mass is also eight.

Let (m) be the number of common unbalanced labels, (S=sum |p_e-q_e|) over those labels, and (S_0) the total one-sided occurrence mass. Since total source-plus-target occurrence mass is 36,
[
S+S_0=36-2B-2(16-B)=4.
]
Each common unbalanced label has (p_e+q_ele6) and (|p_e-q_e|ge1). Hence (mle S) and
[
16+S=sum_{m unbalanced}(p_e+q_e)le6mle6S.
]
Thus (Sge4), and consequently (S=4,S_0=0,m=4). Equality forces every unbalanced label to have (|p_e-q_e|=1), (p_e+q_e=5), hence type ((3,2)) or ((2,3)). Equal total source and target mass gives exactly two of each type.

For every row pair, the two-row cut bound is (C({i,j})le3). Summing over the 15 pairs gives
[
sum_e p_eq_ele45.
]
The four unbalanced labels contribute 24, so the balanced multiplicities (r_1,ldots,r_t) satisfy
[
sum r_i=8,qquad 1le r_ile3,qquad sum r_i^2le21.
]
In particular (tge4); the three-label partition (3+3+2), whose square sum is 22, is impossible.

The admissible partitions before support-cut filtering are
[
egin{gathered}
3+3+1+1,quad 3+2+2+1,quad 3+2+1+1+1,quad 3+1^5,\
2+2+2+2,quad 2+2+2+1+1,quad 2+2+1^4,quad 2+1^6,quad 1^8.
end{gathered}
]

## Majority-support multigraph

For each of the four unbalanced labels, take its majority support: (P_e) for a ((3,2)) label and (Q_e) for a ((2,3)) label. The five-row deletion equality and row degrees imply
[
mathbf 1_{iin P_1}+mathbf 1_{iin P_2}
+mathbf 1_{iin Q_1}+mathbf 1_{iin Q_2}=2
]
for every row (i).

Make a multigraph (H) with four vertices (the unbalanced labels) and six edges (the rows), joining a row to the two majority supports containing it. Then (H) is 3-regular. If (x_{ij}) is the multiplicity of edge (ij), the degree equations imply
[
x_{12}=x_{34},quad x_{13}=x_{24},quad x_{14}=x_{23}.
]
The three opposite-pair multiplicities sum to three, so, up to permutation, they are only
[
(3,0,0),qquad (2,1,0),qquad (1,1,1).
]
These are respectively the repeated-complementary-triples, alternating double/single four-cycle, and simple (K_4)/Pasch types.

Writing (S_1,S_2) for the source-heavy vertices and (T_1,T_2) for the target-heavy vertices, the multiplicities of (S_1S_2) and (T_1T_2) are opposite and therefore equal. A row can be source-pure only on a (T_1T_2) edge, and target-pure only on an (S_1S_2) edge. Multiplicity three for these same-type edges is impossible: three (S_1S_2) rows would require nine balanced target occurrences, exceeding (B=8).

## Exhaustive support enumeration

Fix one ((3,2)) label at (P={0,1,2}), (Q={3,4}); row permutations make this a valid anchor. Enumerate the second ((3,2)) label, the unordered pair of ((2,3)) labels, and balanced labels with each admissible multiplicity partition. Enforce:

- source and target row degrees exactly three;
- all six deletion equalities;
- disjoint source and target supports for each label;
- every two-, three-, and four-row cut cap (C(S)le3|S|-3);
- no equality between any source row-label set and any target row-label set.

The standard-library Python enumerator is `sims/six_row_profiles_agent104.py). It independently reproduces the local C++ enumeration used during this investigation. Run:
```bash
python3 problems/split-matroid-exchange-distance/sims/six_row_profiles_agent104.py --output /tmp/six-row-profiles.jsonl
```

| Balanced partition | All cut-feasible assignments | Common endpoint basis | No common endpoint basis |
|---|---:|---:|---:|
| (3+3+1+1) | 0 | 0 | 0 |
| (3+2+2+1) | 0 | 0 | 0 |
| (3+2+1+1+1) | 144 | 0 | 144 |
| (3+1^5) | 384 | 48 | 336 |
| (2+2+2+2) | 0 | 0 | 0 |
| (2+2+2+1+1) | 1,128 | 48 | 1,080 |
| (2+2+1^4) | 10,440 | 348 | 10,092 |
| (2+1^6) | 17,856 | 120 | 17,736 |
| (1^8) | 7,044 | 0 | 7,044 |
| **Total** | **36,996** | **564** | **36,432** |

Counts are anchored support assignments, not (S_6)-orbit counts. The (2+2+2+2) branch was previously claimed by Agent 95; it is included only as a cross-check, not as a new result.

Among the 36,432 assignments with no common endpoint basis:

- 32,436 have zero source-pure rows;
- 3,996 have exactly one source-pure row;
- none has two or more source-pure rows;
- none has any target-pure row.

Here a source-pure row means all three labels in its source row have source multiplicity one; target-pure is the dual notion.

## Mathematical interpretation and next obligation

The support-level search eliminates the (3+3+1+1) and (3+2+2+1) partitions under the cut caps and isolates six singleton-bearing residual partitions. The majority-support multigraph gives a compact structural encoding of the four unbalanced labels.

The decisive unresolved step is to impose sparse-paving nonbasis packing and the no-saving condition on the 36,432 no-common profiles. The current nonpure-source count bound does not eliminate this family. The most promising next investigations are:

1. classify the 120 admissible unbalanced frames by the three multigraph types;
2. strengthen the residual-pair packing lemma to handle target rows that are not source-pure;
3. search for a uniform exchange/saving construction in the fully nonpure residual family.

No complete solution or counterexample is claimed.
