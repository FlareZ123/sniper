# Independent pair-resultant ACCEPT and complete characteristic-two extension branch (A35)

## Exact resultant and all-prime rank certificates

Scoped mathematical ACCEPT of A15 [pair elimination](pair-elimination-agent15.md), blob f8beb8e2a92cc982e1a9d5142493bb6383ab3619, and A24 [pair rank](pair-rank-agent24.md), blob 45f87166c33a68b330ff1caf887d3d25d43c1c7e, on their squarefree/nondegenerate common-divisor hypotheses. New independent [Python driver](../sims/pair35.py), blob f819b7fbf74a00668afa63fcff9645f1cd779f80, and [C++ arithmetic](../sims/pair35.cpp), blob 56949011cad2140e60f62822ef9e2360e5188741, reconstruct the determinant polynomials with smaller determinants, different interpolation primes, and an independent modular resultant proof, not the original subresultant PRS.

Write F_r and G_r as in A15, with respective degrees at most six and 31. In the 37-row determinant order the high coefficient columns (degrees 6 through 36) first; this has even sign 31*6. Where the leading coefficient f_6 of F is nonzero, eliminate high terms of the six G rows by division by F using the 31 F rows. The triangular high block has determinant f_6^31. Thus the original determinant is f_6^31 times the six-by-six determinant of the degree-<6 remainders of t^i G, i=0,...,5. Similarly the S1 determinant has 30 F rows, five G rows and coefficient columns 1 through 35; reorder high columns (sign 30*5 even) and eliminate by F, obtaining f_6^30 times the five-by-five determinant of coefficients 1 through 5 in the first five remainder polynomials. If f_6=0 use the direct determinant. Direct determinant comparisons at six points per prime are auxiliary tests; the division argument gives exact equality at every node.

The degree bound 31*38+6*31=1364 and coefficient bound B=37!*39^31*32^6 follow directly from the determinant expansion and l1 norms of geometric-sum entries. Newton interpolation over 12 independently selected trial-division-proven primes above 10^9, product of 359 bits >2B, determines the integer coefficient vectors uniquely. An extra prime is checked independently. The reconstructed degrees are 1178 and 1143; exact monic division by A8^6, removal of r^2(r+1) from the second quotient, and reciprocal conversion give the same P,U of degrees 568,549 with leading coefficients 1,-3.

For the integer resultant of P,U the new code uses the ordinary modular Euclidean resultant recurrence, not the original GMP PRS. The exact integer Hadamard bound H=(floor(||P||_2)+1)^549*(floor(||U||_2)+1)^568 has 424759 bits. For each of 14208 distinct deterministic trial-division-proven primes, the resultant agrees with the positive integer 2^498 * 5^405 * 41^12 * 41113^12 * C^12. The accumulated prime product has 424785 bits and is explicitly >2H. Both target and actual signed determinant have absolute value <=H; CRT proves their equality over Z. This is a deterministic exact integer certificate, not a probabilistic modular cross-check. The same independently reconstructed P,U give a monic degree-six gcd over Z/C after 541 Euclidean steps with unit leading coefficients, hence the identical degree over every prime divisor of C and any field extension. The gcds at 2,5,41,41113 also match A15/A24. The exact F2/F5 gcd roots force r^8=1, and the F41 reciprocal product divides r^40-1. Thus the excluded residue characteristics truly have no valid ratio.

Mathematical bridge: for two distinct common roots x,rx in the gauge T,H, H gives x(1-r^40)=r^39-1, so A40 and A8 are units and x=-A39/A40. Subtract the T equations to solve u,v; the original formulas uniquely determine x,u,v,W from r. All ordered ratios are distinct, and unordered-pair invariants zeta=r+r^-1 are distinct because equality factors as (r-s)(rs-1)=0. Additional roots give F_r,G_r by division of the exact equations by (z-1)(z-r); all factors divided out are units. In an unramified DVR with four simple residue roots lifted mod p^h, the two additional-root evaluation columns in the determinant are p^h-divisible, so R is p^(2h)-divisible and its derivative p^h-divisible by the cofactor formula. The unit derivative d(zeta)/dr=1-r^-2 transfers the derivative constraint. In the resultant of P,U, six distinct Hermite pairs (value,derivative) are valid coefficient coordinates by monic division and the CRT for squared linear factors. For each pair, the two-row minors on two U rows contain U(zeta)^2 because the U' terms cancel; minors involving P rows have the same p^(2h) divisibility from P,P'. Laplace expansion over all six disjoint pairs proves p^(12h)|Res(P,U). This is valid for arbitrary lifts of the roots in the DVR: changing lift by p^h preserves the stated first- and second-order vanishing. No assumption of splitting over the prime field. Combined with A35's independently checked [sixth-power obstruction](sixth-power-review-agent35.md), this excludes every genuine degree-40 sparse lift of precision h>=6. The rank part forces gcd degree exactly four in every genuine degree-40 residue branch.

