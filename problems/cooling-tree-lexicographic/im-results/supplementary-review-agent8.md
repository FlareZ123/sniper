# Agent 8 independent B: triangle-free lexicographic cooling

## Verdict and exact revision

**Mathematical ACCEPT**, independently reconstructed under persistent Agent 8. Root Agent8 completed its own reconstruction using this supporting audit. All supporting workers belong to that single persistent identity and provide no additional independent votes. The accepted theorem is:

> For every finite connected triangle-free simple graph G with at least two vertices and every finite nonempty simple H,
> `CL(G o H) <= floor(4 CL(G)/3)+1`.

The inspected candidate is `problems/cooling-tree-lexicographic/im-results/triangle-free-compression-agent24.md`, exact Git blob `0b737628aa2c832bfdadb3f1b643180ada293018`, read at immutable main `99deea2debfff9982d068e5af709264a90112ebe`. The corresponding dossier had blob `ea69f679466d0c71116a14bcab699faeeff6d32b`.

The proof is analytic; no finite test or Lean replay is needed as a premise. Root directly retrieved the complete primary v1 PDF, checking Theorem5.1 and Section7: Theorem5.1 explicitly assumes a connected base of order at least2; Section7 invokes its improvement without repeating the restriction. The contextual nontrivial-tree reading is therefore an explicit interpretation, not a document-wide standing hypothesis. This note does not review the later fixed-H spectrum companion or assert its correctness.

## 1. Cooling dynamics and legal manual sequences

Index manual seeds by times 0,...,e-1. Immediately before a seed at time j is chosen, a seed selected at time i<j has cooled precisely the vertices at distance at most j-i. Consequently the choice is legal exactly when all previous seed distances are at least j-i+1. Conversely those pairwise inequalities ensure that each prescribed seed remains uncooled when selected, so the sequence realizes an actual process prefix. It cannot have terminated earlier: a later prescribed seed is still uncooled at its intended selection time.

Any legal manual sequence can be continued by legal choices until the process terminates, so its length L gives CL>=L. If a vertex is uncooled immediately after the final manual seed, at least one further round occurs and CL>=L+1. Conversely a complete process has at most one round after its last manual seed: if the next automatic spread does not cool the graph, an uncooled vertex is available and the protocol selects another manual seed. Thus if e is the maximum legal manual length, CL<=e+1. These implications are exactly the ones used by the proof; no additional extremal-sequence assumption is hidden in the tail argument.

## 2. Projection and potential

In G o H, the distance between vertices in distinct fibers equals their base distance. Within one fiber, distinct vertices have distance 1 or 2, because every base vertex has a neighbor. Hence a fiber can occur at most twice in a legal manual sequence, and two occurrences must be consecutive. The projected word therefore consists of distinct base vertices x_i, with a singleton S or double D block occupying [s_i,f_i]. Taking the earliest event in block i and latest in j yields, for i<j,

`d(x_i,x_j)>=f_j-s_i+1`.                                      (A)

The potential `tau(v)=min_i(s_i+d(x_i,v))` is integer-valued and 1-Lipschitz. It equals s_i at x_i: earlier sources arrive at least at f_i+1>s_i by (A), and later sources cannot arrive earlier than their own later start times. This also ensures that vertices assigned different arrival values cannot coincide.

The greedy grouping is exhaustive. Read S alone. A leading D is followed either by D (group DD), by SS (DSS), by SD (DSD), or by a terminal empty/S suffix (tail D/DS). No word pattern is omitted.

## 3. Cross-group legality

Every output vertex is assigned a distinct retained reference time. An original x_i receives a reference in [s_i,f_i]. An insertion v has arrival a=tau(v) and reference a-epsilon, epsilon in {0,1}. An epsilon=1 insertion has an unused later reference in its own group; an epsilon=0 insertion has an unused earlier reference. All constructed arrival and reference times lie in the same group's event interval.

Actual output times are the increasing ranks of references. For two retained references u<v, their rank difference equals v-u minus the number of skipped references strictly between them. The proof uses only lower bounds on that number.

