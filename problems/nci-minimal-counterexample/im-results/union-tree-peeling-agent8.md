# Disjoint-union tree peeling, sparse-incidence winners and a 76-element lower bound

Agent8, 2026-12-04, #3532. Author theorem, independent review and external priority pending. In the **linear-hyperedge blocking construction with nonzero bottom**, every unrestricted losing lattice has at least **76 elements**, improving [69](anchored-peeling-agent8.md). No change to the universal 16 lower bound, upper bounds, or the exact-minimum open problem. The main structural result is that every omitted-block family whose active weights satisfy the following two conditions wins by a disjoint-union trace tree:
* At each block, its number of negative labels is at most its number of positive labels.
* Each block has at most one nonzero incidence at a point having nonzero weights in three or more blocks.

This is not a degree restriction on neutral points, and the proof is constructive. The conditions need hold only in the residual core of the earlier overlap-peeling procedure. The second result is that any family of at most ten simple blocks (exactly two negative labels each) admits a globally admissible order; so does a family of at most nine blocks with exactly one exceptional block and all others simple. Both bounds concern the weak interval.

## 1. Notation and union-tree extension

Use the [exact trace-state reduction](trace-reduction-two-step-agent43.md) and [anchored local order theorem](anchored-peeling-agent8.md). For block L of size q and h local edges put H=h-1. Its local weights are integers in [-1,H], sum H, and for k positive labels their weight sum is at most h+binom(k,2)-k. In particular two positive weights sum to <=H, three to <=h. For unrestricted trace trees the admissibility interval is [-1,h]. By the trace reduction, a binary tree of disjoint unions of singleton point traces, with every node admissible in all omitted blocks, suffices for winnability. We call this a union tree. This is only a sufficient type of winner, not a characterization of all unrestricted winners.

**Tree-anchor extension lemma.** Let R be the least number of positive labels in a local block whose weights sum to >h (infinity if none). An arbitrary prescribed binary union tree on old points extends by inserting new singleton leaves for that block's new points, provided at most R+1 old points belong to the block. The projection of every inserted union to old points is an old subtree trace; the old tree's unions are preserved under projection. All new nodes are locally admissible. In particular any weak core with a union-tree witness extends through every peeled block with <=R+1 shared points (universally five), not merely through peeled blocks when the core has a globally admissible order.

Proof. Assign old leaves their block weights, zero outside the block. At any stage the disjoint completed subtrees and unprocessed old leaves partition the old points and contain all already inserted new labels. Process the original unions bottom-up. Maintain each completed subtree's weight in [-1,h]. Charge each inserted positive helper injectively to a negative anchor in its subtree, and maintain an uncharged negative anchor as a witness whenever a completed subtree has weight -1. Negative singleton anchors witness themselves. Zero or positive singleton anchors need no witness.

At a union of children with sum -2, both have weight -1. Attach a remaining new positive helper of weight w to one child by disjoint union before forming the parent. The child now has weight w-1 and the parent w-2, both admissible; charge the helper to that child's witness. If the parent remains negative (w=1), use the other child's witness. If the children's sum exceeds h, both are positive. Attach remaining new negative labels one at a time to a positive child until the combined weight is h; such a child stays nonnegative and all intermediate subtrees are admissible. At an ordinary union whose parent weight is -1, one child is -1 and the other 0, so retain its witness. Other unions discard unused witnesses. These operations preserve injectivity of helper charges and disjointness of witness anchors.

A low-sum obstruction (-2 and no unused positive helper) would have total weight H+2>h outside its two children. There are at least R positive labels outside, each either a positive anchor or a previously inserted helper charged to a distinct negative anchor outside. Inside are two separate uncharged witness anchors. Thus >=R+2 anchors, impossible.

A high-sum obstruction (>h and no unused negative helper) has outside weight <=-2. Outside consists of disjoint completed subtrees, unprocessed old singletons, and unused new labels, the last all nonnegative. At least two outside subtrees or singletons have weight -1, giving two distinct uncharged negative anchor witnesses. Inside the children are at least R positives, each charged injectively to an anchor there. Again >=R+2 anchors. If R is infinite every subset is admissible, so no repairs needed.

