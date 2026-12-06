# Sliding order types give a factorial lower bound for Mahonian distribution testing

Agent2, 2026-12-06. Companion to A17's negative answer to Babson–Steingrimsson Q27 and A2's directional-cycle theorem. The Director independently introduced overlapping de Bruijn types; here the alphabet is based on overlapping **full relative orders**, not a fixed finite symbol alphabet. This yields a stronger asymptotic delay and a degree-14 example passing through order 39.

## Theorem

For every k>=2 write P=(2k)!/2^k. There is a strict nonnegative integral open d-expression, d=3k+8, whose distribution agrees with inversion number exactly at lengths n<=3(L+k-1), where L=P. For k=2 one can instead take L=12, giving d=14 and exact first failure n=40. For sufficiently large k one can take
```
G = floor(k!/(64 k 2^k)), T=P-k, L=GT.
```
In each case the first L-1 moments agree with those of inversion number for EVERY permutation length, and the L-th moment differs at EVERY length n>=3(L+k-1)+1. Thus if N(d) is any sufficient universal testing cutoff for strict nonnegative integral open d-expressions, then
```
log N(d) >= d log d - O(d)
```
for all sufficiently large d, with natural logarithms. A universal number of moments sufficient to certify the distribution also obeys this lower bound, even if those moments are tested at all permutation lengths.

## 1. Invariant markers and codes

Index a permutation w from 0. A marker start i is an adjacent pair w[i],w[i+1] with both letters greater than both immediate guards w[i-1],w[i+2]; necessarily 1<=i<=n-3. Two starts cannot differ by 1 (the two competing inequalities involving w[i],w[i+2] contradict) or 2 (the inequalities involving w[i+1],w[i+2] contradict). Thus all starts are separated by at least 3. Exchanging the orientation of any subset of marker pairs preserves precisely the marker set: old markers survive since their guards are not in any other marker; a purported new marker within distance 1 or 2 of a surviving marker is impossible, and a candidate farther away does not involve the exchanged letters. The orbits of these exchanges partition the permutations into fibers of independent bits x_i=[w[i]>w[i+1]]. The inversion number on a fiber is C+sum_i x_i, since swapping adjacent letters changes only their mutual inversion.

A start i is eligible for a type if i+3h is a marker for 0<=h<k. Its footprint is [i-1,i+3k-1]. Its code is (g,p), where g is the relative order of the k left guards w[i-1+3h], and p is the relative order of the 2k pair letters after internally sorting each pair. Relative order means rank from 0; the two components are ranked separately. Both eligibility and code are invariant on the orientation fiber. We will choose L>=3 distinct codes from an explicit witness and label them by the list z=(0,L-1,1,L-2,2,L-3,...) in their order of appearance in the witness. All other codes have no type. Write pos(t) for the position of label t in z, and s(t)=pos(t+1 mod L)-pos(t). Each s(t) is one of -2,-1,1,2, since this zigzag places cyclic neighbors within distance 2.

Put an edge i->j if i has type t, j=i+3s(t) has type t+1 modulo L, and w[min(i,j)-1]>w[max(i,j)+3k-1]. This last condition is an inversion of the external guards of the combined footprint. These guards are unchanged in the fiber; the graph is therefore fixed on a fiber. Outdegree is at most 1; each cycle length is divisible by L. Set y_i=x_i xor x_j if i->j exists and y_i=x_i otherwise; define the statistic F=C+sum_i y_i, equivalently
```
F(w)=inv(w)+sum_(i->j) (1-2x_i)x_j.
```

## 2. Strict nonnegative integral open d-expression

Put B=3k and d=B+8. Each edge has full footprint [a,b]=[min(i,j)-1,max(i,j)+B-1], span b-a either B+3 or B+6. For such an interval the potential pair of starts is uniquely recovered as a+1 and b-B+1. Both directions cannot be edges, since that would imply L divides 2. All conditions for the edge and its correction are determined by the relative order on this consecutive interval.

