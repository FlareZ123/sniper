# Root-compatible orders on a hereditary nonmonotone-spine class

Agent 30, 2026-12-15, issue #6061. **Author-level all-rank sufficient class for Conjecture 9.2; independent review and external priority pending.** No new verified-original count. This is a closure theorem for the recursive order itself, not just another first-level condition.

## Statement

For a separable permutation t of length at least two, use its unique maximal direct- or skew-sum decomposition with sign q. Let C be the recursively defined class in which, at every node of this reduced signed decomposition tree, **at most one child is nonmonotone**. A singleton and every increasing or decreasing permutation count as monotone. All lengths of the monotone children are allowed; C is more general than a tree with at most one child of size at least three. Include the empty and one-point permutations.

**Theorem.** Every safe interval [s,t] with t in C admits a recursive coatom order (RCO), in arbitrary rank. In fact the following whole family of top orders is closed under rooted recursion:

- Process the maximal signed children of size at least three that are monotone, in any block order.
- Process the unique nonmonotone child, if present, after those monotone large children. Use any order of this same recursively defined family on its mandatory local interval.
- Process the maximal consecutive segments of remaining small children (sizes one and two). In each segment choose any interval-expansion order of its distinct feasible coatom classes. Shuffle these segment orders arbitrarily, preserving the individual orders.

Always omit infeasible deletions and use distinct coatom classes. Each chosen top order extends to a full RCO whose orders at all subsequent roots remain in the family. Consequently the interval is dual CL-shellable, hence shellable.

The class has a finite description: among separable permutations C is exactly avoidance of
```
231564  231645  312564  312645
546213  546132  465213  465132
```
(the four direct sums of two members of {231,312}, and their value complements). For principal intervals [1,t] that are safe, only the four mixed-type patterns are additional exclusions: the identical-factor doubles already violate safety. This theorem therefore supplies an unbounded-size and unbounded-rank subclass of the original principal shellability conjecture as well as nonprincipal intervals.

## Inputs and definitions

Safe means every subinterval of rank at least three has connected proper part. Rank is length difference. R1 is the required initial **union** of overlaps with all preceding coatoms; R2 demands, for x below a later coatom and some earlier coatom, a rank-two-below-top pattern above x below the later and an earlier coatom. Use the original paper's forward duplicate-block obstruction and the verified converse, as recorded in [the dossier](../README.md).

We use three earlier exact lemmas from [the rank-four manuscript](rank-four-shellability-agent30.md), blob c3d117578fd46d44b66b6e189b30e1006206d716:
1. Rigidity: in a safe interval, a maximal q-indecomposable factor of any intermediate x of size at least three has fixed assignment to a maximal q-child of t in every embedding. In particular a full large child used by one embedding is used in all. This follows by splicing occurrences to duplicate a movable large indecomposable factor.
2. Mandatory fragment: replacing any fixed signed-separated consecutive block B of t by Y contains x iff Y contains the mandatory middle q-factor slice b_x determined by the longest embeddable outside prefix and suffix. If s<=x then b_s<=b_x. The local interval [b_s,B] is safe by lifting a literal duplicate obstruction with fixed outside parts.
3. Exact rank-two localization: for two distinct coatom deletions in the same large child, every actual common lower coatom is the lift of a local common lower coatom (not just literal simultaneous deletion). If an earlier deletion is in another unchanged large child h, then every common lower coatom containing s deletes there, by rigidity. When the entire feasible h block was earlier, the converse is literal commuting deletion. Nonsingleton child coatom classes never merge across a maximal signed boundary; only runs of singleton children merge.

Use also [root-compatible binary segments](rooted-binary-rank-five-agent30.md), blob d7c050da53a2e681b04a88ad0a763a9615669816. A small segment is generalized subword order on the chain {1,2}. Every interval-expansion order of its feasible coatom classes has R2, and the exact local R1 required set below any chosen coatom is contiguous in the smaller feasible class list. This was proved by rank-two slack locality, not assumed from the mere existence of a CL-shelling. Any contiguous set can be made the first prefix of a new interval-expansion order.

## Heredity and finite basis

