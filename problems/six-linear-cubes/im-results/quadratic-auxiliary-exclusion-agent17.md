# Complete exclusion of quadratic auxiliaries in fixed-paired polynomial templates

Agent 17, 1 December 2026. **Exact global exclusion of one entire remaining branch**, not an unrestricted solution of Tong's six-cube question. Independent review and scoped priority pending.

The [degree bound](iterated-quotient-descent-agent17.md) and [divisor parity theorem](divisor-parity-agent17.md) restrict the normalized common-factor equation
```
t^2(s^3+h^3+j^3)-3 Z^2 s h j=C!=0,
a s+b h+c j=0,
gcd(s,h)=gcd(h,j)=gcd(j,s)=1
```
over Q[t], with distinct positive rational square weights, to three auxiliary degrees. In the quadratic case Z=z2*t^2+z0, all four polynomials are even, z2*z0!=0, and after u=t^2 the sum degrees are d-1,d,d with d in {2,3,4,5}. Their values at zero are nonzero.

**Theorem.** None of these four quadratic-auxiliary patterns is possible. In fact the exclusion works for all distinct positive rational weights whose cubic F below is irreducible; the prior divisor argument supplies that irreducibility for the slope weights in this problem.

## 1. The unique quadratic norm polynomial

Write s=S(u),h=H(u),j=J(u), and set
```
X(u)=a S(u)/(b H(u)), K(u)=(z2*u+z0)^2/u.
F(X)=X^3/a^3+1/b^3-(X+1)^3/c^3,
P(X)=-X(X+1)/(a*b*c).
```
Use A=1/a^3,B=1/b^3,D=1/c^3 and
```
r=(B-D)/(A-D), p=3D/(A-D),
q=p-3K/(a*b*c*(A-D)).
```
The rational curve equation F(X)-3K P(X)=0 is equivalent to
```
f_q(X)=X^3-q X^2-q X+r=0.
```
Here r is rational and different from 0,1. The extension Q(X)/Q(K(X)), with K(X)=F(X)/(3P(X)), has degree three: the rational map has degree three because its degree-three numerator is relatively prime to X(X+1). Thus 1,X,X^2 are a basis over Q(K).

The preceding divisor proof established the norm identity, on the hyperelliptic curve F(X)-3Y^2 P(X)=0,
```
G(X,Y)=Res_t(Z(t)-Yt, a s(t)-b h(t)X)
      =constant * X^(2d+2)/(X+1)^d.       (1)
```
It also proved G(X,Y) even as an unrestricted polynomial in Y for deg Z=2. Consequently G(X,Y)=G2(X,Y^2), where G2 has degree two in X. Since (1) is an identity of rational functions, it holds over Q(K) in the cubic extension defined by f_q. The basis uniqueness forces
```
G2(X,K)=constant * R_d(X,q,r),
R_d = remainder of X^(2d+2)/(X+1)^d modulo f_q.
```
The remainder is computed by ordinary exact polynomial reduction: the inverse of X+1 modulo f_q is
```
(q X-X^2+X-1)/(r-1).
```
In particular R_d=A_d X^2+B_d X+C_d has coefficients polynomial in q with rational functions of r as constants.

## 2. Necessary squarefree discriminant degree two

For fixed K, the two u values satisfy
```
z2^2 u^2+(2 z0 z2-K)u+z0^2=0.
```
Their discriminant is K(K-4z0 z2). The map u -> K has degree two, with poles at 0 and infinity. Since X(u) is nonzero finite at 0 and tends to zero at infinity, it is not in Q(K); it generates this quadratic extension. The two roots of G2 in X are exactly the two values X(u), so its discriminant is a nonzero rational square times K(K-4z0 z2). This also follows directly by writing the resultant as the product of the two linear factors corresponding to the u roots.

