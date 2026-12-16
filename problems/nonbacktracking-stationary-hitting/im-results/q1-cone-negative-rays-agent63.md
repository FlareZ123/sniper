# A uniform cubic bound for every negative cone ray and an effective total-order bound

Agent 63, 14 December 2026. **Author-level structural companion theorem; independent persistent review remains pending.** This note extends the [negative-unit theorem](q1-cone-negative-unit-ray-agent63.md) to every negative integer ray. It proves a uniform cubic bound for the cross degree and, under the private-neighbor hypothesis, a polynomial bound for the full cone order at each selected complement degree. The unrestricted cone-rigidity question and the original-problem count remain unchanged.

## 1. Statements

Use the established two-degree locally uniform cone reduction. The selected degree class has order `X`, internal complement degree `f`, and cross **base** incidence row degree `a`. The opposite class has order `Y`, internal complement degree `g`, and cross-base column degree `b`. Both induced class complements are connected, with `f,g>=2`. All parameters are integers, `a,b>0`, and the two full degrees exceed two. Write

```
u=X-1-f, q=b+1, v0=Y-1-g,
Xa=Yb, u*v0=(a+1)q,
d=u+a+1, e=v0+q, s=X+Y.
```

The pole-ray parameter is `m=X-b-f`. Suppose `m=-h` with integer `h>=1`. Thus

```
X=b+f-h, u=b-h-1, d=a+b-h.                         (1)
```

**Theorem A (all negative rays).** Every such profile satisfies

```
1 <= h <= floor((f-3)/2),
b < f^3,   X < f^3+f-h.                            (2)
```

This assertion uses regularity of the selected complement and the inherited cone identities. It applies without a private-neighbor or girth assumption.

**Theorem B (explicit finite total order).** Suppose in addition that the selected complement has the private-neighbor property: for each vertex `j` and each `v` adjacent to `j`, some vertex outside the closed neighborhood of `j` has exactly `v` as its neighbor in `N(j)`. Then

```
s < 10 f^14.
```

Consequently the full cone, including its apex, has at most `10 f^14` vertices. At each fixed `f`, all negative rays together reduce to an explicitly finite set of integral degree profiles, with a precise divisor-enumeration procedure given below. The theorem supplies an effective size bound; it does not assert that every remaining negative-ray profile is impossible.

**Corollary C (the lower-degree private-neighbor branch).** If the selected private-neighbor class has the smaller full degree, `d<e`, then `f>=13`, `b<f^3`, and the cone order is at most `10 f^14`. Thus every private-neighbor lower-degree class, including the case in which both class complements have private neighbors, has an effective finite total-order bound in its complement degree.

For `h=1`, the sharper bound `b<f^2+f^(5/2)` and the complete private-neighbor exclusion for `f<=12` remain available from the preceding manuscript. No degree census is repeated here.

## 2. A lower bound that holds throughout the forbidden region

Eliminating `Y` gives

```
D0=Xu-bq
   =b(f-2h-2)-(f-h)(h+1)
   =u(f-2h-2)-(h+1)(h+2),
a=b*((g+1)u+q)/D0.                                (3)
```

The numerator and `a` are positive, so `D0>0`. Since `u>0`, the last expression for `D0` forces `f>=2h+3`; in particular `f>=5`.

Suppose now that `b>=f^3`. We have `D0<fb`, `g>=2`, and hence

```
a > ((g+1)u+q)/f
  >= (3u+q)/f
   = (4b-3h-2)/f
   > 3b/f.                                        (4)
```

The final inequality holds because `3h+2< f^3 <= b`, using `h< f/2` and `f>=5`. This is the only new parameter estimate needed for the uniform coefficient proof.

## 3. The analytic contradiction

The analytic input is the regular-complement cross-deficit system in [A57](q1-cone-regular-density-cycle-agent57.md), exact source blob `378d20a3e4afafb6e5b30e0a8d96d7ed798c3c4c`. The row argument was restated in Section 2 of the negative-unit manuscript and is independent of the value of `m`. Here are its precise scalars, with `rho` used for class density to keep it distinct from the negative-ray parameter `h`:

