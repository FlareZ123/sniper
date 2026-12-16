# General cs strong reconstruction within two arities of the mixed (3,2) weak threshold

Agent 6, 2026-12-12. Author-level quantitative companion; independent review and external priority pending. The theorem uses finite exact overlap certificates, an unbounded same-shore lifting lemma, and the previously established single-triple and ordinary pair strong results. No additional original-problem count.

## Theorem

Let A be an alphabet of size k>=3. Let f:A^n->B be cs-determined (content and ordered singleton list), and let g be arbitrary with the same unlabeled mixed triple-pair deck. Then g is similar to f if

    n >= max(2k+3, k+8).

For k>=5 this is only two arities above the exact weak and symmetric-strong threshold 2k+1. The binary strong threshold is exactly 7 (the separate earlier proof). The present proof does not claim the general-cs threshold is sharp.

## 1. Local representation and same-triple comparison

As usual every f-card is one similarity class: the quotient variables have assigned weights 3,2,1,...,1 and a fixed order on the weight-one variables. Choose such a representation of g on every packing P=(T,R), where T is the actual triple and R the actual pair. Number P-classes T=0,R=1, and free coordinates starting from 2. A mark assignment m=(a,b) gives weight 3 to a, weight 2 to b. The singleton list is read in the chosen order of the assigned weight-one classes, not necessarily the actual free positions.

If any P has actual pair weight different from 2, its type up to free-coordinate permutations is one of

    (1,0), (0,2), (1,2), (2,0), (2,3).

Choose Q sharing the triple T and replacing R by an entirely disjoint pair R' of previously free positions avoiding the marked free positions of P. Such a choice exists at n>=9. In the join partition, the shared triple, old pair, new pair and P-marked free positions have base pairs (assigned P-weight, number of Q-classes) respectively

    (w_T,1), (w_R,2), (2,1), (w_z,1).

All remaining joint classes have base (1,1). The actual Q representation chooses its two distinct marked Q-classes; this adds 2 and 1 to their respective second coordinates, possibly to the same joint class only when its base second coordinate is at least 2. At most two of the other base-(1,1) classes are changed. Thus every possible resulting multiset of non-(1,1) pairs is enumerated by the 21 profiles in the supplied finite generator, using two placeholders for Q-marked other free classes. Their common mass W is at most 10. The three types in which the old pair is unmarked yield 15 profiles, each containing an entry (1,b) with b>=2 from the old pair. Any additional (1,1) classes have one ordinary position in each of the two literal orders; they need not be original free vertices. All of these statements follow directly from the join partition; profiles obtained from infeasible placeholder choices would only enlarge the finite checks.

Fix the actual overlap and the actual two orders. It gives equality of F for every labeling of the joint classes, with the respective weighted contents and singleton sequences. We will not assume the orders coincide.

## 2. Same-shore repeated-content connectivity

Fix a singleton set of size l and an ordering of those letters. Place them in any l common (1,1) classes, respecting their prescribed order on the P shore. The remaining support consists of p repeated labels and has mass T0=n-l. If p=1 its content is unique; p=0 is impossible at n>k. Suppose p>=2. For each of the 21 noncommon profiles v, consider all left contents on p labels with every count at least 2 and total mass T0. Define a graph on these contents: two are joined if there are two labelings of v and the remaining T0-W common unit slots having those left contents and having identical right content AND identical slots for each right singleton label. The equality of the two right cs states is then literal for any chosen order. On the left the l reserved singleton slots remain identical, and all other labels repeated. Hence such an edge forces equality of the two left F states, with precisely the given singleton sequence.

**Finite graph lemma.** For every profile v, the graph is connected whenever

    T0 >= max(2p+3,10).

The finite cores are p=2,3,4,5 and T0=max(2p+3,10): 84 connected graphs. The generator enumerates assignments to the noncommon classes and all common unit counts that complete the left counts to at least 2. It joins left contents by the key consisting of right counts and the slot of each right singleton. A label with one occurrence on the right cannot have that occurrence in a common unit slot: then it would occur once on the left as well, contrary to the left repeated condition. Thus the key needs only the exact noncommon slots for right singleton labels; ordering of repeated-label occurrences on the remaining unit slots is immaterial. The generator preserves a spanning tree with two full literal labelings per edge, orders its edges from a root, and checks all left contents are reached. There are 1,533 witness edges. This is a finite equality certificate, not a heuristic search for good orders.