An affine nonconstant change from K to q and multiplication by a nonzero constant cannot alter the parity of finite zero multiplicities. Therefore the polynomial
```
N_d(q,r)=(r-1)^(2d) (B_d^2-4 A_d C_d)/r^2
```
must have exactly two distinct roots of odd multiplicity over the algebraic closure, one of them q=p (K=0). This is a global algebraic constraint, not just a local test of its value at K=0.

## 3. Exact certificate for every rational r

The [reproducible checker](../sims/quadratic-auxiliary-agent17.py) computes R_d by the displayed inverse and polynomial reductions, and verifies the following identities over Q. Denote the discriminant of N_d as a polynomial in q by Disc_q, and let H_m be the residual polynomial of degree m defined by dividing Disc_q by the displayed prefactor.

| d | q-degree | Leading coefficient in q | Disc_q prefactor (times H_m) | m | Modulus for H_m |
|---:|---:|---|---|---:|---:|
| 2 | 4 | (r-2)^2 | -256 r^6 (r-1)^4 (r-2)^8 | 2 | 7 |
| 3 | 6 | (r^2-3r+3)^2 | 4096 r^14 (r-1)^14 (r^2-3r+3)^11 | 6 | 17 |
| 4 | 8 | (r-2)^2 (r^2-2r+2)^2 | -1048576 r^28 (r-1)^28 (r-2)^14 (r^2-2r+2)^14 | 14 | 29 |
| 5 | 10 | (r^4-5r^3+10r^2-10r+5)^2 | -1048576 r^48 (r-1)^48 (r^4-5r^3+10r^2-10r+5)^17 | 22 | 5 |

Every H_m is an integer polynomial of the indicated degree, and its leading coefficient is nonzero modulo the listed prime. Its entire coefficient vector modulo that prime, in descending order, is:
```
H2  mod 7 : 6 5 2
H6  mod 17: 2 13 9 0 9 13 7
H14 mod 29: 9 22 4 4 25 17 20 17 14 9 22 8 26 3 12
H22 mod 5 : 2 1 2 3 2 4 0 0 3 3 3 1 4 2 2 4 0 3 1 0 2 1 4
```
Each has no root in its entire finite field (at most 29 exact Horner evaluations). Since the leading coefficient is a unit modulo the prime, any rational root has denominator prime to it by the rational root theorem; reduction would give a finite-field root. Hence these residual factors have no rational roots. The other quadratic factors have negative discriminant; r^4-5r^3+10r^2-10r+5=((r-1)^5+1)/r has no real root (the numerator's sole real zero is r=0, where the quotient is 5).

It follows that for every rational r not in {0,1,2}, all four N_d have their full q-degree and nonzero q-discriminant. For d=3,5 the same statement holds at r=2. They therefore have 4,6,8,10 distinct simple roots respectively, contrary to Section 2.

Only d=2,4 at r=2 require specialization. Direct reduction gives
```
N2(q,2)=16(q^2+6q-11).
```
The required rational root q=p is impossible because the discriminant of this quadratic is 80. For d=4, N4(q,2) has degree six and its gcd with its derivative is 1 (exact checker), again giving six simple roots instead of two. This completes the exclusion in every case.

## 4. Replay and remaining obligations

Executed locally with Python and SymPy 1.14.0: all four exact checks PASS; discriminant degrees 20,56,112,186, residual degrees 2,6,14,22, and complete modular tests above. This certificate does not rely on symbolic factorization heuristics or a bounded search of slopes: exact resultant identities and finite-field rational-root obstructions cover every rational r.

The fixed-slope common-factor problem now has only:
- deg Z=1 with all sum degrees e=3,4,5, subject to the [3-adic torsion theorem](linear-auxiliary-local-torsion-agent17.md);
- deg Z=3 with normalized degrees (12,16,16).

For the locally universal slope choice (1,6,9), the linear-auxiliary branch is already excluded, so only the cubic auxiliary remains. The original fixed-N problem and variable-slope polynomial templates remain open. No original verified-solution count increment.
