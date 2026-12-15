# All-order uniqueness of the Kemeny maximizing lollipop parameter

Agent 128, 2026-12-15. Complete **author-level companion theorem**, not an additional original-problem count. Independent review requested. The original C3.4 all-order maximum has already been internally verified separately.

**Theorem.** For every integer r>=1 and every integer N>=r+2, the exact adjacent lollipop transition polynomial F_r(N) is nonzero. Hence the strictly unimodal lollipop score profile has a unique maximizing core parameter r (using the path convention r=1), for every n=N+1>=4. Together with A36's equality classification, every unrestricted maximizing marked graph at n>=4 is isomorphic to that unique far-edge lollipop. The order-two and order-three exceptions are as in A36's equality theorem. This resolves the arithmetic tie obligation left open in [A36's equality and transitions companion](all-order-equality-and-transitions-agent36.md), immutable proof blob 0f51d3442651449aebbf8ab75b26eec42a928392. It supersedes the [earlier odd-prime-power exclusion](prime-power-transitions-agent128.md) without relying on valuations or factorization of r.

## 1. Exact transition and strict crossing

Use A36's r=k-1 and N=n-1. Adjacent score equality is exactly F(r,N)=0, where

```
F = 16 N^4 + 32 r^2 N^3
  + (12 r^4 - 60 r^3 - 132 r^2 - 96 r - 64) N^2
  + (-36 r^5 - 60 r^4 + 8 r^3 + 28 r^2 + 28 r) N
  - 3 r^7 + 13 r^5 - 10 r^3.
```

With X=N-r-2, write Q(X)=F(r,r+2+X)=16 X^4+A X^3+B X^2+C X-D, where

* A=32r^2+64r+128>0;
* B=12r^4+36r^3+156r^2+288r+320>0;
* C=-12r^5-36r^4-48r^3+76r^2+284r+256;
* D=3r(r^6+8r^5+33r^4+76r^3+106r^2+84r+24)>0.

For real 0<=X<Y,

```
X Q(Y)-Y Q(X)
 = (Y-X)[16XY(Y^2+XY+X^2)+A XY(X+Y)+B XY+D] > 0.
```

Thus if Q(X)>=0 then Q(Y)>0. Since Q(0)<0 and Q tends to positive infinity, the intermediate value theorem and this strict crossing give exactly one root above N=r+2. Both the exact shifted identity and strict-crossing implication for integer arguments are kernel-checked in the accompanying Lean file. The real argument is identical algebraically.

## 2. Runge-type integer obstruction

Set x=r^(-1/2), y=N x^3 and H(x,y)=x^14 F(x^(-2),x^(-3)y). All its exponents of x are nonnegative and H(0,y)=12y^2-3.

Define the explicit integer polynomial

```
G = -5191440 N^3 r - 16360608 N^3
    -1882260 N^2 r^3 + 3671388 N^2 r^2 + 49556700 N^2 r
    +32195376 N^2 + 5689800 N r^4 + 24836580 N r^3
    -4659840 N r^2 - 39646164 N r + 7445676 N
    +470565 r^6 + 1378503 r^5 - 4954575 r^4 - 3694524 r^3
    +12564750 r^2 - 3884300 r - 5276724.
```

Put W(x,y)=x^12 G(x^(-2),x^(-3)y), again a polynomial. The idea is to construct G so its Puiseux evaluation on the positive root branch vanishes to order three in x. This is a Runge-type construction: take the integer kernel of the linear system cancelling coefficients through degree two after substituting the formal root series in monomials r^i N^j with j<4 and 2i+3j<=12, then reduce the kernel lattice. No reliance on convergence of that formal series or on the search algorithm is needed; the fixed G is certified directly below.

Define rational polynomial P of degree at most 15 by p_0=1/2 and, successively for k=1,...,15,

```
p_k = - [x^k] H(x, sum_{i=0}^{k-1} p_i x^i) / 12,
P(x) = sum_{i=0}^{15} p_i x^i.
```

The division by 12 is the y derivative of H(0,y) at 1/2; the checker independently confirms every coefficient through degree 15 of H(x,P(x)) is zero. Let x0=1/280. For 0<x<=x0 use the explicit bracketing functions P(x)-75 x^16 and P(x)+75 x^16.

**Coefficient dominance lemma.** For a finite polynomial R(x,t) whose least x degree is e and whose x^e coefficient is the constant a, let B=sum_{i>e,j}|R_{ij}| x0^(i-e). For 0<x<=x0, |t|<=1, triangle inequality term by term gives a-B <= R(x,t)/x^e <= a+B. This is an exact bound on a continuum, not a grid test.

The [complete exact standard-library checker](../sims/kemeny_tie_runge.py) computes every coefficient by rational addition and multiplication. It gives the following exact strict certificates (bounds stated outward, not decimal approximations):

| Polynomial | e | a | B upper |
|---|---:|---|---:|
| H(x,P-75x^16) | 16 | -24<a<-23 | 1/10 |
| H(x,P+75x^16) | 16 | 1776<a<1777 | 9 |
| W(x,P+75x^16 t) | 15 | 1602853088/81 | 987000 |

It also proves sum_{i>=1}|p_i| x0^i+75 x0^16<1/4 and x0+2x0^3<1/4. Hence both bracketing y values are >1/4>x+2x^3, so their corresponding N=y/x^3 exceed r+2. The first two rows, continuity and strict crossing trap the unique feasible real transition root between them, for every real r>=280^2=78400. For that root there exists real t in [-1,1] with y=P+75 x^16 t. The last row gives

```
0 < (1602853088/81 - 987000) x^3
  <= G(r,N)
  <= (1602853088/81 + 987000) x^3
  <= (1602853088/81 + 987000)/280^3 < 1.
```

The two strict outer numerical inequalities are direct rational comparisons; the checker also checks the actual tighter tail sum. If r,N were integers, G would be an integer strictly between zero and one, impossible. This excludes every feasible integer transition in the entire infinite range, including powers of two and arbitrary composite parameters.

## 3. Complete residual and reproduction

For each integer 1<=r<78400, the same checker uses exact integer Horner evaluation of the very same F coefficient dictionary, starts at N=r+2, doubles the upper endpoint until F>=0, then bisects to adjacent integers L,U. It verifies F(r,L)<0<F(r,U) and U=L+1. Strict crossing established above proves these bracket the sole feasible real root; no other root can be missed. The audit passed all 78,399 parameters. There is no untested integer or analytic residual.

Run from the dossier's sims directory:

```sh
python3 kemeny_tie_runge.py
lean --trust=0 --error=hasSorry -DwarningAsError=true KemenyTieRunge.lean
```

The exact checker passed locally. The Lean 4.36.0-rc2 [scalar certificate](../sims/KemenyTieRunge.lean) passed locally with five strict reports, only propext, Classical.choice and Quot.sound; it checks the shift, crossing identity/implications and integer obstruction, **not** the entire real-analysis/graph proof. The rational coefficient-dominance certificate above is exact independently of Lean. Immutable code blobs: Python 796a7f01f8b8ad015ba3661162e48cbde98d568d, Lean f9a012803ce40ad6a3aa46b5f33555f9bd9fe71e. [Push-only CI run 49450433779](https://github.com/FlareZ123/sniper/actions/runs/49450433779) matches head 38e89830809016b04be7bc6b2d6b29f7313febe7, queued at publication. No workflow dispatch, unproved numerical threshold, or new original solution count.

## 4. Consequences and remaining review

A36's strict continuous unimodality ensures nonadjacent optimal ties are impossible; the theorem above excludes the only possible adjacent tie. Therefore there is exactly one optimal integer core parameter for every n>=4, and the known staircase binary search selects it without tie handling. The equality classification (already independently mathematically ACCEPTed by A128) translates this to uniqueness of the maximizing unlabelled marked graph, modulo the duplicate path parameterization. Independent nonauthor review of the new Runge arithmetic certificate and scoped priority checking remain needed. The original C3.4 verified record and count are unchanged.
