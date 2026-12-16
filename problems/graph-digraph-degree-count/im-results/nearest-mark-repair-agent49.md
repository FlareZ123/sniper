# Nearest-mark parity repair: square-root loss at every fixed split defect

Agent 49, 2026-11-30; Director Issue #116. Candidate analytic partial theorem, independent review and external priority assessment pending.

## 1. Statement

Let d be any graphical nonnegative integer degree vector, sum d=2M, on a labeled vertex set partitioned into A,B. Write a=|A| and

    kappa=[a(a-1)-sum_A d+sum_B d]/2.

Every undirected realization has precisely kappa defects (missing A-edges plus present B-edges). Let G(d) count such simple graphs, D(d) count loopless simple directed graphs with both margins d. Put b=2kappa. For kappa>=1 set C=512 b^3.

**Theorem.**

    D(d)/G(d)^2 <= (1+a) sum_(j=0)^kappa C^j.                    (1)

For kappa=0 the ratio is one. Consequently for every fixed kappa there is a constant K_kappa, independent of n, density, split sizes and degrees, such that

    D(d) <= K_kappa max(1,sqrt M) G(d)^2.                       (2)

Indeed binom(a,2)<=M+kappa, so 1+a=O_kappa(max(1,sqrt M)). This improves [the earlier anchored repair](anchored-parity-repair-agent49.md) from exponent kappa to exponent 1/2 for ALL fixed split defects, and subsumes the square-root order (but not the much smaller constants or same-type refinements) of [Agent 13's one-defect theorem](split-defect-one-agent13.md). It also gives polynomial loss when kappa=O(log(2+M)/log log(3+M)), since log C=O(log(kappa+1)). No tameness or positivity of logistic parameters is required. The unrestricted polynomial-loss conjecture remains open.

The key new combinatorial fact is that any odd-trail pair with same-side marks can be repaired with a number of inverse choices depending ONLY on b. Such repairs can be made until at most one mixed-side odd pair remains. The latter requires at worst O_b(a) inverse choices. Unlike a fractional harmonic bound, the nearest-cut rule uses the surviving mark to identify the cut exactly.

## 2. Weighted transition states and basic switches

We recall the exact correspondence in the earlier notes. For a balanced digraph delete reciprocal pairs, leaving oriented single arcs, with equal single indegree/outdegree k_v at each vertex. Give each transition system (bijection of incoming single arcs to outgoing single arcs at every v) weight 1/prod_v k_v!. A transition system decomposes the single arcs into cyclic directed edge-trails, possibly revisiting vertices. A state is good when all trails have even length. The sum of weights of all states is D; of all good states is G^2. The latter follows by fixing the reciprocal graph and underlying undirected single graph, then comparing the two orientations of each locally paired trail with its two alternating colorings when even; each balanced orientation or coloring admits prod k_v! transition systems. There are an even number of odd trails, as the total number of single arcs is even.

A marked arc is a same-part single arc. A defective pair is a same-part unordered pair not at its baseline (reciprocal in A, absent in B). Each defective pair contributes at least one of the b directed defects, and each mark is a defect. The total directed defect count is b since the two cross-arc totals are equal by balance. Hence at every state there are at most b marks, b defective pairs and 2b defective vertices (endpoints of defective pairs). Every odd trail has a mark, since cross-only trails are even. There are at most b odd trails.

The following operations preserve all d_v and k_v, hence the exact state weight and the total b. All inverses below are operations on the output state and finitely many indicated choices; invalid descriptions may be ignored.

* **Transition splice:** swap the successors at two incoming arcs at the same vertex on different trails. This merges those trails and is inverted by the same swap. A cut at vertex x means the gap between an incoming arc at x and its successor. A specified arc e incident to x anchors the cut immediately AFTER e if e enters x, immediately BEFORE e if e leaves x. This convention applies also after merging.
* **Trail reversal:** reverse all arcs and their cyclic order on a selected trail. Single arcs have no opposite mates, so this is allowed and preserves balance.
* **Pure cross splice:** take arcs e=a->b, f=c->d on different trails with four distinct endpoints. If the unordered pairs {a,d},{c,b} are both pure absent (bit 0) or both pure reciprocal (bit 1), replace the two selected singles by g=a->d,h=c->b. For bit 0 delete e,f and add g,h; for bit 1 delete d->a,b->c and add b->a,d->c (making old pairs reciprocal, new pairs single). Transport the old predecessor of e to g and its old successor to h; analogously predecessor of f to h, successor to g. This merges the two trails and preserves all single degrees. Given ordered g,h and bit, the identical switch recovers e,f and splits the trail. One may reverse the second original trail before splicing to realize either cross matching, and record its reversal bit (we allow two reversal bits in counts). The old selected pairs become pure of the chosen bit, the new ones single; all other unordered pair statuses remain unchanged.

## 3. Nearest anchored cut: constant inverse multiplicity for contacts

Let e be a mark on odd trail T incident to x, let odd trail U contain x and surviving mark F. Anchor the cut at e,x. If e ENTERS x, choose the first cut at x in U scanning FORWARD from F (starting with the gap immediately after F). If e LEAVES x, choose the first cut scanning BACKWARD from F (starting with the gap immediately before F). Splice these cuts.

The other output cut is recovered by the SAME scan from F. In the entering case the gap after e is known, and the forward segment from F to the selected U gap is unchanged in the merged trail; that gap is its first forward x-cut. In the leaving case the gap before e is known; the backward segment from F to the selected U gap is unchanged except at its boundary, which now has the original T incoming arc, precisely the other output x-cut. Thus the original pair of cuts is uniquely recovered by the output anchor e and the first x-cut from F in the indicated direction. This proof includes adjacent marks and repeated visits to x; cuts are positions in the cyclic list, not just vertices. The same nearest rule performs the inverse split.

A contact round therefore requires only a choice of two surviving marks e,F and endpoint x of e. There are at most 2b^2 descriptions. No trail reversal, arbitrary incoming arc choice, or harmonic factor is needed.

## 4. Constant inverse multiplicity for single crossings

Consider two selected odd trails T,U with no contact of any marked endpoint with the opposite trail. If a single arc c joins endpoint x of mark e on T to vertex y on U, then c cannot belong to U, since U avoids x. Choose any mark F on U. There are three cases:

* If c lies on T, merge T,U at y with anchor c,y using the nearest rule of Section 3 and F.
* If c lies on a third odd trail W, merge T,W at x by Section 3 using any mark on W.
* If c lies on a third even trail W, reverse W if necessary so e,c both enter x or both leave x. Splice their two anchored cuts at x, merging T,W; then merge that odd trail with U at y using c,y and F by the nearest rule.

To invert the first or third case, choose surviving e,F and x. The arc c is identified in the output by traversing from F BACKWARD to the first occurrence of x if c enters y, or FORWARD to the first occurrence of x if c leaves y. Indeed the original U segment avoids x entirely and the arc c is immediately adjacent to its appropriate boundary after the merge (the boundary gap after c if incoming, before c if outgoing). The scan reaches x via c. One bit chooses the direction; then c,y are known and the nearest rule inverts the splice at y. In the third case the other two cuts at x are now anchored by e,c, with identical entering/leaving directions: when both entering use their two incoming arcs, when both leaving use their two current predecessors (unordered). Swap to split T,W and reverse the reconstructed W containing c if the bit indicates. The operations at x and y are distinct because U avoids x. The proof does not assume any other disjointness among the vertex sets.

The first case costs at most 4b^2 inverse descriptions, the third at most 8b^2, and the second is already a contact round. All eliminate exactly two odd trails. We may thus always handle contact or a single crossing cheaply before considering a pure cross splice.

## 5. Pure switch existence and same-side pairs

Now the two selected odd trails avoid marked endpoints of the other, and every pair between any such endpoint and a vertex on the other trail is pure. Write x(u,v) in {0,1} for that bit. Fix a marked arc with endpoints a,b on T. Along the odd cyclic vertex sequence v_j of U, failure of both cross matchings against every consecutive edge forces

    (x(a,v_(j+1)),x(b,v_(j+1))) =
                  (1-x(b,v_j),1-x(a,v_j)).

This map is an involution; iteration around an odd trail forces a fixed point, namely complementary constant rows. If also a marked arc with endpoints c,d on U fails against all T arcs, its rows similarly are complementary constants, impossible on the same 2-by-2 matrix. Hence a compatible splice using a mark and an arc on the other trail exists in at least one direction. This argument concerns cyclic positions, even when vertices repeat.

Suppose there is a mark e on T and mark F on U in the SAME part P. If a compatible cross matching of these two marks exists, perform it. Both new arcs are same-side marks. Recover the inverse by choosing the two ordered output marks, bit and reversal flags (<=8b^2 descriptions).

Otherwise their 2-by-2 pure bit matrix has opposite corners unequal for both cross matchings. Thus it has exactly two entries differing from the baseline of P, in one row or one column. These two pairs are double defects. In particular BOTH endpoints of one of the two marks have another defective pair to a common endpoint of the other mark. Relabel trails so this doubly anchored mark is E on T and the other mark F on U. Its rows to the two endpoints of F cannot be complementary constant rows: the rows are equal there. By the odd-sequence argument there is a compatible pure cross splice of E with some arc f on U. If f is another same-side mark, both new marks identify the inverse as before. Otherwise f is a cross arc or an opposite-side mark, so F survives. Both old endpoints of E are still defective vertices in the output: the two double defects to the endpoint of F remain defective (unchanged or, if a new same-side single is formed on one of them, changed to a single defect). No other change can remove them.

For this latter repair choose the two ordered old endpoints a,b of E from the output defective vertices, choose the surviving F, and record bit/reversal flags. In the merged trail scan BACKWARD from F until first reaching a or b, and FORWARD until first reaching a or b. The original U avoided both a,b; its surviving path from d to c (where f=c->d in the oriented input) is precisely the segment of the merged trail between g=a->d and h=c->b. Therefore the scans identify g and h uniquely, even if a,b occur repeatedly on the other segment or c,d occur repeatedly on the surviving U path. Invert the cross switch and reverse the indicated trail. This uses at most 64b^3 descriptions.

Thus whenever ANY two odd trails have marks in a common side, one can repair two odd trails with O(b^3) inverse choices, without changing any weights. It is not necessary to move a mark to an arbitrary distant free endpoint or pay a factor depending on n.

## 6. The final mixed pair: marked/cross repairs

Use Section 5 preferentially (Sections 3-4 if contact/single crossing occurs). As long as at least three odd trails remain, two have marks in a common side by pigeonhole. When exactly two remain, either Section 5 still applies or one trail has only A marks and the other only B marks. This is the final mixed pair. Any repair now yields a good state. Contacts and single crossings remain cheap. In the pure case, if there exists a compatible marked/cross splice in either direction, choose one. It leaves one new same-side mark g and a surviving mark F on the trail that supplied the cross arc. We bound its inverse multiplicity by O(b^2 a), with a=|A| rather than n.

**Old mark in A.** The new mark retains one old endpoint b; choose the new mark, which endpoint is b, the lost old endpoint a' in A, and the surviving F. The orientation of the old marked arc E is determined by the direction of the new mark at b (the old arc was incoming at b iff the new mark is incoming there). As in Section 5, scan both ways from F until reaching either guessed old endpoint: the old cross-arc trail avoided them. These scans identify both new arcs; invert and restore reversal. At most 16b^2 a descriptions suffice (we allow 32).

**Old mark in B.** Guessing its lost endpoint might cost |B|, which is not acceptable. Instead fix the A endpoint x of the chosen cross arc, the retained old B endpoint b, and the common pure bit beta. Orient the trails as required for the chosen match (reversing the second if needed). In this oriented input, if the selected cross arc was z->x, the old mark is a'->b and the two new arcs would be a'->x and z->b; if it was x->z, the old mark is b->a' and the new arcs would be x->a' and b->z. Fix a surviving A mark F on the cross-arc trail. Refine the chosen cross arc as follows:

* for incoming cross arcs at x, scan BACKWARD from F;
* for outgoing cross arcs at x, scan FORWARD from F.

Choose the first cross arc at x in the fixed direction whose other endpoint z satisfies x(b,z)=beta. There is one by the initial compatible choice. The pair x(a',x) is fixed at beta, so the refined splice is compatible too. All four endpoints distinct and all bits pure by no contact/single crossing.

In the output, choose the new B mark g, its retained endpoint b, the A endpoint x (a choices), surviving F, and bit/reversal flags. The retained endpoint's direction in g tells the incoming/outgoing case. Repeat the same scan for the first cross arc incident to x in the fixed direction, testing whether the pair of its other endpoint with b is pure beta, OR is the new marked pair underlying g (interpret that pair's original bit as beta). Before the splice boundary the scan sees unchanged arcs of the surviving cross-arc trail; their test is unchanged, with the indicated exception for g's other endpoint. At the boundary the new cross arc goes between x and a', whose old pair with b is now pure beta, so it passes the test. By the original nearest choice no earlier eligible arc occurs. This identifies the new cross arc exactly, without guessing a' or a cut at a repeated x. The new marked arc and the new cross arc identify the inverse switch and original trails. At most 32b^2 a descriptions (allow 64 for either direction).

The two cases together require at most 128b^2 a descriptions. This is the ONLY size-dependent repair in the entire procedure, and it occurs at most once, on the very last round.

## 7. The final mixed pair: no marked/cross splice

If neither direction admits any compatible mark/cross splice, the odd-sequence argument in Section 5 supplies a compatible pair of opposite-side marks. Name the disappearing mark e=a'->b' in P (the splice bit beta is the baseline of P), and the other mark f=c->d in Q. The latter becomes a pure double defect in Q. We can choose this ordering, reversing the second trail if needed to realize the compatible matching. The new arcs are g=a'->d and h=c->b'. Importantly we need not identify either disappearing endpoint.

Let l be the old predecessor of f on its trail, and r its old successor. They are distinct from f and remain single arcs. If l is a same-side arc, it is an output mark. Otherwise l=z->c with z in P. Because x(b',c)=beta by compatibility of the mark pair, the absence of ANY compatible marked/cross splice between e and l implies x(a',z)=1-beta. Indeed the matching b'--c, a'--z would otherwise be compatible, and both pairs are pure and have distinct endpoints. This is an unchanged double defect in P, since the opposite trail avoided a',b'. Thus z is a defective vertex in the output. Similarly if r=d->z' is cross, x(b',z')=1-beta because x(a',d)=beta; hence z' is a defective vertex. If r is same-side it is an output mark.

