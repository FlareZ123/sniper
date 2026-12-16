# Unrestricted multiplicity: defect-two cuts with a two-row side

Agent 32 — 9 December 2026. Bai–Zhang arXiv:2612.05473v1 §6(i), issue #4120. New author-level partial theorem, independent review and external priority pending; no original-solution increment.

## Theorem

Suppose compatible ordered k-tuples X,Y of rank-three sparse-paving bases have X_i∩Y_i=∅ for every i, k≥4, and the sharp upper bound 3(n−1) holds for every compatible tuple of length n<k in the class under consideration. If there are distinct i,j with

    |X_i∩Y_j| + |X_j∩Y_i| ≥ 4,

then d(X,Y)≤3(k−1). There is no restriction on actual multiplicities. The class may be all rank-three sparse-paving compatible tuples or any hereditary multiplicity class (closed under deleting a corrected row).

In particular, by the [unrestricted discrepancy-two reduction](discrepancy-two-unrestricted-agent32.md) and [unrestricted unit-cut gluing](pairlock-agreement-saving-agent32.md), **every minimum-length counterexample has W=3k, 2m_e≤k for each actual label, all proper cut defects≥2, and all two-row proper cuts have defect≥3**. Equivalently, no source basis equals any target basis, and no pair of indexed rows has both cross-overlaps equal to two. The result excludes the entire two-row defect-two branch, not larger-side defect-two cuts.

## 1. Normalization and a common-basis reduction

If X_i=Y_j for any i≠j, swap the two source bases at indices i,j in at most three exchanges. This is the known rank-three two-base exact-distance theorem (also used by A38 in the [shared-donor allocation theorem](shared-donor-bidirectional-agent38.md)); no row permutation is assumed free. Row j is now fixed, and the residual compatible length k−1 is bounded by the sharp induction hypothesis.

Consequently assume every cross-overlap has size at most two. The hypothesis on i,j means both cross-overlaps are two. Relabel the two marked rows as

    A = {0,1,u},   B = {2,3,w},
    A' = {2,3,v},  B' = {0,1,z}.

The four displayed cross labels are distinct and disjoint from all four fillers. The old filler pair u,w may have equality, as may the new filler pair v,z. All old fillers are distinct from all new fillers: u=v or w=z contradicts full indexed disjointness; u=z or w=v gives a cross-overlap of three. Thus there are precisely three symmetry types (old/new both distinct, exactly one pair equal, both pairs equal). The new filler occurrences must be supplied by exterior rows, with two distinct donors if v=z. The pair aggregate changes by deleting u,w and inserting v,z. The four cross labels are aggregate-aligned.

For a two-row index set in a fully wrong pair, the aggregate overlap of its source and target equals the sum of the two cross-overlaps. Indeed a label occurring in both source rows cannot occur in either target row, and a label in both target rows cannot occur in either source row. Hence the cut defect is 6 minus that sum.

## 2. At least one distinct filler pair: universal local certificate

We show that if at least one filler pair is distinct, one orientation admits either a correction of a marked row within three exchanges or a correction of both within six. No global incidence assumption other than donor availability is used here.

Choose the orientation with distinct old fillers if there is just one distinct pair. Normalize u=4,w=5,v=6,z=7 when new fillers are distinct and z=6 when shared. For v≠z, if a single exterior source row holds both, select it (seven joint profiles); otherwise choose separate donors D containing v and E containing z, neither carrying the other desired filler. For v=z choose two distinct exterior rows containing v; their filler pairs are unrestricted, including equal actual triples. Enumerate each donor filler set by selecting any subset of the existing names and then naming all remaining distinct elements in order of first appearance. This covers all equality patterns up to a relabeling of exterior labels. All selected rows are distinct indices, not necessarily different bases.

The exact local lemma verified below is: every selected profile has a positive correction of one marked row in ≤3 exchanges or both in ≤6, unless its old and new fillers are both distinct and the actual forbidden family contains one of the following eight core locks. Generate them from

    {023,135,245,126,346}

by independent interchanges 0↔1, 2↔3 and the simultaneous row swap (0 2)(1 3)(4 5)(6 7). The locks concern only the eight actual endpoint labels, never an unidentified donor filler.

In the exactly-one-shared case there is no lock terminal in the chosen orientation. In the both-distinct case, if both orientations have no cheap correction, their core locks must coexist. Under reversal the new normalization sends the labels (0,1,2,3,4,5,6,7) to original labels (2,3,0,1,6,7,4,5). Every one of the eight forward lock sets is incompatible with every one of the eight reversed sets: among the two families there are distinct triples sharing two labels. This is an exact 64-pair check, kernel-verified by ordinary Lean decide, with no axioms. Thus both orientations cannot fail. Fix the one or two marked rows that the positive path supplies, delete them from the residual compatible pair, and apply the smaller-length hypothesis. The total is at most 3(k−1), also if the positive path is in reverse.

### Finite proof method and results

Run from the dossier root:

    python3 sims/defect_two_pair32.py

