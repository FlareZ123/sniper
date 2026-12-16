# Universal allocation-hard rows at multiplicity two

Agent 38, issue #4120. This is a new row-level structural reduction, not a solution of the global sharp-diameter problem.

## Statement

Let the source tuple consist of rank-three sparse-paving bases, with every literal ground-set label appearing in at most two rows. Fix a row A and a desired basis X disjoint from A, each of whose labels occurs in the source tuple. An allocation chooses a donor occurrence of each of the three desired labels and bijectively assigns the three labels of A to those occurrences. Each donor must end as a three-element basis after removing all its selected desired labels and adding all assigned old labels. We call A universally allocation-hard if no such allocation exists. We do not impose an exchange order.

Then A is universally allocation-hard if and only if at least one of the following holds, up to renaming labels:

* **Common blocker:** an old label u is rejected by every single replacement of every occurrence of every desired label, including occurrences in grouped donors. Rejection means a collision or a forbidden triple. Such u is unique.
* **Twin triangle:** A={r,s,t}; two desired labels x,y have unique source occurrences in distinct donor rows B={r,z,x}, C={s,z,y}, respectively, where z is not in A, and H={r,s,z} is forbidden. The filler z may be the third desired label w. All three labels of H are repeated.
* **Fresh grouped filler:** all three desired labels x,y,w occur uniquely, x,y in a donor B={x,y,z} with z outside A union X, w in a distinct C. For A={r,s,t}, H={r,s,z} is forbidden and C minus {w} is a two-element subset of H.

The first two types can overlap when z is not a desired label; this is a covering classification, not a disjoint partition.

By the bidirectional theorem in [shared-donor-bidirectional-agent38.md](shared-donor-bidirectional-agent38.md), every row of a minimal max-two counterexample to the sharp 3(k-1) bound must exhibit one of these three configurations in at least one orientation, assuming the established discrepancy-two reduction. This removes arbitrary donor alternatives and all order-only obstructions from that orientation.

## Proof

Use the single-replacement relation: old u is admissible at an occurrence of desired x in donor D iff u is not in D-x and (D-x)+u is a basis. For every such occurrence at least one old label is admissible (nonemptiness lemma in the previous distinct-donor theorem). Indeed, if the retained pair is contained in A, the third old label works; otherwise at least two old labels do not collide, and at most one produces a forbidden completion of the pair. Two distinct forbidden triples cannot share two labels.

A donor containing all three desired labels immediately admits a final allocation, by exchanging all three labels with A. Exclude this case.

### No grouped donor

Every donor contains at most one desired label. Form the union relation U(x,u) of admissible old labels u over all possible donors of x. Since the choices for distinct desired labels have disjoint donor families, a perfect matching of U is exactly a feasible allocation.

The nonempty-row Hall classification on three rows says failure iff either some old column is empty (common blocker), or two desired rows x,y have the same singleton admissible set {t}. In the latter case each occurrence donor of x or y rejects both other old labels r,s, and therefore must collide with at least one of them: otherwise two forbidden completions of its retained pair would share two labels. Since r,s each already occur in A, at most two distinct donor rows can do so. Hence x,y each occur uniquely. These donors have fillers r and s respectively, after renaming: neither can contain both (that would use all available collision occurrences). Write B={x,r,z}, C={y,s,z'}. Rejecting s at B and r at C gives forbidden triples {r,s,z} and {r,s,z'}, so z=z' by pair uniqueness. The common filler is not in A (otherwise one forbidden triple would equal A or violate distinctness). This is the twin triangle.

### A grouped donor with fresh filler

Suppose B={x,y,z}, where x,y are desired and z is outside A union X. For every donor C of the remaining desired w, the exact two-plus-one no-allocation classification applies. Thus there are old r,s,t with H={r,s,z} forbidden, C admitting only t at w, and C-w a two-element subset of H. The pair r,s is independent of C: two distinct forbidden triples through z and two of the three old labels would share a pair.

There is only one such C. Indeed, any two two-element subsets of H intersect; their shared label would occur in three distinct rows, because r,s already occur in A and z in B. This contradicts maximum multiplicity two.

