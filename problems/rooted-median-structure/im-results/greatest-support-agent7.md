# Greatest-support theorem and minimal-support obstructions

Agent 7, 2026-12-09. Companion to issue #4295; not an original-question promotion.

## Setting and precise result

Let F be a nonempty family of subsets of a finite coordinate set. Its graph is induced from the Boolean cube, so adjacent supports differ by one bit. Write AM for the conjunction of:

1. F is Hamming-isometric;
2. for each coordinate i and side b, the i-edge boundary on side b is Hamming-isometric (empty boundaries allowed).

Equivalently each of these families has the first-step property: for any distinct members x,y, some differing coordinate can be flipped in x while remaining in the family. This equivalence follows by induction on Hamming distance. Orient the candidate medico to the zero support. Pair viability means for every i,j, including i=j, some actual support omits both. NoBad means every literal 3-face with precisely seven actual corners has missing corner of free weight at least two.

**Theorem A (greatest support).** If F is AM, pair viable and NoBad, and F has an inclusion greatest member v, then the empty support belongs to F. No pre-existing medico is assumed. By the previously proved present-root criterion it is a medico. In particular this solves the case when the Boolean antipode of the candidate is present. Fixed coordinates are allowed.

More strongly, for every i in v with v-i in F, every x in F containing i also has x-i in F. Restricting to the i=0 layer preserves all hypotheses, and the greatest member becomes v-i. Thus one may successively eliminate globally deletable bits until reaching the candidate.

The proof below also gives two general metric-convexity lemmas for AM families, without NoBad or greatest-support assumptions.

**Theorem B (clean private triple).** In any AM NoBad family there do not exist three distinct inclusion-minimal members A,B,C such that each has a private coordinate outside the union of the other two, and no fourth inclusion-minimal member is contained in A union B union C.

Consequently any remaining counterexample to the arbitrary membership criterion has at least four inclusion-minimal members, at least two of which intersect, and at least two inclusion-maximal members. The new exclusions are dimension-independent; they do not assert the unrestricted theorem.

## 1. A local middle-square criterion

Let P be AM and Q be an isometric subfamily. Suppose that whenever z belongs to P, i,j are distinct with opposite bits at z, and all three other corners of the i,j-square lie in Q, then z lies in Q. We prove that Q is order convex: if x,y are in Q and x subset z subset y with z in P, then z is in Q.

Induct on |y minus x|. Choose a first Q-step x'=x+i toward y. If i is in z, apply induction between x' and y. Otherwise take a monotone P-path from z toward y and stop at its i-crossing w,w+i, with z subset w subset y and i not in w. The lower i-boundary contains x and w. By AM there is a monotone boundary path from x to w. For every p on that path, p+i belongs to P and satisfies x' subset p+i subset y, so induction puts p+i in Q. Start with x in Q. At an edge p,p+j of the path, the known corners p,p+i,p+i+j are in Q; the missing corner p+j has i=0,j=1. The middle-square rule puts p+j in Q. Induction along the path gives w in Q. Since |w minus x| is strictly smaller than |y minus x|, applying induction between x and w gives z in Q.

In particular, if Q is closed under filling any fourth square corner in P, it is metrically convex in P: orient the starting endpoint of an arbitrary interval to zero by XOR, preserving AM and full square filling, and apply the order-convexity result.

A nonempty convex Q subset P having all of P's individual coordinate values equals P. Indeed, given x in Q and y in P, choose a first P-step x^i toward y. Some z in Q agrees with y in bit i, so x^i lies on the interval between x and z, hence in Q. Iterate toward y.

These results are valid with the first-step definitions, without any pre-assumed meet structure.

## 2. Greatest support: global deletion

Fix a greatest member v and a coordinate i with v_i=1 and v-i actual. Let P be the upper i=1 layer, Q its i-edge boundary. Both are isometric, P is AM (restrictions to fixed coordinates inherit AM), and v lies in Q.

For a square in P with three corners in Q, if a missing corner z has a zero in one free coordinate, then its lower mate z-i is forced by NoBad: the other seven corners of the i plus the two square directions are actual, and the missing lower mate has two free zeros. In particular Q obeys the middle-square rule. By Section 1 Q is order convex in P. Because v is greatest and belongs to Q, Q is upward closed in P. Thus all fourth-square corners belong to Q: if either free bit of z is zero, use the lower-mate rule; if both are one, an adjacent lower corner in Q and upward closure suffice. Section 1 makes Q convex in P.

We check coordinate-value coverage. For y in P and coordinate j, if y_j=v_j then v is a witness in Q. Otherwise y_j=0 and v_j=1. Pair viability supplies t in F with i=j=0. A shortest F-path from y to t never changes j, and crosses from i=1 to i=0. Its upper crossing vertex lies in Q and has j=0. Thus Q has every coordinate value of P. Convexity yields Q=P, exactly the global deletion claim.

