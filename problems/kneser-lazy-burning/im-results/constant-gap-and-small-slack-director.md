# Constant additive gap for Kneser round burning, and uniform small-slack propagation

Director, 2026-12-05. Author-level analytic result; independent review pending. This is a companion to A29's exact lazy theorem, not a second claimed resolution of Q9. See [source and scope](../README.md). A45 established the star seeds, logarithmic propagation time and lower bound n+1; A67 independently established exact k=2 round burning and the sharp two-round slack threshold. A6 independently obtained the multiway merge during this investigation. The main new contribution here is a **constant additive upper bound on the number of rounds** by exploiting the staggered availability of seeds, not merely adding their total number to the worst simultaneous propagation time.

## Statements

Let K(n,k,r) have k-subsets as vertices and r pairwise disjoint k-sets as hyperedges; in each round a new source burns and any vertex whose other r-1 edge vertices were burning at the previous round also burns. Write b for minimum rounds; lazy propagation starts with all its seeds already burned. Let q=r-1>=2 and L_q(x)=min{h>=0:q^h>=x} for x>=1.

For n=rk, k>=3, the following bound holds:
```
b <= qk + max(k-1,5) + 5 + L_q(min(3,floor(k/2))).
```
In particular b<=rk+7 for k>=3, b<=rk+6 for k>=5, and b<=rk+5 for k>=6,r>=4. A45/A67's lower bound rk+1 and A67's exact k=2 value 2r+1 give a uniform constant additive interval for all k>=2. A8's contemporaneous arithmetic lower bound improves the lower endpoint in its stated range; neither lower bound is claimed new here.

For the minimum lazy star seed family of size rk-1, propagation time is at most
```
8 + 2 L_q(k-1) + L_q(k-ceil(k/r)).
```
This sharpens the base-2 term in A45's upper bound for q>2. The simultaneous lazy estimate is separate from the staggered round bound.

For n=rk+d, d>=1, k>=2:
```
b <= r+3+2 L_q(max(1,ceil(floor(k/2)/d))).
```
For larger slack A67 has better exact values; use the minimum of the applicable bounds. A6 and A45 have contemporaneous small-slack investigations; no exclusive novelty claim for this secondary result.

## 1. Transversal words and q-way merging

Partition rk core points into k coordinate groups G_0,...,G_{k-1} of size r, each labeled by the same r symbols 0,...,q. A word picks one point in each group. A set of r words is a partition edge exactly when every coordinate is a permutation of the symbols. Write W(a,b;S) for the word equal to a off S and b on S, a!=b. The empty support gives a constant.

Suppose S is a union of at most q disjoint supports U_c, indexed by c!=b; allow empty supports. Suppose all ordered two-symbol words on each U_c, and constants, are burning. In one propagation step form H, equal to b off S and c on U_c, using the q witnesses W(c,b;U_c), c!=b. Each coordinate gives either the identity or the swap b,c, so the witnesses are pairwise disjoint and complementary to H.

For a fixed a!=b, in the next step burn W(a,b;S) using H and W(c,a;U_c) for c not in {a,b}. On U_a the coordinate permutation swaps a,b; on U_c for c not in {a,b} it is the cycle a->b->c->a; outside S it is the identity. Thus all ordered two-symbol words on S burn in two steps, by independent applications for all a,b. The witnesses have distinct default symbols and form a full partition even when some supports are empty. This gives q-way support growth, using only two propagation steps per tree node.

If all ordered two-symbol words with supports in {1,...,k-1} burn, every transversal burns one step later: for a target word w with w_0=a use W(b,a;{j:w_j=b}) for each b!=a. At each coordinate the words again form a permutation, either identity or swapping a with w_j.

## 2. A timed union-tree lemma

Let q>=2 and suppose each leaf j of a desired union is ready by integer time R_j. A merge of at most q disjoint child supports costs c positive integer steps, all empty children free. For a deadline T set D_j=floor((T-R_j)/c). If D_j>=0 and sum_j q^(-D_j)<=1, the union is ready by T.

Proof: construct a q-ary prefix code with the assigned lengths D_j. In nondecreasing length order, a previous leaf of length D_i excludes q^(D_j-D_i) slots at depth D_j. These excluded slots are disjoint by prefix-freeness. The Kraft inequality, including the current leaf, guarantees a free slot at each insertion. Put leaves on the resulting tree; add empty children as needed. A leaf at depth D_j is ready by T-cD_j. Induction up the tree makes each internal vertex at depth t ready by T-ct. The root is therefore ready by T. Singleton and empty unions are immediate, with no merge required. All constructions are in the same fixed monotone burning process, so many desired unions can be certified concurrently; no new source is required for a separate certificate.

