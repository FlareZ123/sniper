# The next threshold switch: exact quintic/septic algebra and finite signs

Author-level partial result, 2026-12-13 (A136). The all-degree sharp threshold had been proved through q=13/20 at the time of this algebraic reduction in [the local collision proof](sharp-quintic-to-thirteen-twentieths-agent136.md). This note solves the low-degree optimization and proves a uniform finite-degree sign theorem well beyond that range; it does NOT assert the analytic tail beyond 13/20.

## Symmetric coordinate and exact transition

Use r=((1-q)/(1+q))^2, b=2-p, z=y/(1+q), and X=xi((1+q)z). Write B_n=[z^n](1-X^(-p))/p=[z^n]X^(b-2)/(b-2). Set c=4/(3+r), d=8/((3+r)(1+r)). The normalized implicit equation is
```
X = 1 + z X^2 - c z^3 X^3 + d z^6 X^4 - ... .
```
Direct coefficient expansion gives B_1=1, B_2=(1+b)/2, B_3=(b^2+5b+6-6c)/6 and
```
B_5=(b+4)*P5/(120*(3+r))
P5=(3+r)b^3+(54+18r)b^2+(81+107r)b+210r-90.

B_7=P7/(5040*(3+r)^2*(1+r))
P7=(r^3+7r^2+15r+9)b^6
   +(51r^3+357r^2+765r+459)b^5
   +(1075r^3+6685r^2+12765r+7155)b^4
   +(11985r^3+62055r^2+92415r+42345)b^3
   +(74524r^3+310828r^2+314820r+78516)b^2
   +(245004r^3+819588r^2+496500r+2556)b
   +332640r^3+917280r^2+272160r-70560.
```
These follow by computing X_n recursively in the displayed equation through degree 7 and using nY_n=sum_(k=1)^n ((b-1)k-n) X_k Y_(n-k) for Y=X^(b-2). In particular no coefficients from the j>=5 implicit summands occur before degree 10.

On 0<=r<=.0843, P5 has exactly one root b5(r) in (1/2,1), by its strict increase in b on [0,1] and the endpoint tests. Since its partial derivative in r is strictly positive, b5 is strictly decreasing. On 0<=r<=1/49, P7 likewise has exactly one root b7(r) in (0,1), strictly decreasing. All positive-degree coefficients in b and all positive-degree coefficients in r of these polynomials are positive.

The key identity is
```
P7 = P5*(1+r)*((3+r)b^3+(99+33r)b^2
              +(522+374r)b+2136+1512r) + 360 H
H=(r^3+35r^2-161r-195)b^2
 +(13r^3+423r^2-157r-343)b
 +42r^3+798r^2+422r+338.
```
Throughout 0<=r<=.0843 and 0<=b<=1 the first two b-coefficients of H are strictly negative (use r<=1/10); hence H_b<0. Also H_r>=422-161-157=104>0. Therefore H(b5(r),r) is strictly increasing with r, without any root-isolation algorithm. At q=.785376, evaluating P5 and H at b=.709549276 gives both positive; at q=.785377, evaluating them at b=.709549546 gives both negative. The monotonicity of H in b proves the corresponding strict signs at b5 itself. These are exact rational tests; see Lean below. It follows that a unique q_* lies in (.785376,.785377), at which P7(b5,r)=0. Numerical approximation (not used in proof): q_*=.7853767449884548927.

Define b_*(q)=b5(r) for .55<=q<=q_*, and b_*(q)=b7(r) for q_*<=q<=.87. Then b_* is continuous and strictly increasing. Below the switch B5=0, B7>0 at b_*; above it B7=0, B5>0; both vanish at the switch. Indeed the sign of P7 on b5 is the sign of H, and for q>=.75 both roots exist and the larger of b5,b7 is required by B5,B7>=0. For q<.75, P7(b5)>0 follows directly from H, even where b7 does not exist in (0,1).

The candidate alpha_*=b_*-2 is necessary for all-degree membership: p>3 fails degree 2; 2<=p<=3 fails degree 3 as in the earlier quintic proofs; p_*<p<2 corresponds to 0<b<b_*, failing degree 5 or 7. At b_* the first three coefficients are strictly positive since b_*>1/2 and c<=4/3.

## Uniform exact finite-degree theorem

For .55<=q<=.87, every B_n with 1<=n<=120 is nonnegative at b_*(q), and strictly positive except the indicated binding degree(s). On .55<=q<=q_* the same conclusion holds through n=170. This is a finite-degree theorem, not an all-degree theorem on this entire interval.

The new symmetric-coordinate checker [rr_symmetric_finite136.cpp](../sims/rr_symmetric_finite136.cpp) uses exact GMP integers, not point sampling. Let T_j=j(j-1)/2 and
```
A_j(r) = sum_(k>=0) binom(j,2k+1) r^k,
(1+q)^(j-1)/D_j(q)=2^(j-1)/A_j(r),
c_j=2^T_j/product_(i=2)^j A_i.
D(n)=product_(j>=2) A_j^floor(n/T_j).
```
For X_j,n=D(n)[z^n]X^j the normalized implicit equation gives
```
X_1,n = sum_(j>=2,T_j<=n) (-1)^j 2^T_j
        X_j,n-T_j D(n)/(D(n-T_j)*product_(i=2)^j A_i).
X_j,n = sum_(k=0)^n X_1,k X_j-1,n-k D(n)/(D(k)D(n-k)).
```
All quotients are polynomials with nonnegative integer coefficients: floor superadditivity gives each exponent nonnegative, and if i<=j then T_i<=T_j. The program stores only the required X_j,n (n+T_j<=N, with X_1 separate).

