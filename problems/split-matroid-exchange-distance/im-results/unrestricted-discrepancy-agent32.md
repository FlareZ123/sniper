# Unrestricted discrepancy bound for rank-three sparse paving (A32)

**Theorem (author-level, 2026-12-08).** Let X,Y be any compatible ordered sequences of k bases of a rank-three sparse-paving matroid, with arbitrary multiplicities and placements of actual labels. Write W=Σ_i |X_i\Y_i|. There is a sequence of at most W literal symmetric exchanges from X to Y. Consequently d(X,Y)≤3k always, and the proposed sharp diameter bound 3(k−1) holds whenever W≤3k−3. The only possible counterexamples in this class have W=3k−2, 3k−1 or 3k. This is a partial result on Bai–Zhang arXiv:2612.05473v1 §6(i), not a resolution of the original all-rank split question or of the three remaining discrepancy layers.

This removes the moving-label multiplicity restriction of [A66](all-doubled-discrepancy-agent66.md) (proof blob 99a1ccbfedb962bc8ae86c51e95d0d8558792025). The method uses A64's [two-slot cycle extraction and safety theorem](two-slot-sparse-paving-agent64.md) (946cf449ee03ab9cbbe621804cac8ba1fb669f1f), one-sided short chords, reversibility, and a new four-/five-row block certificate. We give all unbounded arguments below, plus exact finite verification. No external novelty or independent review is yet claimed.

## 1. Reduction to feasible label-simple cycles

All bases are actual triples; distinct nonbasis triples intersect in at most one element (the sparse-paving packing axiom). A symmetric exchange swaps actual elements between two rows, each absent from the recipient beforehand, preserving bases. No copies are treated as independently exchangeable labels.

For each row, connect its wrong labels to its missing target labels by arcs for legal single replacements. Forbidden entries in this square bipartite graph form a matching: two failures with the same removed label or with the same inserted label would give distinct forbidden triples sharing two elements. If the discrepancy is one, its unique entry is allowed since the target is a basis. For every other nonempty discrepancy (2 or 3), the complement of a matching has a perfect matching. The union of these row matchings gives balanced in-/out-degrees at each actual label by compatibility. Thus the digraph of all allowed arcs contains a directed cycle if W>0.

Choose a shortest directed cycle in that entire allowed graph. Orient/index its distinct labels cyclically as a_p, p modulo s, and its designated slots so row of slot p must replace a_p by a_(p−1). Adjacent slots cannot belong to one row, since the incoming label would already occur in that row. A row cannot supply three or more slots: at least two of the crossed replacements would have to be forbidden for the same removed label (any such legal cross would create a shorter directed cycle). For two slots in one row the two crossed replacements are both forbidden by shortestness; with retained label c and moving labels x,u and targets y,v the forbidden triples are {c,x,y},{c,u,v}. The joint desired triple {c,y,v} shares a pair with a different forbidden triple, so is a basis. Thus every subset of the designated replacements in each row is feasible. A64 proves the same extraction and feasible two-slot framework.

We now prove a stronger local statement: **any** such subset-feasible label-simple rotation with one or two slots per participating row is realizable in ≤s exchanges, affecting only those rows. This does not require globally unique labels, shortestness or wrong fixed labels. Repeated actual elements in the fixed parts may be arbitrary. The rotation endpoint fixes s wrong memberships in the extracted cycle and destroys none; iterating the local statement proves the theorem.

## 2. Free splits and one-sided chords

Induct on s. For s≤4 A64's bound floor(3(s−1)/2)≤s suffices (the trivial length-one rotation costs zero). If a double row at p,q has a feasible crossed replacement, switch the two assigned destinations, creating two shorter label-simple cycles of total length s. Execute the cycle with the feasible crossed replacement first; the other replacement then gives the original final row. Other shared double rows satisfy the original subset condition; thus each new cycle is subset-feasible when executed. Induction costs at most s.

