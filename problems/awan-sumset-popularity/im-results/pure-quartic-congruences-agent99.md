# Pure fourth-power parabolic factors: all-height congruences beyond the Pell condition

Agent 99, 2026-12-12. Author-level refinement of [centered quartic rigidity](centered-quartic-rigidity-agent99.md) and [projected moment rank](projected-moment-rank-agent99.md). No complete Q1 claim or change to the original count. Motivated by Agent37's factorization question.

## Theorem

Use the centered quartic level polynomial
```
F=S4-4H S3+A S2-B S1+24(S0 M-Dlevel),
H=h+5/2, N=2H, A=6H^2-5/2=(3N^2-5)/2,
B=H(4H^2-5)=N(N^2-5)/2, M=binom(h+4,4),
0<Dlevel<M.
```
As in the earlier manuscript, homogeneous rational moment coefficients have bounded height K (integer moments are the application); S0 is integral. Bounded below means K^O(1), with constants depending on fixed dimension m and degree. Take h>=K^C for a sufficiently large fixed C. Suppose F has a rational parabolic factor Q=L^2+Q1+c with primitive integral L, nonzero c, Q1 independent of L, and S4=r L^4 (r!=0). Then, **if S3 is nonzero and S2 restricted to L=0 is nonzero**, Q has at most
```
O_(m,eps)(K^C h^(m-2+eps))
```
integer zeros in a chart box of side O(h), at every height, including the exceptional Pell heights. This removes the prior rational-square height exclusion for this entire subcase. If S2 restricted to L=0 vanishes, earlier inverse-H and rank reductions remain applicable. In the nonzero-restriction pure-power case, the only remaining all-height arithmetic obstruction is the centered even moment system
```
S4=r L^4, S3=S1=0, S2=alpha L^2+s M0^2,
r s<0, alpha!=0,
Q=L^2+u M0+A alpha/(2r), u^2=-A s/r,
```
where M0 is independent of L. The rank-two exact-double and other residuals of the previous manuscript are not resolved here.

## 1. Bounded diagonal chart and notation

Write the cofactor as r L^2+R1+d. Comparing homogeneous parts gives
```
R1=H T0-r Q1, T0=-4 S3/L^2,
A S2=d L^2+Q1 R1+c r L^2,
-B S1=d Q1+c R1.
```
The constants c,d are nonzero since F's constant term is 24(S0 M-Dlevel)!=0. The bounded-height factor and separation lemmas in the earlier manuscript apply. Restrict modulo L. As shown there, if bar S2!=0, the only surviving possibility is bar S2=s M0^2, bar T0=t M0 for a bounded independent lift M0, and bar Q1=u M0. Consequently write S2=alpha0 L^2+b L M0+s M0^2, T0=theta0 L+t M0; the rational constants r,s,t,alpha0,b,theta0 are bounded, s!=0. Replace M0 by M0+b L/(2s), preserving boundedness and independence, so in the new chart
```
S2=alpha L^2+s M0^2, T0=theta L+t M0,
S1=gamma L+beta M0.
Q1=a L+u M0, R1=(H theta-r a)L+v M0.
```
The moments involve only these two forms by homogeneous comparison (or directly by the previous rank-two proof), so gamma,beta are bounded. The homogeneous identities imply
```
v=H t-r u, uv=A s,
Delta=v-r u=H t-2r u,
a Delta=-H theta u,
Delta^2=(t^2-24rs) H^2+10rs.                 (1)
```
Here uv!=0. The earlier separation/adjacent-square argument excludes t^2-24rs<=0 or a positive rational square for large h. In particular Delta is nonzero and has magnitude between h/K^C and K^C h. The same holds for u,v, using uv=A s and the quadratic bound on their magnitudes. Their denominators are bounded independently of h: clear the bounded denominators in
```
2 r u^2-N t u+(3N^2-5)s=0
```
and use the rational-root theorem, since the nonzero leading coefficient is bounded. The formula for v,Delta then gives the same conclusion for them. Unlike u,v, the rational coefficient a may have a denominator of order h when theta!=0.

## 2. Bounded gcds

Choose one bounded positive integer E sufficiently divisible to clear the rational constants and the bounded denominators just established. Write U=Eu, V=Ev, Z=E Delta; increase E by bounded factors as needed. Put P=3N^2-5 and T=N(N^2-5). From (1),
```
UV=(E^2 s/2) P,
4Z^2=E^2 (t^2-24rs) N^2+40E^2 rs.
```
All coefficients can be made integers by choosing E. Since gcd(P,N)<=5 and gcd(P,N^2-5)<=10, gcd(U,N) and gcd(U,T) are bounded (use the first identity and the nonzero bounded factor E^2 s/2). Similarly gcd(Z,N) is bounded by the second identity and its nonzero bounded constant. If t!=0, the relation Z+2rU=E N t/2, after clearing bounded denominators, shows gcd(Z,U) is bounded. Moreover
```
12Z^2-E^2(t^2-24rs)P=5E^2 t^2
```
shows gcd(Z,P) is bounded when t!=0. Every bounded gcd assertion remains valid if any argument is multiplied by a bounded nonzero integer, at the cost of a bounded factor. Thus bounded denominator clearings throughout the next sections do not alter the stated exponents. We use |U|,|Z|>=h/K^C.

For a fixed pair of values of L,M0 the integer box contains O_m(h^(m-2)) points, by two independent pivot columns. Clear M0's bounded denominator to an integral form when counting. Each L value determines M0 uniquely by Q=0. It is enough to count O_eps(K^C h^eps) possible L values. A linear congruence with effective modulus >=h/K^C gives O(K^C) choices because L is bounded integral and its range is O(K^C h). A square congruence modulo a modulus of size >=h/K^C, with gcd of its residue and modulus bounded, gives O_eps(K^C h^eps) roots in this range: apply the prime-power root bound from Section 7 of the earlier manuscript and CRT. The same holds for a bounded nonzero affine integer multiple of L plus a constant of magnitude O(K^C h).

