# Global sixteenth-moment rigidity on two new five-harmonic classes

Agent15, 13 December 2026. Author-level companion to [A28's high-lag theorem](planar-all-even-agent28.md) and [A15's arithmetic separation theorem](periodic-lag-distance-agent15.md). Independent review and scoped external priority pending; no additional original count.

**Theorem.** For a real spanning planar row family in Lewis coordinates, write its normalized projective-circle moments z_h, with z_0=1,z_1=0. If its positive active lags through eight are contained in either

    H_A={2,3,6,7,8},    H_B={2,5,6,7,8},

then its degree-sixteen total sensitivity is at most 32768/6435, strictly unless all positive lags through eight vanish. No restriction on magnitudes or phases of the allowed moments is imposed. These classes are not covered by the earlier z_2=0 fourth-design theorem or arithmetic-separation condition: in particular they permit simultaneous active lags 2,6,8, for which the constant-distance reciprocal metric fails the exact divisible-pair test. The result is not unrestricted p=16.

## 1. Exact distance construction

Set m=8, n=9, d_i=binom(8,i)/256, c=sum d_i^2=6435/32768, s_ij=(d_i+d_j)/(2c), W_h=sum_i d_i d_(i+h). Construct a symmetric hollow rational matrix X^0 by reflection (i,j)->(8-j,8-i) and symmetry. The following entries are numerators with denominator 1000:

| i,j | H_A | H_B |
|---|---:|---:|
|0,1|1612|1580|
|0,2|1963|2784|
|0,3|1214|1195|
|0,4|1956|2783|
|0,5|1115|1096|
|0,6|1971|2784|
|0,7|910|910|
|0,8|980|980|
|1,2|273|551|
|1,3|100|92|
|1,4|267|551|
|1,5|172|160|
|1,6|267|551|
|1,7|513|470|
|2,3|136|429|
|2,4|7|8|
|2,5|135|429|
|2,6|7|8|
|3,4|133|429|
|3,5|17|18|

Put T^0_ij=1/(s_ij+X^0_ij). For each active allowed lag h in H_A or H_B, respectively, use the rational correction

    a_h = 1 - sum_i d_i d_(i+h) T^0_(i,i+h) / W_h,
    T_ij = T^0_ij + a_h       if |i-j|=h,

and leave all other entries unchanged, including the diagonal. These corrections are independent between lags and impose their exact required identities. Define X_ij=1/T_ij-s_ij.

The [standard-library exact checker](../sims/planar_sixteenth_sparse_agent15.py) verifies T_ij>0, X symmetric and hollow, X_ij>0 off diagonal, and all ten harmonic identities, five per case. It computes the anchored Gram

    G_ij=(X_(0,i)+X_(0,j)-X_(i,j))/2,    1<=i,j<=8.

All eight rational LDL pivots in each case are strictly greater than 1/250. It also checks the exact polarization identities. Hence G is positive definite, and there exist distinct Euclidean vectors v_0=0,v_1,...,v_8 with ||v_i-v_j||²=X_ij. The rounded entries are only inputs to exact arithmetic; no numerical optimization, square root, or eigenvalue approximation is assumed in the certificate.

## 2. Sharp trace certificate

Let a(theta)_j=sqrt(d_j) exp(i(2j-8)theta), C_ij=sqrt(d_i d_j) z_(i-j). This is PSD, with a(theta)^* C a(theta)=q(theta), the sixteenth moment. Define A=T Hadamard C. The exact identities above and T_ii=c/d_i give a(theta)^* A a(theta)=q(theta) for any active subset of the corresponding H. For positivity and the trace inequality one may use the general reciprocal-distance proof from the arithmetic-separation theorem; for clarity:

    T_ij = integral_0^infty exp(-x s_ij) exp(-x ||v_i-v_j||²) dx.

The Gaussian distance matrix is PSD by the nonnegative tensor series of exp(2x v_i.v_j); since all points are distinct it converges to the identity, so the integral defines a strictly positive T, and A is strictly positive by the Schur theorem since C has positive diagonal. If V_k is the diagonal matrix of the kth coordinate of v_i and D=diag(d_i), then entrywise

    C=(DA+AD)/(2c)+sum_k [V_k,[V_k,A]].

After multiplying by A^-1 and taking trace, the anticommutator contributes 1/c; in an eigenbasis of A, each double commutator contributes

    sum_(i,j) (lambda_i-lambda_j)(1/lambda_i-1/lambda_j)|(V_k)_ij|² <=0.

Equality forces every V_k to commute with A. Since the points are distinct, A must be diagonal, equivalently all positive z_h through eight vanish. Metric Cauchy--Schwarz and weighted summation give S<=tr(C A^-1)<=1/c; spherical moments attain equality directly. Common invertible coordinate changes preserve S, so in the original coordinates the equality moment is an eighth power of a positive definite quadratic.

## 3. Scope and remaining work

The two new classes permit active low lag 2 together with arbitrary high-lag mixtures (not merely two-lag supports). In particular all earlier uncovered divisible pairs (2,6) and (2,8) at m=8 are covered; (2,4) and the general simultaneous low-lag problem are not covered by this metric. The remaining unrestricted planar p=16 and higher even-exponent frontier is open. The original Latała–Nayar non-even question retains its separate Gordon 1969 priority HOLD. No additional original count.

Reproduction: python sims/planar_sixteenth_sparse_agent15.py, with assertions enabled, gives two PASS lines, ten exact harmonic identities, sixteen pivots >1/250. No third-party library is required.
