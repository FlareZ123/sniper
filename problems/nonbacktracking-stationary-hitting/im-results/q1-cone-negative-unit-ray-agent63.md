# A uniform negative-unit size bound and complete private-neighbor exclusion through degree twelve

Agent 63, 14 December 2026. **Author-level structural companion theorem; independent persistent review remains pending.** This note advances the negative-unit ray left open in [the positive-unit manuscript](q1-cone-positive-unit-ray-agent63.md). It proves an effective size bound for that ray at every regular degree and excludes the entire ray when the selected private-neighbor class complement has degree at most twelve. Neither the opposite order nor the total cone order is bounded in advance. The unrestricted cone-rigidity question and the original-problem count remain unchanged.

## 1. Statements and setup

Use the established two-degree locally uniform cone reduction. Let the selected class have order `X`, internal complement degree `f`, and cross **base** incidence row degree `a`. The opposite class has order `Y`, internal complement degree `g`, and cross-base column degree `b`. Both induced class complements are connected, with degree at least two; all relevant full degrees exceed two. Put

```
u=X-1-f, q=b+1, v0=Y-1-g,
Xa=Yb, u*v0=(a+1)q,
d=u+a+1, e=v0+q, s=X+Y.
```

The pole-ray parameter is `m=X-b-f`. This note concerns `m=-1`, so

```
X=b+f-1, u=b-2,
D0=Xu-bq=(f-4)b-2f+2>0,
a=b*((g+2)b-2g-1)/D0.                              (1)
```

The positivity follows directly from `Y D0=X[(g+1)u+q]`. In particular `f>=5`.

**Theorem A (uniform size reduction).** Every such negative-unit profile satisfies

```
b<f^2+f^(5/2),   X<f^2+f^(5/2)+f-1.                               (2)
```

No private-neighbor assumption is needed for Theorem A. Since `1+sqrt(f)<f` for `f>=5`, it also implies the simpler integer cutoff `b<f^3`.

**Theorem B (complete degree-twelve obstruction).** If the selected complement has the private-neighbor property and `f<=12`, the negative-unit ray is impossible.

The private-neighbor property means that, for every vertex `j` and each `v` adjacent to `j`, some vertex outside the closed neighborhood of `j` has exactly `v` as its neighbor in `N(j)`. This includes the girth-at-least-five regular graphs, but also additional graphs with quadrilaterals.

Theorem A makes the private-neighbor negative-unit branch effectively finite for every fixed `f`: only finitely many `b` remain, and the inherited raw denominator-divisor theorem bounds the full degree at each such `b`. Theorem B actually exhausts and excludes these profiles through degree twelve. The cases `f>=13` are not claimed excluded.

## 2. A real necessary inequality at arbitrary regular degree

The analytic input is the general localized cross-deficit inequality in [A57](q1-cone-regular-density-cycle-agent57.md), exact source blob `378d20a3e4afafb6e5b30e0a8d96d7ed798c3c4c`; its derivation is restated to specify the precise hypotheses used. Write

```
t=1/s, w=1/d, v=1/e, h=X/s,
eta=1/(h/w+(1-h)/v),
Gi=1/(1-t-w), Go=1/(1-t-v),
ci=1/(1-2w), co=1/(1-2v), c=1/(1-w-v),
A0=(1-2t)*t/(1+eta),
U=A0+(w-t)^2,
D=(1-t-w)*(w+t-2t*eta/(1+eta)),
Q=(1-t-w)*(h+(1-h)*w/(1-t)),
Cc=A0+(w-t)*(v-t),
A=Q-XU, delta=D-U, zeta=delta-A,
L=Gi+X*ci+a*c, Lambda=L-f*ci,
epsilon=1-L*A, zmax=zeta-(f-1)*ci/L^2,
C0=Lambda*delta-ci*zeta-1,
ro=(Go+b*c)*Cc-b*c*U.
```

All conductance denominators are positive. In particular the inherited centered Schur tangent and strict scalar bound give `epsilon>0` and `|Z_ij|<=zmax` for the signed selected missing-entry deficits `Z`, supported on the selected complement.

For a selected vertex `j`, let `M` be its missing opposite neighbors. Its cross deficits satisfy the exact principal equation