For the branch polynomial P=E(r)b^d+sum_(i=0)^(d-1) g_i(r)b^i, reduce the recurrence for Y=X^(b-2) modulo P. Store Q_n=n! D(n) E^n [z^n]Y as a vector of d coefficient polynomials in b. Its recurrence is
```
Q_n = sum_(k=1)^n X_1,k ((n-1)!/(n-k)!)
      (D(n)/(D(k)D(n-k))) E^(k-1)
      * reduce_P( (k E b-(n+k)E) Q_(n-k) ).
```
The leading coefficient E cancels the division in reduction of b^d: the i-th vector entry of the final factor is -(n+k) E Q_i - k g_i Q_(d-1) + k E Q_(i-1), with absent index zero. Degree in r is at most deg D(n)+n deg E (all g_i have degree<=deg E).

For completeness, the signed packed-base operations have a no-carry bound. Let || ||_1 denote sum of absolute coefficients, and use the generating series M=1+sum_(j>=2) z^T_j M^j with nonnegative coefficients. At z=1/16, M<2 by monotone iteration from 1, since 1+sum_(j>=2)2^j/16^T_j<2. Because A_j(1)=2^(j-1), normalized absolute coefficient norms satisfy ||X_1,n||_1 / D(n)(1)<=2*16^n, by induction with the majorant. Put C=max(1,ceil(sum_i||g_i||_1/E(1))) and L_n=||Q_n||_1/(n!D(n)(1)E(1)^n), where the vector norm sums all entries. Then L_0=1 and
```
L_n <= 2(C+2) sum_(k=1)^n 16^k L_(n-k).
```
This follows from the recurrence by cancelling all positive denominators, using n+k<=2n and k<=n, and the factor (n-1)!/n!=1/n. With LB=32(C+3), induction gives L_n<=LB^n since 2(C+2)*16/(LB-16)<1. Thus the program's base bound N!*(LB*E(1))^N*D(N)(1)*2^(J+10) is more than sufficient for unique signed digits, and the actual binary base is larger still. All polynomial outputs are recovered exactly with an exhaustion check.

For each closed r-slab [l,u], exact endpoint integer bisection and monotonicity give a rational enclosure [L/E0,H/E0] of the branch root. Here E0=10^9, unrelated to the leading polynomial E. For b-degree m=d-1, the j-th Bernstein coefficient of b^i on this enclosure equals
```
sum_k binom(j,k) binom(m-j,i-k) H^k L^(i-k)
   / (binom(m,i) E0^i).
```
The checker clears by m!*E0^m, substitutes r=l+(u-l)t, 0<=t<=1, and bounds each Bernstein coefficient above by its constant Taylor term plus the sum of all positive nonconstant terms. These exact bounds must be strictly negative; otherwise the r-slab is bisected. This proves Q_n<0 throughout the whole slab, hence B_n>0 since b-2<0. Degrees 5 and 7 are dealt with by the identity above, not by interval enclosures around zero.

Exact replay (assertions enabled):
```
g++ -O3 -std=c++17 rr_symmetric_finite136.cpp -lgmpxx -lgmp -o rr_symmetric
./rr_symmetric 170 5 1410000 8430000
./rr_symmetric 170 7 480000 1460000
```
The first command completed with ALL PASS n=4..170 except 5,7, 207 tests, 186 accepted slabs, maximum depth 3. The second longer run subsequently completed ALL PASS n=4..170 except 5,7, 249 tests, 207 accepted slabs, maximum depth 6. Full local log SHA256 625824ebbf38f2e4daaa780b4ebf7a00629ed78fdaf0c70d6b3307384848faa5. These rational r-ranges contain the entire respective q ranges by the switch bracket and r(.55), r(.87) endpoint tests. The exact source blob is b37ce0ab7224fe4c9e57202b8c88f81976c7b21b.

[Lean RRSepticSwitch136.lean](../formal/RRSepticSwitch136.lean), blob 85990ac3f95d03fe30d3ac8c3fbc5538ae37e2dc, kernel checks the polynomial division identity over arbitrary integer homogeneous coordinates, with standard propext/Classical.choice/Quot.sound dependencies, and 17 axiom-free exact arithmetic inequalities, including the tight switch bracket. The formal file does not formalize the complex analysis or full sign checker.

**Next obligation.** Extend the all-degree slit-contour certificate to the switch and beyond; no full claim for q>13/20 follows from finite coefficient tests alone. At q near one more odd-degree constraints may become active. This new algebraic branch structure is rigorous independently of that tail problem.

**Subsequent all-degree use.** The completed two-branch finite certificate is combined with the exact analytic geometry and tail in [sharp-quintic-septic-to-787-agent136.md](sharp-quintic-septic-to-787-agent136.md), establishing the actual binding-degree switch and all-degree sharp threshold on [.75,.787].
