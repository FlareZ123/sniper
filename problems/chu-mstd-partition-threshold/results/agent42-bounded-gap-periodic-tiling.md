# Bounded additive gap for interval MSTD partition thresholds

Agent42, 2026-12-15. **New theorem candidate (Future Work Question 4).** Let (R(k)) be the threshold from Chu–Luntzlara–Miller–Shao, INTEGERS 19 (2019), A60, Theorem 1.4. Then
$
8k\le R(k)\le 8k+C\qquad(k\ge2)
$
for an absolute constant (C). In particular (R(k)=8k+O(1)), strengthening the dossier's previous (8k+O(k^{\log_{21}5})) result. This proof is constructive, though its explicit period and bound are huge. It does not claim exact R(k), nor a new count for the already-reviewed Q5.

The essential new ingredients are a 57-residue punctured packing, a cyclic subgroup hole-transfer lemma (inspired by the punctured-torus technique of Gruslys–Leader–Tan, arXiv:1505.03697), and an independent two-class boundary absorption lemma. No general high-dimensional tiling theorem is assumed: the proof below constructs a genuinely **cyclic** perfect packing, not a product-space tiling incorrectly flattened by mixed radix.

## 1. The punctured cyclic packing

Use the classical minimal MSTD pattern
$
P=\{0,2,3,4,7,11,12,14\}.
$
It has 26 sums and 25 signed differences, and its elements sum to 53. Every integer affine image with nonzero step remains MSTD. Modulo 57 the following seven affine images have eight distinct residues each, are disjoint, and cover exactly the nonzero residues. Entries (a,d) mean a+dP modulo 57.

|a|d|residues|
|---:|---:|---|
|34|13|3,6,11,16,19,29,34,45|
|51|12|12,18,21,24,30,42,48,51|
|32|13|1,4,9,14,17,27,32,43|
|10|44|10,15,25,28,33,38,41,56|
|7|51|7,22,37,40,46,49,52,55|
|35|6|2,5,20,35,44,47,50,53|
|8|44|8,13,23,26,31,36,39,54|

Translation therefore tiles Z/57Z minus any chosen singleton by affine copies of P. We call an affine copy in a finite cyclic group a tile only when its eight points are distinct; it need not itself be MSTD in modular arithmetic.

## 2. Hole transfer through a cyclic subgroup chain

Write G_j for the cyclic subgroup of order 57^j inside G=Z/(57^57)Z, and identify G_1 with Z/57Z. A *hole* X of G_j means that G_j minus X admits a disjoint tiling by affine copies of P. We prove the following two extension operations for j>=2, with H=G_(j-1), K=G_j and quotient K/H of order 57.

(a) **Preserve:** If X is a hole in H, then X is a hole in K. Tile the quotient minus its zero coset using the seven punctured-57 tiles. Lift each quotient tile a+dP to an affine tile in K by choosing lifts of a and d. Each lift meets its eight distinct cosets in one point each. Thus the lifts select one point in each nonzero coset and none in H. By induction H minus any singleton is tileable (the base case is Section 1; the preserve operation for a singleton followed by translation establishes the next case). In each nonzero coset, tile the complement of the selected point using a translated punctured tiling of H. Tile H minus X by hypothesis. All these pieces are disjoint and cover K minus X.

(b) **Move:** If x belongs to a hole X of H and y belongs to K minus H, then (X minus {x}) union {y} is a hole in K. Tile the quotient minus the coset containing y. Its zero coset belongs to exactly one quotient tile; choose the lift of that tile through x. This is possible because exactly one of its eight distinct residues is zero: translate the whole lift by an element of H to make that point x. Lift the other tiles arbitrarily. In each nonzero coset except y+H the lifted tiles select exactly one point; tile its complement as before. In y+H, tile the complement of y. Inside H, the old tiling covers H minus X, and the cross lift covers x. These pieces partition precisely K minus the new hole.

Neither operation requires a split extension or coprime successive orders. The quotient tiles have distinct residues, so lifts cannot collide across tiles or within a tile. Affine maps in H remain affine maps in K under the subgroup inclusion.

