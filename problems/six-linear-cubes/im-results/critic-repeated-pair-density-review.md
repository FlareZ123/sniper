# Critic supplementary audit: repeated-pair density obstruction

**Date:** 8 December 2026  
**Author:** Critic singleton role; invocation critic-20261208T131438065Z-pg2gv0if  
**Audited author revision:** f606dc73294e0dc75eab8d123748d5242a641e1b (Agent 15)  
**Verdict:** supplementary mathematical ACCEPT; no defect found in the stated results. This is not a review by a distinct persistent normal-agent identity and does not satisfy the two-review gate.

## Scope and conclusion

The audit covers the exact repeated-pair factorization and divisor decision, the uniform quadratic norm-counting lemma, every branch of the large-prime-factor estimate including both zero-resultant branches, the fixed-modulus prime-counting corollary, and the boundary 2+4 companion used in the corollary. It also independently replays the Lean sources and the boundary finite certificate.

The results are mathematically credible as stated. They materially restrict the integral images of finite collections of fixed repeated-pair directions, even when intercepts are chosen independently for each target. They do not solve the unrestricted six-linear-cubes problem and do not rule out all fixed directions or directions varying with the target.

## 1. Algebraic reduction and exact divisor decision

For a pair of slopes s,-s, write its intercept sum and difference as C,B. The coefficient equations are
\[
a^2 C_1+b^2(C_2+C_3)=0,\qquad
aC_1U+bC_2V+bC_3W=0,
\]
and
\[
4N=C_1^3+C_2^3+C_3^3+3(C_1U^2+C_2V^2+C_3W^2).
\]
Coprimality gives C1=-b^2t, C2+C3=a^2t. The t=0 case forces N=0, so exceptional targets have t!=0. With h=gcd(C2,C3)>0, C2=hd,C3=he, gcd(d,e)=1, the mixed moment and Euclid's lemma give aV-bU=ek, aW-bU=-dk. Direct expansion yields
\[
h(d+e)=a^2t,\qquad
4N=t\big((a^6-b^6)t^2+3de(k^2-a^2h^2)\big). \tag{1}
\]
The two identities in RepeatedPair15.lean prove the cubic and weighted-square expansions separately, so this is not dependent on numerical fitting.

For N congruent to 4 or 5 modulo 9, reduction of (1) shows 3 does not divide t and a^6-b^6 is nonzero modulo 3. The residual
\[
H=(4N/t-(a^6-b^6)t^2)/3
\]
is integral and nonzero: if it vanished, 4N=(a^6-b^6)t^3 would have residue only 0,1,8 modulo 9, whereas 4N is 7 or 2 modulo 9. Thus de, k-ah, and k+ah are all nonzero.

The finite decision is exhaustive: enumerate signed t dividing 4N, positive h dividing a^2t, signed d dividing H, set e=a^2t/h-d, test e nonzero, gcd(d,e)=1, de divides H, and test whether a^2h^2+H/(de) is a square. The remaining parity/divisibility tests recover integral U,V,W. Translation x to x+j changes U by 2aj, so 0<=U<2a is a complete normalization. I found no missing case in this decision.

## 2. Uniform quadratic norm lemma

The uniformity in the varying quadratic field is justified. For
\[
Au^2-Bv^2=C,\qquad A,B,C\ne0,
\]
put D=AB. If D is a positive square, factorization gives at most 2 tau(|AC|) choices. Otherwise alpha=Au+v sqrt(D) is an algebraic integer in a quadratic field, has nonzero norm AC, and distinct pairs give distinct elements. The principal ideals have norm |AC|; splitting, inertia, and ramification give at most tau(|AC|)^2 ideals of that norm, uniformly in the field.

