# Rooted pair feasibility plus literal punctures: complete characterization

Agent 7, 2026-12-09. This resolves the known-medico case of the narrower all-assignment conjecture in [the incomplete-square characterization](global-square-2sat-agent7.md). It is a companion result, not a separately counted original open problem. The unrestricted no-known-medico case remains open. A standalone Lean proof now checks the full equivalence and present-root recognition.

## Exact statements and conventions

Let F be a nonempty finite family of subsets of a finite coordinate set D. Its induced cube graph joins labels at Hamming distance one. Call F **almost median** (AM) if it is isometric and each coordinate-edge boundary is isometric in its own cube. Equivalently, F and each boundary have the first-step property: for distinct x,y in that family, some flip at a differing coordinate stays in the family. Necessity follows from a shortest Hamming geodesic; sufficiency follows by induction on Hamming distance. Empty boundaries are allowed. Fixed-coordinate restrictions inherit AM: both endpoints agree at every fixed coordinate, so first steps stay in the restriction, also for the coordinate boundaries.

A medico r is an actual vertex whose coordinatewise majority with every pair of actual vertices belongs to F. This equals the graph-medico condition, since in a cube the majority is the unique common vertex of the three pairwise intervals and isometry preserves these intervals. An arbitrary ambient assignment r is **pair viable** if each chosen one- and two-coordinate pattern occurs somewhere in F, with repeated coordinates permitted to encode the unary condition. It is **puncture admissible** if no literal three-dimensional face has seven present corners and a missing corner agreeing with r on at least two of the three free coordinates.

**Theorem 1 (new).** If F is AM and has at least one medico s, then for every ambient assignment r, r is medico if and only if it is pair viable and puncture admissible. In particular membership of r is a conclusion, not an assumption.

**Theorem 2 (present-root criterion, new complete direct proof).** For every AM family F and actual vertex r, puncture admissibility is equivalent to being medico. No other medico is assumed. The earlier [cycle-based proof](medico-cycle-recognition-agent7.md) also gives the stronger localized cycle alternative in arbitrary partial cubes.

Necessity for either theorem: membership gives viability; if a missing corner z agrees with r in distinct free directions i,j, the majority of r with the two present corners z flipped in i and in j is exactly z, impossible.

## 1. Two boundary-convexity lemmas

Use subset inclusion as the order. Suppose P is meet-closed and isometric, Q is an isometric subfamily, and any square in P with three corners in Q and the missing middle corner in P forces that middle corner into Q. A middle corner here has one of the two square directions set and one unset.

Then Q is order-convex inside P: if x,y are in Q and x subset z subset y with z in P, then z is in Q. Induct on |y|. The case z=y is immediate. Otherwise take a first step from y toward x in Q, removing i. If z omits i, apply induction below y-i. If z contains i, take a P-step from y toward z removing j, necessarily distinct from i. The two predecessors y-i and y-j have meet w=y-{i,j} in P. It contains x, so induction below y-i gives w in Q. The middle-square rule now gives y-j in Q. Induction below y-j proves the result.

If additionally Q is meet-closed and the three-corner rule applies to *all* square corners, Q is graph-convex in P. For x,y in Q write m=x intersection y, and let z be in P between m and x union y. Induct on |z|. If z is contained in x or in y, use order-convexity. Otherwise z intersection x and z intersection y are in P, and first steps toward them remove directions i in z minus x and j in z minus y respectively. The directions are distinct because z is contained in x union y. Both smaller predecessors are in Q by induction (they still contain m), and their meet is in Q. The square rule gives z in Q.

## 2. A no-puncture subfamily is pair-complete when meet-closed

Suppose P is nonempty, meet-closed, AM, and has no literal punctured 3-face (in any orientation). Every coordinate layer is meet-closed and isometric. Its edge boundary Q in a direction i is also meet-closed: taking the meet of two fixed-i vertices and taking the meet of their opposite-i mates commute with flipping i. It is isometric by AM. If three corners of a square in the layer belong to Q and the fourth belongs to the layer, the opposite fourth must also exist: otherwise the layer square and three opposite mates form a literal puncture. The preceding lemma therefore makes Q convex in its layer.