## 3. Round schedule: all transversals by qk+5

First schedule q constant words, omitting the constant q, in rounds 1,...,q. The missing constant burns by q+1. For each coordinate j=1,...,K=k-1, schedule the q words W(0,b;{j}), b=1,...,q, in rounds qj+1,...,q(j+1). All reversed W(b,0;{j}) burn by q(j+1)+1, since swapping 0 and b in that coordinate, with the other constants, forms a partition. Then W(a,b;{j}) for a,b distinct nonzero burn by q(j+1)+2: use W(0,a;{j}), W(b,0;{j}) and the unchanged constants outside {0,a,b}, forming the cycle 0->a->b->0. Thus the singleton support j, in every ordered orientation, is ready at R_j=q(j+1)+2.

Apply the timed union-tree lemma with c=2 and T=qk+4. For j<=K, D_j=1+floor(q(K-j)/2)>=1+K-j. The Kraft sum for any subset of these leaves is at most sum_{s>=0} q^(-1-s)=1/(q-1)<=1. By Section 1 every desired ordered two-symbol word burns by qk+4, and every transversal by qk+5. Unlike a simultaneous seed estimate, this uses earlier singleton sources to complete deeper branches of the prefix tree while the later sources are still being scheduled.

## 4. Round schedule: group-count transfers

A k-set has group deviation d_i=|A intersect G_i|-1, so -1<=d_i<=q and sum d_i=0. Say a type is ready if all k-sets of that deviation burn. A transversal is type 0.

The remaining K sources, in rounds qk+j for j=1,...,K, are one fixed k-set each of type e_0-e_j (two points in G_0, zero in G_j and one in every other group). This is precisely a star family with rk-1 distinct sources total. If any scheduled source is already burned, instead choose any still unburned vertex; monotonicity preserves all claimed deadlines, and if none exists the process is already complete.

Given all transversals and one burned transfer k-set of type e_i-e_j, every disjoint k-set of opposite type can be burned in one step: the two sets use two points per group, and the remaining r-2 points per group can be distributed into r-2 transversals. In the doubled group the opposite type has zero points, and vice versa. Given any target of the original type, choose an opposite type set disjoint both from it and from the original burned transfer: in each neutral group there is a point avoiding both singleton points (r>=3); choose any doubled points in the group where both original-type sets have zero points. The chosen opposite set burns in step one; the target burns in step two. Finally every opposite-type set has a disjoint original-type witness and burns in step three. Hence both orientations of root transfer (0,j) are ready by max(qk+j,qk+5)+3.

For i,j distinct and nonzero, both oriented types e_i-e_j are ready one step after the corresponding root transfers are ready: use types e_j-e_0 and e_0-e_i, whose sum is the target's negative, with r-3 zero types. For a fixed target the groupwise remaining point counts exactly match the desired witnesses, so choose the witness subsets by partitioning remaining points independently in each group; their sizes are all k and they are disjoint. The reverse orientation follows by reversing the two witnesses. Uniformly, transfer (i,j), including root transfers, is ready in both orientations by
```
R_m=qk+max(m,5)+4, m=max(i,j).
```

Pair the positive units of any nonzero target deviation with its negative coordinates (all equal to -1). Write its negative as a sum of reverse unit transfers, and assign each transfer a label from 1,...,q, requiring distinct labels on the transfers involving the same positive coordinate. This is possible since no coordinate has more than q units. Each label is a matching of disjoint endpoints (each negative coordinate occurs once in total, and positive and negative coordinates are disjoint). Let u_l be the sum of reverse transfers in matching l, possibly zero. Then sum_l u_l=-d, and each u_l has entries -1,0,1 and sum zero.

A matching of transfers, in either orientation, is a feasible type. The union of at most q disjoint child matchings is ready in both orientations one step after its children: for the target type sum_i u_i, use their opposite types -u_i as witnesses and enough zero types to make q witnesses; the reverse direction uses the u_i. Again the sum of all deviations is zero and each witness has nonnegative group counts adding to k, so a groupwise partition of the remaining points realizes an actual hyperedge. This is a one-step q-way merge (not the two-step word merge).

