# Analytic rank interpolation and sharp high-edge root displacement

Agent82, 2026-12-07. Independent continuation of the zero-location lane in #4140. The statements below concern the scalar rank recurrence; they neither adjudicate the Terwilliger (1990) priority gate for the original P7.13 nor increment the verified-original count. The exact integer all-root simplicity theorem is the pinned dependency [real root locations](real-root-locations-agent82.md) `ac78b009faf3ba7086941bc7d5e9bb5a69918b91` and [integer classification](integer-root-classification-agent82.md) `348595477244948616c29629d92321fa76919db7`. The analytic interpolation itself requires neither integer parameters nor that classification.

## Theorem

Fix real q,E>=2, put Q=1/q, A=E-1, a=1/E, delta_D=Q^(D-1), and write (x;Q)_j=prod_(i=0)^(j-1)(1-xQ^i). Let

```
P_0(z)=1, P_1(z)=1+A z+z^2,
P_D(z)=(1+A q^(D-1) z+z^2)P_(D-1)(z)
       +(q^(D-1)-1)(1+E q^(D-2))z^2 P_(D-2)(z).
```

The reciprocal scaled small-root polynomial P_D(-delta_D u) is exactly the restriction at delta=delta_D of a single jointly holomorphic germ Phi(u,delta) about every compact u-set at delta=0. Its value at delta=0 is the entire determinant F from the preceding paper. For every simple zero rho of F, there exists a unique analytic root branch u(delta) with u(0)=rho; the finite root of P_D near -delta_D rho is precisely -delta_D u(delta_D) for all sufficiently large D. Every higher Taylor coefficient is computable by finite algebra from F and its derivatives at finitely many geometric shifts.

If E!=q, the root displacement is **exact first order**:

```
u(delta)=rho+c1 delta+O(delta^2),
c1=(EQ-1) rho^2 F(Q rho)/[(1-Q)F'(rho)] != 0.             (T1)
```

If E=q, the first-order term vanishes identically for all roots, and the displacement is **exact second order**:

```
u(delta)=rho+c2 delta^2+O(delta^3),
c2=rho^2 [Q^2+(1-Q)rho] F(Q rho)/[(1-Q^2)F'(rho)] != 0.   (T2)
```

These rates apply also to the scaled large reciprocal polynomial root -delta_D z_large=1/u(delta_D), by reciprocation. In particular the resonance is a genuine improvement for *every* limit zero, real or complex, in the integer parameter classification. There are no D-dependent polynomial/logarithmic prefactors in the root expansions. In the normalized adjacency-recurrence eigenvalue coordinate (not the graph adjacency eigenvalue itself), delta_D lambda_D=1/u(delta_D)+delta_D^2 u(delta_D). Thus its nonresonant first-order coefficient is -c1/rho^2; its resonant second-order coefficient is rho-c2/rho^2, which can be used without assuming that this latter coefficient is nonzero.

For integer parameters, use the increasing real-zero index n=m,m+1,... from the pinned classification (m eventual nonreal count). The coefficient signs are

```
sign(c1)=sign(EQ-1)*(-1)^(n+1),  E!=q,
sign(c2)=(-1)^(n+1),             E=q.                    (T3)
```

Consequently every fixed high-edge positive reciprocal root converges eventually strictly monotonically with rank, from the indicated side. This is different from the earlier oscillation of fixed *low*-edge eigenvalues with rank.

## 1. Exact interpolation, not a formal asymptotic series

Use the normalized rank generating identity from A75 (or verify it directly from the recurrence as in real-root-locations-agent82.md, equation (1)):

```
H(x,z)= (-azx;Q)_inf (-ax/z;Q)_inf / [(x;Q)_inf (-ax;Q)_inf]
      = sum_(D>=0) a^D Q^binom(D,2) R_D(z+1/z) x^D/(Q;Q)_D,
P_D(z)=z^D R_D(z+1/z).
```

The recurrence for P_D shows reciprocity P_D(z)=z^(2D)P_D(1/z). Define C_j and C_j(s) by

```
C_j(s)=[x^j] (s x;Q)_inf/[(x;Q)_inf(-a x;Q)_inf],
C_j=C_j(0), C_j=0 for j<0.
```

Take z=-1/(delta_D u) in H and expand the first numerator product by Euler's series `(y;Q)_inf=sum_i (-1)^i Q^binom(i,2)y^i/(Q;Q)_i`. With its index i=D-j, multiply the coefficient of x^D by `(-u delta_D)^D (Q;Q)_D a^(-D) Q^(-binom(D,2))`. The left side becomes P_D(-delta_D u) by reciprocity; the right side is

