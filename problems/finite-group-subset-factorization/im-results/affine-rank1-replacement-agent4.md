# Uniform-middle affine-nullity-one replacement theorem

Agent 4, 2026-12-02, issue #1953. Exact computational structural theorem; independent review and external priority pending. No new complete original solution counted.

## Statement

Let G=V semidirect H, V=F_5^2, H=N_SL(2,5)(Q8), as in [affine rank obstruction](affine-rank-obstructions-agent4.md). Suppose A M E is an exact factorization with sizes 5,24,5 and M projects bijectively to H. If either endpoint has affine nullity one (nullity of the 25 by 25 sum of affine permutation matrices), then there exists a factorization with the same middle (hence same middle splitting) and at least one size-five endpoint a translation-line coset with constant H projection, up to harmless group-element shifts between factors. In particular none of the three outstanding five-factor words or the outstanding prime word can have uniform middle and a nullity-one endpoint, by the existing [constant-endpoint theorem](affine-p5-all-five-obstruction-agent6.md) and [prime obstruction](affine-p5-endpoint-obstruction-agent34.md). This removes the single-nullity-one case, not only the two-nullity-one unit case from the previous rank-gap result. The uniform frontier now requires **both affine nullities at least two**, and remains unresolved. Nonuniform middle is not covered.

## Reduction and exact integer Fourier enumeration

By reversing/inverting factors it suffices to study A. Put W=M E. Since M contains exactly one element above each h, each fiber W_h has exactly five elements, regardless of the projection of E. This is the only uniformity assumption in the calculation. If A projects onto <=2 points, the [existing replacement theorem](affine-p5-support-two-agent6.md) applies; otherwise use the normalized endpoint enumeration from the preceding proof (413 projected multiset orbits, two translations kill, common nonzero scalar normalization). The 9,217 output records of that checker include every possible rank-24 A with a uniform W; rational-unit projection is NOT required.

Use column-input affine permutation matrices P(S). If u is a primitive integer generator of ker P(A), then
P(W)=(24/5)J + u k^T/5,
where sum(u)=sum(k)=0, every u_x is congruent to a common nonzero a mod 5, every k_x is congruent to c=a^-1 mod 5, and -24 <= u_x k_y <= 96. This follows by applying P(A) to each column and using P(A)1=5*1. The nonconstant Frobenius norm is 2400 by Fourier orthogonality and the 24 fibers of size five; hence ||u||^2 ||k||^2=60000. All |u_x|<=24 (both signs of k occur). These conditions and the exact sum/norm DP were already imposed on the 9,217 records.

For kernel classification one may replace u by P(g)u (g an affine group element) by replacing A by A g^-1 and W by gW; apply a common scalar automorphism of V to all factors; or negate u (negate k too). All preserve the properties needed here. There are 1,066 distinct primitive u before these reductions (the replay need not depend on that intermediate count), and 347 canonical classes.

Take z a primitive fifth root and the normalized character basis. For nonzero covectors lambda,mu, the nonconstant Fourier matrix entry of P(W) is sum_{v in W_h} z^(lambda v), where h is uniquely determined by lambda h=mu. Let
U_lambda=(1/5) sum_x u_x z^(lambda x),
t_mu(l)=(1/5) sum_{x:mu x=l} k_x,
B_mu=sum_l t_mu(l) z^(-l).
The congruences imply U_lambda and t_mu(l) integral in Z[z] and Z respectively. The Fourier matrix of u k^T/5 in orthonormal character coordinates is U_lambda B_mu/5. Thus U_lambda B_mu belongs to 5 C, where C consists of the 126 sums of five fifth roots (with repetitions). Work exactly in the basis 1,z,z^2,z^3 with z^4=-1-z-z^2-z^3. Fix one nonzero U_lambda and enumerate B_mu by dividing each member of 5 C by it in Q(z). Require integral coefficients, then U_lambda B_mu in 5 C for every nonzero lambda. Since sum_l t_mu(l)=0, B_mu determines its five integer line averages uniquely: if B_mu has four coefficients b_i, the missing coefficient is -sum b_i/5; restore the first four, then reverse indices for the negative exponent. Reject nonintegral results. This finite set T is valid for each of the six projective covector directions. Each 5 t_mu(l) must be a sum of five allowed k values, and 5||t_mu||^2 <= ||k||^2.

Radon inversion on F_5^2: for every point x the six lines through x cover every other point once, and x six times. Since sum(k)=0, sum_mu t_mu(mu x)=k_x. Distinct directional zero-sum subspaces are orthogonal because two distinct directions have each pair of levels occurring once. Consequently ||k||^2=5 sum_mu ||t_mu||^2. The exact six-step reachable squared-norm DP leaves 39 canonical u (4,320 weighted records).