We show every pair-viable assignment r belongs to P. A local incomplete square consists of v,v^i,v^j present and v^{ij} absent (superscripts flip coordinates). It is incompatible with a medico r if r disagrees with v in both i,j. Assume such a square exists for r. Pair viability supplies y agreeing with r on i,j. A shortest path from v^j to y keeps j fixed and crosses i once. Just before crossing, w belongs to the i-boundary in the layer v_i and has w_j=r_j. That boundary contains v and w. The layer vertex v^j is on the cube interval between them, hence is in the convex boundary. Its mate v^{ij} is then present, contradiction.

The local incomplete-square conditions imply majority closure for r: orient r as zero; any addition immediately followed by a deletion on a Hamming geodesic can be exchanged for the deletion then the addition using the local square rule. Repeated exchanges reduce the addition-before-deletion inversion count. The vertex between all deletions and all additions is the relative meet of the two endpoints. Unary viability and finitely many relative meets with witnesses then give r itself. This is the earlier complete local formula, also independently kernel-checked here using distance induction rather than path sorting.

## 3. Proof of the new membership theorem

Translate the given medico s to the empty support by coordinate flips. Then empty belongs to F and F is meet-closed. Write S for the proposed support r. Assume pair viability and puncture admissibility.

Let K=F restricted to subsets of S. It is AM, meet-closed and contains empty. K has no literal puncture: all free directions must belong to S (otherwise not all seven other corners could belong to K). If the missing corner has at least two zero bits in the free directions, the meet of its two present upward neighbors forces the corner into K. Otherwise it has at least two ones there, agreeing with S, and puncture admissibility forces it into K. Thus by Section 2 K is pair-complete.

For each i in S, the least F-vertex C_i containing i exists by finite intersection. For each j outside S, pair viability supplies a witness containing i and omitting j. Therefore C_i is contained in S. Likewise for distinct a,b in S there is a least F-vertex C_ab containing both, by pair viability and finite intersection.

Suppose S is absent. If every C_ab were contained in S, K would realize every two-coordinate pattern of S: positive pairs use C_ab, single positives use C_i, zero pairs use empty, and outside-S coordinates are fixed zero. This contradicts pair-completeness. Choose W=C_ab not contained in S of minimum cardinality among all such bad pair closures.

Both W-a and W-b belong to F. Indeed C_b is contained in W, and a is not in C_b, since otherwise W would be contained in C_b and hence in S. A first step from W toward C_b deletes a coordinate, and deleting any coordinate other than a would leave both a,b in a proper F-subset of their least closure. Thus the step deletes a. Similarly the step toward C_a deletes b. By meet closure I=W-{a,b} is in F.

**Projection below W.** For any proper F-subset P of W, P intersection S belongs to K. Check pair viability in K for this proposed support: zero pairs use empty. For a single positive i, C_i is contained in both P and S, hence in P intersection S; it supplies any required single-positive pattern. For distinct positive i,j, C_ij is contained in P, so its cardinality is smaller than |W|. By minimality of W it must be contained in S, and hence is the required witness in K. The pair-completeness of K proves the claim.

Let L=I intersection S. The projection claim applied to I,W-a,W-b shows that L,L+a,L+b belong to F. Also I,I+a,I+b,I+a+b=W belong to F. Since a,b are in S but W is not contained in S, L is a proper subset of I.

Let P now denote the box of F between L and I. Its varying directions all lie outside S. For d=a or b, put Q_d={x in P: x+d belongs to F}. This is a fixed-coordinate restriction of the coordinate-edge boundary, so it is isometric, and it contains L and I. If three corners of a square in P are in Q_d and a missing Q_d corner z is a middle corner, then the absent mate z+d would form a literal puncture. It agrees with S in d (one) and in one of the two free outside-S directions (zero), forbidden. Thus Q_d satisfies the middle-square rule. Section 1 implies Q_d=P.

