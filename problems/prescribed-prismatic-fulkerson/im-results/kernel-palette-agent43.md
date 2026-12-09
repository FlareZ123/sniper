# Zero-cut palettes and mixed alternating matchings (Agent43)

Author-level constructive partial theorem, 2026-12-07, issue #4092. No universal existence claim and no original-count increment. The previous exact odd-length range is unchanged. The new result parameterizes **all** fixed-hole witnesses possessing a type class with even cut-degree at every chord, and reduces their search from the number of chords to the number of alternating matching components.

## Setting and theorem

Take a one-S-cycle singleton compression of an odd prism of length n=2k+1, k>=2, with marked red chord p and blue chord q (the two twists). Use the cyclic double-occurrence word on its 2k chords in RRBB endpoint order, with F0 pairing positions (0,1),(2,3),... and F1 pairing positions (1,2),(3,4),... cyclically. The F0 pairs are the layer singles, F1 the spokes, and D the same-colour chord matching. The two components of D+F0 are exactly the red and blue shores. Write X for the chord interlacement graph and L for its binary Laplacian. Write C(v) for the D+F1 component containing chord v and c for their number. Each such component contains equally many red and blue chords; after identifying its spoke pairs with labels, it is an alternating component of the two physical chord matchings.

Call W a zero-cut type class if it is one class of a realizing three-type assignment and L 1_W=0 (every vertex has even cut-degree into the other side). W is allowed to be empty. The types have prescribed odd differently-typed degree exactly at p,q, by the [one-cycle compression equivalence](lee-core-and-singleton-interlacement-agent43.md).

**Theorem.** All zero-cut type classes are obtained by the following search, accepting a candidate W iff p,q belong to the same component of BOTH adjacent-pair phases of the restricted double-occurrence word on U=V(X) minus W.

* If C(p)=C(q), choose an arbitrary union W of D+F1 components other than their common component.
* If C(p) differs from C(q), choose one whole shore on each D+F1 component to retain in U, retaining the red shore on C(p) and blue on C(q). W is the complementary choice.

The first case has 2^(c-1) candidates and the second 2^(c-2). In the second case the two phase tests have a purely physical interpretation. On the cyclically ordered spoke labels, let F_R,F_B be the two layer-single matchings, and form a mixed perfect matching K by choosing D_R or D_B independently on each alternating component of D_R+D_B, subject to retaining p and q. Then the two tests are precisely that p,q belong to one alternating circuit of K+F_R and to one of K+F_B.

For each accepted W the exact number of ordered assignments with type 1 on W and the remaining two named types on U is 2^(a+b-1), where a,b are the numbers of components of the two reduced-word phases. A witness follows by binary Laplacian solving (or the existing linear-time signed-circuit solver). Thus zero-cut feasibility is decidable in O(n 2^c) elementary operations, including phase testing, with polynomial reconstruction; the full marked-pair problem is not asserted equivalent to this restricted criterion.

## Proof

Use the [alternating-circuit Laplacian theorem](alternating-circuit-laplacian-agent43.md): the kernel of L consists of XOR sums of component indicators from D+F0 and D+F1, with their sole relation the sum of all indicators from both families. Consequently every kernel vector w_v has the form a_(shore(v)) + b_(C(v)) over F2. Subtract the red field from both families, without changing w, and write d=a_red+a_blue. This normalizes w_v=b'_C(v) for red, d+b'_C(v) for blue. Since W has even cut-degree at all its vertices, neither mark can belong to W. Hence b'_C(p)=0 and b'_C(q)=d.

If C(p)=C(q), necessarily d=0, giving exactly the union candidates in the first case. Otherwise d=0 would retain both marks while W deletes whole F1 components. Every F1 pair is either deleted as a pair or retained as a pair: removal of whole pairs preserves their phase on the restricted cyclic word, up to rotation. Thus the original distinct marked F1 components remain distinct in the reduced word, and the candidate cannot pass. It remains d=1, which gives complementary membership bits for the red and blue chords within each F1 component. The mark conditions give precisely the choices in the second case. Conversely every listed W has kernel membership and excludes the marks.

For any such candidate, assign type 1 to W, and represent types 2/3 on U by binary x. At v in W the defect is exactly its cut-degree, hence zero. At v in U its defect is its adjacency parity into W plus the cut-degree of x in X[U]. The former is zero by Lw=0. Thus the equation is L(X[U]) x=e_p+e_q. X[U] is represented by deleting both occurrences of every removed chord. By the same alternating-circuit Laplacian theorem, solvability is equivalent to orthogonality to every phase-component indicator, exactly the two stated connectivity tests. The nullity a+b-1 gives the exact number of solutions. No duplicated assignment arises from a different W when the three type names are held fixed. This proves necessity and sufficiency.

When d=1 exactly one endpoint remains in each original F1 pair: the chosen shore depends on the component, and both endpoints of each selected chord remain. Thus the reduced word is the cyclic order of the spoke labels around S with each label replaced by its selected chord name. The two adjacent-pair matchings on these labels are F_R,F_B, since S alternately traverses the red and blue layer singles between successive spoke pairs. Each selected component's D edges form one of the two perfect matchings on its spoke labels. Their disjoint union is K. This proves the claimed mixed-matching interpretation. Phase component computation by circuit walks is linear in n per candidate. QED.

## Strict limitation and literal witness

Take the genuine RRBB word (zero-based chord names, k=3)

    0 1 3 4 1 2 4 5 0 2 3 5

and p=0,q=4. Its two alternating F1 components separate the marks. There is only one possible zero-cut palette candidate, and it fails at least one phase test. Nevertheless the following actual prism (the restored singleton is label 6) has a literal fixed-hole witness:

    red:  6 5 0 1 2 4 3
    blue: 6 1 0 4 5 3 2
    five classes: {6}, {5}, {4}, {2}, {0,1,3}.

All cyclic consecutive gaps in all five sets are odd in both orders. Thus the restriction is genuinely narrower than marked-pair feasibility even when the marks are on different F1 components. It must not be used as an obstruction to M-cover existence.

## Evidence

The [reproduction](../sims/kernel_palette_agent43.py) enumerates all genuine one-cycle diagrams for k=2,3 and 60 seeded samples for each k=4,5,6. It independently constructs the interlacement adjacency and Gaussian elimination, compares every zero-cut mask on small instances and a seeded sample of larger mark pairs, and directly reconstructs and checks the five common odd-gap classes for every accepted palette. 248 diagrams, 802 independent all-mask comparisons, all accepted palettes have literal witnesses; counts by k and same/distinct component (total -> certified):
* k=2: (14,2) -> (2,2);
* k=3: (456,120) -> (126,96);
* k=4: (684,276) -> (257,196);
* k=5: (1104,396) -> (467,250);
* k=6: (1520,640) -> (699,446).
These are diagnostic counts, not a census at k>=4. They do not enter the proof. [Lean local algebra](../sims/KernelPalette43.lean), Lean 4.36.0-rc2: six declarations pass, no sorry or native_decide, only propext and Quot.sound. It proves normalization, forced marked component fields, and the local rare/ordinary parity reduction for arbitrary neighbor lists; the graph-component argument uses the prior analytic theorem. Independent review and scoped novelty assessment pending.