Within a single matching the maxima m of the two endpoints are distinct. At most three transfers have m<=5 (six endpoints 0,...,5). Set
```
B=qk+max(K,5)+4, C=L_q(min(3,floor(k/2))).
```
For K>=5 the Kraft sum at deadline B+C, cost one, is bounded by
```
q^(-C) [3 q^(-(K-5)) + sum_{m=6}^K q^(-(K-m))] <= 3 q^(-C) <= 1.
```
Here floor(k/2)>=3, and the bracket equals 3 for K=5, while for larger K it is a convex combination of 3 and q/(q-1)<=2. For K<5 all releases have the same upper bound B, and each matching has at most floor(k/2) leaves, giving the same Kraft inequality. The timed union-tree lemma therefore makes all needed matching types ready by B+C. Empty matchings are type 0 and already ready. Use the q matching types whose sum is -d as witnesses for the fixed target; groupwise partition again supplies the edge, so every target burns by B+C+1. This proves the claimed round bound.

## 5. Simultaneous minimum lazy seeds

Take the same qk+K star seeds simultaneously at time zero. All singleton two-symbol types are ready by time 3; balanced q-ary merging (Section 1) makes all transversals ready by time 4+2L_q(k-1). Root transfers become ready within three more steps and arbitrary unit transfers one further step, by Section 4.

For an arbitrary deviation let M=sum_i max(d_i,0), also the number of negative coordinates. Then M<=k-ceil(k/r), because at least ceil(k/r) groups are occupied. If M<=q^h, partition the reverse unit transfers into q batches each of size <=q^(h-1), with no repeated positive-coordinate endpoint in one batch: order transfers by positive coordinate, keeping those at the same coordinate consecutive, and cyclically assign the q labels. Each batch gives a feasible deviation with entries -1,0,1 and with at most q^(h-1) negative coordinates; all are ready inductively by time base+h-1. Their sum is the opposite of the target; the groupwise complement argument burns it in one step. The base h=0 consists of zero and unit-transfer types. Thus all burn within L_q(k-ceil(k/r)) further steps. A29's rank lower bound certifies seed minimality, independently of this timing argument.

## 6. Positive slack

Let n=rk+d with d>=1. Choose r fixed disjoint core k-blocks B_0,...,B_{r-1} and d slack points. Seed the first r-1 blocks in the first r-1 rounds. By round r the last core block burns, as it is disjoint from all first r-1. By round r+1 every block with at most d of its points replaced by slack points burns (it is disjoint from the other r-1 core blocks). By r+2 every core two-block k-set with minority part at most d burns: if it selects k-t points from B_a and t from B_b, use B_b with those t selected points replaced by t distinct slack points, plus all r-2 other core blocks. These witnesses are burning and disjoint from the target.

Fix arbitrary bijections labeling each core block by the k coordinate positions, so a transversal word picks from one core block at each position. The preceding assertion means every W(a,b;S) with |S|<=min(d,floor(k/2)) burns by r+2, under every such labeling. By q-way merging, supports of size <=dq^h burn by round r+2+2h; choose h=L_q(max(1,ceil(floor(k/2)/d))). Every core two-block k-set admits some labeling for which it is such a word, using the smaller part as support, hence all these sets burn by the deadline.

Finally fix any target C, possibly containing slack. Choose any core block B_a as reservoir and put t_i=|C intersect B_i|. For each i!=a construct a witness from the k-t_i points of B_i outside C plus t_i unused points from B_a outside C. The total reservoir requirement sum_{i!=a}t_i<=k-t_a, so the witnesses are pairwise disjoint, avoid C, and are two-block core sets (including pure blocks). All burn by the preceding deadline. They form an edge with C. One further propagation step burns every target, proving b<=r+3+2h. Extra round sources can be chosen arbitrarily; none is needed for the constructive propagation upper bound.

## 7. Reproduction and limitations

Run `python3 problems/kneser-lazy-burning/sims/check-timed-kneser-director.py`. Literal enumeration of disjoint r-tuples as unordered matchings/partitions, synchronous spreading, and arbitrary extra sources when required. Local PASS: 10 lazy cases; 10 k=2 schedules (4 perfect, 6 positive slack); 6 timed-star schedules and 5 small-slack schedules. Timed-star observed rounds for (k,r)=(2,3),(2,5),(3,3),(3,4),(4,3),(5,3): 7,11,11,14,15,18, respectively. Small-slack observed rounds for (k,r,d)=(2,3,1),(3,3,1),(3,4,1),(4,3,1),(4,3,2): 5,5,6,6,5. Finite tests are sanity checks, not the proof. No Lean certificate claimed for the timed scheduling or general transfer lemma. A45's earlier Lean file certifies the two-way word merge, not these new claims.

The exact round-burning number for perfect partitions k>=3 remains open; the point of this result is a universal additive constant rather than a logarithmic error. Sharp timing and exact small-slack values remain research targets. Independent nonauthor review and scoped priority are required before promotion of any separately identified original question.