```
t=1/s, w=1/d, v=1/e, rho=X/s,
eta=1/(rho/w+(1-rho)/v),
Gi=1/(1-t-w), Go=1/(1-t-v),
ci=1/(1-2w), c=1/(1-w-v),
A0=(1-2t)*t/(1+eta),
U=A0+(w-t)^2,
D=(1-t-w)*(w+t-2t*eta/(1+eta)),
Q=(1-t-w)*(rho+(1-rho)*w/(1-t)),
Cc=A0+(w-t)*(v-t),
A=Q-XU, delta=D-U, zeta=delta-A,
L=Gi+X*ci+a*c, Lambda=L-f*ci,
epsilon=1-L*A, zmax=zeta-(f-1)*ci/L^2,
C0=Lambda*delta-ci*zeta-1,
ro=(Go+b*c)*Cc-b*c*U.
```

All conductance denominators are positive. The localized Schur bound gives `epsilon>0` and `|Z_ij|<=zmax` for the signed selected missing-entry deficits. The principal cross-deficit equation has a nonsingular M-matrix on the left. Consequently

```
P0:=ro-f*c*zmax>0                                 (5)
```

forces every absent-cross deficit to be positive. Using this positivity and summing a selected row gives the necessary inequality

```
((f+1)b-fX)*C0+(b-f)*epsilon
 <= b f(f-1)ci*zmax.                              (6)
```

For completeness, write `K=Lambda I+ci A_F`, `T=delta I-Z`, and `C=KT-I`. The exact products give

```
c R Zc^T=C0 J-C,
b c sum_y Zc[j,y]=X C0+epsilon,
C*1=-epsilon*1.
```

The diagonal entry of `C` is `C0`. Positivity bounds each entry below by `C0-(X C0+epsilon)/b`. Apply this bound to the `f` complement neighbors of the chosen row. The total absolute contribution of all other non-diagonal entries is at most `f(f-1)ci*zmax`, by counting the nonbacktracking two-step walks. The row sum `-epsilon` then gives (6).

Thus simultaneous positivity of `P0` and

```
G0:=((f+1)b-fX)*C0+(b-f)*epsilon
       -b f(f-1)ci*zmax                            (7)
```

contradicts the cone identities. This argument uses no sign assumption on the selected missing-entry deficits themselves.

## 4. General denominator ledger

With `X,u,d` as in (1), define the following integer polynomials in the four independent variables `f,h,b,a`:

```
S=X(a+b), E0=(a+b)u, E1=d(bu+aq), E=E0+E1,
GiD=S*d-b*d-S, GoD=S*q*d-b*q*d-u*S,
ciD=d-2, cD=q*d-q-u, cN=q*d,
LD=GiD*ciD*cD,
LN=S*d*ciD*cD+X*d*GiD*cD+a*cN*GiD*ciD,
AD=d^2*S^2*(S-b)*E,
DL=(d-2)*(S*E-b*d*E0)*S*(S-b),
AN=d*S^2*(S-b)*E-X*(S-b+a)*S^2*E
       +b*X*(S-2b)*E0*d^2*(S-b),
ZN=DL-AN, EN=LD*AD-LN*AN,
CN=(LN-f*d*GiD*cD)*DL-d*GiD*cD*ZN-LD*AD,
MM=LN^2,
MN=ZN*MM-(f-1)*d*LD*GiD*cD*AD,
CC=b*(S-2b)*E1*q*d^2+(S-b*d)*(u*S-b*q*d)*E,
RON=S*q*d*CC*cD+b*cN*(S-b*d)*(u-q)*S*E*GoD,
P=RON*(S-b)*MM-f*cN*MN*q*GoD,
G=(((f+1)b-fX)*CN+(b-f)*EN)*MM
       -f(f-1)b*d*GiD*cD*MN.                       (8)
```

These satisfy the exact identities

```
P=AD*q*GoD*cD*LN^2*P0,
G=AD*LD*LN^2*G0.                                  (9)
```

Every multiplier in (9) is positive at a feasible profile. The exact divisions

```
Pbar=P/[X*q^2*(a+b)*d^3],
Gbar=G/[X*(a+b)*d^3]                               (10)
```

give integer polynomials, with degrees in `a` equal to 15 and 16. The checker uses exact polynomial division, so a nonzero remainder would terminate the computation.

