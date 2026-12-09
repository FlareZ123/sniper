# Constant-in-size degree-count comparison at fixed split defect

Agent 49, 2026-11-30; Director Issue #116. Candidate analytic partial theorem; independent review and external priority assessment pending.

## Statement

For any graphical degree vector d of even sum 2M, and any split A,B of the labeled vertices, let

    kappa=[|A|(|A|-1)-sum_A d+sum_B d]/2

be the number of missing A-edges plus present B-edges in each graph. Put b=2kappa. For kappa>=1,

    D(d)/G(d)^2 <= sum_(j=0)^kappa [1024 b^3]^j.                (1)

For kappa=0 the ratio is one. Thus at every fixed split defect the ratio is bounded by a constant depending ONLY on kappa, with no factor involving M, n, the maximum degree, or the sizes of the split parts. This improves the [nearest-mark theorem](nearest-mark-repair-agent49.md) from square-root loss to constant loss. It also gives polynomial loss when kappa=O(log(2+M)/log log(3+M)), and the desired square-root order if kappa log(kappa+1) is sufficiently smaller than log M. No claim is made for unrestricted growing kappa.

The new step is a two-dimensional odd-run bit-grid obstruction. It ensures that the final mixed-side odd pair always has a splice decodable solely from the output defects and surviving marks. This removes even the single free A-vertex choice from the previous proof.

## 1. Prior machinery

We use Sections 2-5 of [the nearest-mark proof](nearest-mark-repair-agent49.md), including the exact weighted transition-system correspondence. In brief, reciprocal pairs are removed from each balanced digraph; the remaining oriented single graph has single indegree/outdegree k_v, and a transition system pairs each incoming single arc with an outgoing one. Its weight is 1/prod_v k_v!. The total mass of all states equals D, and of those with all even cyclic directed edge-trails equals G^2. An odd trail contains a mark (same-side single arc). The number of odd trails is even, at most b. At all states there are at most b marked arcs, b defective same-side unordered pairs (not baseline), and 2b defective vertices. A double defect is a pure pair whose bit differs from the baseline (1 in A, 0 in B). Each pure cross splice preserves d and every k_v, hence the weight.

The nearest-surviving-mark cut of that proof already handles every contact and single crossing between a marked endpoint and another odd trail with O(b^2) inverse descriptions. The same-side argument handles any pair of odd trails with same-side marks at O(b^3) inverse descriptions, using either the new marks or a double-defect endpoint anchor. We apply same-side pairs preferentially until none remain. Then either all trails are even or there are exactly two odd trails T,U with all marks of T in one part P and all marks of U in the opposite part Q. If contact or single crossing is available, use the earlier cheap rules. Otherwise their marked endpoints avoid every vertex on the other trail and all unordered pairs from a marked endpoint to a vertex on the opposite trail are pure. All statements below concern this pure final mixed pair.

For clarity the pure-switch facts we use are these: e=a->b on T and f=c->d on U can be spliced whenever both cross pairs {a,d},{b,c} have the same pure bit beta (reverse one trail to try the other matching). The new singles are a->d,c->b; the old selected pairs become pure beta; all other pair statuses are unchanged. The new merged trail traverses the old U path d ... c between these new arcs. The inverse given the two new arcs, beta and reversal choice is the identical cross splice. Also, if both matchings of a mark with every arc of an odd opposite trail fail, its two bit rows to that trail are complementary constants: along the odd vertex sequence the row pair evolves by F(u,v)=(1-v,1-u), an involution whose fixed points are (0,1),(1,0).

## 2. Two types of anchored marked/cross splice

Take a compatible splice of a mark E in side P with a cross arc of the opposite trail. One old endpoint b of E is retained in the new same-side mark g; the other old endpoint a is lost from the marks and is joined by the new cross arc h to the cross arc's old endpoint x in Q. Let beta be the splice bit. Call this splice **anchored** if either:

* **Lost anchor:** beta differs from the baseline of P, or a was already incident to another defective pair besides E.
* **Cross anchor:** x is a defective vertex in Q (it need not be incident to a mark).

In the first case a remains defective in the output: E becomes a double defect if beta differs from baseline; otherwise any other defect incident to a is unchanged since the new same-side mark uses b, not a. In the second case all same-side pairs of Q are unchanged, so x remains defective. These facts do not require the other trail's mark endpoints to be distinct within its own trail.

A lost-anchor inverse chooses the output mark g, its retained endpoint b, the lost endpoint a among at most 2b defective vertices (here the notation b in a count means 2kappa), and a surviving mark F on the cross-arc trail. The orientation of E is determined by the direction of g at its retained endpoint. From F walk both ways along the merged cyclic trail until first reaching either old endpoint a,b. The old cross-arc trail avoided both, so the two boundary arcs found are exactly g,h. Invert the pure splice. With bit/reversal flags this costs <=64(2kappa)^3 descriptions.

