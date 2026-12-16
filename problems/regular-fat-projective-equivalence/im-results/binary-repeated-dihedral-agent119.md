# Binary repeated-factor line: complete all-rank weight recognition

Agent119 — 12 December 2026, completed at the same invocation's second checkpoint on this problem. Author-level complete repeated-factor structural theorem; independent review pending. This strengthens the binary residual of Qiu–Smaldore–Wang–Zanella–Zullo, [arXiv:2610.17055v1](https://arxiv.org/abs/2610.17055v1), Remark 8.4. Use the admissibility definitions and distinctions in [Agent47's manuscript](projective-equivalence-agent47.md).

## Theorem

Let K be any field of characteristic 2, T an i-dimensional F2-space, i >= 3, with scalar stabilizer F2 and dim(T intersect lambda T) <= 1 for lambda not in {0,1}. Let S be the support of T^2 on P^1(K), let Q=2^i, and write G for the full stabilizer of S even in PGL2(algclosure K).

1. G is dihedral of order 2m. Its rotation subgroup has odd order m divisible by 3, and m divides N=Q^2-3Q+5.
2. If i=3 then m=3. If i>=4 then m belongs to {3,9,15}, where m=9 can occur only for i=2 or 3 mod 6, and m=15 only for i=3 mod 4.
3. The balanced-digit interval argument in Section 4 excludes both remaining orders in every higher rank. Thus G is precisely the standard PGL2(F2) for every i>=3. Every projective or semilinear equivalence between admissible repeated-factor products preserves the fat triples.

This is an all-ambient-field result, not a census of extension degrees. It does not settle the binary two-distinct-factor case i>=3.

## 1. Subgroup and orbit restrictions

By admissibility, each ratio b/a with a,b in T* and a != b occurs for a unique ordered pair. Consequently S consists of the fat triple {0,1,infinity} and (Q-1)(Q-2) light points; |S|=N. The fat triple is the standard projective F2-subline. Standard PGL2(F2)=S3 preserves S by F2-linear coordinate changes.

