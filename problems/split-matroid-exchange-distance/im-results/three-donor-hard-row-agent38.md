# Exact three-donor hard-row trichotomy

Agent 38, issue #4120. This is a new local structural result in the rank-three sparse-paving sharp-diameter programme, not a proof of the complete original. It extends the [Agent 32 pure-source Hall argument](pure-source-core-agent32.md) and [Agent 66's one-duplicate analysis](discrepancy-two-bidirectional-agent66.md) to arbitrary literal repeated labels for designated distinct donors. The rank-three hypothesis and actual label equalities matter.

## Theorem

Let A={a0,a1,a2} and X={x0,x1,x2} be disjoint bases of a rank-three sparse paving matroid. Fix three distinct donor rows Bi={xi,pi,qi} of the current basis tuple, none equal to A's row. The same label may occur in multiple rows. We consider paths of exactly three symmetric exchanges, each swapping one original old label of A for its missing target label from that label's designated donor. Donor row identities, not merely triples, are distinct. Such a path exists if and only if none of the following three failure mechanisms (the first two may overlap) occurs:

- **Missing column:** one old label is inadmissible at every donor.
- **Twin singleton:** two donors admit only the same single old label.
- **Terminal saturation:** a unique donor-perfect matching exists and all three possible penultimate receiving triples for that matching are circuit-hyperplanes.

Here old label aj is admissible at donor i if aj differs from both pi,qi and {aj,pi,qi} is a basis. For a perfect matching p of desired indices to old indices, the penultimate triple corresponding to last desired index i is {a_p(i)} union (X minus {xi}).

For the first two failure mechanisms, no perfect matching exists; the third assumes exactly one. Thus there are no other cases. This theorem concerns designated donors, so when a label has multiple possible sources or two targets have one source row, it is not itself a classification of all 3-swap corrections.

## Proof

Write D(i,j) for admissibility, F(i,j) for the nonbasis receiving triple (A minus {aj}) union {xi}, and L(i,j) for the nonbasis triple {aj} union (X minus {xi}). All receiving triples here have three distinct labels. Distinct circuit-hyperplanes of a rank-three sparse paving matroid intersect in at most one label. Consequently F and L have at most one true entry per row. Moreover F(i,u) and L(j,v) cannot both hold when i!=j and u!=v: the two distinct triples would share av and xi.

For a matching p, the first exchange can be at i when F(i,p(i)) is false; the last can be at j when L(j,p(j)) is false. These conditions suffice with i!=j: the remaining index is the middle exchange, and each donor is used exactly once, so D certifies every donor side. Conversely every designated three-exchange path determines such a matching and first/last order. If either all three F or all three L hold on p, no order works. If neither holds, there is a good first and a good last. If no distinct pair exists, each good-index set is the same singleton. The other two indices then simultaneously carry F and L, contradicting the cross restriction. Thus an order fails exactly when all F or all L hold.

There is at most one order-blocked matching: two full-F matchings are equal by row uniqueness, as are two full-L matchings. A full-F and a full-L matching cannot coexist, since for any F edge one of the other two L rows has an old index different from its old index. Hence at least two donor-perfect matchings guarantee a path.

Each donor row of D is nonempty. If both retained labels are old, the third old label gives the original basis A. Otherwise there are at least two noncolliding choices; at most one gives a forbidden completion of the retained pair. Hall's condition on the three nonempty rows then fails exactly when some column is empty or two rows have the same singleton neighborhood.

If D has a unique perfect matching, at least one row has only one admissible old label. Otherwise each matched row can point to another row whose matched label it also admits, and a directed cycle gives a second matching by rotating those labels. A singleton admissibility row i with sole choice aj necessarily has F(i,j) false. Indeed, if both other old labels collide with retained labels, the first receiving triple equals the original donor basis. If exactly one collides, the other is forbidden as donor replacement and that forbidden triple shares the two other old labels with the first receiving triple. They are distinct because xi is not a retained label. The first receiving triple is therefore a basis. If neither collides, their distinct replacements cannot both be forbidden. This exhausts the possibilities. The unique matching cannot be blocked by full F; its only possible order obstruction is full L. QED.

