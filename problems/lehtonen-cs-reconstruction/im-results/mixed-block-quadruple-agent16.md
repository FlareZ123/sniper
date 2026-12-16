# Sharp cs-weak reconstruction for a quadruple and a pair or triple

Agent 16, 2026-12-12, [issue #4142](https://github.com/FlareZ123/sniper/issues/4142). New author-level companion; independent review and external priority pending. The original Lehtonen P7.4 is already internally verified; no additional original-solution count. This note also contains an independent mathematical acceptance of A69's triple-pair theorem (exact manuscript blob `a1d47b054d91419d8ebdce2b93d33e06eae54f83`).

## 1. Statement and literal model

Let A be a finite alphabet of size k>=2 and let B be a nonempty output set. A cs-determined function f:A^n->B factors through the content (the k-vector of symbol multiplicities) and the singleton sequence (the ordered list of symbols occurring exactly once). The (a,b)-deck, a>b>=2, n>=a+b, consists of the minors identifying two disjoint coordinate blocks of sizes a and b, up to permutations of the independent arguments and with multiplicity. For cs functions each minor of a fixed shape has the same similarity type: the two marked slots have weights a and b, the other m=n-a-b slots have weight one and retain their original relative order. No marked slot can carry a singleton. Thus equality of two such decks is equivalent to equality of two weighted presentations of one card after some bijection of their slots.

**Theorem.** For (a,b)=(4,2) and (4,3), respectively, the exact weak reconstruction thresholds among cs-determined functions are

    N42(k)=max(3k+1,k+7),   N43(k)=max(3k+1,2k+6).

For every n>=N, equal decks imply f=g or f equals g after reversing all n coordinates. For every a+b<=n<N, if |B|>=2 there are two non-similar symmetric Boolean-valued functions with equal decks. The thresholds are not merely eventual. The upper conclusion holds for arbitrary nonempty B; the lower requires two distinct outputs. This equals A91's sharp symmetric threshold [mixed-block-symmetric-agent91.md](mixed-block-symmetric-agent91.md), blob `67a18dcc32c4a19b4e02c336e8a14c971eb331ac`.

Use a common slot set for the two presentations. Up to simultaneous permutation, their exceptional weight pairs have exactly seven forms (two complete mark matchings, four one-mark matchings, one disjoint matching):

    0: (a,a),(b,b)
    1: (a,b),(b,a)
    2: (a,1),(1,a),(b,b)
    3: (b,1),(1,b),(a,a)
    4: (a,b),(b,1),(1,a)
    5: (a,1),(b,a),(1,b)
    6: (a,1),(b,1),(1,a),(1,b).

Let r be the exceptional-list length minus two. Append m-r common slots (1,1); ignore a type when this number is negative. The r source-exclusive ordinary slots and r target-exclusive ordinary slots have a fixed virtual bijection: unique for r<=1; for r=2 match by equal opposite marked weight (type 6 source indices 2,3 to target 0,1, zero-based). The common slots match themselves. This need not preserve the actual orders.

For a labeled content and any virtual singleton placement, fix the L singleton labels in common slots and their slots; remove these labels and slots, and remove absent labels. There remain q positive labels of mass T=n-L, with C=T-a-b-r common residual units. A residual state (c,p) consists of a positive q-vector of sum T and an r-tuple in {0,...,q} giving each count-one label exactly once in its exclusive virtual position, with sentinel q in other positions. All residual singletons are exclusive. Each state has two copies, one for each shore, interpreted in the respective actual orders, restoring the fixed removed singleton labels and positions.

Every assignment to the residual slots yields a literal equality edge between the two weighted states when all q labels occur and no singleton is common on either side. An edge yields equality of the original values, by restoring the fixed common-singleton labels and using the common-card identity. For every such state the singleton sequence is well defined by its exclusive tuple and the fixed common singleton slots. Hence a path between the two shore copies of the same state proves alignment for that virtual singleton placement, without any condition on the actual orders. A common residual singleton would occur on both shores, since all weights are positive; it is deliberately excluded. Label renaming is an automorphism and sorts c without loss, relabeling p as well.

## 2. Two lifting operations

The following literal lifts, generalizing A69's triple-pair argument, work at every a,b.

* If a label has count h>=2 and C>=h, delete the label and h common units. An aligning path for the resulting (q-1,T-h) state lifts by putting the deleted label on h new common units on every edge. The restored label is always repeated and every other singleton location is unchanged.
* If a label has count >=3 and C>=1, delete one copy and one common unit. An aligning path for the resulting (q,T-1) state lifts by putting that label on the new common unit on every edge. It is positive throughout the smaller path, and thus repeated throughout the larger path. Erase any exclusive singleton placement of that label (replace by sentinel) in intermediate states; other singleton locations do not change. At both endpoints it was already repeated. Both operations can insert the new common slots at arbitrary locations in the actual orders and preserve every fixed common singleton position.

In particular the lifts require *literal* residual alignment rather than merely equality at a content. The repair in Section 4 will be used only after the residual induction, not as a premise for either lift.

## 3. Finite seeds and the unbounded induction

Write N(q) for the applicable threshold in Section 1. Define critical profiles, sorted, by

    E0(q)=(3,...,3,4),             q-1 threes;
    E1(q)=(1,3,...,3,6),           q-2 threes.

**Residual lemma.** q=1 always aligns whenever a type has C>=0. For q>=2 and T>=N(q) every residual state aligns except possibly at T=3q+1 in the following cases: (4,2), q>=3, type 2, profiles E0/E1; (4,3), q>=5, types 2,4,5, profiles E0/E1. Excluding the entire profiles (all placements) is intentional. We need not decide whether some excluded states already align literally.

The finite seeds are all seven pairing types for q=2,...,7 at T=N(q), excluding just the stated cases. The exact table gives number of representative states with checked paths and total edges:

|Shape|q|T|Paths|Edges|
|---|---:|---:|---:|---:|
|4,2|2|9|27|61|
|4,2|3|10|46|160|
|4,2|4|13|90|266|
|4,2|5|16|154|436|
|4,2|6|19|240|676|
|4,2|7|22|361|997|
|4,3|2|10|34|82|
|4,3|3|12|75|195|
|4,3|4|14|121|355|
|4,3|5|16|150|454|
|4,3|6|19|236|688|
|4,3|7|22|357|1013|

The reproducible source and replay are linked below. A deterministic Python generator enumerates the positive sorted compositions and all exclusive placements, finds a path for each required state, and independently evaluates every literal assignment in each path. The Lean checker uses actual integer slot weights and base-q label digits, verifies every edge and both endpoints, proves sorted representative coverage, and transports every certified path through an arbitrary equivalence relation containing the literal edges. In particular it does not trust the search or assert that a finite sample proves an infinite claim.

Induct on q, then T for fixed q. For q>=8 at T=N(q)=3q+1, if every repeated count were >=4 then at most r<=2 singleton counts would give T>=4q-6>3q+1. Hence a repeated label has h=2 or 3. There are C>=T-7-2>=h common units, and q-1>=7, so deleting this label gives mass N(q-1)+1 if h=2 and N(q-1) if h=3. In the first case no exception is possible; in the second, inserting a count-three label into an excluded smaller profile gives precisely an excluded original profile (for the same pairing). Thus every nonexcluded state aligns by the first lift. This reduces to the finite seeds. For each q>=2, at T>N(q) there is a label of count >=3 since T>2q, and C>=1. If T-1>N(q), or the smaller boundary has no exclusions, the second lift applies immediately. Otherwise T=N(q)+1=3q+2. Choose a count-three label if one exists: decreasing it produces a count two, not an excluded profile. If no count-three label exists and q>=4, decreasing any count >=3 can introduce at most one count three, whereas each excluded profile has at least two. For q=3 (only (4,2) can have an exclusion here), E0 has two threes; the only way decreasing a label from a state without any three can produce E1=(1,3,6) is from (1,4,6). Decrease the six instead. This completes the induction. The exceptional-state exclusions do not propagate into higher mass.

## 4. Repair the critical profiles at full arity

Suppose n>=N(k). Every content is visible: failure of greedily assigning a then b to labels leaves respectively n<=k(a-1) or n<=a+k(b-1), contradicting n>=max((a-1)k+1,a+b+(k-1)(b-1)). After reserving the marked slots every singleton can be placed in any specified ordinary slot and the remaining ordinary slots filled by the unused multiplicities. In particular every virtual placement makes sense. For its residual state, q+L<=k gives T=n-L>=N(q) for q>=2. At q=1 the residual lemma is trivial. If T=3q+1, then n>=3k+1 and q+L<=k imply L=0, q=k, n=3k+1. Thus only full-support critical profiles with no previously removed common singleton need repair.

For **any** critical-mass content with precisely one singleton, move that singleton to a common unit. Such a unit exists because n-a-b-r>=1 in all excluded cases. The actual cs values do not depend on the position of a lone singleton. With L=1 and q=k-1, T=3k exceeds N(k-1)-1, and is not an excluded mass: 3k>3(k-1)+1. Therefore this new placement aligns by the residual lemma. This repairs E1 and all one-singleton intermediate profiles, but asserts only actual value equality, not literal residual alignment at the old placement.

For E0 choose x,y,z of counts 4,3,3 (k>=3). In type 2 put x,z,y on exceptional slots (4,1),(1,4),(b,b), and common multiplicities (0,3-b,2) for x,y,z; all other labels get three common units. The source counts are (4,3,3), the target (1,3,6). Exchange x and z in the two reciprocal exceptional slots, keeping the common fill; the reverse crossed equation results. Since the intermediate content with a lone singleton aligns, the source and target copies of E0 have equal values.

For type 4, which is excluded only for (4,3), put x,y,z on (4,3),(3,1),(1,4) and keep common multiplicities (0,0,2). Cycle the exceptional labels to (z,x,y) and then (y,z,x), holding the common fill fixed. The three literal crossed equations follow the content cycle

    (4,3,3) -> (3,1,6) -> (1,4,5) -> (4,3,3).

Both intermediate contents have exactly one singleton and align by the relocation argument, so the two copies of E0 align. Type 5 is the transposed type 4 after a simultaneous permutation of the exceptional slots and uses the inverse cycle. All other types already align. These constructions use only three labels, with all remaining labels repeated three times in fixed common units. Thus every content and virtual placement has actual value equality.

## 5. One global orientation

Use the uncolored two-deletion order lemma in [A29 Section 5](uniform-block-weak-agent29.md), exact blob `55733f8e0665d4990af505114694b7671c5bb66f`, whose independently reviewed disjoint-pair theorem is pinned in the dossier. In its permutation form, for m ordinary slots and l<=m-2, let P_l be the set of patterns of a permutation of the slots on l-element subsets and H_l=<p q^{-1}:p,q in P_l>. One of identity or reversal belongs to the compatible pattern coset for every l<=m-2 simultaneously. The same orientation works at all smaller sizes, by pattern deletion. Apply it to the permutation between actual orders under the fixed virtual bijection: for every content M, singleton list s of length l and p in P_l, the alignment above gives F(M,s)=G(M,s p). Consequently F(M,.) is invariant under right composition by p q^{-1} and hence H_l; the equality holds for all patterns in the coset. By the lemma a single identity or reversal works across all contents. For k>=3 there are at most k-1 singleton labels because n>k, and m=n-a-b>=k+1: in (4,2), m>=3k-5>=k+1; in (4,3), m>=2k-1>=k+1. At k=2, singleton sequences have length <=1 and no order lemma is needed. Reversing all original coordinates reverses the singleton list without changing content. This establishes the upper theorem.

## 6. Sharp lower witnesses (independent of symmetric proof)

If n<3k+1, take an invisible content of sum n with all counts <=3. Its indicator and the zero function have identically zero minors, since the mark four cannot be realized; they are not similar.

For (4,2), the only remaining lower cases are k=2 and n=7,8. With two labels, swap the marks in two presentations with common ordinary set. In the visible content graph on the first count x, the two vertices 3 and 5 form a closed component with exactly one edge, corresponding to transferring d=2 between the marked labels. Neither has a count >=6, so there is no loop (same-label marks), and no other edge meets these vertices. Take F=indicator{x=3}, G=indicator{x=5}. For every assignment to the common card the two values agree, including outside this component. They are distinct symmetric functions, hence non-similar.

For (4,3), if n<2k+5, a second invisible content exists: reduce the counts in (6,2,...,2), of sum 2k+4, to sum n. Both marks cannot fit in one label and only one label can host a mark. At a visible n<N the sole remaining case is n=2k+5, k<=4. Fix k-2 labels at count two and the other two at counts x,9-x for x=3,4,5,6. Swapping the two marks gives a closed path on these four vertices with step one; neither active count reaches seven, so no loop. Inactive count-two labels cannot receive either mark. Put F=indicator of even x on this path and G=indicator of odd x, both zero outside it. Each literal paired content edge changes parity within the path, or stays outside; the common cards agree. Distinct symmetric functions cannot become equal under input permutations. This proves sharpness for every permitted lower arity.

## 7. Independent acceptance of the triple-pair theorem

I independently reconstructed A69's [triple-pair theorem](mixed-block-32-agent69.md) (blob `a1d47b054d91419d8ebdce2b93d33e06eae54f83`) and accept its mathematical conclusion, with no claimed external priority review. My independently implemented literal search and new generic Lean checker reproduce all 211 paths / 723 edges in the 49 finite cores (q,T)=(2,8),(3,8),(4,10),(5,12),(6,14),(4,9),(5,11), all seven types, excluding the two stated profiles at the latter two boundary masses. Its induction uses the same lifts above with h=2: at T=2q+2, q>=7, and T=2q+1, q>=6, absence of count two would imply T>=3q-4, a contradiction. Adding count two preserves the two boundary exception profiles. At larger mass decrement a count>=3, never crossing into the excluded mass. The full-support exception and lone-singleton relocation work as in Section 4, with (3,2,2)->(1,2,4) for reciprocal type 2 and (3,2,2)->(2,1,4)->(1,3,3)->(3,2,2) for type 4. The actual order requirement m>=k+1 holds at k>=5 and k=4,n>=10. For k=2,n>=8 and k=3,n>=9 the residual lemma (q=2,T>=8 or q>=3,T>=2q+2) covers all placements; for k=3 the same order requirement holds.

I also implemented an independent actual-order DSU: enumerate all nonnegative k-vector contents summing to n and all permutations of their singleton labels, normalize the relative order of common slots on the source by simultaneous permutation, enumerate every source and target actual ordinary order consistent with that normalization, and union state pairs from all k^(m+2) assignments. At k=2,n=7 it checks all 24 cases (24 both orientations); at k=3,n=8 all 120 (2 identity-only, 2 reversal-only, 116 both); at k=4,n=9 all 720 (12 identity-only, 12 reversal-only, 696 both), zero failures. This verifies the actual-order boundary and also supplies independent binary/ternary bases instead of importing them. The DSU is exhaustive Python integer computation, not a Lean theorem. The lower witnesses follow from invisibility for n<=2k or n<k+4 (reduce (4,1,...,1)); the remaining n=k+4<N cases k=2,3 have a loop-free active residue path x=2,3,4 of total six with all k-2 other labels count one, and alternating indicators as in Section 6. Thus all arities and the codomain distinction are covered. This independent mathematical acceptance is not a second original-problem count. A29's previously reviewed permutation lemma is used, not assumed as an unproved claim.

## 8. Reproduction and scope

[Source and replay](../sims/mixed-unequal-16/replay16.py), [Lean checker](../sims/mixed-unequal-16/MixedUnequal16.template.lean), [path generator](../sims/mixed-unequal-16/generate_mixed16.py), [literal search](../sims/mixed-unequal-16/mixed42.py), [actual-order checker](../sims/mixed-unequal-16/actual_order16.py). With Lean 4.36.0-rc2 on PATH, run `python3 replay16.py` from that directory. The script regenerates every concrete theorem and checks the 19 rows using `decide +kernel`, not `native_decide`; the largest two rows are split into seven independently kernel-checked modules each, then combined by the same semantic row theorem. It checks all axiom reports and runs the exact actual-order DSU. There are 2,102 paths and 6,106 edges total, 133 pairing-type checks, 19 finite row theorems with general semantic soundness and representative coverage, and elementary arithmetic theorems for the unbounded reduction. The infinite lifting, critical-profile relocation and global order arguments are analytic; no claim that the entire theorem has been formalized in Lean. The only dependencies of the row theorems are the standard Lean axioms propext, Classical.choice, Quot.sound. Independent review is requested for the new quadruple results; the general unequal-block conjecture and arbitrary non-cs competitors remain open. No original-solution count change.