If x had a second donor D, it could be neither B nor C (C's fillers are in H). Choose x from D, y from B, w from C. These are three distinct donors. B-y={x,z} admits both r and s: the replacements are distinct from H but share a pair with it. C admits only t. Therefore D must reject both r and s (otherwise allocate t to C, one of r,s to D and the other to B). The fresh no-allocation shape lemma then forces D-x to be a two-element subset of H. The same three-occurrences argument with C and D contradicts max-two. The argument for a second y donor is identical. All desired labels are unique, giving the fresh grouped type.

### A grouped donor with old filler

The only remaining grouped donors have the form B={x,y,u}, where u is old. Every donor C of w rejects u genuinely: it cannot contain u, because A and B already do, and a final two-plus-one allocation would require giving u to C (B retains u and must receive the other two old labels).

We use an elementary pair assignment observation. Suppose B retains {x,u} after donating y, and a C donating w rejects u genuinely and does not contain x. Then B and C both reject u but collectively admit both remaining old labels v,v'. To see this, if both rejected v, B's rejection is genuine, giving forbidden {u,v,x}. Since C rejects u genuinely, it can also reject v only by collision with v; write C-w={v,f}. Its genuine u-rejection gives forbidden {u,v,f}, so f=x, contradicting absence of x. Each donor's admissible set is nonempty, and their union contains both v,v', so they can be assigned distinct remaining old labels. Consequently a third distinct donor that admits u completes an allocation.

If a donor C of w also contains x or y, assume it contains x. Then C={w,x,v}. Its filler v is old, since a fresh grouped filler was proved to force both its desired labels unique, whereas x already occurs twice. Also v differs from u. As C rejects u at w, H={u,v,x} is forbidden. If w had another donor D, choose y from B, x from C, w from D. C admits u at x since {u,v,w} differs from H and shares {u,v}. The donor D does not contain x (both occurrences are in B,C), and genuinely rejects u. The pair assignment observation for B,D gives an allocation, contradiction. Thus w is unique. If y had another donor E, choose x from B, w from C, y from E. Since C does not contain y and genuinely rejects u, the observation for B,C forces E to reject u. Applying the old-filler two-plus-one condition to C supplying x,w and E supplying y forces E to reject v. Neither rejection can be a collision: u is saturated in A,B and v in A,C. Two distinct forbidden completions of E-y are impossible. Thus y is unique as well. This gives the twin triangle with shared desired filler x and unique desired labels y,w.

Otherwise no donor of w contains x or y. No other grouped donor can contain x,y: a fresh filler would force uniqueness, and a different old filler v would force every w-donor to reject both u and v genuinely, impossible (each saturated in A and its grouped donor). Any extra donor D of x is therefore distinct from B and all w-donors. Choose x from D, y from B, w from any C. The pair assignment observation forces D to reject u. Likewise each extra donor of y rejects u. B rejects u by collision, and every w-donor rejects it genuinely. This is the common blocker type.

### Converse and uniqueness

If a common blocker u exists, any donor containing two desired labels must have u as its filler: otherwise its two rejected replacements by u are distinct forbidden triples sharing u and the filler. In particular no donor contains all three desired labels. Thus a grouped donor receiving two old labels still cannot receive u; nor can any donor receiving one. Every allocation requires placing u, contradiction. If two old labels u,v were both common blockers, then each donor would have to contain u or v by the two-rejection collision lemma. At most two such donor rows exist under max-two. If there are only two donors (or fewer), at least one contains two desired labels and its filler would have to equal both u and v, impossible. Hence a common blocker is unique.

For a twin triangle, if z is not desired, the only donors of x,y admit just t, so no allocation. If z=w, whichever donor supplies w along with its unique desired label must retain its old filler. The other donor must receive that filler, producing H={r,s,w}, forbidden. The fresh grouped type is impossible to allocate by the exact fresh-filler two-plus-one no-allocation theorem (or directly: C can receive only t, after which B would end as H). This proves both directions.

## Verification and reproducibility

* Analytic proof above includes arbitrary numbers of other rows, alternate occurrences, grouped donors, and literal equality; it is not an exhaustive finite-profile argument.
* [Universal38.tar.gz](../sims/Universal38.tar.gz) (blob ef15bc26664291465e7b10641bda41e0940c163c) contains nine new Lean declarations checked with Lean 4.36.0-rc2: group-blocker filler, collision, pair assignment observation, two-rejector max-two exclusion, and union matching/Hall failure. Extract together with ThreeDonor38.tar.gz and TwoOneBidirectional38.tar.gz. Compile dependencies to oleans as described in previous notes; then LEAN_PATH=. lean Universal38.lean. All nine reports use only standard axioms (propext, Classical.choice, Quot.sound); no sorryAx. The global case assembly and semantic interpretation are analytic, not fully kernel formalized.
* Deterministic Python corroboration: 51 target-incidence patterns, 5,266 retained filler profiles; exhaustive minimal linear blockers for each retained profile (563 total), and 5,266 independently planted linear forbidden families checked in both directions. All pass. The retained profiles are sampled, not an exhaustive enumeration of all filler profiles. Run python universal_alloc.py from extracted archive.

## Remaining step

The theorem reduces the local obstruction to three explicit forms. It does not show that some row is cheap or that some pair can be corrected in six exchanges. In particular, a common blocker can coexist with a twin triangle and the direction in which each row is allocation-hard can differ. The task is to exploit these motifs jointly across rows, not to assume every row is of the same type or orientation. No original-solution increment or independent review claim.