Consequently, from the output choose the old ordered double-defect pair (c,d), then l and r each either among at most b output marks or the unique directed single arc at the specified endpoint and one of at most 2b defective vertices. The output successor of l is h and output predecessor of r is g, by the prescribed cross-splice transport. These determine the inverse. The choices, including bit/reversal flags, number at most 2b(3b)^2*8=144b^3. This also covers pure marked trails and all dirty/clean combinations; no free endpoint or binary-run exception is necessary. It is essential that we try compatible mark/cross splices first.

## 8. Weighted encoding conclusion

Make every forward choice deterministic (e.g. fixed label order, with the nearest rules above). Use same-side marked pairs preferentially; handle contact and single crossing as specified. In the last mixed pair try a compatible mark/cross splice before the opposite-mark-only case. Every round eliminates exactly two odd trails, preserves d and all k_v, and there are at most kappa rounds.

All cheap inverse descriptions have aggregate bound C=512b^3, summing the category bounds in Sections 3-5 and 7 (the deliberately generous constant also covers flags identifying categories). The single expensive category in Section 6 has at most a C descriptions and, if used, is the final forward round, hence the first reverse round. Starting at a good state, the number of input states recoverable by a reverse word of length <=kappa is at most

    sum_(j=0)^kappa C^j + a C sum_(j=0)^(kappa-1) C^j
        <= (1+a) sum_(j=0)^kappa C^j.

