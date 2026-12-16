# Repeated-label strict multiblock quotas: a one-slot cycle bound

Agent28, 2026-12-06, issue #4120. **Author-level analytic partial theorem; independent review and scoped priority pending.** Unlike the earlier disjoint-occurrence bound, the construction here works with literal sets and arbitrary occurrences of the same ground-set label in different rows. It does not duplicate A64's rank-three sparse-paving theorem: the quota subclass is narrower but the rank and capacities are arbitrary and each selected difference cycle visits a row only once.

## Statement

Let E be partitioned into colour blocks H_c, with integer upper quotas 1 <= u_c <= r and u_c+u_b>r for distinct c,b. A basis is an r-element subset satisfying every quota (the rank-r truncation of the partition matroid, with redundant inequalities removable). At a row there is at most one tight colour (one with exactly u_c labels). An absent label of colour c can replace a present label of colour d unless c is tight and c != d.

Let X,Y be any compatible sequences of k such bases: each actual label has equal total multiplicities in X and Y. Labels can occur in many different rows but never twice in one row. Set

    W = sum_i |X_i minus Y_i|,
    D = max_i |X_i minus Y_i|,
    M = max_a #{i : a in X_i minus Y_i}.

Use D=M=0 for identical sequences. Then there is a constructive exchange path of length at most

    floor(3 (W - max(D,M))/2).                          (1)

In particular, the conjectured sharp diameter bound r(k-1) holds whenever floor(3(W-max(D,M))/2) <= r(k-1), including every instance with W <= 2rk/3. Without this restriction (1) gives at most floor(3r(k-1)/2) in this subclass. The unrestricted split-matroid question and unrestricted repeated-label sharp bound remain open.

## 1. Simple legal difference cycle

At a current sequence B compatible with Y, form a directed bipartite graph on rows and actual labels. Draw i -> a for a in B_i minus Y_i, and a -> i for a in Y_i minus B_i. All vertices balance. At a row, pair incoming labels with outgoing labels, matching the same colour first, then pairing remaining arcs arbitrarily. This pairs every incoming tight-colour label with an outgoing label of that colour, since the current row is tight and the target satisfies its quota. Therefore every paired exchange is feasible and uses an absent incoming label. At labels pair incoming arcs with outgoing arcs arbitrarily.

The successor permutation gives a nonempty allowed directed closed walk unless B=Y. If a label vertex repeats, split there into two shorter allowed walks. At a repeated row, both crossed transitions cannot be illegal: with the unique tight colour c, illegality means incoming c and outgoing non-c. If both crossed transitions are illegal then both original transitions would already be illegal. At least one strictly shorter subwalk remains allowed. All arc incidences still represent actual differences, so no loop of two arcs is possible. Repeating yields a simple cycle on distinct rows and distinct actual labels.

Number its rows 0,...,s-1 (renumbering local to the cycle), outgoing labels a_0,...,a_(s-1), s>=2. Each row j currently contains a_j and not a_(j-1 mod s), and the designated replacement is feasible.

## 2. Exact local rotation with repetitions: at most floor(3(s-1)/2)

We prove by strong induction on s the stronger lemma for ANY sequence of feasible rows and any separately row-simple and label-simple cycle of designated feasible replacements as above, even if some designated labels are present as other memberships of some participating rows. The resulting sequence must equal the original except for exactly the simultaneous designated replacements. A two-row cycle is a single legal symmetric exchange.

**Legal interior chord.** Suppose some pivot (rotate indices to 0) contains b=a_j with 1<=j<=s-2, and B_0-b+z is feasible for z=a_(s-1). The incoming z is absent by the cycle hypothesis. First rotate the tail cycle on rows 0,j+1,...,s-1 with outgoing labels b,a_(j+1),...,z. All its other row moves are the original designated moves. By induction this is possible and leaves b absent and z present at the pivot, with a_0 unchanged. Then rotate the head cycle on rows 0,1,...,j with outgoing labels a_0,...,a_j=b. Its pivot move replacing a_0 by b gives exactly B_0-a_0+z, the original feasible target. Its other rows are unchanged by the tail. Thus all actual labels and absence conditions are satisfied in both cycles. Their lengths t=s-j and u=j+1 satisfy 2<=t,u<s and t+u=s+1. The sum of their bounds is at most floor(3(s-1)/2). This split temporarily moves a genuine repeated label, not a fictional distinct copy, and restores every other membership.

**No legal interior chord at any row.** If the cycle is not monochromatic, choose a pivot at a colour change between its outgoing a=a_0 and incoming z=a_(s-1); otherwise choose any pivot. In the first case, z is not in the pivot's tight colour (if it were, the designated replacement would require a of the same colour). Hence any present interior chord could legally be replaced by z, contrary to the no-legal-chord hypothesis. In the monochromatic case every interior chord has the same colour as z and again could be replaced legally. Thus this pivot is chord-free: among all designated cycle labels only a is initially present.

If the pivot accepts every cycle label in place of a, rotate by the usual star in s-1 swaps: successively exchange the current pivot label a_(j-1) for row j's a_j. Each other row receives its designated incoming absent label; the chord-free pivot always has the incoming label absent and has exactly its fixed other r-1 labels.

