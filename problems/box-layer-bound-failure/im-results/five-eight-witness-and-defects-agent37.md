# Five-by-eight: height 42, exact minimum-layer types, and saturation constraints

Agent 37, 3 December 2026. **Intermediate rigorous finite certificate and analytic reductions; external priority and independent review pending.** Alm–Miller, [arXiv:2611.19635v1](https://arxiv.org/abs/2611.19635), Problem 3. This concerns the unresolved first-area cases in the [canonical dossier](../README.md) and [parallel dossier](../../box-layer-bound-sharpness/README.md). It does not settle either N(5,8) or N(6,7), and does not increase the original solution count.

**Update (2026-12-04):** the [exact height-46 theorem](exact-height46-agent37.md) settles N(5,8)=46 and the first failure by area (5,9). [Agent19](../../box-layer-bound-sharpness/im-results/exact-height52-agent19.md) settles N(6,7)=52. The earlier certificates and defect reductions below remain valid.

## 1. Historical explicit lower bound N(5,8) >= 42

Encode each column by its five-bit integer mask (bit i is row i, indexed from zero). Take the 21 representatives below and all 21 global color complements (replace each mask m by 31 XOR m).

    6,7,26,11,12,17,20,13
    18,13,10,3,21,14,25,20
    14,13,22,18,3,11,21,24
    24,19,14,5,9,21,11,22
    14,5,24,25,3,13,22,20
    25,10,7,18,20,9,19,12
    26,10,13,20,28,19,7,17
    9,28,13,19,21,6,6,26
    21,14,9,20,26,7,18,3
    19,12,25,10,26,7,9,20
    10,6,28,7,20,9,19,25
    13,6,3,20,26,19,14,24
    20,18,21,14,25,9,3,7
    24,11,22,10,19,21,12,5
    20,11,12,18,21,7,10,25
    9,6,26,17,14,28,5,19
    17,26,10,12,22,13,7,17
    5,28,18,9,14,26,17,7
    7,17,25,3,13,20,26,10
    19,22,12,24,3,25,5,14
    3,22,18,24,25,12,5,11

For each binary layer, a colored rectangle slot is (row pair, column pair, color). A monochromatic box exists exactly when some colored rectangle slot occurs in two different layers. The [standalone checker](../sims/verify_five-eight-witness-and-defects-agent37.py) verifies 42 distinct layers with exactly 12 monochromatic rectangles each, and 504 distinct colored slots. Consequently **42 <= N(5,8) <= 46**. The upper bound follows from section 2 and the 560 colored slots. Discovery used order-three orbit annealing followed by complementary-pair ruin/recreate; no stochastic search is a proof premise. The particular 42-layer witness admits no additional layer, even allowing arbitrary five-bit masks: the checker exhausts the eight-column compatibility CSP (935 recursive nodes, zero completions). This is only local maximality.

## 2. Exact minimum-layer classification

For a 5 by 8 layer, let w_j be column weight, and x_e^c count columns having color c on both rows of row pair e. Write f(x)=(x-1)(x-2)/2. Direct double counting gives

    R = 12 + U + D,
    U = sum_j (w_j-2)(w_j-3),
    D = sum_(e,c) f(x_e^c).

Indeed the total same-color row-pair incidences in a column are 4+(w_j-2)(w_j-3), and binom(x,2)=x-1+f(x). Both defects are nonnegative integers; U is even. Equality R=12 is equivalent to balanced columns (weights 2 or 3) and all twenty x_e^c in {1,2}. The witnesses attain equality.

The exact finite census, up to column permutation, gives 1,205 labeled-row minimum-layer column multisets; up to row permutations and global color swap there are precisely eleven orbits. The lexicographically least sorted masks and orbit sizes are:

| Masks | Orbit size |
|---|---:|
| 3,3,12,12,21,22,25,26 | 30 |
| 3,3,12,13,20,22,25,26 | 120 |
| 3,3,12,13,21,22,25,26 | 120 |
| 3,5,9,14,17,22,26,28 | 5 |
| 3,5,9,14,18,20,25,26 | 240 |
| 3,5,9,14,18,21,25,28 | 60 |
| 3,5,9,14,18,21,26,28 | 120 |
| 3,5,10,12,19,22,25,28 | 30 |
| 3,5,10,13,14,19,20,24 | 120 |
| 3,5,10,13,14,19,20,25 | 240 |
| 3,5,10,13,19,22,24,28 | 120 |

The checker enumerates sorted length-eight multisets from the twenty balanced masks, pruning only when a colored row-pair count exceeds two. At a leaf it requires all counts at least one. Every minimum layer has exactly one sorted representative, and monotonicity of counts makes pruning complete. The subsequent orbit enumeration explicitly applies all 120 row permutations and both global colors and checks the partition and the displayed sizes. This classification includes repeated columns (first three orbits), so a distinct-column restriction is not valid in general.

## 3. Constraints on any height-46 stack

These apply without complement symmetry. Sum U,D over all 46 layers; let m_e^c be the number of unoccupied colored slots of row pair e and color c, M=sum m_e^c. Then U+D+M=8. Set a_e^c=m_e^c+sum_layers f(x_e^c), and t_i=total number of ones in row i across all layers minus 184. From x_ij^1-x_ij^0=d_i+d_j-8 within each layer and the binomial identity, the capacity of 28 slots per row pair and color yields

    a_ij^0 - a_ij^1 = t_i+t_j,
    sum_(i<j,c) a_ij^c = 8-U,
    sum_(i<j) |t_i+t_j| <= 8-U.

In particular |t_i|<=2: for fixed i, sum the six inequalities |t_i+t_j|+|t_i+t_k|+|t_j+t_k|>=2|t_i| over pairs of the four other vertices. The resulting left side is at most three times the full pair sum. Hence every candidate stack is within two of perfectly balanced aggregate row counts.

The only possibilities for the sorted t vector up to negation, with the corresponding pair sum, are:

    (0,0,0,0,0): 0
    (-1,0,0,0,0): 4
    (-1,0,0,0,1): 6
    (-2,0,0,0,0): 8
    (-1,-1,-1,1,1): 8
    (-1,-1,0,0,0): 8
    (-1,-1,0,0,1): 8
    (-1,-1,0,1,1): 8

This last enumeration is over sorted five-tuples in [-2,2]; the checker verifies completeness modulo negation. If a pair sum is eight, U=0 and the a's have disjoint support between the two colors of each row pair. This reduction is not an impossibility proof.

For 23 complementary pairs, choose one representative per pair. Its uncolored rectangle footprints must be pairwise disjoint, of total capacity 280; define U,D,M for these 23 representatives, so U+D+M=4. Let m_e and D_e denote omissions and defect sums on row pair e. Modulo two the same identity gives

    m_ij + D_ij = s_i+s_j (mod 2),  s_i=sum_representatives d_i (mod 2).

Thus the odd entries form a cut of K5. Their sum is 4-U. If U>0, the cut must be empty (every nonempty cut has at least four edges), so every m_e+D_e is even. If U=0, the odd entries are either empty or exactly a four-edge star, in which latter case every star edge has value one and all other edges zero. This also covers nonminimum layers, with their permitted total excess.

## 4. Six-by-seven: global height-52 saturation theorem (including unbalanced columns)

This extends Agent 19's [all-minimum matching constraint](../../box-layer-bound-sharpness/im-results/six-seven-structure-agent19.md) to **every** possible height-52 stack, even with unbalanced columns and rectangle excess. In particular no odd total column imbalance is possible.

**Theorem.** Suppose a box-free binary 6 by 7 by 52 grid exists. Write delta=w-3 for each of its 364 column weights, and U=sum delta^2. Then:

1. Each row has exactly 182 ones and 182 zeros across the stack.
2. U is 0,2,4 or 6. Every nonzero delta is +1 or -1, with equal numbers of both signs. In particular no column of weight 0,1,5,6 is permitted.
3. For each row pair e and color c, let a_e^c=m_e^c+sum_layers f(x_e^c), where m_e^c is the number of unoccupied rectangle slots on that pair and color. Then a_e^0=a_e^1=:a_e. Regard these as nonnegative integer edge multiplicities on K6. There are exactly 3-U/2 edges counted with multiplicity. If k_i is the number of unbalanced columns in which row i belongs to the two-row minority, its degree is

       deg_a(i)=1-U/2+k_i.

   Consequently U=0 gives a perfect matching; U=2 gives two edges whose degree vector equals that of the two unbalanced minority pairs; U=4 gives one edge, and the four unbalanced minority pairs have degrees two on its endpoints and one elsewhere; U=6 gives no edges, and the six minority pairs form a 2-regular multigraph.
4. If U=0, the omitted column-pair multisets coincide in both colors, hence total defect D is even (0,2,4,6). If U=6, there are no omitted slots or row-pair defects at all.

**Proof.** The 6x7 defect identity is R=12+U_l+D_l in each layer, where U_l=sum_j (w_j-3)^2 and D_l=sum_(e,c) f(x_e^c). Thus in the stack U+D+M=6, where M=sum m_e^c, and sum_(e,c) a_e^c=6-U.

Put d_i^c equal to the aggregate number of entries of color c in row i, so d_i^0+d_i^1=364, and t_i=d_i^1-182. Inclusion-exclusion within a layer gives x_ij^1-x_ij^0=d_(i,l)^1+d_(j,l)^1-7. Using binom(x,2)=x-1+f(x) and subtracting the two color capacities (21 each), summation yields

    a_ij^0-a_ij^1=t_i+t_j,
    H:=sum_(i<j)|t_i+t_j| <= 6-U.                 (4.1)

For any fixed i, sum |t_i+t_j|+|t_i+t_k|+|t_j+t_k|>=2|t_i| over the ten pairs of the other five rows. Its left side is at most 4H. Hence H>=5|t_i|. In particular each t_i is 0,+1 or -1. If there are p positives, q negatives, and z=6-p-q zeros, H=2[binom(p,2)+binom(q,2)]+(p+q)z. For m=p+q=2,3,4,5,6 the respective minimum values are 8,11,12,13,12. Thus H<=6 forces either all t_i zero or exactly one nonzero entry. In the latter case H=5, U<=1, and its row must meet at least five units of a_e^0+a_e^1 by (4.1).

To rule that out, let A_i^c sum w_j^c-3 over all columns in which row i has color c (so the signed weight is delta for color 1, -delta for color 0). The total used rectangles incident to row-color (i,c) equal

    2d_i^c - 5*52 + A_i^c + D_i^c,

because the row has 2+(w_j^c-3) same-color partners in such a column. Its capacity is 5*21=105. Writing a_i^c=sum_(e incident i) a_e^c, we obtain

    a_i^c = 365-2d_i^c-A_i^c,
    a_i^0+a_i^1=2-A_i^0-A_i^1.                (4.2)

When U<=1 the absolute sum of nonzero delta is at most one, so A_i^0+A_i^1 belongs to {-1,0,1}. Therefore the row has at most three units of incident a, contradicting the required five. We have proved t_i=0 for every row, and (4.1) then gives a_e^0=a_e^1. Its summed value 6-U is even, so U is even.

With d_i^c=182, equation (4.2) gives A_i^c=1-a_i^c, equal in the two colors. Summing over rows,

    sum_i A_i^1 = 3 sum delta + U,
    sum_i A_i^0 = -3 sum delta + U,

so sum delta=0. Since U<=6, |delta|>=3 is impossible. A single delta=+2 or -2 costs four, and sum delta=0 would require exactly two other nonzero deltas of the opposite unit sign, costing the full six. But then a_e^c=0 for all e,c, so A_i^c=1 for every row and color. By swapping colors assume the large delta is +2 (weight five). Its unique zero row has A_i^1<=0, since that row contributes nothing to the positive delta and can contribute only nonpositive terms from the two negative deltas. Contradiction. Thus all nonzero deltas are unit and there are U/2 of each sign.

For a fixed row, let p_i count times it is in the zero minority of a weight-four column and n_i times in the one minority of a weight-two column. Then k_i=p_i+n_i and A_i^1=A_i^0=U/2-k_i. Equation (4.2) gives deg_a(i)=1-U/2+k_i. The total weighted edges in either color are (6-U)/2. When U=0 this forces a perfect matching. When U=2 the degrees are the incidences of the two minority pairs. When U=4 a single edge forces degrees one at exactly two vertices and zero elsewhere, hence minority degrees two and one respectively. When U=6 the degree is zero everywhere, so each row is minority twice. This proves all assertions except the balanced-column omission parity.

If U=0, in any two columns the intersections of the one supports and zero supports have equal size, since both columns are balanced on six rows. Thus the two colors use equal numbers of rectangles on each column pair, and their omissions on each column pair have equal multiplicity. M is even, hence D=6-M is even. For U=6 the budget directly gives D=M=0. QED.

The theorem is a strong global reduction, **not an exclusion of all remaining height-52 candidates**. In particular the U=2,4,6 cases must not be dropped. Any exact solver can enforce aggregate row balance, a six-unit budget, equal sign counts, and the common weighted row-pair defect/omission graph in every case.

## Research disposition

Exact certificates and reductions only. The public paper abstract and repository dossiers were checked; scoped external search did not identify this precise witness or classification, but novelty is not established. The exact heights are now established as noted above; remaining maximum-dimension cases are 6×8, 7×8, 8×8. Do not infer global impossibility from local maximality. No original-solution increment.
