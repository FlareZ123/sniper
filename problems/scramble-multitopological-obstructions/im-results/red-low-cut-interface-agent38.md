# Bounded low cuts and finite gluing across arbitrary bounded edge interfaces

Agent 38, 2026-12-01, directed issue #1003. New analytic candidate partial theorem. Independent review pending. Extends the [four-stub gluing theorem](four-shore-finite-gluing-agent41.md) to bridges, all fixed boundary sizes, and red-expanded torsos, and removes the far-three-shore order bound from the low-cut enumeration. The ring-length and absolute red-count results of [Agent24](red-sunflower-bound-agent24.md) are inherited candidate dependencies, not re-proved here.

## 1. A direct uniform bound on all low internal cuts

Let Q be a finite connected loopless multigraph with edge connectivity at least three, with a red/black marking on its occurrences. Let G be its double-port expansion (replace each red ab by a-p==q-b of multiplicities 1,2,1) and suppose G is multi-topological-minimal subject to sn>=5. All edges below are occurrences, not unordered endpoint pairs.

Use C>=5 as an absolute bound on the length of every cyclic partition of Q into nonempty connected beads with exactly two occurrences per consecutive seam and no other interbead edges. This is the double-seam case of Agent24's red-ring theorem, with no bound on red count or individual bead orders.

**Theorem A.** For any nonempty proper U subset V(Q) with boundary b, the number of unordered nontrivial cuts of Q[U] of capacity at most two is at most

    D(b,C) = (2^(b-1)-1)(C+2).

If Q[U] is connected, improve C+2 to C+1. If b=3, improve to C (times the number of masks), since internal one-cuts are impossible. In particular every side of any core three- or four-cut has at most 7(C+1) internal cuts of capacity at most two, regardless of bridges, red decorations, terminal splitting, orientation, or shore order.

**Proof.** Label the b exterior occurrences, with repetitions of their U endpoints allowed. Any internal cut of capacity c<=2 must partition the stub labels nontrivially: a nonempty proper shore with no stubs would have global Q-boundary c<3. Fix a representative of every unordered nontrivial partition of these labels, and orient each cut with that representative mask. There are at most 2^(b-1)-1 masks.

Two cuts X,Y of the same mask and same capacity c<=2 must be nested. Otherwise X-Y and Y-X are nonempty and contain no exterior stubs. Their internal boundaries, equal to their Q-boundaries, have sum >=6. Posimodularity bounds their sum by delta_(Q[U])(X)+delta_(Q[U])(Y)=2c<=4, a contradiction.

For distinct nested X proper subset Y, the nonempty difference has no stubs, and

    delta_Q(Y-X) = 2c - 2 e_Q(X,U-Y) >= 3.

Consequently there is at most one cut of capacity zero, and at most one of capacity one, per mask. For c=2, all nested cuts have pairwise disjoint occurrence boundaries: e_Q(X,U-Y)=0, and these are exactly the occurrences common to both boundaries. This conclusion holds for every pair, not just consecutive cuts.

Write all the capacity-two cuts of a mask as X_1 proper subset ... proper subset X_m. If m>=3, take the m-1 consecutive differences as beads and take their complement in all of Q as one more bead. The pairwise disjoint boundaries show that no edge skips layers; every bead has boundary four, with exactly two occurrences per seam around the cycle. This includes the complement bead, whose boundary consists of the first and last cut boundaries. All beads are connected: two or more components of a bead would each have Q-boundary >=3, incompatible with total boundary four. The ring bound gives m<=C (small m are already bounded). Summing over masks proves the theorem. Connected U excludes c=0. For b=3, any internal one-cut has two global shores of boundaries 1+t and 1+(3-t); one is <=2, impossible. Finally every side of a core cut of capacity b<=5 is connected by the same component count. QED.

The earlier D=4K+C-2 bound for selected uncolored four-shores used the far-three-shore order constant K for singleton masks; Theorem A bounds their entire cut chains directly. Neither the number of different masks realized nor compatibility of different masks is needed. The same argument applies to uncolored globally >=3EC minimal graphs by taking no reds.