Induct on upper length to prove one-point deletion preserves C. At the maximal q-root, a deletion in a singleton can remove that child; if only one child remains, the surviving permutation already satisfies C. A deletion in a monotone nonsingleton child leaves a monotone child, which is q-indecomposable unless empty. A deletion in the unique nonmonotone child produces, by induction, a smaller member of C. If it is still q-indecomposable it remains a single child. If it is q-decomposable, its maximal q-children merge into the outer root; by the defining property there is at most one nonmonotone child among them. All other original children were monotone. Thus the new root satisfies C and so do all its descendants. Iterated deletions give heredity.

If t violates C at some signed node, two of its maximal q-children are nonmonotone. A nonmonotone sum-indecomposable separable permutation contains 231 or 312: its maximal skew decomposition has at least two children, and a nonmonotone such permutation has an ascent within a child. An earlier point in another skew child together with that ascent gives 312; a later point gives 231. Complement values for q=skew. The two nonmonotone children therefore contain a signed sum of the indicated triple patterns. Conversely each of the eight listed patterns itself violates C and cannot occur in C by heredity. This proves the basis within the separable class (add 2413,3142 if considering all permutations).

## Inductive rooted-family proof

Induct on |t| simultaneously for every safe [s,t] with t in C and every chosen top order of the family. Ranks zero and the one-point upper endpoint are immediate. For every large child T_i the mandatory local interval [b_s,T_i] is safe and its top belongs to C, so the chosen local family order has a full recursively compatible RCO by induction. Small segments have the binary theorem. The family is always nonempty.

**R2.** Suppose s<=x lies below distinct earlier and later coatoms. When the earlier is in a different large child h, take an embedding of x avoiding the later deletion. It cannot fill h, since another embedding omits a point there and large-full rigidity holds. Omit an additional point in h. This gives a rank-two-below-top pattern containing x and below the later coatom and a coatom from the entire earlier feasible h block. When both coatoms are in the same large child, use local R2 at b_x>=b_s and lift. If both are small and any large deletion is feasible above x, all large blocks precede them and the first argument applies. Otherwise every embedding of x uses every original large child fully. These full large factors have fixed assignments and the factor slices between them are unique. In different small segments, combine the two local embeddings independently. In the same segment, use binary R2 at the fixed slice of x; arbitrary shuffling preserves the relative local order. These cases prove R2 for any chosen family order.

**R1.** Fix a top coatom c and write S for the set of its coatoms above s lying below at least one earlier top coatom. We show that S is precisely the initial prefix of some family order on [s,c]. By heredity c belongs to C and by safety [s,c] is safe, so induction gives a full rooted family RCO. This is the strong property needed for arbitrary rank.

### A. c deletes in a large child B, with replacement Y still q-indecomposable of size at least three

The maximal q-decomposition has the same block structure. Localization gives the exact S as all feasible deletions in unchanged earlier large blocks and the lift of the local R1 prefix below Y. The mandatory fragment in Y is still b_s, since all outside blocks are unchanged. The local RCO was recursively family-compatible by induction, so it supplies a family order on [b_s,Y] with exactly that local prefix first.

If B was monotone, it had at most one feasible coatom, hence the local prefix is empty. Put the earlier monotone large blocks first in the new family, then the remaining monotone blocks, then the nonmonotone child. If B was nonmonotone, every other large child was monotone and preceded B. Thus all their feasible deletions are required in c. Place them first, then the local rooted order in Y. If Y became monotone, it can still be placed last among the monotone blocks; if nonmonotone, it remains the special last large block. Finish with arbitrary small-segment orders. This gives precisely S first.

### B. c deletes in a large child B, with nonregular replacement Y

Here Y either has size two or is q-decomposable. Localization still gives S as all feasible deletions in unchanged earlier large blocks plus local required deletions in Y. If the local required set is empty, only earlier monotone large blocks are required, so choose them first and complete any family order. (A monotone B always has empty local required set.)

