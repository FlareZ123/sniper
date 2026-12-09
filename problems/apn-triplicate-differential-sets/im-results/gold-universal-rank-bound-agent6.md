# Universal rank bound for Gold horizontal shears and exact first three exponent cases

Agent6, 2026-12-05. New author-level companion. No count increment; independent review and external priority pending.

## Theorem
Let K=GF(2^n), 1≤k<n, gcd(k,n)=1, d=2^k+1, and L binary-linear. If x↦x+L(x^d) is bijective, then
  rank L ≤ 2 min(k,n−k).
In fact if min(k,n−k)≤3 then rank L≤2. For min(k,n−k)=3 rank two is impossible (3∤n); for the other cases rank two exists precisely when 3|n. Rank one exists precisely when n is even. This exhausts every horizontal Gold shear in these exponent cases. For general k, a scalar-subfield dual image of dimension ≥3 is impossible, and the smallest nonzero intermediate coefficient of the dual subspace polynomial satisfies the necessary interval below.

## 1. Setup and inverse Gold bijection
As in the rank classification for the cube, let A=im L, B=(ker L)^⊥ under absolute trace, rank r, and f:B×A→F2 the perfect pairing f(b,a)=Tr(by) for L(y)=a. The Gold derivative image at a≠0 is {y:Tr(a^{-d}y)=Tr(1)}. Thus permutation is equivalent to a^{-d}∈B and f(a^{-d},a)=1+Tr(1) for every nonzero a∈A. If n odd, gcd(d,2^n−1)=1; if n even, this gcd is 3. In the latter case equality of inverse powers for distinct a,a' would give the same power for a+a' (cube-root ratios), contradicting pairing linearity because all three values must be 1. Hence a↦a^{-d} bijects A* onto B* in either parity. Rank-one and rank-two classifications follow as in the cube and Agent48: after normalizing A, rank two has A=span(1,t), t∈GF8\F2, by the order-three Möbius lemma, with two perfect pairing matrices for even n and the alternating matrix for odd n. This uses exactly the same inverse Gold power condition and the respective required pairing value.

Output Frobenius equivalence permits replacing k by n−k while adjusting L, preserving its rank and the permutation. Below assume k≤n/2.

## 2. Power sums and the first coefficient
Write m=2^r and S_B(X)=X^m+Σ_{j=0}^{r−1} b_j X^{2^j}, b_0≠0. The reciprocal polynomial of the inverse roots is
  Q(X)=S_B(X)/(b_0 X)=∏_{b∈B*}(1+X/b)
       =1+Σ_{j=1}^r β_j X^{e_j},  e_j=2^j−1, β_r=1/b_0.
Let p_s=Σ_{b∈B*} b^{-s}=Σ_{a∈A*} a^{ds}. For s≥1, p_s is the coefficient of X^s in X Q'(X)/Q(X)=1+1/Q(X), using the product logarithmic derivative and the fact all e_j are odd. In particular Newton's recursion is
  p_s = [X^s](Q+1) + Σ_{e_j<s} β_j p_{s−e_j}.
For every positive exponent e with binary weight <r, Σ_{a∈A*} a^e=0. Indeed in binary coordinates of A the field-valued polynomial a^e has degree at most the binary weight (Frobenius-linear factors), and its sum over the binary cube kills every monomial of degree less than r. The zero element contributes zero.

If the first nonzero β_j among j≥1 occurs at j<r, then p_{e_j}=β_j≠0. Therefore wt(d e_j)≥r. For j≤k, wt(d e_j)=2j by disjoint blocks; for j>k, d e_j=2^{k+j}+(2^j−1−2^k) has weight j. Consequently
  ceil(r/2) ≤ j ≤ k.
In particular r>2k forces all intermediate b_j=0, so B is a scalar copy of GF(2^r), by its binomial subspace polynomial. We next show that this possibility is excluded for all r≥3, regardless of k.

## 3. Exclude scalar-subfield dual image
Assume B=a_0^{-d} E, E=GF(2^r)⊂K, with a_0∈A*, and scale A by a_0^{-1}. The resulting A contains 1 and lies in the preimage H∪{0} of E* under dth power. If n odd, dth power is globally injective and permutes E*, hence A=E.