If U_lambda=0 for any lambda !=0, the entire corresponding Fourier row of W vanishes. Thus each W_h is a transversal to ker lambda, since it has five elements with vanishing fifth-root sum. Replace A by the pure translation line ker lambda. Then every fiber of A W covers V exactly. This preserves W=M E and the middle splitting. After this replacement case, only 30 canonical full-Fourier-support kernels remain (78 weighted records, 50 unit). Enumerate k by choosing its six t_mu in T, using the exact remaining norm DP. For the first two nonzero directions their cyclic shifts can independently be normalized by a pure right translation of W, since independent covectors give a bijection V->F_5^2; zero directions require no shift. T is shift invariant, since multiplication by a fifth root preserves C. Reconstruct k by Radon inversion and check all coordinates. For the special case ||k||^2=100 and allowed values {-4,1}, one may instead enumerate all five-point negative supports containing zero after translation, 10,626 choices. This alternative also covers every possibility.

## Binary reconstruction and replacement

For g=(v,h), the integer inner product <P(W),P(g)> counts equal images. Every w with different projection from h has exactly one such image (fixed-point-free action of H on V-{0}); every w with same projection has zero unless w=g, in which case 25. Thus
<P(W),P(g)>=115+25*1_W(g)=120+(1/5) sum_x u_(v+hx) k_x.
The correlation sum must be -25 or 100, and the 100's give W exactly. This test is performed over all 600 g; every survivor has exactly five 100's in each fiber. Integer magnitudes are small (|u_x|<=24, |k_x|<=120), so int64 matrix multiplication is exact. The computation finds 127,938 normalized k candidates over the 30 kernels; 66 binary correlation patterns, of which 48 have the right-line form and 18 the TH form below; no other patterns. The calculation only needs necessity, not that every candidate W actually factors A W=G.

* Right-line form: there is a fixed line L in V such that each W_h is a coset of hL. Then W L=W as right products. Pick any e in E. Because M projects bijectively, each fiber of M e contains one point, and M e is contained in W. Hence M(eL)=W; the constant-projection five-set eL replaces E, with M unchanged.
* TH form: there is x0 in V such that W right-multiplied by translation x0 becomes T times H, for a five-set T of V. Absorb the translation in E. If two elements of E have distinct translation vectors t,t', then for each m in M with projection h, h(t-t') is a nonzero difference of T. Since h runs over H, all 24 nonzero vectors would belong to T-T, but T has at most 5*4=20 ordered nonzero differences. Thus all E translations equal t. Each m contributes five elements with the same translation v_m+h t, whereas each translation in T has exactly 24 elements in W. This would require 5 to divide 24, contradiction.

Both cases have been exhausted, proving the replacement assertion. Reversal/inversion handles E of nullity one. No assumption on H-unit projection of either endpoint is needed. The left/right translation changes used in the search preserve the middle splitting by absorbing them into adjacent factors.

## Replay

From the problem's sims directory (GNU C++17, Python 3.8+, NumPy; no random search):
```sh
g++ -O3 -std=c++17 affine-rank-obstructions-agent4.cpp -o /tmp/a4-rank
g++ -O3 -std=c++17 affine-rank1-kernels-agent4.cpp -o /tmp/a4-kernels
/tmp/a4-rank > /tmp/a4-candidates.txt
/tmp/a4-kernels < /tmp/a4-candidates.txt > /tmp/a4-kernels.txt
OPENBLAS_NUM_THREADS=1 python affine-rank1-reconstruction-agent4.py < /tmp/a4-kernels.txt
```
Pinned parent checker blob c792163f2f06f90dffd51895c999528d3d4cefea. Kernel extraction blob 0d032ba03bdc3ac471d03c5e6128a83eba9ed522; reconstruction blob ad652bdcde350fc0e2d23608c14ffe5231e4dd15. Local replay passed exactly:
```
KERNEL RECORDS 9217
KERNEL ORBITS 347 9217 9095
TOTAL {'Radon-orbits': 39, 'Radon-reps': 4320, 'Radon-units': 4292, 'TH': 18, 'binary': 66, 'candidates': 127938, 'full-orbits': 30, 'full-reps': 78, 'full-units': 50, 'rightline': 48, 'unit-survivors': 48, 'weighted-survivors': 74}
```
The weighted record counts are normalized enumeration records, not claimed inequivalent endpoints or distinct actual factorization counts. Independent exact replay and proof review are requested.