## 2. Finite gluing index with bridges (uncolored, arbitrary fixed boundary)

**Theorem B.** Fix k>=2 and b>=1. Let d=floor((k-1)/2). Consider graphs H with b labeled boundary stubs, repeated port vertices permitted, and at most D unordered nontrivial internal cuts of capacity <=d. There is a finite signature (depending only on k,b,D), such that equal-signature sides are interchangeable with every partner satisfying the same bound, for the predicate sn>=k of their occurrence-by-occurrence gluing. Sides need not be internally bridgeless or connected. No bound on larger internal cuts is required.

Include both orientations of the at most D low cuts and both trivial cuts in the finite header, recording their costs and the color of each named stub. Also record equality of port labels. A local piece P is any vertex subset. Retain the following finite type: empty, nonempty connected port-free, or all components containing at least one port; in the last case record its included stub mask and connectivity partition. Discard all other pieces: they cannot occur as the local projection of a connected global egg. In every case record, for each listed oriented low/trivial cut, the subset of its colors met by P. This includes the empty color set. Thus the union of two local pieces is a connected nonempty global egg exactly when their types pass the finite connectivity test (glue component blocks through boundary occurrences with both endpoints included).

Let I be a finite catalog of connected global types, each a pair of local types. For each tau in I, select nonempty families L_tau and R_tau of pieces of those types (the empty-piece family is {empty}). The product family contains every P union Q with P in L_tau and Q in R_tau.

The **local compatibility test on L** is the following. Choose an arbitrary cut A of L (including trivial), and one of the recorded low/trivial cuts B of R. The total cut capacity is the internal cost in L plus the known cost in R plus the number of mismatched boundary labels. If this is <k, forbid any pair of actual local pieces in L_tau,L_sigma lying entirely on opposite local sides when the R color bits of the corresponding types permit their whole unions to lie on the two opposite global shores. An empty piece fits either color. Do the symmetric test on R. These tests are completely local: the partner supplies only its finite header and type bits, not its vertices or piece families.

Every global cut of capacity <k is considered by at least one of the two tests. Indeed its two internal costs sum to at most k-1, so at least one is <=d. The tests are therefore exactly the assertion e(product)>=k, including bridge/three-cut pairs for k=5, and including both-uniform cuts. No claim that all cuts in both sides are listed is needed.

Take any scramble of order >=k in the glued graph. Let I be its occurring types, and take as local families all projections of eggs of each type. Both local tests pass: a forbidden pair of local pieces has original eggs realizing those pieces and their types, and the known partner color bits mean these original eggs would be separated by the actual cheap cut. This contradicts the egg-cut requirement. Product closure is consequently valid, and contains the original family, so hitting remains >=k.

For each side and local family system define, for every vertex deletion X of size j<=k-1,

    J_H(X) = {tau in I : some P in H_tau avoids X},
    T_H[j] = {J_H(X) : |X|=j}.

The exact hitting test for the product is that for every j,l>=0 with j+l<k, every U in T_L[j] and W in T_R[l] have nonempty intersection. A shared type is exactly an egg avoiding both deletion sets; any two local deletion sets are simultaneously realizable. Keep joint records, not separate type-existence marginals.

The signature of H consists of its header and, for every possible abstract partner header and connected type catalog I, the finite set of attainable tables (T_H[0],...,T_H[k-1]) from nonempty local families passing the local compatibility test. Each header, catalog and table has a finite range for fixed k,b,D. Given an order-k scramble on H plus a partner, product-close it, then use an equal-signature H' to realize the same table with the same I and unchanged partner families. Both local compatibility tests and the joint hitting test survive, so H' plus the partner has sn>=k. The reverse implication is symmetric. This proves Theorem B. No computational efficiency assertion is made for computing the signature.

## 3. Colored-core signature at k=5, without a red-count hypothesis