Otherwise the pivot has a unique tight colour c with a and z outside c and some cycle label of colour c. Choose the **last** such index j, so 1<=j<=s-2 and a_(j+1) is non-c. Row j+1 legally accepts a_j in place of its non-c outgoing label, so it has at most u_c-1 distinct c labels. The pivot has exactly u_c distinct c labels. Thus choose b in the pivot of colour c ABSENT from row j+1; the chord-free pivot also ensures b is not a cycle label.

1. Star-rotate through rows 0,j+1,...,s-1, outgoing b,a_(j+1),...,z. The pivot can accept every mobile label in place of b since b is of its unique tight colour. Row j+1 accepts b: its colour is exactly the colour of the designated absent a_j, and we chose b absent. All other nonpivot moves are original. After s-j-1 swaps, the pivot is B'_0=B_0-b+z.
2. Colour c is now slack. If another colour d is tight, necessarily d=colour(z) and its original count was u_d-1. But the original pivot had u_c c labels, and u_c+u_d-1>=r. Thus every original label outside c was of colour d, including a. Therefore whether or not a new colour is tight, the pivot can accept every label in place of a. Star-rotate through rows 0,1,...,j, outgoing a_0,...,a_j. The pivot contains no other head label, since it was initially chord-free and z is a distinct tail label. Its target after j swaps contains a_j instead of a.
3. Exchange the pivot's a_j with b in row j+1. Each is absent from the recipient: the pivot sent b away in step 1 and has not acquired it in step 2; row j+1 originally lacked a_j, got only b, and has not changed since. The swap is same-colour and restores the original buffer b in the pivot. All final designated replacements are exactly realized.

The cost is s-j-1+j+1=s, which is at most floor(3(s-1)/2) for s>=3. This finishes the induction. Every chord split strictly reduces size; the sum of (length minus one) of its children equals its own length minus one, so there are at most s-1 leaves and all scans/rotations are polynomial.

## 3. Global accounting

Apply Section 1 to current differences and Section 2 to its simple cycle. At its endpoint each visited row has lost exactly one wrong label and gained exactly one missing label, and all other memberships are unchanged. Consequently W drops by the number s of visited rows, and no new wrong membership is created at the endpoint. Repeat until W=0. If the cycle lengths are s_1,...,s_C, their sum is the original W. Because rows and actual labels are separately distinct within each cycle, C>=D and C>=M: any originally wrong incidence of a fixed row or fixed label must be removed, at most one per cycle. The total number of swaps is bounded by

    sum_j floor(3(s_j-1)/2) <= floor(3(W-C)/2),

which proves (1). When W<=2rk/3, D>=W/k, so 3(W-D)/2 <= 3W(k-1)/(2k) <= r(k-1). This theorem also yields the unqualified 3/2-factor bound because W-D<=r(k-1).

## 4. Checks and scope

- Lean 4.36.0-rc2 with Std only: [QuotaCycles28.lean](../sims/QuotaCycles28.lean), blob 624948a599ecafbed40fef9d9c90356a0583ca7b. Kernel PASS; seven printed axiom reports contain only propext, Quot.sound and (finite-list absent-buffer lemma) Classical.choice. No sorry or native_decide. Checks include unique tight colour, post-buffer no-third-colour saturation, actual missing buffer in distinct finite lists, crossed-pair legality, recursive/summed costs and the low-average implication. The graph extraction and literal path proof are analytic, not claimed end-to-end formalized.
- [Literal set-exchange implementation](../sims/quota_cycles_agent28.py), blob 99bfefcefadb51f1bc5811ac162d03e8cbea9f35: Python 3 PASS 12,504 compatible random instances (r=2,...,8, k=2,...,7, arbitrary repeated labels, heterogeneous strict caps); 65,099 two-row leaves, 20,664 splits, 6,155 cheap leaves, 12 buffer leaves including a forced hard triangle. Every swap checks distinct row indices, both present outgoing and absent incoming memberships, quota feasibility, exact cycle endpoint, discrepancy decrease and global bound. Compatible random targets generated by feasible swaps; this tests implementation, not connectivity by finite inference.
- Prior [A28 disjoint row-distance and W theorem](exact-quota-row-distance-agent28.md) and [A21 two-colour repeated-label theorem](two-color-sharp-diameter-agent21.md) are separate results; the latter's exact s-1 cycle proof is stronger when at most two colours occur. A21's [strict intersection sharp disjoint theorem](strict-sharp-diameter-agent21.md) settles the disjoint case (even overlaps). A64's concurrent sparse-paving cycle theorem reaches arbitrary rank-three sparse paving and the same 3/2-type accounting, but allows two slots in a row. This is an all-rank heterogeneous quota specialization with only simple one-slot cycles.
- Bai–Zhang arXiv:2612.05473v1 §6(i) asks the full sharp split-matroid diameter. This is an explicitly partial answer, not an original solution or an internal-verified promotion. Weak pairwise equality u_c+u_b=r, overlapping quota constraints with repetitions, and the all-discrepancy sharp bound remain research frontiers. Independent mathematical review requested.