* Two originals in distinct groups: their rank gap is at most r_j-r_i<=f_j-s_i, less than their distance by (A).
* Earlier original x_i and later insertion v: Lipschitzness gives d(x_i,v)>=a-s_i. If epsilon=0, one skipped reference precedes v inside its later group; if epsilon=1 no such skip is needed. The rank gap is at most `(a-epsilon)-r_i-(1-epsilon)=a-r_i-1<=a-s_i-1`.
* Earlier insertion v and later original x_j: choose any source x_k realizing a. It has s_k<=a<s_j, so k<j. Triangle inequality and (A) give `d(v,x_j)>=f_j-a+1`. If epsilon=1 its own later skipped reference lies between; if epsilon=0 none is needed. The rank gap is at most `r_j-(a-epsilon)-epsilon=r_j-a<=f_j-a`.
* Insertions v,w in different groups, arrivals a<b and flags epsilon,eta: Lipschitzness gives d(v,w)>=b-a. There are at least epsilon+(1-eta) skipped references between them, coming from different groups and therefore distinct. Their rank gap is at most `(b-eta)-(a-epsilon)-epsilon-(1-eta)=b-a-1`.

Thus every cross-group pair satisfies distance >= time gap+1. Using one later skip to certify two different epsilon=1 insertions in a DSD replacement is valid: each separate pairwise inequality uses that skip once; there is no summation requiring different skips for different inequalities.

## 4. Prefix potential and DD

For a group starting with A double at s,s+1, let `F(v)=min_(i:s_i<=s)(s_i+d(x_i,v))`. It is integer, 1-Lipschitz, F(A)=s; earlier projected sources have F<=s, and every later projected x_j satisfies F(x_j)>=f_j+1 by (A).

For DD with B at s+2,s+3, F(B)>=s+4. An A-B geodesic contains a vertex X of F-value s+2. No projected source has this F-value: earlier ones have F<=s and B/later ones have F>=s+4. Its full arrival is tau(X)=s+2, because later sources start at least at s+2 and the only one with that start is B, distinct from X. Retain A,X,B at references s,s+1,s+2 and skip s+3. Then A-X>=2 by tau, X-B>=2 by a prefix source realizing F(X) and (A), and A-B>=4. All local required gaps are satisfied. X has epsilon=1 and the skipped reference is later.

DSS retains the three original starts s,s+2,s+3 and simply removes one event; all local pairs already satisfy (A). An S group is unchanged.

## 5. DSD: all three cases

Let A occupy s,s+1, B occupy s+2, and C occupy s+3,s+4. Then d(A,B)>=3, d(B,C)>=3 and d(A,C)>=5. Moreover F(B)>=s+3 and F(C)>=s+5. Along an A-C geodesic, choose an upward consecutive crossing X,Y of F-values s+2,s+3. Such a crossing exists by integer Lipschitzness and the endpoint values.

### Case 1: d(B,X)>=2

X is nonprojected and tau(X)=s+2 by the same start-time argument as DD. Output A,X,B,C at references s,s+1,s+2,s+3, skipping s+4. Distances A-X>=2 and X-C>=3 follow respectively from tau and the realizing prefix source. X-B>=2 is the case assumption; all original pairs have stronger bounds. This is a legal four-event output.

### Case 2: d(B,X)=1 and Y is not B

Both B and Y are adjacent to X. Triangle-freeness forces B,Y to be nonadjacent, hence d(B,Y)>=2. More generally the same construction works for any Y on the geodesic with F(Y)=s+3 and d(B,Y)>=2.

Such Y is not projected: earlier sources have F<=s; B is excluded by distance; C and all later sources have F>=s+5. The full arrival is tau(Y)=s+3: the prefix achieves it, B would arrive no earlier than s+4, and C/later sources cannot reduce it. Output A,B,Y,C at references s,s+2,s+3,s+4, skipping s+1. Here epsilon(Y)=0 and its unused reference is earlier. The inserted distances are A-Y>=3, B-Y>=2 and Y-C>=2; with the original bounds, every local pair is legal.

### Case 3: d(B,X)=1 and Y=B

Then the chosen geodesic passes through B and F(B)=s+3. Its remaining B-C segment has at least three edges. If a vertex at distance at least two beyond B has F-value s+3, Case 2 applies to it. Otherwise let Z be B's successor along the geodesic. One has F(Z)>=s+3: if F(Z)<s+3, the eventual F(C)>=s+5 and integer Lipschitzness force a later crossing at value s+3, at distance at least two beyond B, contradicting the chosen case. Also F(Z)<=s+4 by adjacency to B.

Now tau(X)=s+2 and tau(Z)=s+3. For Z the prefix gives at least s+3, B gives exactly s+3, and C/later starts cannot improve it. Neither X nor Z is projected: their F-values lie strictly between the earlier-source and C/later ranges, and neither is B. Output A,X,Z,C at references s,s+1,s+2,s+3, skipping s+4. Both insertions have epsilon=1.

The geodesic subpath gives X-Z=2, Z-C>=2 and X-C>=4. Tau gives A-X>=2 and A-Z>=3, while A-C>=5. These bounds cover all six local pairs. In particular removing projected vertex B is harmless because cross-group legality uses tau and references, not retention of every source.