**Theorem C.** For fixed b,D, the same finite gluing assertion holds for red/black cores with at most D internal cuts of capacity <=2, for the predicate that their double-port expansion has sn>=5. No bound on the total number of red occurrences inside either core side is necessary. A boundary occurrence has its red/black status fixed as part of the header.

Apply the [exact red-deficit theorem](general-red-deficit-agent42.md): an expanded graph has sn>=5 iff it has a family of connected nonempty core sets of hitting number >=5 satisfying c+r(C,D)>=5 for every pair of whole opposite cores across a core cut of capacity c<5, with r(C,D) the number of red occurrences joining the two cores.

Use the same connected local types as above on the core graph, with one addition. List every internal red occurrence crossing at least one enumerated low cut. There are at most 2D distinct occurrences (choose one orientation of each unordered cut for counting). Name their endpoint vertices, record identifications among named vertices and stubs, and record the list crossing each low cut. Add membership bits for all these named vertices to the piece type. This is a finite extension regardless of the total red count.

In the local compatibility test on L, for each arbitrary L cut and recorded low/trivial R cut, and each eligible opposite pair of local L pieces, compute the deficit:

    c + r_L(P,P') + r_R(Q,Q') + r_boundary(P,Q;P',Q').

Here c is the full core cut cost from the two internal costs and mismatched boundary stubs. r_L counts actual red occurrences between the chosen local pieces. Every red counted in r_R must cross the specified low R cut, hence is listed, and its contribution is determined by the two R type membership vectors. For a uniform R cut this contribution is zero. Finally the boundary contribution depends only on the two stub membership masks and red boundary statuses. Thus the entire sum is determined by local data plus the finite partner header and types. Forbid a pair if the sum is <5. Check symmetrically in R.

Exactly as before, any forbidden pair for the projections of a genuine core family yields two original cores witnessing the same deficit: actual local pieces are realized by originals and every partner datum used depends solely on their types. Product closure is therefore valid. Every cheap core cut is examined from at least one side, and the joint deletion table tests the core hitting number. The same finite signature construction proves Theorem C, using the exact red-deficit theorem only to identify the resulting core predicate with the scramble number of the expansion.

In particular, Theorems A and C give a uniform finite signature on every bounded-boundary side of any minimal expanded torso, conditional only on the red-ring length bound (not on the red-count bound, far-three-shore orders, or terminal-four-shore bounds). This treats arbitrary cheap core cut patterns and 1+3 internal cuts as well as the earlier 2+2 case.

## 4. Actual expanded sides and proper-minor replacement

For actual minor pumping we can avoid colored topological models entirely. Use in addition the absolute bound R on the red occurrence count from Agent24's sunflower/Ramsey theorem.

For a core cut U|V, assign both private vertices of each crossing red limb to one of its anchor sides, arbitrarily. This makes an actual expanded cut of the same capacity b, with both induced sides connected when b<=5. Any internal cut of an expanded side projects to a core internal cut of no greater capacity: a red occurrence with both anchors in that side and opposite colors contributes at least one actual crossing along its full limb; partial limbs of crossing reds cannot reduce the cost. Black occurrences contribute identically.

Orient every internal cut to include a fixed core vertex. The projected cut of capacity <=2 has at most D(b,C)+1 possibilities (including the uniform core cut). Given it, the colors of at most 2R private vertices determine the expanded cut. Thus each actual expanded side has at most

    (D(b,C)+1) 4^R

unordered nontrivial internal cuts of capacity <=2. Theorem B at k=5 now gives an ordinary, uncolored finite signature on all these actual shores, with no restrictions on internal bridges.

**Corollary D (uniform replacement conditional only on chain exclusion in the side).** Fix b and a Robertson-chain length t. Consider the actual shores just described, of boundary b, which exclude the ordinary topological minor consisting of a doubled path on t vertices. Their orders are absolutely bounded as a function of b,t,C,R.