Here is the unbounded induction (which is essential to the theorem). Write e=T0-2p. It suffices to connect adjacent repeated contents differing by transfer of one count, since those transfers connect all positive repeated compositions of T0. If T0 exceeds max(2p+3,10), their coordinatewise minimum has total T0-1 and exceeds the all-2 baseline by e-1>=2. Some coordinate has minimum at least 3. Remove one copy of this label and one common unit slot, apply the smaller graph connectivity to the resulting two contents, and add that fixed copy back to every witness in the path. On the left the label stays repeated, and on the right adding the copy preserves equality of the two contents and removes a singleton equally on both sides if necessary. All other right-singleton slots stay identical.

At the boundary T0=max(2p+3,10), if p>=6, then T0=2p+3. In two adjacent contents at most four labels have count exceeding 2 in either content. Choose another label of common count 2; remove that label and two common unit slots, apply the smaller graph at (p-1,T0-2), and restore the two copies in the two fixed unit slots. The smaller mass still meets its bound. The restored label is repeated on both shores and the witness equality is preserved. These removals prove the finite graph lemma by induction on mass. In particular no unknown mark needs to be relocated across ordered singleton slots.

At n>=max(2k+3,k+8), for any support q=p+l<=k with p>=2, T0=n-l>=2p+3 and T0>=k+8-l>=10. There are at least l common unit classes in the original overlap since T0>=10>=W. The lemma therefore proves that F is constant as repeated counts vary with fixed support, fixed singleton set, and fixed singleton order, for every such state. Call this repeated-stratum constancy. This conclusion requires only one literal overlap from one P whose pair is not correctly marked.

## 3. Unmarked actual pair forces symmetry

Suppose an actual pair is assigned weight 1 somewhere. Use the same-triple comparison from that packing. It has one of the 15 unmarked-pair profiles and contains a unit mismatch (1,b), b>=2. We already have repeated-stratum constancy from section 2. We show that every state with singleton letters can connect to a state with fewer singleton letters, and ultimately to the single repeated stratum on its support.

For a profile v, choose one class j with (a_j,b_j)=(1,b_j>=2), and assign a singleton letter to it. Partition the other noncommon classes into at most p nonempty groups, where p is the number of repeated labels. Each group will be assigned entirely to one repeated label. A group of total weights (a,b) can be made repeated on both shores by adding max(0,2-min(a,b)) common unit slots with that label. Its excess left mass above 2 is

    cost(a,b) = a + max(0,2-min(a,b)) - 2.

This cost is nonnegative. Unused repeated labels receive two common unit slots. The finite generator enumerates all partitions of the at most six remaining noncommon classes; for each of the 15 profiles it gives a chosen promoted class and a partition with total cost at most 7 for p=1, at most 5 for p=2, and at most 4 for p=3. The last bound holds for every p>=3, by assigning the extra labels two unit slots each. These are 45 explicit partition witnesses.

With l>=1 singletons and T0=n-l, let e=T0-2p. If p=1, e>=k+8-l-2>=7 (indeed >=7 since l<=k-1); if p=2, e>=k+8-l-4>=6; if p>=3, e>=l+3>=4. Thus the stated group costs fit within e. Reserve the other l-1 singleton labels in common unit slots. The chosen group allocation plus the repeated baseline and reserved singleton slots uses at most n total left mass, and all noncommon classes are used. Consequently there are enough common unit slots; fill the remainder with a repeated label. More explicitly the leftover left mass equals the number of unassigned common unit slots, so every required padding and singleton reservation is feasible.

The prescribed singleton ordering on the left can be realized by reading the special class j and any l-1 selected common slots in the actual P ordinary order and assigning the singleton labels in that order. The promoted letter may depend on the ordering; no particular letter is required. Every repeated label is repeated on both shores by construction, and the letter on j is repeated on the right. All other singleton labels remain singleton. By repeated-stratum constancy, the starting F value equals the value for the constructed repeated counts with its original singleton order. The literal overlap equality then reaches a state with l-1 singleton labels. Repeat to l=0. Section 2 makes every such final state on the same support equal, irrespective of how singleton letters were promoted. Thus F depends only on support, in particular f is symmetric. The preceding exact all-alphabet symmetric strong theorem now gives g=f (in fact every local evaluation of a support-only function is already the true value). This completes the unmarked-pair branch.

## 4. Repair every pair mark

If no pair is unmarked, every actual pair carries assigned weight 2 or 3. If all carry 2 we are done with this step. Otherwise a P with pair weight 3 supplies the comparison and repeated-stratum constancy from section 2. In every P whose actual pair carries weight 3, interchange its two assigned marks, so that its pair now carries 2. Both marked weights are greater than 1. The expanded contents before/after this swap have the same support and the same singleton labels, in the same chosen ordinary order. Only repeated counts change, so the two evaluations are equal by repeated-stratum constancy. This repair is valid even when the other marked class is a free vertex (the actual triple might be unmarked). We have obtained literal representations with the actual pair always carrying weight 2.

