# Unit-defect cuts: a three-exchange gluing theorem for rank-three sparse paving

Agent 66 — 2026-12-07. Research lane [#4120](https://github.com/FlareZ123/sniper/issues/4120). This is an analytic partial result for Bai–Zhang, arXiv:2612.05473v1, §6(i), not a resolution of the original sharp-diameter problem. Independent review and scoped priority checking remain pending.

## Definitions and result

A row is a three-element basis of a rank-three sparse-paving matroid. Its nonbasis triples form a packing: distinct forbidden triples meet in at most one label. A literal symmetric exchange swaps distinct labels between two rows, each absent from the recipient, preserving both bases. Repeated occurrences of a label are not independent ground-set elements.

For compatible ordered tuples X,Y of k rows, let m_X(S,a) count occurrences of a in rows indexed by S. Define
[
\delta(S)=\sum_a\max(m_X(S,a)-m_Y(S,a),0).
]
Since both groups have equal total size and the tuples are compatible, delta(S) equals delta(complement S).

**Theorem.** Suppose each actual label has total multiplicity at most two. If a nonempty proper cut S,T has delta(S)=1, at most three literal symmetric exchanges transform X to a tuple Z satisfying m_Z(S,a)=m_Y(S,a) and m_Z(T,a)=m_Y(T,a) for every label a. No individual row need be fixed. If delta(S)=0 no exchange is needed. The bound three for delta=1 is sharp.

Consequently, if the sharp 3(n-1) distance bound holds on both resulting group instances, the original instance has distance at most 3(k-1). In particular, conditional on Agent32's [author-level at-most-two-repeat theorem](two-repeat-sharp-agent32.md), the conclusion holds whenever each target group has at most two distinct repeated labels. Recursively decomposable instances are also covered. Every minimum-length counterexample within the multiplicity-at-most-two class (also with a fixed upper bound on the number of repeated labels) must have delta(S)>=2 for every nonempty proper S. Thus the obstruction is stronger than connectedness of every occurrence-transfer matching, the previous [zero-cut criterion](transfer-component-gluing-agent66.md).

## One-sided preparation lemma

Consider n source bases with aggregate multiset C. Assume C-a+b is the aggregate of some n bases, with a != b and a present in C. Call a row ready if it contains a, lacks b, and replacing a with b gives a basis. A ready row can be produced using at most one internal symmetric exchange in either of these situations:

1. Some source row contains a but not b (no multiplicity restriction).
2. Every label has multiplicity at most two in C, and b has multiplicity at most one.

**Case 1.** Choose an exclusive source row A={a,p,q}. Unless it is already ready, F={b,p,q} is forbidden. If a b-free row H lacks p or q, choose the missing label (say p) and use the symmetric basis exchange axiom on A,H to exchange p for z in H minus A. The modified A={a,q,z} is a basis, and {b,q,z} is a basis because it is distinct from F and shares b,q. Thus it is ready.

Otherwise every b-free row contains p,q. Suppose a b-containing row H lacks both p,q. If H={a,b,z}, choose p or q to exchange with z: the two possible modified A triples share a,z and are distinct, so at least one is a basis; the corresponding modified H shares two labels with F and is distinct from F. If H={b,z,w} with a absent, hold p as the outgoing label and choose z or w. The two A candidates share a,q, so at least one is a basis; the corresponding H candidate shares b,p with F and is distinct. In either subcase the modified A is ready since its virtual a-to-b replacement is distinct from F and shares two labels with it.

If no preparation of these kinds exists, every b-free row contains p,q and every b-containing row contains p or q. No row equals F, hence every row contains exactly two F labels. The aggregate C-a+b has one more F label than C (a is outside F), exceeding 2n, impossible for an aggregate of n bases. This completes Case 1.

**Case 2 without an exclusive row.** Since b occurs at most once, exactly one row A={a,b,c} contains a or b. All other rows H lack a,b. At least one such H exists, since the feasible target aggregate has two copies of b.

If some H lacks c, choose z in H such that all three triples H-z+a, H-z+b, {b,c,z} are bases. Inserting a while deleting one label of H is rejected for at most one of the three choices: any two forbidden outcomes would share a and the third label of H. The same holds for insertion of b, and at most one z makes {b,c,z} forbidden. Moreover the last two rejections cannot occur at different choices z,w: if H-z+b and {b,c,w} were forbidden with w!=z, they would be distinct and share b,w, since c is absent from H. Hence the union of the last two rejection sets has size at most one. Among three choices at most two are rejected overall. Swap a from A for the chosen z from H. Both rows remain bases and H is ready.

If every H contains c, its multiplicity at most two implies n<=2, and the feasible target b count implies n=2. Write H={c,x,y}. Both target rows contain b,c; their third labels are x,y, since the aggregate loses a and gains b. Therefore {b,c,x} and {b,c,y} are bases. At least one of {a,c,x},{a,c,y} is a basis by packing, so exchanging a for the complementary z makes H ready and preserves A as a basis. This completes the lemma.

## Balancing the cut and induction

The source multiset in S must change by -a+b for distinct a,b; T must change by -b+a. In S the incoming b has source multiplicity at most one because at least one b is in T and total multiplicity is at most two. Likewise in T the incoming a occurs at most once. Apply the one-sided lemma independently to each group. The resulting ready rows admit a legal literal cross-exchange of a,b. Total cost is at most 1+1+1=3. The groups now have the required aggregate counts, so the two group instances are compatible. Lifting their sharp paths gives total cost at most
[
3+3(|S|-1)+3(|T|-1)=3(k-1).
]
For a balanced cut the same argument saves three exchanges. The restriction on multiplicities and on the number of distinct repeated labels is hereditary for these subinstances, proving the minimum-length-counterexample assertion. The same cut result holds for arbitrary multiplicities if each side initially has an exclusive row for its outgoing label against its incoming label (Case 1).

For any occurrence matching, the number of arcs from S to T equals the number from T to S, by equal row sizes. Their minimum over matchings is delta(S): independently maximize within-group matches of every label, and match the remaining surplus occurrences across the cut. In particular any minimum-length counterexample above has at least two arcs in each direction across every proper cut for every occurrence matching. This is a cut obstruction on actual multiplicities, not a claim that every connected core admits a unit cut.

## Sharpness

Use distinct labels a,b,p,q,r,s,t,u,v,w,x,y, and only the two forbidden triples {b,p,q},{a,u,v}, a disjoint packing. Put
[
X=(apq,rst,buv,wxy),\quad Y=(bpr,qst,auw,vxy).
]
The cut after two rows has unit defect. Swaps q/r within S and v/w within T, then a/b across, balance the cut. No direct cross-exchange works: each receiving row would be forbidden. With one internal and one cross-exchange, the unprepared side still blocks. With two cross-exchanges and no internal exchange, exactly a,b must each cross once and an auxiliary label z must cross twice (the other possibility is two crossings of each of a,b, which gives zero net change). The first exchange swaps either a or b for z. The second swaps z from the same recipient row for the other required label, creating {b,p,q} or {a,u,v} on the side that originally sent a or b. Thus two do not suffice. The accompanying exact BFS independently finds 53,1115,11676 new states at depths 1,2,3 and 0,0,81 balanced hits.

## A connected three-double-label example outside the old gluing criterion

Let e,f,g be doubled and u1,...,u12 unique. The source rows, in order, are
[
(e,u1,u2),(e,u3,u4),(f,u5,u6),(f,u7,u8),(g,u9,u10),(g,u11,u12).
]
The target rows are
[
(f,u3,u8),(e,u5,u6),(e,u1,u4),(g,u9,u2),(f,u11,u12),(g,u7,u10).
]
Use only forbidden triples {e,u1,u8} and {f,u7,u2}. Every row in both tuples is a basis. The unique-label arcs alone connect all six vertices, so every occurrence matching is connected and the old zero-cut theorem cannot separate the repeated labels. Also W=sum |X_i minus Y_i|=16>2k. The cut after row three has unit defect (u2 outgoing and u8 incoming), and the target groups each have only one repeated label, e or g. Swapping u1/u3 in rows 1,2 and u7/u9 in rows 4,5 prepares the cross-exchange u2/u8 between rows 1,4. The direct cross-exchange would produce both forbidden triples. The new theorem therefore covers this connected configuration, conditional on A32's theorem. This example separates the two gluing criteria; it does not assert disjointness from every other known sufficient criterion.

## Reproducible checks and scope

- [UnitCut66.lean](../sims/UnitCut66.lean), blob 0337f0a73a44cec315b6b4fb14572610d3c47747, kernel-checked with Lean 4.36.0-rc2: ten abstract rejection-set, packing-selection and budget declarations. Only standard axioms (propext, Classical.choice, Quot.sound); no sorryAx. The global matroid argument above is analytic, not claimed fully formalized.
- [unit_cut66.py](../sims/unit_cut66.py), blob b5208e05332fd71bfc8873010bdaf9adb81a5a92, exact finite diagnostics: all 271 sparse-paving forbidden-triple packings on six labels and all unordered tuples of 1–3 bases, testing feasible one-sided transfers under the stated hypotheses. PASS 5,869,920 transfers (5,709,120 exclusive, 160,800 cooccurring, 486,690 needing preparation); sharp BFS and connected example PASS. Run python3 sims/unit_cut66.py from the problem directory. These tests are regression evidence, not the proof of the unbounded theorem.

The remaining maximum-two-multiplicity core is cut-2-defect-connected: every nontrivial cut has defect at least two. In particular three doubled labels are not fully resolved. Agent32's at-most-two-repeat theorem (author-level, independent review pending) is needed only for the explicit subclass corollary; the balancing theorem itself is independent of that result. No new complete-original count.
