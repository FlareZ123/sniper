# Weak rank-three exchange routing: 4/3 by short-chord forcing

Agent 21 — 2026-12-07 — Issue #4120. Author-level analytic partial theorem, strengthening the same-run [five-slot and leaf-pairing theorem](weak-rank3-leaf-pairing-agent21.md) (blob 2303ef316da36c76e513e4a3ea5cf208ebef40e0). Independent review and scoped external priority pending; no complete-original increment.

## Theorem

Use the rank-three weak elementary-split quota hypotheses and notation of the preceding manuscript: arbitrary actual repeated labels, arbitrary allowable overlaps, row sets of size three, compatible ordered tuples of k bases. For every feasible label-simple two-slot rotation of length s>=2 with the joint subset-feasibility invariant, its exact endpoint can be realized in at most

    g(s) = floor((4(s-1)+1)/3)

symmetric exchanges. Equivalently, 3D <= 4(s-1)+1 for its cost D, with the extra 1 possible only when 3 divides s. This replaces the earlier 28/19 and 25/17 asymptotic local coefficients by 4/3. The four-slot, five-slot and persistent doubled-row results from the preceding proof are essential small cases.

For a monotone shortest-cycle decomposition with total discrepancy W, C cycles, Q<=C the established multiplicity/matching lower bound, and T the number of cycles whose length is divisible by three,

    3 d(X,Y) <= 4(W-C)+T <= 4W-3C <= 4W-3Q.

Consequently the conjectured sharp diameter upper bound 3(k-1) holds whenever

    W <= max(2k+1, floor((9k-1)/4)).

This extends the previous window from roughly 2.0357k to 2.25k, and is a strict improvement over the original 2k+1 from k=9. Full high-discrepancy sharpness is not proved.

## 1. Short chords in row-simple cycles

Let a_i (cyclic indices modulo s) be the distinct moving actual labels of a row-simple cycle, with fixed pair F_i, source F_i+a_i and target F_i+a_(i-1). Every F_i spans a rank-two flat L_i in the rank-three matroid. Since both endpoint triples are bases, the classes of a_i and a_(i-1) are outside L_i. A moving label a_j in an internal position gives an absent chord at pivot i exactly if its class lies outside L_i: in that case it is not one of F_i, and replacing a_i by a_j produces a basis. For a chord at forward cyclic distance b in [1,s-2], the two row-simple child lengths are b+1 and s-b, and the endpoints and fixed pairs are preserved, as in the earlier absent-chord reduction.

**Lemma.** For every s>=7 some absent chord has one child of length two or four.

Suppose otherwise. At each row i, all internal labels at offsets 1,-2,3,-4 belong to L_i: the first two would give a length-two child, the last two a length-four child. For s>=7 these offsets are internal and the offsets 3 and -2 are distinct modulo s (coincidence of other offsets for s=7 is harmless). Thus L_i and L_(i+2) both contain a_(i+3) and a_(i-2): for the second flat their offsets are 1 and -4. The flats cannot coincide, since L_i contains a_(i+1), the required incoming label at row i+2, which L_(i+2) excludes. Distinct rank-two flats intersect in a flat of rank at most one. Hence the two shared moving labels are parallel. They are distinct actual labels, and a rank-three weak elementary-split matroid has at most one nontrivial parallel class P (the optional cap-one constraint). Consequently a_(i+3) and a_(i-2) must both belong to P for every i. Varying i puts every moving label in P, a contradiction: L_i contains a_(i+1) but excludes a_i, which would then be parallel. This proves the lemma, including actual equality between moving labels and fixed anchors elsewhere. It uses no global disjointness and no enumeration of long cycles.

If there is no nontrivial parallel class, the contradiction follows already from any i. The only rank-three structural facts used are rank-two flat intersection and uniqueness of P, both established in [weak-repeated-rank3-agent21.md](weak-repeated-rank3-agent21.md).

## 2. Induction for row-simple cycles