## 5. Vector-valued two-copy augmentation

For a fixed actual pair R, let the other n-2 physical positions be the inputs z in their natural order. Define H_R(z)=(f(x(R=a,z)))_{a in A}, and K_R similarly for g. H_R is cs-determined: its a-component uses the content of z plus 2 copies of a and the singleton list of z with a removed if present. Its codomain is the product B^A.

For each triple T outside R the triple card of K_R is similar to the triple card of H_R by the repaired local representation of g on (T,R), because the assigned weight 2 is fixed at R. The variable permutation and singleton order in that representation work simultaneously for every a. Hence these two vector-valued functions have equal single-triple decks.

We need strong reconstructibility of this particular H_R at length N=n-2, which follows from the following augmentation observation.

**Lemma.** For k>=4, every such H_R is strongly reconstructible from its triple deck at N>=2k+1.

For N>=2k+3 use the known exact all-alphabet single higher-block strong theorem, t=2, in sharp-block-threshold-agent6.md (frozen blob 1eefd8f70f67f6fc9982dad6c60b1bc936f14e8b; independent mathematical reviews in the dossier). It remains to handle N=2k+1 or 2k+2.

Use the necessary direction of the exact individual single-block criterion of A91, individual-strong-visibility-agent91.md (blob 86f80b2cf25a4d003f7586ffcf333dd277a99ccb, one independent mathematical ACCEPT in the dossier). In its notation for t=2, fix positive residues 1 or 2 on a support (zero outside), write counts as r_i+2z_i, L=sum z_i, m=number of residue-one labels. At N>2k, if a cs function is not strongly reconstructible then some L=1 class is nonconstant, and every L>=2 class with L>=m is constant over its contents and singleton orders. These two necessary facts are the only parts of the individual criterion used here.

Assume H_R is not strongly reconstructible. Every L=1 class at these two lengths has full support and m=1 or 0 respectively (total residue N-2). Consider the same full-support residue vector for f, now of length N+2=n; it has L=2. Fix a canonical content with both surplus tokens at one label, chosen as the residue-one label if m=1. Given any other content in this class, choose a residue-two label d with no surplus token in either this content or the canonical one. This is possible for k>=4: if m=1 the canonical label is odd and the other content uses at most two even labels; if m=0 at most three labels have tokens in the union. Both contents have exactly two copies of d. Remove them, making d absent. The resulting two length-N contents lie in a class of H_R on support k-1 with L=2 and m<=1, hence constant by the necessary criterion. Their d-components, obtained by inserting two copies of d, are precisely the two original f-values. There is no singleton-order ambiguity (m<=1). Thus f is constant on every such full-support L=2 residue class. Every component of H_R in the original L=1 class lies in that f-class, so H_R is constant on it. This excludes every nonconstant L=1 class, a contradiction. The lemma follows.

For k=3 the stated arity n>=11 gives N>=9=2k+3, so the universal theorem suffices without the augmentation refinement. For k>=4, n>=2k+3 gives N>=2k+1, so the lemma applies. Therefore K_R is a permutation of H_R on the n-2 ordinary variables, with a single permutation simultaneous in every component a. Equivalently the ordinary pair identification minor of g at R is similar to that of f at R, leaving the identified variable fixed. This is true for every R, so their ordinary identification decks agree. The established cs strong ordinary identification theorem (even its older sufficient bound n>=2k+1 suffices) now gives similarity of g and f. This concludes the proof.

## 6. Reproduction and status

Finite generator: pair_replacement_cert6.py, standard Python 3 only. It produces 21 profiles, 84 connected finite cores with 1,533 explicit literal tree edges, and 45 group partitions for the 15 unmarked-pair profiles. Its --lean option emits Lean declarations for a small finite-witness checker. Generate and kernel-check the witness declarations with `python3 pair_replacement_cert6.py --lean; { cat PairReplacement6Core.lean; echo 'open PairReplacement6'; cat PairReplacement6Data.lean; } > PairReplacement6.lean; lean PairReplacement6.lean`. Lean 4.36.0-rc2: all 129 declarations PASS, each axiom report exactly `[propext]`. This checks the finite witnesses, not the unbounded proof. The unbounded graph induction, semantics of the singleton-slot witnesses, promotion, mark repair, and vector reduction are analytic. The necessary individual single-block result is a pinned prior theorem, not a claim of an independent new verification of that entire classification. Superseding companion cs-mixed-small-agent6.md closes all k=3,4 gaps and proves sharp good-mark order gluing; for k>=5, exact general-cs strong reconstruction at the weak boundary and next arity remains open only for genuine unmarked actual blocks. No additional original count.