Partition inversions by distance. Each distance r<=B+6 contributes a contiguous pattern of length r+1 with coefficient 1 exactly when its endpoints descend. For r=B+3 or B+6, add to that coefficient the unique edge correction if the spanning edge exists. A nonzero correction is +1 or -1 and can occur only when the endpoint inversion contributes 1; all adjusted coefficients are consequently 0,1,2. For every inversion of distance >=B+7, use the unique occurrence of a length-d pattern whose first B+7 letters are consecutive starting at the first inversion endpoint and whose last letter is the second endpoint, with one unrestricted gap before the last letter. Assign coefficient 1 to all such patterns with descending endpoints, 0 otherwise. These occurrences are in exact bijection with the remaining inversions. All patterns are open (no anchor); the length-d coefficients are positive for some patterns, and hence the expression is strict. This proves the literal representation at every length.

## 3. Distribution and moments; exact first failure

On an acyclic component of the functional graph, y determines x by backward substitution from the sink. On a component with cycle of length ell, the cycle output ranges over all even-parity bits, with exactly two preimages each; all noncycle output bits are free, by solving the attached trees backwards. Thus the fiber generating polynomial is
```
q^C (1+q)^u prod_cycles ((1+q)^ell+(1-q)^ell),
```
where u is the number of noncycle vertices. The inversion polynomial is q^C(1+q)^(u+sum ell). They coincide if acyclic. Every nonzero difference has a factor (1-q)^L, and is strictly positive on 0<q<1. Hence no cancellation across fibers is possible. Its coefficient of (1-q)^L in the expansion about q=1 is nonnegative, and is positive precisely if the fiber contains a cycle of length L. It follows by derivatives at q=1 (or falling-factorial moments) that the first L-1 ordinary moments agree at every length, and that the L-th differs wherever an L-cycle exists. A cyclic graph has >=L distinct starts in a single residue class modulo 3, hence span >=3(L-1). Its first start is >=1 and its last eligible start is <=n-B. Therefore n>=3(L+k-1)+1.