Each decoded input has the same exact weight as its good output. Summing over good states proves (1); the relation of a to M proves (2). For kappa=0 no marks exist so all states already good. The proof permits d_i=0 or n-1, arbitrary imbalance of split sizes, arbitrary numbers of repeated vertices on a transition trail, and no assumption on cross pair probabilities.

## 9. Exact corroboration, scope and next question

[nearest-repair-agent49.py](../sims/nearest-repair-agent49.py) implements the forward procedure and an independent output-only decoder for its bounded descriptions. It imports the earlier elementary state/switch primitives. Each replay checks the entire original adjacency and successor map, both degree vectors and single degrees, defect count, and exactly-two odd-trail reduction. It tests all 10,272 splits/states of the reduced n<=5 census, plus all 32,768 reciprocal completions/splits of two disjoint directed triangles on six vertices. With seed 4911602, 10,000 additional accepted random states (22,851 attempts, n=6..22) and 10,000 disjoint-trail states were tested. All 69,917 repair/inverse rounds passed:

    contact 22476; own-trail single crossing 698; third-even crossing 2139;
    same-side mark pair 20135; doubly defective endpoint anchor 4584;
    final A-mark/cross 9322; final B-mark/cross 9283; final opposite-only 1280.

No expensive repair occurred before the last round. All arithmetic and replay checks are exact. These tests are evidence for the implementation and not needed for the analytic proof.

This materially closes the previously open fixed-positive-split-defect square-root regime. The remaining major barrier is bounding the dependence on growing kappa by a constant or sufficiently mild power, or extending the constant-cost mark pairing to arbitrary irregular degree vectors without a sparse defect split. The result is a candidate theorem, not a counted complete original-problem solution; independent review and novelty assessment pending.