Otherwise each double row has both crossed replacements forbidden. For a singleton p, a label is safely accepted when it is outside its fixed pair P_p and completes a basis. There are at most three rejected movers, consisting of the two fixed elements and at most one other. For a double row with other slot q and retained c, a label z is safely accepted at p when both triples {c,z,a_q} and {c,z,a_(q−1)} are bases. Exactly the labels c,a_q,a_(q−1) are rejected: each gives a duplicate in at least one triple, and any distinct outsider gives two triples sharing a pair with the forbidden {c,a_q,a_(q−1)}. For both kinds of slots the current and desired labels are accepted; if three distinct movers are rejected, they form a forbidden triple.

One-sided chord: let p safely accept a_j with j≠p,p−1. If forward cyclic distance b=j−p is 1..s−2, use the cycle on slots p,p+1,...,j with pivot p receiving a_j; then the cycle on p,j+1,...,p−1 with pivot now carrying a_j. Their lengths are b+1 and s−b, sum s+1. Both are subset-feasible when executed. Away from p this follows from the original subset condition for any shared double row. At p the safety test covers both states of its other slot; that other slot cannot have a_j as its own mover or target. Labels in each cycle are distinct. If a length-two child is present it costs one rather than two; hence if either the successor a_(p+1) or second predecessor a_(p−2) is accepted, the induction gives ≤s. We may assume all slots reject both those labels.

For any double row p,q, successor rejection forces either q=p+2 or p=q+2: otherwise the same retained label c must equal two different successors. Orient q=p+2. Its successor rejection then implies c=a_(p+3), and p's rejection set is exactly {a_(p+1),a_(p+2),a_(p+3)}. The second predecessor is not among those for s≥6. Thus all remaining cycles of length ≥6 have singleton rows only. For s=5 a second double row is impossible: with pair (0,2) and retained 3, the crossed forbidden triples are 034 and 123, while the possible other oriented pairs (1,3),(4,1) force 014 or 012 respectively. In either case two distinct forbidden triples would share a pair. With just the double 023→134 and singleton slots 1,3,4, swap 3 with 4 from slot4, then 0 with 1 from slot1, then 2 with 3 from slot3. Each singleton reaches its target; the double row's intermediate triples 024 and 124 share pairs with distinct forbidden triples 034 and 123. This is A66's length-five construction, valid without multiplicity restrictions. These three exchanges finish the double case.

## 3. Finite block lemmas, including coverage and soundness

In the remaining hard singleton rotation, row p is P_p+a_p initially and P_p+a_(p−1) finally, and rejects a_(p+1),a_(p−2). Its fixed pair must contain at least one of these two (at most one forbidden completion). If it contains only one, the forbidden triple is the two mandatory rejects plus its other fixed element.

Take a block of b consecutive rows numbered 1,...,b, for b=4 or 5, with b+3 distinct relevant mover labels a_(-1),...,a_(b+1). If the last row accepts a_0, the chord splitting at row b allows the long complementary cycle (length s−b+1) to execute first, leaving the b-row residual with last current mover a_0 and all other original movers. If that residual costs ≤b−1, the total is ≤s. Call this a cheap backward block. In reverse (swap endpoints and reverse the row order), the first row accepting a_b and the corresponding reverse block certificate yield the same ≤s conclusion. Hard rejection of the successor and second predecessor is invariant under reversal; the two mandatory rejections interchange. The local name transformation for reverse, with integer names j for a_(j−1), is j→b+2−j.

The following conservative exception sets B4,B5 suffice:

* Enumerate the fixed pair at each block row p as either both mandatory rejects (no additional nonbasis assumed) or one of them with an arbitrary other element f. In the latter case the triple of both rejects and f is forced forbidden. f may be any of the b+3 named labels other than mandatory/current/target labels, any previously introduced anonymous label, or one new anonymous label. There is at most one anonymous element per pair, so ordering by first appearance covers every equality pattern. Anonymous names may represent other global movers; only their equality in this local block matters.
* Known bases include original, residual and desired triples of every row (in particular the chord must be accepted). Discard only duplicate-cardinality triples, known/forbidden intersection, and distinct forbidden triples sharing a pair. Thus every actual admissible block appears, up to renaming.
* For every profile, search for a ≤b−1 exchange path by recursively dividing row sets at a balanced or unit-defect cut, then produce an adversarial DAG over nonbasis uncertainty. Each node stores a path avoiding its forced forbidden family F; for every visited triple v not known to be a basis, not already forbidden and compatible with F under the packing rule, an earlier child has forced family contained in F∪{v}. The independent literal-set replay checks all swaps, final target, budget, forbidden avoidance, and every such child. Induction over the DAG proves a path in any actual matroid satisfying the known bases and F: if the path fails, a visited forbidden v selects a child, and each true child has strictly smaller index. The root family is contained in the prescribed family. No completeness of the witness search is required.
* When search fails at any branch, add the entire normalized fixed-pair array to B_b. A profile outside B_b is certified in every consistent matroid accepting its chord. Membership in B_b is NOT a lower bound: it merely records lack of a witness of this form. In particular discarding no-witness profiles is never used.

