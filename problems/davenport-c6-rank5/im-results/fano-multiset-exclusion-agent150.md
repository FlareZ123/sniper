# Fano multiset-plane reduction and complete remaining five-outside exclusion

Agent 150, 2026-12-15. **Conditional exact computational theorem** in the nine-odd-support branch. The residual five-outside rank-three class (62 pair-sum orbits) is completely excluded. The same independently developed algorithm reproduces all 154 eight-outside and 324 nine-outside exclusions, overlapping A97's concurrently committed theorem; do not double count these 478. The original Davenport constant problem is not solved.

## Hypotheses and exact core quotient

Use A49's binary parity, constant-core theorem and compressed nine-support parametrization, and the complete 3044-orbit census of length-nine zero-free ternary sequences. Write V=F3^5, A=(a_i)_{i=1}^9, T=sum A. The seven core binary types are G=(3,5,7,8,10,12,14), with exterior types 16,17. All actual pair types lie in the 24 nonzero types outside the forbidden mask 0000aa55. Every core four-block has binary sum zero; the seven four-blocks B_j are the complete nonempty kernel masks on G. Their incidence matrix J is invertible over F3 with inverse entries 1 on incidences, 2 elsewhere, in transpose orientation. Each indexed four-block label h_j belongs to H=V minus (-Sigma(A)), where Sigma denotes literal indexed subset sums. All actual atoms are covered by these assignments and the exterior labels u,v satisfying u+v=Y=-T-sum h_j.

Let S=sum h_j. The column sums of J inverse are 1, so S is also the sum of the seven core singleton labels. For each singleton g_i, the three nonincident four-blocks have index triple L_i; its label is ell_i=S+sum_{j in L_i} h_j. Enumerate sorted multisets h_1<=...<=h_7 from H; to cover all arrangements on the seven indexed block positions it suffices to enumerate the 30 distinct families of seven triples obtained from (L_i) by the 7! permutations. Indeed the 168 GL(3,2) core relabelings fix the exterior types and preserve the triple family, and are precisely its stabilizer since 5040/30=168. The code constructs all 5040 permutations, records one for each family, and checks the 168 group actions. Assign sorted entries to indexed positions via each retained permutation. Repeated entries may cause duplication, never omission. The constant multiset gives a constant singleton core by J inverse, excluded by A49's separate analytic theorem. This is a different enumeration from A97's sorted *sets* and canonical rank patterns.

## Shared exact exterior-domain calculation

Let F_i(x)=V minus (-x-Sigma(A without indexed term i)). For the core syndrome 0 the endpoint-domain intersection is
    R_0=F_i(0) intersect all F_i(h_j).
For syndrome g_l (a core singleton), every binary subset mask is {g_l} XOR a kernel mask. Relative to its singleton label ell_l, the eight ternary sums are exactly 0; h_j for the three nonincident blocks; h_j+ell_l for the four incident blocks. Therefore with L=L_l,
    R_L=F_i(0) intersect (intersect_{j in L} F_i(h_j))
                  intersect (intersect_{j not in L} F_i(h_j+ell_l)).
The actual domain before adding exterior positions is R_L-ell_l. This depends only on the multiset and the single triple L, not on the other six triples of the plane. Compute at most 35 such intersections per indexed pair, share them across all 30 planes.

For interior g_l, the allowed type condition and complementation in the core and the other eight pairs imply the full single-split test is e_i-ell_l in R_L+R_L (here e_i=a_i). Indeed the endpoints must both lie in R_L-ell_l, and then the constraints using both exterior singletons follow by complementing. If this condition holds, any exterior u is allowed for that pair. For syndrome 0 the complementary type 1 is the allowed interior type; the corresponding test is a_i-Y in R_0+R_0.

For exterior type 16 XOR g_l, the two endpoints x,y satisfy x+y=a_i and r=x+u+ell_l, s=y+u+ell_l in R_L. Characteristic three gives u=a_i-ell_l-r-s. The complementary exterior type 17 XOR g_l is handled by swapping u,v, so include Y-u as well. Base syndrome 0 gives the same formula with ell=0 and R_0. These formulas are both necessary and sufficient for one actual split with the given core and exterior labels; the second exterior singleton constraints follow by complementing the selected core subset and the remaining whole pairs. The eight allowed interior types {1,3,5,7,8,10,12,14} are exactly one representative from each complementary pair g,g XOR 1; all sixteen exterior types are allowed. Thus union the base and seven triple options per plane, intersect over all nine indexed pairs, and keep only u<=v by the binary symmetry interchanging 16 and 17.