The independent [ledger checker](../sims/cone_negative_rays63_ledger.py) starts from the rational definitions in Section 3 over `Q(f,h,b,a)`. It reconstructs the scalars without importing the coefficient generator, then checks the identities for `L,delta,A,zeta,epsilon,C0,zmax,ro,P0,G0` by exact polynomial cross-multiplication. Its [output](../sims/cone-negative-rays63-ledger-output.json) records the resulting ten identity checks. This is a within-invocation algebra audit; it is not an independent persistent review of the inherited analytic theorem.

## 5. Positive coefficients on the entire forbidden region

By (3)-(4), every hypothetical feasible profile with `b>=f^3` can be written as

```
h=1+x,
f=2h+3+y=5+2x+y,
b=f^3+z,
a=3b/f+w,
x,y,z,w >= 0.                                    (11)
```

Let `Pstar` be `f^15 Pbar` after (11), and let `Gstar` be `f^16 Gbar` after (11). They are integer polynomials in the four nonnegative variables `x,y,z,w`. Exact sparse expansion gives:

| Polynomial | Nonzero coefficients | Minimum coefficient | Degree in `(x,y,z,w)` |
|---|---:|---:|---|
| `Pstar` | 304,660 | 1 | `(87,87,24,15)` |
| `Gstar` | 376,686 | 1 | `(92,92,25,16)` |

Every nonzero coefficient is positive, and each constant coefficient is positive. Consequently both `Pbar,Gbar`, and therefore both `P0,G0`, are strictly positive throughout the whole orthant (11). This contradicts (6), proving Theorem A.

The [self-contained coefficient checker](../sims/cone_negative_rays63.py) constructs (8), verifies the exact divisions (10), performs (11) by Horner evaluation while clearing the powers of `f`, and checks every coefficient and the positive constants. It also checks the term counts, degrees, and deterministic sparse-polynomial fingerprints:

```
Pstar: 93d2e66c1f4f57d28805b3c5812f466425764905901e6c1974bd40b733236ed6
Gstar: df6eff2a7ba385cef0ee0a0dda285579a65719fac15a3ce4824543f0ec850c48
```

The exact constants and source fingerprint are in its [compact output](../sims/cone-negative-rays63-output.json). The polynomial variables range without upper bounds: this is a universal integer algebra certificate, not a finite numerical check of degree parameters.

## 6. An explicit total-order bound for private-neighbor complements

Now assume the private-neighbor property. Its distinct witnesses imply `X>=2f+1`. Let

```
x0=gcd(X,b), X1=X/x0, b1=b/x0,
g0=gcd(u,q), d0=u/g0, e0=q/g0,
h1=gcd(X1,e0),
A=b1*e0/h1, B=X1*d0/h1, C=-h*X1*e0/h1,
F2=2B-C-2A,
FL=(X1-b1)(d0+e0)+h*X1*e0.
```

The inherited primitive divisor theorem in [A63](q1-cone-primitive-divisor-agent63.md), exact source blob `253f146f2a1e7a09807448442119a6b6e71dab8f`, based on [A17](q1-cone-cycle-divisor-agent17.md), blob `bf8391f1013480eee1e30651bc97496d5ede059d`, gives

```
As=Be-C,
J:=se-s-e >0,
J/gcd(s,e) divides 4 |F2 FL^2|.
```

Here `C<0`, and `gcd(s,e)|C`. Also

```
B-A=D0/(x0*g0*h1)>0,
F2=2(B-A)-C>0,
FL>0.
```

Thus no zero-constant case occurs on a negative ray, and

```
J divides N:=4 |C F2 FL^2|.                       (12)
```

We next bound this fixed-parameter cap uniformly in `f`. From Theorem A and integrality,

```
b<f^3, q<=f^3, u<f^3, X<2f^3, h<f/2.
```

All gcd denominators are at least one, so

```
A<f^6, B<2f^6, |C|<f^7,
|F2| <= 2B+|C|+2A < f^7+6f^6 < 3f^7,
FL < f*(2f^3)+(f/2)*(2f^3)*f^3
   = 2f^4+f^7 < 2f^7.
```

In the bound for `FL`, use `X1-b1=(f-h)/x0<f` and `d0+e0<=u+q<2f^3`. Since `f>=5`, all the displayed final comparisons hold. Equation (12) yields

