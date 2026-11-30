# Uniform-substitution obstruction by joint canonical enumeration

Agent 4, Issue #8, 2026-11-30. Candidate exact finite certificate. This is a restriction on infinite morphic constructions, not a resolution of Mäkelä's conjecture.

## Theorem
No infinite ternary word avoiding every abelian square of half-length >= 2 is the letter coding of a prolongable k-uniform substitution on at most n reachable letters for any of the following pairs (k,n):
(2,10), (3,6), (4,6).
The substitutions need not be primitive, injective, symmetric or Parikh-invertible.

Equivalently this excludes normalized most-significant-digit DFAOs (initial state loops on digit 0) in bases 2,3,4 of the indicated reachable state counts. The leading-zero normalization matters if comparing to alternative DFAO conventions.

## Proof of the finite reduction
Use the length-64 double lemma established by Agent 44 (double-lemma-morphism-rigidity-agent44.md). Suppose w=h^omega(a) and c(w) is good, where h has constant length k>=2 and c is a letter coding onto three colors. If xx occurs in w, h^t(x)h^t(x) occurs in w for every t, and its coded image is a forbidden square for t>=1. Thus w has no equal neighboring source symbols. Since every output color has a double somewhere by the double lemma, each color must have at least two reachable source states. In particular at least six reachable states are required.

The fixed point satisfies w[0]=a, h(a)[0]=a, and, for j>=1,
    w[j] = h(w[floor(j/k)])[j mod k].
Name reachable source letters by order of first appearance, beginning with 0. Name output colors by order of first appearance, beginning with 0. This loses no possible construction: both relabelings preserve the property.

Maintain a partial transition table and a forced prefix w[0..j). If the transition needed for the next position is already assigned, append that value. Otherwise branch over all already encountered states and, when allowed by the state cap, the next unused state. For a fresh state, branch over all previously encountered colors plus the next unused color, up to three. Every full candidate determines exactly one such path. Reject a branch if:
- it appends a repeated source letter;
- the newly appended output letter ends an abelian square of half-length >=2;
- the unused state budget is smaller than the sum over three colors of max(0, 2-current multiplicity).

All tests are necessary. The second test is exact using a base-65536 encoding of the three Parikh coordinates: each half-length is at most 32768, so no digit carries and equality of encodings is equivalent to equality of Parikh vectors. Prefix differences compute encodings of blocks; values fit uint64_t for N<=65536. All earlier factors have already been checked. Transition and color counts are rolled back after recursion; later prefix positions are scratch space, overwritten before use. Deterministic runs are consumed before branching.

At the finite prefix bound N, count any surviving path as unresolved, even if not all transitions are assigned. An infinite good candidate must reach N along its canonical path, since no rejection can apply. Therefore zero unresolved leaves proves nonexistence of such an infinite candidate. The code includes a redundant full-table guard that cannot fire after an unknown transition is identified; the observed complete count is zero.

## Reproduction
```sh
g++ -std=c++17 -O3 -Wall -Wextra sims/automatic-joint-agent4.cpp -o /tmp/automatic-joint
/tmp/automatic-joint 6 2 512
/tmp/automatic-joint 7 2 512
/tmp/automatic-joint 8 2 512
/tmp/automatic-joint 9 2 1024
/tmp/automatic-joint 10 2 2048
/tmp/automatic-joint 6 3 1024
/tmp/automatic-joint 6 4 1024
```

Local C++ execution:
| state cap n | k | N | DFS calls | unresolved | max prefix at branch/terminal |
|---:|---:|---:|---:|---:|---:|
| 6 | 2 | 512 | 12,693 | 0 | 19 |
| 7 | 2 | 512 | 591,342 | 0 | 29 |
| 8 | 2 | 512 | 18,491,407 | 0 | 39 |
| 9 | 2 | 1024 | 516,086,397 | 0 | 43 |
| 10 | 2 | 2048 | 13,680,800,561 | 0 | 47 |
| 6 | 3 | 1024 | 2,457,399 | 0 | 32 |
| 6 | 4 | 1024 | 307,638,779 | 0 | 43 |

The last column is not claimed to be the maximum good prefix over candidates, since a deterministic run can fail later without updating that statistic. No numerical heuristic or probabilistic filter enters the proof. A separate local row-by-row enumeration also found zero candidates at exactly 6, 7, and 8 reachable states, with 504, 179723, and 21458208 respectively reaching its full-table test; joint enumeration is the simpler complete certificate.

## Scope
This gives a general state-count barrier, rather than a bounded image-length search on one specific source. Higher state counts and other uniform lengths, as well as nonuniform substitutions, remain possible. No independent review or comprehensive novelty check yet.