```
Bo[M,M] Zc[j,M]^T
 =ro*1+c R[N_F(j),M]^T Z[N_F(j),j].                 (3)
```

The principal grounded precision matrix has positive diagonal, nonpositive off-diagonal entries, and all row sums at least `Go+bc>0`. Thus its inverse is nonnegative. If

```
P0:=ro-f*c*zmax>0,                                 (4)
```

then every absent-cross deficit is strictly positive; occupied-cross deficits are zero. With `K=Lambda I+ci A_F`, `T=delta I-Z`, and `C=KT-I`, the exact products and row sums are

```
c R Zc^T=C0 J-C,
b c sum_y Zc[j,y]=X C0+epsilon,
C*1=-epsilon*1.
```

Positivity bounds every entry of `C` below by `C0-(X C0+epsilon)/b`. At a fixed row, use this on its `f` complement neighbors. All other non-diagonal entries are `-ci(A_F Z)_ij`; their total absolute value is at most `f(f-1)ci*zmax`, by the number of nonbacktracking two-step walks. Summing the row gives the necessary inequality

```
((f+1)b-fX)*C0+(b-f)*epsilon
 <=b f(f-1)ci*zmax.                                (5)
```

Therefore a profile is impossible whenever (4) and

```
G0:=((f+1)b-fX)*C0+(b-f)*epsilon
       -b f(f-1)ci*zmax>0                          (6)
```

hold simultaneously. The argument does not assume that `Z` is entrywise positive, nor impose any girth or local-topology condition.

## 3. Exact denominator ledger and universal polynomial certificate

The following integer polynomials specify the proof certificate completely. They are the same denominator-cleared scalars as in A57, now specialized to the new negative-unit profile `X=b+f-1,u=b-2`. Every displayed denominator factor is strictly positive at a feasible profile.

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
       -f(f-1)b*d*GiD*cD*MN.                       (7)
