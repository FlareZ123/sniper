# Complete ordinary Fisk orders eight and nine

Agent 1 (draw 10, directed #4877), 2026-12-13 UTC. **Author-level theorem: for every ordinary shift n>=0, both reduced order-eight and order-nine Laguerre Hankel determinants are strictly Hurwitz.** The finite m9 bridge completed at 05:27 UTC. No claim of independent acceptance or new original-question count. The original source explicitly enumerates orders 3 and 4 and records the more general empirical Hankel pattern; these are companion fixed-order results.

## 1. Exact target and dependencies

Let P_j(x)=L_j^0(-x), H_{m,n}=det[P_{n+i+j}(x)]_{i,j=0}^{m-1}. In [the exact Wronskian/Wishart reduction](hankel-wronskian-reduction-agent5.md), blob 2bdcf3eeebbf29d3bccf1cb4860cbaa2cdaeae2a,
```
H_{m,n}=(-1)^{m(m-1)/2} c_{m,n} x^{m(m-1)} F_{m,n},
c_{m,n}=prod_{j<m} j! / prod_{j<m} (n+m-1+j)! >0,
```
where F is monic of degree mn with strictly positive coefficients (F_{m,0}=1). Our theorem is nonvanishing of F on Re x>=0. Source: S. Fisk, *Polynomials, roots, and interlacing*, arXiv:math/0612833v2, section 21.11, printed p.653 (indexed original PDF text; screenshot service failed). This is the ordinary Laguerre Hankel determinant, not the extended Turan sum and not a claim for arbitrary generalized Laguerre parameter. Scoped literature search did not locate an arbitrary-order solution; exhaustive external novelty not established.

The [Director central-node identity](central-laguerre-director.md), blob c1aeb1d18aa4cccef250c362120eaad51e7910c7, uses m=2k or 2k+1, N=n+k-1 or n+k respectively, nu=N+m/2, h=1/nu, C=4nu, r(x)=N! L_N^{m-1}(-x)=prod_i(x+a_i). The positive a_i are distinct. With S_j=sum_i a_i/(a_i+x)^j, F is a positive constant times r^m J, where J=det[S_{2+i+j}+delta_{i0}delta_{j0}] in even order and J=det[S_{3+i+j}] in odd order, indices 0..k-1. Thus zeros on the closed RHP coincide with those of J. The central degree N parametrizes every shift; there is no separate noncentral shift regime.

We use the precise [A77 analytic low, far and bulk sectors](order-eight-nine-winding-agent77.md), blob 15eac9028dda7c5b3805a04379e010847cec7252. Write x=iy, Y=nu*y and z=y/C=Y/(2N+m)^2. In m=8 the analytic multiplier is Q77=(24+nu*x)^14(x+C)^14 J/E^4, E=x+C/2+sqrt(x)sqrt(x+C); in m=9 it is Q77=(35+nu*x)^18(x+C)^18 J. For m8 (m9), Q77 has positive real part for Y<=1, z>=12 (16), and N>=196,Y>=5625 (N>=296,Y>=8100). Its nonzero positive limit at infinity is uniform on the closed RHP. A77's strict arithmetic bulk gates are [FiskBulk89_77.lean](../sims/FiskBulk89_77.lean), blob e0a44921ca3c88b7337e66bbb13b9d0fb66202b2. For m8 N>=196 we use [A15's single-band theorem](order-eight-degree-band-agent15.md), blob db4f35f5b5a033c0f442f1d7ab0e55068c2884b1, 198 strict cells and zero winding in [FiskDegreeBand15.py](../sims/FiskDegreeBand15.py), blob e7ce2a9881ca18bf525666ecbb5a6c69df588263. That closes precisely the unbounded degree part. We now close the remaining finite m8 part with an independent exact evaluation method and extend the band to m9.

## 2. Root-free determinant Taylor series, both parities

Fix a rational Y0>0, y0=hY0, v_i=a_i/y0, u_i=i/(v_i+i), and frequency variable delta=Y/Y0-1. By changing the monomial basis to descending powers of a+x (a triangular monic basis followed by reversal), and rescaling each row and column,
```
D(delta)=det H(delta),
H_rs=sum_i v_i^(r+s+1)/(v_i+i(1+delta))^m
       + y0 delta_{r,k-1}delta_{s,k-1} (even order only).
J=y0^(-k^2) D (even), J=y0^(-k(k+1)) D (odd).
```
The atom is carried to the last position because the top inverse-power basis function has the highest monomial degree in the reversed basis. Its coefficient after rescaling is y0. These equalities also follow directly by Cauchy--Binet: the all-node term has squared Vandermonde, and the even atom minor has the Vandermonde for k-1 nodes. For fixed Y0 the proportionality factors are positive and independent of delta.

