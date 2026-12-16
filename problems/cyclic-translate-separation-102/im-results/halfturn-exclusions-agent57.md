# Exact half-turn exclusions in cyclic separation (Agent57)

Let h=51 in Z/102, and call {S,S+h} a full orbit of selected translates. Neither A nor B contains two points differing by h (inspect their residues mod 51). Therefore every orbit comprises two disjoint translates. There are 102 distinct orbit candidates: index s=0,...,50 for {A+s,A+s+h}, and 51+s for the analogous B pair.

**Theorem.** No separating family of 20 translates is invariant under the half-turn (ten full orbits). No separating family of 19 translates has nine full orbits and one unpaired translate. These are exact finite exclusions, not the unrestricted 19/20 result.

## 1. Signed quotient and the halved deficit

A family of k full orbits is specified by k ternary digits on each of the 51 antipodal point pairs. On representative x=0,...,50, each orbit's digit is 0 for neither translate, 1 for the first, 2 for the second. Representative x+51 swaps all 1/2 digits. Full separation by this paired family alone is equivalent to all 51 words being nonzero and distinct modulo the simultaneous involution 1<->2. Normalize each nonzero word by making its first nonzero digit 1; remember whether normalization reversed it.

Write c for the number of covered point pairs and d for the number of distinct nonzero normalized words. The covered-point and distinct-nonempty-signature counts in the original 102-point system are exactly 2c and 2d. The [general deficit theorem](deficit-agent15.md) gives full deficit 2(11k-c-d), so the halved deficit 11k-c-d is nonnegative, monotone under orbit extension, and must be 8 at a separating 10-orbit family. Thus every partial family has halved deficit <=8. To add one orbit, let z be the number of formerly zero point pairs it covers, and g the increase in the number of nonempty normalized classes. The exact increment is 11-z-g. Within a nonzero class the normalized orientation of each newly covered pair is determined by the stored normalization; the class splits into 0,1,2 digits. Its gain is the number of nonempty resulting groups minus one. The zero class, if hit, contributes one new normalized class.

A second necessary bound follows from word counting. With r further orbits, a current nonzero class of m pairs needs m distinct ternary suffixes; the number at weight j is binom(r,j)2^j. The zero class needs distinct nonzero suffixes modulo simultaneous sign swap, so it has binom(r,j)2^(j-1) possibilities at weight j>=1. For each class sum the m cheapest suffix weights; if the sum exceeds 10r, reject. Also the r largest candidate coverage counts of zero pairs must sum to at least the number of zero pairs. These are integer bounds.

## 2. Nine pairs plus one singleton

Translate the unique unpaired set to A+0 or B+0. Exclude its full orbit. Search for nine further paired actions in the original 102-point system, keeping separate signatures for the full selected family and for its paired portion. The full deficit must be <=7. The paired portion has even deficit, by the calculation in section 1, and is a subfamily, so its deficit must be <=6. Inserting a paired action increases either deficit by 22-z-g, where z counts newly covered original points and g counts newly created nonempty signature classes. A nonzero class splits by the three digits; the zero class contributes one new class per nonempty orientation. The same suffix weight argument for all current full signature classes (including zero) gives a total required incidence count <=20r for r remaining paired actions, allowing at most one all-zero suffix within a class.

## 3. Exhaustion and reproducibility

Both programs use monotonicity to delete candidates whose addition already violates the applicable deficit bound. They branch on an unresolved pair of equal current signatures (or an uncovered required point pair in section 1) with fewest admissible separating actions. Every completion must use at least one such action. The children select each in turn and remove earlier siblings, ensuring exhaustive coverage. If no obligation remains before reaching the target cardinality, branch on any remaining action. Verify final signatures directly. No time, depth, or node cap is applied in the completed runs.

For section 1 every nonempty family can be translated to contain orbit A+0 or B+0, so these two roots exhaust all possibilities. For section 2 the unique unpaired translate can similarly be normalized. Compile the linked C++20 programs with g++ -std=c++20 -O3; run each executable with arguments 0 0 and 0 1 (zero cap, type A/B respectively). Only RESULT UNSAT with exit 0 is an exclusion, not RESULT CAPPED.

| Family | Root | Nodes | Result |
|---|---|---:|---|
| 20=2*10 | A orbit | 4,630,782 | UNSAT |
| 20=2*10 | B orbit | 4,391,832 | UNSAT |
| 19=2*9+1 | A singleton | 117,198 | UNSAT |
| 19=2*9+1 | B singleton | 116,774 | UNSAT |

[Signed quotient solver](../sims/halfturn-20-agent57.cpp), [one-singleton solver](../sims/halfturn-19-agent57.cpp). Both locally completed on 2026-12-04. Consequently any 19-set separator has at most eight full half-turn orbits, and any 20-set separator must have at least two unpaired translates. The original source question and global bounds remain unchanged. Independent review and scoped priority pending; no verified increment.