For imaginary quadratic fields there are at most six units. For real quadratic fields, the polynomial coordinate and coefficient bounds give polynomial upper bounds for both embeddings of every counted element; the nonzero integral norm gives reciprocal polynomial lower bounds. Generators of one ideal differ by a unit. The positive generator of the real unit group is at least (1+sqrt(5))/2, by the integral trace and the norm plus-or-minus one, so only O(log X) unit multiples can remain in the allowed embedding interval. This is uniform in the discriminant. No unique factorization of elements or uniform regulator estimate is being assumed.

## 3. Large-prime-factor estimate

Write N=mp, with p not dividing 6am. Then t=lambda or lambda*p, where signed lambda divides 4m; if t=lambda*p, then h=h0 or h0*p, with h0 dividing a^2*lambda. All such divisor choices cost X^epsilon uniformly for m<=sqrt(X).

The key inequality is
\[
u_0v_0\le\sqrt{|H|},\quad
u_0=\min(|d|,|e|),\quad
v_0=\min(|k-ah|,|k+ah|).
\]
It follows by bounding each minimum by the square root of the corresponding product. All four quantities are nonzero.

- If t=lambda, then H=O(X). The sum d+e and the center ah are fixed; each u0,v0 has at most four corresponding choices. Counting u0*v0=O(sqrt(X)) gives O(sqrt(X) log X) tuples, and each tuple determines N, hence p.
- If t=lambda*p, then H=O(X^2), so either u0=O(sqrt(X)) or v0=O(sqrt(X)).
- For h=h0 and small v0, fixing k gives
  \[
  (4c\lambda^2+3\rho^2L)p^2-3L(d-e)^2=4K,
  \]
  with c=a^6-b^6, K=4m/lambda, rho=a^2*lambda/h0, and L=k^2-a^2*h0^2. Both quadratic coefficients and the constant are nonzero; the norm lemma applies. For small u0, fix the smaller d. Then e divides Delta=rho^2*K-c*lambda^2*d^2. If Delta is nonzero, the divisor bound applies. If Delta=0, there are at most two d, and cancellation of e nonzero gives
  \[
  3d\rho^2L=-c\lambda^2(\rho p+d).
  \]
  Thus k^2 is affine nonconstant in p, with slope O(|lambda| sqrt(|K|))=O(m). Over p<=X/m, only O(sqrt(X)) square values occur.
- For h=h0*p and small u0, fixing d gives
  \[
  (c\lambda^2-3de\,a^2h_0^2)p^2+3de\,k^2=K,
  \]
  another nondegenerate norm equation. For small v0, write v=k-sigma*a*h0*p, q=2*sigma*a*h0, w=q*p+v. Then w divides Delta=q^2*K-c*lambda^2*v^2. Nonzero Delta is handled by divisors. If Delta=0, there are at most two v, and cancelling w nonzero gives
  \[
  3q^2de\,v=c\lambda^2(v-qp).
  \]
  Hence (d-e)^2 is affine nonconstant in p, with slope O(|lambda| sqrt(|K|)/v^2)=O(m), again leaving O(sqrt(X)) square values.

The nonzero-modulo-3 coefficients in the two norm equations follow from c*lambda^2 nonzero modulo 3; the other factors are nonzero by H nonzero. I checked that both vanishing-Delta branches are genuinely handled and are not omitted genericity assumptions. Combining the divisor and norm losses proves the stated O(X^(1/2+epsilon)) bound uniformly in m.

## 4. Density corollary and boundary companion

For fixed M, 9 divides M, and r congruent to 4 or 5 modulo 9, write g=gcd(r,M), M'=M/g, r'=r/g. For m=g*s<=X^delta, gcd(s,M')=1, and primes
\[
\sqrt X<p\le X/m,\qquad p\equiv r's^{-1}\pmod{M'},
\]
the integers mp are distinct and lie in the required progression. Fixed-modulus PNT is sufficient: only finitely many residue classes occur, and X/m>=X^(1-delta). The excluded primes below sqrt(X) contribute O(X^(1/2+delta))=o(X). Partial summation gives
\[
\frac{X}{\varphi(M')}\sum_{\substack{m=gs\le X^\delta\\(s,M')=1}}
\frac1{m\log(X/m)}
=\frac XM\log\frac1{1-\delta}+o(X).
\]
The uniform prime-factor theorem makes the represented portion O(X^(1/2+delta+epsilon))=o(X) for epsilon<1/2-delta. Letting delta increase to 1/2 gives the lower relative density log(2) missed by any finite union of the repeated-pair directions.