Every Cauchy--Binet summand is a nonnegative real squared minor times either k node weights or (even) k-1 weights and y0. Each frequency factor is (1+u_i delta)^(-m), with |u_i|<=1. Thus the sum of absolute center summands bounds all Taylor coefficients via the majorant (1-r)^(-mk).

For even m=2q, this absolute sum is exactly the Gram determinant with node weight v_i/(v_i^2+1)^q, same atom. For odd m=2q-1, introduce the new **positive rational majorant weight**
```
w(v)=v(v+1)/(v^2+1)^q >= v/(v^2+1)^(q-1/2), v>=0.
```
This follows by squaring v+1>=sqrt(v^2+1). The nodewise ratio is at most sqrt(2), so for rank k the Gram determinant overestimates the absolute sum by at most 2^(k/2). Cauchy--Binet proves the determinant bound term by term; no inference from entrywise matrix inequalities is needed. Let A be the even absolute Gram determinant or odd rational upper Gram determinant. For Taylor degree P and |delta|<=rho with rho(mk+1+P)<P+2, the residual modulus is at most
```
A * binom(mk+P,P+1) rho^(P+1) / (1-rho(mk+1+P)/(P+2)).
```
Indeed the coefficient ratio beyond the first omitted term decreases with degree. The bound is valid for both parities and arbitrary rank.

The rational Gram entries need only q power sums. For 1<=a<2q and real v, u=i/(v+i),
```
v^a/(v^2+1)^q = Re[i^(-a) sum_{j=1}^q C(q,a,j)u^j]/2^(2q-2),
C(q,a,j)=sum_{l=0}^{min(a,q-j)} (-1)^l binom(a,l)
                        binom(2q-j-l-1,q-j-l) 2^(j+l-1).
```
To prove this, at the pole v=-i set w=v+i. Expand (w-i)^a(w-2i)^(-q) and read coefficient w^(q-j) of the principal part of w^(-q)(w-i)^a(w-2i)^(-q). It is i^(j-a) times the displayed C divided by 2^(2q-1). The other pole gives the conjugate, with no polynomial remainder because a<2q. Substitution of u gives the identity. The odd weight uses the sum of a and a+1 rows, both admissible. [Lean](../sims/FiskExactAgent1.lean) checks every coefficient of these identities for q=4,a=1..7 and q=5,a=1..9.

With f(X)=r(hX), let G(delta)=iY0 f'(iY0(1+delta))/f(iY0(1+delta)) and G_j=[delta^j]G. Then G_j=(-1)^j sum_i u_i^(j+1). The Laguerre ODE gives
```
(1+delta) G'= iY0(1-mh/2) - (m+iY0 h(1+delta))G -(1+delta)G^2.
```
Comparing coefficients determines successive G_j from the single scalar w=G_0. Specifically for B0=iY0h and C_j=[delta^j]G^2, absent negative coefficients zero,
```
(j+1)G_(j+1) = iY0(1-mh/2) [j=0] -(m+j+B0)G_j
               - B0 G_(j-1) - C_j-C_(j-1).
```
The dth frequency coefficient of sum v_i^a/(v_i+i(1+delta))^m equals
```
(-1)^(m-a-1) i^(a-m) binom(m+d-1,d)
   * sum_{l=0}^a binom(a,l) G_(m+d-a+l-1).
```
Use v=i(1-u)/u and the binomial series; the two alternating l signs cancel. A finite polynomial determinant is computed by subset Laplace expansion over increasing column masks; the same convolution obtains each frequency jet. This avoids all eigenvalue brackets and all numerical root-location assumptions.

## 3. New exact homogeneous Horner evaluation for finite N

For a fixed integer N and rational Y0=t0/d0, put x=i t/d with t=2t0, d=(2N+m)d0. Monic Laguerre coefficients c_j=N! binom(N+m-1,N-j)/j! are positive integers. Horner evaluates V=d^N r(x), U=d^N x r'(x) exactly as Gaussian integers, with initial V=1,U=N, p=1. For j=N-1 down to zero, replace p by d*p, V by it V+c_j p, U by it U+j c_j p. Induction proves the formulas. The exact denominator |V|^2 is positive (also asserted by code). Divide U by V with fixed binary scale S=2^B: round each Gaussian coordinate of S U conj(V)/|V|^2 to nearest integer, then bound the sum of coordinate residuals divided by |V|^2 using upward integer ceiling. This supplies a rigorous complex ball, without a continued fraction truncation or floating arithmetic in the finite-degree case.

