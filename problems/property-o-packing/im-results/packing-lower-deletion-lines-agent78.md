# Strictly improved factorial lower bounds by deletion-line replacement

Agent 78, 2026-12-15. **Author-level analytic construction for Girão–Morrison–Noel, Barbados 2018 Problem 23.** Independent mathematical review and scoped novelty pending.

## Statement

For k>=5 set n=k-1, M=k-4, q=floor(n/3), and define

    p(M,t) = sum_{j=0}^{2t} [x^j](1-3x+x^2)^t * (M-j)!/M!,
    G(k) = (k-3)! * sum_{t=0}^{q-1} p(M,t).

Then there is a literal oriented k-uniform hypergraph with distinct supports and Property o having

    (k-1)! + G(k) edges.

In particular G(k)>0, and

    G(k) >= (k-3)! * (q - 3q(q-1)/(2(k-4))),
    G(k) = ((1-exp(-1))/3 + o(1)) * (k-2)!.

Together with [the constant factorial-density upper theorem](packing-factorial-projection-agent78.md), this strictly improves both of the source's elementary bounds for every k>=3 (k=3,4 use the explicit small constructions in [the first proof](packing-four-and-factorial-agent78.md); k=2 is already exact). The improved two-sided bounds answer the source's literal open-ended request "Obtain better bounds on m(k)" at author level. They do NOT determine m(k) for all k or its asymptotic order. The exact four-uniform maximum is a separate companion, not needed for the analytic bounds request.

The construction uses only edges with exactly one private outsider relative to a fixed k-set. Section 5 proves a matching-order upper bound for this restricted model.

## 1. Baseline and deletion lines

Let A be a fixed set of n=k-1 anchors, z a further anchor, and S=A union {z}. A private petal means a new vertex outside S, distinct from petals assigned to other components. For each permutation pi of A, the baseline has one edge (pi,y_pi) with its own petal y_pi. Different edges disagree on the order of A, so this is a packing of (k-1)! edges.

For an anchor b in A and a permutation pi, let L_b(pi) be the deletion line of all n permutations of A whose restriction to A minus {b} equals pi with b deleted. It consists of all insertions of b into that ordered (n-1)-set.

Take three distinct anchors B=(a,b,c) in this chosen order, let C=A minus B, fix any order rho of C, and choose one of the |C|+1 slots s in that order. Let pi be rho with the consecutive block a,b,c inserted at slot s. Set

    R = L_a(pi) union L_b(pi) union L_c(pi).

Each line has size n. Two deletion lines corresponding to distinct anchors intersect in pi and also the swapped adjacent order if the two omitted anchors are adjacent in pi; otherwise their intersection is just pi. To see this, delete both anchors: their respective positions among the remaining sequence are prescribed, and only if both occupy the same gap are the two mutual orders possible. The triple intersection is {pi}, since the third line sees any swapped pair. Thus

    |R| = 3n - (2+2+1) + 1 = 3n-4.

Every order in R has C order rho and at least two of B in slot s in their chosen order. Therefore for a fixed B the regions R for different rho or s are disjoint.

## 2. Replace 3n-4 baseline edges by 3n-3 new edges

Remove the baseline edges indexed by R. We insert the following groups of three edges. Each group uses one fresh petal x, shared only by its three edges. For each missing anchor i in B, the new edge has support S minus {i} union {x}. First give the projected order of S minus {i}; then insert x.

**Outside placements of z.** For every slot u of rho different from s, put z in slot u and put the two remaining B anchors in slot s in their chosen order. Do this for each i=a,b,c, forming one three-edge group. There are |C|=k-4 such groups.

**Two local placements groups.** When z lies in slot s, use the following two groups. Each entry is the ordered block inserted in rho at slot s, and columns omit a,b,c respectively:

    group I:   b z c    |    z a c    |    z a b
    group II:  b c z    |    a c z    |    a z b

There are two further three-edge groups.

**Insert the common petal.** Within any group all projected orders have the same order of the common anchors C union {z}. This set has size k-3>=2. Insert x in three distinct slots relative to this common order, one slot per omitted-anchor column (for instance slots 0,1,2). There is always a position realizing the chosen slot in the full sequence. Then two edges of the same group disagree on a comparison between x and a common anchor. Supports within a group are distinct because different B anchors are omitted.