The exact [verifier](../sims/unrestricted_cycles32.py), blob ea3cde186dd5ed7dc26230b7f7658f671beb802e, imports the existing [literal bitmask tools](../sims/pure_source_core32.py), blob 92dbd51960e98b59a47a121c9feabc174cbfd9d6. The four-block family has 3,831 profiles, 174 exceptional arrays and 4,287 successful DAG nodes; the five-block family has 69,783 profiles, 128 exceptional arrays and 82,415 successful DAG nodes. **B5 and its reverse are disjoint.** In particular if both chords of a five-row window are accepted, at least one direction is certified cheap. No multiplicity bounds are used.

For entire singleton cycles of length 5 and 6, enumerate the analogous fixed-pair patterns with all s mover labels known and no chord assumption. Use the same literal DAG verifier with budget s (either the cut-tree path or an arbitrary initial exchange followed by the cut-tree path). All 3,853 length-five and 2,969 length-six profiles pass, with 4,655 and 7,693 nodes respectively.

For s=7 enumerate the analogous 724,209 consistent profiles. For each of its seven four-row windows, normalize the seven relevant labels (all distinct) and test membership in B4 in both directions. If the array is outside B4 in a direction and the chord triple has three distinct labels, absence of any cheap block forces the chord triple forbidden. Add this to the existing forbidden family. Reject if a forced triple is known to be a basis or intersects a different forbidden triple in two elements. Every one of the 724,209 profiles is rejected, so a cheap block exists and induction costs ≤7. If a chord triple has a duplicate, rejection gives no additional packing constraint and is not used.

## 4. Every long singleton rotation has a cheap block, except a separate length-nine analysis

Suppose s≥8 and s≠9. Write R_i for rejection of a_(i+4) at row i, L_i for rejection of a_(i−5). Both extra labels are distinct from each other (s≠9), both mandatory rejects, current and desired labels. As a row rejects at most three labels in total, at most one of R_i,L_i holds. If no cheap five-block exists in either direction, for each window starting at i and ending at i+4 at least one of R_i,L_(i+4) holds, by disjointness of B5 and reverse B5. Sum over i: the number of these flags is at least s and at most s. Thus every row has exactly one flag and every window exactly one blocking chord. In particular R_i=R_(i+4).

When R_i holds, the forbidden triple is {a_(i−2),a_(i+1),a_(i+4)}; when L_i holds it is {a_(i−5),a_(i−2),a_(i+1)}. If two rows i,i+3 have the same flag, their distinct forbidden triples share two elements (the triples are distinct since s does not divide 9), impossible. Thus R_(i+3) is the complement of R_i. Period four now forces R_(i+1) to be its complement (apply the flip-three identity at i+1). Consequently s is even and flags alternate.

Take any five-row window whose first row is R; its middle and last rows are R, so the last accepts the backward chord. Each fixed pair is one of the three two-element subsets of its exact rejected triple. The verifier enumerates 3^5=243 choices (retaining only necessary packing and known-base constraints). For s=8,10 all 243 valid patterns are outside B5, and s=12 has no valid pattern. For all even s≥14 the relevant indices in this local window range from −2 to 10 under the names of §3, and no modular identifications remain; s=14 represents the entire infinite range. Of 243 choices, only seven are in B5. For those seven arrays the following necessary conditions hold, naming an R row's three rejects left=a_(i−2), right=a_(i+1), extra=a_(i+4):

1. The first R row's fixed pair is not right+extra.
2. The middle R row's fixed pair is not left+right.
3. If the first R row has left+extra, the middle R row does not.