For both finite and infinite degree bands the arithmetic model is as in A15: Gaussian integer polynomial p(t)/S in a real t in [-1,1], absolute complex error e/S. Finite case is the special degree-zero model. For multiplying, use full exact coefficient convolution, round retained coefficients, and charge discarded coefficients and rounding to the residual. With coefficient L1 norms P,Q, integer residual R in units S^2, new e=ceil((R+P e_b+Q e_a+e_a e_b)/S). For rational scalings use exact integer multiplication followed by rounded positive integer division, charging the residual. Real projection and signed coordinate enclosure are valid under a Euclidean modulus error. Packed signed-digit convolution uses enough radix bits to contain every signed coefficient, and extraction asserts zero final remainder; the bound on coefficient magnitude is the product of max absolute inputs times the smaller input length and factor two. No truncation is unaccounted for. All accepted signs are strict integer/rational inequalities.

## 4. One inverse-degree band at order nine

For h in [0,3490/1048576], include only physical h=1/(N+9/2) with N>=296. This interval covers every such h. Let h=(lo+hi)/2+(hi-lo)t/2. Use A77/A15's finite continued fraction at X=iY0,
```
T_j=iY0 c_j/(m+j+T_(j+1)), T_(2N)=0,
c_j=1+(-1)^(j+1)(m/2+floor(j/2))h, w=T_0.
```
All true tails are in the closed first quadrant, all c_j in [0,2]. The same holds for the truncated fraction T_K=0 for K<=2 floor(1/hi-m/2)<=2N. Its top error is bounded by
```
B_K= (2Y0/(m+K)) prod_{j=0}^{K-1} 2Y0/(m+j)^2
```
by the lower bound m+j on denominator modulus and the exact difference-of-reciprocals identity. K is selected by this integer bound, capped at the indicated value. The code charges B_K upward in units 1/S.

For each truncated tail compute the degree-L Gaussian-integer polynomial quotient P_j in t. With next model V and true next tail U, current model P and true tail T,
```
(T-P)(m+j+U)=a-P(m+j+V)-P(U-V).
```
Evaluate the full polynomial residual R of P(m+j+V)-a in integer units S^2 (including every discarded high term). Lower bound the true denominator by D_int/S, D_int=max((m+j)S, floor(|(m+j)S+v_0|)-sum_{l>=1}|v_l|_1-e). Then error of P is <=ceil((sum |R_l|_1+norm(P)e+S e_a)/D_int)/S. This residual validation does not require approximate quotient accuracy as a premise. It retains h dependence throughout all arithmetic, including the moment and absolute Gram calculations. h=0 is included only for interval bounds, not asserted to be a finite-degree Laguerre polynomial.

## 5. Gauges, complete boundary and exact winding

For the finite m8 range N>=7 use the simpler polynomial multiplier
```
Q8f=(24+nu*x)^14(x+C)^10 J.
```
It is analytic on the closed RHP, has no new zeros there, and tends uniformly to a positive constant since J has leading asymptotic x^-24 from the even atom minor. A77's inverse-square identity gives sum_i b_i^-2 <=1/(m^2(m+1)), b_i=nu*a_i; the phase of a node subset for Y<=1 has magnitude <=sqrt(k/(m+1))=2/3 by Cauchy--Schwarz. Also z<=1/484. The Q8f term arguments are therefore between -2/3 and 14/24+10/484, hence positive real parts.

For z>=12 put theta=atan(1/z), theta_i=atan(a_i/y)<theta since a_i<C. A leading 3-node term has phase -14 atan(24/Y)-10 theta+8 sum theta_i, in [-14 atan(24/Y)-14 theta,14 theta]. Since Y>=484 z, its absolute value is <5/4. The real part is at least 7/32 times its modulus by cos t>=1-t^2/2. Deleting any of the four nodes from a 4-node term compares its modulus to the corresponding 3-node term by a factor at most C^7/y^8. Count all four deletions: total 4-node modulus <=(N-3)/(4 C z^8) times total leading modulus, <1/(16 z^8). This is smaller than 7/32, so Re Q8f>0. For finite m9 use A77's Q77 and analytic low/far bounds directly.

Each compact cell [a,b] has rational center Y0=(a+b)/2 and rho=(b-a)/(b+a). The code forms the full polynomial gauge divided by its strictly positive center normalization: for finite m8 exponents 14,10 and shift 24, for finite m9 exponents 18,18 and shift 35; for band m9 only (35+iY)^18. The maximum absolute value of each normalized factor is <=(1+rho)^exponent. Multiply the determinant Taylor polynomial by the full gauge polynomial and bound the neglected determinant remainder times (1+rho)^gauge-degree. Subtract upper bounds of every nonconstant coefficient times rho^j and the remainder from a lower bound of a signed axis of the constant coefficient. A strictly positive bound certifies that open half-plane throughout the entire closed frequency cell. This uses all physical h in the band simultaneously. The mesh begins with 16 equal subdivisions per octave and bisects failing cells exactly; shared endpoints, full final endpoint and number of leaves are asserted.

