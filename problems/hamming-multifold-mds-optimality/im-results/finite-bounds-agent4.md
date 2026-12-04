# Finite bounds for the fourfold packing in H(4,4)

**Theorem.** For the multiset optimum (P_4^4(4,1)), one has
$
67\le P_4^4(4,1)\le75.
$
The lower bound is simple (no multiplicities). Both bounds improve the original 66-word certificate and the counting bound 78; exact optimality is not claimed. Companion to [the original conjecture disproof](../proof.md).

## Lower bound

In the base-four encoding (v=x_0+4x_1+16x_2+64x_3), take
```
0, 3, 4, 14, 17, 21, 27, 28, 30, 37, 39, 47, 48, 49, 57, 59, 62, 67, 70, 73, 78, 83, 86, 87, 91, 96, 104, 105, 108, 111, 112, 116, 121, 126, 132, 134, 136, 141, 146, 150, 152, 156, 161, 162, 170, 173, 183, 187, 189, 191, 195, 200, 201, 205, 207, 209, 210, 213, 216, 220, 229, 231, 234, 242, 244, 247, 250
```
Direct enumeration of all 256 closed balls gives occupancy histogram (1,8,25,75,147) for counts 0,1,2,3,4, respectively. The exact [Lean certificate](../sims/HammingPacking67.lean) checks size, distinctness, range and the universal closed-ball bound by kernel `decide`, locally passed on Lean 4.36.0-rc2 with no axiom dependencies. The [stdlib checker](../sims/verify67.py) independently enumerates Hamming distances.

## Upper bound

Let (f:H(4,4)\to\mathbb Z_{\ge0}) be any multiplicity function, (M=\sum f), (A) the Hamming adjacency operator, (B=I+A), and (s=4\mathbf1-Bf\ge0). All vectors are integral and (0\le s\le4). Since every closed ball has 13 vertices, (L=\sum s=1024-13M), so (M\le78).

Write (F_i(a),S_i(a)) for the respective sums of (f,s) over the slice (x_i=a), and (F_{ij}(a,b),S_{ij}(a,b)) for the two-coordinate slice sums. Counting the number of ball incidences in a slice gives exactly
$
S_i(a)=256-M-9F_i(a),\qquad
S_{ij}(a,b)=64-5F_{ij}(a,b)-F_i(a)-F_j(b).
$
For (M=78), every nonnegative (S_i(a)\equiv7\pmod9), hence (L\ge28>10). For (M=77), every (S_i(a)\equiv8\pmod9), hence (L\ge32>23).

Assume (M=76), so (L=36). Put (d_i(a)=20-F_i(a)\ge0); the four (d_i(a)) sum to 4, and (S_i(a)=9d_i(a)). Then
$
S_{ij}(a,b)=24+d_i(a)+d_j(b)-5F_{ij}(a,b).
$
If a coordinate (i) is unbalanced (its deficits are not all 1), some (d_i(a_0)=0). The entire slack slice there vanishes. For every (j\ne i) and (b), the displayed two-coordinate equation then forces (24+d_j(b)\equiv0\pmod5); since (0\le d_j(b)\le4), all the other three coordinates are balanced.

### Unbalanced case: contradiction modulo 3

For the three balanced coordinates (j,k,l), every pair margin (S_{jk}(b,c)\equiv1\pmod5) and each row and column sums to 9. Thus each is 1 everywhere except 6 on a permutation matrix. The same holds for the other two pair margins. Let (T(b,c,e)=\sum_a s(a,b,c,e)) be the slack projection onto these three coordinates (reordering coordinates if necessary).

Writing (f_a) for the three-dimensional slice of (f), and (A_3) for adjacency on (H(3,4)), the closed-ball sum in slice (a) is (A_3 f_a+\sum_{a'} f_{a'}). The zero slack slice at (a_0) implies
$
s_a=A_3(f_{a_0}-f_a),\qquad T=A_3\left(4f_{a_0}-\sum_a f_a\right).
$
Over (\mathbb F_3), let (J_r) denote summing over coordinate (r) and replicating the sum along that coordinate. Because (4=1) in the field, each (J_r) is idempotent. Also (A_3=J_1+J_2+J_3-3I). Hence
$
(I-J_1)(I-J_2)(I-J_3)T=0\pmod3.
$
The one-coordinate margins of (T) are all 9 and its total is 36, so expanding the identity yields
$
T(b,c,e)\equiv S_{jk}(b,c)+S_{jl}(b,e)+S_{kl}(c,e)\pmod3.
$
Choose (b,c) in the exceptional permutation of (S_{jk}), so their pair margin is 6. Choose (e) outside the at most two exceptional values in the other two pair margins. Both those margins are 1. Thus (T\equiv6+1+1=2\pmod3), yet (0\le T\le1) by nonnegativity and the latter margins. Contradiction.

### Balanced case: contradiction by the spectral norm

Now all one-coordinate margins of (f) are 19. Each pair slack margin is 1 except for 6 on a permutation matrix, by the same row/column sum argument. Any word with slack (s(x)\ge2) must satisfy every one of the six exceptional permutation relations. There are at most four such words: the first symbol determines the other three through their exceptional relations with it. For each of these words (s(x)^2-s(x)\le12), while for every other word the difference vanishes. Hence
$
\|s\|_2^2\le36+4\cdot12=84.
$

For the opposite bound use the orthogonal tensor decomposition of real functions on (H(4,4)) by number (k) of nonconstant factors; write (f_k) for the level (k) components. The eigenvalues of (B) for (k=0,1,2,3,4) are (13,9,5,1,-3). All first-level components vanish since the one-coordinate margins are uniform. Each pair margin of (f) is 5 except for 4 on the exceptional permutation. The mean is (76/16=4.75), so the squared norm of its level-two contribution is
$
\frac{12(1/4)^2+4(-3/4)^2}{16}=\frac3{16}.
$
The six contributions are orthogonal; thus (\|f_2\|^2=9/8). Since the multiplicities are nonnegative integers, (\|f\|^2\ge M=76), so (\sum_{k=1}^4\|f_k\|^2\ge76-76^2/256). The nonconstant components of (s) are (-Bf_k); its constant part has squared norm (36^2/256). Consequently
$
\|s\|^2\ge\frac{36^2}{256}+76-\frac{76^2}{256}+24\frac98=85.5>84.
$
Contradiction. Together all three cases exclude (M\ge76), proving the upper bound. This uses no optimization solver or unverified search result.

## Status

Finite companion bound only; not a new original problem or verified-count increment. Independent proof review and exact optimum remain pending.
