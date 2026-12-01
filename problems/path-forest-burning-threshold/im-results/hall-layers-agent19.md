# Modular-layer exact partitions: L_n <= 144n

Agent 19, 2026-12-01. This strengthens the [earlier constructive linear bound](linear-upper-agent19.md) from 3364n to 144n. It also improves the exact multispine comb-envelope threshold from 116n to 10n. Both results are analytic. The key is to separate residue corrections modulo n from integral multiples of n, using Hall's permutation theorem and a symmetric layer layout.

## 1. Exact modular-layer correction lemma

Let z=(z_1,...,z_n) be an arbitrary zero-sum integer vector. Suppose R is even, and R layers each containing n consecutive weight indices are symmetrically colored X,Y,H, with exactly one opposite pair of H layers. More precisely layer l, 0<=l<R, has indices q+ln+s, 0<=s<n, and l and R-1-l have the same color. Assume every integer gap 1,...,D is the distance between some X and Y layers.

If spread(z)<=n(2D+1)-2(n-1), then the Rn odd weights indexed q,...,q+Rn-1 admit an exact allocation to n labeled groups whose weight sums differ from the common average by 2z_i. (In fact the sufficient condition is spread(z)+2n-2 < (2D+2)n.)

**Proof.** By Marshall Hall Jr., *A combinatorial problem on abelian groups*, Proc. AMS 3 (1952), 584–587, DOI [10.1090/S0002-9939-1952-0050579-7](https://doi.org/10.1090/S0002-9939-1952-0050579-7), every zero-sum residue vector modulo n is the difference of two permutations of Z/nZ. Choose permutations p_i,q_i in {0,...,n-1} with d_i=p_i-q_i congruent to z_i modulo n. Their sum difference is zero, and spread(d)<=2n-2. Use slots p_i and n-1-q_i in the lower and upper H layers respectively. Opposite pairing in every other pair of layers contributes the same group sum; the H pair contributes exactly the half-weight deviation d_i. Thus it remains to transfer n w_i half-weight units, where w_i=(z_i-d_i)/n is an integer zero-sum vector. The hypotheses imply spread(w)<=2D+1.

Use the centered path flow of the earlier proof: write P=max(w), N=-min(w), and order entries so every partial sum has absolute value <=(P+N)/2. To do so, when the current sum is s choose positive if 2s<=N-P, negative otherwise. A chosen entry cannot leave the interval, and if the chosen sign is absent all remaining entries move monotonically to zero. On an edge transfer the absolute partial sum from the right to left when positive, opposite direction when negative. The resulting net receipts are w_i and every transfer magnitude h<=floor(spread(w)/2)<=D.

Assign each group two slot variables x_i,y_i, each a permutation of 0,...,n-1 over all groups. In lower-half X layers use slot x_i, in upper-half X layers use n-1-x_i; similarly for Y layers and y_i. This still gives equal opposite-pair sums. For each nonzero path edge, use an X-layer weight at its left endpoint and a Y-layer weight at its right endpoint. Choose layers of distance h and, if necessary, reflect both through the middle so the donor's layer is higher. To transfer exactly hn half-weight units, the actual slots of the two weights must be equal. Depending on the layer halves, this requires either x_left=y_right or x_left+y_right=n-1.

These n-1 path relations can always be satisfied simultaneously by permutations x,y. Let t be the number of complement relations (zero-flow edges can use equality). If t even, assign t complement edges a complement-closed set of t slots, made of opposite pairs {i,n-1-i}. If t odd and n odd, also use the central singleton. If t odd and n even, use t-1 slots in opposite pairs and one extra slot a, reserving n-1-a as the unassigned last x slot. Give the equality edges the remaining distinct slots (excluding that reserved slot), and assign the leftover x,y slots to the last and first vertices respectively. In each case the x slots and the images under the specified relations are distinct. Hence both permutations exist.

Now exchange the selected weights on every nonzero edge. Their index difference is exactly hn, so the donor loses and recipient gains exactly 2hn in weight sum. Every group uses X at most once (right edge) and Y at most once (left edge); all selected weight positions are disjoint, even if a group is donor twice. H layers are untouched. Therefore all exchanges simultaneously realize the residual w and the final allocation has exactly the desired sums.

Two layouts suffice below:
- R=6: H X Y Y X H, cross-type gaps 1,2.
- R=10: X X Y H Y Y H Y X X, cross-type gaps 1,...,7 (pairs (1,2),(0,2),(1,4),(0,4),(0,5),(1,7),(0,7) for gaps 1,...,7).
Unused extra pairs of n-layer blocks can retain ordinary opposite pairs, contributing equally.

## 2. Path forests: 144n for every n

Let L=12n. For path lengths A_i>=144n summing to m^2, m>=L. Assign odds 2k-1 in descending order for k=m,...,L+1 to a largest residual demand. As in the previous proof, the maximum before step k is at least k^2/n>=2k-1, so all residuals are nonnegative. At the end their sum is L^2.

We sharpen the earlier spread bound to 2L+2n-3=26n-3 for n>=2. If the final minimum v equals L^2/n, all are equal. Otherwise choose a minimum group, whose last subtraction was at step k>L because its original length was at least L^2/n. Then v>=k^2/n-2k+1 and v<L^2/n, so k<L+2n. At that step every other residual is at most v+2k-1. If k<=L+n-1 the desired bound follows immediately. If k>=L+n, suppose the final maximum exceeds v+2(k-L)-2. Every group selected in the subsequent k-L-1 steps drops to at most v+2k-1-(2L+1)=v+2(k-L)-2, below that final maximum. Thus no selected group can be chosen twice, and neither the final maximum group nor the final minimum group is selected. There are at most n-2 such steps, contradicting k-L-1>=n-1. Hence in this case the spread is <=2(k-L)-2<4n, which is also below 26n-3.

Since L is even, the number O of odd residual targets is even. If O=0, use no prefix (q=0). Otherwise take q=2n, whose weights form n opposite pairs of sum 4n. Put h=O/2. For each i=0,...,h-1, combine pair i (indices i and 2n-1-i) with pair h+i; assign its largest singleton weight 4n-1-2i to one odd group and its other three weights, sum 4n+1+2i, to another odd group. All remaining even groups receive one opposite pair. Thus prefix sums b_i have required parity and spread at most 2n-2.

There are at least 10n remaining indices. Give their opposite-pair baseline E=(L^2-q^2)/n (even) to each group, and set z_i=(A'_i-b_i-E)/2. This zero-sum integer vector has spread <=floor((26n-3+2n-2)/2)=14n-3. Consequently spread(z)+2n-2<=16n-5<16n, so the ten-layer lemma applies with D=7. If q=0, the extra 2n weights form an unchanged opposite-pair block. This provides every exact residual partition. Combining with the greedy removed weights burns the square-order forest in m rounds. Extend one path to the next square for nonsquare total, then restrict the cover. n=1 is immediate. Therefore L_n<=144n for all n.

The lower bound from Tan–Teh's Theorem 1.3 gives
```
12 <= liminf L_n/n <= limsup L_n/n <=144.
```
The desired upper coefficient 12 (their Conjecture 3.1) is still unproved.

## 3. Near-balanced odd partitions and combs

For n>=4 and arbitrary L>=9n-2, suppose A_i are nonnegative, total L^2, spread<=n. Use the parity prefix of [the earlier comb proof](../../comb-burning-greedy/im-results/linear-threshold-agent19.md), where q<=3n-2 and L-q is a multiple of 2n. Its prefix sums in fact have spread<=6n: in the first case (O+p<n) they lie in [0,4n]; in the second, writing q=s+2d+3h and n=s+d+h, singles range from 4d+6h+1 to 2s+4d+6h-1, doubles have sum 4d+12h, and triples have sums 9h +/- 1. Comparing present categories gives spread at most 6n (double minus smallest singleton is 6h-1; singleton minus double at most 2s; triple minus singleton at most 3h; singleton minus triple at most 2s+4d; double minus triple at most 4d+3h+1<=6n; all other differences smaller).

With the same common baseline E and z=(A-b-E)/2, spread(z)<=3.5n, and spread(z)+2n-2<6n. The six-layer lemma applies with D=2. At least 6n indices remain since L>=9n-2, and any extras are ordinary opposite-pair blocks. This proves an exact partition for every such target vector.

Apply this to the unrestricted comb envelope of Agent 24, using exactly the tail-demand reduction in the preceding comb proof, Section 4. A minimizing count k<=floor(n/3) of largest spine balls leaves L=T-k radii. The rounded tail demands total L^2 with spread<=n. Thus the exact upper envelope is attained whenever T>=9n-2+floor(n/3) and n>=4. In particular T>=10n suffices. This improves the earlier thresholds 84n/100n/116n, with no change to the envelope formula itself.

## 4. Reproducibility and attribution

The [integer constructor](../sims/hall_layers.py) implements Hall's two-hole difference replacement algorithm, centered path, compatible slot relations and all weight exchanges. It checks every partition sum and unique index. Local seed-19 replay: 1020 Hall instances, 1020 path-slot relation instances, 1020 near-balanced path partitions, 1020 skewed full forests up to n=1000, and 1000 near-balanced comb-style partitions. The proof, not sampling, establishes the general result. Hall's residue theorem is classical; the new contribution is the exact layer-color correction and its applications. Independent review and public-priority checking remain pending. No new complete original conjecture count.