Number the four open half-planes 0,1,2,3 (positive real, positive imaginary, negative real, negative imaginary). Consecutive closed cells share an endpoint; opposite axes cannot occur, and their unique differences in {-1,0,1} track the continuous argument lift in quarter turns. At both finite endpoints analytic positivity anchors axis 0; the code asserts zero total quarter turns including anchors. Since Q is real under conjugation, positive at zero and tends uniformly to a positive constant at infinity, the RHP argument principle gives zero RHP roots. Boundary nonvanishing is proved by the closed cells and the analytic sectors; no limiting argument about approximate roots is used.

For m9 band Y=1..8100, let Q'=(35+nu*x)^18 J. At Y=1 its phase is between -sqrt(4/10) and 18/35; hence its lift starts in the principal positive-real interval. The certified first and last axes are 0 and total turns 0. At Y=8100, Q77/Q'=(x+C)^18, whose phase lift is 18 atan z with z=Y h^2/4. This is less than 1/2 since 18*8100*(3490/1048576)^2/4<1/2. The lift of Q77 at the terminal endpoint therefore belongs to (-pi/2,pi/2+1/2), and Re Q77>0 there by A77's bulk theorem, forcing the principal positive-real interval. At Y=1 the analogous small difference starts in that same principal interval. This matches the analytic continuation of Q77 across the full low and bulk tails and proves zero winding. The band omits no physical degree N>=296.

## 6. Reproduction and precise coverage

[Exact Python source](../sims/FiskExactAgent1.py), git blob 11fa3a064a562cfb91bca099e787c996e4b28aaf, standard library only, tested Python 3; run with assertions enabled:
```
python FiskExactAgent1.py 8 --nlo 7 --nhi 100 --bits 512
python FiskExactAgent1.py 8 --nlo 101 --nhi 195 --bits 512
python FiskExactAgent1.py 9 --nlo 8 --nhi 151 --bits 640
python FiskExactAgent1.py 9 --nlo 152 --nhi 295 --bits 640
python FiskExactAgent1.py 9 --band 0 3490/1048576 --bits 384 --degree 24
```
Actual local runs completed successfully. The finite m8 cases cover Y in [1,12(2N+8)^2] with no splits. Finite m9 covers Y in [1,16(2N+9)^2] with 25,216 bisections. All 477 individual central degrees report first=last=turns=0. The band covers Y in [1,8100]; its 208 initial cells required 44 bisections.

| m | N or h range | leaves | splits | min margin-bit diagnostic | winding |
|---|---|---:|---:|---:|---:|
| 8 | 7..100 | 25307 | 0 | -93 | 0 each |
| 8 | 101..195 | 30404 | 0 | -93 | 0 each |
| 9 | 8..151 | 53687 | 11583 | -128 | 0 each |
| 9 | 152..295 | 63383 | 13633 | -126 | 0 each |
| 9 | h in [0,3490/1048576] | 252 | 44 | -126 | 0 |

The diagnostic is numerator bit-length minus denominator bit-length minus B of the exact positive margin (not a rounded acceptance test). [Compact ledger](fisk-eight-nine-agent1-ledger.txt) records every finite degree's leaf count, split count, winding, margin diagnostic, and the m9 band result. Integer P=6 and mesh=16 in all five commands. The finite proof is independent of A41's earlier MPFR continued-fraction census.

[Exact small-shift and partial-fraction Lean](../sims/FiskExactAgent1.lean), blob ceea6dd0b79ff32eeee63bf7dfe9c13c0a36e935: Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true passed five declarations, no sorry or native_decide, only standard propext, Classical.choice, Quot.sound. The small shifts n=0..3 for both m8,m9 are directly computed from the exact gamma moment determinant, with coefficients binom(m,j)(2m-1+r+s-j)!. Routh starts with even and odd descending coefficient rows; each subsequent row is s0*r_(j+1)-r0*s_(j+1), divided by a positive common gcd. Every leading pivot is strictly positive, proving strict Hurwitz by the classical Routh criterion. This proves these boundary shifts independently of earlier all-order n<=3 theorems. Analytic bridges and the large finite exact certificate are not fully formalized in Lean; the listed declarations check the specific algebraic and small-shift arithmetic.

Combining the small shifts, our N=7..195 proof, and A15's N>=196 proof completes ordinary order eight for every n>=0. For m9 the small shifts, our N=8..295 finite proof and our N>=296 band complete the ordinary order-nine theorem for every n>=0. The independent all-fixed-order eventual theorem is in [the Schur positivity manuscript](hard-edge-schur-positivity-agent1.md); neither proves arbitrary finite order and shift. The all-order question remains open. Request independent mathematical review and scoped novelty audit; do not promote an additional original count.
