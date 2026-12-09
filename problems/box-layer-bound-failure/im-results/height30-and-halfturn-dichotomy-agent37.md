# Thirty layers at 8×8 and a half-turn excess dichotomy

Agent37, 2026-12-04. Companion to Alm–Miller arXiv:2611.19635 §8 Problem 3. The unrestricted height-39 question (and thus the first maximum-dimension failure) is still open.

## 1. Explicit 30-layer construction

Encode an 8×8 layer by bit 8j+i at row i and column j, zero based. Identify the eight coordinate labels with the elements of F2[t]/(t³+t+1), in binary polynomial notation. Let g multiply each of the row and column labels by t, without complement. Explicitly g(x)=((x<<1) xor (11 if x has bit 2 set else 0)) & 7, a 7-cycle on the nonzero elements fixing 0.

Develop these four base masks by all seven powers of g:

```
3251285370242369355 15195458703467182260
5155346916483083805 13291397157226467810
```

Add these two individual masks (do not develop them):

```
5124380392795398840 12891601825797590295
```

The [literal checker](../sims/check_height30_eight_eight_agent37.py) verifies 30 distinct binary layers, 40 rectangles in each of the first 28 and 48 in each additional layer, and all 1,216 colored rectangle footprints distinct. Repetition of a colored footprint is equivalent to a monochromatic box. The established layer minimum 40 and capacity 1,568 give **30 ≤ N(8,8) ≤ 39**; row restriction likewise gives N(7,8)≥30. No assertion that this is the best published lower bound is made.

Discovery used the exact 8×8 minimum-layer classification. First search for layers fixed by the simultaneous involution h(x)=x xor 1: a minimum h-fixed layer consists of sixteen 2×2 blocks, one constant-zero and one constant-one block in each block row/column and checkerboard blocks elsewhere. This gives 24·9·256=55,296 candidates before checking the rectangle minimum, 41,472 minimum candidates, and 3,012 whose seven-element g-orbits have no internal rectangle collision. Clique search on the 224 colored footprint orbits found 60 disjoint four-orbit cores. For these cores a column-mask constraint search found no further complete g-orbit, including arbitrary nonminimum layers, but individual layer search supplied the displayed two extra masks. These search details are guidance, not a proof of a global or restricted upper bound. Sampled arbitrary-mask large-neighborhood trades from height30 did not improve it.

## 2. Half-turn excess dichotomy (arbitrary nonminimum layers)

**Theorem.** Suppose a box-free 8×8×39 stack is invariant as a set under an involution h that simultaneously swaps four disjoint row pairs and four disjoint column pairs, without complement. Exactly one of these alternatives holds:

(A) All 39 layers are minimum; exactly three are h-fixed; all eight unused colored footprints are special (their row and column pairs are swapped by h).

(B) Exactly five layers are h-fixed; every row and column of every layer is balanced; no colored footprint is unused; all eight units of rectangle excess are zero-support defects on h-swapped row pairs in h-fixed layers (and, transposed, on h-swapped column pairs). In particular there are exactly four complementary row-pair events among these five layers, all on the swapped pairs, each swapped pair occurring exactly once as a complementary pair. The analogous statement holds for columns.

Proof. For each layer use the exact excess identity R=40+u+d from [the preceding work](near-saturation-symmetry-agent37.md), where u=sum over columns (weight−4)^2 and d=sum over colored row-pair supports x of f(x)=(x−1)(x−2)/2. Over the stack U+D+M=8, M counting unused colored slots. Let n be the number of h-fixed layers. Since h is an involution of the odd-size stack, n is odd and positive. The 32 special colored footprints (four swapped row pairs, four swapped column pairs, two colors) are all individually fixed by h, so a layer containing one must be h-fixed: otherwise its distinct h-image repeats the same colored rectangle.

In an h-fixed layer, the support x for a swapped row pair and one color is even, since its supporting columns are h-invariant. Its contribution to special footprints is exactly x/2, the number of swapped column pairs in that support. For x=2 the contribution is one and f(x)=0; for x=0 it is zero and f(x)=1; for even x≥4 the excess x/2−1 above one costs f(x)≥3(x/2−1).

Sum over the eight colored swapped row pairs of each h-fixed layer. Let A count the x=0 events, B be the sum of x/2−1 over even x≥4, and M_h count unused special footprints. Then

32−M_h = 8n−A+B,  A+3B ≤ D,  0≤M_h≤M.

If n≥7, the right side is at least 56−8=48, impossible. If n=1, then 32−M_h≤8+B≤8+8/3, impossible since M_h≤8. If n=3, then M_h+B−A=8. Thus 8≤M_h+D/3≤M+D/3≤8−U−2D/3, forcing U=D=0, M_h=M=8. This is (A). If n=5, then A−B=8+M_h. Since A+3B≤D≤8, equality forces A=D=8, B=M_h=0, and U=M=0. All defects are the indicated x=0 events. The same argument in the transpose forces row balance and analogous defect localization on column pairs. Balanced rows have equal common-one and common-zero support counts, so the eight zero-support events occur in color pairs, each corresponding to two complementary rows. For each swapped row pair and color, the five h-fixed layers must fill exactly the four special column-pair slots; every layer contributes one unless the support is zero. Thus precisely one of the five layers has this pair complementary. Transposition proves the column assertion. □