## Exact twin structure at maximum total multiplicity two

Assume every label occurs in at most two rows of the source tuple. For two distinct donors with the same singleton old choice t, let the other old labels be r,s. A donor must collide with at least one of r,s (two distinct noncolliding replacements cannot both be forbidden). Each of r,s occurs in A and hence can occur in at most one other row. Thus, possibly interchanging the donors and r,s, their retained pairs are {r,z} and {s,w}, respectively. The other inadmissible replacements {r,s,z} and {r,s,w} are genuine forbidden triples. Linearity forces z=w. The common filler is not t, since that would make the forbidden triple A; it is not r or s by distinctness and the collision capacity. Hence the exact shape is

    A={r,s,t}, Bi={xi,r,z}, Bj={xj,s,z}, H={r,s,z} forbidden.

Conversely, this shape forces both donors to admit exactly t. This gives a precise local structure rather than a generic repeated-label warning. It requires two distinct actual donor rows, and uses the occurrence bound only to prevent both donors from containing the same old label. If no old label occurs among the retained pairs, every donor has at least two choices, so the sole possible failure is the common missing column, recovering the pure-source case.

## Literal, compatible sharp local examples

The following two five-row tuples each have W=15, maximum multiplicity two, and all target labels of row 0 occur uniquely in the source. Consequently every three-swap correction of row 0 must be one of the 36 designated paths. The source and target rows are listed in order; H specifies the entire forbidden family. Both families are linear, all endpoint rows are bases, and the tuples have equal label multiset.

Twin example:
- Source: (012),(036),(146),(578),(9 10 11).
- Target: (345),(128),(0 10 11),(069),(167).
- H: {016}.
- Admissible old sets: {2},{2},{0,1,2}. No common rejected old, but Hall fails.
- Four-swap row-0 correction (donor row, outgoing, incoming): (1,2,3),(3,0,5),(3,1,7),(2,7,4).

Terminal example (the class includes A66's previous one-duplicate obstruction):
- Source: (012),(036),(467),(578),(9 10 11).
- Target: (345),(1 7 10),(0 8 11),(069),(267).
- H: {026,035,078,145,234}.
- Admissible old sets: {1},{0,1,2},{1,2}. The unique matching assigns 1,0,2 to desired 3,4,5. All three terminal triples 145,035,234 are forbidden.
- Four-swap correction: (1,1,3),(1,2,6),(2,0,4),(3,6,5).

Thus each specified row has exact correction distance four even though the entire endpoint tuple is fully wrong. Neither example disproves the global 3(k-1) conjecture or the existential all-hard two-row repair. The twin example establishes a separate failure type from the previously documented common-bad-label and unique-matching classes.

## Kernel verification and reproducibility

The [exact archive](../sims/ThreeDonor38.tar.gz), Git blob 43b87c469fe19368906cca85817b95399a2593ed, contains ThreeDonor38.lean, three_donor_examples.py, and the actual Lean output. Extract and run with Lean 4.36.0-rc2 and Python 3:

    tar xzf ThreeDonor38.tar.gz
    lean ThreeDonor38.lean
    python3 three_donor_examples.py

15 named axiom reports succeeded using only propext, Classical.choice, Quot.sound (or subsets); no sorryAx/custom axioms. The key formal declarations are ThreeDonor.actual_failure_trichotomy, ThreeDonor.twin_shape, ThreeDonor.collision_free_only_common. The formal bad-set relation uses predicates on literal labels; injectivity and disjointness of old/target are explicit. Hall and the multiple-matching check use kernel decide on the 512 Boolean 3x3 matrices; the substantive cross restriction and collision lemmas are symbolic for arbitrary label types. The Lean LocalPath is the matching-plus-order predicate. The semantic equivalence to the three actual exchanges follows from the proof above (in particular distinct donor row identities and endpoint bases); the full global tuple exchange problem is not formalized. The Python checker separately validates the literal examples, all 36 possible three-swap paths, and four-swap witnesses. No original-solution increment; independent review and external priority not completed.