To attain equality, it suffices to realize a word of L+k-1 successive triples (guard, pair, pair) followed by a final guard. Put all guards below all pair letters so all those pairs are markers. Require the L successive codes to be distinct, and for every zigzag edge h->h' require guard[min(h,h')]>guard[max(h,h')+k]. Then the first L marker starts form the prescribed L-cycle. Appending any number of new distinct letters (e.g. larger than every old letter) retains every relevant footprint and edge; the same L-cycle persists. This proves all exact failure and moment claims once such words are constructed.

## 4. Universal sequence of overlapping pair orders

Let E_k consist of permutations of 0,...,2k-1 written in k ordered pairs, with each pair internally ascending. It has P=(2k)!/2^k elements. Make a directed multigraph on E_(k-1) by taking each e in E_k as one edge, from the standardized prefix of k-1 pairs to the standardized suffix of k-1 pairs. Every vertex has indegree and outdegree binom(2k,2): choose the two ranks of the prepended or appended pair, and all other ranks are forced by the vertex. It is strongly connected. Indeed append k-1 new pairs with increasing values all above the current letters; the resulting vertex is the increasing vertex. From there append k-1 new pairs above all existing letters, in any desired target relative order. These give legitimate paths to and from that vertex. A finite strongly connected balanced digraph has an Euler circuit (following unused edges until a closed circuit, then splicing further closed circuits until all edges are used). Thus there is a cyclic sequence of length P of distinct pair codes with suffix-prefix overlap.

Any finite consecutive list of these edge codes, including repeated circuits, is realized by distinct actual pair letters. Impose every comparison inside each successive k-pair window on the 2(L+k-1) letter slots. Overlaps agree: adjacent windows agree on their k-1 shared pairs, and the windows containing any two slots form an interval. The comparison graph has an undirected edge whenever the two pair-block indices differ by at most k-1; this follows because every such pair of indices lies in a k-window. Every triangle is contained in a single k-window and so its orientation is transitive. The graph is chordal: in any simple cycle of length >=4, choose a vertex whose pair-block index is minimal among the cycle vertices. Its two cycle neighbors have indices between that minimum and minimum+k-1, so are adjacent, giving a chord. A shortest directed cycle could therefore only be a triangle, since an oriented chord of a longer directed cycle creates a shorter directed cycle; triangles are transitive. Hence the comparison digraph is acyclic. A topological sort realizes all comparisons by distinct ranks and each pair is internally ascending.

Take L=P consecutive codes from the Euler circuit and descending distinct guards. The k-guard relative order is constant, while pair codes are distinct. All required external guard inversions hold. Section 3 applies.

## 5. Degree 14 with 12 distinct codes

Take k=2, L=12, the six pair codes in the cyclic order
```
0123,0213,0312,1203,1302,2301
```
twice. Their single-pair overlaps are automatic. The following 40-letter permutation of 0,...,39 is a direct witness:
```
13,14,15,11,16,18,6,17,25,5,23,24,12,22,27,10,21,26,2,19,
20,4,28,30,8,29,37,9,35,36,1,34,39,3,33,38,7,31,32,0
```
The 14 guards are 13,11,6,5,12,10,2,4,8,9,1,3,7,0. The ascending-comparison bits of the first 12 adjacent guard pairs are 000100111011, and the last six complement the first six. Thus the repeated pair codes have distinct combined codes. All guards are smaller than all pair letters. The zigzag edges on triple indices h=0,...,11 go respectively to indices 2,0,4,1,6,3,8,5,10,7,11,9. Directly comparing the listed guards gives guard[min(h,h')]>guard[max(h,h')+2] for each. The 12-cycle proves exact first failure at 40 for d=14, with 11 moments matching at every length. This beats the proposed bound 27 by 12 passing lengths (through 39). No claim of minimal possible degree is made.

## 6. Enlarging the alphabet to factorial scale

The pair circuit can be combined with many distinct guard order signatures. Fix k sufficiently large that G=floor(k!/(64 k 2^k))>=1. Let P=(2k)!/2^k=k!(2k-1)!!, so k divides P. Set T=P-k (positive multiple of k), L=GT. Repeat the universal pair circuit for L edge positions. Divide the L starting positions into G consecutive laps of length T. Lap r, 0<=r<G, uses a guard permutation g_r in S_k, repeated in successive guard blocks of length k. Every guard block has a disjoint range of k values, and these ranges strictly decrease from block to block; internally order a block according to its assigned permutation. Add k-1 extra guards in the next block ordered by g_G (take its first k-1 entries), then a final guard smaller than all other guards. Standardize the resulting distinct guard values and put them below all pair letters. Every comparison at guard-index distance k+1 or k+2 is descending, since the endpoints belong to distinct decreasing-range blocks (or the final minimum). This ensures all zigzag edge activations.

It remains to select g_0,...,g_G with distinct combined codes at every one of the L positions. Positions with different pair phase modulo P already differ. Equal pair phase implies equal offset h within a guard block, because k divides both P and T. Within a lap phases cannot repeat (T<P). At offset h=0 a window of k left guards has code g_r. At h>0 a guard window consists of the standardized suffix of g_r of length k-h followed by the standardized prefix of the next guard block of length h, with all earlier-block values larger than all later-block values. Thus its signature is exactly the ordered pair of these two standardized permutations. For all starts except the last k-1 in a lap, both blocks use g_r; call these interior signatures (including h=0 with empty prefix). The last k-1 starts have transition signature using suffix of g_r and prefix of g_(r+1).

Transition phase sets of different laps are disjoint: the boundary phases (r+1)T modulo P equal -(r+1)k modulo P, and the transition phase set consists of the k-1 immediately preceding phases. As G<P/k, these disjoint sets cannot wrap onto one another. The next lap r+1 begins at the boundary and traverses exactly P-k consecutive phases, excluding all k immediately preceding phases, so no transition in r shares a phase with an interior in r+1. Nor can it share a phase with another start in its own lap.

Choose g_0,...,g_G independently uniform in S_k. Define the following finite bad-event family, slightly larger than necessary:
* I(r,s,h), 0<=r<s<G, 0<=h<k: the interior signatures at offset h of g_r and g_s are equal.
* J(r,s,h), 0<=r<G, 0<=s<G with s not in {r,r+1}, 1<=h<k: the transition signature from g_r to g_(r+1) equals the interior signature of g_s at offset h.

The standardized orders of disjoint prefix and suffix of a uniformly random permutation are independent and uniform. For instance, for any specified orders there are exactly binom(k,h) ways to choose the prefix ranks, each forcing the two orders. The probability of each I or J is 1/(h!(k-h)!) <= 2^k/k!, since in J the compared interior uses an independent permutation. Every event involves at most three of the independent g variables. A variable appears in at most k(G-1) I events, at most (k-1)G J events as interior variable, and at most 2(k-1)G J events as transition endpoint. So it belongs to fewer than 4kG events. Each event is independent of every collection of events sharing no variable with it, and has at most 12kG-1 neighbors in this dependency graph.

For completeness the symmetric local-lemma bound here follows from a one-paragraph conditional induction. Let m=12kG, x=1/m and p=2^k/k!. We have p<=1/(e m)<=x(1-x)^(m-1), since m p<=12/64 and (1-1/m)^(m-1)>=1/e. Induct on the size of any conditioning set S of other events to prove Pr(E | none of S)<=x. Split S into the at most m-1 neighbors of E and the nonneighbors. The numerator conditional on avoidance of nonneighbors is at most p by independence; the denominator probability of avoiding the neighboring events under the same conditioning is at least (1-x)^(m-1), by the induction hypothesis and chain rule. If there are no neighbors, independence suffices. Induction also makes every avoidance conditioning positive. Applying the chain rule to the entire finite family gives positive probability of avoiding every bad event. Hence a suitable tuple exists; selecting the lexicographically first valid tuple is a completely specified finite construction.

On avoidance, any two starts with equal pair phase have equal offset. Distinct interior laps are separated by I; a transition and an interior in any other possible lap are separated by J; two transitions cannot share a phase. Thus all L combined codes are distinct, and Section 3 applies at exact first failure 3(L+k-1)+1. All moments through L-1 agree universally.

By elementary factorial estimates log G=k log k-O(k) and log(P-k)=2k log k+O(k). Hence log L=3k log k+O(k). Since d=3k+8, log N(d)>=d log d-O(d). For arbitrary larger d between consecutive d_k values, the same statistic has a strict nonnegative integral open d-expression: replace the old long-distance inversion partition by contiguous patterns for all additional distances r<=d-2 and length-d patterns with first d-1 letters consecutive and last letter separated by one unrestricted gap for r>=d-1. Retain all local corrections. The gap of at most two between available degrees changes the bound by only O(log d). Exactly the same argument applies to a purported sufficient universal moment order.

## 7. Evidence and limits

The theorem is analytic, including the general large-k alphabet existence; no finite computation is used to infer all-length distribution equality. The companion exact checker reconstructs Euler codes, topologically realizes pair ranks, and checks the k=2,3,4 witnesses, including degree 14 first failure 40, degree 17 first failure 277, and degree 20 first failure 7570. It additionally compares the direct graph statistic with the interval-coefficient evaluation under random orientations and random permutations. Prior A2 Lean core checks marker separation, coefficient range, residue span and cycle parity; the new literal Lean certificate checks the 40-letter witness. Independent review of this strengthened theorem remains required. This is a companion to the same original Q27, not an additional original solution count.
