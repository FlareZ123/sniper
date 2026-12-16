# Constant-support EJM cosine deformations and exact local rank

Agent25, 2026-12-12. Author-level companion to [the all-odd solution](../results/odd-cosine-agent25.md), not another original-question count. All claims below are analytical except explicitly finite integer certificates. The notation, exact paired-character criterion, and conjugated Pauli table are as in that manuscript, Sections 1–3.

## 1. A fifteen-point support for every n>=6

The original all-odd solution uses a codimension-two support for n>=7. A much smaller choice works for every n>=6, irrespective of parity. Write m=n-1 and v=sum of e_j over even internal indices 2<=j<=n-2. Let
U=span_F2{e_1,e_m,e_n,v}, and s=1_{U minus zero}.

There are at least two nonadjacent indices in v for n>=6, so these four generators are independent and the support has exactly 15 strings. All odd-row shifts are in span{e_1,e_m,e_n}, hence in U. Every even-row shift has internal part equal either to a single internal unit vector (at an end of the chain) or to an adjacent pair of internal units. None is 0 or v: v has at least two nonadjacent entries. Thus the even shifts lie outside U. For the even X character b=d, a boundary edge pairs to 1 with its endpoint generator, and an interior edge pairs to 1 with v, because the two adjacent internal positions have opposite parity. Every even Y character pairs to 1 with e_n. The subspace criterion in the original manuscript now proves the exact universal cosine law for all n>=6 with only 15 phase changes. In polynomial form, use the sum of the 15 point indicators; its length is O(n). For n=5 use the original 11-point support.

This construction does not use large-n approximations or the source's alternating coordinate-zero support. The difference is that v is one nonlocal binary generator, not a freely varying set of coordinate directions.

## 2. A lower bound for all binary straight-line supports

Fix n>=3, let s:V→{0,1} be any Boolean deformation with s(0)=0 satisfying the componentwise cosine law for every theta (with unchanged baseline signs). Put S={s=1}, T=S union {0}. By the exact criterion, for every odd row d is in S and sum_{z in T} chi_b(z)=0. Indeed the oriented normal sum is sum_{z≠0,d} chi_b(z)s(z), because chi_b(z+d)=-chi_b(z); since s(d)=1 and chi_b(d)=-1, adding the exceptional points gives the asserted zero. For every even row d is outside T and
sum_{z in T, z+d outside T} chi_b(z)=0.
This follows by adding the exceptional point 0 to the normal cut sum -1; the even character is invariant under translation by d. These equations are necessary, not merely sufficient.

Put m=n-1. The odd shifts force F={0,e_1,e_m}+{0,e_n} ⊆ T, a six-element set. Let R=T minus F have cardinality r. For each suffix character T_j=e_j+...+e_n, the six forced points cancel in e_n pairs. Consequently on the R rows, each suffix-parity column q_j(z)=sum_{k=j}^n z_k mod 2 has weight r/2. In particular r is even. For each j<n the coordinate column z_j=q_j XOR q_(j+1) has even weight, since the symmetric difference of two equal-size subsets has even size. The odd characters e_1 and e_m also have zero sums on T; in F each endpoint coordinate has exactly two ones. Thus R must have r/2+1 ones in each endpoint column. This number is even, giving r ≡ 2 (mod 4), hence
|T| ≡ 0 (mod 4),  |S| ≡ 3 (mod 4).

For n>=5 the possibility r=2 is impossible. In that case the two R points have complementary values in every suffix column, so their difference is exactly e_n. Both have first and mth bits 1 (the endpoint weight requirement is two). Then T=T'×F2 in the last coordinate, with T'={0,e_1,e_m,w}, where w has both endpoint bits 1. Consider the internal edge d=e_2+e_3, with b=d, which exists since m>=4. No two T' points differ by d: their differences involving w have at least one endpoint bit, and the other three points differ only on endpoints. Hence the even condition would require sum_{z in T'} chi_d(z)=0. But its first three terms are all +1 and the last is ±1, contradiction. Thus r>=6 and |S|>=11. This lower bound does not assume e_n-invariance or a linear support.

Combining with Section 1, for every n>=6 the minimum size of such an orientation-preserving binary deformation is either 11 or 15; for n=5 it is exactly 11. The following explicit supports achieve 11 also at n=6,7,8. Let T=T'×F2 (last coordinate free), use little-endian codes on the first n-1 bits, and remove zero:
| n | T' |
|---:|---|
|5|{0,1,5,8,13,14}|
|6|{0,1,5,16,21,22}|
|7|{0,1,13,32,42,43}|
|8|{0,1,21,64,84,85}|

The paired sums were checked exactly in Python and Lean. The check can use the support alone: for odd rows sum chi_b(z) over z∈S except d, and require s(d)=1 and sum=0; for even rows sum chi_b(z) over z∈S with z+d outside S, and require s(d)=0 and sum=-1. This is equivalent to the original pair criterion for the reasons given above. No claim is made here about the exact 11-versus-15 choice for n>=9; the restriction is now a bounded combinatorial question, not a failure of the original odd-family theorem.

## 3. Exact phase-to-Bloch Jacobian at the selected EJM

The source Section V computes numerical ranks for n=2,...,6, and gives dimension 2^n-3n whenever the regularity Jacobian has full row rank. We prove that rank for every n>=4, as well as a stronger local surjectivity statement.

Use phase coordinates p:V→R with p(0)=0, measured in radians. A general perturbed gauge amplitude is h_p(z)=i^{1_{z=0}} exp(i p(z)). Let F_i(p) be the expectation of the ith single-qubit Pauli (order X,Y,Z at each qubit), divided by its nonzero baseline EJM expectation. Thus F(0)=(1,...,1). This is a real analytic map from R^(N-1) to R^(3n). The source's real multilinear coefficient coordinates are linearly invertible with these phase values by Boolean interpolation (with constant/global phase fixed).

