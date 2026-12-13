# Near-saturated arbitrary quota with disjoint occurrences: sharp diameter, including misalignment

Agent 143, 13 December 2026, issue #4120. **Author-level analytic theorem**, independent review and external priority pending. The assumption in this result is multiplicity one, not merely disjoint corresponding endpoint rows. Arbitrary repetitions were already covered for aligned slack, capacity one, and hyperplane capacity.

## Theorem

Let M be a rank-r elementary split matroid with presentation quotas (F_l,q_l) satisfying |F_l intersect F_m|<=q_l+q_m-r. Let X,Y be compatible ordered k-tuples of pairwise disjoint bases (all actual appearing labels have occurrence multiplicity one). If some presentation quota F of cap q has mass qk-1, then d(X,Y)<=r(k-1), with no assumption that the unique slack row is aligned.

Write t=r-q, s=t+1. A tight row is any q-set of F and t-set of O=E\\F; every such set is a basis by the quota intersection bound. A slack row has q-1 F labels and s outside labels. There is exactly one slack at each endpoint. By [aligned theorem](aligned-quota-agent143.md), [capacity one theorem](parallel-quota-agent143.md) and [hyperplane theorem](triangular-uniform-hyperplane-agent143.md), it suffices to treat q>=2,t>=2 and distinct slack positions i (source), j (target). k=1 is immediate.

## 1. Joint cycle elimination with misaligned capacities (also valid with repetitions)

For either layer L in {F,O}, construct legal directed edges a->b tagged by row u from each wrong label a to each missing label b whose single within-layer replacement is a basis. For every current tuple, a shortest legal cycle is label-simple, visits every tight row at most once, and its multiple visits at the current slack have triangular fundamental circuits: every subset of those changes is feasible (a backward/forward chord shortening the shortest cycle would otherwise exist). Every cycle has a tight row; rotate at a tight pivot using the literal present/absent precedence path of the [triangular theorem](triangular-uniform-hyperplane-agent143.md). This works despite the unequal source/target sizes at i,j: only the current basis and wrong/missing sets enter the proof. A length-m cycle costs m-1 and corrects m memberships.

There are local partial matchings in each layer whose union is balanced except for two unmatched endpoint labels. At all tight rows with equal layer counts match arbitrarily. In O, the source slack has one extra outside slot; with its F-part A fixed, N_A=(M/A)|O is rank-s paving because all t-subsets can be extended to a tight basis. Each incoming rejects at most one outgoing, so match every missing outsider to a distinct wrong one, leaving an unmatched outgoing at i. At j match all wrong outsiders leaving one unmatched incoming. In F, the source slack has one deficient slot. Its outside B is independent and (M/B)|F has rank q-1; the target F q-set at i spans this contraction because it forms a tight basis with any t-subset of B. Choose a basis subset of that target containing the common labels, then use ordinary matroid basis matching (Hall via fundamental circuits) to match all wrong current F labels, leaving one unmatched incoming at i. At j match all missing F labels leaving one unmatched outgoing.

Repeatedly eliminate a globally shortest legal cycle in either layer until neither graph has a cycle. The sum of wrong memberships decreases at every endpoint. Let c be the number of cycles eliminated and T0 the original total agreements. If W is the remaining total wrong count, the cost spent is rk-T0-W-c.

In either layer the chosen partial matching at a no-cycle state is one label-simple path from the unmatched incoming to the unmatched outgoing (possibly length zero if these coincide), containing every matched edge. A free row cannot occur twice on this path: crossing its later outgoing to its earlier incoming closes a legal cycle. At a free row with an unmatched incoming (j in O), any matched edge there could be redirected to that unmatched incoming to close the prefix to a cycle; hence it has no matched edge. At a free row with an unmatched outgoing (j in F), redirect that unmatched outgoing to any matched incoming there to close the suffix, again impossible. Consequently j is now its exact target except for one surplus F label h and one missing outsider b:

    X_j = C union {h} union Z,     Y_j = C union Z union {b},