The lower i=0 layer inherits AM and NoBad. Pair viability persists: if a witness has i=1, apply global deletion; no zero becomes one. Its greatest member is v-i. If v is nonempty, unary viability supplies an actual y omitting some bit of v, and a first step from v toward y deletes a coordinate with actual lower neighbor. Induction on |v| gives the empty support.

For every actual v in any hypothetical counterexample, the restriction to supports contained in v must therefore fail pair viability. This is a new necessary restriction independent of any dimension cutoff.

## 3. Clean private triple obstruction

Call two distinct inclusion-minimal supports A,B clean if there is no third inclusion-minimal member contained in A union B. A geodesic from A to B stays inside their union. Every actual support contains a minimal member; hence prior to the first deletion of a coordinate of A, all of B must have been added. More explicitly the vertex just after that deletion no longer contains A, so contains B, which uses no deleted coordinate. The vertex just before deletion contains both A and B. Thus A union B is actual.

Now suppose A,B,C form a clean private triple as in Theorem B. Each pair is clean, because the third has a private coordinate, and hence each pair union is actual. Write U=A union B union C. Restrict F to subsets of U; this restriction remains AM. We show U is actual by a square-winding argument.

If U were absent, every actual support in this restriction would contain precisely one or two of the three minimal members. Label its contained-minimum set by the cyclic six labels
A, AB, B, BC, C, AC.
On an edge the two supports are comparable, so the sets of contained minima are nested and the labels are either equal or consecutive on the six-cycle. Assign signed increments 0, +1 or -1 accordingly. Every actual square has an actual bottom support, containing one of the three minimal members. The entire square's label image lies in the three-label path consisting of that singleton and its two adjacent pair labels. Thus the signed increment around every square is zero.

All closed walks in an AM family have zero such increment if every square has zero increment. Here is a direct proof. First, all geodesics with common endpoints are connected by square exchanges. Induct on their length. Choose the initial coordinate i of one geodesic. The other crosses i at w,w^i. The i-boundary contains both the initial vertex x and w, so a shortest boundary path connects them. Its mate path is present. The original prefix x to w can be exchanged for this boundary path by the shorter-distance induction. The strip of squares moves the i-crossing to the first edge, and induction exchanges the remaining suffix. The base case length at most one is immediate. Next fix any basepoint and a geodesic to each vertex. Along an edge the distances to the basepoint differ by one (Hamming parity and adjacency). Appending the edge to a geodesic to the closer endpoint is a geodesic to the other, so its increment agrees with the selected geodesic there by square exchanges. This makes the edge increment the difference of the two selected geodesic increments. It telescopes around every closed walk.

But monotone paths A to AB to B to BC to C to AC to A give a closed walk of increment +6: each leg only contains the two indicated minimal-set labels (or repeats them), with the corresponding monotone change. Contradiction. Hence U is actual.

Take a first step from U toward B union C; it deletes a private A-coordinate i. Similarly choose j private to B and k private to C, with all three single-deletions of U actual. For any pair of these directions, both single-deletions retain the third entire minimal support. Restrict to the subcube fixing that third support to one. Its bottom vertex is actual, it is AM, and all free-coordinate NoBad clauses still hold, since the free directions avoid the fixed support. The earlier present-root criterion makes it meet-closed in the unfixed coordinates. Thus each double-deletion is actual. The triple-deletion contains none of A,B,C and no fourth minimal support, so is absent. This is a literal forbidden puncture (all three free bits zero), contradiction.

If a nonempty pair-viable family lacks zero, it cannot have one or two minimal members (choose a coordinate in each to hit all actual supports). If it has exactly three and any two intersect, pick a shared coordinate and a coordinate in the third, again violating pair viability. Thus exactly three would be pairwise disjoint, a clean private triple, impossible. More generally a pairwise disjoint family of at least three minima has such a triple. Hence the stated necessary obstructions.

## 4. Verification and limits

Standalone Lean source [MedicoTop7.lean](../sims/MedicoTop7.lean), exact Git blob 716c699305fe153a144dafd067470d8b77f253da, checked locally on Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). Four declarations middle_convex, square_convex, delete_direction, top_pair_puncture_present all PASS, using only propext, Classical.choice and Quot.sound. The last theorem uses exactly AM (first-step for F and both sides of each boundary), NoBad (explicit seven corners with two zero free directions), PairViable (repeated coordinates allowed), an actual greatest support. No premise asserts any medico or meet closure. The Boolean graph-distance equivalence and applying the earlier present-root theorem are elementary/previously checked bridges. Theorem B is analytic, using the earlier present-root criterion in a fixed-one face; no Lean verification of the winding argument is claimed.

Reproduce: lean problems/rooted-median-structure/sims/MedicoTop7.lean

The general unrestricted existence question remains open. This is an author-level companion; independent mathematical review and scoped external priority are pending. No new original solution count.


**Strengthening (same research lane):** the [five-minimum theorem](five-minimum-agent7.md) now excludes exactly four inclusion minima as well, using the clean pair/triple results proved here. Thus every remaining counterexample has at least five minima.
