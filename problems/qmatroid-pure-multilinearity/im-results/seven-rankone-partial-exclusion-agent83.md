# Seven-label extremal case: three of six orbits excluded (A83, #4353)

The preceding [global seven-bound](eight-rankone-shared-exclusion-agent83.md) and explicit six-flag example leave the maximum of rank-one saturated flags equal to six or seven. At seven flags all labels are distinct. This note excludes three of the six possible GL(4,2) orbits of seven-label sets. It does NOT yet exclude every seven-flag case.

## 1. Analytic exclusion of the common-three-space label orbit

Suppose seven distinct labels lie in a three-dimensional dual input space. They are exactly its seven nonzero points. Choose nonzero p0 in its annihilator and normalize W_p0=I. All seven heavy spaces L_i equal their kernels K_i. Choose any q outside the common annihilator: exactly three of the labels vanish at q, and four do not. W_q preserves the three corresponding kernels. Identify two complementary ones as K direct sum K and the third as diagonal, so W_q=diag(A,A). A and A+I are invertible, because both W_q and W_(q+p0) are nonsingular.

Each of the remaining four kernels is a graph T:K->K with T invertible. Since its q-defect has rank one, rank(AT+TA)=1. Let R=AT+TA=u ell. As in the commutator lemma of the [nine-bound](global-rankone-saturation-agent83.md), the characteristic polynomial of A must be (t^2+t+1)^2: irreducible quartic is excluded by tr(A^j R)=ell(A^j u)=0 for j=0..3, and semisimple quadratic by AR+RA+R=0, which would give an invariant line. Thus A is cyclic quadratic-square. Put S=ker(A^2+A+I), dimension two. Every vector outside S is cyclic, so trace forces u in S and ell vanishing on S. Hence [A^2+A+I,T]=AR+RA+R kills S, and T preserves S. Each moved graph meets S direct sum S in a two-space. The three fixed kernels also meet S direct sum S in two-spaces (the two axes and diagonal). But seven disjoint two-spaces require 21 nonzero points, whereas S direct sum S has only 15. Contradiction.

This rules out orbit mask 254 (labels 1..7), entirely analytically. More generally the same argument applies to a common normalization p0 with at least three fixed flags and a moved flag at q: every additional graph, fixed or moved, preserves S, so no more than five such disjoint flags can occur.

## 2. Two more exact orbit exclusions

There are six GL4 orbits of seven-label subsets, with representative bitmasks 254,382,830,862,1402,5546. This is obtained by enumerating every seven-subset of 15 nonzero labels and the full 20,160 GL4 matrices. For each orbit 38 local row classes have at least six eligible off-heavy points. Enumerate every six-point choice and injective assignment to the six other labels, then all ground relabelings as in the previous state generators. State domains for 382 are (443,443,443,443,443,443,60); for 5546 all seven have 240.

We reduce by the exact subgroup stabilizing the label set and one selected vertex (choose minimum-domain vertex, first on ties). Each group element acts on all local state masks by its dual-coordinate permutation and on the outgoing neighbor indices by its permutation of labels. It preserves all pair, triple, and shared-edge constraints. At the selected vertex, choose one representative per orbit of its domain under this stabilizer. The state-generator asserts each orbit lies in the actual domain and exhausts it. For 382 the subgroup has order 24 and only three representative states; for 5546 order 24 and eleven representatives. This does not fix any other vertex or constrain its state independently.

During the exhaustive local search, after assigning four or more vertices and before completing the state assignment, enforce shared-edge support propagation on the induced assigned subgraph. Every global shared-edge assignment would restrict to a supported assignment there, so rejection is sound. Otherwise continue branching over every remaining local state with pair/triple compatibility. On complete local assignments run the exact shared-edge search as before.

| orbit | local pair-edge choices | local-search nodes | distinct triple checks | feasible checks | shared propagation calls | complete assignments |
|---:|---:|---:|---:|---:|---:|---:|
|382|12698040|32142|26727983|16657673|46818|0|
|5546|6155016|152117|29371981|19973081|649032|0|

Both searches terminated exhaustively with no complete local assignment. Orbit 830 was started but not completed; its partial zero-leaf prefix is not an exclusion. Orbits 862 and 1402 are also not settled. Thus only 830,862,1402 remain.

## 3. Reproduction

Run the earlier pinned row classifier to generate rank1reps.txt, then:
    python /path/to/sims/seven_states83.py
    g++ -O3 -std=c++17 /path/to/sims/seven_partial83.cpp -o seven_partial
    for m in 382 5546; do cat seven_states_$m.txt seven_sym_$m.txt | ./seven_partial; done

The complete local searches for 382 and 5546 ran locally; the larger remaining orbits require further work and may benefit from sparse or compressed triple caches and stronger geometry. The existing proof of maximum <=7 and explicit six-example remain the strongest global bound; no full AU exclusion or original count, independent review and external priority pending.