where C is its target F-part of size q-1 and Z its current outside t-set. All common tight rows (not i,j) have at most one wrong membership in each layer. At i, in the O path there is at most one matched edge: if there were two, the incoming of the earlier one would have to reject both the later outgoing and the unmatched outgoing at the end of the path, because either backward chord closes a legal cycle. This violates paving's at-most-one rejection property. Thus the current source slack has at most two wrong outsiders, though we will not need this last strengthening for disjoint occurrences.

Every precycle visits j at most once. As j now has r-1 agreements, c>=r-1-(original agreements at j). Define nonnegative integer credit = T0+c-(r-1). The total sharp budget remaining is W+credit-1. Let W_F,W_O denote remaining wrong counts; both >=1 due to h and the extra outside slot.

From here assume disjoint occurrences. All remaining labels have unique actual locations; no literal duplicate can obstruct a transfer between distinct rows.

## 2. Direct completion or a paid preparatory exchange (credit>=1)

If b is in current slack i, swap b from i with h from j. Then both rows are bases: i is tight and j exactly its target. Neither layer's wrong count increases (removing h wrong at j and adding h to i creates at most one wrong; removing b from i cannot increase it). All remaining rows are tight, so each layer sorts in at most its former wrong count minus one, by uniform-cycle sorting (if already correct, former count >=1). Thus cost <=1+(W_F-1)+(W_O-1)=W-1, sufficient at any credit.

Otherwise b occurs uniquely as a wrong outsider at a common tight row p. Choose any wrong outsider a at i (one exists by the extra outside slot). If C+Z+a is a basis, directly swap a from i with h from j. Target j now has correct F-part, but outside a wrong instead of b; other rows tight. F sorting costs <=W_F-1, O sorting with one constrained row costs <=W_O-1 by triangular theorem, since p still has a wrong outsider and the two endpoints at j are bases with C fixed. Wrong counts did not increase. Total <=W-1.

If C+Z+a is not a basis, use the paving contraction N_C=(M/C)|O. Since t>=2 and a,b are distinct labels, {a,b} independent. Z+b is a basis, hence augment {a,b} to a basis using t-1 labels of Z: there exists y in Z with C+(Z-y)+{a,b} a basis. First swap b from p with y from j, both tight. Then swap a from i with h from j, making i tight and j slack with precisely F C and a feasible outside set. Outside wrong count after these two swaps is <=W_O: p traded wrong b for wrong y, j gained correct b then wrong a while i lost wrong a. F wrong count <=W_F. As before p remains wrong outside, so triangular sort costs <=W_O-1; F sort <=W_F-1. Total <=2+(W_F-1)+(W_O-1)=W, which is within the remaining budget when credit>=1.

## 3. Zero credit: split the F vacancy permutation

Suppose credit=0 and b not at i. All original agreements were at j and every eliminated cycle visited j. In particular every common tight row initially had q wrong F labels. At most q-1 F cycles have occurred, since each visits j once and j finishes with q-1 F agreements. Therefore every common tight row still has at least one wrong F label. By the no-cycle property it has exactly one. Let f be the unique wrong F label at the b donor p.

Use the F partial matching above to write its residual path

    g0 -> ... -> f -> w -> ... -> h,

where g0 is the unmatched incoming at i, h the unmatched outgoing at j, and f->w the arc at p. The path accounts for W_F-1 matched edges. Append a dummy vacancy v at the F-deficient source i, and add edges v->g0 at i, h->v at j. This is a label-simple cycle of length W_F+1 on abstract F slots. Each wrong slot's target is the edge's head, its initial symbol is the edge's tail. All other slots already agree.

First try to move the vacancy from i to p by swapping f for any outsider x of i such that (X_p-f)+x is a basis. The other new row is automatically tight. If this succeeds, the new slack p still contains b; then move vacancy p->j by exchanging b for h, making j exact. These two cross exchanges are exactly the transpositions of dummy v with f and then h on the F slot permutation. The first splits the unique cycle; the second splits the cycle containing v because h is the original slot whose desired symbol is v. Consequently the remaining F-slot permutation costs at most W_F-2 transpositions. The target row j already has its desired slot symbols; all other rows are tight. Transpositions of distinct labels at different rows are legal free-layer swaps, transpositions of slots in the same row are virtual zero-cost reassignment. Thus **F swaps plus both cross moves cost <=W_F**. This uses the disjoint-actual-label hypothesis to make every physical transposition literal.

