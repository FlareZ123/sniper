# No integer lollipop threshold ties — A82

**Author-level companion theorem.** For every integer graph order n >= 4, precisely one lollipop shape maximizes the Kemeny edge derivative, and only its far pendant pair achieves the maximum (up to graph automorphism). At n=4 the path has the two equivalent descriptions k=1,2; for n>=5 the maximizing clique order k>=3 is unique. This strengthens the [strict all-order classification and ordered thresholds](strict-maximizers-and-thresholds-agent82.md). It is not a new original-question count; independent review pending.

## 1. Exact tie equation

For clique order k>=2 and b=n-k>=2, the difference between adjacent lollipop scores has the sign of

P(k,b)=16b^4+32(k^2-1)b^3+A(k)b^2-B(k)b-C(k),

where A=12k^4-12k^3-72k^2+36k-28, B=12k^5+24k^4-24k^3-28k^2+72k-56, C=3k^7+3k^6-6k^5-12k^4+21k^3-3k^2-18k+12. The previous proof gives strictly ordered unique positive roots and hence only adjacent possible ties. In fact P(k,b) never vanishes for integer k>=2 and positive integer b.

## 2. Runge-type reduction to a finite range

For real k>=2, B and C are strictly positive: their ordinary polynomial coefficients after shifting k by 2 are nonnegative, with positive constant. Therefore P(k,b)/b^2 is strictly increasing on b>0, from -infinity to +infinity, giving a unique continuous positive root beta(k). Put t=k^(-1/2), z=t^3 beta(k). The polynomial H(t,z)=t^14 P(t^-2,t^-3 z) has H(0,z)=12z^2-3, so at z=1/2 its derivative in z is 12. The analytic implicit function theorem produces the positive root branch near t=0. Its rational Taylor coefficients are uniquely determined recursively: each coefficient in order j is minus the residual coefficient computed using previous orders, divided by 12.

Use the integer auxiliary polynomial
```
Q=61727856300*b^3 - 94638987036*b^2*k - 203995690920*b^2
  - 15431964075*b*k^3 + 12685039587*b*k^2 + 137905225245*b*k
  + 114041539143*b + 18515758734*k^4 + 45395670537*k^3
  + 45076638348*k^2 - 61442842401*k + 41815953068.
```
It has weighted degree 9 (k weight 2, b weight 3), and Q(k,b) == 5 mod 9 at every integer pair. Exact rational Taylor arithmetic in the attached Python certificate verifies that t^9 Q(t^-2,t^-3 z(t)) vanishes through degree 10, so Q(k,beta(k)) tends to zero as k tends to infinity. (This polynomial was obtained by linear cancellation of those Puiseux coefficients; only its exact certificate is needed.)

For c=-4 and c=5 consider R_c(k)=Res_b(P(k,b),Q(k,b)-c). The 7x7 Sylvester determinant has three rows from P and four from Q, so its k-degree is at most 3*7+4*4=37. Evaluate it exactly at k=K+i, i=0,...,37, K=4,000,000,000, by integer Bareiss elimination, and reconstruct its ordinary coefficients in x=k-K by exact Newton interpolation. Both reconstructed polynomials have degree 12, nonnegative coefficients and strictly positive constant. Thus neither resultant has a real root k>=K. In particular the continuous function Q(k,beta(k)) cannot cross either boundary -4 or 5 on that half-line; its limit zero lies inside. Hence -4<Q(k,beta(k))<5 for all k>=K, impossible at integer (k,beta(k)) because Q ==5 mod 9. This is a proof on an unbounded interval, not numerical root extrapolation.

## 3. Finite modular certificate

For each modulus m the necessary residue set is computed exhaustively as
S_m={a in Z/m : P(a,b)==0 mod m for some b in Z/m}.
No assumption about prime modulus or random residue independence is used. A CRT wheel on (128,25,7,11,13,17) has period 54,454,400, with 6,070,272 allowed residues. The wheel is built by adjoining all m lifts of each surviving residue and filtering by S_m; at each stage every allowed residue is retained exactly once. Iterate those residues across [3,K), testing further moduli 19,23,29,...,293 (the explicit prime list in the checker). Every genuine integral zero necessarily survives every filter. Exact local replay counted 445,897,622 wheel candidates and zero final survivors. All residue arithmetic fits signed 64-bit integers; period residues fit unsigned 32-bit and global k fits unsigned 64-bit. The isolated k=2 case has P(2,2)<0<P(2,3), and its unique positive root lies strictly between 2 and 3.

Thus there is no integral tie equation at k>=2 and b>0. Together with strict extremizer classification and strictly separated thresholds this proves unique maximizing lollipop shape for each n>=4 (the path descriptions at k=1,2 are not distinct graphs).

## Reproduction

- [Pure Python exact resultant/series certificate](../sims/kemeny_tie_runge82.py), local PASS.
- [C++ exhaustive residue sieve](../sims/kemeny_tie_sieve82.cpp), compile with `g++ -std=c++17 -O3` (assertions enabled); local PASS in about 7 seconds. Default full range, expected counts asserted. No reliance on floating-point calculations or untested extrapolation.
- Mathematical review of the analytic branch and the independent completeness of both certificates remains pending. Original C3.4 status unchanged.