Indeed minimal G has sn(G)=5 (the argument in Agent29's balanced-five-cut theorem applies regardless of global connectivity), hence tw(G)<=5. The same holds for an induced shore. By Liu--Thomas [Robertson's conjecture I](https://arxiv.org/abs/2006.00192v3), Theorem 1.3, the bounded-treewidth, fixed-Robertson-chain-excluding multigraphs with equality labels from a finite set are well-quasi-ordered by ordinary topological minors. Label each distinct port by its complete set of boundary indices, all others unmarked. Partition these labeled shores by their finite signatures. In each class its minimal rooted topological representatives form a finite antichain, and each shore has one below it by finite descent. The maximum order of these representatives is finite. A larger shore would admit a proper rooted topological minor of equal signature. Delete unused internal material and smooth private internal model-path vertices; all original ports and their exterior occurrences are preserved. By Theorem B the resulting actual multi-topological minor still has sn>=5, contradiction. No contraction, virtual occurrence, red-mark preservation or assumption about the exterior's internal bridges is needed.

This isolates the exact remaining local order obligation: exclude a fixed Robertson chain within the relevant expanded shore. It applies to far, terminal-free, or terminal-splitting shores once that separate exclusion is proved.

## 5. A linked-chain pumping corollary

The same finite signature directly bounds any linked nested family of actual cheap-cut shores, without needing WQO or a size bound on the differences.

Let A_1 proper subset ... proper subset A_m be actual expanded shores arising as above, all with the same fixed boundary b. Assume consecutive boundaries are disjoint, with b distinct endpoints on EACH side of every boundary. For each strip A_(i+1)-A_i, suppose there exist b vertex-disjoint paths inside the strip matching the b outside endpoints of the inner boundary bijectively to the b inside endpoints of the outer boundary (a zero-length path is permitted when the matched endpoints coincide). Order the first boundary occurrences arbitrarily and propagate labels by these matchings. The b transfer paths then compose through successive strips: distinct boundary endpoints and disjoint strips ensure vertex-disjointness of internal vertices in the composite routes.

Theorem B supplies finitely many possible signatures for the labeled shores. If m exceeds that number, two A_i,A_j with i<j have the same signature in the propagated labels. Keep A_i and the exterior of A_j, retain only the b composed boundary-to-boundary paths in the intervening strip, and smooth their internal vertices. This is an actual minor of G, gluing A_i to the unchanged exterior of A_j with the same boundary labels. Its scramble number is >=5 by Theorem B. It is proper: the strip is nonempty and all its vertices are removed or smoothed. Contradiction.

Thus the length of all such linked nested chains is absolutely bounded, even with arbitrary red limbs, internal bridges and complex strip graphs. A prospective unbounded compatible-cut family must fail this disjoint-transfer condition repeatedly (e.g. pinches or insufficient vertex linkage), rather than merely have many possible cheap-cut orientations or red masks. This is a structural residual, not an assertion that all nested families satisfy the linkage hypothesis.

## 6. Status and diagnostics

The new combinatorial lemmas and signature construction are analytic. The conclusions for minimal expanded torsos use Agent24's candidate ring bound; Sections 4-5 additionally use the candidate absolute red-count bound. Section 3 uses Agent42's exact red-deficit characterization. These dependencies and the new proof need independent review. This does not settle global-2EC finiteness: in particular long pinched/nonlinked nested cut structures and long Robertson chains inside candidate shores are not excluded by the present results. No verified-original-solution count increment.

An independent small-graph diagnostic of the same-mask cut identity, colored product closure and local deficit reconstruction is provided in [check-red-interface-agent38.py](../sims/check-red-interface-agent38.py). Seed 381204: 140 random globally >=3EC regions, 2,024 planted nested capacity-two pairs, 700 product families (159 additional product eggs), 1,027,663 exact partner red-count checks, 28,912 local cut checks including 749 bridge/three-cut cases. These are diagnostics, not the proof and not an enumeration of all obstructions.
