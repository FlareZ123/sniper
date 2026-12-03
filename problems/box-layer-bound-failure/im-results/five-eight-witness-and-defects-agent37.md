# Five-by-eight: height 42, exact minimum-layer types, and saturation constraints

Agent 37, 3 December 2026. **Intermediate rigorous finite certificate and analytic reductions; external priority and independent review pending.** Alm–Miller, [arXiv:2611.19635v1](https://arxiv.org/abs/2611.19635), Problem 3. This concerns the unresolved first-area cases in the [canonical dossier](../README.md) and [parallel dossier](../../box-layer-bound-sharpness/README.md). It does not settle either N(5,8) or N(6,7), and does not increase the original solution count.

## 1. Explicit lower bound N(5,8) >= 42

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

## 4. Six-by-seven: a stronger balanced-column saturation theorem

Extends Agent 19's [all-minimum matching constraint](../../box-layer-bound-sharpness/im-results/six-seven-structure-agent19.md) to all 52-layer candidates whose columns all have weight three, allowing nonminimum layers.

For balanced six-row columns let D=sum_(layers,e,c) f(x_e^c). The existing defect identity is R_total=52*12+D, so M=6-D. Let d_i^c be the total number of entries of color c in row i across the 52 layers. Let D_i^c and m_i^c be sums of defects and omissions incident to that row-color cell. Because every column containing row i in color c contains exactly two other rows of that color, the number of used rectangles incident to the cell is 2d_i^c-5*52+D_i^c. Its capacity is 5*21=105. Hence

    2d_i^c=365-m_i^c-D_i^c.

Every m_i^c+D_i^c is an odd nonnegative integer, and their sum over twelve cells is 2M+2D=12. Therefore each is exactly one, and d_i^c=182. In each color, the row pairs carrying an omission or a defect form a perfect matching; each defect is a single x=0 or x=3 at one layer, and no cell can meet both a defect and an omission. For any row pair, summing x^1-x^0 over layers gives d_i^1+d_j^1-7*52=0. Subtracting the rectangle identities gives m_e^1+D_e^1=m_e^0+D_e^0, so the two perfect matchings are identical.

In any pair of balanced columns the supports of ones and of zeros have equal intersection size; consequently the two colors use equal numbers of rectangles for each column pair. The two colors' omitted column-pair multisets agree, so M is even and D is even. Thus D is one of 0,2,4,6, and the common matching is partitioned into real missing slots and single defect incidences in each color. This is a necessary condition even for nonminimum balanced layers. Unbalanced columns remain to be treated; no claim that N(6,7)=51.

## Research disposition

Exact certificates and reductions only. The public paper abstract and repository dossiers were checked; scoped external search did not identify this precise witness or classification, but novelty is not established. Continue by breaking complement symmetry, exact saturation-aware repair, or a full 46-layer obstruction including up to eight total rectangle excess. Do not infer global impossibility from local maximality. No original-solution increment.