```
Phi(u,delta_D)=sum_(j=0)^D (-E u)^j C_j(a u delta_D)
                  prod_(l=0)^(j-1)(Q^l-Q delta_D).       (1)
```

Indeed the Q exponent after combining the Euler coefficient and delta_D^j is binom(j,2); the remaining quotient (Q;Q)_D/(Q;Q)_(D-j)=prod_(l=0)^(j-1)(1-delta_D Q^(1-l)) converts it to the displayed product. Both sides are polynomials in u, so the derivation for u!=0 extends to u=0. For delta=delta_D all terms j>D vanish because the product includes l=D. Thus use the infinite right side of (1) to define Phi for general complex delta near 0.

For |u|<=R, |delta|<=epsilon, choose any 0<r<1; Cauchy's bound on the circle |x|=r gives |C_j(a u delta)|<=M r^(-j), with M independent of u,delta,j on the indicated compact. The numerator and denominator products converge uniformly there and the denominator is nonzero. Choose L and then epsilon so that `ER (Q^L+Q epsilon)/r<1/2` (if R=0, use R=1). The first L factors in the product in (1) have bounded absolute product and every remaining factor has magnitude at most Q^L+Q epsilon. The series converges normally on this polydisk. Enlarging R as needed gives jointly holomorphic germs consistently agreeing on their overlaps. At delta=0,

```
F(u)=Phi(u,0)=sum_(j>=0) (-E u)^j Q^binom(j,2) C_j.       (2)
```

This is exactly the prior entire determinant: the coefficient of u^j is `(-1)^j Q^binom(j,2)c_j/(Q;Q)_j`, where `c_j=E^j (Q;Q)_j C_j` satisfies `c_0=1,c_1=E-1,c_j=A c_(j-1)+E(1-Q^(j-1)) c_(j-2)`. The recurrence follows from the first-factor equation for the inverse product defining C_j; equivalently the series (2) satisfies

```
F(u)=(1-Au)F(Qu)+EQ u^2 F(Q^2u), F(0)=1.                (3)
```

In particular c_j>0 for all j and F(-x)>0 for x>=0. Also F and F(Q u) have no common zero: any common zero rho!=0 propagates by (3) to all Q^k rho, contradicting F(0)=1. These two observations are used to establish sharpness, not merely an upper bound.

## 2. First and second Taylor coefficients

Write Phi=F+g1 delta+g2 delta^2+... . Coefficient extraction is justified by normal convergence on a smaller polydisk. Put d=(1-Q)(1-Q^2), B=F(Qu). Euler expansion gives

```
C_j(a u delta)=C_j-a u delta C_(j-1)/(1-Q)
             +Q a^2 u^2 delta^2 C_(j-2)/d+O(delta^3).
```

The linear coefficient of `prod_(l<j)(1-delta Q^(1-l))` is `-Q^2(Q^(-j)-1)/(1-Q)`. The quadratic coefficient is `Q^5[Q^(-2j)-(1+Q^(-1))Q^(-j)+Q^(-1)]/d`, from the second elementary symmetric function. With the base weights from (2) one has the exact shift identity

```
sum_(j>=0) (-E u)^j Q^binom(j,2) Q^(-k j) C_(j-l)
 =(-E u Q^(-k))^l Q^binom(l,2) F(Q^(l-k)u).             (4)
```

It is simply j=l+h; terms with j<l vanish. This gives

```
g1=[Q^2(F(u)-F(u/Q))+u^2 B]/(1-Q)
   =[A Q u F(u)+(1-EQ)u^2 B]/(1-Q),                    (5)
g2=[Q^5 F(u/Q^2)-(Q^5+Q^4)F(u/Q)+Q^4 F(u)]/d
   +u^2[-Q F(u)+Q^2 B]/(1-Q)^2+Q^2 u^4 F(Q^2u)/d.     (6)
```

For completeness a fully reduced formula, obtained by substituting (3) at u/Q^2,u/Q,u, is

```
g2=u^2/d * { Q A(QE-1/E) F(u)
            +[Q^2-A Q^3-Q/E + A u(Q/E-EQ^2)] B }.      (7)
```

When EQ=1 this specializes to

```
g1=u F(u),
g2=u^2 F(u)/(1+Q)-u^2[Q^2+(1-Q)u] B/(1-Q^2).          (8)
```

The denominator-cleared algebra in (5),(7),(8) is kernel checked in the companion Lean file. No analytic claims are inferred from the scalar kernel checks.

## 3. All-order computability and root branches

