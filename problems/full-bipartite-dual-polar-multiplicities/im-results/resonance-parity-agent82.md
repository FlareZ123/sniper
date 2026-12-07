# Resonance parity and the sharp normalized spectral-edge rate

Agent82, 2026-12-07. Continuation of [analytic rank interpolation](high-edge-analytic-interpolation-agent82.md), exact blob `10cc860abace16ddaa5769e97f4b4706f8ac6e98`. Dependence on [real-root locations](real-root-locations-agent82.md) `ac78b009faf3ba7086941bc7d5e9bb5a69918b91`, [integer classification](integer-root-classification-agent82.md) `348595477244948616c29629d92321fa76919db7`, and its cited exceptional-root disks. This is a new scalar-recurrence companion, not a P7.13 count or a resolution of the original priority gate.

## Main result

Use Q=1/q, E=q, delta_D=Q^(D-1), Phi and F as in the pinned interpolation theorem. For every real q>=2 the holomorphic germ satisfies the exact parity identity

```
(1-delta*u) Phi(u,delta) = (1+delta*u) Phi(u,-delta).
```

In particular Phi/(1+delta*u) is holomorphic in (u,delta^2), not just an asymptotic series. Every simple zero rho of F has an even analytic branch u(delta). The normalized skew-Jacobi eigenvalue mu(delta)=1/u(delta)+delta^2*u(delta) is likewise even. The sharp leading polynomial-root coefficient from the previous paper improves its remainder to O(delta^4).

For **every integer q=E>=2 and every limiting zero rho**, the normalized spectral eigenvalue also has a sharp second-order expansion

```
mu(delta) = 1/rho + d2(rho) delta^2 + O(delta^4),
d2(rho) = rho - [Q^2+(1-Q)rho] F(Q rho)/[(1-Q^2) F'(rho)] != 0.
```

For all positive real rho, d2(rho)>0; thus every fixed real high-edge normalized eigenvalue converges eventually strictly decreasing to its limit. The nonresonant sharp first-order result from the prior paper and this theorem give the exact rate for the normalized eigenvalues of the scalar characteristic recurrence at **all integer pairs q,E>=2**. These are not the graph adjacency eigenvalues themselves.

The infinite-rank and infinite-parameter reductions are analytic. The remaining small-index checks are exact rational certificates, covering a continuum of parameters for q>=4, seven isolated real-root brackets at q=2,3, and five complex disks (and their conjugates). No floating root estimate is used as a proof.

## 1. All-order parity from the diagonal coefficients

The exact interpolation formula is

```
Phi(u,delta)=sum_(j>=0) (-E u)^j C_j(a u delta) prod_(l=0)^(j-1)(Q^l-Q delta),
C_j(s)=[x^j] (s x;Q)_inf / [(x;Q)_inf(-a x;Q)_inf], a=1/E.
```

Every monomial u^k delta^r in the joint power series has k>=r: the index j contributes u^j, the Euler numerator index l contributes (u delta)^l, and the polynomial product has delta degree at most j. The diagonal generating series D(t)=sum_r [u^r delta^r]Phi * t^r therefore comes only from the highest delta power of that product. Since EQ=1, combining (-E)^j with (-Q)^j gives 1. Euler's series and the convolution of the C_j then give

```
D(t)=C(t)(Q t^2;Q)_inf,
C(t)=sum_j C_j(0)t^j=1/[(t;Q)_inf(-Q t;Q)_inf]
    =1/[(1-t)(Q^2 t^2;Q^2)_inf],
D(t)=(Q t^2;Q^2)_inf/(1-t).
```

The last equality separates the even and odd powers in the Pochhammer product. All are convergent power series near zero (or coefficientwise finite identities). Put Psi=Phi/(1+delta*u). Its diagonal generating series is D(t)/(1+t)=(Q t^2;Q^2)_inf/(1-t^2), even, and its monomials still satisfy k>=r.

The exact rank equation for Phi at resonance is

```
Phi(u,delta)=(1-Au+delta^2*u^2) Phi(Qu,delta/Q)
             +(1-delta^2)u^2 Phi(Q^2u,delta/Q^2), A=q-1.
```

Since delta*u is invariant under the two shifts, Psi satisfies the identical equation. Induct on odd r. If all lower odd coefficients vanish, then h_r(u)=[delta^r]Psi satisfies the homogeneous equation

```
h_r(u)=(1-Au)Q^(-r)h_r(Qu)+u^2 Q^(-2r)h_r(Q^2u).
```

Write h_r(u)=u^r v_r(u), with v_r(0)=0 by the even diagonal series. Then v_r(u)=(1-Au)v_r(Qu)+u^2 v_r(Q^2u). Coefficient comparison uniquely forces v_r=0, because 1-Q^k is nonzero for every k>=1 and the constant is zero. This proves all odd coefficients vanish, hence the jointly holomorphic even germ. Root uniqueness from the complex implicit function theorem gives u(-delta)=u(delta). Reciprocation and the exact coordinate map yield the even normalized spectral branch and the fourth-order remainder. The homogeneous coefficient uniqueness argument is also kernel checked over the rationals.