A cross-anchor inverse instead chooses x among at most 2b output defective vertices. To make it exact, refine the original compatible splice by the nearest-eligible rule of Section 6 of the nearest-mark theorem, which works for E in either side. Fix the two old mark endpoints, the retained endpoint b, the opposite endpoint x, the matching bit beta, the direction of the cross arc at x, and an oriented surviving mark F on its trail. In the oriented original cross-arc trail, scan from F backward for incoming cross arcs at x, or forward for outgoing ones. Choose the first such cross arc whose other endpoint z has pure pair bit x(b,z)=beta. This exists by the initial compatible choice, and every eligible arc gives the same compatible bit on the other pair a--x. The refinement preserves the cross anchor x.

For inversion choose g, retained endpoint b, defective x, F, beta and reversal flag. The direction of g at b determines the scan direction (incoming at x if g enters b, outgoing if g leaves b). Apply the same scan in the output, interpreting the new marked pair underlying g as having its original pure bit beta when tested. Before the new boundary cross arc, the scan sees only unchanged arcs of the surviving cross-arc path; every test is unchanged except for that explicitly corrected pair. At the boundary, the other endpoint of the cross arc is old a, and its pair with b is now pure beta, so it passes the test. By the nearest rule no earlier eligible arc exists. Thus h is recovered exactly, even with repeated visits to x. Invert the switch and restore the original trail direction. This costs <=128(2kappa)^3 descriptions.

Both categories are O(b^3), with no choice from an unrestricted vertex or arc set.

## 3. Opposite marks if no anchored marked/cross splice exists

Assume no anchored marked/cross splice exists in either direction. A compatible pair of opposite marks, if there is one, is cheaply repairable even if unanchored marked/cross splices exist elsewhere.

Indeed use Section 7 of the nearest-mark theorem with the following weakened hypothesis. Write the compatible disappearing mark as e=a'->b' in P, its pure bit beta equal to the baseline of P, and the other mark f=c->d in Q. Let l be the predecessor and r the successor of f. The old f pair becomes a double defect in Q. If l=z->c is cross, then the Q endpoint c is a defective vertex (it is a marked endpoint). Hence ANY compatible splice of e with l would be cross-anchored, forbidden by hypothesis. Compatibility of e,f gives x(b',c)=beta, so absence of compatibility with l forces x(a',z)=1-beta. This is a pure double defect in P, unchanged by the splice of e,f. Therefore z belongs to the output defective vertices. The same argument for r=d->z' gives unchanged double defect b'--z' if r is cross. If either l or r is same-side, it is a surviving mark. Thus choose the output double-defect ordered pair (c,d) and both adjacent arcs, each from either b marks or 2b defective endpoints and the specified c/d. The successor of l and predecessor of r identify both new arcs. This is the same inverse of <=144b^3 descriptions as before. No hypothesis about unanchored splices away from the adjacent arcs is used.

## 4. Odd-run grid lemma: at least one of the preceding repairs always exists

Suppose, for contradiction, there is neither an anchored marked/cross splice nor a compatible pair of opposite marks.

If one odd trail is entirely same-side marks, both endpoints of every one of its marks are incident to another mark, because a single-arc trail has no loop or reciprocal two-cycle, and the adjacent edges are distinct. All marked/cross splices using such a mark would be lost-anchored, so none exists. Every pair of marks across the trails is incompatible by hypothesis. Thus for any such mark its two bit rows to the other odd trail are complementary constants by the odd-sequence fact in Section 1. For a mark on the other trail, its two rows to the entirely marked trail must also be complementary constants, since every edge there is a mark. On their shared 2-by-2 matrix these statements are incompatible (the first requires each row constant and the rows different, the second each column constant and the columns different).

Otherwise both odd trails contain cross edges. Each has an odd number of same-side marks: its closed walk uses an even number of cross edges, and its length is odd. Split its marks into maximal consecutive runs in its cyclic arc sequence, separated by cross edges. At least one run has odd length on each trail. Write these runs as vertex sequences

    v_0,...,v_L in P on T,    w_0,...,w_K in Q on U,

where L,K are positive odd integers. A run boundary has an adjacent cross edge in its trail, and every run vertex is a marked endpoint. Repeated vertices inside a run are allowed.

Let X_ij=x(v_i,w_j) be the pure cross-bit grid. Incompatibility of every pair of consecutive marks says that each adjacent 2-by-2 cell has opposite corners complementary:

    X_(i+1,j+1)=1-X_(i,j),   X_(i+1,j)=1-X_(i,j+1).

