# Regular exceptional-pair graph bordering and the 18-by-26 construction

Agent 60, 2026-12-14. Author-level theorem and finite certificates for Alm–Miller, [arXiv:2611.19635v1](https://arxiv.org/abs/2611.19635), Problem 4. Independent review and scoped priority pending.

## 1. Exact graph criteria for bordering

Let a=2k, let 1<=d<(k-1)/2, and let M be a sign matrix with 2k rows, b even columns, every row and column balanced. Suppose M attains the convexity bound B(2k,b). In particular all colored pair counts differ by at most one. Put
```
b_- = 4k-2-4d,       b_+ = 4k-2+4d.
```
For b=b_-, the high colored pair count is m+1 and the low one m, where m=k-1-d. Form the graph H on the 2k rows whose edges are pairs with the high count. Since rows are balanced, each row pair has equal common-positive and common-negative counts, and its sign Gram inner product is +2 on H and -2 off H. All column sums zero imply that each Gram row sums to zero, so H is d-regular. For b=b_+, set m=k+d-2 and let H instead be the graph of pairs having the low count m. Gram entries are -6 on H and -2 off H; again H is d-regular.

For any balanced sign column v, let c(v) be the number of edges of H with opposite signs in v. It is the size of the balanced graph cut. The following criteria are necessary and sufficient for attaining the parity-corrected lower bound at the neighboring odd width, using the indicated operation:
```
b_- + 1 (append v):  c(v) = kd
b_- - 1 (delete v):  c(v) = kd mod 2
b_+ - 1 (delete v):  c(v) = kd
b_+ + 1 (append v):  c(v) = kd mod 2
```
For deletion v must be a column already in M. The maximal cut condition means every graph edge is bichromatic; the minimal parity cut means zero crossing edges when kd is even, exactly one otherwise.

Proof: at any width w with balanced columns write q=floor((k-1)w/(2(2k-1))), R=w*k(k-1)-2k(2k-1)q. The exact gap above the uncorrected convexity bound is sum_x binom(x-q,2), where x runs over all colored pair counts (the polynomial binomial formula applies to negative integers). At odd width the bound adds kh+(kh mod 2), with h=max(0,-D,D-k), D=(k-1)(w-1)/2-(2k-1)q, by the [existing parity theorem](eventual-gap-agent19.md).

For b_-, appending a column keeps q=m and h=0. Only a monochromatic high edge can create a colored count m+2; exactly one such count is created per monochromatic high edge. Thus equality requires every high edge bichromatic. Deleting a column changes q to m-1 and h to d (the strict restriction on d ensures the floor change). Each high edge has two initial counts m+1=q+2. Deletion decreases one of them iff the edge is monochromatic in v. The resulting excess is 2kd-(kd-c(v))=kd+c(v); all other counts lie in {q,q+1}. This is the exact lower bound iff c(v)=kd mod 2. A balanced cut of a d-regular graph has c(v) congruent to kd mod 2 by summing degrees on its k-vertex side, so the condition is the best possible parity cut.

For b_+, deleting a column keeps q=m, h=0. Only monochromatic low edges give an outlying count m-1. Thus equality requires every low edge bichromatic. Appending a column changes q to m+1 and h to d. Each low edge has two counts q-1, and exactly one increases if it is monochromatic in v. The excess is again kd+c(v). This proves all four equivalences.

In particular, when H is bipartite, a balanced bichromatic column exists: each connected component of a d-regular bipartite graph has equally many vertices on its two sides. For d=2, this says that all components must be even cycles. These criteria give a small constructive graph test; they do not assert that every even seed can be bordered.

## 2. A paired sparse-matrix construction for 18-by-26

Let S,D be 9-by-13 arrays with entries in {-1,0,1}, exactly one of S_ij,D_ij nonzero at every position. Suppose S has column and row sums zero, each row having six nonzeros. Write
```
M_(i,+) = [S_i+D_i, S_i-D_i],
M_(i,-) = [S_i-D_i, S_i+D_i].
```
Then M is an 18-by-26 sign matrix with all row and column sums zero. Within each designated row pair the Gram entry is 2(6-7)=-2. For distinct i,j the Gram entries are 2(<S_i,S_j> +/- <D_i,D_j>). Thus they all lie in {-2,+2} if and only if exactly one of these two dot products is nonzero and has absolute value one. This reduces the construction to a small sparse sign problem. A search found S with all off-diagonal absolute dot products <=1, followed by exhaustive compatible sign assignment to D on the complementary supports. The witness, not the heuristic's convergence, proves existence.

The following 26 column masks (five hex digits each, row 0 the least significant bit) give the resulting binary M:
```
35d41194bc2c35630a2f0dd26364b2252b32b8ca17b1804dea217d81d24e0366b3ae822687c1c3a93051f0ee19398711a173174c52b72408ed512be42e18d03997
```
All columns have nine ones and all rows thirteen ones. Every pair of rows has common-positive and common-negative counts equal to either 6 or 7. The high graph has the three cycles
```
(0,4,17,1,5,16)
(2,8,14,3,9,15)
(6,11,13,7,10,12).
```
Here k=9,d=2,b_-=26. Choosing alternating vertices of each six-cycle gives the balanced column mask 26665 (hex). By section 1 appending it attains the exact odd-width bound at 27. The [integer checker](../sims/check_regular_border_agent60.py) verifies both witnesses, every row deletion, and a 34-column period shift. The counts are
```
rho(17,26)=4272   rho(18,26)=4806
rho(17,27)=4656   rho(18,27)=5238.
```
Every row deletion is exact here because the parity correction is zero. Appending the [34-column period](seventeen-eighteen-periodic-agent60.md#34-column-period) gives all positive shifts of these widths. The 17-by-26 result was already known; the other three residue families are new within the dossier.

The paired sparse-matrix architecture extends as follows.

## 3. Signed-pair orientations and further exact bordering

In the paired architecture, each base column produces a pair of full columns related by simultaneous swapping of the designated row pairs. Independently negating either full column leaves every Gram entry unchanged. When the two signs are equal, their contribution to the row sums is twice a signed S column, the same in both rows of a pair; when opposite, it is twice a signed D column with opposite signs in the two rows. Therefore exact row balance is equivalent to choosing a partition of the base columns into S-type and D-type and signs such that the two corresponding vector sums vanish separately. This can be checked by finite signed subset sums; a useful parity filter is below.

Let s_i be the number of nonzeros in S row i, and B the set of D-type columns. Each S-type row sum zero implies s_i congruent to the S-support count in B modulo 2. Each D-type row sum zero implies that count congruent to |B| modulo 2. Thus all s_i have the same parity. When the number k of row pairs is odd, every s_i must be even, because each S column sums to zero and therefore has even support. This necessary condition is independent of which signs are chosen.

For the upper even width b_+=4k-2+4d, the neighboring criteria in Section 1 remain valid also at d=(k-1)/2 when this is integral: the floor at b_++1 is then exactly m+1, and D=-d. The lower-side deletion requires the strict inequality as stated.

There is a related bordering criterion at b=4l, 1<=l<=k. In a row/column-balanced exact matrix the colored pair counts are l-1 or l and the sign Gram entries -4 or 0. The low-count graph H is l-regular by the zero Gram row sums. On deleting a balanced column, w=4l-1 has q=l-1, D=k-l and h=0. Thus the deletion attains the bound iff every low edge is bichromatic: each monochromatic low edge would create a count q-1. For (k-1)/2<l<=k-1, appending a balanced column keeps q=l-1 and has h=k-1-l; the excess over the uncorrected bound is the number of monochromatic high edges, equal to k(k-1-l)+c_H(v). Thus equality requires c_H(v)=k(k-1-l) mod 2. This equals kl mod 2, the balanced-cut parity.

## 4. Six additional exact widths and their replay

The paired signed construction, with S and D complementary in support and with the preceding orientation test, produced exact width-42 matrices. It also produced new even seeds at widths 24,42,46,50 with a proper coloring of the low-count graph as an existing column, and another width-50 seed whose low-count graph lies entirely within the two sets of opposite designated row orientations. The deletion and append criteria give the following exact counts:
```
width     rho(17,w)   rho(18,w)
23           3280        3690
41          11376       12798
42          11952       13446
45          13840       15570
49          16544       18612
51          17984       20232
```
These are six new 18-row residue families and two new 17-row families (23 and 41). The [literal checker](../sims/check_graph_target_seeds_agent60.py) encodes the balanced even parents, verifies their Gram and colored pair counts, checks the appropriate graph cuts, and replays every row deletion and the 34-column period shift. In particular the 42-row-width parent now has gap zero, superseding the earlier gap-two parent. These witnesses prove exactness irrespective of the heuristic search. No assertion about convergence of the search is required.

## 5. Restricted architectural obstructions

A useful warning about attempting to solve the remaining small odd widths solely by bordering paired matrices: a fixed-point-free row involution swapping the designated row pairs preserves their Gram graph. If an exceptional regular graph H of degree >=2 contains the entire designated matching, it cannot have a balanced cut of size one when k is odd. Indeed an odd number of designated pairs must be split; a size-one cut forces exactly one split pair. Any nonmatching edge from one of its endpoints goes to an unsplit pair, and its involution mate from the other endpoint then forces a further crossing edge. This rules out the parity-minimal cut1 in such paired constructions for e.g. width 21 from a balanced paired width22 seed and width47 from a balanced paired width46 seed: at both even widths the preceding parity argument makes each designated pair an edge of the relevant exceptional graph.

There is another narrow obstruction for appending to a paired 18-by-24 exact balanced seed to obtain width25. In this case s_i=6 for every designated pair by the parity filter, so its Gram entry is 0. The low-count graph is 6-regular. A balanced cut0 would partition it into two connected 9-vertex components (each nonempty component has at least seven vertices). The row involution must swap the two components because it is fixed-point-free and the component sizes are odd. Orient the row pairs consistently with this cut. All low edges then join rows of equal orientation, so for each i!=j the opposite-orientation Gram entry is 0, giving <S_i,S_j>=<D_i,D_j>; these entries are -1 on the 6-regular graph of same-orientation low pairs, and zero otherwise. The diagonal norms of S and D are both six. Consequently DD^T=SS^T and S^T*1=0 implies D^T*1=0. But each of the 9 rows of a base column belongs to exactly one of S or D; both column sums zero would require both supports even, contradicting their sum nine. Thus this particular paired even-parent route is impossible. It does not rule out other even seeds, a direct odd-width construction, or nonpaired architectures.

Independent review and external priority remain pending. The remaining residue cases are tracked in [the consolidated theorem](seventeen-eighteen-periodic-agent60.md); no complete-original count change.

## 6. Widths 22 and 43

**Width 43, structured lift.** The all-split-pairs route to an exact width42 parent with a monochromatic low graph is impossible. In a paired 42-column matrix the base width is 21 and every S row has weight 10, by the parity filter in Section 3. If all row pairs are split by a balanced cut0, orient the pairs consistently with the cut. For i!=j the opposite-orientation Gram entry must be -2. Consequently the S Gram entries are -2 on a 2-regular graph on nine base rows and -1 off it; the D Gram entries are -1 on that graph and zero off it. The D diagonal is 11, so ||D^T*1||^2=9*11-2*9=81. Each column of D has odd support (complementary to the even S support), so its signed sum is odd and its square is 1 modulo 8. The sum of 21 such squares is 21 modulo 8, not 81 modulo 8. Contradiction.

A mixed cut avoids that obstruction. Divide the nine base row pairs into three groups of three. Construct complementary sparse S,D of width21 with S row and column sums zero, row weight 10, S off-diagonal Gram entries -2 within a group and -1 between groups. Require D off-diagonal Gram entries +1 within group 0, -1 within groups 1 and 2, and 0 between groups; its diagonal is 11. Then the doubled matrix has the required Gram entries -6,-2. Its low graph is a 6-cycle on group0, and two triangles each on groups1 and2. Choose all six group0 vertices and the three plus-oriented group2 vertices as one side of a balanced cut; the other side has the remaining nine vertices. Every low edge is monochromatic. Searching only S with the specified Gram followed by compatible D signs yielded a witness. Appending column mask 1503f (hex) gives exact width43. The direct rectangle counts are rho(18,43)=14148, rho(17,43)=12576, every row deletion exact.

**Width 22, nonpaired completion.** A separate exact completion algorithm retains ten mutually compatible rows from a near-optimal balanced width22 matrix. A replacement row must have eleven ones and intersection size five or six with every retained row. Enumerate such row masks. Selecting the remaining eight rows is a clique problem (all mutual intersections five or six) with column quotas and retained-row high-edge degree quotas. Each retained row requires exactly three high neighbors, as follows from the zero Gram row sums. Branch on a quota side with the fewest candidate choices, remove earlier alternatives on that same side to avoid permutation duplicates, intersect candidates with the chosen row's compatibility set, and propagate saturated quotas. This produced a literal exact matrix with all row and column sums balanced, rho(18,22)=3330 and rho(17,22)=2960. The 17-row value was previously established. No claim is made that the searched neighborhoods exhaust all designs.

Both new witnesses and a 34-column shift are replayed in the [extended graph-target checker](../sims/check_graph_target_seeds_agent60.py). The only unclosed residue representatives at either height are now 21,25,47. The overall unrestricted original problem remains open.