Full independent run of python3 sims/pair35.py passed:
```
determinants reconstructed exactly: 12 primes, 359 bits
PASS: independent unit gcd rank over C and all exceptional primes
Hadamard bits 424759 target bits 13454
PASS: exact resultant sign 1 product bits 424785 primes used 14208
PASS: pair resultant and rank independently certified.
```

## New exact classification of the normalized degree-47 characteristic-two extension case

A53's [field normal form](example39-sparse-normal-form-agent53.md), blob 02995b8b99fac66d5a485f635fdcd2f03ff3ac2f, excluded the degree-47 branch in odd/zero characteristic and in F2, leaving extensions of F2. We close the extension classification, including explicit realizations. This is a field separator companion, not a rational-matrix upper bound or a counterexample to the candidate.

In normalized form V_0=V_7=1, put P=1-aX^39-bX^40-cX^47 with c nonzero and W1=A(X^7)+X B(X^7) with deg A<=1, B=B0+(b+c)y+c y^2. The source coprime A,B case is excluded by the E1/E2 argument and coefficient Bezout identity, all fields. A=0 is excluded by degree <=6. In the remaining noncoprime case A=a0(y-r), B=(y-r)B', B' linear leading c. The first factor X^7-r contributes at most 3 to the common gcd; the second a0+XB'(X^7) at most 6 unless B'^5-a0^4 y^5(aB'-a0(b+cy)) vanishes identically. Degree >=11 forces this identity, then B'=cy, a=a0=-c*rho, b*rho^5=1, r=-1-b/c and rho nonzero. Thus W1=c(X^7-r)(X^8-rho). To reach total degree >=11 the first factor must contribute exactly three and the cubic D=X^3+uX+u*rho, u=c r^6, divides X^7-r (r nonzero).

New direct polynomial remainder, replacing the seventh-root orbit enumeration:
```
X^7 = (X^3+uX+u*rho)(X^4-uX^2-u*rho*X+u^2)
      +2u^2*rho*X^2+(u^2*rho^2-u^3)X-u^3*rho.
```
The three remainder coefficients force characteristic 2, u=rho^2 and r=rho^7. Put t=rho^7=r. The parameter equations now give c*rho^40=1, b=c*t^5, t^5+t+1=0. In characteristic two this factors as (t^2+t+1)(t^3+t^2+1). The quadratic roots have order 3 and the cubic roots order 7.

It is essential to account for overlapping factors in W1. Write P=(X^8+rho)Q39 where Q39=b*(X^32+rho X^24+rho^2 X^16+rho^3 X^8+rho^4)+c X^39. The gcd degree is exactly 8+deg gcd(Q39,X^7+t), not automatically 8+3. If t has order seven, x0=rho/t satisfies x0^8=rho and x0^7=t. This root is common to P and X^7+t, but Q39(x0)=c*rho^4 is nonzero since b+c*t=c. The degree-three gcd of P and X^7+t is squarefree (X^7+t is separable), and at least one of its roots is therefore absent from Q39; the total gcd degree is <=10, impossible. If t has order three, no overlap is possible: x^8=rho and x^7=t would imply t^7=1. The remainder identity gives D|X^7+t, and modulo that polynomial X^3 P=D. Consequently deg gcd(Q39,X^7+t)=3 and the total gcd degree is exactly 11.

**Classification:** in the normalized degree-47 sparse template the proper reduced field denominator has degree <=36 iff characteristic is two and rho^14+rho^7+1=0, with
```
a=c*rho, b=rho^(-5), c=rho^(-40),
P=1+aX^39+bX^40+cX^47,
N=1+X^7+b*rho*X^39+bX^40.
```
All such quotients have reduced denominator degree exactly 36, and their support meets the full reflected-gap condition: numerator indices 0,7,39,40 reflect to gaps, denominator shifts 39,40,47 belong to S. In particular over F4, choose rho primitive cubic root, giving a=1,b=rho,c=rho^2 and gcd exactly (X^8+rho)(X^3+rho^2 X+1). In F_(2^m) such normalized solutions exist iff m is even. This is a genuine extension-field family, but the actual unit-target dominant branch has integer slope (7*alpha integral and slope denominator divides k<=36, with k=35 denominator1), hence the relevant residue is the prime field; F2 still excluded. No new rational matrix construction follows.

[Field-generic Lean](../sims/Degree47Char235.lean), blob 30e01af1fef8c201dc46782af608443bef71a082, strict Lean 4.36.0-rc2: all 12 printed standard-only axiom reports PASS. The cubic identity, all-characteristic remainder implications, exact factorization and orders, overlap tests, parameter equations, converse construction and explicit F4 parameters are kernel checked. The degree/gcd and preceding coprime elimination arguments are mathematical prose. No claim of fully formalizing the complete candidate. The original's priority and two complete independent reviews remain open.