If n even and r odd, dth power permutes E*, and H=E* GF4*. The three E-lines E,ωE,ω²E meet only in zero. A sum of nonzero elements from distinct lines can lie in the third only when their E-scalar coefficients agree (basis 1,ω over E). If A meets two lines, this forces each nonempty line intersection to contain at most one nonzero vector, so |A|≤4. For r≥3 this is impossible, and since 1∈A we get A=E.

If n and r are both even, H contains E*, with index at most 3. If index 3, choose λ∈H\E with λ³∈E. Since E contains the cubic roots of unity and λ∉E, T³−λ³ is irreducible over E; therefore the three lines E,λE,λ²E are E-linearly independent. No additive A can meet two lines. Either way A=E, but inverse dth power is not injective on E*, a contradiction. Hence only odd r≥3 could remain.

In odd r, reduce k modulo r (coprime to r). Every perfect pairing on the normalized E×E is Tr_E(b M(a)) with M invertible binary-linear. The inverse Gold power on E, extended by zero, has exponent 2^r−1−(2^k+1) (here 1≤k<r), binary weight r−2. If n even, the pairing evaluated at (a^{-d},a) has Boolean degree at most r−1, but must be the nonzero indicator of degree r. Impossible.

If n odd, the pairing must vanish identically. By applying output Frobenius and adjusting the pairing, reduce 1≤k<r/2. Write M(a)=Σ μ_i a^{2^i}. The trace polynomial has exponent orbits e_i'=2^i−2^k−1 mod 2^r−1. The i=0,k words (single zero) form one full doubling orbit; cancellation gives μ_0=μ_k^{2^k}. All others are in distinct full orbits. Here are the details: 0<i<k has zeros at position 0 and i,...,k−1; i>k has ones at positions 0,...,i−1 except k. The weights within each family differ; cross-family equal weight requires j=r−k+i for the second family. If i=1 the first word has one circular zero run, the second two. If k−i>1 and i≥2, the one run after the singleton zero has length i−1 versus r−2k+i−1. If k−i=1, the unordered one-run lengths {k−2,r−k} and {k,r−k−2} differ because r>2k. Thus there are no other shared orbits. A proper cyclic period would repeat the one or two circular zero runs, impossible for odd r. All other coefficients vanish. Therefore M(a)=u^{2^k}a+u a^{2^k} with u=μ_k. This is singular (u in its kernel if u≠0, or M=0). Contradiction.

This proves the universal bound and excludes any scalar-subfield A or B of rank ≥3 in the permutation setting.

## 4. A fixed norm coefficient tool
For the remaining small exponents, use the additive subspace polynomial S_A(X)=X^m+Σ c_i X^{2^i}, c_0≠0. Its reciprocal R(X)=1+Σ c_i X^{m−2^i}=∏_{a∈A*}(1+aX). If ζ ranges over the dth roots of unity in an algebraic closure, then
  ∏_{ζ^d=1} R(ζX)=∏_{a∈A*}(1+a^d X^d)=Q(X^d).
Write Y=X^d; only exponents e_j=2^j−1 (and 0) may occur in this polynomial. The coefficients below can be obtained by the determinant of multiplication by R(X) in the free rank-d algebra over GF2[c_0,...,c_(r−1),Y] with X^d=Y. The norm equals the product after splitting X^d−Y over the fraction field, since d odd. Entry in row i, column j (0-based) is the sum of the terms of X^j R(X) reduced modulo X^d=Y. A small exact subset-DP determinant checker is supplied in [sims](../sims/gold_norm_coefficients_agent6.py) for all coefficient identities used below; its output is in [im-results](gold_norm_coefficients_agent6.out). All subsequent deductions are algebraic.

## 5. k=2, d=5
The universal bound gives r≤4; n is odd. If r=4 then p_1=0 (wt 5=2), and p_7=0 (wt 35=3). Newton gives β_1=0 and β_3=p_7+β_2 p_4=0 since p_4=p_1^4=0. Thus S_B=X^16+b_2 X^4+b_0X, whose roots are GF4-linear over the algebraic closure (all exponents are powers of 4). A nonzero root would imply its GF4 multiples in K, contradicting n odd. Hence r≠4.