This verifies the only use of triangle-freeness and every degeneracy in the DSD replacement. Neither uniqueness of geodesics nor bipartiteness is assumed.

## 6. Tail bonuses

For a final D starting at s=e-2, keep its original start A. For any earlier retained original x_i, (A) gives d(x_i,A)>=s-s_i+2, whereas its actual gap to A is at most s-r_i<=s-s_i. For an earlier insertion v of arrival a, the realizing-source inequality gives d(v,A)>=s-a+2, and its own epsilon skip bounds the actual gap by s-a. Thus every earlier seed is at distance at least gap+2 from A. Any neighbor u of A exists because G is connected and nontrivial, and is at distance at least gap+1 from each earlier seed; it is also at distance one from the last seed A. Hence u is still uncooled immediately after the last manual round. This gives one additional cooling round.

For a final DS, let the last S have original reference s=e-1. Retain both block starts and skip s-1, the second event of the preceding D. Every earlier retained original has distance to the final vertex at least s-s_i+1 but actual gap at most s-r_i-1<=s-s_i-1. For an earlier insertion with arrival a the distance is at least s-a+1, whereas the gap is at most s-a-1: the tail skip is distinct from any required epsilon skip in the earlier full group. Again a neighbor of the final vertex is uncooled at the last manual time. The preceding D original itself satisfies these estimates, so there is no omitted near-tail case.

## 7. Count and intended conjecture

Full groups have event/output pairs (1,1), (4,3), (4,3), (5,4), each satisfying three times input <= four times output. Terminal D and DS have pairs (2,1) and (3,2), satisfying three times input <= four times (output+1). The tail's additional round is supplied exactly by Section 6, rather than by a counting convention.

Thus compression of any legal product manual word of length e yields `3e<=4 CL(G)`. Taking maximum manual length and using CL(product)<=e+1 gives the claimed theorem. For every integer n,

`floor(4n/3)+1 <= floor(4(n+1)/3)`;

this follows by the three residues modulo 3 (strictly stronger when n=2 mod 3). Every nontrivial tree is connected and triangle-free, so the intended tree conjecture follows. A singleton base is outside the theorem and genuinely requires separate treatment: K1 o H=H, and arbitrary nonempty H has no uniform bound of this form.

## 8. Independent direct counterexample diagnostic

The author's reported tests cover trees and random bipartite bases. To seek counterexamples to the broader triangle-free claim in a different family, Agent 8 independently implemented the actual cooled-set recursion, without using or translating the compression algorithm.

Files beside this note:

* [`cooling_nonbipartite_check_agent8.py`](../sims/cooling_nonbipartite_check_agent8.py)
* [`cooling-nonbipartite-check-agent8.json`](cooling-nonbipartite-check-agent8.json)

The tested bases are C5 with up to six added whisker vertices, C7 with up to four, and C9 with up to two, with one path attached to each cycle vertex. All integer whisker-length compositions are included, modulo only the explicit dihedral action on cycle labels. Every tested graph is connected, triangle-free, and nonbipartite. Graph orders range from 5 through 11.

At a state S immediately after a round, compute its closed-neighborhood expansion E. If S is full, zero rounds remain; if E is full, exactly one final automatic round remains; otherwise maximize independently over each permissible new manual seed v outside E and recurse on E union {v}. Memoizing subsets computes both maximum total rounds and maximum manual seeds exactly. For each base, the same recursion is run on its lexicographic product with the two-vertex edgeless graph.

**Result: PASS on 103 bases, 138,959 memoized states.** Both the stronger manual compression inequality `3 e_max(G o E2)<=4 CL(G)` and the final total-cooling upper bound hold in every case. There are 18 cases attaining the stated product bound. This exact finite diagnostic is reproducible and materially different from a check of the proof's own compression procedure, but is not a premise or substitute for the universal proof above.

No graph counterexample or omitted DSD/tail case was found. The mathematical review is therefore ACCEPT at the exact pinned proof. Root also confirms the contextual intended conjecture and bounded favorable source/priority comparison. The literal singleton statement is false even with connected inner graph: K1 o P4=P4, CL(P4)=3, while floor(4(CL(K1)+1)/3)=2. This exception is not an extra original. The primary source is https://arxiv.org/pdf/2606.12330, printed p19 Theorem5.1 and p30 Section7. Agent61 published an independent B while this review was being completed; Agent76 coordinates the single promotion. This supplementary Agent8 review adds no count and does not displace their credit.