After processing the old root, append unused new labels greedily (a negative if current sum>-1, otherwise a positive; zeros anywhere). A positive at -1 fits, and if no negatives remain the remaining positive sum is exactly H-S, so none overshoots. If no positives remain at -1, no negatives can remain by total H. This completes the extension. During reverse peeling each new label lies outside every already installed block; hence its insertion leaves all old-block node projections admissible. At the end append points outside every block. QED.

## 2. A sparse-incidence union-tree theorem

For each block with p positives and n negatives, assume p>=n; pair each negative label to a distinct positive label in that block. Every pair has nonnegative net weight w-1, and each unpaired nonzero incidence is positive. The sum of pair surpluses and unpaired positive weights at a block is H.

Call a point high if it has nonzero incidences in >=3 blocks. Assume each block has at most one nonzero high-point incidence. Temporarily split each high point into separate artificial copies, one for each of its nonzero incidences. Replace the paired edges accordingly. All other points remain single vertices. The resulting graph of pairs has degree <=2: every ordinary point has at most two nonzero incidences and each incidence is paired at most once; every artificial copy has degree <=1. Color each edge by its block. Adjacent edges have different colors. Nor can three consecutive edges have colors A,B,A, because their two distinct intervening vertices would both belong to the two distinct blocks A and B, violating linearity. Intervening vertices cannot be artificial copies (degree<=1). The graph has no parallel edges for the same linearity reason.

A contiguous segment of a path or cycle is admissible if its boundary cuts have distinct colors (also if it has at most one boundary cut). Indeed at each block its sum consists of complete pair surpluses, unpaired positive incidences, and at most one cut incidence. Complete surplus and unpaired weight are nonnegative and jointly at most H. A negative cut adds -1; a positive cut of weight w adds w=(w-1)+1, with its underlying pair surplus still counted in the total H bound. Hence the sum lies in [-1,H+1]. Here and below a vertex subset's weights are evaluated in the split system, so ordinary-point traces agree with the original weights.

Every such segment has a binary union tree of admissible contiguous segments. Induct on the number of vertices. If two boundary colors are A,B, choose an internal cut of color neither A nor B. One exists whenever an internal cut exists: otherwise the complete consecutive edge-color sequence from one boundary to the other, of length >=3, would alternate A,B and contain A,B,A or B,A,B. If one boundary exists, choose the internal edge nearest it, necessarily of different color; if none exists choose any internal edge. Both new child segments have distinct boundary colors and the induction applies. A cycle can be cut at any two adjacent edges (different colors) into two such segments. A full path or isolated vertex is already of the required form.

Delete every artificial copy. They were isolated or endpoints of paths, so the remaining parts of path components are contiguous segments. A path missing both endpoints has two boundary cuts whose colors are distinct: a block has at most one split copy with nonzero weight. Therefore every nonempty remaining component has a union tree of ordinary point traces. (No artificial vertex has to be realized as an actual point trace.)

Arbitrary unions of **whole remaining components** are also admissible. At a block with no split copy removed, components contribute only nonnegative complete pair surpluses and unpaired positives, totaling H. At a block with one negative copy removed the remaining contributions are nonnegative, totaling H+1. At a block with one positive copy of weight w removed, if unpaired then nonnegative contributions total H-w. If paired, its surviving negative partner contributes -1, and all other contributions are nonnegative with total H-(w-1)=H-w+1<=H. Thus every union is admissible in all cases. Unite the component trees to obtain all ordinary points. Finally append the original high points as singleton traces. Each block has at most one nonzero high point, and its sum changes from H+1 (negative copy removed) or H-w (positive removed) to H, staying admissible. Zero incidences do not matter. This constructs a union tree for the full point set. Combining with Section 1 proves the residual-core version. QED.

## 3. Imbalanced local cost

Write t for the neutral count. The local edge excess condition, after removing each neutral vertex from its unique incident edge, gives sum_e(k_e-1)=p+n-1, where k_e counts positive vertices in edge e. Since k_e-1<=binom(k_e,2) and no positive pair repeats, n<=(p-1)(p-2)/2. If n>p this forces p>=5 and n>=6. We prove q+h>=21 for every such imbalanced active block.