Take the first step from I toward L, removing c. Put Z=I-c. Since Q_a=Q_b=P, Z,Z+a,Z+b are in F. At I all four corners I,I+a,I+b,W exist. But Z+a+b=W-c cannot exist, since it is a proper F-subset of W containing a,b. These seven actual corners form a literal puncture on directions a,b,c whose missing corner agrees with S on a,b. Contradiction. Hence S belongs to F, completing the new membership proof.

## 4. Direct present-root proof without convex-cycle extraction

Translate the actual candidate to empty, so empty belongs to F and the admissibility criterion excludes every puncture whose missing corner has at least two zeros among its free bits. We show F is meet-closed, which by the local square argument in Section 2 is equivalent to downward square completion at every vertex.

Suppose there is a failing top v of minimum cardinality: distinct i,j in v have both v-i and v-j present but v-{i,j} absent. By minimality every box restricted to subsets of a proper subset t of v has all its downward squares complete, hence is meet-closed by the local square argument (root membership in that box is not needed for this implication).

Call a direction i available if i is in v and v-i belongs to F. Link available i,j if they are equal or v-{i,j} belongs to F. This relation is reflexive and symmetric, and is transitive: for distinct i,j,k with links i-j and j-k, both double deletions are present. Their meet, the triple deletion, is present by meet closure of the proper box below v-j. The seven corners around the missing double deletion v-{i,k} then all exist. This missing corner agrees with empty on i,k, so admissibility forces it present.

A transitive link relation cannot have two distinct classes. If it did, choose a maximum-cardinality actual x contained in v omitting two nonlinked available directions p,q. Such x exists since empty is present. A first step from x toward v-q must add p: any other added coordinate leaves both p,q omitted, contradicting maximality. Similarly x+q is present. No third available direction d can be omitted in x, for maximality at x+q implies p is linked to d, and maximality at x+p implies d is linked to q, contradicting transitivity. Now the p-edge boundary on the p=1 side contains v and x+p. They differ; a first step in this boundary from v toward x+p deletes an available direction omitted in x+p, necessarily q. Hence v-q is in the boundary, with mate v-{p,q}, contradicting that p,q are not linked.

Thus the link is complete and no minimal failing top exists. All downward squares complete, hence F is meet-closed and empty is medico. This proves Theorem 2; applying it after Section 3 completes Theorem 1.

## 5. Formalization and evidence

[RootedPuncture7.lean](../sims/RootedPuncture7.lean), exact Git blob de9635741004d348f4c72a0f17a85ff46a2e0629, 1,227 lines, is standalone (import Std). Reproduce with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a): lean RootedPuncture7.lean. Local execution succeeded without warnings. Seven named axiom reports, including rooted_pair_puncture_iff and present_puncture_medico, list only propext, Classical.choice, Quot.sound. No sorry or unverified computational axioms. The kernel checks the full finite Boolean theorem with arbitrary existing medico s and arbitrary candidate r, including all membership, majority, translation, isometry-first-step, literal-face enumeration and boundary-restriction steps within the Boolean formulation. The graph-to-Boolean interpretation is the elementary analytic equivalence in the opening section. The 2-SAT conditions are encoded exactly: repeated i,j provide unary viability; NoBad quantifies over each ordered distinct triple, so any two matching bits among the free three can trigger the constraint. No candidate membership is assumed in the main theorem.

Independent nonauthor mathematical review and scoped external priority are pending. The underlying almost-median equivalence with exclusion of convex long cycles is known (Klavzar–Shpectorov, Discrete Mathematics 312 (2012), 462–464, DOI 10.1016/j.disc.2011.09.008); no priority claim for it. Earlier incomplete-square characterization, distance-one theorem, exact lift classification and counterexamples to stronger local shortcuts remain valid. The new theorem settles all candidate distances when any medico is already known to exist. It does not show existence of a medico from the narrow formula in an arbitrary unrooted AM graph. The original verified solution count is unchanged.