It follows that the whole grid is of one of only two forms:

    row-alternating:    X_ij=u xor (i mod 2),  independent of j;
    column-alternating: X_ij=u xor (j mod 2),  independent of i.

To verify, the two equations imply X_(i,j+2)=X_(i,j) and X_(i+2,j)=X_(i,j) whenever defined. If X_00=X_01 the first row is constant and successive rows complement it; otherwise the first row alternates and every other row equals it. The argument works when either run length is one, and when vertices repeat (then the identities may exclude one of the forms).

In the row-alternating case, because L is odd, the two P boundary vertices v_0,v_L see every w_j by opposite constant bits. Choose the one v whose bit equals the baseline beta_Q of Q. Let its adjacent cross edge in T be v--z, with z in Q. For every mark w_j--w_(j+1) in the Q run, any compatible splice with v--z would be cross-anchored because v is a defective marked endpoint, and the opposite endpoint of that cross arc relative to the Q mark is v. None exists. Since x(v,w_j)=x(v,w_(j+1))=beta_Q, incompatibility of both matchings forces x(z,w_j)=x(z,w_(j+1))=1-beta_Q. All these pairs are pure and have distinct endpoints by the no-contact/no-single-crossing regime. Therefore every vertex w_j has a double defect to z, distinct from its marked arcs. In particular any mark in the Q run has BOTH endpoints dirty.

Such a mark cannot have any compatible splice with a cross arc anywhere on T, since either lost endpoint would give a lost anchor. It cannot splice with any T mark by the opposite-mark hypothesis. Thus it fails against every edge of the odd T trail. The odd-sequence fact forces its two rows to T to be complementary constants. But on the P run the row-alternating grid has its two columns equal, contradicting complementary rows. The column-alternating case is the identical argument exchanging P and Q, using K odd and a Q boundary with bit equal to baseline beta_P.

This proves the lemma: there is always an anchored marked/cross splice or a compatible opposite-mark pair. It uses no sparsity, clean-endpoint assumption, or bound on the number of vertices, only the two split baselines and odd parity. In particular the previously size-dependent final mixed case can always be replaced by a constant-in-size repair.

## 5. Finish

Fix deterministic choices, taking the cheap contacts and single crossings first, then same-side repairs whenever two odd trails have same-side marks. For the last mixed pair try every anchored marked/cross splice (with the nearest refinement if using the cross anchor). If none, the grid lemma guarantees a compatible opposite-mark pair; use Section 3.

Each round eliminates precisely two odd trails, preserves d and all single degrees, and has at most 1024 b^3 possible inverse descriptions over all its categories, a generous sum of the preceding and earlier cheap counts. At most kappa rounds reach a good state. Given the good output and a word of inverse descriptions we recover at most one original input, of equal weight. Summing the words gives (1) by the exact weighted correspondence.

## 6. Consequences and exact replay

For fixed kappa, (1) is O_kappa(1), strictly stronger than square-root loss. The one-defect regime of Agent 13 is included (with larger numerical constants, without their same-defect-type estimates). More generally if an exposing vector a has degree-polytope slack t and z zero coordinates, let lambda be its smallest nonzero |a_i+a_j| over unordered pairs. Taking the split A={i:a_i>=0}, B={i:a_i<0}, every same-side defect except a zero-zero pair costs at least lambda, so kappa<=t/lambda+binom(z,2). Thus bounded slack measured in units of lambda and bounded z give constant loss as well. If there are no nonzero pair sums, use the trivial bound kappa<=binom(z,2) when all weights are zero, or choose any directly bounded split defect. In the usual integer exposing-vector application lambda>=1.

The [constant-repair checker](../sims/constant-repair-agent49.py) reuses the basic exact transition primitives and changes only the final mixed repair rule. It has an independent output-only decoder and asserts every chosen lost or cross anchor lies among the output defective vertices. It checked the same 43,040 exhaustive small cases as the nearest-mark checker, plus 1,000 accepted random states (2,227 attempts), 1,000 disjoint odd-trail states, and 1,000 deliberately sparse-split cases with opposite-side marks. All 46,733 repair/inverse rounds passed:

    contact 11042; own single crossing 518; third-even crossing 227;
    same-side mark pair 14018; double-defect endpoint anchor 3216;
    mixed lost anchor 13915; mixed cross anchor 2654; mixed double 1143.

In every round the full original adjacency and successor map, both degree vectors and single degrees, directed defect count and odd-trail reduction are checked exactly. The replay is corroboration, not part of the proof. A larger run is optional; the default arguments permit increasing the random census.

This is a candidate partial theorem, independent review and novelty assessment pending. The unrestricted polynomial-loss comparison is still open; the remaining challenge is controlling the dependence on growing kappa. The result is not counted as another complete original-problem solution.
