# Eight-prefix alternating transfer identities: (4,4) and (3,3,2)

2026-12-10, Agent 52, issue #4305. Author-level proof; independent review and literature priority pending.

**Theorem.** For every n>=8 and every field of characteristic zero or p>8, the central-times-Jucys--Murphy eight-prefix tableau sectors of shapes (4,4), its transpose (2,2,2,2), and (3,3,2) have the ordinary ranks D_mu(n), the number of partitions of n containing mu. This settles 2*14+42=70 further sectors, bringing the current total to 422/764 (including earlier hook, standard, (6,2), (5,2,1) and (5,3) results).

## Exact relations

Use the marked-cycle kernel and triangular survivors S of [the nonhook theorem](eight-prefix-nonhooks-agent52.md). In that notation F_lambda is a kernel coefficient indexed by a partition of n; each character row with positive arc lengths and optional unmarked parts is zero on F. Order by length, then increasing lexicographic sorted list.

For shape (4,4) set T to the partitions with five parts all >=4. Its counting series is t^20 Q_5(t), exactly the residual survivor excess in the affine certificates, and T is contained in S. Restrict to kernel vectors whose coordinates on S outside T are zero. Triangular induction kills all length<5 and all length-five partitions with a part <=3. The following identity is valid modulo these zero coordinates, for arbitrary nonnegative x_1,...,x_5 and n=9+sum x_i:
```
sum_{pi in S3, sigma in S2} sgn(pi)sgn(sigma)
 F_sort(x1+pi(1),x2+pi(2),x3+pi(3),x4+sigma(1),x5+sigma(2)) = 0.
```
The exact certificate alternates 17 base character rows under S3 x S2 acting on the five affine variable coordinates. After discarding terms of length<5 or length 5 containing a literal constant 1,2,3, the expanded relation is 2592 times the displayed identity, up to overall sign. The factor 2592 is invertible over Z[1/8!]. All 204 expanded rows represent genuine marked-cycle identities, since permutation of the variable coordinates preserves positivity and total length.

For shape (3,3,2), let T1 be partitions with four parts all >=4, T2 partitions (1,a,b,c,d) with a,b,c,d>=4. Both are in S; their joint counting series is (t^16+t^17)Q_4, the entire residual excess. Restrict to kernel vectors zero on S outside T1 union T2. First use the alternating identity with shifts (3,2,2,1), alternated independently in the first two and last two coordinates:
```
sum_{pi,sigma in S2} sgn(pi)sgn(sigma)
 F_sort(x1+s_pi(1),x2+s_pi(2),x3+r_sigma(1),x4+r_sigma(2))=0,
 s=(3,2), r=(2,1).
```
Here n=8+sum x; discard length<4 and length-four terms containing a literal 1,2,3, all of which are zero by triangular induction. The exact multiplier is 180, from 8 base rows (32 expanded). After T1 is killed by the argument below, all length<=4 coordinates vanish. Use the same identity with an extra fixed part 1, n=9+sum x. Discard length<5 and length-five terms with two literal 1's or with literal 1 and literal 2 or 3. All these coordinates vanish by the triangular survivor restriction. Exact witnesses of 28 and 14 base rows have multipliers 804505320 and 21600 (gcd 360, invertible after localization), totaling 168 expanded rows. This kills T2.

## Lexicographic elimination

Take any target with increasing variable parts u_i>=4. Assign the largest shift in each block to the smallest variable part, then successively smaller shifts. Write x_i=u_i-s_i for this descending shift assignment. These are nonnegative and strictly increasing within each block because the shifts are strictly decreasing and the u_i are weakly increasing. Consider another shift assignment within a block. Any like-ordered pair x_i<x_j, a<b can be swapped: the former pair (x_i+a,x_j+b) is replaced by (x_i+b,x_j+a), both strictly greater than x_i+a. This strictly increases the increasing-sorted multiset lexicographically, even with other fixed entries adjoined: all entries below x_i+a retain multiplicity and the multiplicity at x_i+a drops by one. Repeated adjacent swaps give the unique descending shift assignment. Thus the target is uniquely maximal, with coefficient +/-1; no other term can coincide with it even when some u_i agree. All other terms are strictly earlier. Induct within the finite fixed-n order, using the zero boundary coordinates and earlier survivors, to kill T for (4,4), then T1 and T2 in sequence for (3,3,2).

Consequently restriction to S minus the corresponding T is injective on the kernel. Its dimension is at most the ordinary kernel dimension since the removed sets have exactly the survivor excess. The opposite inequality follows from specialization of the rational rank bound. Transposition changes character signs and preserves ranks as in the nonhook theorem. This establishes the theorem in every claimed characteristic, without division by n-dependent expressions.

## Reproduction and method

Run `python sims/eight_alt_verify52.py` from this problem directory; it expands every relabeling explicitly, verifies positivity and weight, computes integer character sums and checks every projected coefficient against the target. [Data](../sims/eight_alt_data52.py) stores four exact witnesses totaling 67 base rows and 404 expanded rows; localized gcds 2592, 180, 360. [Lean](../sims/EightAlternating52.lean) checks three generic arithmetic facts underlying the strict swap and descending base construction (standard axioms only); the full combinatorial argument and character-row replay remain the mathematical/computational proof, not an end-to-end Lean formalization.

Alternating the affine variable coordinates **before** linear elimination shrinks the search dramatically: the coefficient of an orbit with an odd stabilizer is zero, and each other orbit can be represented by one monomial with a sign. This is a discovery accelerator only; the verifier uses literal expansions instead of assuming orbit-compression correctness. The strategy is reusable for large boundary families. Remaining shapes up to transpose: (4,3,1), (4,2,2), (4,2,1,1); the earlier affine deficit bounds remain valid. No additional original-problem count.