The groups are mutually incompatible on the anchors alone. Different slots of z in rho disagree on a z/C comparison. For the two local groups the displayed table has the property that every row-I block and every row-II block disagree on a shared z/B comparison; there are nine pairs, or directly check each column. Thus no order satisfies two new edges. Different groups have distinct petals, so all supports remain distinct.

Each new edge, restricted to A, is pi with its omitted B anchor deleted. Every order extending that edge restricts to A in R. Consequently it is incompatible with each retained baseline edge (whose A-order is outside R), and with new edges belonging to any disjoint region. The replacement inserts

    3(k-4)+6 = 3k-6 = 3n-3

edges, increasing the count by one. This is a purely combinatorial construction.

For one fixed B we can use all (|C|+1)|C|! = (k-3)! regions, already proving m(k)>=(k-1)!+(k-3)! for every k>=5.

## 3. Use many disjoint triples to improve the gain

Partition as much of A as possible into q=floor(n/3) disjoint triples B_0,...,B_{q-1}, each with a chosen order. For triple B_t use the construction only for C=A minus B_t orders rho with the following avoidance condition: no earlier triple B_j, j<t, has a pair of its anchors consecutive in rho in the forward direction of its chosen order. (There are three forbidden directed adjacencies per earlier triple.) Use every slot s for every such rho.

These regions are disjoint not only within one triple but across different triples. Indeed every permutation in any region of B_j has two anchors of B_j adjacent in the chosen forward order in the full A-permutation: the two remaining anchors stay consecutive, or if the third is inserted between them, all three are in one block and at least one adjacent pair is forward. Equivalently, if the full permutation has no forward adjacent pair from B_j it cannot be in such a region. A permutation in a new region of B_t has restriction rho on C. Inserting the three B_t anchors into rho cannot make two C anchors adjacent unless they were already adjacent in rho; hence the avoidance condition guarantees it has no forbidden forward adjacency from any earlier B_j. This proves pairwise disjointness of all selected regions, including if previous triples used only some of their possible regions.

There are M=k-4 anchors in C. For a uniformly random order of C a fixed directed adjacency has probability 1/M (regard the ordered pair as one block). A union bound gives avoidance probability at least 1-3t/M, nonnegative because t<=q-1 and 3(q-1)<=M. Thus the number of selected regions is at least (M+1)M! sum_{t=0}^{q-1}(1-3t/M), proving the first explicit lower bound. In particular the t=0 term is positive.