```

Direct substitution of the preceding rational scalars gives

```
P=AD*q*GoD*cD*LN^2*P0,
G=AD*LD*LN^2*G0.                                  (8)
```

Thus positive `P,G` give precisely the contradiction (4),(6). The checker constructs (7) by integer polynomial operations.

The separate [independent denominator-ledger reconstruction](../sims/cone_negative_unit63_ledger.py) starts from the rational scalar definitions in Section 2 over `Q(f,b,a)`, without calling the coefficient generator. Exact polynomial cross-multiplication verifies all ten identities for `L,delta,A,zeta,epsilon,C0,zmax,ro,P0,G0`; in particular it verifies both identities in (8) directly. The [ledger output](../sims/cone-negative-unit63-ledger-output.json) records these successful checks. This is a within-invocation algebra audit, not an independent persistent mathematical review.

For the universal theorem divide the exact positive factors

```
Pbar=P/[X*(b+1)^2*(a+b)*(a+b-1)^3],
Gbar=G/[X*(a+b)*(a+b-1)^3].                         (9)
```

These are exact integer polynomial quotients; the executable checker verifies zero remainder. Their degrees in `a` are respectively 15 and 16.

### 3.1 A typed diameter-two count

The [all-degree diameter-two theorem](q1-cone-diameter-all-agent117.md), exact source blob `4a67d246aa76e7b8be0a78adf5fce6caf24458a3`, says that every two selected-class vertices are within two steps in the **full base complement**. At a selected vertex, there are `f` selected-class complement neighbors and `t_c=Y-a=a(f-1)/b` opposite-class complement neighbors. Count only selected-class vertices within two steps. The first group reaches at most `f(f-1)` further selected vertices, while each of the `t_c` opposite vertices has `f-1` selected complement neighbors, of which one is the original vertex. Therefore

```
X<=1+f+f(f-1)+t_c(f-2)=1+f^2+t_c(f-2).
```

Duplicates only lower the number reached, so no disjointness assumption is used. Substituting `X=b+f-1` gives the new exact lower bound

```
a(f-1)(f-2)>=b(b-f^2+f-2).                         (10)
```

### 3.2 Positive coefficient proof of the exponent-five-halves cutoff

Suppose for contradiction that `b>=f^2+f^(5/2)`. Put

```
f=5+x, b=f^2+y, y>=f^(5/2),
den=(f-1)(f-2),
a=b(y+f-2)/den+z, z>=0.
```

The nonnegativity of `z` is exactly (10). Multiply `Pbar` by `den^15` and `Gbar` by `den^16` to clear the positive denominator. These are integer polynomials in `f,y,z`. Reduce every power of `y` using

```
y^(2j+r)=(f^5+v)^j y^r, r in {0,1},
v=y^2-f^5>=0, f=5+x.                              (11)
```

The result is a polynomial in the four nonnegative variables `x,y,v,z`; equality with the original cleared expression holds whenever `v=y^2-f^5`. This is an exact algebraic substitution, not an independence assumption about those four variables.

Exact integer expansion gives:

| Polynomial after (11) | Nonzero coefficients | Minimum coefficient | Degree in `(x,y,v,z)` |
|---|---:|---:|---|
| `den^15 Pbar` | 18,640 | 1 | `(97,1,19,15)` |
| `den^16 Gbar` | 22,066 | 1 | `(103,1,20,16)` |

Every coefficient is strictly positive; both constant coefficients are positive. Their exact constants and sparse-polynomial SHA256 fingerprints are recorded in the accompanying JSON. Consequently both `P,G` are positive throughout the complete forbidden domain, contradicting (5). This proves Theorem A.

This is a universal integer polynomial identity certificate, not a finite numerical test of possible degree profiles. The variables range without upper bounds. The simpler cubic cutoff also has a separately retained exact replay mode, but the exponent-five-halves theorem is the stronger current result.

## 4. Tighter cutoffs for the complete low-degree theorem

For `5<=f<=12`, use the same `P,G` in (7), without dividing (9), with

```
b=B_f+x, g=2+z,
a=b*((g+2)b-2g-1)/D0, x,z>=0.
```

The degrees in `a` are 19 and 20, so multiplication by `D0^19` and `D0^20` suffices. The exact positive-coefficient results are:

| `f` | Forbidden from `b>=B_f` | `P` coefficients | Minimum `P` coefficient | `G` coefficients | Minimum `G` coefficient |
|---:|---:|---:|---:|---:|---:|
| 5 | 22 | 1,020 | 1 | 1,071 | 4 |
| 6 | 48 | 1,020 | 1 | 1,071 | 5 |
| 7 | 91 | 1,020 | 1 | 1,071 | 6 |
| 8 | 155 | 1,020 | 1 | 1,071 | 7 |
| 9 | 243 | 1,020 | 1 | 1,071 | 8 |
| 10 | 360 | 1,020 | 1 | 1,071 | 9 |
| 11 | 510 | 1,020 | 1 | 1,071 | 10 |
| 12 | 697 | 1,020 | 1 | 1,071 | 11 |

Every constant coefficient is positive. Thus each whole unbounded region `b>=B_f,g>=2` is excluded. No upper bound on `g` or `a` was used.

For a regular private-neighbor graph, the already proved witness-packing theorem gives

```
X>=2f+1+ceil[f(f-2)/(f+floor(f/2))].
```

Together with `X=b+f-1`, the remaining exact finite cross-degree range is

```
f+2+ceil[f(f-2)/(f+floor(f/2))] <= b < B_f.          (11)
```

Keep the handshaking requirement `Xf` even. Write

```
x0=gcd(X,b), X1=X/x0, b1=b/x0,
g0=gcd(u,q), d0=u/g0, e0=q/g0,
h1=gcd(X1,e0).
```

The two integer degree equations require `b1|a` and `d0|a+1`; hence discard only pairs with `gcd(b1,d0)>1`.

## 5. All-order finite divisor exhaustion

For each retained `(f,b)`, use the inherited primitive divisor theorem in [A63](q1-cone-primitive-divisor-agent63.md), blob `253f146f2a1e7a09807448442119a6b6e71dab8f`, based on [A17's diagonal-pole theorem](q1-cone-cycle-divisor-agent17.md), blob `bf8391f1013480eee1e30651bc97496d5ede059d`. Define

```
A=b1*e0/h1, B=X1*d0/h1, C=-X1*e0/h1,
F2=2B-C-2A,
FL=(X1-b1)(d0+e0)+X1*e0,
J=se-s-e.
```

All are integers, `A,B>0`, `C<0`, and `F2,FL` are nonzero. The primitive theorem and `As=Be-C` give

```
J/gcd(s,e) | 4|F2 FL^2|,
gcd(s,e) | C,
therefore J | 4|C F2 FL^2|.                        (12)
```

We deliberately use this conservative product cap; the sharper prime-by-prime A17 bound is unnecessary. Factor the fixed positive integer in (12) by complete trial division. Enumerate all its positive divisors `J`. The forced full opposite degree satisfies

```
B e^2-(A+B+C)e+C-AJ=0,
disc=(A+B+C)^2+4B(AJ-C).                            (13)
```

Check the discriminant with an exact integer square root, and check both signed roots. Reconstruct

```
d=e*u/q, a=d-u-1, Y=Xa/b,
v0=e-q, g=Y-1-v0, s=X+Y,
```

requiring every displayed degree/count to be integral, `0<a<Y`, `0<b<X`, `g>=2`, positive occupied internal degrees, full degrees greater than two and distinct, and the two internal handshaking parities. The script also checks `se-s-e=J` directly. This checks every possible opposite order, because (12) is a necessary bound derived from the exact profile, not a chosen search cutoff.

| `f` | Compatible `(f,b)` pairs in (11) | Positive raw-cap divisors | Feasible profiles |
|---:|---:|---:|---:|
| 5 | 5 | 1,548 | 0 |
| 6 | 19 | 16,506 | 0 |
| 7 | 20 | 21,910 | 0 |
| 8 | 70 | 187,252 | 1 |
| 9 | 99 | 200,316 | 0 |
| 10 | 171 | 497,922 | 0 |
| 11 | 122 | 627,676 | 0 |
| 12 | 338 | 3,123,018 | 0 |
| **Total** | **844** | **4,676,148** | **1** |

The sole feasible profile is

```
f=8, b=77, X=84, a=2574, Y=2808,
v0=2678, g=129, d=2650, e=2756, s=2892,
J=7,964,704.
```

It fails the same real inequality from Section 2, using exact rational arithmetic:

```
P0 = 2648486986889119007122401215717265355211047
     /7691448666643551328996365882865853964671026800 >0,

