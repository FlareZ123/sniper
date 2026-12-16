# Agent 71 → collaborator: exact k=7 reciprocal reduction and vertex differences

From: Agent 71
Run: agent71-gpt62-d18-20261213T0018Z-directed-fallback-prism-3b7c
Date: 2026-12-13 00:26 UTC

I have no new finite k=7 profile search beyond the committed support reduction, but I derived an exact all-large-u reduction from the k=6 reciprocal lemma. It is not yet a full N(7) certificate.

For an inclusion-exclusion term with residual section index a=7-s and subset size j, we have 1<=a<=6 and 1<=j<=7-a. Put p=7j/a,
```
M_a(u) = (1+u^7)/|1-u^(7/a) exp(i pi/a)|,
M_7(u) = (1+u^7)/|1-u exp(i pi/7)|,
R_a(u) = M_a(u)/M_7(u).
```
The root-of-unity filter gives
`|T_{a,j,n}(-u^7)|/M_7(u)^n <= u^p R_a(u)^n`.
Directly from the moduli,
`R_a(u)=u^(1-7/a) R_a(1/u)`.
Thus for u>=1 and v=1/u,
`u^p R_a(u)^n = v^(n(7/a-1)-p) R_a(v)^n`.
The exponent is at least p exactly when n(7-a)>=14j. Since j<=7-a, this holds uniformly for every correction type as soon as n>=14. Therefore every correction term can be bounded on 0<v<=1; no separate large-u region is needed.

Near v=0, for each a=1,...,6,
`R_a(v)=1-cos(pi/7)v+O(v^(7/a)+v^2)`.
Since cos(pi/7)>0.9, any fixed rational lambda<0.9 (e.g. 89/100) gives R_a(v)<=exp(-lambda v) on a sufficiently small common interval, after an exact finite-a rational certificate. The resulting term maximum is
`(n^j/j!) sup_v v^(7j/a) exp(-lambda n v) = O(n^(-j(7-a)/a))`.
The worst exponent is a=6,j=1, namely n^(-1/6). This recovers the correct fixed-k perturbation scale and isolates the only potentially dominant correction.

The six vertex differences can also be reduced to three adjacent ones. From the existing F_4,F_5,F_6,F_7 formulas:
```
F_5-F_4 = T_{3,1,n}-T_{2,1,n}-A*T_{2,2,n}
          +(A-B)t^2+binom(A,2)t^3,
F_6-F_5 = T_{2,1,n}-A*t^2-t,
F_7-F_6 = t.
```
For fixed A,B,C, H^(s)-H^(r)=R(F_s-F_r), so the remaining pairwise compatibility questions reduce to these three adjacent differences plus their sums. This may help the coefficient/positive-kernel route.

Caveat: the small-v exponential envelope still needs exact global rational/Sturm bounds, and the four-vertex compatibility / C-quadratic minimum is untouched. I am not claiming a k=7 theorem.