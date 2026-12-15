# Eventual exact MSTD interval thresholds: R(k) = 8k

**Theorem (A42, 2026-12-15).** For every sufficiently large integer k, every interval of length at least 8k partitions into k nonempty MSTD sets. Consequently the minimum eventual interval threshold of Chu–Luntzlara–Miller–Shao is exactly R(k)=8k for all sufficiently large k.

This strengthens the bounded-error and eventual-constant results to the literal lower bound. It does not specify a practical onset K or claim the equality for all k. The proof uses the [coprime finite-block theorem](agent42-eventual-constant-threshold.md), revision `c6bf03376acac1c05e64b74e764391ffa0a3e286`, blob `54ed0b46e701ee587e12f139c26fc9e3dff26f5e`, and extends its explicit mixed-alphabet absorption lemma to one prescribed exceptional tile.

## 1. Inputs already proved, with exact certificates

Let I_n={0,...,n-1}, P={0,2,3,4,7,11,12,14}. An affine tile is an actual integer a+dP with d nonzero. We use three conclusions from the linked proof:

1. There is K0 such that every I_{8k}, k>=K0, has a perfect partition into k affine tiles. This follows from two coprime tile-count blocks: one power of 2 and one odd, constructed by the Gruslys–Leader–Tomon general set-system product partition theorem (arXiv:1609.02520, Theorem 5) and the mixed-alphabet lemma. It is not inferred merely from a cyclic periodic tiling.
2. On I_73 there is a uniform r-cover by affine tiles, r=37,296,256, given by 37 reflected pairs in the exact [finite certificate](../sims/finite_blocks42.py).
3. For each n>=32, the signed integer span of affine tile incidence vectors on I_n is exactly the vectors whose coordinate sum is divisible by 8. This follows from the two minors of determinants 32 and 24 at n=32, the fact all columns sum to 8, and translation of the resulting unit differences along overlapping 32-point intervals. In particular any target vector of coordinate sum divisible by 8 can be realized modulo r by a nonnegative integer weighted family of affine tiles (reduce signed coefficients to their least nonnegative residues).

All these statements concern finite integer interval tilings, not residues wrapped into an interval.

## 2. A full odd auxiliary alphabet

Choose M=73(8t+1) with t large enough that (M-1)/8>=K0. Then M=1 mod 8 and both endpoint-punctured sets I_M minus {0} and I_M minus {M-1} have perfect affine tilings, because each is a translate of I_{M-1}. Also the whole alphabet S=I_M has a uniform r-cover, by concatenating 8t+1 copies of the certified I_73 multicover.

Use U=S as the auxiliary alphabet, with distinguished symbols a=0, b=M-1. Unlike the sparse nine-point auxiliary alphabet in the coprime-block proof, this is a full interval and needs no further replacement step.

The construction in Section 3 of the coprime-block proof generalizes verbatim from U minus {a}=P and U minus {b}=Q being single tiles to each of those two sets admitting a partition into affine tiles. To spell out the only changes: in the preserve operation, fill each vertical fiber outside a using the entire chosen partition of U minus {a}; in the move operation, fill the vertical fiber over the moved old corner using the entire partition of U minus {b}. Every binary corner of U^j is an admissible puncture, by induction with these two punctured partitions. The partial tiling over a repeated uniform cover F_i still uses whole punctured fiber partitions outside F_i x {a^{j-1}}, and F_i horizontally at each new-coordinate value outside {a,b} over that subbox. Disjointness is identical because each punctured partition covers exactly the indicated fiber complement.

Thus the following consequence of that explicit lemma holds. Let F_1,...,F_m be the list (with repetition) giving the r-cover of S. Write e_i for the auxiliary corner with b in coordinate i and a elsewhere. For any t'=1+qr, q>=0, any set J of t' distinct positive auxiliary indices, and ell>=qm+t', the set

    S x (U^ell minus {e_j:j in J})

has an affine axis tiling. Indeed repeat the r-cover q times, use the partial tiling leaving exactly t' binary corners in each S-fiber of its initial qm-dimensional subbox, and move those old holes to the t' prescribed fresh corners (permuting coordinates to reserve them). This is precisely (3) in the prior proof; replacing a vertical single tile by a disjoint punctured partition changes none of the hole operations.

## 3. One prescribed exceptional MSTD class

**Exceptional-class lemma.** Let n>=32, let A be any nonempty subset of I_n, and suppose n-|A| is divisible by 8. There is a finite integer interval which partitions into one actual affine image of A and affine images of P. (The theorem applies this to MSTD sets A of sizes 9,10,11.)

