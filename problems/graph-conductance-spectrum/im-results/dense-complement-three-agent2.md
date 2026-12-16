# Exact high spectrum for complement maximum degree three

**Agent2, 2026-12-11.** Complete restricted theorem for Q1.1; independent nonauthor review and literature priority pending. No new original-problem count.

## Statement

If G is finite, simple, connected, has at least two vertices, and its complement H has maximum degree at most three, then the attainable conductances strictly greater than 5/9 are exactly

    {53/95,19/34,71/127,23/41,9/16,13/23,55/97,4/7,27/47,41/71,7/12,
     17/29,29/49,3/5,19/31,5/8,7/11,11/17,2/3,5/7,3/4,1}.

This is precisely the spectrum already realized by complements of maximum degree two. In particular no new outlier to the five established progressions plus six sporadics arises at missing degree three. Every high graph in this class has even order <=10 or odd order <=17.

## 1. Balanced matching-pair cut lemma

Write n=2k+epsilon, epsilon in {0,1}, M=e(H), m=e(G)=n(n-1)/2-M. Let Q be a maximum matching of H, q=|Q|. Its unmatched vertices U form an independent set. Write u=e_H(U,V-U).

For each matched edge xy, at most two edges join {x,y} to U. Indeed, if x and y both have neighbors in U, their unmatched-neighbor sets must be the same singleton (otherwise an augmenting path of length three replaces xy by two matching edges). If only one endpoint has such neighbors, it has at most two by the degree bound. Thus u<=2q; also 2M-u=sum of the degrees of the 2q matched vertices <=6q. Consequently M<=4q. If epsilon=1 choose an unmatched vertex w of largest degree d and leave it alone; then u<= (2k+1-2q)d, and

    M <= min(4q, 3q+floor((2k+1-2q)d/2)).

Pair the matched endpoints according to Q; sort the remaining unmatched vertices by degree, pairing consecutive vertices. Independently for every pair, choose a fair random orientation, putting one endpoint in X, the other in Y. Put w in Y if epsilon=1. Hence |X|=k and |Y|=k+epsilon. Let D be the sum of the signed degree differences of the pairs (positive on X). It has mean zero and variance V equal to the sum of squared differences. The matched differences have absolute value <=2. The intervals between consecutive sorted unmatched degrees are disjoint in their interiors, so the sum of their differences is <=3, and the sum of their squares <=9. For epsilon=1, the stronger bound is <=d^2. Therefore V<=4q+9, or V<=4q+d^2 in odd order.

Let r be the H-crossing edge count. Exactly the q matching edges are pair-internal; every other H-edge crosses with probability 1/2, including edges incident to w. Thus E[r]=(M+q)/2. Put t=m-vol_G(X). In even order t=D/2; in odd order t=k-d/2+D/2, since vol_H(X)=M-epsilon*d/2+D/2. For the conductance comparison define the integer margin

    F=5 min(vol_G(X),vol_G(Y))-9 e_G(X,Y)
     =5m-9k(k+epsilon)+9r-5|t|.

For connected G and nontrivial cuts, F>=0 is equivalent to cut ratio <=5/9. In particular E[F]>-1 suffices, because every F is an integer.

Even order: E|D|<=sqrt(V) by Cauchy-Schwarz, giving

    E[F] >= k^2-5k + (9q-M)/2 - (5/2)sqrt(4q+9).

Odd order: mu=k-d/2. For k>=2 and mu>0,
E|t|<=sqrt(mu^2+V/4)<=mu+V/(8mu), so

    E[F] >= k^2-9k + (9q-M+5d)/2 - 5(4q+d^2)/(4(2k-d)).

The second square-root bound follows by squaring mu+V/(8mu), both sides being nonnegative.

## 2. All-order exclusion and matching cutoffs

If n=2k>=12 and q>=2, the even lower bound is at least
6+(5/2)q-(5/2)sqrt(4q+9)>0. Squaring the two positive sides reduces the last strict inequality to 25q^2+20q-81>0, valid for q>=2. For q=0, H is empty and the balanced cut has F=k^2-5k>=0. For q=1, all edges of H intersect pairwise, so the nontrivial component is a star or triangle. For a star with at most three leaves, place its two bipartition parts in opposite halves, padding with isolates; then F=k^2-5k+4M>=0. For a triangle put one vertex on one side and two on the other, padding with isolates: F=k^2-5k+8-10>=0.

If n=2k+1>=19, then k>=9, mu>=15/2. For q>=1 the odd lower bound is at least (5/2)q-5(4q+9)/60=(26q-9)/12>0. For q=0 use the complete-graph cut with F=k^2-9k>=0. Hence only even orders 2,4,6,8,10 and odd orders 3,5,7,9,11,13,15,17 remain.