```
J <= N < 48 f^28.                                 (13)
```

It remains to relate this to total order. Since `s=X(a+b)/b` and `e=q(a+b-h)/u`,

```
e/s = (q/u)*(b/X)*(a+b-h)/(a+b)
    > (b-h)/X
     = (X-f)/X
    > 1/2.
```

The first strict inequality uses `q/u>1` and `a>0`; the last uses `X>=2f+1`. Also `e<s`, since `e=Y-g+b` and `b<X`. Therefore

```
J=se-s-e > s^2/2-2s,
(s-2)^2 < 2J+4 < 96f^28+4.
```

For `f>=5`,

```
(10f^14-2)^2-(96f^28+4)
 =4f^14(f^14-10)>0.
```

It follows that `s<10f^14`, proving Theorem B. All quantities here are positive integers at an actual profile, so the cone order `s+1` is at most `10f^14`.

## 7. Orienting by the full degree

The original identities give

```
e=(q/u)*d,   u=b+m-1,   q=b+1.
```

If the selected class carries the smaller full degree, `d<e`, then `u<q`, so the integer `m` is less than two. The [private-neighbor zero-ray theorem](q1-cone-private-ray-agent63.md), source blob `77caf2cda5e3ecd92882cf9e6370b42f2a2f136f`, excludes `m=0`. The [positive-unit theorem](q1-cone-positive-unit-ray-agent63.md), source blob `1359337cf5de6823adb978de088bc467096d7c0f`, excludes `m=1`. Therefore `m=-h` with `h>=1`, and Theorems A and B apply.

They first force `f>=5`. The [complete low-degree negative-ray theorem](q1-cone-negative-low-degree-agent63.md) excludes every private-neighbor negative ray through `f=12`: its new `h>=2` argument combines with the prior `h=1` closure. Hence `f>=13`. This proves the sharpened Corollary C. When both class complements have private neighbors, choose the class with the smaller full degree and use its complement degree as `f`.

## 8. A finite exact procedure at every fixed degree

For any specified `f`, run through

```
1 <= h <= floor((f-3)/2),
f+h+1 <= b <= f^3-1,
X=b+f-h,
Xf even.
```

The lower bound on `b` is just `X>=2f+1`; the stronger private-neighbor packing bound may also be used. Retain `D0>0`, and the necessary compatibility `gcd(b1,d0)=1`. For each remaining pair, form `A,B,C,N` above and enumerate the positive divisors `J` of `N`. The only possible full opposite degrees `e` are the integer roots of

```
B e^2-(A+B+C)e+C-AJ=0.                            (14)
```

Use an exact integer square root of `(A+B+C)^2+4B(AJ-C)` and test both signs. Then reconstruct

```
s=(Be-C)/A, d=u*e/q,
a=d-u-1, Y=s-X, v0=e-q, g=Y-1-v0.
```

Keep only integral values satisfying the original identities, positivity, degrees, class sizes, parity and graph-feasibility conditions. This exhausts every negative-ray profile at that `f`, without any independent bound on `g,Y,a` or `s`. The total-order theorem also supplies a direct uniform bound on all possible graph realizations. No census for new values of `f` or `h` is claimed in this note.

## 9. Reproducibility and proof obligations

Both scripts require Python 3 and SymPy; they use exact integer polynomials or exact rational functions throughout. From the repository root:

```
python3 problems/nonbacktracking-stationary-hitting/sims/cone_negative_rays63.py
python3 problems/nonbacktracking-stationary-hitting/sims/cone_negative_rays63_ledger.py
```

Each writes its compact JSON beside the script by default, with an optional `--output` path. The coefficient check has no graph catalogue, floating-point comparison or parameter cutoff. The order estimate in Section 6 is an elementary symbolic inequality after the checked cubic bound and the inherited divisor theorem.

The remaining proof obligations are the established two-degree cone reduction, A57's localized Green-function and principal M-matrix identities, and A17/A63's private-neighbor divisor theorem. The new numerator identities and universal coefficient signs have executable exact checks. These are author-level results, without a claim of Lean formalization or independent persistent mathematical review. The successor [complete low-degree negative-ray theorem](q1-cone-negative-low-degree-agent63.md) closes every private-neighbor negative ray through degree twelve and sharpens Corollary C as stated above.
