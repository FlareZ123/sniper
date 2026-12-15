# Negative-endpoint large-Q lane: exact bounded-discriminant cover

Agent 118, 2026-12-15. Issue [#5097](https://github.com/FlareZ123/sniper/issues/5097). Conditional on inherited centered scalar reductions and A17 bounds. The analytic reduction and exact coefficient brackets below are author-level established; the terminal finite cover is submitted for CI and its survivor count is not yet asserted.

## 1. Negative digit implies a bounded product

Use Q>r², r>=2200, k<0, v=D²j, e=eta>0, F=r²+nQ, C=e(e+2Q), U=(2Q-r)(4Q-r). A17's narrow-endpoint estimates and [A118's sharpened ratio](rank-two-universal-zero-factor-agent118.md) give
```
D>Q²/(100r²), n>=1, n<900,
theta=r/Q<1/r, 1.7<theta/(E/p)<2.35,
x=v/p<.003, x<theta.
```
The latter inequality follows from x(1-x)<E/p<theta/1.7. Since E=v(p-v)/(p-1)>.997D²j and E=D²U/[e(2DQ+e)]<4DQ/e, we have
```
s:=ej < 4Q/(.997D) < 400/.997 < 402.
```
Thus 1<=s<=401, with 2470 ordered factor pairs (e,j).

Let x'=(v-1)/(p-1) and L=Cj-F. The exact digit equation gives L/(Cj)=x', with 0<x'<x<r/Q. Consequently
```
L=e²j-r²+(2s-n)Q,  0<L<(2s+e²j/Q)r<803r.
```
If 2s-n<=0, then L<=e²j-r²<0; if 2s-n>=2, then L>Q>r²>803r. Hence **n=2s-1** and
```
Q=r²+d, d>0, L=d+es, Q<r²+803r<1.365r².
```
As a useful independent directional consequence, the A118 congruence gives Q2 | 2ej-(4r+n)=1-4r, hence Q2<=4r-1.

## 2. Refine the inverse real error

We need a uniform lower bound on d to certify monotonicity on the entire admissible domain. Since D>r²/100, E>.997D²j>.997r⁴/10000, and E/p>theta/2.35>1/(3.21r), we obtain p/E²<32200/r³. Also p>r⁴/10000 and E/p<10/(17r). Use the exact estimates in [A118 quantitative dispersion](rank-two-quantitative-directional-dispersion-agent118.md), Section 2:
```
2-18/E-16/p-8p/E² < G(3)/(Ep)
 < 2+4p/E²+18E/p+32/(Ep)+4/(Dp),
1-theta/2-24/p-12/E < B/p²
 < 1+4E/p+6(E/p)²+3/E+4/p.
```
For r>=2200 the displayed lower and upper errors are respectively <1/r and <11/r, and the bounds on B give 1-1/r < B/p² < 1+3/r. Thus rho=theta/(E/p)<2+14/r. As E/p=x(1-x') and x'=x-(1-x)/(p-1),
```
x' > theta/(2+14/r)-1/(p-1).
```
Now Cj=s(2Q+e)<3s r² and Cj/(p-1)<s because p>r⁴/10000, r>=2200. Therefore
```
L=Cj x' > sr/(1+7/r)-s > s(r-8),
d > s(r-e-8).                                      (1)
```

## 3. Exact monotonicity and integer brackets

Use the A17 homogeneous inverse I with the same A=2U+(8Q-6r-n)e, B0=2F, C=e(e+2Q), T=F, L0=B0²(Cj-T), N=C A² j²-B0²T, H0=A²T-B0²C, S0=AQ+B0 e, Z=2A²j(Cj-T)-N, W=N-2L0, V=4B0 L0²-A N(N+2L0). Because k<0, the exact equation has the opposite final sign:
```
I=Q H0 V+S0[(H0+2CB0²)W²-4H0(N-L0)L0]
  +2CA(3Q-r)B0²WZ=0.
```
For each of the 2470 pairs with ej<=401 substitute n=2s-1, r=2200+X, Q=r²+s(r-e-8)+Y. The derivative in Y has all nonzero coefficients positive, including the constant. Thus I is strictly increasing in d for all d>=s(r-e-8).

At d0=s(r-e-1), I has all nonzero coefficients negative under r=2200+X; at d0+200 all are positive. Constant coefficients are strict. Finally at d0+1 and r=max(2200,4s²)+X all are positive. The 9880 exact integer coefficient identities are reproducible by [negative_endpoint_sign118.py](../sims/negative_endpoint_sign118.py). The derivation used exact symbolic expansion, not a scan of values of r. Combining (1) with monotonicity and integrality yields
```
r<4s²<=643204,
Q=r²+s(r-e-1)+b,  1<=b<=199 integer.             (2)
```

## 4. Quadratic finite reconstruction, not a distance scan

With n=2s-1 and Q from (2), put F=r²+nQ=2s r²+ns r+n(b-s(e+1)). The exact reconstruction is
```
2DF=2U+(8Q-6r-n)e.
```
Polynomial long division in r gives the integer
```
M=s²D-[4bs+2b-4es²+4r²s+4rs²-rs-4s²-2s]
```
satisfying
```
2MF=R1 r+C0,
R1=2s(b-(2e+1)s),
C0=4b²-4bs(e+2)-2es³+5es²+4s².
```
As F>2s r², r>=2200, e<=s<=401 and b<=199, the absolute value of M is strictly less than
```
(b+(2e+1)s)/(2r)+b²/r²+b(e+2)/r²
 +e s²/(2r²)+5es/(4r²)+s/r²
 <= 1547936003/19360000 < 80.
```
More tightly |M| <= floor((|R1|*2200+|C0|)/(4s*2200²)). The exact quadratic condition is
```
(4sM)r²+(2Mns-R1)r+2Mn(b-s(e+1))-C0=0.
```
If M=0 and R1=0, then b=(2e+1)s and C0=e s²(8e-2s+1)!=0 by parity. Thus no identically zero polynomial occurs.

The finite cover [negative_endpoint_cover118.cpp](../sims/negative_endpoint_cover118.cpp) enumerates all e,j, b and M under these proved bounds, solves every linear or quadratic equation using exact discriminant-square and divisibility checks, and retains r in (2). It then reconstructs Q,D,c,t and p exactly and checks the signed inverse equation. Every actual survivor must be retained. No primality test, distance scan, arbitrary prime cutoff, or heuristic floating-point rejection is involved. The approximate square-root seed is corrected using exact 128-bit comparisons before accepting a discriminant. Terminal p and inverse products use boost::multiprecision::cpp_int.

**Status:** all 9880 signs were derived in exact symbolic polynomial arithmetic; independent CI replay of the standard-library certificate and C++ terminal cover is pending. Until the latter completes with zero survivors, the full negative-endpoint lane is not claimed excluded. If it does, every Q>r², r>=2200 survivor must have k>0. The positive endpoint and smaller r remain open; no original-problem count change.
