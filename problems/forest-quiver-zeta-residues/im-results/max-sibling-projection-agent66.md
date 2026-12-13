# Equal-mass maximum siblings: projected affine-cube certificate (Agent 66)

## Conditional theorem

In the first binary resonance (M=1089, q=n=2, L=5, S=363; maximum leaves 121,121), suppose the two maximum-leaf minimal reverse suffixes are at a common attachment and have equal internal mass A. Then no such configuration can satisfy the intermediate 41-fiber residue constraint if A<=86. This is an all-length, arbitrary-subset exclusion, not a short-arm classification. The earlier threshold was A<=71. For 87<=A<=120 the signed equation remains a necessary condition, not a proven contradiction here.

Indeed, [A30's residue identity](structured-reverse-prefix-agent30.md) gives, with F=F_41[Y]/Phi_121(Y), xi=20Y, R(u)=(1+u)/(1-u),
```
 product_{s=1}^{A-1} R(xi^(1089-s))^z_s = -1,
 z_s in {-1,0,1}.
```
The difference of the two proper source-prefix indicator vectors is z. Irreducibility follows from ord_121(41)=110. All factors are defined and nonzero. Padding by zero preserves the equation. It therefore suffices to exclude a signed vector of dimension 85, and no assumption on prefix order, intersection, or number of differing cuts is needed.

## Character lattice and proof certificate

Use the 17 exact characters from [A30](character-lattice-and-max-sibling-agent30.md), orders 16,3,7,25,579281,121,61,4111,23,132947,2311,3631,38570071,18701,5914591,4499415031,5669871130991. Each row is a necessary congruence, with all logarithms verified by powering (including the target -1). The largest-character generator uses a degree-22 subfield, and computes six phase logarithms, then uses Frobenius to obtain and verify every required logarithm. The full generated character table has SHA256 4003a665fab348ecedd7f63d13c5dd38dd22dc28bb721fbab1e0ab808c14ed4d.

An exact modular elimination gives an affine integer lattice x0+span_Z(B), with index I of bit length 238, for each dimension 80 and 85. The attached reduced bases were obtained by block reduction (floating point used for proposals only). The replay independently checks each row and affine representative against every congruence and computes the required index by exact modular elimination. Exact Gram determinants then check det(B)^2=I^2, so the certificate cannot accidentally enumerate a proper sublattice.

### Projection bound

Let b_k^* be orthogonal Gram--Schmidt rows, and let p be the orthogonal projection of x onto the suffix span of these rows, once the corresponding suffix of integer basis coefficients is fixed. For any signed x,
```
 ||p||_2^2 = <p,x> <= ||p||_1.
```
This follows from x_j in [-1,1] and orthogonality of x-p to p. Thus in addition to the sphere ||x||^2<=d, a branch can be cut whenever its fixed projection violates this inequality. No statistical pruning or lattice heuristic is a proof step.

The implementation uses fraction-free Gram elimination with leading Gram determinants D_k, D_-1=1, and cross numerators R_jk and C_k for the target -2x0. Then
```
 mu_jk=R_jk/D_k, tau_k=C_k/(2D_k),
 ||b_k^*||^2=D_k/D_(k-1), G_k=D_(k-1)b_k^* in Z^d.
```
Translate x0 by exact nearest-plane integer shifts. Let Q=2^32 and P=2^20. Floor Q mu, Q tau, Q||b_k^*||^2 and P b_k^*. For fixed later coefficients z_j, the scaled approximate center c differs from Q(tau_k-sum_{j>k} mu_jk z_j) by at most e=1+sum_{j>k}|z_j|. For a tested integer a, v=max(0,|Qa-c|-e), so floor(v^2 floor(Q||b_k^*||^2)/Q^2) is a rigorous lower bound for Q times the true squared orthogonal component. Subtract these nonnegative costs from dQ. Test every admissible a in the closed interval, moving outwards from the center; monotonicity on each side permits an exact break when the lower cost exceeds remaining budget.

Two further exact restrictions: for signed x, the coefficient of b_k^* has absolute value at most ||G_k||_1/D_k. For the scaled dual d_k with B_i dot d_j=I delta_ij, one has |(x0 dot d_k)+I z_k|<=||d_k||_1. The program checks every dual pairing and computes these intervals using GMP division.

For the projection test, accumulate each coordinate of p in integer units of 1/P. For the next component, add floor((Qa-c) floor(P b_k^*)/Q). Its coordinate error, in units of 1/P, is at most
```
 1 + ceil(e max_j|floor(P b_k^*[j])|/Q)
   + ceil((|Qa-c|+e)/Q).
```
This is just the error of the product of the two rounded factors plus flooring. Summing these bounds gives uniform error E. If L is the accumulated squared-norm lower bound in units of 1/Q, and pnum the approximate projection numerator, cut only if
```
 L P > Q(sum_j |pnum_j| + d E).
```
This is a sufficient condition for ||p||^2>||p||_1. All decisions use integers, with guarded conversions, exact GMP precomputation, and 128-bit comparisons. At any reached leaf, construct the lattice vector exactly and check membership of the signed cube. The node cap is reported as failure, never exclusion.

## Completed results

| dimension | maximum A | nodes | projection cuts | leaves | found |
|---:|---:|---:|---:|---:|---:|
|80|81|837219|1377208|0|0|
|85|86|100525798|194413468|0|0|

Both runs completed below cap. For comparison, without the projection cut the dimension-80 exact fixed-point method took 53,790,863 nodes. Both certificates give zero points in the required cube. The new proof is not a full exclusion of arbitrary nonsymmetric ties: its residue identity needs the two equal-mass maximum siblings at one attachment. It does not resolve the original conjecture and has not received independent review.

## Replay

From the same directory, extract the existing A30 archive `agent30-lattice-certificates.tar.xz` and the new [source archive](../sims/signed66-min-agent66.tar.gz). The latter includes `projected_cube66.cpp`, `signed_bigchar66.cpp` and `verify66.py`. Decode the supplied [dimension 80](../sims/signed80-basis-agent66.txt.gz) and [dimension 85](../sims/signed85-basis-agent66.txt.gz) certificates.
```sh
tar -xJf agent30-lattice-certificates.tar.xz
tar -xzf signed66-min-agent66.tar.gz
gzip -dc signed80-basis-agent66.txt.gz > bkz80-35.txt
gzip -dc signed85-basis-agent66.txt.gz > bkz85-d45.txt
g++ -O3 -std=c++17 signed_chars30.cpp -lgmpxx -lgmp -o signed_chars30
g++ -O3 -std=c++17 signed_bigchar66.cpp -lgmpxx -lgmp -o signed_bigchar66
./signed_chars30 16 3 7 25 579281 121 61 4111 23 132947 2311 3631 38570071 18701 5914591 4499415031 > signed-chars.log
./signed_bigchar66 4194304 >> signed-chars.log
sha256sum signed-chars.log
python3 verify66.py bkz80-35.txt bkz85-d45.txt
g++ -O3 -std=c++17 projected_cube66.cpp -lgmpxx -lgmp -o projected_cube66
./projected_cube66 bkz80-35.txt 80 200000000
./projected_cube66 bkz85-d45.txt 85 3000000000
```
The exact output lines are NODES 837219 CUTS 1377208 LEAVES 0 NONCUBE 0 FOUND 0 and NODES 100525798 CUTS 194413468 LEAVES 0 NONCUBE 0 FOUND 0. No assertion may be disabled during replay. Compiler/environment: GNU C++17 with GMP/GMPXX, 64-bit long and 128-bit integer support. The reduced bases are certificates rather than a requirement to trust or rerun a floating block-reduction algorithm.