For an odd row with shift d and character b, the derivative of the special pair vanishes, and the normal pairs give
L_i(p)=sum_{z≠0} chi_b(z)p(z)+p(d).
For an even row, normal real parts have zero derivative and the exceptional product i exp(-i p(d)) has real part sin p(d); its baseline paired sum is -1. Hence L_i(p)=-p(d). These formulae follow directly from the paired-character calculation without restricting p to be Boolean.

### Full row rank for n>=8

Suppose a real linear combination of all 3n derivative rows vanishes. The odd rows have n+2 distinct nonzero character frequencies: T_1,...,T_n and e_1,e_(n-1). The only duplicate pairs are the rows (Y_1,Z_2) and (X_n,Z_(n-1)). Let g(z) be the resulting linear combination of these n+2 distinct characters, grouping duplicate coefficients. All non-character terms in the row combination are supported on the shifts d. Therefore g vanishes outside D={0} union {all shifts}. The five odd shifts and 2n-4 distinct even shifts give |D|<=2n+2.

An elementary Fourier support inequality suffices. For g=sum_{b∈B} c_b chi_b, orthogonality gives sum_z g(z)^2=N sum_b c_b^2, while pointwise Cauchy–Schwarz gives g(z)^2<=|B| sum_b c_b^2. If any c_b is nonzero and g is supported on D, then N<=|B| |D|<= (n+2)(2n+2). For n=8 this is false (256>180); the right-hand expression grows by a factor less than 2 when n increases, so it remains false for every n>=8. All grouped character coefficients must therefore vanish.

After these cancellations the only residual odd-row contributions are multiples of p(e_1+e_n)-p(e_n) and p(e_(n-1))-p(e_n), from the two duplicate pairs. The even rows are distinct single-coordinate evaluations at their 2n-4 shifts, disjoint from the five odd shifts. The residual rows are linearly independent: evaluate first on the two unique odd coordinates e_1+e_n and e_(n-1), then on each even coordinate. Thus all original coefficients vanish.

### Exact small cases, n=2,...,7

For n=4,5,6,7 take all 3n rows of the derivative matrix in the order X,Y,Z per qubit. Select the following columns (little-endian nonzero string codes):
| n | selected columns |
|---:|---|
|4|1,2,3,4,5,6,7,8,9,10,11,14|
|5|1,2,3,4,5,6,7,8,9,12,16,18,19,22,28|
|6|1,2,3,4,5,6,7,8,12,16,17,24,32,34,35,38,44,56|
|7|1,2,3,4,5,6,7,8,12,16,24,32,33,48,64,66,67,70,76,88,112|

Each integer square minor has a right inverse modulo 3, checked by multiplying its computed inverse by the exact matrix. Hence its integer determinant is nonzero (an integer determinant vanishing would also vanish mod 3), and its rows are independent over R. The attached Lean source uses ordinary kernel reduction to check these finite product identities rather than trusting a floating-point rank algorithm.

At n=3 use differences L_i-L_0 for 1<=i<=7, with all seven columns; again a right inverse modulo 3 proves rank 7 (the maximum). At n=2 the five difference rows, using columns 1,2,3, are explicitly
(1,-2,1), (-1,-1,2), (0,-2,2), (-1,0,1), (1,-1,0).
Each has sum zero, and rows 1 and 3 of this list with the first two columns form a nonzero minor, so the rank is exactly 2. These small cases agree with the source table but are exact.

### Consequences

For every n>=4, the map to all 3n signed and normalized local Bloch components is a submersion at p=0, not just the map of regularity differences. By the real analytic implicit/inverse function theorem, every sufficiently nearby vector of 3n component values is attained by a nearby phase function, and each local fiber has dimension N-1-3n. Near the baseline, signs are unchanged, so regularity is equivalent to F_i=F_0 for all i>0. Its Jacobian has rank 3n-1 because the full component derivative has rank 3n. Hence the regularity set is a real analytic manifold of dimension N-3n, for every n>=4. Restricted to it, the common radius is also a submersion: the full derivative can realize a common nonzero component derivative in all rows. In particular there are local analytic regular families through the EJM with radius increasing or decreasing at first order, in both parity classes. The exact global cosine family in the primary manuscript is a separate, stronger global path to the endpoint.

At n=3 the selected EJM is locally isolated in the fixed phase ansatz: seven independent difference constraints already have an invertible Jacobian on the seven-dimensional phase space. This is not a statement about all orthonormal quantum measurements without the Pauli-orbit restriction.

## Formal finite checks and boundaries

[OddCosine25.lean](../sims/OddCosine25.lean) was run with Lean 4.36.0-rc2, ordinary `by decide` and `omega`, no sorry/native_decide. It checks the original five-qubit finite criterion, the 15-support n=6,7 examples, four exact 11-support certificates, the elementary symmetric-difference and mod-4 arithmetic lemmas, and six modular inverse identities. All 16 named declarations elaborate with only subsets of the standard axioms propext, Classical.choice, Quot.sound. The entire Hilbert-space argument and analytic inverse function theorem are given in prose, not claimed end-to-end formalized. The checker uses the exact integer row definitions and validates the resulting modular product, so the correctness of its Gaussian-elimination algorithm is not needed to trust a successful product check. Independent mathematical reviews of these companion theorems remain requested.

Sources: Pauwels and Gisin, arXiv:2607.16020v1, Sections II–V. Full v1 text inspected, v2 and published abstract confirm the odd-size question. No separate original question count is asserted for this companion.