For the exact avoidance count, inclusion-exclusion over all earlier directed pairs has nonzero contribution only for a chosen set of arcs forming vertex-disjoint directed paths: otherwise no permutation can realize all adjacencies. Within one earlier triple a selected set of arcs can be empty, one of three single arcs, or the unique two-arc forward path along its three anchors; the other two-arc choices and all three arcs have incompatible in/out degrees. Hence its signed generating polynomial is 1-3x+x^2. The triples are disjoint, so the signed count of valid q'-arc sets is the coefficient of x^q' in (1-3x+x^2)^t. Contract each chosen directed path to one ordered block; a valid set of q' arcs leaves M-q' blocks, so there are (M-q')! permutations realizing it. This proves p(M,t) exactly. Each avoiding rho gives M+1 slots, so total regions and total gain are exactly G(k).

## 4. Asymptotic size of the gain

For fixed j the absolute coefficient of x^j in (1-3x+x^2)^t is at most binom(3t,j), by the inclusion-exclusion interpretation. Dividing by the falling factorial M(M-1)...(M-j+1) bounds its absolute contribution to p(M,t) by 1/j!, since 3t<=M. For fixed j the leading coefficient contribution comes from choosing j distinct triples each with one forbidden arc, namely (-3)^j binom(t,j). Contributions selecting at least one two-arc path use at most j-1 triples and are O_j(M^(j-1)), uniformly for 0<=t<=M/3. Therefore

    p(M,t) = exp(-3t/M) + o(1)

uniformly over this range: apply the fixed-j estimate to a finite prefix, then use the summable 1/j! bound for the tail (also for the exponential series). Since q/M -> 1/3, a Riemann sum yields

    sum_{t=0}^{q-1} p(M,t)
       = M * integral_0^(1/3) exp(-3u) du + o(M)
       = M*(1-exp(-1))/3 + o(M).

As (k-3)!*M/(k-2)! ->1, the stated asymptotic follows.

## 5. Sharp-order upper bound for the one-outsider model

The following new structural result explains the scale of the lower gain. Let S be a fixed k-set, k>=3, and restrict to packings in which each edge has support either S itself or S minus one anchor plus one outsider. If m' edges have an outsider, g is the number of distinct outsiders used, and e0 is 0 or 1 for the all-S edge, then

    (k-2)m' + 2g + e0 <= k!,
    g >= ceil(m'/k).

Consequently m=m'+e0 <= k!/(k-2+2/k)+1, which is (k-1)! + (2+o(1))(k-2)! as k grows. This is an upper bound only for the restricted model, not unrestricted Property o.

### Deletion-line union lemma

On an arbitrary s-element set, take r deletion lines with distinct omitted labels, 1<=r<=s. Then their union has at least

    r(s-2)+2

permutations. This is sharp: all r lines through one fixed order with r consecutive omitted labels have union r*s-(r-1)-(r-1), since besides the common order, overlaps are exactly swaps of adjacent selected labels.

To prove the lower bound, form a graph on the omitted labels, joining a,b if the two deletion lines meet in two permutations. Such an intersection consists of swapping adjacent a,b, by the same gap argument as in Section 1. Thus the prescribed order of the line omitting b is obtained from that omitting a by replacing b by a in the same position, equivalently by transposing the labels a,b. The graph is a forest. If a simple cycle a_1,...,a_l,a_1 (l>=3) existed, composing those transpositions around it would fix a_1 and act as a nontrivial cycle on the other l-1 labels, contradicting return to the identical ordered list of every label except a_1.

Induct on r, with r=1 immediate. Choose a vertex a of forest degree <=1. Project the remaining r-1 lines by deleting a from every permutation; they become deletion lines on s-1 labels with distinct omitted labels. Let U' be their union and let tau_a be the prescribed order of the line omitting a. Each remaining line i projects bijectively except for one double fiber: when moving i across a, the two full orders project to the same order tau, and their lifts insert a immediately before or immediately after i in tau.

For each tau in U', let b_tau count the remaining lines whose doubled fiber is there. The distinct doubled lines give distinct edges of the path of insertion slots of a into tau (each edge connects the slots just before and after the corresponding i). Their endpoints occupy at least b_tau+1 slots if b_tau>0; if b_tau=0, at least one lift exists anyway. Thus the original union has at least 1+b_tau lifts over every tau in U' except tau_a. The line omitting a contributes all s lifts over tau_a. Since sum_tau b_tau=r-1 and b_(tau_a) is exactly the degree of a in the shared-edge forest, at most one, we have

    |union| >= s + |U'| - 1_{tau_a in U'} + r-1 - b_(tau_a)
             >= s + |U'| + r-3.

Equivalently the deficit D=r*s-|union| satisfies

    D <= (r-1)(s-1)-|U'| + 1_{tau_a in U'} + b_(tau_a)
      <= 2(r-2)+2 = 2(r-1)

by induction. This proves the lemma, including disconnected shared-edge graphs.

### Apply the lemma to packing supports

Group the outsider edges by their outsider x. Within one group all omitted labels are distinct, since two edges with the same omitted label and x have the same support. Their projected orders on S are deletion lines. Different groups must have disjoint projection unions: a common full permutation of S would make their restrictions agree on the intersection of their supports (which contains only S labels), so the two ordered edges could be extended simultaneously. This is the pairwise amalgamation criterion. The all-S edge, if present, contributes one further permutation disjoint from every union by the same argument. The union lemma gives (k-2)r_x+2 for each nonempty group. Sum over groups, at most k! permutations total. This proves the asserted restricted-model upper bound.

## 6. Reproduction and scope

[check_lower78.py](../sims/check_lower78.py) implements the construction literally and checks distinct supports and every edge pair for k=5,6,7,8. The counts (edges, gain, pairs checked) are respectively (26,2,325), (126,6,7875), (748,28,279378), (5200,160,13517400); all pass locally. The script checks the exact inclusion-exclusion count for each triple. This is diagnostic evidence; Sections 1–5 prove the all-k conclusions analytically. Neither the construction nor the projection upper theorem relies on the exact m(4) search.

Source: [2018 Barbados Graph Theory Workshop Problem 23](https://web.math.princeton.edu/~pds/barbados18/openproblems2018.html), António Girão, Natasha Morrison and Jon Noel. Current scoped searches found the source and covering-Property-O papers, but no earlier packing lower or constant upper theorem. Independent source and novelty decisions remain necessary.