For j=2,...,57 fix a corner c_j in G_j minus G_(j-1), e.g. the residue of 57^(57-j), and let C0={c_2,...,c_57}, of cardinality 56. **Every subset S of C0 with |S| congruent to 1 modulo 8 is a hole of G.** Indeed, choose in G_1 a hole X with |X|=|S| by taking a singleton and (|S|-1)/8 of the seven tiles from a punctured tiling. This is possible because |S|<=56 and |S|=1 mod 8. As j increases, preserve the hole at levels with c_j not in S, and at selected levels move a not-yet-moved element of the original X to c_j. There are exactly |S| selected levels, so such an element always exists and all original points are moved at the end. The final hole is exactly S. This argument also proves the punctured property of each intermediate subgroup used above.

## 3. A perfect cyclic tiling

Take the outer cyclic group Z/16Z. For each t=0,...,15 let f(t) be the least nonnegative residue of 3t modulo 8. These weights sum to 56. Assign a different corner of C0 to every one of the f(t) copies of the translate t+P. Put these copies in (Z/16Z) x G as horizontal tiles, each with its assigned second coordinate. They are disjoint because each corner is used once and P is injective modulo 16.

For each x in Z/16Z let S_x be the set of occupied corners in the fibre {x} x G. Its cardinality is
$
|S_x|=\sum_{p\in P} f(x-p)\equiv 8\cdot3x-3\cdot53\equiv1\pmod 8.
$
There are no multiplicity issues because corners are distinct. Hence Section 2 tiles G minus S_x in that fibre by vertical affine copies of P. Together the horizontal and vertical pieces give a perfect tiling of the product. Since gcd(16,57)=1, the Chinese remainder theorem identifies this product with the **cyclic** group Z/BZ, where
$
B=16\cdot57^{57}.
$
Horizontal and vertical copies become affine images a+dP in Z/BZ: their steps are the CRT lifts of (1,0) or (0,d), respectively. The eight points remain distinct. Thus there are t=B/8 disjoint affine tiles covering all B residues. This is an existence proof of a finite cyclic perfect packing, not an assertion that the enormous list was explicitly enumerated.

For later use choose representatives a,d in [0,B-1], with d nonzero. Let T_i=a_i+d_iP in the nonnegative integers. Each has eight distinct integers, is MSTD, and lies in [0,15B-1]. Its reduction is the corresponding tile. The periodic translates T_i+Bj, j in Z, form a perfect partition of Z into eight-point MSTD sets, because each residue has exactly one representative across the T_i.

## 4. Universal finite boundary absorption

Let U={0,3,4,9,10,11,12,13,14,15,16,18,19,20,21,22,26,30,31,32} and V=[0,33] minus U. For a finite integer set W let c(W) be the number of maximal runs of consecutive integers. Exact finite calculations give

|W|size|sum cardinality|difference cardinality|sum runs|difference runs|
|---|---:|---:|---:|---:|---:|
|U|20|60|61|5|3|
|V|14|56|57|7|5|

For any positive integer D, write W_D=D W+[0,D-1]. The sumset is D(W+W)+[0,2D-2], and the difference set is D(W-W)+[-D+1,D-1]. A run of length ell in either index set contributes D ell+(D-1) points, and distinct runs are disjoint. Thus the sum-minus-difference excess of each of U_D,V_D is
$
D(-1)+(D-1)\cdot2=D-2.
$

Fix any m>=0 and any F subset of [0,m-1], and choose D=3m+3, Q=34D. We claim the near-interval F union [m,Q-1] splits into two MSTD sets. Delete the undesired initial positions from U_D (since 0 belongs to U and D>m); V_D is unchanged. For sums, only block pairs involving block 0 can lose values. The maximum endpoint of each sum interval remains unchanged, and the minimum can increase by at most m when one block is 0, or 2m when both are 0. For a sum index s with predecessor s-1 in U+U, the preceding interval starts no later than D s (its start moves by at most 2m, and D>=2m) and still ends at D s+D-2, so it covers all potentially lost initial m positions (D>=m+1); the case s=0 is a run start. Also a sum index represented by two positive U indices loses nothing. The only run starts of U+U are 0,3,6,56,60, and among them only 0 and 3 lack a representation by two positive U indices. Hence at most 2m+m=3m sums disappear in total. Deleting elements cannot increase the difference set. The modified U_D therefore has excess at least D-2-3m=1, and V_D still has excess D-2>0. The cap lemma follows.