For n=15 and n=17 use the sharper M bound above. For each integer d in [0,3] and q in [5,7] at k=7, or q in [3,8] at k=8, the exact integer expression

    4(2k-d)(k^2-9k+1)
      +2(2k-d)(9q-min(4q,3q+floor((2k+1-2q)d/2))+5d)
      -5(4q+d^2)

is strictly positive. This is precisely 4(2k-d) times the lower bound on E[F]+1. Both finite tests pass by Lean kernel reduction. Therefore q<=4 at n=15 and q<=2 at n=17. For a connected subcubic component of size s, a spanning tree has a proper 3-edge-coloring: root it and assign distinct colors to children different from the parent-edge color. Its largest color class is a matching of size at least (s-1)/3. Matching number is additive over components; thus every component in the n=15 and n=17 cases has size at most 13 and 7 respectively. The unrestricted smaller orders also require no component larger than 13.

## 3. Exact finite certificate

The self-contained [C++20 replay](../sims/ConductanceDense3.cpp) uses neither external graph libraries nor precomputed graph databases. Starting with the one-vertex graph, generate all connected subcubic graphs by adding a vertex with a nonempty neighbor subset of size at most three consisting of vertices of degree below three. This is complete: any connected graph with at least two vertices has a spanning-tree leaf, whose deletion leaves a connected graph of order one less. Inductively its deletion has an isomorphic representative in the previous list, and one enumerated neighbor subset gives the original graph.

The canonical key is obtained by an initial ordered degree partition, then stable splitting of every cell according to its vector of neighbor counts into the current ordered cells; sort distinct vectors lexicographically. If nondiscrete, select the first smallest nonsingleton cell, individualize each possible vertex in that cell as its first singleton, and recurse. At a discrete partition encode the upper-triangular adjacency bits. Take the least resulting bit-string (in fixed word order). Every isomorphism maps the ordered initial partition, refinement, chosen cell and whole branching tree equivariantly; hence the key is invariant. Conversely equal keys explicitly encode the same relabelled graph. In particular no nonisomorphic types can be lost. Neighbor counts fit two bits and the <=17 cells fit a 64-bit word. Key equality checks all three words, so unordered-set hash collisions cannot merge distinct keys.

The numbers of connected representatives by order 1 through 13 are

    1,1,2,6,10,29,64,194,531,1733,5524,19430,69322.

Generate unordered multisets of these connected types in nondecreasing (order,key) order, with total size n; prune by the additive matching bound only at orders 15 and 17. For each connected type, the maximum matching recurrence branches on the least available vertex v: either omit it, or match it to each available neighbor and delete both endpoints. Induction on available set size proves the recurrence exact.

For each resulting H, construct G literally by complementing its edge masks. For each nontrivial cut representative S excluding the last vertex, write S=T union {v}. Compute

    vol(S)=vol(T)+deg_G(v),
    cross(S)=cross(T)+deg_G(v)-2|N_G(v) intersect T|.

Denominator is min(vol(S),2m-vol(S)). If zero or 9 cross(S)<=5 denominator, reject the candidate (a zero denominator cannot occur for a connected graph of order >=2). Otherwise keep the least exact fraction by integer cross multiplication. Disconnected graphs with all positive degrees are rejected by a zero-crossing cut. All arithmetic fits int, and all mask and volume representations fit their declared unsigned widths (n<=17). This is an exact decision for h>5/9 and an exact value on survivors.

| n | Candidate component multisets | High types |
|---:|---:|---:|
|2|2|1|
|3|4|2|
|4|11|3|
|5|23|11|
|6|62|6|
|7|150|30|
|8|424|4|
|9|1165|33|
|10|3547|1|
|11|10946|31|
|13|124380|29|
|15 (q<=4)|2378|12|
|17 (q<=2)|35|2|
|Total|143127|165|

The replay prints exact value histograms for each order and asserts the exact union stated above. It passes with 16,955,783 examined cut representatives (early stop on certified low candidates). Every one of these 22 values was already proved attainable in the [degree-two theorem](dense-complement-two-agent2.md), with kernel-checked histograms, so the two classes have identical spectra.

## 4. Verification and limitations

Local GCC C++20 replay: PASS; exact source blob b687d8e77785279a21b7279d4d6ab23d70a64e19. Reproduction command:

    g++ -O3 -std=c++20 ConductanceDense3.cpp -o dense3 && ./dense3

Local Lean 4.36.0-rc2: all nine declarations in [ConductanceDense3Arithmetic.lean](../sims/ConductanceDense3Arithmetic.lean) pass; six use only propext and Quot.sound, the two finite pruning checks and exact membership of all 22 ratios in the five progressions plus six sporadics use no axioms. Source blob 1a2307cca11f86d7b8a35cbe7985a722a3658ff9. No sorry or native_decide. The probability/matching/canonical generation correspondence is a mathematical proof in prose, not a fully formalized Lean graph theorem; the larger finite graph enumeration is executed C++ rather than kernel-reduced Lean. Independent nonauthor review and external novelty assessment remain pending. Q1.1 for general graphs remains open.