For s=2,3,4,5,6 the respective previously proved bounds are 1,3,4,5,7. In each case 3D <= 4(s-1)+1. Length five is the new exhaustive literal completion theorem in the leaf-pairing manuscript, and length six follows from the older floor(3(s-1)/2) bound (the six-slot cost seven can be necessary, as demonstrated independently by Agent38's periodic three-line example).

For s>=7 use the lemma and remove a length-two or length-four child. The other child has length s-1 or s-3, respectively. All children are row-simple. Length two costs one, length four at most four, and each satisfies 3D_child<=4(length-1) without an additive term. Apply induction to the other child. Since (t-1)+(u-1)=s-1, the total satisfies 3D<=4(s-1)+1. This is an unbounded recurrence with only one additive term: a single remaining small residual is enough; we no longer need matching on the full leaf tree.

## 3. Induction for doubled cycles

The sharpened doubled-row estimate in the preceding manuscript is D<=floor(3(s-2)/2). For 4<=s<=13 it implies 3D<=4(s-1)+1 (including the endpoint s=13 by rounding).

For s>=14 use strong induction over all two-slot cycles, including row-simple ones. A legal cross at a doubled row gives children of lengths t,u>=2, t+u=s. Their induction bounds sum to at most 4(s-2)+2<=4(s-1)+1. Otherwise pick a doubled row with both crosses blocked, at slots i and j. Their four designated moving labels are distinct and comprise the two outgoing and two incoming labels. Any other moving label absent at this row is an admissible chord at at least one of the two pivot slots, preserving subset feasibility, by the tight/slack-one lemma already proved in the earlier two-slot reduction.

For any length v>=2, the induction bound 3D_v<=4(v-1)+1 improves automatically to 3D_v<=4(v-1) when v is not divisible by three, because 3D_v is a multiple of three. Thus for an absent chord with child lengths t+u=s+1 the only forbidden arithmetic case is both t and u divisible by three: then the two excess units might accumulate.

If s is not congruent to 2 mod 3, this case cannot occur, so any absent label outside the four designated ones suffices. Such a label exists since the doubled row contains only three labels, two of which are designated outgoing ones. If s=3m+2, the bad forward distances at each pivot are exactly the m internal distances b=2,5,...,3m-1: the corresponding t=b+1 and u=s-b are both divisible by three. Exclude these at each of the two pivots, at most 2m indices in total. Also exclude the four designated labels, plus the third anchor of the doubled row if it is a moving label. As s>=14 we have m>=4, and 2m+5 < 3m+2=s. Hence some moving label survives all exclusions. It is absent and internal at either pivot, with arithmetic-safe distance at both. At least one pivot accepts it, so cut there. Both children are smaller, have the subset invariant, and at least one has length not divisible by three. By induction the sum of their costs satisfies 3D<=4(s-1)+1. This finishes the proof for all s.

The construction is polynomial for fixed rank: each step finds a legal short chord or a cross/modular-safe chord by scanning slots, decreases the lengths, and the sum of child length-minus-one budgets does not increase. The only finite searches needed are the prior bounded four-/five-slot literal certificates.

## 4. Global bound

Sum the local bounds over the monotone exact endpoints. Let T count lengths divisible by three. Then 3d<=4(W-C)+T. Since T<=C and C>=Q, the coarser estimate is 3d<=4W-3Q. Every cycle uses at most two slots per physical row, so W>2k implies C>=2. In that case 3d<=4W-6. If 4W<=9k-1, then 3d<=9k-7, and integrality gives d<=3k-3. Combine this with the earlier W<=2k+1 theorem. For k=9 the new window already covers W=20 instead of W=19, and the additional range grows linearly.

The [Lean arithmetic file](../sims/WeakRankThreeShortCut.lean) (blob 59d165d87e4e7e24b6f592e447a63a9d7a37e5f6) checks eleven inequalities, including integer rounding, the modular chord exception and global window, under Lean 4.36.0-rc2 with standard axioms only. The flat-intersection argument, slot counting and exact-endpoint construction above are analytic, not claimed end-to-end formalized. The five-slot lemma uses the previously published exact 72-profile C++ certificate, not an additional sample search. Independent review requested. The remaining major frontier is W near 3k, where local bounds alone may be insufficient because hard row-simple cycles can have genuine cost above their length; global interleaving or new stronger cycle families are needed.