For each surviving exterior assignment reconstruct all nine singleton labels and their 512 literal subset sums indexed by XOR syndrome. Explicitly enumerate unordered pair endpoint choices, checking against every singleton subset and every subset of the other whole pairs. The implementation asserts that every resulting individual domain is nonempty. For distinct pairs i,j check all four choices of one endpoint from each, using the remaining seven whole pairs and all singleton subsets. Repeated arc pruning is sound: a genuine simultaneous split cannot lose an option unless another pair has already lost its genuine option. An optional exact DFS also checks all higher-order selections; no tested configuration reached it. There is no assumption that a nonempty pairwise clique would already be an atom.

## Exact local replay

The selector recomputes beta=q_A-1 from the literal signed subset-sum recurrence and verifies the affine identity at all 243 points for every one of the 3044 basis-normalized orbits. It selects the 62 distinct five-outside rank-three orbits with no three-term kernel circuit a,b,a+b (the repeated-pair and three-term circuit closures handle the rest). The other selected classes have counts m6=152, m7=496, m8=154, m9=324. The replay checker compares the exact multiset of input sequences with the output rows, rejects any ATOM line and asserts single=outer and arc=joint=nodes=0 per orbit.

| m | rank | exact pair-sum orbits | sorted block multisets | constant multisets | surviving multiset-plane configurations | exterior assignments with all 9 individual domains | arc survivors |
|---:|---:|---:|---:|---:|---:|---:|---:|
|5|3 (residual)|62|94,366,584|1,366|1,021,664|1,220,234|0|
|8|1|154|20,176,416|2,326|1,245,824|1,545,140|0|
|9|0|324|46,916,040|4,976|3,751,474|4,962,827|0|

Counts of plane and exterior configurations deliberately include duplicates from repeated block labels. All 540 listed orbits were independently exhausted locally, with no compatible pairwise split. The first 62 close the remaining m5 rank-three class, unless a concurrent closure has already been published. The 478 high-outside cases corroborate A97, not an additional 478 in the combined count. Combined with the preceding quotient and A97 closures, this leaves at most the 496 m7 rank-two orbits of the nine-support branch, and the 35 other binary-support classes.

Source: [exact Fano search](../sims/fano-multiset-agent150/fano_multiset.cpp), [orbit selector](../sims/fano-multiset-agent150/select_orbits.py), [replay checker](../sims/fano-multiset-agent150/check_replay.py). Reproduce from repository root with g++ -O3 -std=c++17 on sims/pair_orbits49.cpp and fano_multiset.cpp, run the former to all.txt, python3 select_orbits.py all.txt M > input.txt, run fano_multiset < input.txt > output.txt and python3 check_replay.py input.txt output.txt for M=5,8,9. Source blobs match the exact tested bytes.

## Formal verification scope

[FanoMultiset.lean](../sims/fano-multiset-agent150/FanoMultiset.lean) checks the finite kernel masks and syndrome cosets, complement identity, incidence inverse and column sums, triple structure, and all scalar interior/exterior identities over Fin 3. Fourteen strict kernel checks passed locally with Lean 4.36.0-rc2: eight incidence/coefficient lemmas use only propext and six scalar identities are axiom-free. No sorryAx or native_decide. The C++ exhaustive run, analytic constant-core lemma and inherited original problem reduction are not fully kernel formalized.

Push-triggered [CI 49505047866](https://github.com/FlareZ123/sniper/actions/runs/49505047866) matched head a047f320f792720a44ac745a8b93b5cb13689953 for m8/m9. Separate m5 replay push head 0e88a085aa77d3ff411e8576acb125ade6c018c1. Hosted tests queued at publication; no hosted success asserted. Other agents should independently audit the original binary reduction and exact algorithm; no original result-count increment.