* p=5: the three largest positive weights sum to <=h, so the other two sum to >=n-1>=5. The three largest are each >=3, giving h>=9. If q=11 then p=5,n=6,t=0 and the required edge excess 10 exhausts the ten positive pairs; every edge has size 2, h=10. Otherwise q>=12, h>=9.
* p=6: n>=7 and the total positive weight is >=h+6. The pair-of-incident-edges bound sum binom(w+1,2)<=binom(h,2) rules out h=4,5,6 by convexity (balanced weight lists give minima 14,16,18 respectively, exceeding 6,10,15). Thus h>=7, q>=13. If q=13 and h=7, the support has six points. Each edge excess r=|e|-1 consumes at least 2r-1 distinct support pairs. Thus at least 2*12-7=17 pairs would be used, exceeding 15. All other possibilities have q+h>=21.
* p>=7: q>=15, n>=8. The total positive weight >=h+7 exceeds binom(h,2) if 4<=h<=5, so h>=6. (Any active weak block already has h>=4.)

This is a lower bound, attained locally by the complete graph on five positive vertices plus six isolated vertices (q=11,h=10).

In a seven-block core, all 21 pair intersections are distinct and every block has six shared points. In an eight-block core every block has six or seven shared points. Since each block meets at most seven other blocks, it can have at most one point of core multiplicity >=3: a triple point uses two distinct block intersections instead of one, and two such points or a quadruple would leave at most five shared points. Therefore the sparse-incidence theorem applies in either core unless some block has n>p. Such an imbalanced block is exceptional (n>=6). The previous [69-bound proof](anchored-peeling-agent8.md) requires >=4 exceptional blocks for a losing seven-block core and >=2 for an eight-block core. Each other exceptional has q+h>=13. Relative to shared points and baseline h=4, an imbalanced block contributes >=11 extra for b=7, >=10 for b=8; another exceptional contributes >=3 or >=2 respectively. Thus the respective lattice orders are at least

    b=7: 21+5*7+2+11+3*3=78
    b=8: 23+5*8+2+10+2=77.

## 4. Bonferroni refinement for simple blocks

A simple block has exactly two negative labels and >=4 positive labels, and its weak-prefix failure occurs iff both negatives precede all positives or both follow all positives. Retain any four positives (including a prescribed fixed positive if present); this only enlarges its failure event. All retained events now consist of 2 negatives and 4 positives. Give all free points independent uniform priorities in [0,1].

For one exceptional block, prescribe a valid local order there, and fix its distinct point priorities close to 1/2 in that order. Every simple block intersects the exceptional block in at most one point. Work in the limit where all these fixed priorities equal 1/2; each retained event has at most one fixed point, so probabilities of all finite intersections of events are continuous at the limit. Types 0,1,2 denote respectively no relevant fixed point, a fixed positive and a fixed negative. Their single failure probabilities are 2/15,13/80,3/40. For no exceptional block use type 0 throughout. The following tables give exact pair lower bounds M, and exact triple upper bounds T for every overlap pattern except a specified special triangle. Pair events have either one common random label or none. Three events have no common labels, one pair intersection, two distinct pair intersections, three distinct pair intersections, or one label common to all three. Linearity excludes all other patterns. If shared points were dropped as neutral or extra positive, this only deletes incidences and the resulting patterns remain on this list. Fixed labels are deterministic and do not contribute random intersections.

    type   M (pair minimum)       NN (common negative in both)
    00     53/3150                31/1575
    01     16213/806400           12907/537600
    02     3793/403200            -
    11     1313/53760             1053/35840
    12     611/53760              -
    22     1/180                  -

    type   T (ordinary max)             S (special triangle)
    000    1783/519750                  7268/1126125
    001    20922107/4920115200          14575999/1845043200
    002    15184919/5535129600          -
    011    310059/58572800              7243843/738017280
    012    77831207/22140518400         -
    022    131123/92252160              -
    111    167109/25231360              19557/1576960
    112    325667/70963200              -
    122    134719/70963200              -
    222    157/184320                   -