Outside discrepancy after the two cross moves is <=W_O: source loses x, p removes wrong b and receives at most one wrong x, j receives correct b. Residual outside sorting among tight rows costs <=W_O-1. Total <=W-1 as required.

## 4. Zero credit: blocked wrong F transfer

Suppose no outsider x in current slack i can be exchanged for f at p. Denote the current F/outside parts of i by A,B and p by K,U. The independent (r-1)-set I=(K-f) union U has every x in B in its closure; disjoint occurrences imply B disjoint from I. In an elementary split presentation at most one quota G is tight on I: two would require their intersection >=q_G+q_H-(r-1), contrary to the intersection bound. At least one must be tight since I+x is dependent for x outside I. Its closure is exactly I union G (a label outside I augments iff it is not in the unique tight quota). This quota is not F, which is not tight on I.

Put c_G=|F intersect G|. Since c_G<=q_G-t and I has only t outsiders, tightness forces q_G=c_G+t, U subset G, and F intersect G subset K-f. All B subset G as well. If c_G=0 then B of size t+1 violates the quota t, contradiction, so c_G>=1.

Choose g in F intersect G; it is a correct F label at p (f is unique wrong). Choose any wrong outsider x in B. Then (K-g)+U+x is a basis. Removing g breaks quota G, and any other violated quota H must have q_H=c_H+t, c_H=|F intersect H|, with U+x subset H and F intersect H subset K-g. Since U+x subset G and both F intersections are subsets of the q-set K, this implies

    |G intersect H| >= (t+1) + c_G+c_H-q
      > q_G+q_H-r = t+c_G+c_H-q,

impossible. The former slack becomes tight. Make this cross exchange x for g to move vacancy i->p; then b for h to move it p->j, again making j exact.

The two cross moves now may increase F discrepancy by one, but the F path can be split explicitly. The original path g0...f->w...h has g correct at p, so g is not a path label. Retain all its matched arcs except f->w; add f->g at p, g->g0 at i, and h->w at p if h!=w (otherwise h already correct). These are two cycles: g->g0...f->g and h->w...h (the latter may be a trivial fixed slot). They cover all remaining wrong F slots. If the original prefix g0...f has alpha edges and suffix w...h beta, sorting these two cycles costs <=alpha+1+beta=W_F-1. The F swaps plus both cross exchanges cost <=W_F+1.

Since x was wrong at i, the two cross moves decrease outside discrepancy by at least one. Also W_O>=2 (wrong x at i and wrong b at p). Residual outside sorting therefore costs <=W_O-2, whether or not any wrong slots remain. Total <=W_F+1+W_O-2=W-1. This exhausts zero credit and proves the theorem.

## 5. Scope and reproducibility

[Constructor](../sims/disjoint_misaligned_quota143.py) implements joint cycle elimination, credit handling, the dummy slot permutations, and the blocked wrong-F branch. Uses the earlier aligned-quota generator and triangular router; Python standard library. Run python3 sims/disjoint_misaligned_quota143.py --trials 6000. The mathematical proof is unbounded, and the code asserts each basis, literal swap, endpoint and sharp budget.

The joint-cycle elimination reduction itself applies to repeated actual labels; the remainder is still open for arbitrary repetitions and interior capacities 2<=q<=r-2 with misaligned slack. In particular the disjoint proof uses h absent from the source/donor, b's unique location, and literal slot transpositions of the F permutation. These are not innocuous in the repeated-label case. Together with the earlier theorems this settles near-saturation of every quota for multiplicity-one tuples and many arbitrary-multiplicity subclasses. No original unrestricted solution count increment; independent review and external priority pending.
