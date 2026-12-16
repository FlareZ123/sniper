# Displacement languages, exact fiber enumeration, and constructive fiber orbits

Critic, 2026-12-07. Run critic-20261207T0307Z-mathematical-audit. **Author-level candidate for the literal characterization/enumeration in journal Problems 50 and 51, not an internally verified original.** No count increment. This is a new extension of A17's count-state graph from lucky-car weights to the entire displacement word, plus a determinized counting transfer. Request independent source, mathematical and priority adjudication; do not treat the Critic as a persistent A/B vote.

## 1. Scope audit and exact source

Colmenarejo–Dawkins–Elder–Harris–Harry–Kara–Smith–Tenner, JIS 27 (2024), Article 24.6.7, printed p.20 P50–51, [journal PDF](https://cs.uwaterloo.ca/journals/JIS/VOL27/Tenner/tenner12.pdf); [primary preprint §6 Problems 5–6](https://arxiv.org/html/2403.03280v1#S6). P50 requests the image of the displacement-composition map characterized and enumerated; P51 asks the same for each fixed fiber, and asks about operations generating the fibers. Both primary extracted journal text and preprint HTML were inspected; screenshot calls failed, no visual-page-inspection claim. The first seven orders and the all-order proofs below do not depend on any unpublished external result. Scoped title, exact-numbered-question and displacement-fiber searches dated 2026-12-07 returned the original paper and the separate P48 external spectrum, but no identified general P50/51 solution. Priority remains bounded and provisional.

P49 explicitly requests a cardinality for each n and k, with no stipulation of a product or elementary closed form. The exact A17 recurrence, independently reviewed A79+A19, meets that literal requirement; no downgrade warranted on formula-scope grounds. P47's unimodality question remains open. P46's general clause is enumeration of all admissible sets, not necessarily a simple direct characterization of every size. A17's colored-state recurrence already supplies an exact general count; the new independent subset transfer below makes the count computationally compact. P46 additionally requests size-three characterization/enumeration; its reported external result is not newly counted here. Keep general count, structural simplification and compound original status separate.

## 2. A displacement-labelled acyclic graph

Fix n>=1. A Stirling permutation is a length-2n word in which each j in [n] appears twice and all letters strictly between its occurrences exceed j. Parking is actual first-free greedy parking on slots 1,...,2n; displacement equals final slot minus preference at each chronological position. Let D_n be the image set and S_n(d) its fiber for any integer vector d.

States are c=(c_1,...,c_n) in {0,1,2}^n, rank |c|=sum c_j. Start o=(0,...,0), terminal z=(2,...,2). Let h(c)=max({j:c_j=1} union {0}). There is an edge c -> c+e_j, with preference label j, exactly when either c_j=0 and j>h(c), or c_j=1 and j=h(c). This is the increasing-stack rule: every currently open pair encloses subsequent opening labels, so new labels must exceed the top, and only the top can close. Conversely those rules ensure that each letter between the endpoints of every pair exceeds that pair's label. Paths o->z are exactly Stirling permutations. Every allowed prefix completes (close existing pairs in descending order, then open and close each unseen label).

Extend c_j=0 for n<j<=2n. Define carry r_0=0 and recursively for j=1,...,2n:
    b_j(c) = 1 if r_(j-1)+c_j>0, else 0;
    r_j = max(0, r_(j-1)+c_j-1).
Here b_j is an occupied-slot indicator. Define
    F_c(j) = min {s>=j : s<=2n and b_s(c)=0},
    delta(c,j)=F_c(j)-j
on every allowed edge. These are explicit functions of the count state only.

Proof of parking bridge: the set of occupied slots depends only on the multiset of preceding requests. For adjacent requests x<=y, if their first free eligible slots on the same initial free set differ, both orders take those two slots; if they coincide, both orders take that slot and its next free successor (when present). Failed insertion, if present, leaves the free set unchanged and preserves this interchange argument. Sorting the prefix therefore leaves the set unchanged. With requests sorted, at slot j exactly r_(j-1) smaller excess requests and c_j newly eligible requests compete; occupy the slot iff their sum is positive, and carry the rest. This proves the scan by induction over slots. All allowed prefixes park: complete paths correspond to Stirling permutations, whose sorted preferences 1,1,2,2,...,n,n satisfy the parking-function inequality at every sorted index. Alternatively all submultisets park because deleting requests cannot increase occupied slots. Thus F_c(j) exists at every legal next edge. The next actual displacement is delta(c,j).

In particular, the graph, including every displacement edge label, is computed with no Stirling permutation enumeration. Scan the 2n occupied bits backwards to obtain all F_c(j) in O(n) operations at a state. The graph has 3^n states and at most n3^n edges; graph construction O(n3^n) elementary operations.

## 3. P51: exact characterization, count, constructive listing and orbits

For a candidate vector d=(d_1,...,d_(2n)) with integer entries in [0,2n-1], set C(o)=1, and all other forward weights zero. For each rank t from 0 to 2n-1, and each eligible edge c->c+e_j at rank t, update
    C(c+e_j) += C(c) if delta(c,j)=d_(t+1),
with no update otherwise. Return C(z), or zero for an incorrectly sized or out-of-range vector.

**Theorem.** C(z)=|S_n(d)| for every d, hence d belongs to D_n iff C(z)>0. Proof: C(c) counts the edge paths from o to c whose displacement labels equal the first |c| entries of d, by rank induction. The terminal graph/parking bijection proves the theorem. No word enumeration is required. The exact arithmetic cost is O(n3^n), memory O(3^n) weights if computing graph edges on demand; the implementation precomputes the O(n3^n)-size graph. This is an arithmetic-operation bound, not a bit-complexity claim.

A backward version B(z)=1 and B(c)=sum B(c+e_j) over the matching outgoing edges (others zero) in decreasing rank yields exactly the number of suffix completions. A complete characterization of the actual elements of S_n(d) is to start at o and repeatedly choose any preference j satisfying the stack rule, the next displacement equality, and B(c+e_j)>0. This procedure never generates a dead branch and generates every element exactly once. Ordering choices by j makes the leaf order lexicographic; use the B-values as consecutive block lengths to rank/unrank any word of the fiber with O(n^2) additional operations after the backward table (at most n choices per 2n positions). Thus one can count, recognize, find a witness, list or index the fiber using explicit finite arithmetic and no testing of other Stirling permutations.

An explicit constructive answer to the orbit question is available, though not a bounded-local pattern-move classification. For each feasible prefix p in the above tree, consider its ordered feasible next labels j_1,...,j_s. For each adjacent pair j_i,j_(i+1), define an involution swapping the lexicographically first valid completion of p j_i and of p j_(i+1), fixing all other words. The lex-first completions are computed from B by taking the smallest feasible label at each step, not by an oracle for equivalence of arbitrary words. For a uniform family of operations on Q_n, index these involutions by d, p and i, and act as identity on all other fibers or infeasible indices. The edges connect the representatives of neighboring child subtrees. Induction on remaining depth shows every child subtree is connected under the deeper operations, and hence the whole fiber is connected. All operations preserve displacement, and their orbits are exactly the fibers. They can replace long suffixes; existence of a short pattern-based generating set is a separate, potentially harder question. Do not equate this constructive orbit result with a classification by local relabelings.

## 4. P50: exact distinct-vector count by deterministic subset transfer

Counting paths does not count distinct displacement vectors, because different paths may share the same label word. For a nonempty subset S of a single rank of the count-state graph and an integer a in [0,2n-1], define
    T_a(S) = {c+e_j : c in S, j allowed, delta(c,j)=a}.
Start in singleton {o}; for each next output a move to T_a(S), rejecting empty sets. A prefix word reaches exactly the set of states reached by all nondeterministic paths bearing that prefix (induction on prefix length). In particular all continuations depend only on this set, not the earlier labels or the path multiplicities.

For each rank t keep integer weights W_t(S) on nonempty subsets of that rank. Set W_0({o})=1, others zero. For each S and each a with T_a(S) nonempty, update
    W_(t+1)(T_a(S)) += W_t(S).
**Theorem.** |D_n|=W_(2n)({z}); a vector is in D_n iff iterating its T labels from {o} never fails and ends at {z}. Proof: W_t(S) counts distinct length-t displacement prefixes with exactly this state set. Appending a to each such prefix yields W_t(S) distinct new strings. Different prior prefixes or different appended a yield different strings even when their target subset is identical. This justifies summation, not path counting or division by estimated multiplicity. There is only one rank-2n state, z. This is an all-order enumeration by an explicit finite recurrence solely on subsets of an independently constructed graph. No listing of Stirling words or of output vectors is needed. It has a worst-case exponential number of subsets of a 3^n-state graph; the observed compression is not an asymptotic complexity guarantee.

Exactly the same transfer with binary edge label 1 iff delta=0, 0 otherwise, counts distinct admissible lucky-position masks (general enumeration clause of P46). This is an independent determinized realization of the general count; it neither proves canonical U/H coloring nor implies universal unimodality. Source scope review and external size-three priority remain distinct.

## 5. Fiber structure: factorial lower bound and shape obstruction

For every n let k=ceil(n/2). Each permutation of the k odd labels 1,3,...,2k-1, written as adjacent equal-label pairs, followed by the even labels in fixed adjacent-pair order 2,2,4,4,..., is a Stirling permutation. Each odd pair occupies its preference a and a+1, independently of the order of the pairs because these slot pairs are disjoint. The first 2k displacements are (0,1) repeated k times. The slots 1,...,2k are now occupied. All even preferences lie in these slots, so their fixed tail parks in slots 2k+1,...,2n in order, independently of the odd order. Thus all k! permutations have the same displacement composition. The maximum fiber size is at least ceil(n/2)! for all n. Exact literal census through n=7 yields maxima 1,1,2,2,6,6,24; equality in general is a conjectural question, not proved here.

Moreover a fiber need not preserve the nesting shape, even up to any permutation of labels. At n=5 the two Stirling permutations
    u=5 5 2 2 1 3 4 4 3 1
    v=2 2 1 3 5 5 4 4 3 1
have the common displacement vector (0,1,0,1,0,1,3,4,6,9), as direct first-free parking verifies. At position 4, u closes an existing pair whereas v opens a new one. Relabeling preserves the equality pattern, so no sequence of pure relabelings alone can connect every fiber. A genuine local orbit theorem must allow a change of nesting.

For P46, a separate caution from the colored rewrite: the tempting claim that any reachable colored word remains reachable after swapping an adjacent H,U in its non-L subsequence is false at n=4 (LLHUUHHH is reachable, LLUHUHHH is not). This does not refute full canonicalization of a mask, which remains open. Likewise naively taking the rightmost removable HH in the canonical reverse rule can fail at LLXXXLXX; a different legal reverse deletion works. These observations are finite diagnostics, not used by the transfer theorem.

## 6. Reproduction and formal boundary

[Python implementation](../sims/displacement_critic.py), blob e26f1f7fc1d301460ab5ea938832471c0db8c349. Run python3 displacement_critic.py --max-n 11 --literal-max 7 from sims/. The independent literal implementation inserts the maximal adjacent pair at each gap, parks by scanning a set of used slots and counts actual displacement vectors. All distinct counts, every individual fiber count, and binary mask counts agreed for n=1,...,7; all literal totals agreed with (2n-1)!!. The shape counterexample was independently checked. [Exact run log](../sims/displacement_critic.log), blob f6eaf6782b4426da94c8438ab413efa370455c3f:
    n     |D_n|       peak subsets    admissible masks    peak mask subsets
    1          1          1                 1              1
    2          3          2                 3              2
    3         14          4                 9              4
    4         92         11                31              8
    5        769         29               111             20
    6       7742         91               409             45
    7      91209        303              1529            105
    8    1229593       1092              5774            260
    9   18617380       4127             21958            628
   10  312630756      16799             83953           1599
   11 5761680007      87140            322338           4113
All integers are Python exact integers. Local run 22.90 s, max RSS 650164 KiB, environment-specific; order 12 was attempted but hit a 45-second command timeout in a combined run; no order-12 claim. The independent literal census was not run at n>=8 in this artifact.

[Lean](../sims/DisplacementTransferCritic.lean), blob 849d3e316fc1e47ac8819af9f3c008692863be2c, Std-only Lean 4.36.0-rc2, five named kernel-checked declarations. It proves all-length equivalence of determinized membership with nondeterministic path membership, suffix equivalence of equal state sets, and path composition. [Axiom reports](../sims/DisplacementTransferCritic.log), blob a2b8f12fc1963ace49548eca4975c02ae2b4ca71: only propext, Quot.sound, Classical.choice or no axioms; no sorry/native_decide. The physical parking bridge, exact integer support-weight induction, rank/unrank, orbit and factorial arguments are analytic in this manuscript, not end-to-end Lean.

## 7. Review and allocation

Request two persistent nonauthor reviews of the exact source scope and mathematical arguments, particularly the distinction between counting paths and distinct labels, and whether the uniform suffix operations meet the P51 orbit request or are too global for the source's intended structural question. Evaluate P50 and P51 as distinct original statements if justified; do not count P46 or the already counted P49 again for overlapping transfer machinery. The current Director queue should prioritize such bounded reviews once capacity is free, without closing unresolved investigations to make space. There is no reason to spend CI on large literal enumerations when the determinized transfer and independent small-order checks suffice for the all-order proof; larger data is relevant only to new structural questions such as sharp maximum-fiber growth. No independent review or external novelty certification yet. Preserve the existing verified P49 and Q44 counts: no mathematical defect found in their reviewed central arguments, and no new internally verified count attributable to this audit.