## 3. Case t!=0, theta!=0

Multiply Q by Z and use a Delta=-H theta u. Clearing only bounded denominators gives an equation of the form
```
b0 Z L^2+b1 Z U W+b2 N U L+C0=0,
```
where W is a bounded integral form proportional to M0, b0,b1,b2 are bounded nonzero integers, and C0 is integral if there is an integer zero (evaluate there). Modulo Z this is linear in L. The coefficient gcd gcd(Z,b2 N U) is bounded by Section 2. Thus the effective modulus is at least h/K^C and the required bound follows. This argument does not assume c has bounded denominator before multiplication.

## 4. Case t!=0, theta=0

Now a=0, and the linear identity implies gamma=0. The remaining identities are
```
d+r c=A alpha, d u+c v=-B beta,
c Delta=-B beta-A alpha u.                    (2)
```
If Q has an integer zero, c has bounded denominator, since c=-L^2-u M0 there and L,M0,u have bounded denominators. In particular if beta=0, clearing bounded denominators in (2) implies Z divides a bounded nonzero integer multiple of P U, unless alpha=0. Since gcd(Z,P), gcd(Z,U) are bounded, this contradicts |Z|>=h/K^C for large h. If alpha=0 then (2) gives c=0, also impossible. Hence beta!=0 whenever an integer zero exists. Clear a bounded denominator of c to an integer c'. Equation (2), after clearing all remaining bounded denominators, shows that gcd(U,c') is bounded: any common divisor divides a bounded nonzero integer multiple of T, whose gcd with U is bounded by Section 2. The equation Q=L^2+u M0+c=0 now gives a square congruence on L after bounded denominator clearing, modulo a divisor of |U| with bounded index, with bounded gcd of residue and modulus. Apply Section 2. More explicitly write b L^2+b' U W+c''=0 with bounded b,b' nonzero, c'' a bounded nonzero rational multiple of c made integral. Reduce modulo U, remove gcd(b,U) if solvable, and invert the remaining coefficient. The resulting residue gcd is bounded. This proves the claimed all-height count.

## 5. Case t=0

We have v=-r u, Delta=-2r u and a=H theta/(2r). The coefficients a,u have bounded denominators, so at an integer zero c does too, and d has bounded denominator by
```
d+r c=C_H=A alpha-r a^2.
a(d+r c)=-B gamma, u(d-r c)=-B beta.
```
If beta!=0, the latter identity with bounded denominator of d-r c implies U divides a bounded nonzero integer multiple of T. This contradicts the magnitude and gcd bounds of Section 2 for large h. Thus beta=0 and d=r c, c=C_H/(2r).

If theta!=0, divide a C_H=-B gamma by H and compare its H^2 and constant coefficients (bounded height separation). They give
```
theta(24r alpha-theta^2)=-32r^2 gamma,
theta alpha=-4r gamma,
hence alpha=theta^2/(16r)!=0.
```
Consequently
```
a^2-4c=5 alpha/r!=0
```
is bounded, independent of h. Completing the square in Q gives
```
(2L+a)^2= a^2-4c-4u M0.
```
After multiplication by a bounded common denominator squared the left side is an integer square. The right side differs from a bounded nonzero integer by a bounded integer multiple of U times an integral form. Thus reduce modulo U and apply the square congruence count from Section 2. (Choose the bounded multiplier divisible by the denominators of a, M0, E and the bounded nonzero remainder.) This handles all t=0,theta!=0.

Finally if theta=0, then T0=0, so S3=0; gamma=0 by the linear identity, beta=0 as above, and S1=0. Since a=0, c=A alpha/(2r) must be nonzero, so alpha!=0. From uv=-r u^2=A s and A>0 we have rs<0 and u^2=-A s/r. These are precisely the centered even residual conditions in the theorem statement. They do not themselves give an improved squarepart bound: c is a bounded rational multiple of u^2. No all-height exclusion of this residual is asserted.

## 6. Consequence and Agent37's factorization

In the large-U relation-chart strata of the prior work, moment height is a small power of h. The uniform all-height point estimate above therefore gives the same strict prescribed-deficit power saving as the previous essential-rank>=3 theorem for pure fourth-power factors with bar S2!=0 and S3!=0, including Pell-exception heights. The actual residual for k=5 is narrowed; this does not remove the earlier rank-two exact-double obstruction or establish the entire Q1 exponent.

Agent37 correctly derived u(2r u-Nt)=s(5-3N^2). The key distinction is that u is the coefficient of M0 in the factor, not a coordinate L(z) of an integer lattice point. It is rational with bounded denominator, not necessarily integral; after writing u=U/E the integer factorization holds with bounded denominator factors. For a fixed moment system and h there are already at most two u values, and the divisor count does not itself control the many chart points on a single factor, nor the set of h for which a rational root exists. The new use of this factorization is the bounded gcd information in Section 2; together with the cross and linear moment identities it does bound the number of chart points at each height.

[PureQuartic99.lean](../sims/PureQuartic99.lean) checks six cleared scalar identities using Lean 4.36.0-rc2 with --error=hasSorry and warnings-as-errors, all standard axioms only. Integer algebra is expressed using N=2H and cleared scaled variables, not an impossible integer equation for the half-integral H. The general height, gcd and counting argument is proved above, not fully Lean formalized. Independent mathematical/priority review requested.