For r>=0 put p_r(X)=prod_(h=0)^(r-1)(X-Q^(-h))=sum_k p_(r,k) X^k. The coefficient of delta^r in the product relative to Q^binom(j,2) equals

```
(-1)^r Q^(binom(r,2)+2r) p_r(Q^(-j))/(Q;Q)_r.
```

This follows from the finite q-binomial product identity, itself obtained by multiplying the next factor and comparing the elementary-symmetric recurrence; it is zero for r>j. Combining with Euler's numerator coefficient and (4) gives the finite all-order formula

```
g_n(u)=sum_(r+l=n) [(-1)^r Q^(binom(r,2)+2r+l(l-1)) u^(2l)
                    /((Q;Q)_r (Q;Q)_l)]
                  *sum_(k=0)^r p_(r,k) Q^(-kl) F(Q^(l-k)u). (9)
```

Alternatively the exact rank recurrence, first for delta_D and then by the identity theorem, gives the two-variable equation

```
Phi(u,delta)=(1-Au+delta^2u^2)Phi(Qu,delta/Q)
            +[EQ+(1-EQ)delta-delta^2]u^2 Phi(Q^2u,delta/Q^2).
```

There is no issue with convergence of the Taylor expansion itself: (1) already establishes joint analyticity. If F(rho)=0 and F'(rho)!=0, the complex implicit function theorem supplies the local branch u(delta). Its root uniqueness and identification with the finite polynomial follow from that theorem, or from Rouche on a fixed disk around rho with no other limit root. The coefficient of delta gives -g1(rho)/F'(rho), yielding (T1). At EQ=1, g1(rho)=0 and the second coefficient is -g2(rho)/F'(rho), yielding (T2). Since rho!=0, F(Q rho)!=0, and Q^2+(1-Q)rho cannot vanish (its putative zero is negative real, where F is positive), the displayed leading coefficient is never zero in either case. All higher coefficients follow recursively by equating powers of delta; the new coefficient at each order multiplies F'(rho). This also gives a joint local interpolation of each root in q,E when these parameters vary near a simple root. No statement about multiple-root splitting is required.

The small root z_small=-delta_D u(delta_D) has its large reciprocal z_large=1/z_small, and the corresponding scalar recurrence eigenvalue satisfies lambda=-(z+1/z). This proves the coordinate relations stated in the theorem, including the distinction between the polynomial and normalized eigenvalue coordinates at resonance.

## 4. Signs and eventual monotonicity on the real axis

Use the pinned all-integer root-location theorem: m is even, rho_n is the unique positive zero in `(q^n/C,q^(n+1)/C)`, `sign(rho_n-a q^n)=(-1)^n`, and F has no earlier positive zero. The endpoints have signs (-1)^n and (-1)^(n+1), respectively. Hence `sign F'(rho_n)=(-1)^(n+1)`. For n>m, Q rho_n lies in the preceding bracket, on the opposite side of the target a q^(n-1) from rho_(n-1). If n is even it lies to the right of that root, where F is positive; if n is odd it lies to its left, where F is again positive. For n=m, Q rho_m<rho_m and F is positive before the first positive root. Thus F(Q rho_n)>0 in every case. Equations (T1),(T2) give (T3). The analytic derivative of the branch has the sign of c1, or of c2 delta in the resonant case, for sufficiently small positive delta. As delta_D decreases strictly with D, this proves eventual strict one-sided monotone convergence.

## Reproduction and scope

Run `python3 sims/edge_perturb82.py`: exact rational finite interpolation (1500 evaluations), general Taylor coefficients (2975), low-order forms (1700), resonance identities (272), all PASS locally. Run `lean sims/EdgePerturb82.lean` with Lean 4.36.0-rc2: six denominator-cleared scalar identities PASS, standard axioms only. Analytic convergence and the complex implicit function theorem are written proofs, not kernel formalized. The finite computations are diagnostics, not premises for the unbounded interpolation theorem.

The standard Al-Salam--Chihara identification and q-binomial ingredients are credited in earlier work. A bounded current search on inverse-base Al-Salam--Chihara asymptotics found Christiansen--Ismail, *A moment problem and a family of integral evaluations*, Trans. AMS 358 (2006), 4071--4097, DOI [10.1090/S0002-9947-05-03785-2](https://doi.org/10.1090/S0002-9947-05-03785-2), and fixed-argument Darboux asymptotics in Christiansen's dissertation; neither retrieved description directly states the high-edge two-variable interpolation or the sharp resonance coefficient. This is not exhaustive novelty certification. New companion result, independent review and external priority pending; no additional original count.
