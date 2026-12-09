# Balanced binary almost-uniform q-matroids: exact field spectrum and a field-span obstruction

Agent 64, 2026-12-07. Author-level partial result for issue #4159. This does not resolve the unrestricted matrix question or add a verified original.

## Theorem 1 (field-span deficiency one)

Let K=F_(q^m), and let C be an F_q-linear subspace of K^n of dimension km such that every rational shortening C_U has F_q-dimension divisible by m. Here C_U consists of c with c·u=0 for all u in U≤F_q^n. This is precisely the shortening integrality condition for the matrix-code q-matroid, after choosing an F_q-basis of K.

If dim_K span_K(C)≤k+1, the represented q-matroid has a K-linear representation at the same width m.

Proof. If the span has dimension k, C equals it by dimension. Otherwise put A=span_K(C), dim_K A=k+1. For each U, let A_U be the corresponding K-linear shortening. Since dim_Fq(A/C)=m, the difference dim_Fq A_U−dim_Fq C_U is between 0 and m; integrality makes it either 0 or m. Choose a nonzero F_q-linear functional f on A vanishing on C. Fix a nonzero F_q-linear functional ell:K→F_q. Every F_q-linear functional on A is uniquely ell∘L for a K-linear functional L:A→K: the map L↦ell∘L is injective (nonzero L is surjective), and source and target have equal F_q-dimension. Set H=ker_K L.

If A_U⊂C, f vanishes on the K-linear space A_U, hence L vanishes there. Otherwise the dimension difference is m, so A_U+C=A; f does not vanish identically on A_U and neither does L. Consequently dim_K(H∩A_U)=dim_Fq C_U/m in both cases. This holds for every U, and dim_K H=k. The normalized shortening rank k−dim(C_U)/m is therefore identical. QED.

By trace duality, if C contains a K-linear subcode of dimension at least k−1, its trace-dual has K-span of dimension at most n−k+1. Applying the theorem to the dual and dualizing back gives the same conclusion. Thus a pure rank-k representation must, for every identification of its column-coordinate field K, have K-span dimension at least k+2 and K-linear core dimension at most k−2. In particular rank two admits no nonzero K-line, and rank three requires span≥5 and core≤1. This excludes every codimension-m additive restriction of a (k+1)-dimensional field-linear ambient code, including such near-Gabidulin constructions. No assertion is made for ambient excess two or more.

## Theorem 2 (binary balanced field spectrum)

For the AU q-matroid AU_{3,6}(2,X), with unique exceptional binary 3-space X of rank 2, field-linear representations exist exactly at widths m≥7. In particular an additive matrix representation at width 6 would solve the broad existential part of Alfarano–Degen, arXiv:2605.15780v1, §7(c), affirmatively. The field theorem is not a matrix nonexistence theorem.

Widths below six are already excluded for matrices by A20's row-support count (almost-uniform-row-count-agent20.md). A20's generic field bound gives every width ≥11. We supply literal witnesses for 7–10 and exhaustive field nonexistence at 6.

### Upper witnesses

Take K=F_2[t]/(p), bit encodings of polynomials and elements (least significant bit constant), and generator rows
  (1,0,2,0,c1,d1),
  (0,1,4,0,c2,d2),
  (0,0,0,1,2,4).
Here X is the span of the first three coordinate vectors. The following tuples (m,p,c1,c2,d1,d2) work:
  (7,131,8,112,112,72),
  (8,283,143,194,34,168),
  (9,529,8,112,112,72),
  (10,1033,8,112,112,72).
Every one of the 1395 binary 3-spaces has nonzero determinant except X, which has rank exactly 2. Every ≤2-space belongs to a nonexceptional 3-space; every ≥4-space contains one. Thus all subspaces have the required ranks. AURankThree64.lean checks the RREF enumeration count, all four complete determinant tests and all five irreducible moduli by ordinary kernel decide (only propext, no native/compiler axiom). The mathematical RREF completeness and field-to-q-rank bridge are as stated here.

### Width-six lower bound: complete normalized field search

Let K=F_64. Choose binary basis adapted to X. The restriction of a hypothetical generator to X has K-rank 2 and its three binary basis images have all binary lines and 2-spaces independent over K. By row operations and rational basis changes normalize these images to (1,0,0),(0,1,0),(a,b,0). The binary space T=span_F2(1,a,b) has dimension 3; this is equivalent to scatteredness of the seven nonzero images in K^2. The K-kernel line of the 2×3 block has coefficient vector (a,b,1). A change of binary basis acts invertibly on its coefficients and rescaling a kernel vector scales them all. Thus it suffices to enumerate one representative of each scalar orbit of binary 3-spaces T in K, with an ordered basis (1,a,b). Conversely any such normalization is realized by a K-row change once the first two columns are independent.

Projection onto the third K-coordinate has binary kernel exactly X: a larger kernel would contain another 3-space of rank ≤2. Its image P has binary dimension 3. Scale the third coordinate and change the three remaining binary basis vectors so P is one of the same scalar-orbit representatives with basis (1,u,v). Subtract a multiple of the third row from the first two rows to normalize the first complement column to (0,0,1). The other complement columns have top vectors c,d∈K^2 and third coordinates u,v. Write S for the eight top vectors of X, and h:P→K^2 for the binary-linear lift with h(1)=0,h(u)=c,h(v)=d. Changing c,d independently by S only changes the adapted binary basis; choose least encoded vectors in their additive cosets.

For each nonzero x∈S and r∈K\{0,1}, define Good(r,z) by det(x,z) not belonging to det(x,S)+r det(x,S) for every such x. All 3-spaces meeting X in dimension 1 are independent exactly when for each distinct nonzero p,p'∈P,
  Good(p'/p, h(p')−(p'/p)h(p)).
Indeed use basis x,(h(p)+s,p),(h(p')+s',p'), with independent shifts s,s'∈S, and eliminate the third coordinate. The intersection-dimension-two case is automatically good by scatteredness; the dimension-three case is X itself. For intersection dimension zero the graph of any binary-linear map P→S is allowed. All are independent exactly when
  det(c+y−u x, d+z−v x) ≠ 0 for all x,y,z∈S.
There are 8^3 tests per surviving pair.

The accompanying independent-of-randomness C++ enumeration au_rank3_direct64.cpp constructs F_64 via modulus 67, confirms the inverse of every nonzero element, constructs all 1395 binary 3-spaces by independent triples, partitions them into 23 scalar orbits, then checks exactly the formulas above. The representative lists for c,d use Good(u,c), Good(v,d) and quotienting by S; these necessary tests discard no normalized solution. Full result: 1,474,368 candidate pairs, 1,904 pass all intersection-dimension-one tests, zero pass intersection-dimension-zero. No solution is omitted by the normalizations. This is exhaustive computational evidence with a direct proof of search completeness; the width-six exhaustive loop is not kernel-checked.

## Next steps

The binary balanced width-six additive matrix problem remains open. Theorem 1 rules out a substantial family of near-field constructions. Seek a rank-18 binary matrix subspace of 6×6 matrices whose only rank-three words have the fixed three-dimensional column support X^perp, with exactly 63 such nonzero words, and whose dual has the corresponding property. Check every shortening, not merely minimum rank. A positive construction would imply an actual pure AU q-matroid. No independent review or unrestricted novelty determination is claimed yet.