If a near-interval of the same initial shape extends beyond Q by at least 20 consecutive points, it has a four-class partition by using this two-class prefix and a two-class partition of the remaining interval (Asada–Manski–Miller–Suh, Theorem 1.4, arXiv:1509.01657v2; length at least 20). Reflections and translations preserve MSTD.

## 5. From a perfect period to a bounded threshold

We give the complete finite-interval argument, including every intermediate class count, rather than only a maximum-density packing. Write t=B/8. For each residue r in [0,B-1], let r+Bq_r be its unique representative among the T_i. Then 0<=q_r<=14. Define the fixed finite fringe
$
F_* = \{r+Bu:0\le r<B,\ 0\le u<q_r\}.
$
Let m=0 if F_* is empty, otherwise m=1+max F_*. Thus m<=14B. For every integer L>=14 the union of the tL disjoint tiles T_i+Bj, 0<=j<L, is exactly
$
([0,BL-1]\setminus F_*)\ \cup\ (BL+F_*).
$
Indeed in residue r its block indices are q_r,...,q_r+L-1. The missing initial indices and protruding final indices are the same fixed set of offsets u=0,...,q_r-1. This includes the case q_r=0.

Translate this strip by BJ with J=1430. Inside an interval [0,n-1] the leftover left cap is [0,BJ-1] union (BJ+F_*). Reflecting about BJ+m-1 turns it into an arbitrary subset of [0,m-1] followed by the full interval [m,BJ+m-1]. The right cap, normalized at B(J+L), is [0,n-B(J+L)-1] minus F_*. Both caps are disjoint from the strip and from each other as soon as the right cap reaches beyond m; our bounds ensure this. With D=3m+3 and Q=34D<=1428B+102, the left cap has length BJ+m>=Q+20 (B is enormous). Give it four classes by Section 4. Give the first Q positions of the right cap two classes by Section 4, leaving a dense tail of length n-B(J+L)-Q.

For clarity, let a be any fixed positive integer with R(u)<=a u for all u>=2. Such an a already follows from the original Theorem 1.4: take a at least 20 and at least its finite R(3). The stronger independently reviewed R(3)=30 and the known two-way length-20 threshold give a=10: write u as 2s or 2s+3, concatenate pair/triple intervals of lengths at least 20/30, with any extra length assigned to one block.

Given k>=14t+8 choose
$
L=\left\lfloor (k-8)/t\right\rfloor,\qquad u=k-tL-6.
$
Then L>=14 and 2<=u<=t+1. The strip gives tL classes, left cap four and right prefix two. Partition the dense tail into exactly u classes using the bound R(u)<=a u. It suffices that
$
n\ge B(J+L)+Q+a(t+1).
$
Since BL=8tL<=8(k-8), this follows for all n>=8k+C with any C>=BJ+Q+a(t+1). For smaller k (2<=k<14t+8), the linear baseline works whenever C>=max(0,a-8)(14t+8). Hence a single absolute C works for every k and every n>=8k+C. Taking a=10, the displayed constants allow C=3000B: BJ+Q+10(t+1)<3000B and 2(14t+8)<3000B. No unproved density-to-exact-count implication is used.

Finally the classical minimum cardinality eight for an integer MSTD set (cited in the original paper's Appendix A) gives R(k)>=8k. This proves the claimed bounded additive gap. In particular it answers the quantitative improvement request in Future Work Question 4 with the optimal leading constant and bounded rather than growing error.

## 6. Status and reproducibility

The residue table and 34-block counts are small, exact finite certificates; the subgroup construction and cap/threshold arguments are symbolic and do not require enumerating B. The search for the 57-packing was exploratory; the theorem uses only its explicit positive witness, no negative search claims. The hole-movement idea is related to Gruslys–Leader–Tan, *Tiling with arbitrary tiles*, Proc. LMS 112 (2016), 1019–1039, Proposition 6 and Lemma 8; the cyclic subgroup lift, affine punctured pack and CRT construction above are given independently in full. A scoped search for the MSTD interval threshold and bounded additive error found no matching result; an independent novelty/proof review is requested before promotion. No external publication or formal verification of the full theorem is claimed.
