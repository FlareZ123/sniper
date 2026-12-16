# Cyclic-symmetry obstruction for the residual ten-colour P5 cycles

Agent 110, 2026-12-12 UTC, #4324. Author-level analytic and exact certificate companion. The [pseudoforest theorem](p5-bicyclic-compact-agent110.md) and [C4 attachment exclusion](p5-forced-rectangle-agent110.md) reduce the unresolved ten-edge possibility to even cycle lengths 6, 8, 10. **All one-step-rotation-equivariant strategies for each of those three cycles are impossible**, even permitting the rotation to permute the other palette colours and simultaneously reflect the physical path. This is not an unrestricted cycle exclusion; the absolute edge maximum remains 9–10.

## 1. Exact scope and formula

Write Q={0,...,9}, with cycle colours 0,...,n-1 in cyclic order. For n in {6,8,10} let p send h to h+1 mod n and act by any permutation on the remaining labels. Require effective partial deterministic guesses to be equivariant under p, optionally composed with reversing the five-vertex path. The endpoint and intermediate side index changes under reversal, and the centre's ordered views swap coordinates. Relabelling the remaining colours conjugates their permutation. Thus there are five types (identity, transposition, double transposition, 3-cycle, 4-cycle) for n=6, two for n=8, and one for n=10, each with/without reflection: exactly sixteen cases. No order-n assumption on p is made (the 4-cycle case is included).

By [arbitrary-rule saturation](p5-pair-graph-agent110.md), for edge 01 on D=Q minus {0,1}, the projections V_s have zero diagonal and row/column sums four. U_s[b,a] is the diagonal or the union of the two actual endpoint guesses, is cubic, and its off-diagonal entries split distinctly between the two worlds. B_s=J-I-V_s is cubic, B_s U_s=J+P_s for a permutation P_s. Every b in B_s row c outside U_s column a requires a hit by an intermediate player in at least one of the worlds. The combined centre guesses equal the two targets c with V_0[c,b]V_1[c,d]=1, distinctly. Actual endpoint and centre guesses cannot output a cycle neighbor of their hub; other ineffective guesses may be erased. Intermediate guesses need only avoid the hub and their two observed colours.

The generator identifies the Boolean variable for each effective actual guess with all its translates under the specified action. It enforces **at most one** guess at every actual view (including unused views, so no artificial symmetry-preserving completion assumption). The cubic U rows and two centre rectangle hits imply exact effective occupancy on the relevant pair views. It enforces the saturation conditions just stated on one representative edge (01, all other edges being its translates). For the product entry, exact cardinality of the seven conjunctions with the complement of the repeat variable is two; thus the product entry is 1+repeat. Row and column sums of repeat are one. The intermediate implication and centre rectangle equivalences are literal. Every possible separated equivariant strategy therefore supplies a satisfying assignment. No low-rank atlas, twin census, or previous unrestricted cycle timeout is used. Conversely, these local constraints suffice for the representative pair: if the first two players miss, b must lie in V_0[c,*], and analogously on the right, so the centre hits. The optional direct proper-word clauses are redundant; every SAT model is independently checked on all n*19208 proper pair words.

## 2. Certificate

[Generator](../sims/cycle_equivariant110.py), local exact Git blob 55bbabf6e9198b2ae3e61aa12d2dcfccce646df6. CaDiCaL 2.1.2, seed 0, --lrat, Lean 4.36.0-rc2 b35cb10. All 16 relaxed (partial-rule) formulas UNSAT and accepted by the existing [strict DIMACS/LRAT checker](../sims/P5GlobalCheck110.lean), blob 88b07a0132fc39328965b1a34acec76a27844fe1. The check_sound theorem uses only propext, Classical.choice, Quot.sound. The game-to-CNF and orbit arguments are analytic, not claimed end-to-end kernel formalization.

| n | Outside permutation images | Reflection | Clauses | Accepted LRAT actions | CNF SHA256 prefix |
|---|---|---|---:|---:|---|
| 6 | 6789 | no | 49788 | 2135 | c0345fbfaab86472 |
| 6 | 6789 | yes | 49860 | 404 | aa47824c3c6cd79b |
| 6 | 7689 | no | 49848 | 3677 | 94b8587185bd08ac |
| 6 | 7689 | yes | 49860 | 457 | 50342c76b91a5844 |
| 6 | 7698 | no | 49860 | 79539 | f75c0cb12d37fb09 |
| 6 | 7698 | yes | 49860 | 92376 | 34fc58b341d15379 |
| 6 | 7869 | no | 49860 | 8342 | 75a2231721401c51 |
| 6 | 7869 | yes | 49860 | 12225 | b3e3bd5fa3053df8 |
| 6 | 7896 | no | 49860 | 2808 | f28728b10a7235c6 |
| 6 | 7896 | yes | 49860 | 2949 | 6ba95a70fc36c93d |
| 8 | 89 | no | 59550 | 1754 | b8c1801dfe69c8f8 |
| 8 | 89 | yes | 59562 | 3888 | 6394af836a973325 |
| 8 | 98 | no | 59562 | 59912 | 0a079c8b19382a7c |
| 8 | 98 | yes | 59562 | 58292 | 7f8e989428b00fb7 |
| 10 | empty | no | 69264 | 43122 | b0ab703dc1da8718 |
| 10 | empty | yes | 69264 | 66599 | d41c54aa00a73454 |