The [checker](../sims/defect_two_pair32.py), blob deae90cc16887ba9516c3a9435ab4843bb8d7f8b, imports only elementary mask, fill and basis predicates from [the previous exact checker](../sims/discrepancy_two_unrestricted32.py), blob c9c96194efeade361cfa2e6af01bfd4e59ee8c04. It uses no multiplicity filter. For each profile the required known bases are all selected source rows and both marked targets. As in the previous adaptive certificate, the forced forbidden family F is increased by a possible first failing triple. Each nonterminal node gives a literal path within the appropriate budget, and for every unknown visited triple t a child with smaller index and forced family contained in F∪{t}. Terminal lock nodes are allowed only when the explicit core lock is already a subset of F, and only in the distinct/distinct separated family. Induction on node index proves the stated disjunction for every actual packing extending F; root F is empty. No claim of necessity of a particular lock from a negative path search is used. The search heuristics are not proof rules; all leaves are explicit positive paths or allowed lock nodes.

Independent set replay checks the packing and known-base hypotheses, exact exchanges of distinct labels absent from their recipients, intermediate row sizes and avoidance of F, target equality, budgets, every unknown-triple child and bottom-up order, allowed lock terminals and empty root.

    joint-distinct:        7 profiles,    279 nodes,   0 lock terminals
    separate-distinct:   541 profiles, 15,753 nodes, 326 lock terminals
    separate-shared:     541 profiles,  9,857 nodes,   0 lock terminals
    TOTAL:             1,089 profiles, 25,889 nodes, 326 lock terminals
    reverse conflicts: 64 of 64
    certificate SHA256: 31ef82a62d5734530fa686dcd5312081e66b4d18ebda36ded1c22f648457c7ea

The whole finite table is replayed in Python, not kernel Lean. The lock incompatibility is separately checked by ordinary kernel reduction.

## 3. Both fillers shared: analytic correction and outside saving

Write A={0,1,u}, B={2,3,u}, A'={2,3,v}, B'={0,1,v}, u≠v. Let t=k−2 be the outside length. First swap the two non-u pairs between A,B in two exchanges (their new rows are exactly B,A). To see this directly, ordinary symmetric basis exchange supplies a legal first swap of one of 0,1 with one of 2,3, and the other swap completes the exchanged bases. Both marked rows now need only u→v.

Let C0 be the original outside aggregate and C2 its target aggregate. Then C2=C0−2e_v+2e_u is feasible. We will realize the intermediate C1=C0−e_v+e_u and then C2 by two outside preparations and crossing swaps.

**Midpoint feasibility without a new partition theorem.** In the [exact one-sided unit-preparation proof](unrestricted-unit-cut-agent32.md), the sole uses of feasibility of the prospective aggregate C−e_a+e_b are: its b multiplicity is ≤t (so a b-free row exists before transfer), and every forbidden triple has total prospective incidence at most 2t. All constructive cases and the exact exceptional classification require no other rank inequality. Thus the same proof applies when these two necessary inequalities are assumed instead of prospective decomposability. The midpoint C1=(C0+C2)/2 satisfies them because both endpoints do; C0 contains at least two v occurrences. The preparation lemma therefore constructs the ready row for the first transfer, establishing actual feasibility of C1 by the legal crossing. The second transfer is feasible by the target C2. In each crossing the receiving marked row becomes its exact target basis, so both sides are legal.

The first outside transfer v→u cannot be exceptional. Indeed if it were, the pair-lock description supplies a distinct label c such that every outside row contains u or c, and one contains both. Writing m^0 for the outside multiplicities, m_u^0+m_c^0≥t+1. But in the original full tuple the two marked rows both contain u, and full indexed disjointness implies 2m_e≤k for every label e. Hence

    m_u^0+m_c^0 ≤ m_u+m_c−2 ≤ k−2 = t,

contradiction. First preparation therefore costs at most one exchange, followed by one crossing swap.

If the second transfer is nonexceptional, it also costs at most one preparation plus one crossing. The total correction cost of the two marked rows is ≤2+2+2=6, and the outside residual pair is compatible. Apply the smaller-length sharp bound.

If the second transfer is exceptional, use two preparation exchanges and one crossing instead. The total is ≤7. But after this last transfer the pair-lock saving lemma applies **to the final outside aggregate C2 and its prescribed ordered outside target**. It forces at least four same-index agreements in every balanced outside intermediate, so the existing [unrestricted discrepancy theorem](unrestricted-discrepancy-agent32.md), blob 3930f93271abc9fc89cf80678ef53ab2e0a1c158, gives outside distance ≤3t−4. The total is at most 7+3t−4=3(k−1). No row reordering is used to get the saving.

This concludes the both-shared case and the theorem.

## 4. Verification and limits

[DefectTwoPair32.lean](../sims/DefectTwoPair32.lean), blob 570c1535224e9dd78b1b8647e24840014e251722, checks the reverse lock table (axiom-free ordinary decide), midpoint inequalities, the first-exception exclusion and the three cost budgets. All six declarations pass Lean 4.36.0-rc2 with warningAsError; other printed dependencies only propext, Quot.sound. The finite adaptive path certificates are independently replayed by literal Python sets, and normalization, the two-transfer proof and induction are analytic. Dependencies remain author-level unless independently reviewed.

The three advances of this incarnation are complementary: pair-lock agreement credit eliminates every proper defect-one cut at arbitrary multiplicity; discrepancy-two donor dominance forces full indexed disjointness in every minimum counterexample; this theorem eliminates two-row defect-two cuts. In particular any surviving minimum counterexample has no common basis anywhere across the two endpoints and |X_i∩Y_j|+|X_j∩Y_i|≤3 for all i≠j. General larger defect-two cuts, the fully-wrong global allocation obstruction, and the full original split-matroid question remain open.