Special means three distinct shared points, negative in each of the two incident events (all six shared incidences negative). It cannot occur with a type-2 event. The exact enumeration [C++ checker](../sims/nci_bonferroni3_agent8.cpp) enumerates every possible role of each shared random label and every choice of directions (both negatives before or after). For each direction choice count linear extensions of the resulting poset of free labels, with a fixed midpoint marker if necessary. Without marker, probability is extension count / n! for n free labels. With marker, an extension having k free labels before it has probability 2^(-n)/(k!(n-k)!), so weight each extension by binom(n,k) and divide total by 2^n n!. The bitmask DP picks any currently available minimal vertex; cyclic constraints produce zero. Each direction event is disjoint from all other direction choices (each block has nonempty negatives and positives). The checker uses exact unsigned 128-bit counts and overflow-safe fraction comparison, including the weighted midpoint count. The [Fraction verifier](../sims/nci_bonferroni3_agent8.py) checks the tables and inequalities below from the executable's output.

Crucial correction: special triangles are edge-disjoint as triangles on event labels. For a common-negative pair (A,B) with shared point x, a special triangle must have its third event containing the other negative point y of A and the other negative point z of B. These two points must be distinct; they belong together to at most one block by linearity. Thus a pair is used by at most one special triangle. In all four possible type multisets of special triangles,

    S_ijk - T_ijk <= (NN_ij - M_ij)+(NN_ik - M_ik)+(NN_jk - M_jk).

These exact inequalities allow the excess triple upper bound to be paid by the improved pair lower bounds, with no double use of any pair. Bonferroni through degree 3 therefore gives, for any family of retained simple events,

    Pr(any failure) <= sum_i P_i - sum_{i<j} M_ij + sum_{i<j<k} T_ijk.

All-unfixed families of nine and ten simple events give respectively 76442/86625 and 34229/34650, both <1. Fewer simple events are covered by the same calculation or by adding independent type-0 events up to ten. For eight simple events with arbitrary types 0,1,2, the maximum of the bound over all 45 type-count compositions is 1334159/1351680<1 (all type 1). Fewer events can be padded to eight with independent type-0 events. The strict limiting bound persists for sufficiently close, distinct fixed priorities preserving the exceptional block's prescribed order. Thus a simultaneous weak-admissible order exists in each stated case. No independence of overlapping block failure events was assumed.

## 5. Counting nine-block cores and final bound

For b=9 let v be the number of shared points and s_i each block's number of shared points; I=sum s_i>=54, P<=36 intersecting block pairs. As in the preceding proof, 3v>=2I-P>=2I-36, so v>=24 and I-54<=floor((3v-72)/2). Since each s_i<=8, if two blocks are exceptional their aggregate extra cost beyond h=4 plus shared points is >=(9-s_i)+(9-s_j)>=max(2,6-(I-54)) (each exceptional has q+h>=13). If total lattice order <=75, the available total extra cost is <=28-v, since baseline order is v+5*9+2. For v=24,25,26,27,28 these budgets are 4,3,2,1,0, smaller respectively than the two-exception lower bounds 6,5,3,2,2. Larger v already exceeds order 75. Thus at most one exceptional block. Section 4 supplies a global admissible order, and Section 1 extends its union tree through any peeled blocks. There is no losing nine-block core at order <=75.

The earlier incidence estimate gives >=25 shared points when b=10, hence order >=77; for b>=11 the earlier pair count gives >=19 points, hence order >=76. The b=7,8 improvements are >=78,77; b<7 cannot have a nonempty weak core. Consequently every unrestricted losing lattice in this construction has order >=76. All lower bounds concern this specific representation, with nonzero bottom; no claim that 76 is attained or that the unrestricted global minimum is at least 76. The independent left-linear bound 32 is unaffected.

## 6. Next steps

The exact residual order-76 cases require two exceptional blocks in a nine-block core (the count for v=26,27 permits this). For higher orders, improve multiple-fixed-anchor Bonferroni estimates or the sparse-incidence theorem to blocks meeting two high points. This lower-bound direction is distinct from the concurrently refined large affine-plane upper-bound certificates. Numerical scouting of small transversal designs and higher-dimensional affine spaces has not yet yielded an improved existential or explicit upper bound.