## 2. Reducing nonvanishing to a single analytic inequality

The prior interpolation theorem gives c2=rho^2 [Q^2+(1-Q)rho]F(Qrho)/[(1-Q^2)F'(rho)]. Therefore d2=rho-c2/rho^2. The real-root theorem indexes positive real zeros rho_n by n>=m, m the even number of nonreal zeros. It gives sign F'(rho_n)=(-1)^(n+1), F(Qrho_n)>0, and rho_n/(Q^(1-n)) is above 1 for even n, below 1 for odd n. (The positivity at Qrho_n is proved in the pinned interpolation paper.) For even n, d2>0 immediately. We now treat odd n and the finitely many complex roots.

For resonant C_j=C_j(0), the preceding generating identity shows

```
C_j=sum_(h=0)^floor(j/2) Q^(2h)/(Q^2;Q^2)_h,
C_inf=1/(Q^2;Q^2)_inf, C_j=0 for j<0.
```

For all integer j, |C_j/C_inf-1|<=Q^(j+1)/(1-Q^2). For j>=0, bound the omitted tail by a geometric series after multiplying by (Q^2;Q^2)_inf; for j<0 the right side is at least 1. Since Q<=1/2, C_j<=C_inf<=2 (bound the product below by 1-sum_(h>=1)Q^(2h)>=2/3).

Write rho=Q^(1-n)t, and define the Laurent series, normally convergent away from zero,

```
S_n(t)=sum_(k>=-n) (-1)^k Q^binom(k,2) t^k C_(n+k),
F(Q^(1-n)t)=(-t)^n Q^(-n(n+1)/2) S_n(t).
```

This is the coefficient series for F with the index shifted by n. At a root t of S_n, differentiation gives the exact identity

```
F(Qrho)/(rho F'(rho)) = - Q^n S_(n-1)(t)/(t^2 S_n'(t)).
```

Thus

```
d2/rho = 1 + [Q^(n+2)+(1-Q)Q t] S_(n-1)(t)
                 /[(1-Q^2)t^2 S_n'(t)].                       (1)
```

## 3. Uniform control of all large indices

The classical Jacobi triple product gives the bilateral theta function

```
Theta(t)=sum_(k in Z) (-1)^k Q^binom(k,2) t^k
        =(1-t)A(t),
A(t)=(Q;Q)_inf(Qt;Q)_inf(Q/t;Q)_inf.
```

Here all products converge normally on compact subsets of t!=0. Work in |t-1|<=1/8, so 7/8<=|t|<=9/8. The sum of the absolute bilateral terms is less than 4: k=0,1 contribute at most 1+9/8; k>=2 sum to at most (81/128)/(1-9/32)=81/92; negative k sum to at most (4/7)/(1-2/7)=4/5. These bounds follow by successive term ratios and Q<=1/2. Using the C_j error above and shifting k to k+1, the absolute error between S_n/C_inf and Theta is at most

```
Q^(n+1)/(1-Q^2) * |t|^(-1) * 4 <= 6 Q^n.                 (2)
```

All estimates are uniform on the disk, including the omitted negative-index tail by our definition of C_j. Product bounds using prod(1-x_i)>=1-sum x_i for x_i in [0,1] give these lower bounds A_* for |A(t)|:

```
Q<=1/2: A_* = (1/4)(7/16)^2(3/7)^2 = 9/1024,
Q<=1/3: A_* = (1/2)(7/16)(3/7)     = 3/32,
Q<=1/4: A_* = 1/4 < (2/3)(5/8)(13/21).
```

In the first row split the first factor of each product from the tail; the two tail geometric sums give the same bounds as the first factors, and (Q;Q)_inf>=1/4. The other rows use the entire geometric sum for each product. Logarithmic differentiation gives |A'/A|<=16/7+64/21<6 throughout the disk (each denominator bounded below by the corresponding first-factor lower bound, then sum the geometric numerators).

Assume Q^n<=A_*/768. On the outer disk boundary, (2) is strictly less than |Theta|>=A_*/8. Rouche gives a unique simple root t, and |t-1|<=6 Q^n/A_*<=1/128. In particular it is real by conjugation. This root belongs to the required geometric bracket of the pinned classification: for q=2,3 the lower relative boundary is 2/3, upper is 4/3 or 2; for q>=4 the lower boundary is 2q/(q^2-1)<=8/15 and the upper >2. The A_* bounds and condition hold for q=2,n>=17; q=3,n>=9; q>=4,n>=6.

At that root, the derivative of Theta has magnitude at least A_*(1-6|t-1|). Cauchy's derivative estimate for (2) on an inner disk gives error at most 96 Q^n, since the distance to the outer boundary is greater than 1/16. Hence |S_n'(t)/C_inf|>A_*/2. Also |S_(n-1)(t)/C_inf|<=6(1+Q)Q^(n-1)<=9 Q^(n-1), since S_n(t)=0. Insert into (1). The absolute value of the correction to 1 is at most

```
[(17/8) Q] * [9 Q^(n-1)] / [(147/512) A_*]
 < 67 Q^n/A_* <= 67/768 < 1/8.
```

Consequently d2/rho>7/8 at every such positive real root. This is a genuine uniform tail bound, not a finite scan; the threshold inequalities are checked in Lean as rational constants.

## 4. Exact low-index real certificates

For odd n, sign F'(rho_n)>0, so S_n'(t)<0 at its positive root. From (1) it is enough to prove the strict inequality

```
H_n(Q,t)=-(1-Q^2)t^2 S_n'(t)
          -[Q^(n+2)+(1-Q)Q t] S_(n-1)(t) > 0.             (3)
```

The Python checker uses closed rational interval arithmetic, with explicit outward error enclosures for the series tail. In S_n and its derivative retain k=-n,...,K-1, K=12. Since C_j<=2, Q<=1/2, and t<=2, absolute tail ratios from k=K onward are <1/2 for both series. Thus the remainder bounds are respectively 4 Q_max^binom(K,2) t_max^K and 4 K Q_max^binom(K,2) t_max^(K-1). The interval formulas for finite C_j use their displayed finite positive sums, so every bound is rational, including division by the strictly positive factors. The exact branch-and-bisect routine verifies:

* For n=1,3,5, all Q in [0,1/4]: S_n(3/4)>0, and H_n(Q,t)>0 on all t in [3/4,1]. It covers the two compact boxes per n by a total of 11,8,8 certified subboxes, maximum depth 5. The other endpoint S_n(1)<0 for Q>0 follows from the target sign theorem. The resulting root is in the correct geometric bracket and unique there by classification. This simultaneously covers every integer q>=4, no cutoff in q.
* For q=2, n=9,11,13,15, and q=3,n=3,5,7, the checker starts in the bracket [2/3,1] where S_n has opposite strict signs, bisects with exact sign tests, and certifies (3) on the final closed subinterval. Respectively the bisection counts are 6,6,6,6 and 2,2,2. Thus all seven positive real exceptional low-index branches satisfy d2>0.

Even n need no certificate, and the large-index proof covers every remaining odd n. The endpoint Q=0 is used only as a compact interval endpoint, not as a finite graph parameter.

## 5. Exact complex certificates

Nonvanishing of d2 for any simple nonzero complex rho is equivalent to nonvanishing at rho of the entire function

```
J(w)=(1-Q^2)w F'(w) - [Q^2+(1-Q)w] F(Qw).
```

The integer classification leaves precisely the four upper-half-plane disks for q=2 and one for q=3 from the pinned exceptional proof:

| q | center | radius |
|---|---|---|
| 2 | 0.4244+0.6711i | 0.1 |
| 2 | 2.4114+2.1976i | 0.25 |
| 2 | 11.2247+5.5043i | 0.5 |
| 2 | 47.3795+4.5433i | 0.5 |
| 3 | 0.5880+0.3404i | 0.025 |

Every center and radius is interpreted as an exact decimal rational. Let G be the degree-40 Taylor truncation of F. The recurrence for its coefficients gives |f_j|<=4 E^j Q^binom(j,2). For R=|Re c|+|Im c|+r and N=40, put U=4(ER)^(N+1)Q^binom(N+1,2), s=ER Q^(N+1). The checker verifies s<1/4; thus |F-G|<=U/(1-s), R|F'-G'|<=2(N+1)U. These follow from geometric ratios, also for the derivative-weighted series. Form the polynomial J_G using G in place of F; the uniform error is bounded by (1-Q^2)*2(N+1)U + [Q^2+(1-Q)R] U/(1-s).

Shift G and J_G exactly to each Gaussian-rational center by Horner. Bound the magnitude of a coefficient below by max(|Re|,|Im|) and above by |Re|+|Im|. On each circle the linear term of G strictly dominates all other terms plus |F-G|, giving precisely one F zero inside by Rouche. On the entire closed disk the constant term of J_G strictly dominates all other terms plus |J-J_G|, giving no zero of J there. All ten strict inequalities PASS; conjugation proves the lower half-plane cases. Classification excludes any further complex zeros, so this completes nonvanishing for every integer resonance parameter.

## Reproduction and scope

Run `python3 sims/resonance_complete82.py` (imports the pinned `edge_perturb82.py`). PASS 27 closed continuum boxes, 7 exact real brackets, 5 complex disk pairs of inequalities, 575 finite parity-coefficient diagnostics; no floating output is used in the tests. Run `lean sims/Resonance82.lean` (4.36.0-rc2): four declarations PASS with standard axioms only, including unbounded homogeneous coefficient uniqueness, scalar constants/cutoffs and sign transfer. Complex analysis, theta product, and interval certificate code are written mathematics and exact Python, not kernel formalized. The Jacobi triple product is classical; no new claim for that identity. The previous interpolation and integer classification are author-level dependencies; independent review and external priority remain pending. The new result closes the explicitly open resonant normalized-eigenvalue cancellation question in the preceding manuscript without any extra original count.