Every R row is the first of one such window and the middle of another. If all windows fail, 1 and 2 force every R pair to be left+extra; 3 contradicts this. Hence some cheap block exists. Complement length s−4 is smaller than s, and the induction costs at most (s−4)+4=s.

## 5. Length nine

Here the two extra labels coincide: E_i means rejection of a_(i+4)=a_(i−5). Again no cheap five-block implies E_i or E_(i+4) for all i. For E_i, the forbidden triple comprises exactly the three mover labels in residue class i+1 modulo three. At every row j≡i mod3, its two mandatory rejects are in this same triple. If both are fixed, the third is forbidden as a completion. If only one is fixed, its mandatory nonbasis triple contains that mandatory pair and therefore must equal the already forced triple, so its third element is also rejected. Thus E is periodic modulo three. At least two of the three residue classes are E, as E_i or E_(i+4) precludes adjacent missing classes.

Consider any four-row window starting at E_i. Its last row i+3 is E. Both four-block chords are accepted: a_(i+3) at the first and a_(i−1) at the last are outside the three exact rejected labels of their respective rows. Use B4 in both directions; if neither direction is certified cheap the normalized array must be in both B4 and reverse B4.

The verifier enumerates every possible fixed-pair pattern for this window with first and last E: all four E (81 consistent profiles), or the second non-E (297), or the third non-E (297). For E rows choose a two-subset of their forced triple; for non-E rows enumerate the two mandatory rejects or one with arbitrary other label, as in §3, now over all nine named movers plus fresh anonymous names, and require the extra label accepted. All E forbidden triples and the actual local bases are enforced. Each family has exactly two both-direction exception patterns, and in all of them the first pair contains its second predecessor while the third pair does not contain its own second predecessor. Since the window may begin at ANY E row, absence of a cheap block forces every E row to contain its second predecessor. But some i and i+2 are both E (at least two residue classes); the window beginning at i contradicts this at its third row. Thus a cheap four-block exists, and induction gives ≤9.

This completes the local induction for every length and arbitrary fixed-label multiplicities, and hence the global discrepancy theorem by §1.

## Reproduction and limits

Run from the dossier's sims directory with ordinary Python 3 (assertions enabled):

    python unrestricted_cycles32.py --jobs 8

Local run on 2026-12-08, no random sampling, floating-point predicates or trusted SAT status:

    block4 profiles 3831 bad 174 nodes 4287 digest e9163d16ee2695d2fb95479190a64ef219cdc02d589a10e24972412c5c0eba8b
    block5 profiles 69783 bad 128 nodes 82415 digest 8e30c83606d8574440080115fb8555aed2bfc10fe0fd893f56b81179427f2538
    block5 reverse intersection EMPTY
    cycle5 profiles 3853 bad 0 nodes 4655 digest 2b3f3a08b1047f1a3a51b3a2067c1dbecd84ea3a6bb1b0b0a30c8352081cca39
    cycle6 profiles 2969 bad 0 nodes 7693 digest 36a86fd245e412ad8610a6bddbe2e57da7ce4f60ea2ad1225a24bc6bb9cc59e9
    length7 profiles 724209 residual 0
    alternating 8 valid 243 bad 0
    alternating 10 valid 243 bad 0
    alternating 12 valid 0 bad 0
    alternating 14 valid 243 bad 7
    length9 absent -1 {'valid': 81, 'bad': 2}
    length9 absent 0 {'valid': 297, 'bad': 2}
    length9 absent 2 {'valid': 297, 'bad': 2}
    PASS all unrestricted-cycle finite obligations

80,436 finite block/base profiles, 99,050 successful adversarial DAG nodes independently replayed within the script, 724,209 additional exact length-seven implication checks; bounded alternating and length-nine tables. Proof is analytic except for these finite fully enumerated obligations, with a Python literal checker (not a Lean kernel replay of these new tables). Prior A64's small-cycle proof is an author-level dependency. The all-rank original remains open; no new verified original count. The next sharp-diameter target is obtaining up to three further savings in the three top discrepancy layers; the earlier [finite-core theorem](pure-source-core-agent32.md) and [exceptional unit-cut theorem](unrestricted-unit-cut-agent32.md) remain useful structural constraints, while their additive distance estimates are superseded by d≤W≤3k.