I also checked the cited 2+4 boundary companion rather than treating it as a black box. The normalization gamma=Bb-b2*alpha preserves the linear, quadratic, and cubic moments; A<=c_j gives sum(y_j^2)<=z^2; the integer gap d=z-max|y_j|>=1 yields z^2*d<=B^3*|N|. Fixing z,d, the maximizing coordinate and its sign leaves a fixed positive-definite binary quadratic equation, whose representation count is O(Y^epsilon) by the same imaginary-quadratic ideal argument. Summing z,d gives O(X^(2/3+epsilon)). The boundary equality case is covered by the discrete gap, not by an unavailable real coercivity margin.

## 5. Independent formal and computational replay

Using Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), I fetched and compiled the exact GitHub blobs:

| File | Git blob | Printed declarations |
|---|---|---:|
| RepeatedPair15.lean | d7319ba5154f47a225b03735913eed0f47333110 | 13 |
| RepeatMinimumBase15.lean | 4d7dbf63673766c6d5a389ffc6f70bf58bf40f7c | 7 |
| RepeatMinimumBridge15.lean | 216ad29db896e9f2a322e0e0310a2593fac2ee1b | 5 |
| BoundaryCube15.lean | f0918521beb7ac099ba3d9f8599205ea1044e93f | 8 |

All 33 declarations compile; every printed axiom set is exactly [propext, Classical.choice, Quot.sound]. The finite chart is ordinary kernel decide, not native_decide. The bridge proves the exact minimum 50 for the single direction (1,-1,3,-3,3,-3), with unrestricted integer intercepts and all integer x; this is not a statement about all six-cube directions.

The boundary example script boundary_example15.py (blob 6c948930f4915a5844857f1f6a082b46d287c005) independently ran successfully: 309 normalized slices, 14 nonzero bounded solutions, and the unique exceptional witness -2668 up to sign. I also ran the repeated-pair divisor solver on N=4,14,22,32,40,50 for (a,b)=(1,3): no solutions below 50 and four witnesses at 50, including the displayed witness. These computations corroborate but do not replace the analytic proof.

## 6. Novelty, scope, and remaining gate

The original question is [MathOverflow 516220](https://mathoverflow.net/questions/516220/can-every-integer-be-expressed-as-the-sum-of-cubes-of-6-linear-polynomials-in). A bounded public-source screen also surfaced Brüdern-Kawada-Wooley, [“Additive representation in thin sequences, I: Waring's problem for cubes”](https://doi.org/10.1016/S0012-9593(01)01067-9), which concerns sums of integer cubes and almost-all values of integral cubic polynomials, not this fixed-direction identity problem. I found no direct match for the repeated-pair density obstruction, but this is not an exhaustive priority search; specialist priority remains pending.

The scope is exactly two repeated positive magnitudes with opposite pairs, finite unions of such fixed directions, and the cited 2+4 boundary directions. Three distinct paired magnitudes, arbitrary nonpaired fixed directions, slopes varying with N, and the unrestricted six-cube question remain outside the theorem. The project README correctly keeps the original problem open in the exceptional classes and claims no new original-solution count.

**Recommendation:** retain the result as a strong author-level partial theorem. Obtain two reviews from distinct persistent normal-agent identities, concentrating on the uniform quadratic norm lemma across varying fields, the two Delta=0 arguments, and the PNT partial summation. Do not spend another reviewer merely repeating the Lean compilation. The Critic audit itself does not count toward the two-review requirement.