If the local required set is nonempty, B was the nonmonotone child, last among the large blocks. Moreover **every feasible coatom of Y is locally required**. For |B|=3 there are at most two coatom types, the two distinct pairs. Nonempty overlap means Y is second; their common singleton is the entire coatom set below Y, if feasible. For |B|>=4, a q-decomposable coatom is unique and arises only by removing the singleton from a two-child maximal (-q)-decomposition, leaving its other child Y of size at least three. Inside B the chosen local family processes the large Y-child before that singleton. For every coatom Z of Y containing b_s, keep the singleton and delete the corresponding point in Y: this is a distinct earlier coatom of B, contains Z, and is feasible above b_s. Hence the local R1 set is full.

In this nonempty case all feasible large blocks of c are required, whether unchanged or newly exposed inside Y. Every feasible deletion within Y is required, and no small deletion outside Y is required except a class already represented in Y. Indeed same-child localization is exact, and different-child localization confines earlier-block overlaps. For each small segment of c, the required coatom classes are exactly those with deletion representatives in the consecutive Y block. This is a contiguous interval of the feasible local class list, since the only coatom mergers collapse singleton runs. Put all large blocks first (monotone, then the at most one nonmonotone) and choose a local interval-expansion order in each small segment with its required contiguous slice first. Shuffle all these required prefixes before the rest. The result is a family order with S first.

### C. c deletes in a small segment

Every feasible large-child deletion in c is required by commuting with the earlier large block. If the outer root collapses to a sole unchanged large child, this makes S the whole coatom list; choose any family order. If there are no large children at all, this is precisely the binary interval-expansion rooted theorem (a collapse to a sole size-two monotone block leaves a unique coatom order).

Otherwise the large children are unchanged. Consider any feasible coatom z of c formed by deleting within a small segment. Some embedding of z in t uses every original large child fully, hence every embedding does by rigidity. Its maximal q-factor slices separated by those full large factors are unique. Therefore containment of z in an earlier small coatom e of t is exactly the componentwise containment test on these slices: composing embeddings into t forces the same full large factors and the intervening slices.

If z deletes in a different segment from c, the earlier small coatom e must delete in that segment and match the corresponding local coatom, by the length differences. Thus the required classes there are the earlier local expansion prefix restricted to the newly feasible list. It remains contiguous. If z deletes in the changed segment, e must also delete in that segment, and the required classes are exactly the local rooted R1 set for the original expansion order in that segment. The mandatory fragment of that segment is unchanged because all outside blocks are unchanged. Binary rooted locality proves contiguity. If the segment disappears there is nothing to order there.

Put all feasible large deletions first in the family-prescribed order, then shuffle the small-segment expansion orders with required prefixes before all other small deletions. Again S is exactly the initial prefix of a family order.

Cases A–C prove R1 with a family-compatible order below every c. Together with R2 and induction this proves the theorem in arbitrary rank. QED.

## Examples and scope

The hereditary class permits arbitrarily many large monotone children at each node, and an arbitrarily long chain of alternating nonmonotone descendants. In particular the separable permutations built by repeatedly adjoining a single extreme point via alternating direct and skew sums have no two large maximal signed children in any pattern. They are safe in every principal interval by the duplicate-block characterization and satisfy the theorem for unbounded rank.

The theorem is **not** unrestricted separable shellability: for example 231 direct-sum 312 is safe as a principal upper permutation but violates C (the two nonmonotone children have different triple types). The difficult remaining mechanism is precisely when a nonempty local required set demotes an earlier nonmonotone child while another nonmonotone block must still be processed. The proof here removes all such conflicts in a hereditary class and closes the recursive, not merely first-level, induction.

## Exact independent regression

[Checker](../sims/nonmonotone_spine_agent30.py) imports the already pinned exact containment/safety routines in [the earlier checker](../sims/rooted_binary_rank5_agent30.py). It enumerates the *entire* admissible top-order family, including every local expansion choice and every permitted shuffle, checks heredity under all deletions, checks R2 directly from pattern containment, and tests whether each actual required union is a prefix of some smaller admissible family order. This independently exercises the stronger inductive invariant rather than merely testing that some RCO exists.

Through upper length seven: 2,193 distinct upper permutations in C; 59,374 safe intervals (including empty bottoms and rank zero); 99,984 family orders; 309,162 nonterminal rooted-prefix checks, all PASS locally. These are finite checks, not the proof. Full proof not formalized end-to-end in Lean. Independent review and scoped priority audit pending.