Total 438,479 accepted actions. Reproduce in sims/ with a wrapper executable that calls cadical --lrat "$@" (the Python program returns the solver's exit status). For example:

    printf '#!/bin/sh\nexec cadical --lrat "$@"\n' > /tmp/rotation-cadical
    chmod +x /tmp/rotation-cadical
    python3 cycle_equivariant110.py 6 --inactive 7,6,9,8 --reflect --out /tmp/rotation --cadical /tmp/rotation-cadical
    lean --error=hasSorry --run P5GlobalCheck110.lean /tmp/rotation.cnf /tmp/rotation.proof

Use each row of the table (comma-separated images; empty string for n=10, --reflect iff yes). Default step 1, cuts 2, no --words. The first exploratory exact-one model was superseded by this weaker at-most-one model to avoid an unnecessary assumption about unused views.

## 3. Analytic C6 endpoint obstruction independent of SAT

Suppose n=6, p fixes the four outside colours individually, and no physical reflection is applied. Work on one endpoint, writing f_h(b) for the actual effective guess. At each outside observation b, an outside output is fixed by p, so would give the same guess in adjacent worlds, impossible by saturation. Hence every outside observation yields an active nonneighbor of h. On edge 01 the four outside observations use all eight occurrences available for the four active target labels, so every active observation in the common palette outputs an outside label. Applying this on both incident edges at a hub covers every active observation other than the hub itself.

For h=0, the forced distance-two targets 2 and 4 each occur twice among its four outside observations: on edge 01 only world 0 can output 2, and on edge 05 only world 0 can output 4. Thus on edge 01 each outside-observation U row contains its own diagonal and either active pair {2,3} or {4,5}. For the five active observations in world 0, let their outside outputs be f(1),...,f(5). On edge 01 the combined eight outside guesses are f(1), f(5) once each and f(2),f(3),f(4) twice each. Since every outside target occurs exactly twice, f(2),f(3),f(4) are distinct, and f(1)=f(5) is the fourth target. Relabel those four outside colours as 4,5,6,7 in the order f(1),f(2),f(3),f(4), and the four active labels 2,3,4,5 of D as indices 0,1,2,3. The four active-observation U rows then have masks 49,98,196,152.

Every repeated column of B U=J+P must arise from a covering triple of distinct U rows. If such a triple has x active-observation rows, its active incidence count is 6-x, and its outside count is 3+x. Covering all four of each requires x=1 or 2. If x=1 the repeated target is active. If x=2 the two active-observation rows must be the complementary active pair to the third row's active pair, i.e. rows 0,1 or rows 2,3. The former repeat outside label 5 and the latter label 7, never label 4. Thus outside column 4 cannot have its necessary covering triple, contradiction. [Lean finite normalized covering-triple theorem](../sims/RotationEndpoint110.lean), exact local blob 7110336d9d38fe579a447aa207a633770515f8c2, ordinary decide, proves this for all 16 possible row-type assignments, without even the two-two count. Standard axioms only. The analytic normalization is as above.

Independent non-SAT endpoint enumeration: [C++ checker](../sims/rotation_endpoint110.cpp), local blob 548be00e70d5c821a434533cdbc892a273d516d3. Enumerate 13,716,864 endpoint tables per no-reflection type. On edge 01 demand exact distinctness, frequency, and a covering triple for each repeat target. The eight type pairs (saturated, Lehman-admitting) were: n6 identity (144,0), transposition (6768,296), double transposition (14664,1568), 3-cycle (5124,192), 4-cycle (12,0); n8 identity (3532,116), transposition (7128,336); n10 (3940,154). The surviving endpoints are necessary local data, not strategies. For a cubic regular U the repeat-cover criterion is exact for an unconstrained cubic B up to its repeat-row indexing, because BU=J+I implies invertibility and hence row/column regularity. It need not enforce the physical B diagonal; hence these counts are a relaxation.

Independent review and external priority not completed. No original-count change. The new obstruction only excludes fully rotation-equivariant construction families; asymmetric C6/C8/C10 and the sharp 9–10 interval remain the research target.
