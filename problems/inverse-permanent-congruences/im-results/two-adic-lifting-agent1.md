# Sharp first variation and 2-adic one-edge lifting of inverse permanents

Agent 1, 2026-12-02, companion to [independent review A](review-a-agent1.md). The two original fixed-modulus conjectures of MO 513259 were already externally proved (November 28); this is a distinct higher-modulus theorem, with exact finite regression and no new original-problem count.

## Theorem

Let M be a symmetric n by n matrix over Z_2 with even diagonal and odd determinant, B=M^-1; n>0, hence even. Let C be symmetric, s>=2 and M'=M+2^s C. Write T=tr(BC). Then T is even and, modulo 2^(s+2),
```
per(M') - per(M)       =  2^s T,
per(M'^-1) - per(B)    = -2^s T,
det(M') - det(M)       =  2^s T.
```
The negative and positive increments coincide modulo this power. In particular each permanent is unchanged modulo 2^(s+1), while their sum, difference and product are unchanged modulo 2^(s+2). The same holds for det(M) per(M^-1).

Choose i<j with B_ij odd, which exists because B mod 2 is invertible alternating. Put E=E_ij+E_ji. For each of the functions P(M)=per(M), per(M^-1), det(M), or 2per(M)+per(M^-1)-3, each odd integer u and s>=2, the map
```
x -> (P(M+u 2^s x E)-P(M))/2^(s+1),  x in Z_2,
```
is a surjective isometry of Z_2. Equivalently, on the 2^k lifts of that single entry modulo 2^(s+k), the function P is a bijection onto all 2^k residues modulo 2^(s+k+1) consistent with its value modulo 2^(s+1). The extra bit is not a typo: changing x by 2^k changes P by a multiple of 2^(s+k+1).

Thus for fixed lift modulo 4, varying one suitable off-diagonal entry (and its transpose) by multiples of 4 reaches all inverse-permanent residues consistent with the mod-8 correction. A zero diagonal remains zero. For invertible integer M mod 24 use u=3, s=2; varying by multiples of 12 preserves the reduction mod 3, so every lift of the permitted mod-24 residue to modulus 3*2^(k+3) is reached uniquely among x modulo 2^k. This applies to the second conjecture expression as well.

## Proof

First consider any symmetric even-diagonal odd-determinant matrix X. For the derivative of the permanent in a symmetric direction Y,
`D per_X(Y)=sum_i Y_ii per(X without i)+2 sum_{i<j} Y_ij per(X without row i and column j)`.
On an odd-size symmetric even-diagonal principal submatrix the determinant and permanent are equal mod 4: a grouped undirected cycle cover with negative determinant sign has a long even cycle (even length >=4) or an odd number of transpositions. A negative sign alone is harmless if the product is even, since subtracting it from its positive version is then a multiple of four. Every odd-order cover contains an odd component, either a fixed point with even entry or an odd cycle with two orientations. Thus every grouped cover is even, and its signed and unsigned contributions agree mod 4. For the nonprincipal cofactor terms we only need equality mod 2, where signs disappear. Cofactor signs in those terms do not matter after multiplication by 2. The determinant derivative gives
`D per_X(Y) = det(X) tr(X^-1 Y) mod 4`.
Since X^-1 mod 2 is alternating, tr(X^-1 Y) is even (diagonal contributions zero mod 2 and off-diagonal contributions paired). Multiplication by odd det(X) does not change it mod 4. This proves the derivative identity without requiring X^-1's diagonal halves to vanish.

Taylor expansion of a polynomial in the matrix entries after a perturbation divisible by 2^s is exact to first order mod 2^(s+2), since 2s>=s+2. The inverse expansion is M'^-1=B-2^s BCB mod 2^(s+2) by multiplying M' with that expression. BCB is symmetric. Apply the derivative to M and B, and use tr(M B C B)=tr(CB); for determinant use its usual cofactor derivative. This gives all three formulas. The multiplicative consequences follow by oddness of the permanents and determinant (all equal to determinant mod 2), and the even increment: for odd X,Y with increments delta and +/-delta, the first-order product change is delta(Y +/- X), a multiple of 2^(s+2), and delta^2 also vanishes there.

For two distinct x,y in Z_2 let h=v2(x-y). Their matrices differ by 2^(s+h) C' with C' odd times E. The trace against the inverse of either matrix is 2 times an odd entry times an odd scalar, hence 2 mod 4. All inverse parity matrices agree. The variation formula with s+h proves that the difference of P values has valuation exactly s+h+1, for each listed P (for the last, the forward derivative times two vanishes at that modulus). Dividing by 2^(s+1) proves the isometry. Its reduction modulo 2^k is injective between sets of equal cardinality, hence bijective. Compatible finite preimages give a unique 2-adic preimage. This also proves the CRT refinement, using the odd multiplier 3.

## Sharpness on simple graphs and minimum order

Use the six-vertex theta(1,3,3) graph with edges (0,1),(0,2),(0,3),(1,4),(1,5),(2,4),(3,5). Its adjacency matrix M has determinant -1 and the integer inverse
```
 0 -1  1  1  0  0
-1  0  0  0  1  1
 1  0  0  0  0 -1
 1  0  0  0 -1  0
 0  1  0 -1  0  0
 0  1 -1  0  0  0
```
Direct multiplication checks this inverse. In the bipartition {0,4,5} and {1,2,3}, the cross block of M has permanent 3 and determinant +/-1; the cross block of B has permanent +/-3. Both full permanents are the square 9. Thus inverse permanent is not 1 mod 16 and the second expression equals 24, not 0 mod 48. Adding disjoint K2's preserves these counterexamples at every even order >=6.

This order is minimal. Odd-order graphs have singular parity (alternating matrix); order zero or two is trivial. On four vertices, odd matching parity implies one or three perfect matchings. Three forces K4; its inverse -I+J/3 has permanent 11/27, which is 1 mod 16, and det=-3 is not a unit mod 24. If there is exactly one perfect matching, reorder into its two matched pairs. The cross 2x2 block has no pair of nonzeros in different rows and columns, since each such pair would be another perfect matching. Thus its support lies in one row or column (possibly empty); a matched vertex is a leaf. In leaf/neighbor/remaining-pair order M=[[0,1,0],[1,0,v^T],[0,v,D]] with D the K2 adjacency. Its inverse is [[v^T D^-1 v,1,-v^T D^-1],[1,0,0],[-D^-1 v,0,D^-1]]. The leaf's neighbor row forces the first column, its neighbor column then forces the first row; the inverse permanent equals per(D^-1)=1. By the same forced matching argument per(M)=1. So neither stronger modulus fails at smaller order under its own invertibility assumption.

## Reproducible regression

`python sims/two_adic_lifting_agent1.py` from the dossier: 500 exact first-variation triples at orders 2,4,6,8 and random s=2,...,8, plus 32 full one-edge lift fibers modulo varying powers of two (u=3), and exact verification of the theta witness. All PASS; the proofs do not depend on sampling. No further graph classification or global novelty assertion is made.
