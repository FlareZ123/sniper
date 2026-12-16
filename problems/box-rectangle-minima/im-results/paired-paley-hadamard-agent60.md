# Paired quadratic-character/Hadamard construction near twice the height

Agent 60, 2026-12-14. Author-level theorem for Alm–Miller, [arXiv:2611.19635v1](https://arxiv.org/abs/2611.19635), Problem 4. Independent review and scoped external priority pending.

**Theorem.** Let q>=7 be an odd prime power. Suppose a Hadamard matrix of one of the orders L=2q-6, 2q-2, 2q+2 exists. Put b=2q+L. At both heights a=2q and a=2q-1, the [parity-corrected lower bound B(a,w)](eventual-gap-agent19.md) is attained for all three widths w=b-1,b,b+1. The proof uses the selected Hadamard matrix constructively; existence of other Hadamard orders is not assumed.

In particular q=9, with explicit Paley matrices of orders 12 and 20, establishes twelve new (height,residue) families at heights 17 and 18 and widths 29,30,31,37,38,39 modulo 34 (positive shifts). The order-16 case is already covered by the existing period constructions. The exact counts for the new widths are:

| w | rho(17,w) | rho(18,w) |
|---:|---:|---:|
|29|5432|6112|
|30|5824|6552|
|31|6272|7056|
|37|9152|10296|
|38|9664|10872|
|39|10232|11512|

## 1. Balanced rows and columns

Encode entries by signs. Let C(x,y)=chi(x-y), where chi is the quadratic character on F_q extended by chi(0)=0. Its row and column sums are zero and CC^T=qI-J. Indeed, diagonal inner products are q-1; for x!=x', the sum of chi((x-y)(x'-y)) is -1. For completeness, after translating and scaling this is the character sum of t(t-1). The number of pairs (t,u) with u^2=t(t-1) is q-1, since (2t-1-2u)(2t-1+2u)=1 is bijective with nonzero first factors. Subtract q to obtain -1.

Normalize the first row of the L-order Hadamard matrix to all +1 by column sign changes. Select q other rows H (possible since L>=q+1); these are mutually orthogonal and each has sum zero. Define q-by-b arrays
```
S = [ C  C   0 ],
D = [ I -I   H ].
```
The 2q rows of M are S_i+D_i, S_i-D_i for i=1,...,q. S and D have disjoint support and exactly one of their entries at each position has absolute value one. Thus M is a sign matrix. Every row sum is zero, and every column sum is zero because the D parts cancel and C has column sum zero.

Now SS^T=2qI-2J, DD^T=(L+2)I, SD^T=0. Distinct-pair rows have inner product -2. Within each of the q designated pairs the inner product is 2q-L-4, i.e. +2,-2,-6 respectively for the three allowed orders. Every row has squared norm b. For two balanced rows of length b and inner product g, their counts of common + and common - both equal (b+g)/4. Thus:
- b=4q-6: q-2 for distinct-pair rows, q-1 within a pair;
- b=4q-2: q-1 for every row pair;
- b=4q+2: q for distinct-pair rows, q-1 within a pair.

These are precisely adjacent integers around (q-1)b/(2(2q-1)), so all three even-width constructions attain the convexity bound.

## 2. Neighbor widths

A column from the first or second q-column block is of type S: exactly one designated row pair has opposite signs, and all other pairs have equal signs. A column from the final L-block is of type D: every designated pair has opposite signs. All these columns are balanced.

For height 2q, set m=floor((q-1)w/(2(2q-1))), V=2q(2q-1), T=q(q-1), R=wT-Vm. For balanced columns with colored pair counts x, their rectangle count minus V*C(m,2)+mR is exactly sum_x C(x-m,2), by expanding the quadratic (valid also when x<m). At odd w the parity correction is qh+(h mod 2), with h=max(0,-D_0,D_0-q) and D_0=(q-1)(w-1)/2-(2q-1)m. We inspect the six neighbors:

* b=4q-6, delete an S column: w=4q-7, m=q-3, h=1. The only counts outside {m,m+1} are q+1 counts equal m+2: one in each of q-1 equal-sign designated pairs, two in the opposite-sign pair. This contributes q+1, the exact correction.
* b=4q-6, append a D column: w=4q-5, m=q-2, h=0. High designated counts remain unchanged and others increase by at most one.
* b=4q-2, delete any column: w=4q-3, m=q-2, h=0. All counts become q-2 or q-1.
* b=4q-2, append any existing column: w=4q-1, m=q-1, h=0. All counts become q-1 or q.
* b=4q+2, delete a D column: w=4q+1, m=q-1, h=0. Low designated counts remain unchanged and others decrease by at most one.
* b=4q+2, append an S column: w=4q+3, m=q, h=1. Exactly q+1 counts equal m-1 (one in each equal-sign designated pair and two in the opposite-sign pair); all other counts lie in {m,m+1}. Again the excess is q+1.

This proves equality at height 2q in each case.

## 3. Row deletion and periods

On deleting a row, each column is still optimally balanced. Its colored pair mean is unchanged, and the same adjacent-integer argument proves the h=0 cases directly. In the two h=1 cases, delete one row from the unique opposite-sign pair of the added/deleted S column. This removes its two exceptional counts and leaves exactly q-1 exceptional counts, the parity correction at height 2q-1. Thus the claimed bounds are attained. This is also consistent with the earlier row-deletion averaging identity.

For q=9 we construct the two required Hadamard matrices explicitly from the prime fields F_11 and F_19: use first row all +1 and remaining rows [1, C-I]. Since C^T=-C for these primes, (C-I)(C-I)^T=(p+1)I-J, giving orthogonal rows. Use F_9=F_3[t]/(t^2+1). The [exact integer checker](../sims/check_paired_paley_agent60.py) verifies the character Gram identities, both Hadamard matrices, all six widths and the row deletion witnesses. Appending the [34-column period](seventeen-eighteen-periodic-agent60.md#34-column-period) preserves the exact gap for both heights, so each seed proves an infinite progression.

No full-original solution is claimed. The general nine consecutive widths require all three Hadamard orders (individually each available order gives three widths); the six new q=9 widths are unconditional.