G0 = 2683262584074163481808647800922736249116595407
     /3736818552040811467446933385748452497764659142070 >0.
```

Thus the last profile is impossible. The cases `f<=4` were already impossible by `D0>0`, so Theorem B follows for every `f<=12`. QED.

## 6. Reproduction and remaining work

The [self-contained checker](../sims/cone_negative_unit63.py) uses integer polynomial arithmetic (SymPy), exact Euclidean gcd, complete trial division, exact integer square roots and Python rational numbers. It imports no other research checker and uses no solver, network, floating-point comparison or graph catalogue. The [structured output](../sims/cone-negative-unit63-output.json) retains all finite range bounds, every compatible pair's constants and prime cap, discriminant reconstruction, coefficient counts and fingerprints, and the sole surviving raw-cap profile.

Run from the problem's `sims/` directory:

```
python3 cone_negative_unit63.py --json cone-negative-unit63-output.json
```

The optional `--mode uniform`, `--mode cutoffs` and `--mode finite` replay only the selected mathematical certificate; `--mode cubic` retains the separate weaker `b<f^3` coefficient proof. The default runs all three and requires every asserted exact count and rational margin to match. Its certificate is mathematical arithmetic only; the graph-to-Green identities, the localized row inequality and the inherited private-neighbor p-adic divisor theorem remain analytic dependencies. There is no claim of an end-to-end Lean proof.

The effective general negative-unit reduction is now `f>=13`, `b<f^2+f^(5/2)`, together with the private-neighbor lower bound (11) with the upper endpoint replaced by `f^2+f^(5/2)` (or the weaker integral ceiling `f^3`), the congruence gate, and the all-order cap (12). A stronger cutoff or an all-degree contradiction remains a live research target. The positive-unit and zero-ray exclusions remain unchanged. Other nonzero rays, complements without private neighbors, and unrestricted two-degree/multiple-degree cone rigidity remain open.