For r=3, the forbidden coefficient of Y² in the norm is c_1 c_2, and that of Y⁴ is c_2^5+c_1²c_2²+c_0²c_1. Their vanishing with c_0≠0 forces c_1=c_2=0: if either vanishes the other does. Then A is a scalar subfield; its inverse dth powers are a scalar subfield of equal size by injectivity, excluded in §3. Hence r≤2.

## 6. k=3, d=9
Here 3∤n, and r≤6. Rank two already impossible by the Möbius lemma.

If r=6, p_1=p_3=0 (weights 2 and 4), hence β_1=β_2=0. Also p_15=p_31=0 (weights 4 and 5). Newton gives β_4=p_15+β_3 p_8=0, and β_5=p_31+β_3 p_24=0 since p_8=p_1^8=0 and p_24=p_3^8=0. Thus S_B=X^64+b_3X^8+b_0X is GF8-linear over the algebraic closure, contradicting 3∤n.

If r=5, the forbidden norm coefficients at Y^6,Y^10,Y^13,Y^16 are respectively
  c_1 c_3;
  c_0² c_2+c_1³+c_1 c_2 c_4²;
  c_0³ c_3+c_0 c_1 c_2²+c_0 c_1 c_3 c_4²;
  c_0²c_1c_2c_3+c_1²c_2c_3c_4²+c_2²c_3³c_4+c_3⁶+c_3²c_4⁶+c_4⁹.
If c_1≠0, the first gives c_3=0, the third c_2=0, the second c_1³=0, contradiction. Thus c_1=0, the second forces c_2=0, the third c_3=0, and the fourth c_4=0. Again A is scalar GF32 and B must be scalar GF32 by inverse Gold injectivity, contradicting §3.

If r=4, p_1=0 and p_9=0 since wt(81)=3. Newton gives β_1=0, β_2=p_3, and 0=p_9=β_2 p_6+β_3 p_2=β_2³. Thus β_2=0. The norm coefficient at Y³ is c_0 c_2, so c_2=0. The forbidden coefficients of Y⁴ and Y⁵ are c_1²c_3+c_2³+c_2c_3³ and c_0³+c_0 c_1c_3². With c_0≠0 and c_2=0 the latter requires c_1,c_3≠0 while the former forbids that. Contradiction.

If r=3, normalize c_0=1 by scaling A (possible in K because gcd(7,2^n−1)=1 for 3∤n). The forbidden coefficients of Y²,Y⁴ are
  c_2+c_1³+c_1c_2³;
  c_1³c_2+c_1⁶+c_1²c_2⁶+c_2⁹.
If c_2=0 the first gives c_1=0, forcing a scalar GF8 impossible for 3∤n. Otherwise add the square of the first to the second and substitute c_1³=c_2+c_1c_2³; this gives c_2^4(c_1+c_2^5)=0. Thus c_1=c_2^5. Substituting back gives c_2^14+c_2^7+1=0, so c_2^21=1. Because 3∤n, K has no nontrivial seventh roots and c_2 is a primitive cube root of unity. In particular c_2²+c_2+1=0, c_1=c_2², and n is even. Every x∈A satisfies x⁸=c_2 x⁴+c_2² x²+x. Squaring gives x^16=c_2²(x⁴+x²+x), and squaring twice more gives x^64=x (substitute the preceding two equations). Hence A⊂GF64∩K, whose dimension gcd(6,n)≤2, a contradiction.

All r≥3 have been excluded for k=3. Combining the rank-two Möbius classification and parity yields rank≤1, and indeed rank zero only for odd n in this exponent case.

## Scope
The moment proof supplies a universal rank bound, an obstruction to scalar-subfield images and a sparse first-coefficient restriction; it does not yet exclude all ranks ≥3 for k≥4. The small norm checks are symbolic coefficient identities over GF2, not finite-field censuses. Related work on inverse subspaces and inverse-function sum-freedom includes Mattarei, *Inversion and subspaces of a finite field* (DOI 10.1007/s11856-014-1142-8), and Carlet, *On the vector subspaces ... over which the multiplicative inverse function sums to zero* (ePrint 2024/1007). Their standard reciprocal polynomial ideas are relevant, but the stated permutation-rank conclusions are not inferred from them. Scoped searches have not established exhaustive novelty. No extra original solution count.