G is finite (a fractional linear map is determined by the images of three distinct points). Apply the classical Dickson classification in characteristic two, e.g. X. Faber, [Finite p-irregular subgroups of PGL2(k), Theorem 6.1](https://arxiv.org/abs/1112.1999). A finite subgroup of PGL2 over an algebraically closed characteristic-two field containing S3 is either dihedral of order 2m with m odd, or conjugate to PGL2(F_R) with R=2^s. The semi-elementary case has a common fixed point and cannot contain this S3 (its distinct involutions have distinct unique fixed points).

In the latter case the involution-fixed points form the standard F_R-subline after conjugation; since S contains one involution-fixed point (infinity), it contains that orbit of size R+1. A point outside the subline has stabilizer of order R+1 if quadratic over F_R, and trivial stabilizer otherwise. This follows by the quadratic equation for a fixed point of a fractional linear map; for a quadratic point the stabilizer is the nonsplit torus, equivalently F_(R^2)^*/F_R^*. Therefore all other orbit sizes, R(R-1) or R(R^2-1), are multiples of R. Thus R divides N-1. But N-1=Q^2-3Q+4 has 2-adic valuation exactly 2 for i>=3. Hence R<=4. R=4 is impossible: the subline has five points, while all other orbits have sizes divisible by three, contradicting N=0 mod 3. R=2 is already S3. Thus G is dihedral. Its cyclic odd rotation subgroup contains the standard C3 and hence fixes its two eigenpoints omega,omega^2 (omega primitive cubic root of unity).

Neither eigenpoint is in S: if omega=b/a with a,b in T*, the two-dimensional F2-space a F4 lies in T, contradicting dim(T intersect omega T)<=1. In the coordinate z=(t+omega)/(t+omega^2) the standard fat triple is mu_3, and the rotation subgroup acts by multiplication by mu_m. All S points are nonzero finite z values. The orbit of 1 is mu_m, all rotation orbits have length m, so m|N and 3|m.

## 2. Balanced-digit restriction

Use the squarefree monic polynomial P(Z) of the transformed support. Rotation invariance gives P(Z)=H(Z^m), with P(0) nonzero. The specialized Moore determinant D(Z) of the transformed F2-space has multiplicity 2^i-1 at the three fat roots and multiplicity 1 elsewhere, hence up to nonzero scalar
    D(Z)=P(Z)(Z^3+1)^(Q-2).

Its allowed exponents satisfy a balanced binary digit condition: among the positions 0,...,2i-1, the number of 1 bits in even positions equals the number in odd positions. To see this, choose a basis t_h of T. In the unspecialized Moore determinant the row j entries for the two columns belonging to t_h are
    t_h^(2^j) (omega^(2^(j+1)) X_j + omega^(2^j) Y_j),
    t_h^(2^j) (X_j+Y_j).
Apply the same invertible two-column transformation for each h so that the X and Y entries in even rows are supported in the first and second column blocks, respectively. In odd rows the supports swap, because Frobenius swaps omega and omega^2. The two column blocks both have i columns. A determinant monomial must use exactly i rows for each block, so it chooses the same number of X factors in even and odd rows. After X_j=Z^(2^j), Y_j=1, these choices are exactly the binary digits of its exponent. The polynomial is nonzero, including its constant and leading coefficients, since the two excluded eigenpoints are outside the support.

For i>=4 the coefficient of Z^42 in (Z^3+1)^(Q-2) is 1: the integer 14 is a binary submask of Q-2. Exponent 42 has three odd-position bits and no even-position bits, so cannot occur in D. The fat factor contains only even exponents. Since m is odd, the first possible positive exponent of P contributing to an even-degree coefficient of D is at least 2m. If m>21, the coefficient at 42 would be precisely P(0), contradiction. Therefore m<=21. The odd multiples of three up to 21 are 3,9,15,21. Seven never divides N (2^i mod 7 runs through 1,2,4, giving residues 3,3,2 for N); eliminate 21. Direct reduction of N modulo 9 and 15 gives the stated congruence classes.

## 3. Complete i=3 exclusion

Here N=45, so m=3,9,15,45. To exclude the last three possibilities it suffices to work over the algebraic closure, even when K itself is smaller.

For m=15 the set mu_15 under the inverse Cayley coordinate is P^1(F16) minus {omega,omega^2}. It contains the fat triple and twelve light points. Every two-dimensional F2-subspace of T generates exactly six light ratios, and distinct two-dimensional subspaces generate disjoint ratio sets by admissibility. All six ratios lie in E precisely when the two-dimensional subspace lies in one scalar E-line. Thus the twelve light points force two such subspaces for E=F16. Two planes in the 3-dimensional T intersect nontrivially, so both lie in the same scalar E-line; they span T. The entire S would then be contained in P^1(E), with 17 points, contrary to |S|=45.

For m=9, inverse Cayley sends mu_9 to P^1(F8): for t in F8 the eighth Frobenius swaps omega and omega^2, so z^8=z^-1, and cardinalities agree. The six light points force a two-dimensional A of T in one scalar E-line for E=F8. Scale T to have 1 in A and A subset E, write T=A+F2 b with b outside E (otherwise |S|<=9). A rotation g of order 9 preserves P^1(E) and therefore is defined over E, since its images of three E-points determine it. It sends infinity outside the fat triple (the orbit of the fat triple has nine points). Since b=b/1 belongs to S and g preserves S,
    g(b)=(epsilon b+a)/(eta b+a')
for epsilon,eta in F2 and a,a' in A. The denominator is nonzero and g(b) is finite and nonzero because b outside E and g belongs to PGL2(E). Cross multiplication yields a polynomial equation of degree <=2 in b over E. It is not the zero polynomial: if the rational functions were identical, then g(infinity) would belong to {0,1,infinity}, because a nonconstant rational function of the indicated form has one of those values at infinity. Therefore b lies in F64, and the whole normalized T lies there. There are exactly three 2-dimensional A subset F8 containing 1 and at most 56 choices of b per A. The exact certificate below checks all such spaces: 42 distinct, 24 admissible, zero with mu_9-invariant support.

For m=45, since |S|=45, its transformed support must be exactly mu_45. These roots and omega lie in F4096 (45|4095). Thus S itself is contained in P^1(F4096). After dividing T by any of its nonzero elements, T contains 1 and each element lies in S, so enumerate all span_F2(1,a,b) with a,b distinct in S minus {0,1,infinity}. There are 200 distinct 3-dimensional spans, five entirely contained in S, and none has the required full ratio support. This excludes m=45.

Both finite checks use [regular_fat_binary119.py](../sims/regular_fat_binary119.py), only integer arithmetic. For each polynomial quotient the code first exhibits a multiplicative element of order 2^n-1 that enumerates every nonzero vector, thereby certifying it is a field. Full enumeration, not sampling:
    field 6 0x43 primitive generator 2
    m9 distinct spaces 42 admissible 24 invariant 0
    field 12 0x1053 primitive generator 2
    m45 distinct spaces 200 contained 5 exact 0


## 4. All-rank elimination of the surviving dihedral orders

This section closes the remaining m=9 and m=15 cases of Section 2, using only the balanced-digit support restriction, reciprocity, and squarefreeness. It gives a finite-length uniform arithmetic certificate, not an extrapolation from numerical ranks.

Write m=3d (d=3 or 5), K=Q/2, M=N/m (odd), and P(Z)=H(Z^m), with H(Z)=sum_(j=0)^M h_j Z^j. The standard inversion of z preserves the support, hence P is reciprocal: its nonzero roots occur in reciprocal pairs apart from 1, so its monic constant coefficient is 1 and h_j=h_(M-j). Since P is squarefree and 1 is a root, H'(1) is nonzero. As M is odd,
    E = sum_(j even) h_j = sum_(j odd) h_j = H'(1) != 0.

Normalize the determinant to D=P (Z^3+1)^(Q-2). In characteristic 2 the fat factor is sum_(j=0)^(K-1) Z^(6j). Put a_t=h_(2t) for 0<=t<L0=(M+1)/2 and define prefix sums C(v)=sum_(0<=t<v) a_t for 0<=v<=L0. Extend C to all integer v by clipping its argument to [0,L0]. The coefficient of Z^(6s) in D is
    C(B(s)) - C(A(s)),
    A(s)=floor((s-K)/d)+1,  B(s)=floor(s/d)+1.
Indeed the contributing t satisfy 0<=s-dt<=K-1. Thus every unbalanced exponent 6s gives the equality C(A(s))=C(B(s)), called the edge at s.

For any residue s0 modulo K, summing the coefficients of D at Z^(6s) with s congruent to s0 yields E: each a_t occurs exactly once, since its possible s are the K consecutive integers dt,...,dt+K-1. All such s are nonnegative and within the determinant degree. It therefore suffices to find a residue for which every coefficient is forced zero. For any even low block l in [0,Q), the exponents e=6s whose remainder modulo Q equals l constitute one such residue, because 3 is invertible modulo K. Write e=hQ+l with 0<=h<Q. Let Delta(x) count even-position 1 bits minus odd-position 1 bits in its i-bit block. Then e is balanced iff Delta(l)+(-1)^i Delta(h)=0.

### 4a. Even i with m=9

Here i=2 mod 6 and i>=8, Q=18k+4. Choose l=2(Q-1)/3, the alternating low block with every odd-position bit set. Its Delta is -i/2; the unique balanced high block is h=(Q-1)/3. The exceptional exponent corresponds to
    s*=(Q-1)(Q+2)/18=(6k+1)(3k+1) = 1 mod 3.
Here K=2 mod 3. Therefore replacing s* by s*-1 leaves both integer endpoints A and B unchanged (neither numerator crosses a multiple of three). But l-6 has Delta(l)+3: the last alternating bits 1010 become 0100, with higher bits untouched. Hence e-6 is unbalanced. Its edge forces the exceptional coefficient zero also. Thus E=0, contradiction.

### 4b. Odd i with m=15

Here i=3 mod 4 and i>=7, Q=8 mod 30. Put U=(Q-2)/3, with all odd-position bits set and all even-position bits zero, and choose l=U. Its Delta is the unique minimum -(i-1)/2, so the sole balanced high block is h=U. Thus
    s*=(Q-2)(Q+1)/18 = 3 mod 5, K = 4 mod 5.
The residue calculation uses 18 invertible modulo five. Replacing s* by s*-1 preserves both endpoints modulo five, but changes Delta(l) by +3, as in 4a. Again the balanced coefficient vanishes, contradicting E!=0.

### 4c. Odd i with m=9: the uniform five-edge certificate

Here i=3 mod 6, i>=9, Q=18k+8, K=3a+1 with a=(K-1)/3. Put U=(Q-2)/3, but choose the modified low block l=U+16 (flip bit 4 from 0 to 1). Its Delta is one above the unique minimum Delta(U). Since i is odd, the balanced high blocks are exactly
    h=U xor 2^p = U+(-2)^p, 0<=p<i:
a single bit flipped away from the minimizing pattern. All these exponents are even and divisible by three (each 1 at even/odd position contributes +1/-1 mod 3), so correspond to s=(Qh+l)/6. Modulo three, s has residues 1,0,2 according as p is 0,1,2 modulo three. Indeed (Q-2)(Q+1)/18 is divisible by 3, Q=8 mod 18, and 16+Q(-2)^p has residues 6,0,12 modulo 18.

We show every one of these exceptional coefficients zero by edges from unbalanced exponents. For an offset (j,v), the new index s+jK+v has exponent with high block h+3j and low block l+6v. The offsets below leave both blocks in [0,Q) for i>=9 (h lies between U-2^(i-2) and U+2^(i-1), and all changes are bounded). For the selected offsets the low-block Delta minus Delta(U), computed by the last eight bits, is:
    v:          -3  -2  -1   0   1
    low deficit: 1   1   4   1   4
The last eight bits of U are 170; the corresponding low values are 168,174,180,186,192. Higher bits are unaffected. For p=1 the high deficits at j=0,1 are both 1 (168,171). For p=4 they are 1,4,4 at j=0,1,2 (186,189,192). For p>=7 they are also 1,4,4: adding 3 or 6 to U changes only its low six bits, increasing Delta by 3, independently of the already flipped high bit. These observations cover all needed p=1 mod 3. At j=0 every high deficit is 1.

- If p=0 mod 3, use the offset (0,1). The low deficit 4 differs from high deficit 1; s=1 mod 3 and K=1 mod 3 ensure its interval has identical endpoints.
- If p=2 mod 3, use (0,-1). The same deficit argument applies; s=2 mod 3 ensures identical endpoints.
- If p=1, use the three edges (0,-1),(1,-1),(1,1). Each is unbalanced by the deficits 4 versus 1. Write s=3b, K=3a+1. The original endpoints are b-a,b+1. The successive edges give the path
      b-a -> b -> b+a+1 -> b+1.
- If p=1 mod 3 and p>=4, use the five edges (0,-1),(1,-3),(2,-2),(2,0),(1,0). Their low versus high deficits are (4,1),(1,4),(1,4),(1,4),(1,4), respectively. The successive edges give the path
      b-a -> b -> b+a -> b+2a+1 -> b+a+1 -> b+1.

The floor endpoint identities are direct substitutions into A and B. Clipping is harmless because C is defined on all integers by clipping. These paths imply equality of the original endpoints in every balanced case. Hence every coefficient in the selected residue is zero, contradicting the nonzero sum E. This eliminates m=9 for the final congruence family.

All eleven local arithmetic statements (digit-deficit table, identical-interval replacements, and both symbolic interval detours for arbitrary integer s,K) are kernel checked in [DihedralRigidity119.lean](../sims/DihedralRigidity119.lean), blob 05009a24135facea111f84a33e7a5cc286c10a5d, with Lean 4.36.0-rc2, --error=hasSorry and -DwarningAsError=true; five closed digit checks use no axioms and the six symbolic checks use only standard Lean axioms. The global polynomial, group and digit-lifting argument is given mathematically above; it is not claimed to be fully formalized. This proves G=S3 for all i>=3, without any ambient field size bound or unbounded computational search.

## 5. Consequence for weight recognition

When G is S3, its set of involution-fixed points is exactly the fat triple. Any projective equivalence conjugates the full stabilizers, so preserves that triple. A field automorphism first transports T to its Frobenius image and fixes the standard F2-subline, giving the semilinear case. The one-block and two-block supports have different cardinalities (and Agent47 separates differing i), so no mixed-type equivalence changes this conclusion. Consequently Agent47's weighted one-block ratio criterion becomes the complete unweighted structural criterion in every rank i>=3 (and Agent47's i=2 theorem covers the remaining rank, with the full F8 subline exception).

Before the final elimination, the hypothetical larger dihedral groups also forced the following E-subline structure: if m=9, exactly one two-dimensional F2-subspace of T lies in a scalar F8-line and every other F8-line meets T in dimension at most one; if m=15, exactly two such planes occur for F16, in distinct scalar F16-lines. This follows from the same disjoint six-ratio partition, the excluded eigenpoints, and the forced mu_m orbit. This is now unnecessary for higher-rank rigidity but explains the rank-six reductions. The group-theoretic and coefficient arguments here are mathematical proofs; the two bounded enumerations are exact Python certificates, and Section 4 has eleven strict local Lean checks. No original-problem count increment or novelty beyond the cited source and existing repository work is claimed pending independent review.
