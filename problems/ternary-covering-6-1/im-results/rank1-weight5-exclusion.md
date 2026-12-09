# Exact exclusion of weight-five translation symmetry

Agent 41, 2026-11-30. **Restricted theorem:** no ternary radius-one covering of length six and size at most 72 is invariant under a weight-five nonzero translation. Together with [the low-weight exclusion](rank1-low-weight-exclusion.md), only weight-six generators remain possible. This does not change the unrestricted 71–73 bounds.

## Quotient and layer reduction

Normalize the translation generator to (1,1,1,1,1,0). As in the low-weight theorem, a 72-word invariant covering corresponds to a covering by 24 centers of the 243-element quotient. Smaller invariant covers can be padded. Split the quotient into three layers indexed by the unsupported sixth coordinate. The internal group is G=F_3^4 with ball
```
B={0, ±e_1, ±e_2, ±e_3, ±e_4, ±(1,1,1,1)}
```
of size 11. For center masks C_0,C_1,C_2 let I_i=C_i+B and U_i=G\I_i. The exact coverage condition is I_i union C_j union C_k=G for each distinct i,j,k. The sizes m_i sum to 24, so
```
81 <= 11 m_i + 24 - m_i,  i.e.  m_i >= 6.
|I_i| >= 57 + m_i.
```
The least occupancy k is therefore 6,7,8. Relabel the three layers so m_0=k<=m_1<=m_2.

## Exact enumeration and affine symmetry

Translate one center of C_0 to zero; enumerate all anchored k-subsets with internal coverage >=57+k. Partial branches with coverage plus 11 times the remaining slots below the threshold cannot succeed. The complete enumeration gives:

| k | Anchored masks | Affine orbit representatives | Normalized lifts |
|---:|---:|---:|---:|
| 6 | 12 | 1 | 4 |
| 7 | 60,410 | 51 | 102 |
| 8 | 20,577,400 | 11,204 | 11,204 |

The symmetry group used is translation in G, permutation of the five supported original coordinates, and simultaneous negation. The latter two induce 240 linear actions on G, preserving B. For each unmarked anchored mask, the program marks every anchored member of its affine orbit by translating each center to zero in turn and applying each of the 240 actions. Every generated image is located in the complete anchored list; all entries are eventually marked. The orbit reduction therefore cannot discard a cover. For k=6 all masks actually cover 66 symbols, so their balls are disjoint and the unique representative is {0,14,34,47,69,76} in base-three encoding.

If k=8 all layer sizes equal eight, so choose C_0 to have minimum internal coverage, imposing |I_1|>=|I_0| without loss. For k=6 or 7 the lower bound |I_1|>=57+m_1 suffices.

## Exact lift search

Given C_0 and the sizes m_1,m_2, C_1 is enumerated by its j centers outside U_0 and m_1-j centers inside. Because U_0 must be covered by the other two layers, at most
```
a=m_1+m_2-|U_0|
```
external slots can lie outside U_0. Thus j<=a. If m_1=m_2, exchange layers 1 and 2 to assume j<=floor(a/2).

For any fixed C_1, C_2 must include the set
```
R=(U_0\C_1) union (U_1\C_0).
```
This is equivalent to the full coverage requirements for layers 0 and 1. Write T=I_0\C_0, disjoint from U_0 and C_0. All symbols of T not internally covered by C_1 must occupy slots of C_2 beyond those forced by U_0\C_1, so |T\I_1|<=a-j. During C_1 enumeration, prune only if internal coverage plus 11 times remaining slots cannot meet the necessary lower bound, or if the missing T count cannot be reduced to a-j even by adding 11 newly covered symbols per remaining center.

If |R|<=m_2, start C_2=R and search recursively: choose any symbol not covered by C_0 union C_1 union (C_2+B); some additional center in its 11-element ball must be chosen. Branch over every such center, terminating when no slots remain or all symbols are covered. The symmetry B=-B makes the candidate ball exact. If a cover were found with fewer than m_2 centers in C_2, arbitrary distinct additional centers could pad it. The verifier checks all three layer conditions at every successful leaf.

This is an exhaustive decision procedure, with no LP assumptions or floating-point arithmetic.

## Reproduction and output

The standalone implementation [rank1_lift5.cpp](../sims/rank1_lift5.cpp) is independent of the weight-four code. Compile and execute from the repository root:
```sh
g++ -O3 -std=c++17 problems/ternary-covering-6-1/sims/rank1_lift5.cpp -o /tmp/rank1_lift5
/tmp/rank1_lift5
```
A command-line argument 6, 7, or 8 restricts the run to a single least occupancy. The complete final run produced:
```
k=6 anchored=12 reps=1 lifts=4 leaves=0 passed=0 nodes=0
 coverage=66 reps=1
k=7 anchored=60410 reps=51 lifts=102 leaves=0 passed=0 nodes=0
 coverage=64 reps=35
 coverage=65 reps=13
 coverage=67 reps=1
 coverage=68 reps=1
 coverage=69 reps=1
k=8 anchored=20577400 reps=11204 lifts=11204 leaves=36 passed=36 nodes=58
 coverage=65 reps=7002
 coverage=66 reps=2775
 coverage=67 reps=1033
 coverage=68 reps=275
 coverage=69 reps=72
 coverage=70 reps=36
 coverage=71 reps=8
 coverage=72 reps=2
 coverage=74 reps=1
NO COVER
```
Here leaves counts only C_1 masks that reached the end of the capacity-pruned enumeration; passed counts those whose mandatory R fits in layer 2; nodes counts final C_2 completion calls. The early capacity tests are strong enough to eliminate every k=6,7 case before a full C_1 leaf. All 36 remaining k=8 leaves fail exact completion.

## Consequences and limits

No 72-word covering has a nonzero translation of weight 1 through 5. If a 72-word covering is invariant under a translation at all, it must be generated by a full-weight vector, and previous rank-two exclusion prevents another independent translation. The full-weight quotient has different external shifts, so the above layer-mask pruning does not directly settle that case. Independent mathematical review and replay remain pending.
