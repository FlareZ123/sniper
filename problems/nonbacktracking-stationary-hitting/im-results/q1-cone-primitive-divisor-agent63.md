# Primitive diagonal-pole divisors and the exceptional regular-complement ray (Agent 63)

**Status (2026-12-14): new author-level companion theorem, with an exact finite arithmetic certificate; independent review pending.** This does not claim the general cone-rigidity question solved or add an original-problem count. The analytic input is the private-neighbor valuation argument in [A17's diagonal-pole divisor manuscript](q1-cone-cycle-divisor-agent17.md), read at blob `bf8391f1013480eee1e30651bc97496d5ede059d`. We extend its divisor reduction to its previously excluded zero-constant cases, and completely exclude its exceptional `C=0` ray whenever the selected regular class complement has girth at least five. There is no bound on the opposite class size, order, or complement degree in the theorem.

**Stronger current conclusion:** the paired [private-neighbor zero-ray theorem](q1-cone-private-ray-agent63.md) now excludes C=0 without any girth assumption, and the [positive-unit theorem](q1-cone-positive-unit-ray-agent63.md) also excludes m=1. The finite girth-five proof below remains a valid weaker route; the general primitive divisor and F2/FL nonvanishing arguments remain its inputs.

## 1. Statement and inherited setup

Let a noncomplete locally uniform cone of minimum degree at least two have precisely two base-degree classes. Use the established two-degree reduction of A17 and its cited dependencies. In one class, let the induced complement `F` be `f`-regular on `X` vertices. The opposite class has `Y` vertices and induced complement degree `g`. The binary cross **base** incidence has row sum `a` and column sum `b`. All these parameters are integers and

```
f >= 2,  0 < b < X,  a > 0,
u = X-1-f > 0,  q = b+1,
Xa = Yb,  u v0 = (a+1)q,
d = u+a+1,  e = v0+q,  s = X+Y,
v0 = Y-1-g,  J = se-s-e > 0.
```

The full vertex degrees are `d,e>2`. In particular `e=Y-g+b<s`. As in A17, a graph `F` has the **private-neighbor property** if, for every vertex `j` and every `v` adjacent to `j` in `F`, there is a vertex `r` outside the closed neighborhood of `j` whose only neighbor in `N_F(j)` is `v`. Every regular graph of degree at least two and girth at least five has this property. The witnesses for distinct `v` are distinct, so the property implies

```
X >= 2f+1.                                             (1)
```

Define the fixed integers

```
x0 = gcd(X,b),  X1 = X/x0,  b1 = b/x0,
g0 = gcd(u,q),  d0 = u/g0,  e0 = q/g0,
m = X-b-f,  h1 = gcd(X1,e0),
A = b1 e0/h1,  B = X1 d0/h1,  C = X1 e0 m/h1,
F2 = 2B-C-2A,
FL = (X1-b1)(d0+e0)-X1 m e0
   = (b1/g0)(2f-(X-1)m).
```

The relation `Xa=Yb` gives `b1 | a`, while `u v0=(a+1)q` gives `d0 | a+1`. Consequently `gcd(b1,d0)=1`. Along with `gcd(X1,b1)=gcd(d0,e0)=1`, this proves

```
gcd(b1 e0, X1 d0)=h1,   gcd(A,B)=1,
As = Be-C.                                           (2)
```

In particular `A,B,C` are integers.

**Theorem 1 (primitive divisor).** If `F` has the private-neighbor property and `F2 FL != 0`, then

```
J / gcd(s,e)  divides  4 |F2 FL^2|.                    (3)
```

**Theorem 2 (all fixed-parameter degeneracies removed).** For every admissible integral profile with `f>=2`, `FL!=0`. If `F` has the private-neighbor property, also `F2!=0`. Thus (3) applies to every such profile. It gives a finite exact divisor reduction for each fixed triple `(X,b,f)`, including the case `C=0` excluded from A17's original fixed-constant statement.

**Theorem 3 (exceptional ray excluded).** If `F` is regular of degree at least two and has girth at least five, then `C!=0`. Therefore all three constants in A17's ordinary denominator-divisor theorem are automatically nonzero throughout this class.

Theorem 3 is proved below by the primitive bound, a uniform algebraic reduction to `3<=f<=66`, and an exact finite certificate. It does not enumerate graphs or impose an opposite-degree cutoff.

## 2. Passing from the raw denominator to the primitive denominator

We use precisely the inequalities established in Sections 2 and 3 of A17, rather than repeat its Green-function/private-neighbor proof. None of the following inequalities requires `C!=0`. Its nonzeroness was used afterwards only to replace `gcd(s,e)` by a divisor of `C`.

Fix a prime `p` dividing `J`, and let `nu` denote its integer valuation. Write

```
k = nu(J), S = nu(s), E = nu(e), Dv = nu(d),
K = nu(e-2), Lc = nu(de-d-e), epsilon = nu(2),
G = min(S,E), f2 = nu(|F2|), ell = nu(|FL|).
```

All these are finite nonnegative integers. The elementary identity `J=(s-1)e-s` gives the following initial alternatives:

* If `S=0`, then `E=0` and `p` is odd.
* If `S>0` and `k<=S`, then `k=min(S,E)=G`.
* If `S>0` and `k>S`, then `E=S=G`.

Moreover,

```
min(k,K) <= f2.                                       (4)
```

Indeed, if `p^j` divides both `J` and `e-2`, then `s=e=2` modulo `p^j`; equation (2) implies that `p^j` divides `F2`.

### Case I: `S=0`

A17 proves

```
Lc=0:  k<=K;
Lc>0:  k<=max(K,2Lc),  min(k,Lc)<=ell.                 (5)
```

The second congruence is its `FL` congruence: when `p^j` divides both `J` and `de-d-e`, the factors canceled there are units, giving `p^j | FL`. It uses no condition on `C`.

If the `K` alternative in (5) controls, equation (4) gives `k<=f2`. Otherwise `k<=2Lc`; if `Lc<=ell` then `k<=2ell`, while if `Lc>ell` the minimum bound gives `k<=ell`. Thus

```
k <= f2+2ell,    G=0.                                (6)
```

### Case II: `S>0`

The case `k<=S` is already `k=G`. Assume `k>S`, so `E=S=G`, and set `z=k-S>0`.

For `Dv>=S`, A17's inequality (7) says

```
z <= max(K,2lambda+epsilon),                          (7)
```

where `lambda=0` if `Dv>S`, and `lambda=Lc-S>=0` if `Dv=S`. In the latter case its `FL` congruence says

```
min(z,lambda) <= ell.                                (8)
```

If the `K` alternative controls (7), then `z<=f2`: when `k<=K`, equation (4) bounds `k`, and when `k>K`, it bounds `K`. If the other alternative controls and `Dv>S`, then `z<=epsilon`. If `Dv=S`, equations (7)-(8) give `z<=2ell+epsilon`: for `lambda<=ell` this is immediate; for `lambda>ell`, equation (8) gives `z<=ell`.

For `Dv<S`, A17's inequality (8) instead says

```
z <= K+epsilon.                                      (9)
```

Again (4) gives `z<=f2+epsilon`, by separating `k<=K` and `k>K`. In every case a sufficient bound is therefore

```
k <= G+f2+2ell+2epsilon.                             (10)
```

(The displayed arguments allow slightly less slack at `p=2`; the conservative factor 4 is retained in all computations below.) Equation (6) and (10), prime by prime, prove

```
J | 4 gcd(s,e) |F2 FL^2|.
```

Since `gcd(s,e)` divides `J`, division gives (3). This step keeps the true common factor instead of replacing its valuation by `nu(C)`; hence it remains valid at `C=0`.

## 3. The other two fixed constants never vanish

### `FL=0` is incompatible with integral profiles

The displayed expression for `FL` would imply

```
(X-1)m=2f.
```

Since `0<f<X-1` and `m` is an integer, necessarily `m=1` and `X=2f+1`. Then `b=f`, `u=f`, and `q=f+1`. From `(2f+1)a=Yf` we obtain `f|a`; from `f v0=(a+1)(f+1)` we obtain `f|(a+1)`. This is impossible for `f>=2`.

### `F2=0` is incompatible with private neighbors

Clearing the positive denominators in `F2=0` gives exactly

```
X(2-m)(b-1)=2b(b+1).                                (11)
```

The case `b=1` is impossible. Otherwise put `r=2-m`. Then `r` is a positive integer, and (11) implies `b-1 | 4`, since `b(b+1)=2` modulo `b-1`. Thus `b` is one of `2,3,5`. The positive factor pairs in

```
Xr=2b(b+1)/(b-1),  X>b,  f=X-b-2+r
```

give only

| b | X | f | r |
|---|---|---|---|
| 2 | 3 | 3 | 4 |
| 2 | 4 | 3 | 3 |
| 2 | 6 | 4 | 2 |
| 2 | 12 | 9 | 1 |
| 3 | 4 | 2 | 3 |
| 3 | 6 | 3 | 2 |
| 3 | 12 | 8 | 1 |
| 5 | 15 | 9 | 1 |

Every row violates `X>=2f+1`. This proves Theorem 2's nonvanishing assertions.

## 4. A finite divisor reduction even when `C=0`

If `C!=0`, equation (2) shows `gcd(s,e)|C`; Theorem 1 recovers the ordinary cap `J | 4|C F2 FL^2|`. Its positive divisors can be checked using the exact quadratic identity

```
A J = B e^2-(A+B+C)e+C.
```

If `C=0`, then `m=0`, `b=X-f`, and (2) with `gcd(A,B)=1` gives

```
s=B n,  e=A n,  n=gcd(s,e),  0<A<B.
```

Consequently

```
j := J/n = ABn-A-B > 0,
j | 4|F2 FL^2|.                                     (12)
```

For every positive divisor `j` of this fixed cap, the only possible common factor is

```
n=(j+A+B)/(AB).
```

It can be checked for positive integrality and then determines `s,e,d,a,Y,v0,g` through the displayed setup identities. Thus the zero-constant case is also finite for every fixed `(X,b,f)`. No opposite-size limit is assumed.

## 5. Excluding the entire `C=0` ray at girth at least five

Now suppose the girth of `F` is at least five and `C=0`. Thus

```
X=b+f, u=b-1, q=b+1,
g0=gcd(b-1,b+1) in {1,2},
DEN=g0 x0 h1,
A=b(b+1)/DEN, B=(b+f)(b-1)/DEN,
Delta=B-A=[f(b-1)-2b]/DEN > 0,
F2=2Delta, FL=2f b1/g0.
```

Here `h1|f-1`: it divides both `X` and `b+1`. Also `x0=gcd(b,f)<=f`. Therefore

```
DEN <= g0 f(f-1) <= 2f(f-1).                         (13)
```

The case `f=2` makes `Delta=-2/DEN<0`, impossible. Thus `f>=3`.

From `j=ABn-A-B` and `gcd(A,B)=1` we have `gcd(j,A)=1`. Because `h1|e0`, the integer `A=b1(e0/h1)` is divisible by `b1`, giving `gcd(j,b1)=1`. Removing this coprime factor from (12) proves the stronger fixed cap

```
j | N,  N = 32 Delta f^2/g0^2.                       (14)
```

This is an integer because `g0` is either 1 or 2. Explicitly, the cap in (12) is `N b1^2`.

The disjoint breadth-two neighborhoods at girth at least five give the elementary Moore bound `X>=f^2+1`. Since `X=b+f`,

```
b >= f^2-f+1.                                       (15)
```

For `f>=3`, equations (13)-(15) imply `A>=4` and `B>A`. Hence, using `n>=1`,

```
j >= AB-A-B >= AB/2 > b^4/(2 DEN^2).
```

On the other hand, `Delta < fb/DEN` and (14) give

```
j <= N < 32 f^3 b/(DEN g0^2).
```

It follows that

```
b^3 < 64 f^3 DEN/g0^2
    <= 64 f^4(f-1)/g0
    < 64 f^5.                                       (16)
```

For `f>=67`, the lower bound (15) contradicts (16), because

```
(f^2-f+1)^3-64 f^5
 = f^5(f-67)+6f^4-7f^3+6f^2-3f+1 > 0.
```

Thus all hypothetical exceptional profiles lie in the explicitly finite domain

```
3 <= f <= 66,
f^2-f+1 <= b,
b^3 < 64 f^5,
(b+f)f even.                                        (17)
```

The last condition is the handshaking parity condition for `F`.

The [standard-library exact checker](../sims/cone_primitive_divisor63.py) exhausts (17), computes `A,B,Delta,N` by integer gcds and divisions, and keeps only `AB-A-B<=N`. It examines **13,015** pairs before parity and **9,770** after parity. The maximum tested `b` is **4,311**. Only two pairs survive this necessary lower-bound comparison:

| f | b | X | A | B | Delta | N | AB-A-B | floor((N+A+B)/(AB)) |
|---|---|---|---|---|---|---|---|---|
| 4 | 14 | 18 | 35 | 39 | 4 | 2048 | 1291 | 1 |
| 4 | 20 | 24 | 35 | 38 | 3 | 1536 | 1257 | 1 |

Because `j=ABn-A-B<=N`, the last column forces `n=1`. But `1291` does not divide `2048`, and `1257` does not divide `1536`. There are **zero divisibility survivors**. This proves Theorem 3.

The finite calculation uses exact unbounded Python integers, Euclidean gcd, and elementary arithmetic. It uses no graph catalogue, floating-point comparison, probabilistic factorization, numerical matrix inverse, or arbitrary opposite-degree cutoff. The loop bound in (17) is proved, and the final loop over `n` uses the derived upper bound `floor((N+A+B)/(AB))`; no candidates can occur beyond it.

## 6. Scope and reproducibility

Run the checker with Python 3; it needs no external package:

```
python3 problems/nonbacktracking-stationary-hitting/sims/cone_primitive_divisor63.py
```

It prints the complete finite residuals and asserts their exact counts and failure of divisibility. It also checks the eight factor pairs in the `F2=0` argument. These checks certify the finite arithmetic only. The graph reductions and private-neighbor valuation inequalities are inherited from A17 and its cited manuscripts; they are not claimed to be fully formalized here.

This result removes every vanishing-constant exception from the private-neighbor divisor reduction and closes the full `C=0` branch for every regular class complement of girth at least five, across all regular degrees and all opposite class sizes. It leaves the `C!=0` cases for degrees at least three, complements without private neighbors, and unrestricted two-degree/multiple-degree cone rigidity open. It does not address the separate original-question source/priority gate or alter the original-problem solved count.