Proof. Set T=I_n. The target incidence vector 1_T-1_A has total n-|A| divisible by 8. By input 3 choose a nonnegative weighted family of affine tiles G_1,...,G_L on T (repeated by weight) for which the coverage multiplicity m_y satisfies

    m_y = 1 (mod r)   if y is outside A,
    m_y = 0 (mod r)   if y is in A.

All m_y are nonnegative integers. Reserve an auxiliary corner e_{L+1} and take ell>=L+1 sufficiently large for the fiber tiling criterion above for every value t_y=m_y+1_{y in A}. Such ell exists because every t_y is a positive integer congruent to 1 modulo r; for y outside A the least possible m_y is 1, and for y in A the least possible is 0.

In the full box S x T x U^ell, for each i=1,...,L and each fixed s in S put the tile G_i in the T-coordinate at e_i. Different indices use different corners, so these copies are disjoint. In the slice at y in T, the occupied corners are exactly J_y={i:y in G_i}. If y is outside A, fill the remaining S x U^ell slice by the criterion of Section 2, using J_y of size m_y=t_y. If y is in A, apply the same criterion using J_y union {L+1}, of size m_y+1=t_y. The only uncovered set after these operations is precisely

    S x A x {e_{L+1}}.

For each y in A, tile the S-coordinate outside a by the chosen perfect partition of S minus {a}. The remaining set is {a} x A x {e_{L+1}}, a single axis copy of A. This completes the box partition. Every box tile other than this one is an axis affine image of P. In particular there is exactly ONE exceptional tile, not an uncontrolled number of copies of A.

All alphabets S=U=I_M and T=I_n are full finite intervals. The mixed-radix bijection sends the full box onto I_N where N=n M^(ell+1), sending each axis set to an actual affine image in Z. Since M=1 mod 8, N=n=|A| mod 8. The image is therefore the desired interval partition, with (N-|A|)/8 eight-point tiles and one copy of A. QED.

## 4. Finish the threshold theorem

Use the following three small MSTD sets; their sum/difference cardinalities are direct finite counts (a separate certificate check is linked in the dossier).

| Surplus s | Exceptional set A_s | Sum size | Difference size | n |
|---:|---|---:|---:|---:|
|1|{0,1,2,4,5,9,12,13,14}|28|27|33|
|2|{0,1,2,3,6,11,12,14,15,16}|32|31|34|
|3|{0,1,2,3,5,6,11,14,15,16,17}|34|33|35|

Each A_s has 8+s elements, lies in I_n and satisfies n-|A_s|=24. By the exceptional-class lemma, for each s=1,2,3 there is a finite interval I_{N_s} partitioned into k_s=(N_s-s)/8 MSTD sets, with exactly one class of size 8+s and all other classes of size 8. These are constructive existence witnesses: N_s is huge, but the proof explicitly produces the tiling without a probabilistic or numerical assertion about it.

Now fix k sufficiently large that k>=K0, k-2>=K0, and k-k_s>=K0 for each s=1,2,3. We can partition every interval of length n>=8k:
* n=8k: input 1.
* n=8k+s with s=1,2,3: concatenate the witness of length N_s=8k_s+s and a perfect block of length 8(k-k_s). This gives exactly k MSTD classes.
* n=8k+s with s>=4: concatenate a perfect block of length 8(k-2) and a two-color MSTD partition of the remaining interval of length 16+s>=20. The latter exists by Asada–Manski–Miller–Suh, Theorem 1.4 (their I=[0,n] has length n+1).

There is no gap between cases or requirement for a uniform bound on the number of surplus points. Hence R(k)<=8k for all sufficiently large k. The reverse bound R(k)>=8k follows from Hegarty's minimum eight-element theorem, *Some explicit constructions of sets with more sums than differences*, Acta Arith. 130 (2007), 61–77. Equality follows.

## 5. Status, significance and limitations

This proves an eventual exact lower-bound threshold, a stronger statement than the previous parallel bounded-error Q4 answers or the intermediate eventual-constant result. It also establishes the general exceptional-class lemma above, and all large k admit exact 8k partitions. The proof does not identify the least onset K, and the explicit GLT dimensions/multiplicities make the constructive onset enormous. It uses standard published product tiling and Hegarty/two-color theorems plus independently derived finite certificates and mixed-alphabet absorption; it does not rely on an unproved assertion about random near-perfect packings. The result is a new author-level candidate awaiting independent proof and priority review, not an extra original-problem count automatically. No full Lean formalization is claimed.