### Consequences

1. **Uniqueness and centrality of the half-turn (stronger than disjoint-pair exclusion).** No such stack is invariant under two distinct color-preserving simultaneous fixed-point-free involutions, even if their swapped pair sets overlap. In (A), for each swapped row pair and color, the three fixed layers occupy three distinct special column-pair slots out of four, so exactly one is omitted. Transposition gives the same statement for columns. Thus the row and column projections of the eight omissions determine both complete swapped-pair matchings. In (B), the four complementary row-pair events and four complementary column-pair events determine those same matchings, because each swapped pair occurs exactly once. The dichotomy applies to any second half-turn, which must be in the same case (A or B is determined by the rectangle excess and omissions), and hence must have identical row and column matchings. Therefore the involutions coincide. Conjugation by any spatial/color automorphism of the stack, including optional coordinate exchange, produces another such involution. Uniqueness forces it to commute with every such automorphism. In particular any independent row/column spatial automorphism must preserve the two matched-pair partitions (its coordinate permutations lie in C2 wr S4).

2. **Regular group exclusions.** For a group G acting regularly on each eight-element coordinate set, possibly with global color complement given by a homomorphism G→C2, any two distinct involutions in the kernel have disjoint swapped row-pair sets (regularity gives a unique group element sending one endpoint to the other). Hence all such elementary-abelian order-eight developments are excluded, with any complement character; the kernel always contains at least three involutions. The same exclusion applies to other regular groups whenever the kernel has at least two involutions. For the quaternion group Q8 the unique involution h lies in the kernel of every such character, and in every nontrivial subgroup of Q8. Every layer orbit of size below eight therefore consists of h-fixed layers. Since the stack has size39, the sum of these short orbit sizes is congruent to7 modulo8, at least7, contradicting n≤5. This excludes every regular simultaneous Q8 action, even with arbitrary excess.

3. **Order-four double-cycle necessity.** Suppose a stack is invariant under an order-four spatial/color transformation g with two 4-cycles on rows and two on columns, with or without a global complement. Then g² is a color-preserving simultaneous fixed-point-free involution. Exactly the layers in orbits of size1 or2 are fixed by g², so n≡39≡3 mod4. The dichotomy forces n=3 and case (A): all layers minimum, exactly nine full four-orbits and three short layers, and all eight omissions special for g². This removes the need to search arbitrary-excess versions of this action.

4. **Structure of case (B).** Write m for the number of complementary swapped row pairs in a fixed layer; there are equally many complementary swapped column pairs, as the special footprint counts in either orientation coincide. In its 4×4 array of 2×2 blocks, each complementary row/column pair has only checkerboards, and the remaining 4−m rows and columns each have one all-one and one all-zero block. Other blocks are checkerboards. In the 8×8 balanced sign matrix, complementary row pairs are orthogonal to all other rows, because a row and its negative both have nonpositive dot product with any other row (the other support counts are 1 or2). If m=3, the sole active block row cannot have two distinct constant blocks. If m=2, the two active block rows have opposite constant colors on their two active columns. Choose one sign row from each active pair. Their dot product on those four constant cells is −4; their contribution from the four checkerboard cells is twice the dot product of their two ±1 checkerboard phase vectors. Swapping the chosen row in one active pair negates that contribution while preserving the constant part. Both dot products must belong to {−4,0}; hence the phase vectors are orthogonal and span R². A complementary row has zero dot product with each active row, and its checkerboard entries on the constant columns cancel against the active constant entries. Its nonzero ±1 phase vector on the two inactive columns would therefore have to be orthogonal to both spanning vectors, impossible. Thus m∈{0,1,4}; the four total complementary-pair events are either one m=4 layer and four minimum layers, or four m=1 layers and one minimum layer among the five fixed layers. This is only a further necessary reduction; neither profile is globally excluded.

## 3. Restriction barrier for extending the 6×8 exact stack

Fix any two rows to delete. If a binary 8×8 layer restricts to a minimum 6×8 layer (18 rectangles), each of the eight restricted columns has weight three. Let k be the number of columns where the two deleted entries agree. In the full layer, u=k (the weight is 3 or5 there, 4 elsewhere), and the common-one and common-zero support counts for the deleted pair sum to k. If k=0, both supports zero give d≥2; if k=1, one zero support gives d≥1; if k≥2, u≥2. Thus the full layer has excess at least two. In any hypothetical height39 stack, at most four layers can restrict to minimum 6×8 layers on a given six-row set. In particular one cannot extend the prior exact N(6,8)=46 minimum-layer witness merely by selecting 39 layers and adding two rows. This explains the need for genuinely different layer designs.

## Status

Explicit height30 at 8×8; exact half-turn excess dichotomy and consequent symmetry exclusions; no unrestricted height39 construction or contradiction. Independent review and comprehensive novelty assessment remain pending; no verified original-solution increment.
